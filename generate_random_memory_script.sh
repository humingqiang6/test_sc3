#!/bin/bash

# Generate a random filename with .sh extension
random_filename="memory_check_$(openssl rand -hex 8).sh"

# Create the memory check script content
cat > "$random_filename" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h
echo ""
echo "Detailed Memory Information:"
cat /proc/meminfo | grep -E "(MemTotal|MemFree|MemAvailable|Buffers|Cached)"
echo ""
echo "Memory Usage Percentage:"
echo $(free | awk 'NR==2{printf "%.2f%%", $3*100/$2}')
EOF

echo "Memory check script created: $random_filename"
echo "Making it executable..."
chmod +x "$random_filename"

echo "You can run the script with: ./$random_filename"