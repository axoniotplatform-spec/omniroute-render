FROM node:22-slim
RUN npm install -g omniroute
ENV PORT=10000
ENV REQUIRE_API_KEY=false
ENV OMNIROUTE_HEADLESS=1
ENV INITIAL_PASSWORD=OmniRoute@2026!
ENV NODE_OPTIONS="--max-old-space-size=384"
EXPOSE 10000
CMD ["omniroute", "--port", "10000", "--headless", "--no-open", "--ready-timeout", "300000"]
