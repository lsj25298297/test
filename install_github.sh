#linux
# 1. 필요한 패키지 설치
sudo apt update
sudo apt install -y software-properties-common curl

# 2. GitHub CLI GPG 키 등록
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | \
  sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg

sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg

# 3. 저장소 추가
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] \
https://cli.github.com/packages stable main" | \
sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null

# 4. 업데이트 & 설치
sudo apt update
sudo apt install gh -y

