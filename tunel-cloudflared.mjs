import http from 'node:http';
import net from 'node:net';
import { spawn } from 'node:child_process';

const FRONTEND_PORT = 4200;
const BACKEND_PORT = 8089;
const PREFERRED_PROXY_PORT = 8095;

function probeHost(host, port, timeoutMs = 800) {
  return new Promise((resolve) => {
    const socket = net.createConnection({ host, port });
    const done = (ok) => {
      socket.destroy();
      resolve(ok);
    };
    socket.setTimeout(timeoutMs);
    socket.once('connect', () => done(true));
    socket.once('timeout', () => done(false));
    socket.once('error', () => done(false));
  });
}

async function detectHost(port) {
  if (await probeHost('127.0.0.1', port)) return '127.0.0.1';
  if (await probeHost('::1', port)) return '::1';
  return null;
}

function copyToClipboard(text) {
  try {
    const clip = spawn('clip', [], { stdio: ['pipe', 'ignore', 'ignore'] });
    clip.stdin.end(text);
  } catch {
    // Ignorar si clip no está disponible
  }
}

function createProxyServer(getTargets) {
  const server = http.createServer(async (req, res) => {
    const url = req.url || '/';
    const isBackend =
      url === '/api' ||
      url.startsWith('/api/') ||
      url.startsWith('/api?') ||
      url === '/uploads' ||
      url.startsWith('/uploads/') ||
      url.startsWith('/uploads?');

    const targets = getTargets();
    let target = isBackend ? targets.backend : targets.frontend;

    // Si aún no había host detectado (se encendió después), volver a detectar
    if (!target.host) {
      target.host = (await detectHost(target.port)) || '127.0.0.1';
    }

    const headers = { ...req.headers };
    const originalHost = req.headers.host || '';
    headers.host = target.hostHeader;

    if (!isBackend) {
      if (headers.origin) headers.origin = `http://${target.hostHeader}`;
      if (headers.referer) {
        headers.referer = headers.referer.replace(/^https?:\/\/[^/]+/, `http://${target.hostHeader}`);
      }
    } else {
      headers['x-forwarded-host'] = originalHost;
      headers['x-forwarded-proto'] = req.headers['x-forwarded-proto'] || 'https';
    }

    const forward = (host, retried = false) => {
      const proxyReq = http.request(
        { host, port: target.port, method: req.method, path: url, headers },
        (proxyRes) => {
          res.writeHead(proxyRes.statusCode || 502, proxyRes.headers);
          proxyRes.pipe(res, { end: true });
        }
      );

      proxyReq.on('error', async (err) => {
        if (!retried) {
          const altHost = host === '127.0.0.1' ? '::1' : '127.0.0.1';
          if (await probeHost(altHost, target.port)) {
            target.host = altHost;
            return forward(altHost, true);
          }
        }
        if (!res.headersSent) {
          res.writeHead(502, { 'Content-Type': 'application/json; charset=utf-8' });
          res.end(
            JSON.stringify({
              error: 'Servicio local apagado',
              servicio: isBackend ? `Backend (${BACKEND_PORT})` : `Frontend (${FRONTEND_PORT})`,
              detalle: err.message,
            })
          );
        } else {
          res.end();
        }
      });

      req.pipe(proxyReq, { end: true });
    };

    forward(target.host);
  });

  server.on('upgrade', (_req, socket) => socket.destroy());
  return server;
}

function listenWithFallback(server, preferredPort) {
  return new Promise((resolve, reject) => {
    const onError = (err) => {
      if (err.code === 'EADDRINUSE' && preferredPort !== 0) {
        server.listen(0, '127.0.0.1');
      } else {
        reject(err);
      }
    };
    server.once('error', onError);
    server.once('listening', () => {
      server.removeListener('error', onError);
      const addr = server.address();
      resolve(typeof addr === 'object' && addr ? addr.port : preferredPort);
    });
    server.listen(preferredPort, '127.0.0.1');
  });
}

async function main() {
  console.log('======================================================');
  console.log('   TUNEL PUBLICO CLOUDFLARED - PIZZA HUT MVP');
  console.log('======================================================\n');

  const frontendHost = await detectHost(FRONTEND_PORT);
  const backendHost = await detectHost(BACKEND_PORT);

  console.log(
    frontendHost
      ? `[OK] Frontend detectado en http://${frontendHost === '::1' ? '[::1]' : frontendHost}:${FRONTEND_PORT}`
      : `[AVISO] Frontend no detectado en puerto ${FRONTEND_PORT} (enciendelo con: cd Frontend && npm start)`
  );
  console.log(
    backendHost
      ? `[OK] Backend  detectado en http://${backendHost === '::1' ? '[::1]' : backendHost}:${BACKEND_PORT}`
      : `[AVISO] Backend  no detectado en puerto ${BACKEND_PORT} (enciende Spring Boot en el puerto 8089)`
  );
  console.log('');

  const targets = {
    frontend: { host: frontendHost, port: FRONTEND_PORT, hostHeader: `localhost:${FRONTEND_PORT}` },
    backend: { host: backendHost, port: BACKEND_PORT, hostHeader: `localhost:${BACKEND_PORT}` },
  };

  const server = createProxyServer(() => targets);
  const proxyPort = await listenWithFallback(server, PREFERRED_PROXY_PORT);
  console.log(`[OK] Proxy puente activo en http://127.0.0.1:${proxyPort}`);
  console.log('[..] Conectando con Cloudflare Tunnel...\n');

  const cf = spawn('cloudflared', ['tunnel', '--url', `http://127.0.0.1:${proxyPort}`], {
    stdio: ['ignore', 'pipe', 'pipe'],
  });

  let urlShown = false;
  const handleOutput = (chunk) => {
    const text = chunk.toString();
    const match = text.match(/https:\/\/[a-z0-9-]+\.trycloudflare\.com/i);
    if (match && !urlShown) {
      urlShown = true;
      const publicUrl = match[0];
      copyToClipboard(publicUrl);
      console.log('======================================================');
      console.log('   LINK PUBLICO (ya copiado al portapapeles):');
      console.log('');
      console.log(`   ${publicUrl}`);
      console.log('');
      console.log('   NO cierres esta ventana mientras lo estes usando.');
      console.log('   Presiona Ctrl+C para apagar el tunel.');
      console.log('======================================================\n');
    } else if (text.includes('ERR ') || text.includes('failed')) {
      process.stderr.write(text);
    }
  };

  cf.stdout.on('data', handleOutput);
  cf.stderr.on('data', handleOutput);

  cf.on('error', (err) => {
    console.error('\n[ERROR] No se pudo ejecutar "cloudflared". Verifica que este instalado.');
    console.error(err.message);
    server.close();
    process.exit(1);
  });

  cf.on('exit', (code) => {
    server.close();
    if (code !== 0 && code !== null) {
      console.error(`\n[ERROR] cloudflared se cerro con codigo ${code}`);
      process.exit(code);
    }
    process.exit(0);
  });

  const shutdown = () => {
    console.log('\nApagando tunel y proxy...');
    cf.kill();
    server.close();
    process.exit(0);
  };

  process.on('SIGINT', shutdown);
  process.on('SIGTERM', shutdown);
  process.on('exit', () => {
    try {
      cf.kill();
    } catch {
      // Ignorar al salir
    }
  });
}

main().catch((err) => {
  console.error('[ERROR]', err);
  process.exit(1);
});
