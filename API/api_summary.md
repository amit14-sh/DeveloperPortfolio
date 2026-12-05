# API Summary

## What is a REST API?
A REST API lets one program ask another program for data over the internet using normal web requests. You send a request to a URL and the server sends back data, usually as JSON.

## HTTP status codes observed
- **200:** the request worked and the data came back.
- **404:** the server could not find what was requested, for example a wrong URL.

## jq filter used
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`
- `jq` reads and filters JSON.
- `{ ... }` builds a new, smaller JSON object.
- `name:.name` takes the `name` field and keeps it under the key `name`.
- `.public_repos`, `.followers` and `.created_at` pick those fields from my GitHub profile data.
