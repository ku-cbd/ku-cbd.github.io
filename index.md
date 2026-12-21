---
title: Home
layout: default
home: true
lang: en
translation_key: home
---
<section class="home-hero">
  {% include banner.html %}
  <div class="home-intro">
    <div class="eyebrow">Research group · Copenhagen</div>
    <h1>Understanding, discovering and harnessing bacteriophages</h1>
    <div class="home-intro-row">
      <p>We combine artificial intelligence, genomics, structural biology and microbiology to discover bacteriophages, understand their biology and explore their applications across One Health.</p>
      <a class="button" href="{{ '/research/' | relative_url }}">Explore our research →</a>
    </div>
  </div>
</section>

<div class="grid">
  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/projects/' | relative_url }}" tabindex="-1" aria-hidden="true">
      <img src="{{ '/assets/images/cards/projects.jpg' | relative_url }}" alt="" width="800" height="400" decoding="async">
    </a>
    <div class="card-illustrated-body">
      <h2><a href="{{ '/projects/' | relative_url }}">Projects</a></h2>
      <p>Funded research and project results.</p>
    </div>
  </article>

  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/resources/' | relative_url }}" tabindex="-1" aria-hidden="true">
      <img src="{{ '/assets/images/cards/resources.jpg' | relative_url }}" alt="" width="800" height="400" decoding="async">
    </a>
    <div class="card-illustrated-body">
      <h2><a href="{{ '/resources/' | relative_url }}">Resources</a></h2>
      <p>Software, databases and scientific platforms.</p>
    </div>
  </article>

  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/people/' | relative_url }}" tabindex="-1" aria-hidden="true">
      <img src="{{ '/assets/images/cards/people.jpg' | relative_url }}" alt="" width="800" height="400" decoding="async">
    </a>
    <div class="card-illustrated-body">
      <h2><a href="{{ '/people/' | relative_url }}">People</a></h2>
      <p>Our group and collaborations.</p>
    </div>
  </article>
</div>

<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="editorial-band">
  <h2>Our scientific focus</h2>
  <p class="focus-lead">Phage biology and evolution, computational biodiscovery, phage and host interactions, phage engineering and translational research.</p>
  <ul class="theme-list">
    {% for item in site.research %}
      <li><a href="{{ item.url | relative_url }}">{{ item.title }}</a></li>
    {% endfor %}
  </ul>
</section>

<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="editorial-band">
  <h2 class="spotlight-heading">Featured project</h2>
  {% for project in site.projects %}
    {% if project.featured and project.lang == "en" %}
      <article class="spotlight">
        <a class="spotlight-media" href="{{ project.url | relative_url }}" tabindex="-1" aria-hidden="true">
          <img src="{{ '/assets/images/cards/muk.jpg' | relative_url }}" alt="" width="720" height="480" decoding="async">
        </a>
        <div class="spotlight-body">
          <div class="eyebrow">Funded baseline study</div>
          <h3><a href="{{ project.url | relative_url }}">{{ project.title }}</a></h3>
          <p>{{ project.subtitle }}</p>
          <div class="spotlight-footer">
            <span class="meta">{{ project.funder }} · {{ project.period }}</span>
            <a class="spotlight-link" href="{{ project.url | relative_url }}">Project overview →</a>
          </div>
        </div>
      </article>
    {% endif %}
  {% endfor %}
</section>
