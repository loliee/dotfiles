function yubikey-lock --argument-names state -d "Lock the screen when the YubiKey is unplugged: on, off, or nothing to show the state"
    switch "$state"
        case on off
            set -l action 0
            test $state = on; and set action 1
            # Both values, as System Settings writes them (macOS 27.3)
            defaults write com.apple.screensaver tokenRemovalAction -int $action
            defaults -currentHost write com.apple.screensaver tokenRemovalAction -int $action
        case ''
        case '*'
            print-err "Usage: yubikey-lock [on|off]"
            return 1
    end

    if test "$(defaults -currentHost read com.apple.screensaver tokenRemovalAction 2>/dev/null)" = 1
        print-success "on: unplugging the YubiKey locks the screen"
    else
        print-warn "off: unplugging the YubiKey leaves the session open"
    end
end
