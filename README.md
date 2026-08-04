# Server Performance Stats

A simple Bash script to analyze basic Linux server performance.

## Features

- Total CPU usage
- Total memory usage (Used vs Free with percentage)
- Total disk usage (Used vs Free with percentage)
- Top 5 processes by CPU usage
- Top 5 processes by memory usage

## Requirements

- Linux / WSL
- Bash

## Usage

Clone this repository:

```bash
git clone https://github.com/yourusername/server-performance-stats.git
cd server-performance-stats
```

Make the script executable:

```bash
chmod +x server-stats.sh
```

Run:

```bash
./server-stats.sh
```

## Example Output

```text
====================================
      SERVER PERFORMANCE STATS
====================================

CPU Usage
---------
Total CPU Usage : 1.1%

Memory Usage
------------
Total Memory : 2880 MB
Used Memory  : 1031 MB (35.80%)
Free Memory  : 1467 MB

Disk Usage
----------
Total Disk : 1007G
Used Disk  : 2.1G (1%)
Free Disk  : 954G
```

## Project URL

https://roadmap.sh/projects/server-stats