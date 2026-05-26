#!/sbin/sh

commandline=''
append_bootargs_to_dumpkernel()
{
        command=$(/vendor/bin/cat /proc/cmdline | /vendor/bin/sed 's/^.*'"$1"'=/'"$1"'=/g' | /vendor/bin/cut -d ' ' -f 1)
        if [[ $command == $1* ]]; then
                commandline="$command"
        else
                echo "$1 Not for this Project"
        fi
}

append_bootargs_to_dumpkernel "androidboot.serialno"

# load kdump kernel
/vendor/bin/kexec -p /vendor/etc/Image --dtb=/vendor/etc/dtb --command-line="$commandline dump_time=`date +"%Y%m%d%H%M"`"
if [ $? -ne 0 ]; then
	echo "load kdump kernel failed !!!"
else
	echo "load kdump kernel succeed !!!"
fi
