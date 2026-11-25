// Reference bookmarklet — readable source.
//
// Runs in YOUR browser on a page YOU are looking at (a pin, a Behance
// project, a Dribbble shot, any site). It reads the page's own share
// metadata and downloads one small JSON file: ref-<site>-<id>.json.
// It sends nothing anywhere and fetches nothing.
//
// Then save the image yourself (right-click → Save image as…) into the
// same folder, keeping the browser's filename, and run:
//   tools/reference-collect.py import <that folder>
//
// Install: create a bookmark whose URL is the one-line version printed by
//   tools/reference-collect.py bookmarklet
(function () {
  var m = function (k) {
    var e = document.querySelector('meta[property="' + k + '"],meta[name="' + k + '"]');
    return e ? (e.getAttribute('content') || '').trim() : '';
  };
  var h = location.hostname;
  var site = /pinterest\.|pin\.it/.test(h) ? 'pinterest'
           : /behance\.net/.test(h) ? 'behance'
           : /dribbble\.com/.test(h) ? 'dribbble'
           : h.replace(/^www\./, '');
  var id = (location.pathname.match(/\d{4,}/) || [String(Date.now())])[0];
  var data = {
    url: location.href,
    site: site,
    title: m('og:title') || m('twitter:title') || document.title,
    author: m('author') || m('article:author') || m('pinterestapp:pinner') || m('twitter:creator'),
    description: m('og:description') || m('description'),
    image_url: m('og:image') || m('twitter:image'),
    saved_at: new Date().toISOString(),
    note: prompt('What do you like about it? (layout, color, type… or leave empty)') || ''
  };
  var a = document.createElement('a');
  a.href = URL.createObjectURL(new Blob([JSON.stringify(data, null, 2)], { type: 'application/json' }));
  a.download = 'ref-' + site.replace(/[^a-z0-9]+/gi, '-') + '-' + id + '.json';
  document.body.appendChild(a); a.click(); a.remove();
  if (!data.image_url) alert('No preview image on this page. Take a screenshot and save it next to the JSON.');
})();
