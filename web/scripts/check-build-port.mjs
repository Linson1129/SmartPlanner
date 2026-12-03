import net from "node:net";

const port = Number(process.env.PORT ?? 3001);
const socket = net.connect({ host: "127.0.0.1", port });
let settled = false;

const finish = (code) => {
  if (settled) return;
  settled = true;
  socket.destroy();
  process.exit(code);
};

socket.setTimeout(600);
socket.on("connect", () => {
  console.error(
    `Port ${port} is serving Next.js. Stop the dev/production server before running pnpm build.`,
  );
  finish(1);
});
socket.on("timeout", () => finish(0));
socket.on("error", () => finish(0));
