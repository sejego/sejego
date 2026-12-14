---
title: Portfolio
layout: default
permalink: /portfolio/
published: true
---
<h2 style="text-align: center;">Selected projects</h2>

<div class="ProjectContainer">

	<div class="gallery">

  {% for project in site.projects %}

  {% if project.redirect %}
  <div class="projectTile{% if project.image %} projectTile--with-image{% endif %}"{% if project.image %} style="background-image: url('{{ project.image | relative_url }}');"{% endif %}>
          <a href="{{ project.redirect }}" target="_blank" rel="noopener noreferrer">
          <span class="projectTile__content">
              <h2>{{ project.title }}</h2>
              <p>{{ project.description }}</p>
          </span>
          </a>
  </div>

  {% else %}

  <div class="projectTile{% if project.image %} projectTile--with-image{% endif %}"{% if project.image %} style="background-image: url('{{ project.image | relative_url }}');"{% endif %}>
          <a href="{{ project.url | prepend: site.baseurl | prepend: site.url }}">
          <span class="projectTile__content">
              <h2>{{ project.title }}</h2>
              <p>{{ project.description }}</p>
          </span>
          </a>
  </div>

  {% endif %}

  {% endfor %}
	</div>

</div>
