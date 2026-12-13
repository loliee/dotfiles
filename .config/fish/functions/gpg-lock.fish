function gpg-lock -d "Make the YubiKey forget its PIN, and gpg-agent its cached passphrases"
    gpgconf --reload gpg-agent
    # A new scdaemon selects the OpenPGP applet again, which drops the PIN the card had verified
    gpgconf --kill scdaemon
end
