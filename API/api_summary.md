# API Summary

**Author:** Aashi Jain | **Roll No:** 2601420011

## What is a REST API?

A REST API lets one program talk to another over the internet using normal web requests (like the ones a browser makes). The client asks for a resource at a URL, such as a GitHub user's profile, and the server sends back the data, usually as JSON. Each request is independent, so the server does not need to remember the previous one.

## HTTP status codes observed

| Code | Meaning |
|---|---|
| **200 OK** | The request worked and the server returned the data I asked for (for example, my GitHub profile or the list of posts). |
| **404 Not Found** | The server is working but the URL or resource does not exist (for example, requesting a GitHub username that does not exist). |

## The jq filter I used

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

| Part | What it does |
|---|---|
| `cat API/github_profile.json` | Prints the saved JSON file so it can be piped into jq. |
| `\|` | Sends that output to jq as input. |
| `jq '...'` | Runs the filter given in quotes on the JSON. |
| `{ ... }` | Builds a new JSON object containing only the fields I choose. |
| `name:.name` | Creates a key `name` whose value is the `name` field from the profile. |
| `repos:.public_repos` | Creates a key `repos` from the `public_repos` field. |
| `followers:.followers` | Creates a key `followers` from the `followers` field. |
| `joined:.created_at` | Creates a key `joined` from the `created_at` field (account creation date). |

I also used `jq length` on `API/sample_posts.json` to count the items in the posts array.
