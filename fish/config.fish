function fish_prompt -d "Write out the prompt"
    # Prompt de respaldo (heredado de tu config antigua)
    printf '%s@%s %s%s%s > ' $USER $hostname \
        (set_color $fish_color_cwd) (prompt_pwd) (set_color normal)
end

if status is-interactive
    # 1. Limpieza inicial
    set fish_greeting

    # 2. Inicializar Starship (Tu prompt visual)
    # Usamos || true para que si falla no rompa la terminal
    starship init fish | source || true

    # -----------------------------------------------------
    # TUS ALIAS (Recuperados de config-git)
    # -----------------------------------------------------
    alias pamcan pacman
    alias ls 'eza --icons'
    alias clear "printf '\033[2J\033[3J\033[1;1H'"
    alias q 'qs -c ii' # Tu alias para Quickshell
    alias .. 'cd ..'
    alias ... 'cd ../..'

    # -----------------------------------------------------
    # CONFIGURACIÓN DE HYPRLAND/QUICKSHELL (Nueva)
    # -----------------------------------------------------
    if test -f ~/.local/state/quickshell/user/generated/terminal/sequences.txt
        cat ~/.local/state/quickshell/user/generated/terminal/sequences.txt
    end

    # -----------------------------------------------------
    # AUTO-INICIO DE ZELLIJ (Robusto)
    # -----------------------------------------------------
    # Solo inicia si:
    # 1. Es interactivo (terminal real)
    # 2. No estamos ya dentro de Zellij (evita bucle infinito)
    # 3. No es la terminal integrada de VSCode/IDE
    if not set -q ZELLIJ
        and not set -q VSCODE_INJECTION
        and not set -q JETBRAINS_TERMINAL_COMMAND
        and type -q zellij
        # Inicia zellij y, al salir de zellij, cierra la terminal (exit)
        eval (zellij setup --generate-auto-start fish | string collect)
    end
end
