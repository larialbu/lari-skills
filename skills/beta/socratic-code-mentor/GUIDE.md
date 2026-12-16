# Socratic Mentoring Question Bank

Never give the patched code upfront. Pick the question style that matches the bug or smell:

## Front-End & State
- **Missing loading/error state:** "On line 18, `fetch()` runs inside `useEffect`. What does the user see while the request is in flight, or if the network fails?"
- **Derived state duplication:** "You store both `items` and `totalCount` in state. What happens if another function updates `items` and forgets to update `totalCount`?"
- **Semantic HTML / Accessibility:** "You used a `<div onClick={...}>` for the submit action. What happens if someone navigates this form using only the `Tab` and `Enter` keys?"

## APIs & Back-End
- **Status codes & contracts:** "This endpoint returns `200 OK` with `{ error: 'Not found' }`. If a client checks `response.ok` before parsing JSON, what will it assume?"
- **Input validation:** "Where is `req.body.email` validated before hitting the database? What happens if a client sends `null` or a 10,000-character string?"
- **Async / N+1 queries:** "Inside this `for` loop you `await` a DB query per item. How many round-trips happen when the list has 200 items?"

## Clean Code & Testing
- **Single responsibility:** "This function parses CSV, validates rules, and sends an email. If you wanted to unit-test only the validation rule, what would get in your way?"
