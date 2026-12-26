---
layout: page
permalink: /publications/
title: 论文
nav: true
nav_order: 2
---

<!-- _pages/publications.md -->

<!-- Bibsearch Feature -->

{% include bib_search.liquid %}

<div class="publications">

{% bibliography --group_by paper_type,year --group_order ascending,descending %}

</div>
