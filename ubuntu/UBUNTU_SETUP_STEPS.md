# Ubuntu Setup — Beginner Checklist

## A. Install Ubuntu

Use Ubuntu 22.04 LTS or 24.04 LTS 64-bit. A VM is fine if Ubuntu is mandatory but you do not want to replace Windows.

Recommended VM allocation: 4–8 CPU cores, 8–16 GB RAM, 40–60 GB free disk.

## B. Copy the project

Extract the ZIP into your Ubuntu home folder, for example:

```bash
mkdir -p ~/healthcare_bigdata_project
```

Then copy/extract the project there.

## C. Open Terminal

```bash
cd ~/healthcare_bigdata_project
chmod +x ubuntu/scripts/*.sh
```

## D. Install Docker

```bash
./ubuntu/scripts/00_install_docker.sh
```

If you were added to the `docker` group, log out and log back in once.

Test:

```bash
docker run hello-world
docker compose version
```

## E. Start everything

```bash
./ubuntu/scripts/01_start_stack.sh
```

## F. Generate data

```bash
./ubuntu/scripts/02_generate_data.sh
```

## G. Load HDFS

```bash
./ubuntu/scripts/03_load_hdfs.sh
```

## H. Hive

```bash
./ubuntu/scripts/04_run_hive.sh
```

## I. MapReduce

```bash
./ubuntu/scripts/05_run_mapreduce.sh
```

## J. Spark

```bash
./ubuntu/scripts/06_run_spark.sh
```

## K. MongoDB

```bash
./ubuntu/scripts/07_load_mongodb.sh
```

## L. Dashboard

```bash
./ubuntu/scripts/08_start_dashboard.sh
```

Open the dashboard in Firefox/Chrome:

http://localhost:8501

## M. Check the whole system

```bash
./ubuntu/scripts/09_check.sh
```

## N. Stop

```bash
./ubuntu/scripts/99_stop_stack.sh
```

Do not use real patient information. This project is for synthetic academic data.
