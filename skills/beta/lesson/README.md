# lesson

Write a single self-contained HTML file that teaches one concept from first principles: opens with a world map, climbs from real scenario -> what breaks -> why it breaks -> technical name & solution, with every claim grounded in primary sources read on the spot.

## Usage

Ask your agent:

```txt
/lesson idempotency keys
```

Or in Portuguese:

```txt
/lesson criar aula em HTML sobre backpressure em filas de mensagens
```

## Requirements

- None (writes a self-contained `lessons/<slug>.html` file using primary docs/sources read during the session).

## Example

**Input:** `/lesson idempotency keys`

**Output (`lessons/idempotency-keys.html`):**
- **World Map:** Client -> API Gateway -> Payment Service -> Ledger.
- **Scenario & Failure:** Mobile timeout triggers a retry; user gets charged twice.
- **Why It Breaks:** `POST /charges` is not naturally repeatable; network ACK loss looks identical to server failure.
- **Technical Name & Solution:** Idempotency Keys (`Idempotency-Key` header + atomic key/response store) backed by primary Stripe/RFC docs.
