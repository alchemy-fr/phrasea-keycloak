#!/bin/sh

set -e

THEME_DIR=/opt/keycloak/themes/phrasea
LOGIN_CSS_DIR=$THEME_DIR/login/resources/css/phrasea
ACCOUNT_CSS_DIR=$THEME_DIR/account/resources/css/phrasea

# The stylesheet served by Phrasea (organisation theme and logo of the
# stack) styles the login pages and the Account console. On the login pages it
# replaces the built-in one entirely: the built-in rules come later in the
# cascade and would override it.
if [ -n "$KC_THEME_CSS_URL" ]; then
    printf '@import url("%s");\n' "$KC_THEME_CSS_URL" > "$LOGIN_CSS_DIR/login.css"
    printf '@import url("%s");\n' "$KC_THEME_CSS_URL" > "$ACCOUNT_CSS_DIR/account.css"
else
    sed -e "s|##KC_LOGIN_CSS_BACKGROUND##|$KC_LOGIN_CSS_BACKGROUND|g" -e "s|##KC_LOGIN_CSS_LOGO_BACKGROUND##|$KC_LOGIN_CSS_LOGO_BACKGROUND|g" < "$LOGIN_CSS_DIR/login-phrasea.css" > "$LOGIN_CSS_DIR/login.css"
    : > "$ACCOUNT_CSS_DIR/account.css"
fi

exec  /opt/keycloak/bin/kc.sh "$@"
