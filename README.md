# Wonder Games · Games by Age

A mobile-first web page that helps parents and teachers find **offline games and crafts to play together with children aged 2–12**. Pick an age group, see what children at that stage are developing, then filter games by group size, skills, type and source.

**Live site:** https://wonderjars1.westus3.cloudapp.azure.com/wonder-games/

The page is bilingual: tap **EN / 中文** in the top-right corner to switch between English and Chinese. Your choice, filters and favorites are saved in the browser.

| Age stage (English) | Game cards (English) | 中文界面 |
|---|---|---|
| ![Age stage](docs/screenshot-en.png) | ![Game cards](docs/games-en.png) | ![中文](docs/screenshot-zh.png) |

## What's inside

- **Four age groups**: 2–3, 4–5, 6–8 and 9–12.
- **Development at each stage**: Piaget (cognitive), Erikson (psychosocial) and Li Meijin (psychological nurturing), plus milestones for movement, thinking, language and social-emotional growth. For ages 2–5 there are also warning signs that mean you should talk to a pediatrician.
- **How adults can help**: practical tips for each age, from parenting books.
- **About 75 games and crafts**: childhood classics, games shared by parents, games from parenting books (Playful Parenting, The Whole-Brain Child, Montessori and more), crafts (paper fortune teller, pinwheel, masks, leaf tails, leaf labels) and original designs.
- **Filters**: number of players (solo, parent and child, small group, big group), skills (gross motor, fine motor, thinking, language, math, emotions, social), type (fun, adventure, challenge, numbers, emotions, crafts) and source. There is also a search box, a "Pick one for me" random pick, and favorites.

## Sources and honesty rules

- Every developmental point is tagged with its source. Ages 2–5 mainly follow the **AAP *Caring for Your Baby and Young Child***. Ages 6–12 follow the **CDC**, **MedlinePlus** and the **Children's Hospital of Philadelphia**. China's Ministry of Education *Early Learning and Development Guidelines for Children Aged 3–6* is also used.
- The Sources section lists **only sources actually cited on the page**, ordered by reference value. Each one shows what kind of source it is, why it is worth trusting, and what was taken from it.
- When several sources say the same thing, the most authoritative one is cited, and the others are shown as "Also in".
- Games designed by AI are clearly labeled, for example "AI-generated using play-therapy principles: …", with a one-line summary of how each was designed.
- Book content is paraphrased and summarized, not quoted at length.

This site is for play ideas only. It is not medical or psychological advice. If a child shows lasting emotional distress, withdrawal or clear developmental delay, please talk to a pediatrician or a qualified child mental health professional.

## Project structure

```
index.html                      the whole site: HTML, CSS, JS and data in one file, no build step
docs/                           screenshots for this README
deploy/deploy.sh                uploads index.html to the server
deploy/nginx-wonder-games.conf  nginx location block for /wonder-games/
```

All text lives in `index.html`. The Chinese content is in the `AGES`, `G` (games), `LINK` and `USED` (sources) arrays. English translations are in the `EN` map, keyed by the Chinese text, and interface labels are in `U`. When you add or change Chinese text, add the matching entry to `EN`.

## Run locally

Open `index.html` in a browser. Nothing to install.

## Deploy

The site is served by nginx on an Azure VM under the `/wonder-games/` path. Other sites on that server are not touched.

```bash
bash deploy/deploy.sh
```

- `deploy/deploy.sh` uploads `index.html` to `/opt/wonder-games/web` on the server (needs SSH key access).
- `deploy/nginx-wonder-games.conf` is the location block added to the existing nginx site (already in place).
