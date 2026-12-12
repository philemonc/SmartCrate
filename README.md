# SmartCrate

**A peer-to-peer lending marketplace where neighbours lend each other tools, appliances, furniture and books, with an auction-style bidding system to decide who borrows each item.**

Built with PHP, PostgreSQL, Bootstrap and jQuery. Runs with a single `docker compose up`.

![Browse items up for bidding](docs/screenshots/04-browse-items.png)

---

## Features

- **Share items**: list something you own as *free* or *for a fee*, with pick-up and return locations.
- **Browse and search**: filter available items by category (tools, appliances, furniture, books) or search by name.
- **Bid**: bid on several items at once and track each bid as *Pending* or *Successful*.
- **Pick a winner**: owners review all bids on their items and choose the winner. The app then creates the loan, marks the item unavailable and closes the losing bids.
- **Loan tracking**: see which items you have lent out and to whom, and which items you have borrowed, with borrow and return dates.
- **Admin console**: search, edit and delete any user or item, create users (including other admins), and see totals for users, items and transactions.

## Screenshots

| Login | Your shared items |
| --- | --- |
| ![Login](docs/screenshots/01-login.png) | ![Lent-out items](docs/screenshots/03-my-items.png) |

| Confirm your bids | Your bids |
| --- | --- |
| ![Confirm bids](docs/screenshots/09-place-bids.png) | ![Bid status](docs/screenshots/06-my-bids.png) |

| Select winning bids (owner) | Share a new item |
| --- | --- |
| ![Select winning bids](docs/screenshots/05-select-winning-bids.png) | ![Create item](docs/screenshots/08-share-item.png) |

| Borrowed items | Register |
| --- | --- |
| ![Borrowed items](docs/screenshots/07-borrowed.png) | ![Register](docs/screenshots/02-register.png) |

**Admin console**

![Admin console](docs/screenshots/10-admin.png)

## Quick start (Docker)

You need [Docker](https://docs.docker.com/get-docker/) with Docker Compose.

```bash
git clone https://github.com/philemonc/SmartCrate.git
cd SmartCrate
docker compose up -d --build
```

Open **http://localhost:8080** and sign in with one of the demo accounts. Every demo password is `password`.

| Account | Role | Good for trying |
| --- | --- | --- |
| `alice@example.com` | Member | Items lent out, bids to pick from, a borrowed item |
| `ben@example.com` | Member | Browsing and bidding |
| `admin@example.com` | Admin | The admin console (**Administrator** button on the home page) |

To stop the app, run `docker compose down`. To also wipe the database and reload the demo data, run `docker compose down -v`.

### Configuration

Set these in your shell or in a `.env` file next to `docker-compose.yml`:

| Variable | Default | Purpose |
| --- | --- | --- |
| `APP_PORT` | `8080` | Port the app is served on |
| `DB_PASSWORD` | `smartcrate` | PostgreSQL password, used by both containers |

## Architecture

```
┌────────────┐   HTTP    ┌──────────────────────────┐   libpq   ┌──────────────────┐
│  Browser   │ ────────▶ │ web: Apache + PHP 8.3    │ ────────▶ │ db: PostgreSQL 16│
└────────────┘  :8080    │ (php:8.3-apache, pgsql)  │   :5432   │ schema + seed    │
                         └──────────────────────────┘           └──────────────────┘
```

- **`web`** is built from the [`Dockerfile`](Dockerfile). It reads its database settings from environment variables ([`includes/dbconnect.php`](includes/dbconnect.php)).
- **`db`** loads [`ProjectDDL.sql`](ProjectDDL.sql) (schema) and [`docker/db/02-seed.sql`](docker/db/02-seed.sql) (demo data) the first time it starts, and stores data in the `db-data` volume.

### Data model

| Table | Purpose |
| --- | --- |
| `member` | Users, with an `adminFlag` for administrators |
| `item` | Items for loan: category, free or fee, locations, availability |
| `bidding` | One bid per member per item, with `successbid` and `pendingstatus` flags |
| `loan` | Completed matches between borrower and lender, with a `CHECK (returnDate >= borrowDate)` constraint |

Foreign keys use `ON DELETE CASCADE`, so removing a member or an item cleans up their bids and loans.

## Project background

SmartCrate was built by Group 9 as a project for **CS2102 Database Systems** at the National University of Singapore. It originally ran on a Bitnami WAPP stack (Windows, Apache, PostgreSQL, PHP).

To containerise it, I made these changes:

- Database settings are read from environment variables instead of being hard-coded.
- The app now runs on PHP 8.3 (it was written for PHP 5/7). A guard around `pg_free_result()` and a few null checks fix the errors PHP 8 raises.
- `retrieveInfo.php` is now `retrieveinfo.php`, so links work on Linux, where filenames are case-sensitive.
- Fixed a stylesheet typo (`type="text.css"`) that left six pages unstyled.
- Fixed the admin *Select Item* and *Select User* actions, which opened an empty edit form.
- Added demo seed data.

> **Note:** This is a student project kept close to its original form. It stores passwords in plain text, builds SQL queries by string concatenation, and only hides the admin pages instead of restricting access to them, so do not deploy it with real user data.

## Running without Docker

1. Install a PHP and PostgreSQL stack (for example Bitnami WAPP or LAPP) with the `pgsql` PHP extension enabled, and set `output_buffering = 4096` in `php.ini`.
2. Create a database named `shareapp` and run `ProjectDDL.sql` (optionally followed by `docker/db/02-seed.sql`).
3. Set `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER` and `DB_PASSWORD`, or edit the defaults in `includes/dbconnect.php`.
4. Serve the project folder from Apache.
