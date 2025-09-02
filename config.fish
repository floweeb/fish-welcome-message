# Fish Shell Startup Configuration
# Add this to ~/.config/fish/config.fish

function show_startup_info
    # Colors for better output
    set -l blue (set_color blue)
    set -l green (set_color green)
    set -l red (set_color red)
    set -l yellow (set_color yellow)
    set -l reset (set_color normal)
    set -l bold (set_color --bold)

    echo
    echo "$blue╔══════════════════════════════════════════════╗$reset"
    echo "$blue║$reset$bold           System Information                 $blue║$reset"
    echo "$blue╠══════════════════════════════════════════════╣$reset"
    
    # 1. Hostname and OS
    echo "$blue║$reset $yellow󰌢 Host:$reset" (hostname) "($yellow"(uname -s)"$reset)"
    
    # 2. Uptime
    set uptime_raw (cat /proc/uptime | cut -d' ' -f1)
    set uptime_seconds (math "floor($uptime_raw)")
    set days (math "floor($uptime_seconds / 86400)")
    set hours (math "floor(($uptime_seconds % 86400) / 3600)")
    set minutes (math "floor(($uptime_seconds % 3600) / 60)")

    set uptime_display ""
    if test $days -gt 0
        set uptime_display "$days"d
    end
    if test $hours -gt 0
        set uptime_display "$uptime_display $hours"h
    end
    if test $minutes -gt 0
        set uptime_display "$uptime_display $minutes"m
    end
    set uptime_display (string trim $uptime_display)

    echo "$blue║$reset $yellow⏱ Uptime:$reset $uptime_display"

    # 3. CPU Load Average
    set load_avg (uptime | grep -o 'load average[s]*: [0-9.]*' | cut -d' ' -f3)
    set cpu_count (nproc)
    echo "$blue║$reset $yellow📊 CPU Load:$reset $load_avg/$cpu_count cores"

    # 4. Memory Usage
    if command -v free >/dev/null
        set mem_info (free -h | awk 'NR==2{printf "%s/%s (%.0f%%)", $3, $2, $3*100/$2}')
        echo "$blue║$reset $yellow🧠 Memory:$reset $mem_info"
    end
    # 5. Disk Usage
    set root_usage (df -h / | awk 'NR==2 {print $3"/"$2" ("$5")"}')
    echo "$blue║$reset $yellow💾 Root:$reset $root_usage"
    set home_usage (df -h /home | awk 'NR==2 {print $3"/"$2" ("$5")"}')
    echo "$blue║$reset $yellow🏠 Home:$reset $home_usage"
    
    echo "$blue╠══════════════════════════════════════════════╣$reset"
    echo "$blue║$reset$bold           Service Status                     $blue║$reset"
    echo "$blue╠══════════════════════════════════════════════╣$reset"
    
    # Check MySQL service
    if systemctl is-active --quiet mysqld 2>/dev/null
        echo "$blue║$reset $green✓ MySQL:$reset Running"
    else if systemctl is-active --quiet mysql 2>/dev/null
        echo "$blue║$reset $green✓ MySQL:$reset Running"  
    else if systemctl is-active --quiet mariadb 2>/dev/null
        echo "$blue║$reset $green✓ MariaDB:$reset Running"
    else
        echo "$blue║$reset $red✗ MySQL:$reset Not running"
    end
    
    # Check SSH service
    if systemctl is-active --quiet ssh 2>/dev/null
        echo "$blue║$reset $green✓ SSH:$reset Running"
    else if systemctl is-active --quiet sshd 2>/dev/null
        echo "$blue║$reset $green✓ SSH:$reset Running"
    else
        echo "$blue║$reset $red✗ SSH:$reset Not running"
    end
    
    echo "$blue╚══════════════════════════════════════════════╝$reset"
    
    # Clever message
    set -l messages \
        "🐠 Swimming in a sea of possibilities!" \
        "🌊 Diving deep into the command line ocean!" \
        "⚡ Ready to make waves in the terminal!" \
        "🎣 Time to catch some commands!" \
        "🏊 Let's navigate these digital waters!" \
        "🌟 Shell-ing out some serious productivity!" \
        "🚀 Fin-tastic adventures await!" \
        "💡 Current mood: Absolutely fin-e!"
    
    set random_msg $messages[(random 1 (count $messages))]
    echo
    echo "$bold$blue$random_msg$reset"
    echo
end

# Only show startup info for interactive sessions
if status is-interactive
    show_startup_info
end
