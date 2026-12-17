FROM node:22-slim
RUN npm install -g omniroute
ENV PORT=10000
ENV REQUIRE_API_KEY=true
ENV NODE_OPTIONS="--max-old-space-size=384"
EXPOSE 10000
CMD ["omniroute", "--port", "10000", "--host", "0.0.0.0", "--ready-timeout", "300000"]
