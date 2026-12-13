function gpg-unlock -d "Give the YubiKey its PIN now, through pinentry-op, then ask for a touch"
    set -l key (git config --get user.signingkey)
    if test -z "$key"
        print-err "[gpg-unlock] git config has no user.signingkey"
        return 1
    end

    # A throwaway signature makes gpg-agent call pinentry-op unless the card already has the PIN
    gpg --local-user $key --output - --detach-sign /dev/null >/dev/null
end
