ASHVIKA'S 5TH BIRTHDAY INVITATION - HOW TO USE

FILES
 index.html          the invitation (photos are built in)
 photo1.jpg          blue gown photo (only used for the WhatsApp link preview)
 photo2.jpg          red outfit photo
 supabase-setup.sql  creates the wishes table with security rules

1. SUPABASE (so birthday wishes are saved)
 - Create a free project at supabase.com
 - SQL Editor > New query > paste supabase-setup.sql > Run
 - Project Settings > API: copy the Project URL and the "anon public" key
 - Open index.html in a text editor, find the CONFIG lines near the bottom,
   paste both inside the quotes. Never use the service_role key.
 - Read wishes later in Table Editor > birthday_wishes

2. TEST
 - Run "python3 -m http.server" in this folder, open http://localhost:8000
 - Check envelope, scratch card, countdown, calendar, map, cake, wish form

3. PUBLISH FREE
 - Netlify: drag this folder onto app.netlify.com/drop
   (or GitHub Pages: upload the files, then Settings > Pages)
 - After it is live, in index.html change
   <meta property="og:image" content="photo1.jpg">
   to the full address, e.g. https://yoursite.netlify.app/photo1.jpg
   then re-upload, so WhatsApp shows the photo preview.

4. CHECK BEFORE SHARING
 Sunday, 7th February 2027, 11:00 AM IST | Smart Connect, Newtown
 Map link: https://maps.app.goo.gl/khzyHpkdRWpkBdVEA
