#!/bin/sh

sed -i -e 's/^HOOKS=(base.*/HOOKS=(base asahi udev autodetect microcode modconf kms keyboard keymap consolefont block filesystems fsck)/' \
	/etc/mkinitcpio.conf

if [ "$FSTYPE" = "btrfs" ]; then
	# autodetect runs in the build chroot and sees the build host's filesystem,
	# so name btrfs' module and fsck helper explicitly
	sed -i -e 's/^MODULES=()/MODULES=(btrfs)/' \
		-e 's/^BINARIES=()/BINARIES=(fsck.btrfs)/' \
		/etc/mkinitcpio.conf
fi

mkdir -p /boot/efi/m1n1
pacman --noconfirm -S linux-asahi asahi-meta
