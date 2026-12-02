package com.ecopizza.exceptions;

import com.ecopizza.dtos.ApiResponse;
import jakarta.servlet.http.HttpServletResponse;
import org.apache.catalina.connector.ClientAbortException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.context.request.WebRequest;
import org.springframework.web.context.request.async.AsyncRequestNotUsableException;

@RestControllerAdvice
public class GlobalExceptionHandler {

    private static final Logger logger = LoggerFactory.getLogger(GlobalExceptionHandler.class);

    @ExceptionHandler(ResourceNotFoundException.class)
    public ResponseEntity<ApiResponse<Void>> handleResourceNotFoundException(ResourceNotFoundException ex, WebRequest request) {
        return new ResponseEntity<>(ApiResponse.error(ex.getMessage()), HttpStatus.NOT_FOUND);
    }

    @ExceptionHandler(BadRequestException.class)
    public ResponseEntity<ApiResponse<Void>> handleBadRequestException(BadRequestException ex, WebRequest request) {
        return new ResponseEntity<>(ApiResponse.error(ex.getMessage()), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(InsufficientStockException.class)
    public ResponseEntity<ApiResponse<Void>> handleInsufficientStockException(InsufficientStockException ex, WebRequest request) {
        return new ResponseEntity<>(ApiResponse.error(ex.getMessage()), HttpStatus.CONFLICT);
    }

    // Reglas de negocio y estado ilegal
    @ExceptionHandler({IllegalArgumentException.class, IllegalStateException.class})
    public ResponseEntity<ApiResponse<Void>> handleIllegalArgumentException(RuntimeException ex, WebRequest request) {
        String msg = ex.getMessage() != null ? ex.getMessage() : "Solicitud inválida.";
        return new ResponseEntity<>(ApiResponse.error(msg), HttpStatus.BAD_REQUEST);
    }

    // Uso inválido de argumentos en consultas JPA (ej. ID nulo enviado por el cliente)
    @ExceptionHandler(org.springframework.dao.InvalidDataAccessApiUsageException.class)
    public ResponseEntity<ApiResponse<Void>> handleInvalidDataAccessApiUsageException(org.springframework.dao.InvalidDataAccessApiUsageException ex) {
        String detail = ex.getMostSpecificCause() != null ? ex.getMostSpecificCause().getMessage() : ex.getMessage();
        return new ResponseEntity<>(ApiResponse.error("Parámetros de consulta inválidos o incompletos: " + detail), HttpStatus.BAD_REQUEST);
    }

    // Errores de validación de DTOs (@Valid)
    @ExceptionHandler(org.springframework.web.bind.MethodArgumentNotValidException.class)
    public ResponseEntity<ApiResponse<Void>> handleValidationExceptions(org.springframework.web.bind.MethodArgumentNotValidException ex) {
        String errorMessage = ex.getBindingResult().getFieldErrors().stream()
                .map(error -> error.getField() + ": " + error.getDefaultMessage())
                .reduce((msg1, msg2) -> msg1 + ", " + msg2)
                .orElse("Error de validación");
        return new ResponseEntity<>(ApiResponse.error(errorMessage), HttpStatus.BAD_REQUEST);
    }

    // Violaciones de base de datos en SQL Server (Unique, PK, FK, NOT NULL, CHECK)
    @ExceptionHandler(org.springframework.dao.DataIntegrityViolationException.class)
    public ResponseEntity<ApiResponse<Void>> handleDataIntegrityViolationException(org.springframework.dao.DataIntegrityViolationException ex) {
        Throwable rootCause = ex.getMostSpecificCause();
        String specificMessage = rootCause != null && rootCause.getMessage() != null
                ? rootCause.getMessage().toLowerCase()
                : "";
        int sqlErrorCode = (rootCause instanceof java.sql.SQLException sqlEx) ? sqlEx.getErrorCode() : -1;

        String mensaje = "Error de integridad de datos. Posible registro duplicado o en uso.";

        if (sqlErrorCode == 2627 || sqlErrorCode == 2601
                || specificMessage.contains("unique key")
                || specificMessage.contains("primary key")
                || specificMessage.contains("duplicate key")
                || specificMessage.contains("clave duplicada")) {
            mensaje = "No se puede crear o actualizar el registro porque ya existe otro igual (dato duplicado).";
        } else if (sqlErrorCode == 547
                || specificMessage.contains("reference constraint")
                || specificMessage.contains("foreign key")
                || specificMessage.contains("restricción reference")) {
            if (specificMessage.contains("delete")) {
                mensaje = "No se puede eliminar el registro porque tiene otros elementos asociados en el sistema (por ejemplo, pedidos o detalles). Se recomienda inactivarlo en su lugar.";
            } else if (specificMessage.contains("check constraint") || specificMessage.contains("restricción check")) {
                mensaje = "Uno o más valores no cumplen las reglas de validación de la base de datos.";
            } else {
                mensaje = "Referencia inválida: el registro relacionado no existe o no puede modificarse porque está en uso.";
            }
        } else if (sqlErrorCode == 515
                || specificMessage.contains("cannot insert the value null")
                || specificMessage.contains("no se puede insertar el valor null")) {
            mensaje = "Falta un dato obligatorio requerido por la base de datos.";
        }

        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .contentType(MediaType.APPLICATION_JSON)
                .body(ApiResponse.error(mensaje));
    }

    // Seguridad: Acceso denegado (Rol incorrecto)
    @ExceptionHandler(org.springframework.security.access.AccessDeniedException.class)
    public ResponseEntity<ApiResponse<Void>> handleAccessDeniedException(org.springframework.security.access.AccessDeniedException ex) {
        return new ResponseEntity<>(ApiResponse.error("Acceso denegado: " + ex.getMessage()), HttpStatus.FORBIDDEN);
    }

    // Seguridad: Fallo de autenticación (Token inválido/expirado)
    @ExceptionHandler(org.springframework.security.core.AuthenticationException.class)
    public ResponseEntity<ApiResponse<Void>> handleAuthenticationException(org.springframework.security.core.AuthenticationException ex) {
        return new ResponseEntity<>(ApiResponse.error("Autenticación fallida: " + ex.getMessage()), HttpStatus.UNAUTHORIZED);
    }

    // Error en el formato de la petición (JSON mal formado, etc.)
    @ExceptionHandler(org.springframework.http.converter.HttpMessageNotReadableException.class)
    public ResponseEntity<ApiResponse<Void>> handleHttpMessageNotReadableException(org.springframework.http.converter.HttpMessageNotReadableException ex) {
        return new ResponseEntity<>(ApiResponse.error("El formato de los datos enviados es incorrecto o está incompleto."), HttpStatus.BAD_REQUEST);
    }

    // Error cuando se envía un tipo de dato incorrecto en la URL (ej. texto en lugar de número)
    @ExceptionHandler(org.springframework.web.method.annotation.MethodArgumentTypeMismatchException.class)
    public ResponseEntity<ApiResponse<Void>> handleMethodArgumentTypeMismatchException(org.springframework.web.method.annotation.MethodArgumentTypeMismatchException ex) {
        return new ResponseEntity<>(ApiResponse.error("El parámetro '" + ex.getName() + "' tiene un valor inválido."), HttpStatus.BAD_REQUEST);
    }

    // Error cuando se usa un método HTTP no soportado (ej. GET en vez de POST)
    @ExceptionHandler(org.springframework.web.HttpRequestMethodNotSupportedException.class)
    public ResponseEntity<ApiResponse<Void>> handleHttpRequestMethodNotSupportedException(org.springframework.web.HttpRequestMethodNotSupportedException ex) {
        return new ResponseEntity<>(ApiResponse.error("Método HTTP no soportado para esta ruta."), HttpStatus.METHOD_NOT_ALLOWED);
    }

    // Falta un parámetro obligatorio en la URL o Request
    @ExceptionHandler(org.springframework.web.bind.MissingServletRequestParameterException.class)
    public ResponseEntity<ApiResponse<Void>> handleMissingServletRequestParameterException(org.springframework.web.bind.MissingServletRequestParameterException ex) {
        return new ResponseEntity<>(ApiResponse.error("Falta el parámetro requerido: '" + ex.getParameterName() + "'."), HttpStatus.BAD_REQUEST);
    }

    // Tipo de contenido no soportado (ej. enviar XML en vez de JSON)
    @ExceptionHandler(org.springframework.web.HttpMediaTypeNotSupportedException.class)
    public ResponseEntity<ApiResponse<Void>> handleHttpMediaTypeNotSupportedException(org.springframework.web.HttpMediaTypeNotSupportedException ex) {
        return new ResponseEntity<>(ApiResponse.error("Tipo de contenido no soportado. Se esperaba formato JSON."), HttpStatus.UNSUPPORTED_MEDIA_TYPE);
    }

    // Ruta no encontrada (404)
    @ExceptionHandler(org.springframework.web.servlet.NoHandlerFoundException.class)
    public ResponseEntity<ApiResponse<Void>> handleNoHandlerFoundException(org.springframework.web.servlet.NoHandlerFoundException ex) {
        return new ResponseEntity<>(ApiResponse.error("La ruta solicitada no existe."), HttpStatus.NOT_FOUND);
    }

    // Tamaño máximo de archivo excedido (Para subida de imágenes/archivos)
    @ExceptionHandler(org.springframework.web.multipart.MaxUploadSizeExceededException.class)
    public ResponseEntity<ApiResponse<Void>> handleMaxUploadSizeExceededException(org.springframework.web.multipart.MaxUploadSizeExceededException ex) {
        return new ResponseEntity<>(ApiResponse.error("El archivo enviado es demasiado grande. El tamaño máximo permitido es 5MB."), HttpStatus.CONTENT_TOO_LARGE);
    }

    // Error en la subida de archivos (validación de tipo, tamaño, etc.)
    @ExceptionHandler(FileUploadException.class)
    public ResponseEntity<ApiResponse<Void>> handleFileUploadException(FileUploadException ex) {
        return new ResponseEntity<>(ApiResponse.error(ex.getMessage()), HttpStatus.BAD_REQUEST);
    }

    // Desconexión normal del navegador al descargar archivos/imágenes (evita ruido en logs y HttpMessageNotWritableException)
    @ExceptionHandler({ClientAbortException.class, AsyncRequestNotUsableException.class})
    public void handleClientDisconnect(Exception ex) {
        logger.debug("El cliente cerró la conexión antes de completar la respuesta: {}", ex.getMessage());
    }

    // Error de I/O al procesar archivos (lectura/escritura)
    @ExceptionHandler(java.io.IOException.class)
    public ResponseEntity<ApiResponse<Void>> handleIOException(java.io.IOException ex, HttpServletResponse response) {
        if (response.isCommitted() || isBrokenPipe(ex)) {
            logger.debug("Conexión cerrada durante transferencia de archivo: {}", ex.getMessage());
            return null;
        }

        logger.error("Error de I/O procesando archivo", ex);
        return ResponseEntity
                .status(HttpStatus.INTERNAL_SERVER_ERROR)
                .contentType(MediaType.APPLICATION_JSON)
                .body(ApiResponse.error("Error al procesar el archivo: " + ex.getMessage()));
    }

    // Validaciones a nivel de método (ej. @Min, @Max, @NotNull en parámetros sueltos)
    @ExceptionHandler(jakarta.validation.ConstraintViolationException.class)
    public ResponseEntity<ApiResponse<Void>> handleConstraintViolationException(jakarta.validation.ConstraintViolationException ex) {
        String errorMessage = ex.getConstraintViolations().stream()
                .map(violation -> violation.getPropertyPath() + ": " + violation.getMessage())
                .reduce((msg1, msg2) -> msg1 + ", " + msg2)
                .orElse("Error de validación");
        return new ResponseEntity<>(ApiResponse.error("Datos inválidos: " + errorMessage), HttpStatus.BAD_REQUEST);
    }

    // Errores genéricos de Base de Datos que no sean de Integridad
    @ExceptionHandler(org.springframework.dao.DataAccessException.class)
    public ResponseEntity<ApiResponse<Void>> handleDataAccessException(org.springframework.dao.DataAccessException ex) {
        logger.error("Error de acceso a base de datos", ex);
        return new ResponseEntity<>(ApiResponse.error("Ocurrió un problema de comunicación con la base de datos."), HttpStatus.INTERNAL_SERVER_ERROR);
    }

    // Error de NullPointerException (para evitar que se filtre información sensible)
    @ExceptionHandler(NullPointerException.class)
    public ResponseEntity<ApiResponse<Void>> handleNullPointerException(NullPointerException ex) {
        logger.error("NullPointerException inesperada", ex);
        return new ResponseEntity<>(ApiResponse.error("Error interno del servidor. Un dato requerido llegó vacío inesperadamente."), HttpStatus.INTERNAL_SERVER_ERROR);
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<ApiResponse<Void>> handleGlobalException(Exception ex, WebRequest request, HttpServletResponse response) {
        if (response.isCommitted()) {
            logger.debug("Excepción con respuesta ya comprometida en {}: {}", request.getDescription(false), ex.getMessage());
            return null;
        }

        logger.error("Excepción no controlada en {}", request.getDescription(false), ex);
        return ResponseEntity
                .status(HttpStatus.INTERNAL_SERVER_ERROR)
                .contentType(MediaType.APPLICATION_JSON)
                .body(ApiResponse.error("Ocurrió un error inesperado en el servidor. Por favor, intente más tarde."));
    }

    private boolean isBrokenPipe(Throwable ex) {
        Throwable current = ex;
        while (current != null) {
            String msg = current.getMessage();
            if (current instanceof ClientAbortException ||
                    (msg != null && (msg.contains("Broken pipe") || msg.contains("Connection reset by peer")))) {
                return true;
            }
            current = current.getCause();
        }
        return false;
    }
}