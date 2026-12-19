# Two Testaments — Vercel + Supabase (no sign-in)

A static site. There is no build step. Each device picks a name ("Who is reading?"), and progress, highlights and notes for that name sync through Supabase.

## 1. Supabase (once)

1. Create a project at supabase.com. You can also use an existing project; the app only adds two tables, `progress` and `marks`.
2. Open **SQL Editor**, paste in all of `supabase-setup.sql` and click **Run**.
3. Open **Project Settings > API** and copy the **Project URL** and the **anon public** key.
4. Open `config.js` and replace `YOUR_SUPABASE_URL` and `YOUR_SUPABASE_ANON_KEY` with those two values.
   - Never use the `service_role` key here.
   - `TT_HOUSEHOLD_CODE` is already filled in with a random private code. Leave it as it is.
   - `TT_PEOPLE` holds the names shown in the picker.

## 2. Vercel

Choose one of these:

- **GitHub:** push this folder to a new repo. In Vercel, click **Add New > Project**, import the repo and click **Deploy**.
  - Leave Framework Preset as **Other**.
  - Leave the build command empty.
- **CLI:** run `npx vercel --prod` inside this folder.

## Using it

- The first time the site opens on a device, it asks **Who is reading?** Pick your name.
- To change the name on a device, go to the **About** tab and choose the other name.
- Anything ticked off on a device before a name is picked goes to the first name chosen there.

## Privacy

There are no passwords. The household code is inside `config.js`, so anyone who has your site's address could open it, choose a name and see or change the notes.

- Keep the Vercel address to the two of you.
- If you share the GitHub repo, make it private.
