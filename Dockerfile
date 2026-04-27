FROM node:20-slim

RUN npm install -g opencode

WORKDIR /workspace

CMD ["bash"]