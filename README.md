# Ivy updates

The update source for Ivy, a light Debian-based desktop for old iMacs. Ivy systems receive
these packages automatically. Packages are signed with Ivy's key (`ivy-archive-keyring.gpg`).

- `ivy-desktop`: the desktop, Ivy Assistant, Ivy Settings and the look
- `ivy-imac2010`, `ivy-imac2012`: drivers and fixes for each iMac model

An Ivy system installed before these packages existed switches over with:

    curl -fsSL https://maksovnik.github.io/ivy-updates/install.sh | sudo sh
