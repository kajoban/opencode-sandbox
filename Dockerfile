FROM node:20-slim

RUN npm i -g opencode-ai

WORKDIR /workspace

CMD ["bash"]