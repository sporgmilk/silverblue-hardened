FROM quay.io/fedora/fedora-sway-atomic:45

RUN dnf -y config-manager addrepo \
	--from-repofile=https://repo.secureblue.dev/secureblue.repo; \
    dnf -y install trivalent --setopt=install_weak_deps=False; \
    dnf -y copr enable sporgmilk/atomic-packages; \
	dnf -y install trivalent-selinux bubblewrap bubblewrap-selinux \ 
        run0edit bubblejail unrar intel-media-driver openh264 selinux-policy-devel make \
		--setopt=install_weak_deps=False \
		--disable-repo=secureblue; \
    dnf -y remove firefox fedora-third-party imv mpv; \
    dnf -y swap nano-default-editor vim-default-editor \
    	--setopt=install_weak_deps=False; \
    dnf -y install vim-X11 --setopt=install_weak_deps=False; \
    dnf clean all; \
    systemctl mask flatpak-add-fedora-repos.service; \
    rm -rf \
        /var/cache/swcatalog \
        /var/cache/dnf \
        /var/cache/ibus \
        /var/cache/ldconfig \
        /var/cache/libdnf5 \
        /var/lib/dnf \
        /run/dnf\
        /tmp/.wget-hpkp_lck_0\
        /tmp/.wget-hsts_lck_0\
        /var/log/dnf5.log* \
        /var/lib/flatpak \
        /run/selinux-policy

RUN bootc container lint
