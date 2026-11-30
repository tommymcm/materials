---
layout: layouts/page.njk
title: Reading
eleventyExcludeFromCollections: true
---

These books, articles and essays have been a great help to me.

{% for item in collections.reading %}

[**{{ item.data.title }}**]({{ item.url }}) *by {{ item.data.authors }}* {%-if item.data.pdf-%}&nbsp;[📄]({{ item.data.pdf }}){%-endif-%}

{% endfor %}
