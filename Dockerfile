# sudo docker build -f Dockerfile -t piagent-ai:latest . --no-cache;

# Pi Agent AI 的 Dockerfile
FROM opencode-base

# 安裝 Pi Agent (先用 root 安裝到系統)
RUN npm install -g @earendil-works/pi-coding-agent

# EntryPoint
COPY resources/docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

RUN chmod +x /usr/local/bin/docker-entrypoint.sh

WORKDIR /workspace

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]

CMD ["bash"]
