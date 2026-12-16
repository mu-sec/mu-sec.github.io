---
layout: archive
title: "Publications"
permalink: /publications/
author_profile: true
description: "Research by Yilin Li on mobile and systems security, including ShadowPay (IEEE TIFS), Android NFC (USENIX Security), and residential proxies (ACM CCS)."
---

<ol class="publication-list">
  {% for paper in site.data.publications %}
  <li class="publication-item" id="{{ paper.id }}">
    <p class="publication-title">{{ paper.title | escape }}</p>
    <p class="publication-authors">
      {%- for author in paper.authors -%}
        {%- unless forloop.first -%}
          {%- if paper.authors.size > 2 or forloop.last == false -%},{%- endif -%}
          {% if forloop.last %} and {% else %} {% endif %}
        {%- endunless -%}
        {%- if author == site.author.publication_name -%}<strong>{{ author | escape }}</strong>{%- else -%}{{ author | escape }}{%- endif -%}
      {%- endfor -%}.
    </p>
    <div class="publication-details">
      <div>
        <p class="publication-venue">
          {%- if paper.rank %}<span class="rank-label">{{ paper.rank }}</span> {% endif -%}
          {% if paper.conference %}In {% endif %}{{ paper.venue | escape }}, {{ paper.details | escape }}{% if paper.published_on %}, <time datetime="{{ paper.published_on }}">{{ paper.published_on | date: "%B %-d, %Y" }}</time>{% endif %}.
        </p>
        {% if paper.publisher_url or paper.pdf or paper.artifact_appendix %}
        <p class="publication-links">
          {% if paper.publisher_url %}[<a href="{{ paper.publisher_url | escape }}">{{ paper.publisher | default: "Publisher" | escape }}</a>]{% endif %}
          {% if paper.pdf %}[<a href="{{ paper.pdf | escape }}">PDF</a>]{% endif %}
          {% if paper.artifact_appendix %}[<a href="{{ paper.artifact_appendix | escape }}">Artifact Appendix</a>]{% endif %}
        </p>
        {% endif %}
      </div>
      {% if paper.badges %}
      {% assign badge_names = paper.badges | map: 'name' | join: ', ' %}
      <a class="publication-badges" href="{{ paper.artifact_appendix | escape }}"
         title="{{ paper.badge_label | escape }}: {{ badge_names | escape }}"
         aria-label="{{ paper.badge_label | escape }}: {{ badge_names | escape }} (Artifact Appendix)">
        {% for badge in paper.badges %}
        <img src="{{ badge.image | prepend: '/images/' | relative_url }}" width="76" height="76" alt="{{ badge.name | escape }}">
        {% endfor %}
      </a>
      {% endif %}
    </div>
  </li>
  {% endfor %}
</ol>

<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@graph": [
    {% for paper in site.data.publications %}
    {
      "@type": "ScholarlyArticle",
      "@id": {{ page.url | absolute_url | append: '#' | append: paper.id | jsonify }},
      "headline": {{ paper.title | jsonify }},
      "isPartOf": { "@type": "{% if paper.conference %}Book{% else %}Periodical{% endif %}", "name": {{ paper.venue | jsonify }} },
      {% if paper.published_on %}
      "datePublished": {{ paper.published_on | jsonify }},
      {% endif %}
      {% if paper.publisher_url %}
      "sameAs": {{ paper.publisher_url | jsonify }},
      {% endif %}
      {% if paper.badges %}
      "award": {{ paper.badges | map: 'name' | jsonify }},
      {% endif %}
      "author": [
        {% for author in paper.authors %}
        {
          "@type": "Person",
          {% if author == site.author.publication_name %}
          "@id": {{ '/' | absolute_url | append: '#person' | jsonify }},
          "url": {{ '/' | absolute_url | jsonify }},
          {% endif %}
          "name": {{ author | jsonify }}
        }{% unless forloop.last %},{% endunless %}
        {% endfor %}
      ]
    }{% unless forloop.last %},{% endunless %}
    {% endfor %}
  ]
}
</script>
