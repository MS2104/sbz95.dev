# Blog

The blog is built with Jekyll. The rest of the site is plain HTML.
The host (mdsr.nl) serves the files exactly as they are pushed, so the blog
is built on your computer and the built pages are committed.

## Write a new post

1. Add a file to `_blog/_posts/` named `YYYY-MM-DD-short-name.md`,
   for example `2026-12-05-netcode-devlog.md`.
2. Start it with:

   ```
   ---
   title: "Netcode devlog #1"
   date: 2026-12-05
   ---
   ```

   Then write the post in Markdown below it. The first paragraph is the
   preview on the blog page.
3. From the site folder, run `ruby _blog/build.rb`.
   It writes `blog.html` and `blog/short-name.html`.
4. Open `blog.html` in your browser to check it, then commit and push
   (`git push host main` publishes it).

The post's address is `https://mdsr.nl/blog/short-name.html`.

## Optional front matter

- `description:` text for search results and link previews
  (default: the first paragraph)
- `summary:` preview text on the blog page (default: the first paragraph)
- `image:` link preview image, such as `/assets/img/stills/tower-defense.jpg`
- `head_title:` a shorter title for the browser tab

## Images in a post

Posts live in `blog/`, so start image paths with `../`:

```
![Gun system in action](../assets/img/my-screenshot.png)
```

## Files

- `_posts/` the posts
- `_layouts/post.html` the page around every post
- `blog.html` the blog list page (Liquid template)
- `build.rb` builds and copies the result to the site root

Do not edit `blog.html` or `blog/*.html` in the site root by hand.
They are overwritten on every build.

First time on a new computer: `gem install jekyll`.
