# Bash / Operációs rendszerek gyakorló lab – Docker + SSH

Ez a repository egy **Docker-alapú Linux gyakorló környezet**, amely kifejezetten
**bash programozás**, **log feldolgozás** és **OPERREND (Operációs rendszerek) ZH-típusú feladatok** gyakorlására készült.

A rendszer egy **Ubuntu szervert** indít Dockerben, amelyhez **SSH-val (jelszóval)** lehet csatlakozni,
és tartalmaz:

- feladatleírásokat (TXT)
- teszt log fájlokat
- saját `run.sh` scriptjeid futtatásához szükséges környezetet

---

## 1. Előfeltételek

A rendszer futtatásához szükséged lesz:

- Docker
- Docker Compose
- Terminál (macOS / Linux / Windows PowerShell vagy WSL)

---

## 2. Docker telepítése

### macOS

1. Nyisd meg: [https://www.docker.com/products/docker-desktop/](https://www.docker.com/products/docker-desktop/)
2. Töltsd le a **Docker Desktop for Mac** verziót
3. Telepítsd és indítsd el
4. Terminálban ellenőrzés:

```bash
docker --version
docker compose version
```

---

### Windows

#### Ajánlott mód: WSL2 + Docker Desktop

1. Telepítsd a **Docker Desktop for Windows**-t:
   [https://www.docker.com/products/docker-desktop/](https://www.docker.com/products/docker-desktop/)
2. A telepítő automatikusan felajánlja a WSL2 támogatást
3. Indítsd el a Docker Desktopot
4. Ellenőrzés PowerShell-ben vagy WSL-ben:

```bash
docker --version
docker compose version
```

---

### Linux (Ubuntu / Debian)

```bash
sudo apt update
sudo apt install -y docker.io docker-compose-plugin
sudo systemctl enable docker
sudo systemctl start docker
sudo usermod -aG docker $USER
```

Jelentkezz ki-be, majd ellenőrzés:

```bash
docker --version
docker compose version
```

---

## 3. Projekt struktúra

```text
project/
├── Dockerfile
├── docker-compose.yml
├── sshd_config
├── README.md
└── workspace/
```

- `workspace/` → itt találhatóak a feladatok (`run.sh`, `log.txt`)
- `*_task.*` → tesztfájlok a feladatokhoz

---

## 4. Ubuntu SSH szerver indítása Dockerrel

A projekt gyökerében futtasd:

```bash
docker compose up -d --build
```

Ez:

- felépíti az Ubuntu image-et
- elindítja az SSH szervert
- a 2222-es porton elérhetővé teszi

---

## 5. Csatlakozás SSH-val

```bash
ssh -p 2222 student@localhost
```

**Felhasználónév:** `student`
**Jelszó:** `student`

Első belépéskor írd be:

```text
yes
```

---

## 6. Munka a rendszerben

Belépés után:

```bash
cd ~/workspace
ls
```

Itt:

- hozd létre a `run.sh` fájlt
- futtasd a feladatokat
- az eredményt `log.txt`-be írd

Példa:

```bash
chmod +x run.sh
./run.sh fa_13_u_task.log
cat log.txt
```

---

## 7. Konténer leállítása

```bash
docker compose down
```

A `workspace/` tartalma **megmarad**.

---

## 8. Ajánlott munkamenet (ZH-szemlélet)

1. Nyisd meg a megfelelő `txt` feladatot
2. Nézd meg a hozzá tartozó `task` fájlt
3. Írd meg a `sh`-t
4. Teszteld többször
5. Ellenőrizd:

   - regex pontosság
   - kimeneti formátum
   - exit kódok

---

## 9. Fontos megjegyzés

Ez a rendszer:

- **tanulásra és gyakorlásra készült**
- jelszavas SSH-t használ
- **ne tedd ki publikus internetre**

---

## 10. További lehetőségek

A rendszer bővíthető:

- kulcsos SSH-val
- időre futtatható próba ZH-val
- automatikus ellenőrző scripttel
- megoldásokkal

---
