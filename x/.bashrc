#!/usr/bin/env bash
# If not running interactively, don't do anything
[[ $- != *i* ]] && return
_USER=michalm
_USERTMP=$_USER
# _OS_R=`lsb_release -rs`

function is_cmd {
	if ! command -v $1 >/dev/null 2>&1 ; then
		return 1
	else
		return 0
	fi
}

function check_sudo {
	_SUDO=sudo
	if ! is_cmd $_SUDO; then
		_SUDO=''
	fi
}
check_sudo

umask 007
export CVS_RSH=ssh
alias vi='nvim' # echo -e "set mouse-=a\nset ts=4 sw=4\nsyntax on\n" > ~/.vimrc;
alias vv='nvim'
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'
alias ls='ls --color=never'
alias l='ls -la --color=auto --block-size=1'
alias ll='l'
alias   k='eza -lgB --time-style=long-iso --group-directories-first -aT -L 1'
alias  kk='eza -lgB --time-style=long-iso --group-directories-first -aT -L 1 --total-size'
alias  kt='eza -lgB --time-style=long-iso --group-directories-first -aT'
alias kkt='eza -lgB --time-style=long-iso --group-directories-first -aT --total-size'

alias l_links='_l_links'
function _l_links {
	find ./ -type l -ls
}
# alias lg -> func
alias rg='/usr/bin/rg --hidden'
alias rgl='/usr/bin/rg --hidden --follow'
alias rgf='/usr/bin/rg --hidden --files | rg'
alias ag="/usr/bin/ag --silent --hidden --ignore={'PlayOnLinux*','.wine'}"
alias agl="/usr/bin/ag --follow --silent --hidden --ignore={'PlayOnLinux*','.wine'}"
alias grep='grep --color=never'
alias egrep='grep -E --color=never'
alias fgrep='grep -F --color=never'
alias fd='fd --hidden --exclude .git'
alias g='grep --color=auto -i'
alias eg='grep -E --color=auto -i'
alias fg='grep -F --color=auto -i'
alias _certi='openssl x509 -text -noout -in'
alias _certi12='_certi12'
function _certi12 {
	openssl pkcs12 -legacy -in $1 -info
}
alias _certider='openssl x509 -inform pem -text -noout -in'
alias _certipem='openssl x509 -inform der -text -noout -in'
alias disk='_disk'
alias _disk='_disk'
function _disk {
	echo
	echo ::LSBLK: ;
	# $_SUDO lsblk -e 7 -o name,fstype,fsver,size,fsused,label,partlabel,mountpoint,uuid,partuuid
	$_SUDO lsblk -e 7 -o name,fstype,size,fsused,label,partlabel,mountpoint,uuid,partuuid,tran
	echo ;
	echo ::SWAP[/proc/swaps]: ;
	cat /proc/swaps
	echo ;
	echo ::BLKID: ;
	$_SUDO blkid
	echo ;
	echo ::FDISK: ;
	$_SUDO fdisk -l
	echo
}
## Wipe/Clean/Clear disk/free_space:
alias _disk_delete="$_SUDO shred -v" # sudo shred -v /dev/sdXXX
# df -m ; 1777710
# truncate -s 1777610M testfile
# sync testfile # ???
# time sudo shred -n 1 testfile
alias du='du --block-size=1'
function _du10 { $_SUDO find -maxdepth 1 -exec du -hsx $@ "{}" \; | sort -rh | head -11 ; }
# function du1 { find -maxdepth 1 -exec du -hsx $@ "{}" \; | sort -rh | head -11 ; }
alias du10='_du10'
alias du1='du10'
function _du100 { $_SUDO find -maxdepth 1 -exec du -hsx $@ "{}" \; | sort -rh | head -101 ; }
alias du100='_du100'
alias du2='du100'
alias sumcol='_sumcol'
function _sumcol {
	SUM=$(awk "{sum+=\$$1} END {print sum}")
	if [ "$2" == "k" ]; then
		SUM=$(awk -v sum=$SUM 'BEGIN { print ( sum / 1024 ) }')" K"
	elif [ "$2" == "m" ]; then
		SUM=$(awk -v sum=$SUM 'BEGIN { print ( sum / 1024 / 1024 ) }')" M"
	elif [ "$2" == "g" ]; then
		SUM=$(awk -v sum=$SUM 'BEGIN { print ( sum / 1024 / 1024 / 1024 ) }')" G"
	fi
	echo $SUM
}
alias file_list='_file_list'
alias file_du='_file_du'
alias file_del='_file_del'
alias _hashed_remove_in_projects="find $HOME/mih/projects/mparker/ -type f -regextype egrep -regex ".*\/\.\#.*[0-9]" -print -delete"
alias ping='ping -c 2'
alias mc='mc -a'
alias path='namei -l'
alias sshp='ssh -o PreferredAuthentications=password -o PubkeyAuthentication=no'
alias shp='ssh -o PreferredAuthentications=password -o PubkeyAuthentication=no'
alias sshk='ssh-keygen -t ed25519 -C user@tmp -f ./id_tmp'
alias shk='ssh-keygen -t ed25519 -C user@tmp -f ./id_tmp'
alias sh='ssh'
alias tt='ssh'
alias sshm='ssh -F /home/michalm/.ssh/config'
alias scpm='scp -F /home/michalm/.ssh/config'
alias sh_kim5='sshfs kim5:/ /home/sh_kim5/ -C -o reconnect'
alias sh_kim5_down='fusermount3 -uz /home/sh_kim5/'
alias pw0='_pw1 50'
alias pw1='_pw1'
function _pw1 {
	PAR1=$1
	if [ "$PAR1" == "" ]; then
		PAR1=53
	fi
	pwgen -r \\\"\'\`\<\>\|\@\^\:\,\;\$\& -ys $PAR1
}
alias pw2='_pw2'
function _pw2 {
	PAR1=$1
	if [ "$PAR1" == "" ]; then
		PAR1=53
	fi
	pwgen -r \'\"\@\?\^\&\*\(\)\`\:\~\?\;\:\[\]\{\}\.\,\\\/\|\>\<\#\+\_\=\%\-\$ -cny $PAR1
}
alias pw3='_pw3'
function _pw3 {
	PAR1=$1
	if [ "$PAR1" == "" ]; then
		PAR1=53
	fi
	pwgen -r \'\"\@\?\^\&\*\(\)\`\:\~\?\;\:\[\]\{\}\.\,\\\/\|\>\<\#\+\_\=\%\-\$ -cn $PAR1
}
# alias fzf="fzf -m --preview '(bat --style=numbers --color=always {} || cat {}) 2> /dev/null | head -300' --preview-window='right:hidden:wrap' --bind ctrl-a:select-all,ctrl-d:deselect-all,f2:toggle-preview"
alias ver='
	echo - OS: `cat /etc/os-release 2>/dev/null | sed -rn "s/.*PRETTY_NAME=\"(.+)\".*/\1/p"` `if cat /proc/1/cgroup | grep -q --color=never -P "0::.+containerd"; then echo "(DOCKER CONTAINER)"; else echo ""; fi`; \
	echo - MySQL: `mysql -V 2>/dev/null | sed -rn "s/.*Distrib (.+),.*/\1/p"`; \
	echo - PHP: `php -v 2>/dev/null | sed -rn "s/^PHP ([0-9\.]+)[^0-9\.].*/\1/p"`; \
	echo - Apache: `if type apache2 >/dev/null 2>&1; then apache2 -v 2>/dev/null; else httpd -v 2>/dev/null; fi | sed -rn "s/.*Server version: Apache\/([^ ]+)[ ].*/\1/p"`; \
	echo - Kernel: `uname -a`; \
	echo - Ker.RUN: `uname -r`; \
	echo - Ker.INS: `if [ -f /var/log/pacman.log ] && [ -d /lib/modules/ ]; then ls -A1 /lib/modules/ | grep --color=never -P "^$(uname -r | sed -rn "s/^([^\.]+?\.[^\.]+?).*/\1/p")" | tail -n 1; else echo "not-found"; fi`; \
	'

## Screen:
alias sss="sudo -i -- /bin/bash -c 'screen -c /home/michalm/.screenrc_r -S michalm_screen_root -D -RR ; /bin/bash -l'"
_IS_SCREEN_FOUND=0
if [ $(id -u) = 0 ]; then
	if [ -f /home/michalm/.screenrc_r ]; then
		_IS_SCREEN_FOUND=1
		alias rrs='screen -X -S michalm_screen_root quit ; cd /root/ ; screen -c /home/michalm/.screenrc_r -S michalm_screen_root -d -RR'
	elif [ -f /root/michalm/.screenrc ]; then
		_IS_SCREEN_FOUND=1
		alias rrs='screen -X -S michalm_screen_root quit ; cd /root/ ; screen -c /root/michalm/.screenrc -S michalm_screen_root -d -RR'
	elif [ -f /home/michalm/.screenrc ]; then
		_IS_SCREEN_FOUND=1
		alias rrs='screen -X -S michalm_screen_root quit ; cd /root/ ; screen -c /home/michalm/.screenrc -S michalm_screen_root -d -RR'
	elif [ -f /home/michalm/xx/.xscreenrc ]; then
		_IS_SCREEN_FOUND=1
		alias rrs='screen -X -S michalm_screen_root quit ; cd /root/ ; screen -c /home/michalm/xx/.xscreenrc -S michalm_screen_root -d -RR'
	fi
elif [ "`whoami`" == "michalm" ]; then
	if [ -f /home/michalm/.screenrc ]; then
		_IS_SCREEN_FOUND=1
		alias rrs='screen -X -S michalm_screen quit ; cd /root/ ; screen -c /home/michalm/.screenrc -S michalm_screen -d -RR'
	elif [ -f /home/michalm/xx/.xscreenrc ]; then
		_IS_SCREEN_FOUND=1
		alias rrs='screen -X -S michalm_screen quit ; cd /root/ ; screen -c /home/michalm/xx/.xscreenrc -S michalm_screen -d -RR'
	fi
fi
# alias rrs="if screen -list | grep -q 'michalm_screen'; then if [ $(id -u) = 0 ]; then su -c 'screen -X -S michalm_screen_root quit' michalm; else screen -X -S michalm_screen quit; fi; fi; screen -c /home/michalm/xx/.xscreenrc -S michalm_screen -D -RR"
if [ "$_IS_SCREEN_FOUND" == "0" ]; then
	alias rrs='echo ::ERROR: screen config not found.'
fi

alias sudo='sudo '
alias sudoi='sudo -E bash --rcfile ~/.bashrc'
# alias myip='echo `curl -s http://ipinfo.io/ip`'
# alias myip='echo `curl -s https://api.myip.com` | jq -r ".ip"'
alias myip='echo `curl -s http://whatismyip.akamai.com`'
alias ipp='myip'
alias myip2="ip route get 8.8.8.8 | sed -rn 's/.*src ([0-9\.]+)[ |].*/\1/p'"
alias ipp2='myip2'
alias luarocks='sudo luarocks --lua-version 5.1'
alias luarocks53='sudo luarocks --lua-version 5.3'
alias luaperm='sudo chmod -R a+rx /usr/share/lua/ /usr/lib/lua/'
alias per_projects="sudo bash /home/$_USER/mih/projects/mparker/permissions_projects.sh"
alias per_mysql='sudo bash /home/company/mydb/permissions_mysql.sh'
alias cd_projects="cd $HOME/mih/projects/mparker/"
alias cd_mysql="cd /home/company/mydb/mysql/"
alias cd_downloads="cd $HOME/Downloads/"
##
alias pik='pik1'
alias pikrem='pikrem1'
alias piki='piki1'
alias pikii='pikii1'
alias pikf='pikf1'
alias upd='upd1'
alias updr='updr1'
alias upda='upda1'
alias updker='updker1'
##
alias pik1='pikaur'
alias pikrem1='pikaur -Rs'
alias piki1='pikaur -Si'
alias pikii1='pikaur -Qi'
alias pikf1='pacman -Ql'
alias upd1='pikaur -Syu'
alias updr1='pikaur -Syu -o'
alias upda1='pikaur -Syu -a'
alias updker1='pikaur -S $(pikaur -Qsq ^linux | grep -E --color=never ^linux)'
##
alias pik2='paru --upgrademenu --combinedupgrade'
alias pikrem2='paru --upgrademenu --combinedupgrade -Rs'
alias piki2='paru --upgrademenu --combinedupgrade -Si'
alias pikii2='paru --upgrademenu --combinedupgrade -Qi'
alias upd2='paru --upgrademenu --combinedupgrade -Syu'
alias updr2='paru --upgrademenu --combinedupgrade -Syu --repo'
alias upda2='paru --upgrademenu --combinedupgrade -Syu --aur'
alias updker2='paru -S $(paru -Qsq ^linux | grep -E --color=never ^linux)'
##
alias pik3='yay'
alias pikrem3='yay -Rs'
alias piki3='yay -Si'
alias pikii3='yay -Qi'
alias upd3='yay -Syu'
alias updr3='yay -Syu -N'
alias upda3='yay -Syu -a'
alias updker3='yay -S $(yay -Qsq ^linux | grep -E --color=never ^linux)'
##
alias pikt='pactree -r'
alias ins='pik -S'
alias pikdown='sudo DOWNGRADE_FROM_ALA=1 downgrade'
alias piksize='_piksize'
function _piksize {
	if [ "$1" == "a" ]; then
		IFS='' read -r -d '' CMD <<"EOF"
			LANG=C pacman -Qim | awk -F: '$1~/^Name / { name=$2 } $1~/^Version / { gsub(/ /, "_"); ver=$2 } $1~/^Description / { gsub(/ /, "_"); desc=$2 } $1~/^Installed Size / { gsub(/ /, ""); size=$2; print "-", size, name, ver, desc }' | column -t | sort -hr -k 2
EOF
	else
		IFS='' read -r -d '' CMD <<"EOF"
			LANG=C expac -H M '  %m\t %n (%v) (%d)' | sort -nr
EOF
	fi
	PACKAGES_NR="::Installed packages by size: `eval \"$CMD\" | wc -l`"
	PACKAGES_LIST=`eval "$CMD"`
	printf "$PACKAGES_NR""\n""$PACKAGES_LIST""\n" | less -NI --header=1 --no-number-headers --no-search-headers
}
##
alias pikdate='_pikdate'
function _pikdate {
	if [ "$1" == "a" ]; then
		IFS='' read -r -d '' CMD <<"EOF"
			echo TODO
EOF
	else
		IFS='' read -r -d '' CMD <<"EOF"
			LANG=C expac --timefmt='%Y-%m-%d %T' ' %l\t %n (%v) (%d)' | sort -nr
EOF
	fi
	PACKAGES_NR="::Installed packages by date: `eval \"$CMD\" | wc -l`"
	PACKAGES_LIST=`eval "$CMD"`
	printf "$PACKAGES_NR""\n""$PACKAGES_LIST""\n" | less -NI --header=1 --no-number-headers --no-search-headers
}
##
alias sys="$_SUDO inxi -Fxxxzm"
alias sys2="$_SUDO inxi -FxxxzmaJdfiloprujnsZ -t cm"
alias libs='ldd'
alias fw='_fw'
function _fw {
	$_SUDO ufw status verbose | grep -E "Status|Logging|Default"
	echo
	$_SUDO ufw status numbered
	echo
	$_SUDO iptables -t nat -L -n -v | grep $(route -n | awk '$1 == "0.0.0.0" {print $8}')
	echo
}
alias ports='_ports'
function _ports {
	$_SUDO netstat -tulpn
}
alias port='nc -vz' # netcat package
alias por='nc -vz'
alias dns='_dns'
alias dns1='_dns'
function _dns {
	if [ "$1" == "" ]; then
		echo ::LOCAL DNS IP:
		dig archlinux.org | grep ";; SERVER"
	else
		echo ::DOMAIN IP:
		dig $1 | grep IN
		echo ::DOMAIN DNS SERVERS:
		dig -t NS $1 | grep IN
	fi
}
alias dns2='_dns2'
function _dns2 {
	PAR1=$1
	dig $PAR1 +trace
}
alias trace='traceroute'
##
alias mirror='pacman-mirrors' # list my mirrors
alias mirror-set-fast='sudo pacman-mirrors --fasttrack 5'
##
alias checksum0_md5sum='md5sum'
alias checksum1_sha1sum='sha1sum'
alias checksum2_sha256sum='sha256sum'
alias checksum5_sha512sum='sha512sum'
##
alias _apache_configtest='apachectl configtest'
##

##ADDNEW:
function _bench {
	if ! command -v sysbench 2>&1 > /dev/null; then
		pacman -S sysbench
	fi
	sysbench --test=cpu --cpu-max-prime=20000 run
	# sysbench cpu --threads=2 run
	# sysbench memory --memory-block-size=1K --memory-total-size=10G run
	# sysbench fileio --file-total-size=5G --file-num=5 --file-io-mode=async --file-fsync-freq=0 --file-test-mode=rndrd --file-block-size=4k run
	# sysbench fileio --file-total-size=5G --file-num=5 --file-io-mode=async --file-fsync-freq=0 --file-test-mode=rndwr --file-block-size=4k run
	# sysbench fileio --file-total-size=5G --file-num=5 --file-io-mode=async --file-fsync-freq=0 --file-test-mode=seqrd --file-block-size=1M run
	# sysbench fileio --file-total-size=5G --file-num=5 --file-io-mode=async --file-fsync-freq=0 --file-test-mode=seqwr --file-block-size=1M run
}

## DOCKER:
_DOCKER_COMPOSE_CMD='docker compose'
_DOCKER_PS_FORMAT='table {{" "}}{{.Names}}\t{{.Status}}\t{{.Ports}}'
# _DOCKER_PS_FORMAT='table'
export COMPOSE_IGNORE_ORPHANS=true
_DOCKER_COMPOSE_MODES='["prod", "test", "dev", "dev2"]'
_DOCKER_COMPOSE_FILE="docker-compose.yml"
_DOCKER_COMPOSE_FILE_SCMIGN="scmignore.docker-compose.yml"
alias doc='docker'
alias docc=$_DOCKER_COMPOSE_CMD
alias dokc=$_DOCKER_COMPOSE_CMD
alias dokk=$_DOCKER_COMPOSE_CMD
alias dok='_dok'
alias doka='dok a'
alias dokex='dok ex'

alias doklogin='_dokl' # Login
alias dokl='_dokl' # Login
function _dokl { command docker exec -it $@ bash ; }
alias doklogs='dok logs'
alias dokclean='_dokclean'
function _dokclean {
	echo ::Remove dangling images and volumes
	command docker images -f 'dangling=true' -q | xargs --no-run-if-empty docker rmi ;
	command docker volume ls -f 'dangling=true' -q  | xargs --no-run-if-empty docker volume rm ;
}

alias dokbuild='_docker_compose build ___'
alias dokbuildforce='_docker_compose build --no-cache ___'
alias dokbuildf='_docker_compose build --no-cache ___'

alias dokrebuild='_docker_compose up --build -d ___'
alias dokreb='_docker_compose up --build -d ___'
alias dokrebuildforce='_dokrebf'
alias dokrebf='_dokrebf'
function _dokrebf {
	_docker_compose build --no-cache ___ "$@"
	_docker_compose up -d ___ "$@"
}

alias dokstart='_docker_compose start ___'
alias dokstop='_docker_compose stop ___'
alias dokrestart='_docker_compose restart ___'
alias dokres='_docker_compose restart ___'

alias dokup='_docker_compose up -d ___'
alias dokdown='_docker_compose down ___'

alias dokin='docker container inspect'
alias dokcd='_dokcd'
function _dokcd {
	DIR=`docker container inspect $1 | grep com.docker.compose.project.working_dir | head -n 1 | sed -rn 's/.*\: \"([^\"]+)\".*/\1/p'`
	if [ -z $DIR ]; then
		echo :: !!! WORKING DIRECTORY NOT FOUND !!!
	else
		echo :: GOING TO WORKING DIRECTORY [$DIR]
		cd $DIR
	fi
}

alias doki='docker images --format table | head -n 1 && docker images --format table | tail -n +2 | sort -k1 -h'
alias doki_size='docker images --format table | head -n 1 && docker images --format table | tail -n +2 | sort -k7 -hr'

alias ha_status='systemctl status haproxy'
alias has='ha_status'
alias ha_test='/usr/sbin/haproxy -c -V -f /etc/haproxy/haproxy.cfg'
alias hat='ha_test'
alias ha_config='cat /etc/haproxy/haproxy.cfg'
alias hac='ha_config'
alias ha_vi='vi /etc/haproxy/haproxy.cfg'
alias havi='ha_vi'
alias ha_cc='vscodium /etc/haproxy/haproxy.cfg'
alias hacc='ha_cc'
alias ha_restart='sudo systemctl restart haproxy ; systemctl status haproxy'

function _docker_compose {
	cd `pwd -P`
	ARGS=$@
	# Substring before (sed) and trim (xargs):
	ARGS_BEFORE=`echo "$ARGS" | sed 's/ ___.*//' | xargs`
	# Substring after (sed) and trim (xargs):
	ARGS_AFTER=`echo "$ARGS" | sed 's/.* ___//' | xargs`
	IFS=' ' read -r ARG_1 ARG_2 <<< "$ARGS_AFTER"
	#
	# echo ARGS[$ARGS]
	# echo ARGS_BEFORE[$ARGS_BEFORE]
	# echo ARGS_AFTER[$ARGS_AFTER]
	# echo ARG_1[$ARG_1]
	# echo ARG_2[$ARG_2]
	#
	MYPREFIX="$ARG_1"
	SERVICE="$ARG_2"
	APPNAME=""
	CLIENT=""
	ERR=""
	#
	if [ "$MYPREFIX" == "" ] && [ "$SERVICE" == "" ]; then
		ERR="!!! ERROR: REQUIERED ONE OR TWO ARGS: {PREFIX} {SERVICE}. !!!"
	elif [[ ! -f $_DOCKER_COMPOSE_FILE ]]; then
		ERR="!!! ERROR: NO $_DOCKER_COMPOSE_FILE FILE IN CURRENT DIRECTORY. !!!"
	fi
	if [ "$ERR" != "" ]; then
		echo $ERR
		return;
	fi
	#
	if [ "$MYPREFIX" != "" ] && [ "$SERVICE" != "" ]; then
		APPNAME="${MYPREFIX}_${SERVICE}"
	fi
	echo ::PREFIX:[$MYPREFIX], SERVICE:[$SERVICE], APPNAME\({PREFIX}_{SERVICE}\):[$APPNAME]
	#
	if [ "$ERR" == "" ]; then
		_ADD_CMD_ARGS=' --project-name '${MYPREFIX}
		_ADD_CMD_ARGS+=' -f 'tmp.${_DOCKER_COMPOSE_FILE_SCMIGN}
		if [ -f ${MYPREFIX}.${_DOCKER_COMPOSE_FILE} ]; then
			_ADD_CMD_ARGS+=' -f 'tmp.${MYPREFIX}.${_DOCKER_COMPOSE_FILE}
		fi
		if [ -f ${MYPREFIX}.${_DOCKER_COMPOSE_FILE_SCMIGN} ]; then
			_ADD_CMD_ARGS+=' -f 'tmp.${MYPREFIX}.${_DOCKER_COMPOSE_FILE_SCMIGN}
		fi
		#
		_dok_tmp_compose_file_delete $MYPREFIX
		_dok_tmp_compose_file_create $MYPREFIX
		#
		# Exec command:
		echo CMD:[${_DOCKER_COMPOSE_CMD}${_ADD_CMD_ARGS} $ARGS_BEFORE $SERVICE]
		${_DOCKER_COMPOSE_CMD}${_ADD_CMD_ARGS} $ARGS_BEFORE $SERVICE
		#
		# _dok_tmp_compose_file_delete $MODE
	fi
}
function _dok_tmp_compose_file_create {
	MYPREFIX=$1
	MYPREFIX_UPPER=${MYPREFIX^^}
	command cp -pf ${_DOCKER_COMPOSE_FILE} tmp.${_DOCKER_COMPOSE_FILE_SCMIGN}
	sed -i "s|{PROD_|{${MYPREFIX_UPPER}_|g" tmp.${_DOCKER_COMPOSE_FILE_SCMIGN}
	if [[ -f ${MYPREFIX}.${_DOCKER_COMPOSE_FILE} ]]; then
		command cp -pf ${MYPREFIX}.${_DOCKER_COMPOSE_FILE} tmp.${MYPREFIX}.${_DOCKER_COMPOSE_FILE_SCMIGN}
		sed -i "s|{PROD_|{${MYPREFIX_UPPER}_|g" tmp.${MYPREFIX}.${_DOCKER_COMPOSE_FILE_SCMIGN}
	fi
	if [[ -f ${MYPREFIX}.${_DOCKER_COMPOSE_FILE_SCMIGN} ]]; then
		command cp -pf ${MYPREFIX}.${_DOCKER_COMPOSE_FILE_SCMIGN} tmp.${MYPREFIX}.${_DOCKER_COMPOSE_FILE_SCMIGN}
		sed -i "s|{PROD_|{${MYPREFIX_UPPER}_|g" tmp.${MYPREFIX}.${_DOCKER_COMPOSE_FILE_SCMIGN}
	fi
	# sed -i "s|# mode_|${MYPREFIX}_|g" tmp.${_DOCKER_COMPOSE_FILE_SCMIGN}
	# sed -i "s|# mode_|${MYPREFIX}_|g" tmp.${MYPREFIX}.${_DOCKER_COMPOSE_FILE_SCMIGN}
	# sed -i "/# removeline/d" tmp.${_DOCKER_COMPOSE_FILE_SCMIGN}
	# sed -i "/# removeline/d" tmp.${MYPREFIX}.${_DOCKER_COMPOSE_FILE_SCMIGN}
}
function _dok_tmp_compose_file_delete {
	MYPREFIX=$1
	rm -f tmp.${_DOCKER_COMPOSE_FILE_SCMIGN}
	rm -f tmp.${MYPREFIX}.${_DOCKER_COMPOSE_FILE_SCMIGN}
}

##

alias _watch='_watch'
function _watch {
	PARS=$@
	eval "watch -n 1 -c -x bash -ic '$PARS'"
}

alias log='_log'
alias _log='_log'
function _log {
	PARS=$@
	if [ -z "$PARS" ]; then
		$_SUDO SYSTEMD_LESS='FRXMKI' journalctl -r --system # Added I insensitive
	else
		$_SUDO SYSTEMD_LESS='FRXMKI' journalctl -r --system --case-sensitive=false -g "$PARS" # Added I insensitive
	fi
}
alias log_f='_log_f'
alias _log_f='_log_f'
function _log_f {
	PARS=$@
	if [ -z "$PARS" ]; then
		$_SUDO SYSTEMD_LESS='FRXMKI' journalctl -f --system # Added I insensitive
	else
		$_SUDO SYSTEMD_LESS='FRXMKI' journalctl -f --system --case-sensitive=false -g "$PARS" # Added I insensitive
	fi
}
alias log_fw='_log_fw'
alias _log_fw="$_SUDO SYSTEMD_LESS='FRXMK' journalctl -t kernel -r -g 'UFW'"
alias log_fw_f='_log_fw_f'
alias _log_fw_f="$_SUDO SYSTEMD_LESS='FRXMK' journalctl -t kernel -f -g 'UFW'"
alias _log_size='_log_size'
function _log_size {
	$_SUDO journalctl --disk-usage
}
function _clear_all {
	_clear_log
	_clear_pacman
}
alias log_clear='_log_clear'
alias _log_clear='_clear_log'
function _clear_log { $_SUDO journalctl --vacuum-time=150d ; }
function _clear_pacman {
	echo "START:" \
	&& $_SUDO du -sh /var/cache/pacman/pkg/ \
	&& $_SUDO du -sh /home/$_USER/.cache/pikaur/pkg/ \
	&& $_SUDO du -sh /home/michalm/.cache/pikaur/build/ \
	&& $_SUDO paccache -rk1 \
	&& $_SUDO paccache -rk1 -c /home/$_USER/.cache/pikaur/pkg/ \
	&& $_SUDO rm -rf /home/michalm/.cache/pikaur/build/* \
	&& $_SUDO du -sh /var/cache/pacman/pkg/ \
	&& $_SUDO du -sh /home/$_USER/.cache/pikaur/pkg/ \
	&& $_SUDO du -sh /home/michalm/.cache/pikaur/build/ \
	&& echo "STOP."
}
alias rrb='_rrb' ; function _rrb { source /home/$_USER/.bashrc ; }
alias diffdirs='diff -Nr --brief $1 $2'
alias diffdirs_='diff -Nr $1 $2'
alias dif='difft'
alias di='delta --line-numbers --side-by-side';

# DESKTOP:
GTK_THEME='Adwaita'
alias rra='awesome-client "awesome.restart()"'
alias rem='_rem'
function _rem {
	PAR1=$1
	PAR2=$2
	MSG=REMINDER
	if [[ "$PAR1" == "" ]]; then
		PAR1=15m
		MSG='DEFAULT REMINDER'
	fi
	SEP=" - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - "
	if [[ "$PAR2" != "" ]]; then
		MSG="${MSG} [${PAR2}]"
	fi
	echo ::Reminder set to: ${PAR1}
	MSG="${SEP} ${MSG} (${PAR1}) ${SEP}"
	# (&>/dev/null sleep $PAR1 && notify-send -t 5000 -u critical "$MSG" &)
	(&>/dev/null sleep $PAR1 && notify-send -w -u critical "$MSG" &)
}
alias dbgn='_dbgn'
function _dbgn {
	# awesome-client "require('naughty').notify({text = '$@', timeout = 3})" ;
	# notify-send -t 1000 $@
	notify-send $@
}
alias reboot='sudo systemctl reboot'
alias hibernate='sudo systemctl hibernate'
alias stop='sudo systemctl poweroff'
# alias lock='xdg-screensaver lock'
alias lock='dm-tool lock'
alias backup='/home/backup/backup.sh'
alias backup-list='/home/backup/backup-list.sh'
alias backup-dry-run='/home/backup/backup-dry-run.sh'
alias fan='systemctl status thinkfan ; sensors | grep --color=never Core'
alias bton='sudo systemctl start bluetooth && bluetoothctl power on && bluetoothctl connect FC:A8:9A:94:AC:44'
alias btof='sudo systemctl stop bluetooth && sleep 2 && awesome-client "awesome.restart()"'
alias btonPrev01='sudo systemctl start bluetooth && sleep 1 && n=10; for ((i=1;i<=$n;i++)); do if $(bluetoothctl connect FC:A8:9A:94:AC:44 | grep -q "Connection successful"); then echo "OK"; break; else echo "wait ($i/$n)"; sleep 1; fi; done;'
alias btofPrev01='sudo systemctl stop bluetooth'
alias btop='btop --low-color'
# alias tunscr='ssh -nN -R 0.0.0.0:41443:172.20.0.1:443 -R 0.0.0.0:41080:172.20.0.1:80 scr'
alias tunscr='ssh -nN -R 0.0.0.0:41443:172.20.0.1:443 scr'
alias tunaym='ssh -L 19443:0.0.0.0:443 -L 19080:0.0.0.0:80 -L 19880:0.0.0.0:8080 -L 28267:172.29.0.1:48267 sam2'
alias tunsam='tunaym'
alias _session='_session'
function _session {
	if ! tmux list-sessions 2> /dev/null | grep -E "^s:" > /dev/null ; then
		tmux new-session -s s -n michalm 'cd ~michalm/ ; bash -i ; df'
		tmux new-window  -t s:2 -n dir1 'cd ~michalm/ ; bash -i'
		tmux send-keys -t s:2 "l" Enter
		tmux new-window  -t s:3 -n dir2 'cd ~michalm/ ; bash -i'
		tmux new-window  -t s:4 -n dir3 'cd ~michalm/ ; bash -i'
		tmux new-window  -t s:5 -n dir4 'cd ~michalm/ ; bash -i'
		tmux new-window  -t s:6 -n dir5 'cd ~michalm/ ; bash -i'
		tmux select-window -t s:1
	fi
	tmux -2 attach-session -t s
}
alias open='_open'
function _open {
	exec "$@" 2>&1>/dev/null &exit
}
alias color='grabc ; xdotool getmouselocation --shell'
alias xkb="~$_USER/x/xkb/xkbcomp_my.sh errors"
alias view='feh'
alias o='xdg-open'
alias aw="awmtt start -B /usr/local/bin/awesomegit -C ~$_USER/x/awesomeN_rc.lua -S 1300x720"
alias awr='awmtt stop && aw'
alias code='vscodium'
alias co='vscodium'
alias cc='vscodium'
alias hh="helix --config /home/$_USERTMP/.config/helix/config.toml"
alias mailm='_mailm'
function _mailm {
	_SUBJECT=$1
	_PREFIX='info'
	_AT='@'
	_SUFFIX='arubico.com'
	if [ -z "$_SUBJECT" ]; then
		_SUBJECT="Email"
	fi
	_SUBJECT=${_SUBJECT}" [`hostname`] ($(date -In))"
	echo "$_SUBJECT" | mailx -s "$_SUBJECT" ${_PREFIX}${_AT}${_SUFFIX}
}
alias pdfr='_pdfr'
function _pdfr {
	FILE_IN=$1
	FILE_OUT="${FILE_IN%.pdf}.out.pdf"
	FILE_OUT_I="${FILE_IN%.pdf}.info"
	cp "$FILE_IN" /home/company/tmp/recode_pdf/
	command docker exec dev_pdf bash /opt/recode_pdf/run_recode_pdf.sh "$FILE_IN"
	mv "/home/company/tmp/recode_pdf/$FILE_OUT" "./$FILE_OUT"
	rm -f "/home/company/tmp/recode_pdf/$FILE_IN"
	rm -f "/home/company/tmp/recode_pdf/$FILE_OUT_I"
}
alias pdfra='_pdfra'
function _pdfra {
	for vFile in ./*.pdf; do
		if [ -f "$vFile" ]; then
			_pdfr "$vFile"
		fi
	done
}
alias hdeno='deno run --allow-net --unstable --watch /home/michalm/projects/p_other_test/deno/src/main.ts'
# Weather:
alias wr='_wr'
function _wr {
	PAR1=$1
	if [ "$PAR1" == "" ]; then
		# PAR1=Opalenica,%20Poland
		PAR1=Katowice,%20Poland
	fi
	curl -4 https://en.wttr.in/${PAR1}?qF3
}
alias wi='nmtui connect'
alias wifi='nmcli dev wifi list --rescan yes'
alias wififreq='sudo wpa_cli status | grep freq'
alias spt='speedtest'

alias cdf=_cdf
function _cdf {
	LAST=${@: $#}
	if [[ -f $LAST ]]; then
		FILEDIR=$(dirname "$LAST")
	else
		FILEDIR=$LAST
	fi
	OTHER=${*%${!#}}
	if [[ -d $FILEDIR ]]; then
		command cd $OTHER "$FILEDIR"
	else
		command cd $@
	fi
}

alias df=_df
function _df {
	command $_SUDO df -h $@ \
	  | sed -rn "s#(^[/|F]|:/)#\1#p" \
	  | grep -v '/snap/' \
	  | grep -v '/boot' \
	  | _color_output_column 4 1
}

function _color_output_column {
	vCOL=$1
	vSTYLE=$2

	vYEL="$(echo -e "\033[${vSTYLE};33m")"
	vNC=$'\033[0m' # No Color
	sed -e "s|[[:space:]]*[^[:space:]]*|${vYEL}&${vNC}|${vCOL}"
	# awk "
   #      BEGIN {
   #          FPAT = \"([[:space:]]*[^[:space:]]+)\";
   #          OFS = \" \";
   #      }
   #      {
   #          \$${vCOL} = \"${vYEL}\" \$${vCOL} \"${vNC}\";
   #          print
   #      }
   # "
}

alias lg=_lg
function _lg {
	l | grep -E "[^ ]+[ ]+[^ ]+[ ]+[^ ]+[ ]+[^ ]+[ ]+[^ ]+[ ]+[^ ]+[ ]+[^ ]+[ ]+[^ ]+[ ]+?$@" \
		| grep -E --color $@
}
alias lgh=_lgh
function _lgh {
	l -h | grep -E "[^ ]+[ ]+[^ ]+[ ]+[^ ]+[ ]+[^ ]+[ ]+[^ ]+[ ]+[^ ]+[ ]+[^ ]+[ ]+[^ ]+[ ]+?$@" \
		| grep -E --color $@
}

alias f='f'
function f {
	if is_cmd fd; then
		f2 "$1"
	else
		f1 "$1"
	fi
}
alias fc='fc'
function fc {
	if is_cmd fd; then
		f2c "$1"
	else
		f1c "$1"
	fi
}
alias f1='f1'
function f1 {
	if is_cmd rg; then
		$_SUDO find . -regextype posix-extended -iregex ".*$1.*" 2> /dev/null | rg -i "$1"
	else
		$_SUDO find . -regextype posix-extended -iregex ".*$1.*" 2> /dev/null
	fi
}
alias f1c='f1c'
function f1c {
	if is_cmd rg; then
		$_SUDO find . -regextype posix-extended -regex ".*$1.*" 2> /dev/null | rg -i "$1"
	else
		$_SUDO find . -regextype posix-extended -regex ".*$1.*" 2> /dev/null
	fi
}
alias f2='f2'
function f2 {
	if is_cmd fdfind; then vCmd=fdfind; else vCmd=fd; fi
	if is_cmd fd; then
		$_SUDO $vCmd --hidden --exclude .git --exclude /timeshift "$1" | rg -i "$1"
	else
		$_SUDO $vCmd --hidden --exclude .git --exclude /timeshift "$1"
	fi
}
alias f2c='f2c'
function f2c {
	if is_cmd fdfind; then vCmd=fdfind; else vCmd=fd; fi
	if is_cmd rg; then
		$_SUDO $vCmd --case-sensitive --hidden --exclude .git --exclude /timeshift "$1" | rg -i "$1"
	else
		$_SUDO $vCmd --case-sensitive --hidden --exclude .git --exclude /timeshift "$1"
	fi
}
alias fl='fl'
function fl {
	if is_cmd fdfind; then vCmd=fdfind; else vCmd=fd; fi
	if is_cmd rg; then
		$_SUDO $vCmd --hidden --follow --max-depth 50 --exclude .git --exclude /timeshift "$1" | rg -i "$1"
	else
		$_SUDO $vCmd --hidden --follow --max-depth 50 --exclude .git --exclude /timeshift "$1"
	fi
}

alias s='s'
function s {
	if is_cmd rg; then
		/usr/bin/rg -i --hidden --follow "$1"
	else
		grep -E -Ri "$1" .
	fi
}
alias sc='sc'
function sc {
	if is_cmd rg; then
		/usr/bin/rg --hidden --follow "$1"
	else
		grep -E -R "$1" .
	fi
}

alias lsof_sort_cnt='_lsof_sort_cnt'
function _lsof_sort_cnt {
	PAR1=$1
	if [ "$PAR1" == "" ]; then
		PAR1=20
	fi
	$_SUDO lsof -w | awk '{print $1}' | sort | uniq -c | sort -rn | head -n $PAR1
}

function _file_list {
	PARS=$@
	echo "Finding *ARG1* files to list (recursively)."
	if [ ! -z "$PARS" ]; then
		echo "..."
		find ./ -type f -name "*$PARS*"
		TMP="find ./ -type f -name \"*$PARS*\" -delete"
		echo "COMMAND TO DELETE ABOVE FILES:"
		echo $TMP
	else
		echo "[ERROR] Empty ARG1."
	fi
}

function _file_du {
	PARS=$@
	echo "Finding *ARG1* files to count size (recursively)."
	if [ ! -z "$PARS" ]; then
		echo "..."
		find ./ -type f -name "*$PARS*" -exec du -ch {} + | grep total
	else
		echo "[ERROR] Empty ARG1."
	fi
}

function _dir_du {
	PARS=$@
	echo "Finding *ARG1* directories to count size (1 level)."
	if [ ! -z "$PARS" ]; then
		echo "..."
		find ./ -maxdepth 1 -type d -name "*$PARS*" -exec du -ch {} + | grep total
	else
		echo "[ERROR] Empty ARG1."
	fi
}

function _file_del {
	PARS=$@
	echo "Deleting recursively files."
	if [ ! -z "$PARS" ]; then
		# echo "..."
		# find ./ -type f -name "*$PARS*" -delete
		echo "DONE"
	else
		echo "[ERROR] Empty ARG1."
	fi
}

function _get_boot_kernel {
	local get_version=0
	for field in $(file /boot/vmlinuz*); do
		if [[ $get_version -eq 1 ]]; then
			echo $field
			return
		elif [[ $field == version ]]; then
			# the next field contains the version
			get_version=1
		fi
	done
}
alias isreboot="_isreboot"
function _isreboot {
	rc=1

	libs=$(lsof -n +c 0 2> /dev/null | grep 'DEL.*lib' | awk '1 { print $1 ": " $NF }' | sort -u)
	if [[ -n $libs ]]; then
		cat <<< $libs
		echo "# LIBS: reboot required."
		rc=0
	fi

	active_kernel=$(uname -r)
	current_kernel=$(_get_boot_kernel)
	if [[ $active_kernel != $current_kernel ]]; then
		echo "$active_kernel < $current_kernel"
		echo "# KERNEL: reboot required."
		rc=0
	fi

	if [ $rc -eq 1 ]; then
		echo "# NOT required."
	fi
}

function _replace {
	var1=$1
	var2=$2
	if [[ -z $var1 || -z $var2 ]]; then
		echo "Usage: replace par1 par2"
		echo "Info: replaces par1 string with par2 string recursively in current directory (case-sensitive)."
		echo "Error: required two parameters"
	else
		echo 'Are you sure to replace recursively below directory'
		echo `pwd -P`
		read -p "[y/n]? " -n 1 -r
		echo
		if [[ $REPLY =~ ^[Yy]$ ]]; then
			echo 'EXECUTING...'
			grep -Rl "$var1" . | xargs sed -i "s|$var1|$var2|g"
			echo 'DONE'
		else
			echo 'CANCELED'
		fi
	fi
}

function myphp {
	PAR1=$1
	if [ "$PAR1" == "" ]; then
		PAR1=status
	fi
	if [ "$PAR1" == "status" ]; then
		docker container ls -a | grep 'myphp' ;
	elif [ "$PAR1" == "start" ]; then
		docker start myphp ;
		docker container ls -a | grep 'myphp' ;
	elif [ "$PAR1" == "stop" ]; then
		docker stop myphp ;
		docker container ls -a | grep 'myphp' ;
	elif [ "$PAR1" == "restart" ]; then
		docker restart myphp ;
		docker container ls -a | grep 'myphp' ;
	elif [ "$PAR1" == "login" ] || [ "$PAR1" == "l" ]; then
		docker exec -it myphp bash
	elif [ "$PAR1" == "logs" ]; then
		docker logs --since 2h --follow myphp
	elif [ "$PAR1" == "save" ]; then
		docker save -o /home/michalm/t/myphp.tar myphpimage ; gzip /home/michalm/t/myphp.tar ; chown michalm /home/michalm/t/myphp.tar.gz ;
	elif [ "$PAR1" == "download" ]; then
		scp kim5:/home/michalm/t/myphp.tar.gz /home/michalm/t/myphp.tar.gz
	elif [ "$PAR1" == "load" ]; then
		gunzip /home/michalm/t/myphp.tar.gz ; docker load -i /home/michalm/t/myphp.tar ;
	fi
}
function _dok {
	CLIENT=$1
	ACTION=$2
	ACTPAR1=$3
	if [ -z "$ACTPAR1" ]; then
		if [ "$CLIENT" != "app" ] && [ ${#CLIENT} == 6 ]; then
			ACTPAR1=${CLIENT:3}
			CLIENT=${CLIENT:0:3}
		fi
	fi
	APPNAME=$CLIENT$ACTPAR1
	if [ "$ACTION" == "" ]; then
		ACTION=status
	fi
	p_company=/home/company
	p_root=$p_company/$CLIENT

	if [ "$CLIENT" == "" ] || [ "$CLIENT" == "list" ]; then
		:
	elif [ "$CLIENT" == "a" ]; then
		:
	elif [ "$CLIENT" == "clean" ]; then
		:
	else
		DIR=`docker container inspect $1 | grep com.docker.compose.project.working_dir | head -n 1 | sed -rn 's/.*\: \"([^\"]+)\".*/\1/p'`
		echo ::[COMPANY: $CLIENT], [APPNAME: $APPNAME], [ACTION: $ACTION],\
			[CONFIG: $DIR]
	fi
	if [ "$CLIENT" == "" ] || [ "$CLIENT" == "list" ]; then
		echo ::[ACTION: $ACTION \(active\)]
		# docker ps --format "$_DOCKER_PS_FORMAT" | _color_output_column 1
		docker ps --format "$_DOCKER_PS_FORMAT" | _color_output_column 1 | head -n 1 ;
		docker ps --format "$_DOCKER_PS_FORMAT" | _color_output_column 1 | tail -n +2 | sort ;
	elif [ "$CLIENT" == "a" ]; then
		echo ::[ACTION: $ACTION \(all\)]
		# docker ps --format "$_DOCKER_PS_FORMAT" -a | _color_output_column 1
		docker ps --format "$_DOCKER_PS_FORMAT" | _color_output_column 1 | head -n 1 ;
		docker ps --format "$_DOCKER_PS_FORMAT" | _color_output_column 1 | tail -n +2 | sort ;
		docker ps --format "$_DOCKER_PS_FORMAT" -f "status=exited" | _color_output_column 1 | tail -n +2 | sort ;
	elif [ "$CLIENT" == "ex" ]; then
		echo ::[ACTION: $ACTION \(exited\)]
		# docker ps --format "$_DOCKER_PS_FORMAT" -f "status=exited" | _color_output_column 1
		docker ps --format "$_DOCKER_PS_FORMAT" -f "status=exited" | _color_output_column 1 | head -n 1 ;
		docker ps --format "$_DOCKER_PS_FORMAT" -f "status=exited" | _color_output_column 1 | tail -n +2 | sort ;
	elif [ "$CLIENT" == "clean" ]; then
		echo ::[ACTION: $ACTION \(clean\)]
		echo ::Remove dangling images and volumes
		docker images -f 'dangling=true' -q | xargs --no-run-if-empty docker rmi ;
		docker volume ls -f 'dangling=true' -q  | xargs --no-run-if-empty docker volume rm ;
	elif [ "$CLIENT" == "logs" ]; then
		$_DOCKER_COMPOSE_CMD logs -f --tail=50
	elif [ "$ACTION" == "status" ]; then
		# docker ps --format "$_DOCKER_PS_FORMAT" -a -f "NAME=^${APPNAME}$" | _color_output_column 1
		docker ps --format "$_DOCKER_PS_FORMAT" -a -f "NAME=^${APPNAME}$" | _color_output_column 1 | head -n 1 ;
		docker ps --format "$_DOCKER_PS_FORMAT" -a -f "NAME=^${APPNAME}$" | _color_output_column 1 | tail -n +2 | sort ;
	elif [ "$ACTION" == "build" ] || [ "$ACTION" == "recreate" ]; then
		echo ::Remove dangling images and volumes
		docker images -f 'dangling=true' -q | xargs --no-run-if-empty docker rmi ;
		docker volume ls -f 'dangling=true' -q  | xargs --no-run-if-empty docker volume rm ;
		if [ "$ACTION" == "recreate" ]; then
			echo ::Stop container $APPNAME
			docker stop $APPNAME ;
			echo ::Remove container $APPNAME
			docker rm --force $APPNAME ;
		fi
		docker rmi $APPNAME ;
#		docker rmi --force $APPNAME ;
		mkdir -p /tmp/docker_company_$APPNAME/ ;
		\cp -f /home/company/$CLIENT/etc/docker/$APPNAME/Dockerfile /tmp/docker_company_$APPNAME/Dockerfile ;
		time docker build -t $APPNAME":latest" /tmp/docker_company_$APPNAME/ ;
	elif [ "$ACTION" == "reload" ] || [ "$ACTION" == "recreate" ]; then
		if [ "$ACTION" == "reload" ]; then
			echo ::Stop container $APPNAME
			docker stop $APPNAME ;
		fi
		if [ "$ACTION" == "reload" ]; then
			echo ::Save container $APPNAME as new image $APPNAME
			docker commit $APPNAME $APPNAME ;
		fi
		echo ::Remove dangling images and volumes
		docker images -f 'dangling=true' -q | xargs --no-run-if-empty docker rmi ;
		docker volume ls -f 'dangling=true' -q  | xargs --no-run-if-empty docker volume rm ;
		echo ::Remove container $APPNAME
		docker rm --force $APPNAME ;
		echo ::Create and run container $APPNAME
		# httpUser=$(if id "udocker" >/dev/null 2>&1; then echo "udocker"; else echo "www-data"; fi) ; echo $httpUser ;
		if [ "`hostname`" == "box" ]; then
			options_dev="\
				-v $p_root/_secure:/share/_secure \
				-v /home/michalm/projects:/var/www/html \
				-v /home/michalm/projects:/var/www/htmlssl \
				-v /home/michalm/projects:/var/www/html/projects \
				-v /home/michalm:/share/dev \
				-v $p_root/etc/apache2/_ports.localhost.conf:/etc/apache2/ports.conf \
 				-v $p_root/etc/apache2/_hostname.localhost.conf:/etc/apache2/conf-enabled/_hostname.localhost.conf \
			"
		else
			options_dev=""
		fi
		docker run --name $APPNAME --restart unless-stopped -it -d \
			--net=host \
			--hostname=$APPNAME".localhost" \
			$options_dev \
			-v $p_root:/share \
			-v $p_company:$p_company \
			-v $p_root/wwwroot:/var/www \
			-v $p_root/etc/apache2:/etc/apache2 \
			-v $p_root/etc/php:/usr/local/etc/phpDDD \
			-v $p_root/etc/couchdb:/etc/couchdb \
			-v $p_root/etc/s-nail.rc:/etc/s-nail.rc \
 			-v $p_root/etc/crontab.txt:/etc/cron.d/crontab.txt \
			$APPNAME ;
		echo ::Show images
		docker images ;
		echo ::Show containers
		# docker ps --format "$_DOCKER_PS_FORMAT" | _color_output_column 1
		docker ps --format "$_DOCKER_PS_FORMAT" | _color_output_column 1 | head -n 1 ;
		docker ps --format "$_DOCKER_PS_FORMAT" | _color_output_column 1 | tail -n +2 | sort ;
	elif [ "$ACTION" == "start" ]; then
		docker start $APPNAME ;
		docker container ls -a | grep $APPNAME ;
	elif [ "$ACTION" == "stop" ]; then
		docker stop $APPNAME ;
		docker container ls -a | grep $APPNAME;
	elif [ "$ACTION" == "restart" ]; then
		docker restart $APPNAME ;
		docker container ls -a | grep $APPNAME;
	elif [ "$ACTION" == "cd" ]; then
		_dokcd "$APPNAME"
	elif [ "$ACTION" == "login" ] || [ "$ACTION" == "l" ]; then
		docker exec -it $APPNAME bash
	elif [ "$ACTION" == "log" ] || [ "$ACTION" == "logs" ]; then
		docker logs --since 2h --follow $APPNAME
	elif [ "$ACTION" == "logclear" ] || [ "$ACTION" == "clearlog" ]; then
		echo ::Clearing log file:
		echo `docker container inspect --format='{{.LogPath}}' $APPNAME`
		$_SUDO truncate -s 0 `docker container inspect --format='{{.LogPath}}' $APPNAME`
		echo DONE
	elif [ "$ACTION" == "logsave" ]; then
		docker logs $APPNAME >& ${APPNAME}_`date +%Y%m%d_%H%M%S`.log
	elif [ "$ACTION" == "clean" ]; then
		echo ::Remove dangling images and volumes
		docker images -f 'dangling=true' -q | xargs --no-run-if-empty docker rmi ;
		docker volume ls -f 'dangling=true' -q  | xargs --no-run-if-empty docker volume rm ;
	elif [ "$ACTION" == "save" ]; then
		docker stop $APPNAME ; \
			docker commit $APPNAME $APPNAME ; \
			docker save -o /tmp/$APPNAME.tar $APPNAME ; \
			gzip /tmp/$APPNAME.tar ; \
			chown michalm /tmp/$APPNAME.tar.gz ; \
			docker start $APPNAME ;
	elif [ "$ACTION" == "download" ]; then
		scp aru:/tmp/$APPNAME.tar.gz /tmp/$APPNAME.tar.gz
	elif [ "$ACTION" == "load" ]; then
		gunzip /tmp/$APPNAME.tar.gz ; docker load -i /tmp/$APPNAME.tar ;
	elif [ "$ACTION" == "logindb" ]; then
		mariadb -h 172.20.0.1 -P 3267 --protocol=TCP -u root -p
	fi
}
function mydbd {
	ACTION=$1
	CLIENT=mydb
	if [ "$ACTION" == "" ]; then
		PAR1=status
	fi
	p_company=/home/company
	p_root=$p_company/$CLIENT
	echo ::[COMPANY ROOT \/share \-\> $p_root][mydbd]
	if [ "$ACTION" == "status" ]; then
		docker container ls -a | grep 'mydb' ;
	elif [ "$ACTION" == "init" ]; then
		vTS=$(date +%s)
# 		#Install packages:
#		$_SUDO pacman -S docker mariadb-clients
# 		#Enable/start docker:
# 		$_SUDO systemctl enable docker ; $_SUDO systemctl start docker ; $_SUDO systemctl status docker
# 		#Make use docker as normal user:
# 		$_SUDO groupadd docker ; $_SUDO usermod -aG docker $USER ; newgrp docker ; docker run hello-world ;
 		echo ::Pull image mariadb
 		docker pull mariadb/server:10.1 ;
 		docker images ;
		echo ::Stop container mydb
		docker stop mydb ;
		echo ::Backup container mydb as image mydb_ts"$vTS"c
		docker commit mydb mydb_ts"$vTS"c ;
		echo ::Backup image mydb as image mydb_ts"$vTS"i
		docker tag mydb mydb_ts"$vTS"i
		echo ::Remove container mydb
		docker rm --force mydb ;
		echo ::Remove image mydb
		docker image rm mydb
 		echo ::Copy new pulled image as mydb
 		docker tag mariadb/server:10.1 mydb
 		docker images ;
	elif [ "$ACTION" == "reload" ]; then
		echo ::Stop container mydb
		docker stop mydb ;
		echo ::Save container mydb as new image mydb
		docker commit mydb mydb ;
		echo ::Remove dangling images and volumes
		docker images -f 'dangling=true' -q | xargs --no-run-if-empty docker rmi ;
		docker volume ls -f 'dangling=true' -q  | xargs --no-run-if-empty docker volume rm ;
		echo ::Remove container mydb
		docker rm --force mydb ;
		echo ::Create and run container mydb
		docker run --name mydb --restart unless-stopped -it -d \
			--net=host \
			--hostname=_MYDB_ \
			-v $p_root:/share \
			-v $p_company:$p_company \
			-v $p_root/mysql:/var/lib/mysql \
			-e MYSQL_ROOT_PASSWORD=hi \
			-d mydb ;
		echo ::Show images
		docker images ;
		echo ::Show containers
		# docker ps --format "$_DOCKER_PS_FORMAT" | _color_output_column 1
		docker ps --format "$_DOCKER_PS_FORMAT" | _color_output_column 1 | head -n 1 ;
		docker ps --format "$_DOCKER_PS_FORMAT" | _color_output_column 1 | tail -n +2 | sort ;
	elif [ "$ACTION" == "start" ]; then
		docker start mydb ;
		docker container ls -a | grep 'mydb' ;
	elif [ "$ACTION" == "stop" ]; then
		docker stop mydb ;
		docker container ls -a | grep 'mydb' ;
	elif [ "$ACTION" == "restart" ]; then
		docker restart mydb ;
		docker container ls -a | grep 'mydb' ;
	elif [ "$ACTION" == "login" ] || [ "$ACTION" == "l" ]; then
		docker exec -it -w /var/lib/mysql/ mydb bash
	elif [ "$ACTION" == "con" ]; then
		mariadb -h 127.0.0.1 -P 3267 --protocol=TCP -u root -p
	elif [ "$ACTION" == "logs" ]; then
		docker logs --since 2h --follow mydb
	fi
#		apt-update
#		apt-get install vim
#		vi /etc/mysql/my.cnf
# 		mariadb -h 127.0.0.1 -P 3306 --protocol=TCP -u root -p
# 		mariadb -h 127.0.0.1 -P 3267 --protocol=TCP -u root -p
}
function mydbc {
	ACTION=$1
	if [ "$ACTION" == "" ]; then
		PAR1=status
	fi
	if [ "$ACTION" == "status" ]; then
		systemctl status mydb | grep 'Active:' ;
	elif [ "$ACTION" == "start" ]; then
		systemctl start mydb ;
		systemctl status mydb | grep 'Active:' ;
	elif [ "$ACTION" == "stop" ]; then
		systemctl stop mydb ;
		systemctl status mydb | grep 'Active:' ;
	elif [ "$ACTION" == "restart" ]; then
		systemctl restart mydb ;
		systemctl status mydb | grep 'Active:' ;
	elif [ "$ACTION" == "login" ] || [ "$ACTION" == "l" ]; then
		cd /var/lib/mysql_sandboxes/msb_10_1_40/data/
	elif [ "$ACTION" == "save" ]; then
		/root/scripts/dbAll_here_backup_script.sh ; \
			mv /root/scripts/scr_crm_prod.last.zip /home/michalm/t/scr_crm_prod.last.zip ; \
			chown michalm /home/michalm/t/scr_crm_prod.last.zip ;
	elif [ "$ACTION" == "download" ]; then
			scp kim5:/home/michalm/t/scr_crm_prod.last.zip /home/michalm/t/scr_crm_prod.last.zip
	elif [ "$ACTION" == "load" ]; then
		/root/scripts/import_scr1_from_prod_to_dev1test2.sh /home/michalm/t/ ;
# 		gzip /home/michalm/t/scr_crm_prod.sql > /home/michalm/t/mydb.gz ;
# 		chown michalm /home/michalm/t/mydb.gz ;
# 		docker load -l c:/myfile.tar
# 	 		'bunzip2 | docker load'
	elif [ "$ACTION" == "logs" ]; then
		less +G /var/lib/mysql_sandboxes/msb_10_1_40/data/msandbox.err
	fi
}
function mydb {
	if $(systemctl is-active --quiet mydb); then
		echo [mydbc]
 		mydbc $1 $2
	else
		echo [mydbd]
		mydbd $1 $2
	fi
}

# mygrants --host=HOST --user=root --password=SECRET
# mygrants --host=HOST --user=root --password=SECRET | mysql --host=HOST2 --user=root --password=SECRET
function mygrants {
	mariadb -B -N $@ -e "SELECT DISTINCT CONCAT(
		'SHOW GRANTS FOR \'', user, '\'@\'', host, '\';'
		) AS query FROM mysql.user" | \
	mariadb $@ | \
	sed 's/\(GRANT .*\)/\1;/;s/^\(Grants for .*\)/## \1 ##/;/##/{x;p;x;}'
}

function lin {
	PAR1=$1
	if [ "$PAR1" == "" ]; then
		PAR1=status
	fi
	echo ::[ARCHLINUX lin]
	if [ "$PAR1" == "status" ]; then
		docker container ls -a | grep 'lin' ;
	elif [ "$PAR1" == "init" ]; then
		vTS=$(date +%s)
 		echo ::Pull image archlinux:base-devel
 		docker pull archlinux:base-devel ;
 		docker images ;
		echo ::Stop container lin
		docker stop lin ;
		echo ::Backup container lin as image lin_ts"$vTS"c
		docker commit lin lin_ts"$vTS"c ;
		echo ::Backup image lin as image lin_ts"$vTS"i
		docker tag lin lin_ts"$vTS"i
		echo ::Remove container lin
		docker rm --force lin ;
		echo ::Remove image lin
		docker image rm lin
 		echo ::Copy new pulled image as lin
 		docker tag archlinux:base-devel lin
 		docker images ;
	elif [ "$PAR1" == "reload" ]; then
		echo ::Stop container lin
		docker stop lin ;
		echo ::Save container lin as new image lin
		docker commit lin lin ;
		echo ::Remove dangling images and volumes
		docker images -f 'dangling=true' -q | xargs --no-run-if-empty docker rmi ;
		docker volume ls -f 'dangling=true' -q  | xargs --no-run-if-empty docker volume rm ;
		echo ::Remove container lin
		docker rm --force lin ;
		echo ::Create and run container lin
		docker run --name lin --restart unless-stopped -d -it \
			--net=host \
			--hostname=lin \
			--privileged \
			--cap-add=NET_ADMIN \
			-v /var/run/docker.sock:/host/var/run/docker.sock \
			-v /dev:/host/dev \
			-v /proc:/host/proc:ro \
			-v /boot:/host/boot:ro \
			-v /lib/modules:/host/lib/modules:ro \
			-v /usr:/host/usr:ro \
			-v /home/michalm:/home/michalm \
			lin ;
		echo ::Show images
		docker images ;
		echo ::Show containers
		docker ps --format "$_DOCKER_PS_FORMAT" | _color_output_column 1
	elif [ "$PAR1" == "start" ]; then
		docker start lin ;
		docker container ls -a | grep 'lin' ;
	elif [ "$PAR1" == "stop" ]; then
		docker stop lin ;
		docker container ls -a | grep 'lin' ;
	elif [ "$PAR1" == "restart" ]; then
		docker restart lin ;
		docker container ls -a | grep 'lin' ;
	elif [ "$PAR1" == "login" ] || [ "$PAR1" == "l" ]; then
		docker exec -it lin bash -c "$_SUDO -i -H -u michalm bash ~michalm/x/.xbashrc"
	elif [ "$PAR1" == "logs" ]; then
		docker logs --since 2h --follow lin
	elif [ "$PAR1" == "aymvpn" ]; then
		docker exec -i lin openfortivpn 188.65.44.58:10443
	fi
}
function cpdirs {
	DIR1=${1%/}
	DIR2=${2%/}
	if [ -z "$DIR1" ] || [ -z "$DIR2" ]; then
		echo ::WRONG FORMAT::
		echo Usage: cpdirs DIR1 DIR2
	else
		$_SUDO rsync -a $DIR1/ $DIR2/ && touch $DIR2/ && du -s $DIR1/ $DIR2/ ;
	fi
}
function cpfile {
	DIR1=${1%/}
	DIR2=${2%/}
	if [ -z "$DIR1" ] || [ -z "$DIR2" ]; then
		echo ::WRONG FORMAT::
		echo Usage: cpone DIR1 DIR2
	else
		if [ -f $DIR1 ]; then
			$_SUDO rsync -a $DIR1 $DIR2 ;
		elif [ -d $DIR1 ]; then
			$_SUDO rsync -a --exclude='*' $DIR1/ $DIR2/ ;
		else
			echo ::NO SOURCE DIRECTORY/FILE [$DIR1]::
		fi
	fi
}
function cpmih {
	\cp -f $1 ~michalm/ ; chmod 700 ~michalm/* ; chown michalm ~michalm/* ;
}
function cvsdiff {
	cvsr diff -r HEAD $@ | grep -v '^cvs diff: Diffing '
}
function cvsg {
	cvs -d ':extssh:michalmcvs@repo.arubico.com:/srv/cvsroot' $@ 2>&1 | grep --color 'U \|P \|A \|R \|M \|C \|Client:\|Server:\|.* aborted]:\|?DDD '
}
function cvsr {
 	cvs -d ':extssh:michalmcvs@repo.arubico.com:/srv/cvsroot' $@ 2>&1
}
function cvsupd {
	cvsg update -d -P $@
}
function cvsupdn {
	cvsg -n update -d -P $@
}
alias cvslog=_cvslog
function _cvslog {
	vCurDir=`pwd`
	vFile=$@
	vDir=.
	if [ -d ./scrm ]; then
		vDir=scrm
		vFile=${vFile:5}
	elif [ -d ./samp ]; then
		vDir=samp
		vFile=${vFile:5}
	fi
	if [ "$vFile" == "" ]; then
		echo ::ERROR:: No parameter file
	else
		echo ::DIR:: $vDir
		echo ::FILE:: $vFile
		cd $vDir
		cvs log $vFile | more
		cd $vCurDir
	fi
}
function _last_installed {
	tac /var/log/pacman.log | grep -i "] installed"  | more
}
alias lastfiles='_last_files'
function _last_files {
	MYNR=$1
	if [ "$MYNR" == "" ]; then
		MYNR=10
	fi
	MYPATH=$2
	if [ "$MYPATH" == "" ]; then
		MYPATH=.
	fi
	echo - !!! Usage: lastfiles Arg1_NrOfFiles_10 Arg2_Path_. !!! -
	echo - !!! Find last $MYNR files in $MYPATH path [!www_write !CVS] !!! -
	find $MYPATH -not \( -name 'www_write' -prune -o -name 'CVS' -prune \) -type f -printf "%T@ %TY-%Tm-%Td %TH:%TM:%.2TS %p\n" | sort -nr | head -n $MYNR | cut -d ' ' -f 2-
}
alias firstfiles='_first_files'
function _first_files {
	MYNR=$1
	if [ "$MYNR" == "" ]; then
		MYNR=10
	fi
	MYPATH=$2
	if [ "$MYPATH" == "" ]; then
		MYPATH=.
	fi
	MYNAME=$3
	if [ "$MYNAME" != "" ]; then
		_MYNAME=" -name '$MYNAME'"
	fi
	echo - !!! Usage: firstfiles Arg1_NrOfFiles_10 Arg2_Path_. Arg3_Name_NONE !!! -
	echo - !!! Find first $MYNR files in $MYPATH path [!www_write !CVS] of name \"$MYNAME\" !!! -
	if [ "$MYNAME" != "" ]; then
		find $MYPATH -name "${MYNAME}" -not \( -name 'www_write' -prune -o -name 'CVS' -prune \) -type f -printf "%T@ %TY-%Tm-%Td %TH:%TM:%.2TS %p\n" | sort -n | head -n $MYNR | cut -d ' ' -f 2-
	else
		find $MYPATH -not \( -name 'www_write' -prune -o -name 'CVS' -prune \) -type f -printf "%T@ %TY-%Tm-%Td %TH:%TM:%.2TS %p\n" | sort -n | head -n $MYNR | cut -d ' ' -f 2-
	fi
}
function diffproj {
	diff -Nr --brief --exclude="www_write" --exclude="CVS" --exclude="*update*.sh" --exclude="cfg_scmignore.*" $1 $2
}
function diffproj_ {
	diff -Nr --exclude="www_write" --exclude="CVS" --exclude="*update*.sh" --exclude="cfg_scmignore.*" $1 $2
	# difft $1 $2
}
function diffproj2 {
	diff -Nr --brief --exclude="www_write" --exclude="CVS" $1 $2
}
function diffproj2_ {
	diff -Nr --exclude="www_write" --exclude="CVS" $1 $2
}
function grepl {
	# Usage:
	#   grepl PATTERN [FILE]

	# how many characters around the searching keyword should be shown?
	context_length_before=20
	context_length_after=30

	# What is the length of the control character for the color before and after the matching string?
	# This is mostly determined by the environmental variable GREP_COLORS.
	control_length_before=$(($(echo a | grep --color=always a | cut -d a -f '1' | wc -c)-1))
	control_length_after=$(($(echo a | grep --color=always a | cut -d a -f '2' | wc -c)-1))

	grep -aE --color=always "$1" $2 | grep --color=none -aoE ".{0,$(($control_length_before + $context_length_before))}$1.{0,$(($control_length_after + $context_length_after))}"
}
function hping {
	hping3 $1 -p $2 -c 2 -S
}
function psm {
	if [ "$1" == "" ]; then
		$_SUDO ps_mem
	else
		$_SUDO ps_mem | grep -e Program -e $1
	fi
}

function _get_cur_dir_md5 {
	echo "$(pwd -P | md5sum | awk '{print $1}')"
}

function _get_rand_str {
	CNT=$1
	if [ "$CNT" == "" ]; then
		CNT=20
	fi
	RAND=`cat /dev/urandom | tr -dc 'a-zA-Z0-9' | head -c${1:-$CNT}`
	echo $RAND
}

function _test {
	_USERTMP=michalm
}

function _synch_project_mode {
	vProjectShort=$1
	vMode=$2;
	###
	if [ "$vProjectShort" == "sam" ]; then
		vClient=aym
		vCfg=cfg_almacg_samp_${vMode}.php5
		vSrc=/home/$_USER/mih/projects/mparker/p_samp_test/src/
		vTrg=${vProjectShort}_synch:/home/company/${vClient}/docker/samp_data/web_data/html/wwwsamp/${vMode}_cc/src/
	elif [ "$vProjectShort" == "samaru" ]; then
		vClient=aru
		vCfg=cfg_almacg_samp_${vMode}.php5
		vSrc=/home/$_USER/mih/projects/mparker/p_samp_test/src/
		vTrg=aru:/home/company/scr/docker/scrm_data/web_data/arubico_html/samp_tmp/test/src/
	elif [ "$vProjectShort" == "scr" ]; then
		vClient=scr
		vCfg=cfg_scr_crm_${vMode}.php5
		vSrc=/home/$_USER/mih/projects/mparker/p_scr_crm_test/src/
		vTrg=${vProjectShort}_synch:/home/company/${vClient}/docker/scrm_data/web_data/htmlssl/${vClient}/${vMode}_cc/src/
	else
		echo ::ERROR: Synch-project[${vProjectShort}]-mode[${vMode}] has no defined configuration
		return
	fi
	###
	if [ "`hostname`" == "box" ]; then
		echo ::Synch-project[${vProjectShort}]-mode[${vMode}] started $(date -Is) ;
		echo ;
		echo ::CLEAR HASHED: _hashed_remove_in_projects ;
		_hashed_remove_in_projects
		echo ;
		COMMAND=(rsync -avzh --no-perms --omit-dir-times --omit-link-times --exclude='.git' --exclude='CVS' --exclude='*_scmignore*' $vSrc $vTrg)
		COMMAND_CFG=(rsync -a --no-perms ${vSrc}htdocs/cfg/${vCfg} ${vTrg}htdocs/cfg/cfg_scmignore.php5)
		echo ::COMMAND: "${COMMAND[@]}" ; echo ::COMMAND_CFG: "${COMMAND_CFG[@]}" ;
		echo ;
		# return
		###
		"${COMMAND[@]}"
		"${COMMAND_CFG[@]}"
		while inotifywait -r -e modify,create,delete --exclude '\.git|CVS|.*_scmignore.*' $vSrc; do
			"${COMMAND[@]}"
			echo :Synch-project[${vProjectShort}]-mode[${vMode}] on-change finished $(date -Is)
			echo ;
		done
	else
		echo ::ERROR: Synch-project[${vProjectShort}]-mode[${vMode}] available only on "box"
		echo ;
	fi
}

function _synch_sam {
	_synch_project_mode sam prod
}

function _synch_sam_test {
	_synch_project_mode sam test
}

function _synch_scr {
	_synch_project_mode scr prod
}

function _synch_scr_test {
	_synch_project_mode scr test
}

alias _init='_init'
function _init {
	_USERTMP=michalm
	# =================================================== #
	# =================================================== #
	if [ "$1" == "" ]; then
		if [ "`hostname`" == "box" ]; then
			_init upload_init
		else
			_init download_init
		fi
	fi
	# =================================================== #
	# =================================================== #
	if [ "$1" == "upload_init" ]; then
		_CURDIR_upload_init=`pwd`
		if [ "`hostname`" == "box" ]; then
			echo ::UPLOAD INIT FILES.
			_TMPREPODIR=/tmp/bashrc.`_get_rand_str`
			# _TMPREPODIR=/tmp/bashrc.111
			#
			_FILES=()
			_FILES+=( /home/$_USERTMP/x/.bashrc,$_TMPREPODIR/x/.bashrc )
			_FILES+=( /home/$_USERTMP/x/.vimrc,$_TMPREPODIR/x/.vimrc )
			_FILES+=( /home/$_USERTMP/x/.xscreenrc,$_TMPREPODIR/x/.xscreenrc )
			#
			rm -rf $_TMPREPODIR ; git clone git+ssh://git@github.com/mezise/bashrc.git $_TMPREPODIR
			cd $_TMPREPODIR
			#
			for row in ${_FILES[@]};
			do
				_FILE_SOURCE=${row%%,*}
				_FILE_TARGET=${row##*,}
				$_SUDO \cp -f $_FILE_SOURCE $_FILE_TARGET
				git add $_FILE_TARGET
			done
			#
			git commit -a -m 'autocommit'
			git push -u -f origin master
			#
			\rm -rf $_TMPREPODIR
			#
		else
			echo ::CANNOT UPLOAD INIT FILES. Not a box machine.
		fi
		cd $_CURDIR_upload_init
		_init base_init
		cd $_CURDIR_upload_init
	fi
	# =================================================== #
	# =================================================== #
	if [ "$1" == "download_init" ]; then
		_CURDIR_download_init=`pwd`
		source /etc/os-release
		if [ "$ID_LIKE" == "" ]; then
			ID_LIKE=$ID
		fi
		OS=$ID_LIKE
		if [ "$OS" == "arch" ]; then
			INSTALL_CMD="pacman -S --needed"
		elif [ "$OS" == "debian" ]; then
			INSTALL_CMD="apt install"
		else
			INSTALL_CMD="echo !NO_INSTALL_CMD!"
		fi
		if ! command -v sudo 2>&1 > /dev/null; then
			echo ::INSTALL [sudo].
			$INSTALL_CMD sudo
		fi
		INSTALL_CMD="sudo "$INSTALL_CMD
		##
		if [ -d /home/$_USERTMP/t ]; then
			mkdir -p /home/$_USERTMP/t/
		fi
		##
		if command -v sudo 2>&1 > /dev/null; then
			if [ $(grep -c "^$_USERTMP:" /etc/passwd) -eq 0 ]; then
				echo ::ADD user [$_USERTMP].
				sudo groupadd -g 1000 $_USERTMP
				sudo useradd -u 1000 -m -g $_USERTMP -d /home/$_USERTMP -s /bin/bash $_USERTMP
				sudo passwd -l $_USERTMP
			fi
			if ! command -v git 2>&1 > /dev/null; then
				echo ::INSTALL [git].
				$INSTALL_CMD git
			fi
			if ! command -v screen 2>&1 > /dev/null; then
				echo ::INSTALL [screen].
				$INSTALL_CMD screen
			fi
			if ! command -v nvim 2>&1 > /dev/null; then
				echo ::INSTALL [nvim/neovim].
				$INSTALL_CMD neovim
			fi
			if ! command -v wget 2>&1 > /dev/null; then
				echo ::INSTALL [wget].
				$INSTALL_CMD wget
			fi
			if ! command -v helix 2>&1 > /dev/null; then
				echo ::INSTALL [helix].
				if [ "$OS" == "debian" ]; then
					cd /home/$_USERTMP/t/ ; wget https://github.com/helix-editor/helix/releases/download/25.01.1/helix_25.1.1-1_amd64.deb
					sudo apt install ./helix_25.1.1-1_amd64.deb
					if [ ! -f /usr/bin/helix ]; then
						sudo ln -s /usr/bin/hx /usr/bin/helix
					fi
				else
					$INSTALL_CMD helix
				fi
			fi
			if [ "$OS" == "arch" ]; then
				if ! command -v pikaur 2>&1 > /dev/null; then
					echo ::INSTALL [pikaur].
					mkdir -p /tmp/pikaur_install
					cd /tmp/pikaur_install
					$INSTALL_CMD base-devel git
					git clone https://aur.archlinux.org/pikaur.git
					cd pikaur
					makepkg -fsri
					cd /home/$_USERTMP/
				fi
			fi
		fi
		#
		if ! command -v git 2>&1 > /dev/null; then
			echo ::ERROR - [git] programm is not installed.
		else
			echo ::DOWNLOAD INIT FILES.
			# _TMPREPODIR=/tmp/bashrc.`_get_rand_str`
			RAND=`cat /dev/urandom | tr -dc 'a-zA-Z0-9' | head -c20`
			_TMPREPODIR=/tmp/bashrc.$RAND
			#
			git clone https://github.com/mezise/bashrc.git $_TMPREPODIR
			mkdir -p /home/$_USERTMP/xx
			\cp -af $_TMPREPODIR/x/. /home/$_USERTMP/xx/
			\rm -rf $_TMPREPODIR
			chown -R $_USERTMP:$_USERTMP /home/$_USERTMP/xx
			#
			grep -qF "source /home/$_USERTMP/xx/.bashrc" /home/$_USERTMP/.bashrc \
				|| echo "source /home/$_USERTMP/xx/.bashrc" >> /home/$_USERTMP/.bashrc
			# _rrb
			source /home/$_USERTMP/.bashrc ;
			# =================================================== #
			# screen #
			if [ ! -f /home/$_USERTMP/.screenrc ]; then
				cd /home/$_USERTMP/
				ln -s xx/.xscreenrc .screenrc
			fi
			if [ ! -f /home/$_USERTMP/.screenrc_r ]; then
				\cp -af /home/$_USERTMP/xx/.xscreenrc /home/$_USERTMP/.screenrc_r
			fi
			CAPOLD='caption always "%{= kw}%-w%{= BW}%n %t%{-}%+w %-="'
			CAPNEW='caption always "%{= 7;0}%-w%{= 7;67}%n %t%{-}%+w %-="'
			if [ $(screen -v | grep -c " 4.") -eq 0 ]; then
				CAP1=$CAPOLD
				CAP2=$CAPNEW
			else
				CAP1=$CAPNEW
				CAP2=$CAPOLD
			fi
			if [ -f /home/$_USERTMP/.screenrc ]; then
				sed -i "s|$CAP1|$CAP2|" /home/$_USERTMP/.screenrc
			fi
			if [ -f /home/$_USERTMP/.screenrc_r ]; then
				sed -i "s|$CAP1|$CAP2|" /home/$_USERTMP/.screenrc_r
			fi
			# =================================================== #
			# vim #
			if [ ! -f /home/$_USERTMP/.vimrc ]; then
				cd /home/$_USERTMP/
				ln -s xx/.vimrc .vimrc
			fi
			# =================================================== #
			if [ "$OS" == "arch" ]; then
				sed -i "s|showdownloadsize = no|showdownloadsize = yes|" /home/$_USERTMP/.config/pikaur.conf
				sed -i "s|reversesearchsorting = no|reversesearchsorting = yes|" /home/$_USERTMP/.config/pikaur.conf
				sed -i "s|dynamicusers = root|dynamicusers = never|" /home/$_USERTMP/.config/pikaur.conf
				sed -i "s|userid = 0|userid = 1000|" /home/$_USERTMP/.config/pikaur.conf
				sed -i "s|groupid = 0|groupid = 1000|" /home/$_USERTMP/.config/pikaur.conf
			fi
			# =================================================== #
		fi
		cd $_CURDIR_download_init
		_init base_init
		cd $_CURDIR_download_init
	fi
	# =================================================== #
	# =================================================== #
	if [ "$1" == "base_init" ]; then
		_CURDIR_base_init=`pwd`
		echo ::EXEC COMMON INIT.
		mkdir -p /home/$_USERTMP/.config/helix/
		cat >/home/$_USERTMP/.config/helix/config.toml <<EOL
[editor]
bufferline = "always"
mouse = true

[editor.file-picker]
hidden = false
deduplicate-links = false
EOL
		cd $_CURDIR_base_init
	fi
	# =================================================== #
	# =================================================== #
}

alias _setinit='_setinit'
function _setinit {
	_init upload_init
}

alias upd_sam='_upd_sam'
function _upd_sam {
	FILE=$1
	if [ "$FILE" == "" ]; then
		echo ":INFO: Parameter 1 should be a path"
	else
		if [[ ! -f "$FILE" ]]; then
			echo ":WARN: Not existing file: ""$FILE"
		fi
		echo "...updating file: ""$FILE"
		cvs -d :ext:aymingcvs@repo.arubico.com:/srv/cvsroot update "$FILE"
		chmod 770 "$FILE"
		chown www-data:www-data "$FILE"
		ls -la "$FILE"
	fi
}

alias upd_scr='_upd_scr'
function _upd_scr {
	FILE=$1
	if [ "$FILE" == "" ]; then
		echo ":INFO: Parameter 1 should be a path"
	else
		if [[ ! -f "$FILE" ]]; then
			echo ":WARN: Not existing file: ""$FILE"
		fi
		echo "...updating file: ""$FILE"
		cvs -d :ext:scrcvs@repo.arubico.com:/srv/cvsroot update "$FILE"
		chmod 770 "$FILE"
		chown http:http "$FILE"
		ls -la "$FILE"
	fi
}

function _function_add_new_above_dummy {
	:
}

# === PROMPTS ===
. /etc/environment
if [ -z "$MICHALM_SERVER_NAME" ]; then
	MY_SERVER=$(hostname)
else
	MY_SERVER=${MICHALM_SERVER_NAME}
fi
myPromptSign=$
if [ $(id -u) = 0 ]; then
	myPromptSign=#
fi
export PS1="[$MY_SERVER.\u \w] \n$myPromptSign "
function wtitle {
	if [ "$1" == "$(hostname)" ]; then
		myhost=$1
	else
		myhost=$1"."$(hostname)
	fi
	export PS1="\[\033]0;$myhost.\u:\w\007\]$PS1"
}
wtitle $MY_SERVER
# ===

#if [ -f /home/michalm/proxy_on.sh ] ; then
#	. /home/michalm/proxy_on.sh
#fi
if [[ $TERM == *screen* ]]; then
	export TERM=screen-256color
	unset TERMCAP
else
	export TERM=xterm-256color
fi
export TERMINAL=/usr/bin/alacritty
# export TERMINAL=/usr/bin/xterm
export EDITOR=nvim
export CVSROOT=:extssh:michalmcvs@repo.arubico.com:/srv/cvsroot
export LC_ALL=C
#
export QT_QPA_PLATFORMTHEME=qt5ct
export ANDROID_HOME=/home/$_USER/Android/Sdk/
export ANDROID_SDK_ROOT=/home/$_USER/Android/Sdk/
# Set PATH:
PATH=~$_USER/bin/\
:/home/t/cargo/bin/\
:/home/t/target/release/\
:/home/t/target/debug/\
:/usr/sbin/\
:/sbin/\
:${ANDROID_HOME}tools/:${ANDROID_HOME}platform-tools/\
:$PATH\
""
export PATH
# Remove duplicates from PATH:
if [[ -x /usr/bin/awk ]]; then export PATH=`printf %s "$PATH" | awk -v RS=: '{ if (!arr[$0]++) {printf("%s%s",!ln++?"":":",$0)}}'` ; fi
#
export FZF_DEFAULT_OPTS="-m --preview '(bat --style=numbers --color=always {} || cat {}) 2> /dev/null | head -300' --preview-window='right:hidden:wrap' --history=$HOME/.fzf_history --bind ctrl-a:select-all,ctrl-d:deselect-all,f2:toggle-preview --ansi"
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git --color=always'
export DUPLICACY_SSH_KEY_FILE='/root/.ssh/id_rsa'
# Begin: Rust.
export RUSTUP_HOME=/home/t/rustup
export CARGO_HOME=/home/t/cargo
export CARGO_TARGET_DIR=/home/t/target
export CARGO_BUILD_JOBS=2
export SCCACHE_DIR=/home/t/sccache
export RUSTC_WRAPPER=sccache
# export RUSTC_WRAPPER=kache
export BINSTALL_DISABLE_TELEMETRY=true
export DOWNGRADE_FROM_ALA=1 # https://wiki.manjaro.org/index.php/Downgrading_packages
# End.

if [ "`hostname`" == "box" ]; then
	export LANG=en_CA.utf8
	export LC_ALL=en_CA.utf8
fi
