#!/bin/sh

set -e

THEME_DIR=/opt/keycloak/themes/phrasea
LOGIN_CSS_DIR=$THEME_DIR/login/resources/css/phrasea
ACCOUNT_CSS_DIR=$THEME_DIR/account/resources/css/phrasea

# The stylesheet served by Phrasea (organisation theme and logo of the
# stack) styles the login pages and the Account console. On the login pages it
# replaces the built-in one entirely: the built-in rules come later in the
# cascade and would override it.
# KC_LOGIN_CSS_BACKGROUND and KC_LOGIN_CSS_LOGO_BACKGROUND, when set, override
# its background and logo: they follow the @import, so they win.
if [ -n "$KC_THEME_CSS_URL" ]; then
    {
        printf '@import url("%s");\n' "$KC_THEME_CSS_URL"
        if [ -n "$KC_LOGIN_CSS_BACKGROUND" ]; then
            printf 'html.login-pf{background:%s}\n.login-pf body{background:transparent}\n' "$KC_LOGIN_CSS_BACKGROUND"
        fi
        if [ -n "$KC_LOGIN_CSS_LOGO_BACKGROUND" ]; then
            printf '#kc-header-wrapper::before{background:%s}\n' "$KC_LOGIN_CSS_LOGO_BACKGROUND"
        fi
    } > "$LOGIN_CSS_DIR/login.css"
    printf '@import url("%s");\n' "$KC_THEME_CSS_URL" > "$ACCOUNT_CSS_DIR/account.css"
else
    BACKGROUND="${KC_LOGIN_CSS_BACKGROUND:-#f1f1f1}"
    LOGO_BACKGROUND="${KC_LOGIN_CSS_LOGO_BACKGROUND:-url('../../img/logo.png') no-repeat 40% 65%}"
    sed -e "s|##KC_LOGIN_CSS_BACKGROUND##|$BACKGROUND|g" -e "s|##KC_LOGIN_CSS_LOGO_BACKGROUND##|$LOGO_BACKGROUND|g" < "$LOGIN_CSS_DIR/login-phrasea.css" > "$LOGIN_CSS_DIR/login.css"
    : > "$ACCOUNT_CSS_DIR/account.css"
fi

exec  /opt/keycloak/bin/kc.sh "$@"
