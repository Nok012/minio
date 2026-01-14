
# MinIO Deployment & Management

MinIO is a high-performance, S3-compatible object storage server. This repository provides a ready-to-use MinIO deployment with Docker Compose, including management scripts and configuration for local development or testing.

---

## Table of Contents
- [Features](#features)
- [Project Structure](#project-structure)
- [Requirements](#requirements)
- [Quick Start](#quick-start)
- [Environment Variables](#environment-variables)
- [Usage Examples](#usage-examples)
- [Management Scripts](#management-scripts)
- [References](#references)

---

## Features
- Deploy MinIO server and MinIO Client (mc) with Docker Compose
- Persistent storage for data and mc configuration
- Ready-to-use management scripts for user, bucket, and policy operations
- Easy environment variable configuration via `.env`

## Project Structure

```
docker-compose.yml         # Docker Compose configuration for MinIO and mc
.env                       # Environment variables for deployment
script/
  create-user.sh           # Script to create a MinIO user
  delete-bucket.sh         # Script to delete a bucket
  create-bucket.sh         # Script to create a bucket
  attach-bucket-policy.sh  # Script to attach policy to a bucket
README.md                  # This documentation
```

## Requirements
- Docker & Docker Compose (v2 recommended)
- Bash (for running scripts)
- (Optional) Git for version control

## Quick Start

1. **Clone this repository:**
	```bash
	git clone <your-repo-url>
	cd minio
	```

2. **Configure environment variables:**
	- Create `.env` to set your desired MinIO root user, password, and data paths.
	- Example:
	  ```env
	  MINIO_ROOT_USER=admin
	  MINIO_ROOT_PASSWORD=12345678
	  MINIO_DATA_PATH=./mnt/data
	  MC_CONFIG_PATH=./mnt/mc-config
	  ALIAS=minio
	  ```

3. **Start MinIO and mc services:**
	```bash
	docker compose up -d
	```

4. **Access MinIO Console:**
	- Open [http://localhost:9001](http://localhost:9001) in your browser
	- Login with the credentials from `.env`

5. **Use management scripts:**
	- Example: Create a new user
	  ```bash
	  ./script/create-user.sh <accessKey> <secretKey>
	  ```

---

## Environment Variables
All configuration is managed via the `.env` file. Key variables:

- `MINIO_ROOT_USER`         : MinIO root username (admin)
- `MINIO_ROOT_PASSWORD`     : MinIO root password
- `MINIO_DATA_PATH`         : Path for MinIO data storage (host)
- `MC_CONFIG_PATH`          : Path for mc client config (host)
- `ALIAS`                   : Alias name for MinIO in mc commands (default: minio)

---

## Usage Examples

**Create a bucket:**
```bash
./script/create-bucket.sh <bucket-name>
```

**Delete a bucket:**
```bash
./script/delete-bucket.sh <bucket-name>
```

**Create a user:**
```bash
./script/create-user.sh <accessKey> <secretKey> <policy>
```

**Attach a policy to a user:**
```bash
./script/attach-bucket-policy.sh <policy> <bucket>
```

---

## Management Scripts
Scripts in the `script/` directory automate common MinIO operations:

- `create-user.sh`    : สร้าง user ใหม่ใน MinIO และ กำหนด policy
- `create-bucket.sh`   : สร้าง bucket ใหม่
- `delete-bucket.sh`   : ลบ bucket
- `attach-bucket-policy.sh`: กำหนด policy ให้ bucket



**หมายเหตุ:**
- ทุก script ใช้ mc ผ่าน container (ไม่ต้องติดตั้ง mc บน host)
- สามารถเข้า shell ใน container mc เพื่อใช้งาน mc แบบ interactive ได้ เช่น
	```bash
	docker -it minio-mc sh
	# แล้วใช้คำสั่ง mc ได้เลย เช่น
	mc ls <alias>
	mc admin user list <alias>
	```
- ต้องกำหนด alias ให้ตรงกับที่ตั้งไว้ใน .env

---


## References
- [MinIO Documentation](https://min.io/docs/minio/linux/index.html)
- [MinIO Client (mc) Documentation](https://min.io/docs/minio/linux/reference/minio-mc.html)
- [MinIO Client (mc) GitHub](https://github.com/minio/mc?tab=readme-ov-file)
- [MinIO Docker Hub](https://hub.docker.com/r/minio/minio)
- [MinIO GitHub](https://github.com/minio/minio)

---

## License
See LICENSE file (if available) or refer to MinIO's official license.
