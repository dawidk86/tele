#!/bin/bash

# ==============================================
# Docker Scripting Playground "
# SSH: ssh root@localhost -p 2222    → password: kali
# ==============================================

CONTAINER_NAME="scripting-playground"
IMAGE_NAME="scripting-playground"
SSH_PORT=2222
FIXED_PASSWORD="kali"

echo "Removing old container/image if exists..."
docker stop $CONTAINER_NAME >/dev/null 2>&1
docker rm $CONTAINER_NAME >/dev/null 2>&1
docker rmi $IMAGE_NAME >/dev/null 2>&1

echo "Creating Dockerfile and entrypoint..."

# === Dockerfile ===
cat > Dockerfile << 'EOF'
FROM ubuntu:24.04

ENV TERM=xterm-256color
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    nano bash python3 php-cli nodejs perl ruby-full \
    openssh-server curl wget git sudo file xdg-utils \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir /var/run/sshd

# SSH configuration
RUN ssh-keygen -A
RUN sed -i 's/#PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config \
    && sed -i 's/#PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config

WORKDIR /app

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
EOF

# === entrypoint.sh – now with FIXED password "kali" ===
cat > entrypoint.sh << EOF
#!/bin/bash

export TERM=xterm-256color

# Set permanent password "kali"
echo "root:$FIXED_PASSWORD" | chpasswd

echo "================================================================================"
echo "          SCRIPTING PLAYGROUND READY "
echo " SSH → ssh root@localhost -p $SSH_PORT"
echo " Password → kali "
echo "================================================================================"
echo "Just paste any script into nano → save → it auto-runs!"
echo "================================================================================"

# Start SSH daemon
/usr/sbin/sshd

# Main nano loop (exactly the same rock-solid version as before)
while true; do
  clear
  echo "Nano ready – paste your script!"
  echo "→ Ctrl+O → give filename → Enter → Ctrl+X to run"
  echo "────────────────────────────────────────────────────"
  rm -f /tmp/temp_script
  nano /tmp/temp_script

  [[ ! -f /tmp/temp_script ]] || [[ ! -s /tmp/temp_script ]] && continue

  first_line=\$(head -n1 /tmp/temp_script 2>/dev/null || echo "")
  mime=\$(file -b --mime-type /tmp/temp_script 2>/dev/null || echo "")

  case "\$first_line" in
    \#!*/python*) ext="py";  cmd="python3" ;;
    \#!*/php*)    ext="php"; cmd="php" ;;
    \#!*/node*)   ext="js";  cmd="node" ;;
    \#!*/perl*)   ext="pl";  cmd="perl" ;;
    \#!*/ruby*)   ext="rb";  cmd="ruby" ;;
    \#!*/bash*|*\#!\ */sh*) ext="sh"; cmd="bash" ;;
    *) case "\$mime" in
         *shellscript*) ext="sh";  cmd="bash" ;;
         *python*)      ext="py";  cmd="python3" ;;
         *php*)         ext="php"; cmd="php" ;;
         *javascript*)  ext="js";  cmd="node" ;;
         *)             ext="sh";  cmd="bash" ;;
       esac ;;
  esac

  filename="/app/script_\$(date +%s).\$ext"
  mv /tmp/temp_script "\$filename"
  chmod +x "\$filename"

  echo "══════════════════════════════════════════════════════════════"
  echo "Saved → \$filename"
  echo "Running..."
  echo "──────────────────────────────────────────────────────────────"
  \$cmd "\$filename" || echo "Exited with code: \$?"
  echo "══════════════════════════════════════════════════════════════"
  echo "Press Enter for next script (Ctrl+C to quit)"
  read -r
done
EOF

chmod +x entrypoint.sh

# Build and run
echo "Building image (one time only)..."
docker build -t $IMAGE_NAME .

echo "Starting container in background..."
docker run -dt \
  --name $CONTAINER_NAME \
  -p $SSH_PORT:22 \
  --restart unless-stopped \
  $IMAGE_NAME

echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║               ALL DONE! 🅙̣̣  ⓿̣̣  ❹̣̣  🅔̣̣  🅡̣̣  🎩                          ║"
echo "║                                                                         ║"
echo "║  Connect now:   ssh root@localhost -p 2222                              ║"
echo "║  Password:      kali                                                    ║"
echo "║                                                                         ║"
echo "║  Stop:    docker stop $CONTAINER_NAME                                   ║"
echo "║  Restart: docker restart $CONTAINER_NAME                                ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""