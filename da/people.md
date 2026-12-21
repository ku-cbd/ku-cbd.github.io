---
title: Personer og samarbejder
layout: default
permalink: /da/people/
lang: da
translation_key: people
---
Vores forskning samler bioinformatisk, eksperimentel, klinisk og veterinærfaglig ekspertise.

{% assign leaders = site.people | where: "group", "leader" | sort: "order" %}
{% if leaders.size > 0 %}
<section class="project-section">
  <h2 class="project-section-title">Gruppeleder</h2>
  <div class="grid grid-people">
    {% for item in leaders %}
      <article class="card card-person">
        {% if item.image %}<img class="card-portrait" src="{{ item.image | relative_url }}" alt="{{ item.title | escape }}" width="96" height="96" decoding="async">{% endif %}
        <div class="card-person-body">
          <h3><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h3>
          <p>{{ item.summary }}</p>
        </div>
      </article>
    {% endfor %}
  </div>
</section>
{% endif %}

{% assign members = site.people | where: "group", "member" | sort: "order" %}
{% if members.size > 0 %}
<section class="project-section">
  <h2 class="project-section-title">Gruppemedlemmer</h2>
  <ul class="project-list">
    {% for item in members %}
      <li class="project-item person-row">
        <div class="person-row-main">
          {% if item.image %}<img class="person-row-portrait" src="{{ item.image | relative_url }}" alt="{{ item.title | escape }}" width="48" height="48" decoding="async">{% endif %}
          <div class="project-main">
            <h3><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h3>
            {% if item.summary %}<p class="project-subtitle">{{ item.summary }}</p>{% endif %}
          </div>
        </div>
        <div class="project-meta">
          <a class="project-arrow" href="{{ item.url | relative_url }}" aria-label="Profil for {{ item.title | escape }}">Profil →</a>
        </div>
      </li>
    {% endfor %}
  </ul>
</section>
{% endif %}

{% assign guests = site.people | where: "group", "guest" | sort: "order" %}
{% if guests.size > 0 %}
<section class="project-section">
  <h2 class="project-section-title">Gæstemedlemmer</h2>
  <ul class="project-list guest-list">
    {% for item in guests %}
      <li class="guest-item">
        <a href="{{ item.url | relative_url }}">{{ item.title }}</a>
      </li>
    {% endfor %}
  </ul>
</section>
{% endif %}

<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="editorial-band">
  <ul>
    <li><a href="{{ '/da/student-projects/' | relative_url }}">Studenterprojekter (bachelor og speciale)</a></li>
    <li><a href="{{ '/da/collaborators/' | relative_url }}">Samarbejdspartnere</a></li>
    <li><a href="https://globe.ku.dk/research/hologenomics/sicheritz-group/">Officiel KU-gruppe- og medarbejderoversigt</a></li>
  </ul>
</section>
