# Layan’s Little Universe ♡

A shared keepsake space for Leo and Layan.

## Current build

- Pastel galaxy interface designed for mobile first.
- Separate Leo (blue) and Layan (pink) entry screens.
- Four rooms: Wish Sky, Our Songs, Memory Gallery, Letters & Notes.
- Add, pin, and delete entries; chronological timeline and author filter.
- Current version saves entries in the browser's local storage.

## Important: shared sync is not active yet

The current published front end is a working local prototype. Data is saved only in the browser/device where it is entered. It does **not** yet sync between Leo's and Layan's devices.

To enable real shared access, we still need a Supabase project, two authenticated user accounts, secure membership setup, private photo storage, and the client-side sync integration. The SQL starting schema is in `supabase/schema.sql`. Do not put a Supabase service-role key or an OpenAI secret key in this public repository.

The entry codes are a convenience gate in this prototype, not secure server-side authentication. They must not be treated as protection for private data until real authentication is connected.

## Deployment

GitHub Actions deploys the contents of this repository to GitHub Pages on every push to `main`. The public site URL is:

https://leoluna-8787877.github.io/LayanLeo/

If Pages has not been enabled for this repository, enable it in Settings → Pages and select GitHub Actions as the build and deployment source.
