## tools-installed

| # | Tool | Verify command | Output (snippet) |
|---:|---|---|---|
| 1 | aws-cli | `aws --version` | `aws-cli/2.44.5 Python/3.15.3 Darwin/25.5.0 source/arm64` |
| 2 | curl | `curl --version` | `curl 8.7.1 (x86_64-apple-darwin25.0) libcurl/8.7.1` |
| 3 | jq | `jq --version` | `jq-1.7.1-apple` |
| 4 | python3 + pip3 | `python3 --version && python3 -m pip --version` | `Python 3.15.3`<br/>`pip 26.3 from /opt/homebrew/lib/python3.15/site-packages/pip (python 3.15)` |
| 5 | git | `git --version` | `git version 2.50.1 (Apple Git-155)` |
| 6 | node + npm | `node --version && npm --version` | `v22.7.0`<br/>`10.8.2` |
| 7 | burp-suite-community | Launch Burp Suite and verify main window and proxy listener | `v2026.12.4` |
| 8 | sqlmap | `sqlmap --version` | `1.10.12#stable` |
| 9 | jwt-tool | `python3 jwt_tool.py -h \| head -5` | `usage: jwt_tool.py [-h] [-b] [-t TARGETURL] [-r REQUEST] [-rt RATE] ...` |
| 10 | ffuf | `ffuf -V` | `ffuf version: 2.1.0-dev` |
| 11 | nuclei | `nuclei -version` | `[INF] Nuclei Engine Version: v3.11.1` |
| 12 | trufflehog | `trufflehog --version` | `trufflehog 3.100.2` |
| 13 | nmap | `nmap --version` | `Nmap version 7.993` |
| 14 | subfinder | `subfinder -version` | `[INF] Current Version: v2.17.0` |
| 15 | httpx | `httpx --version` | `[INF] Current Version: v1.13.1` |
| 16 | kubectl | `kubectl version --client` | `Client Version: v1.36.1`<br/>`Kustomize Version: v5.8.1` |
| 17 | prowler | `prowler --version` | `Prowler 5.55.0` |
| 18 | pacu | `pacu --help` | `Pacu 1.7.0` (verified using `pacu --version`) |
| 19 | sigma-cli | `sigma --version` | `4.2.0 (online pypi.org: 4.2.0)` |
| 20 | splunk-sdk-python | `python3 -m pip show splunk-sdk` | `Name: splunk-sdk`<br/>`Version: 3.0.2` | 

=============================================================================================

## sandbox-credentials-configured

~/.aws/config

[profile fambam]
region = ap-southeast-1
output = json

~/.aws/credentials

[fambam]
aws_access_key_id = test
aws_secret_access_key = ***

=============================================================================================

## first-aws-cli-test

Command:

aws --profile fambam --endpoint-url=http://localhost:4566 s3 ls

Full output:

2026-12-20 12:49:47 fambam-prototype
2026-12-20 12:49:47 fambam-user-data
2026-12-20 12:49:48 fambam-logs
2026-12-20 12:49:48 fambam-backup
2026-12-20 12:49:48 fambam-user-uploads

=============================================================================================

## first-curl-test

Command:

curl -sI http://localhost:5300/

Full response headers:

HTTP/1.1 200 OK
Vary: RSC, Next-Router-State-Tree, Next-Router-Prefetch, Accept-Encoding
link: </_next/static/media/443896d591e4f761-s.p.woff2>; rel=preload; as="font"; crossorigin=""; type="font/woff2", </_next/static/media/e4af272ccee01ff0-s.p.woff2>; rel=preload; as="font"; crossorigin=""; type="font/woff2"
X-Powered-By: Next.js
Cache-Control: private, no-cache, no-store, max-age=0, must-revalidate
Content-Type: text/html; charset=utf-8
Date: Sun, 20 Dec 2026 03:04:50 GMT
Connection: keep-alive
Keep-Alive: timeout=5

=============================================================================================

## first-burp-intercept

Successfully configured Burp Suite Community Edition with Firefox using the local proxy listener 127.0.0.1:8080. Verified HTTPS traffic interception through Burp Proxy HTTP History.

Evidence: submissions/FB-W01-01/burp-screenshot.png

=============================================================================================
