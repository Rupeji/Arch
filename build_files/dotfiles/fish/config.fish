set fish_greeting

# Añadir binarios compartidos del sistema
fish_add_path "/usr/bin"

# Inicializar Starship Prompt nativo
if command -v starship > /dev/null
# Capitalizar solo la inicial del usuario para Starship (ej: inhumano -> Inhumano)
set -gx STARSHIP_USER_CAP (string upper (string sub -l 1 $USER))(string sub -s 2 $USER)
    starship init fish | source
end

#set fish_greeting

## Añadir binarios compartidos del sistema
#fish_add_path "/usr/bin"

## Inicializar Starship Prompt nativo
#if command -v starship > /dev/null
#    starship init fish | source
#end

# Abreviaciones útiles para gestionar Arch Linux cómodamente
abbr -a actualizar-flatpak        'flatpak update -y'
abbr -a limpieza                  'flatpak uninstall --unused -y && sudo pacman -Rns $(pacman -Qdtq) --noconfirm 2>/dev/null; sudo pacman -Sc --noconfirm'
abbr -a comprobar-actualizaciones 'checkupdates'
abbr -a reparar                   'sudo pacman -Syy'

# NOTA: Las abreviaciones 'mantenimiento' y 'actualizar-sistema' han sido eliminadas.
# Ahora 'mantenimiento' ejecuta el script real en /usr/local/bin/mantenimiento

# Función para listar los comandos personalizados
function comandos --description "Muestra la lista de alias personalizados y su explicación"
    echo (set_color --bold blue)"=== COMANDOS PERSONALIZADOS ==="(set_color normal)
    echo (set_color green)"mantenimiento             "(set_color normal)": Script del sistema que requiere SUDO. Actualiza Arch, Flatpaks, limpia huérfanos y avisa de nuevos kernels."
    echo (set_color green)"actualizar-flatpak        "(set_color normal)": Actualiza únicamente los Flatpaks de forma manual si tienes prisa."
    echo (set_color green)"comprobar-actualizaciones "(set_color normal)": Comprueba si hay actualizaciones pendientes sin sincronizar la base de datos."
    echo (set_color green)"limpieza                  "(set_color normal)": Limpieza rápida de residuos de Flatpak, paquetes huérfanos y caché de Pacman."
    echo (set_color green)"reparar                   "(set_color normal)": Fuerza la resincronización completa de las bases de datos de Pacman si falla un mirror."
end

# Ejecutar Fastfetch al abrir la terminal si está instalado
if command -v fastfetch > /dev/null
    fastfetch
end
