echo 'USING "RJ45"-"RS-232"-"USB-A" CABLE'
echo 'Inserted the cable.'
echo
if sudo dmesg | grep -iE --color 'ttyUSB|ttyACM|ttyS'
then ls -l /dev/tty* | grep -iE --color 'tty[^0-9 ].*$'
else lsusb # Troubleshoot cable / adapter / system.
fi
echo 'Checked if COM was detected.'
echo
stat -c '%G' /dev/ttyUSB0
echo 'The group has access to the tty.'
echo '('dialout' is expected)'
echo
if ! groups | grep -i "dialout"
then sudo usermod -aG dialout "$USER"
fi
systemctl reboot
# Or terminate sessions using "loginctl terminate session $___".
echo
screen /dev/ttyUSB0 9600

# ----------------------------------------
# 'Wait a bit. Then press Enter once.'
# 'You are inside of the "Switch>" now.'
# ----------------------------------------

