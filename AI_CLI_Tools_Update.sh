#!/bin/bash

# =================================================================
# [ AI CLI Tools Update Script for Ubuntu ]
# =================================================================

# nvm 로드 (root)
export NVM_DIR="/root/.nvm"
source $NVM_DIR/nvm.sh

# 로그 파일 경로 설정 (선택 사항)
LOG_FILE="/var/log/AI_CLI_Tools_Update.log"

echo "------------------------------------------" >> $LOG_FILE
echo "시작 시간: $(date)" >> $LOG_FILE

# 1. OpenAI Codex Update
echo "[1/2] Updating @openai/codex..." >> $LOG_FILE
npm update -g @openai/codex >> $LOG_FILE 2>&1

# 2. GitHub Copilot Update
echo "[2/2] Updating @github/copilot..." >> $LOG_FILE
npm update -g @github/copilot >> $LOG_FILE 2>&1

echo "모든 업데이트 완료: $(date)" >> $LOG_FILE
echo "------------------------------------------" >> $LOG_FILE
