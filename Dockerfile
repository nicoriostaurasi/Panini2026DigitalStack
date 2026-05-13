FROM node:22-bookworm-slim

WORKDIR /app

COPY Panini2026DigitalBackend ./backend
COPY Panini2026DigitalManager ./manager

WORKDIR /app/backend

ENV NODE_ENV=production
ENV PORT=8787
ENV MANAGER_DIR=/app/manager

EXPOSE 8787

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD node -e "fetch('http://127.0.0.1:8787/health').then(r => process.exit(r.ok ? 0 : 1)).catch(() => process.exit(1))"

CMD ["node", "server.js"]
