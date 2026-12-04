"""
Author: Aashi Jain (Roll No: 2601420011)
Fetches API data and saves it into the API/ folder.

  1. GitHub profile      -> API/github_profile.json
  2. JSONPlaceholder posts -> API/sample_posts.json

Run from the repo root:  python3 API/api_fetch.py
"""
import json
import os
import urllib.request

GITHUB_USERNAME = "ashij-28"   # change if your GitHub username is different
API_DIR = os.path.dirname(os.path.abspath(__file__))


def fetch(url):
    # GitHub's API rejects requests that have no User-Agent header
    req = urllib.request.Request(url, headers={"User-Agent": "DeveloperPortfolio-script"})
    with urllib.request.urlopen(req, timeout=15) as response:
        print(f"GET {url} -> HTTP {response.status}")
        return json.loads(response.read().decode())


def save(data, filename):
    path = os.path.join(API_DIR, filename)
    with open(path, "w", encoding="utf-8") as f:
        json.dump(data, f, indent=2)
    print(f"Saved {path}")


try:
    profile = fetch(f"https://api.github.com/users/{GITHUB_USERNAME}")
    save(profile, "github_profile.json")
    print("Name     :", profile.get("name"))
    print("Repos    :", profile.get("public_repos"))
    print("Followers:", profile.get("followers"))
    print("Joined   :", profile.get("created_at"))

    posts = fetch("https://jsonplaceholder.typicode.com/posts")
    save(posts, "sample_posts.json")
    print("Number of posts:", len(posts))
except Exception as e:
    print("API Error:", e)
