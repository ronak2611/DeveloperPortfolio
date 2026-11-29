cat > API/api_summary.md << 'EOF'
# API Summary

## What is a REST API?
A REST API is a way for two programs to exchange data over the internet using normal HTTP requests. A client sends a request to a URL, such as a GET request, and the server replies with data, usually in JSON format. Each URL points to a specific resource, like a user profile or a list of posts.

## HTTP Status Codes Observed
- **200**: The request was successful and the server returned the data. I got this when I fetched my GitHub profile (`ronak2611`).
- **404**: The requested resource was not found. I got this when I requested a GitHub user that does not exist.

## jq Filter Used
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `.name`: reads the `name` field from the profile JSON.
- `.public_repos`: reads the number of public repositories.
- `.followers`: reads the number of followers.
- `.created_at`: reads the date and time the account was created.
- `{ key: .field }`: the curly braces build a new, smaller JSON object with my own key names (`name`, `repos`, `followers`, `joined`), so only these four values are shown instead of the whole response.

## Other jq Command
`jq length` counts the items in the JSON array. On `sample_posts.json` it printed 100, meaning JSONPlaceholder returned 100 posts.
