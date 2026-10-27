#!/usr/bin/bash

set -eo pipefail

insert_images () {
  sed 's/\&lt;\([^ \&<>]\+\).\(jpg\|png\|svg\|webp\|gif\)\&gt;/<img class="inserted_image" alt="\1.\2" src="\1.\2">/g'
}

insert_url_links () {
  sed 's/\&lt;\(https\?:\/\/\)\([^ \&<>]\+\)\&gt;/<a class="inserted_url_link" href="\1\2">\2<\/a>/g'
}

insert_mailto_links () {
  sed 's/\&lt;\(mailto:\)\([^ \&<>]\+@[^ \&<>]\+\)\&gt;/<a class="inserted_mailto_link" href="\1\2">\2<\/a>/g'
}

cat "$@" | insert_images | insert_url_links | insert_mailto_links

