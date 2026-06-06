echo "Server Performance Stats"
echo
echo
echo "Total CPU Usage"
echo " CPU Usage: $(top -bn1 | grep Cpu | awk '{printf "%.1f%%", 100-$8}')"
echo
echo "Total memory usage"
echo "Free: $(free -h | grep Mem | awk '{printf $4}')"
echo "Usage: $(free | grep Mem | awk '{printf "%.2f%%", $3/$2*100}')"
echo
echo "Total disk usage"
echo "Free: $(df -h / | awk 'NR==2 {print $4}')"
echo "Usage: $(df -h / | awk 'NR==2 {print $5}')"
echo
echo "Top 5 process by CPU usage:"
ps aux --sort=-%cpu | head -n 6
echo
echo "Top 5 process by memory usage:"
ps aux --sort=-%mem | head -n 6

