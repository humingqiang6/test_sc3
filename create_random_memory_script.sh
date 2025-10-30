#!/bin/bash

# Generate a random name for the memory check script
random_name="memory_check_$(openssl rand -hex 6).sh"

# Create the memory check script with random name
cat > "$random_name" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h
echo ""
echo "Detailed Memory Information:"
echo "============================"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"
echo ""
echo "Memory Usage Percentage:"
echo "========================"
free | awk 'NR==2{printf "Memory Usage: %.2f%%\n", $3*100/$2 }'
EOF

# Make the script executable
chmod +x "$random_name"

echo "Memory check script created with random name: $random_name"