# Games by Age

A mobile-first, single-page site: pick a child's age group (2–3, 4–5, 6–8, 9–12), read about that stage's development, then filter offline games and crafts by group size, skills, type and source.

- Everything lives in one file, `index.html`; no build step.
- Live site: https://wonderjars1.westus3.cloudapp.azure.com/wonder-games/

## Deploy

The site is served by nginx on the same Azure VM as PrepWise, under the `/wonder-games/` path. The other sites on that server are not touched.

```bash
bash deploy/deploy.sh
```

- `deploy/deploy.sh` uploads `index.html` to `/opt/wonder-games/web` on the server (needs SSH key access).
- `deploy/nginx-wonder-games.conf` is the location block added to the existing nginx site (already in place).
