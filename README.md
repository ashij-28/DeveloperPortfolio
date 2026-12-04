# DeveloperPortfolio

**Name:** Aashi Jain
**Roll No:** 2601420011
**Course:** B.Tech Computer Science and Engineering (Data Science)
**University:** K.R. Mangalam University
**Batch:** 2026–2030

**GitHub:** [github.com/ashij-28](https://github.com/ashij-28)
**LinkedIn:** [linkedin.com/in/aashi-jain-089549432](https://www.linkedin.com/in/aashi-jain-089549432)
**Portfolio website:** [ashij-28.github.io/DeveloperPortfolio](https://ashij-28.github.io/DeveloperPortfolio)

## About This Repository

This is my first-semester Computer Science Foundations capstone. It collects evidence from all four labs: Linux commands and system documentation, Bash automation scripts, a Git repository with REST API interaction, and a professional developer portfolio.

## Repository Structure

```
DeveloperPortfolio/
├── Linux/          Q1 – System profile and Linux command outputs
├── ShellScripts/   Q2 – Bash automation scripts
├── API/            Q3 – API response JSON and Python script
├── Portfolio/      Q4 – Resume PDF, roadmap, LinkedIn images
├── Screenshots/    Supporting screenshots for all sections
├── index.html      GitHub Pages portfolio website
└── README.md
```

## Project Sections

### Q1: Linux Commands & System Documentation (`Linux/`)
- [`system_profile.md`](Linux/system_profile.md): hardware/OS specification table and the binary conversion section (75 → binary, 110101 → decimal)
- [`commands_output.txt`](Linux/commands_output.txt): output of `ls -la ~`, `ps aux | head -10`, `df -h` and `free -h`
- [`generate_profile.sh`](Linux/generate_profile.sh): script that collects the specs and writes the two files above

### Q2: Shell Scripting & Automation (`ShellScripts/`)
- [`sysinfo.sh`](ShellScripts/sysinfo.sh): formatted system report (header, CPU, memory, top 3 processes, footer); output in `sysinfo_output.txt`
- [`backup.sh`](ShellScripts/backup.sh): creates a timestamped `.tar.gz` backup in `~/DeveloperPortfolio_Backups/` and logs each run
- [`calculator.sh`](ShellScripts/calculator.sh): extra practice script using arithmetic and `case`

### Q3: GitHub Repository & API Interaction (`API/`)
- [`api_fetch.py`](API/api_fetch.py): fetches my GitHub profile and JSONPlaceholder posts
- `github_profile.json` and `sample_posts.json`: saved API responses
- [`api_summary.md`](API/api_summary.md): REST API explanation, HTTP status codes and the `jq` filter explained

### Q4: Developer Portfolio & Career Roadmap (`Portfolio/`)
- [`resume.pdf`](Portfolio/resume.pdf): one-page technical resume
- [`learning_roadmap.md`](Portfolio/learning_roadmap.md): semester-wise roadmap, specialisation track and certification goal
- LinkedIn and GitHub profile screenshots (below)
- [`index.html`](index.html): GitHub Pages portfolio website

## Screenshots

### Backup script demo
![Backup demo](Screenshots/backup_demo.png)

### GitHub profile
![GitHub profile](Screenshots/github_profile.png)

### LinkedIn profile
![LinkedIn profile](Screenshots/linkedin_profile.png)

## Technologies and Tools

Linux, Bash, Python, JSON, curl, jq, Git and GitHub, GitHub Pages, Markdown, HTML/CSS, Visual Studio Code
