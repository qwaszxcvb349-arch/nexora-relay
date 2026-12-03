# NEXORA signaling relay (TEST-ONLY)

WebSocket signaling relay for NEXORA calls. Hardened protocol:

- CHALLENGE nonce on connect; REGISTER <deviceId> <pubkeyB64> <sigB64> with an ECDSA P-256
  signature over NEXORA-REGISTER:<deviceId>:<nonce>. Bad proof: ERR auth-failed + close.
- Device id binds to the first proven key; a different key: ERR device-id-conflict.
  Same key re-registering replaces the stale socket (legit reconnect).
- Signaling frames route only after a mutual handshake: CONNECT / ACCEPT / DECLINE / DISCONNECT
  (CONNECT-FROM, PEER-READY, PEER-DECLINED, PEER-LEFT). Otherwise ERR not-authorized.
- Bounds: 32 KiB max frame, 20 frames/second per socket, 1000 registered devices.
- In-memory only: bindings and routes are forgotten on restart. No media, no message storage.

Docker image: backend.jar + lib/*.jar, PORT from env (Render).