#!/bin/sh

set -e

CSS_DIR=/opt/keycloak/themes/phrasea/login/resources/css/phrasea

# The stylesheet served by Phrasea (organisation theme of the stack) replaces
# the built-in one entirely: the built-in rules come later in the cascade and
# would override it.
if [ -n "$KC_LOGIN_THEME_CSS_URL" ]; then
    printf '@import url("%s");\n' "$KC_LOGIN_THEME_CSS_URL" > "$CSS_DIR/login.css"
else
    sed -e "s|##KC_LOGIN_CSS_BACKGROUND##|$KC_LOGIN_CSS_BACKGROUND|g" -e "s|##KC_LOGIN_CSS_LOGO_BACKGROUND##|$KC_LOGIN_CSS_LOGO_BACKGROUND|g" < "$CSS_DIR/login-phrasea.css" > "$CSS_DIR/login.css"
fi

exec  /opt/keycloak/bin/kc.sh "$@"
