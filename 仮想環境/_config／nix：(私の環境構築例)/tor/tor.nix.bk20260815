{ config, lib, pkgs, ... }:

let
	cfg = config.services.torProxy;

	torConfig = pkgs.writeText "torrc" ''
		SocksPort 127.0.0.1:9050

		DataDirectory /var/db/tor

		# Torへの接続が確立するまで起動完了扱いにしない
		ClientOnly 1
		ExitRelay 0

		# 不要なリレー機能を無効化
		ExitNodes {jp}
#不要		StrictExitNodes 1
		StrictNodes 1	# 可能なら指定出口を使う。
#		ExcludeNodes {bd},{be},{bf},{bg},{ba},{bb},{wf},{bl},{bm},{bn},{bo},{bh},{bi},{bj},{bt},{jm},{bv},{bw},{ws},{bq},{br},{bs},{je},{by},{bz},{ru},{rw},{rs},{lt},{re},{lu},{lr},{ro},{ls},{gw},{gu},{gt},{gs},{gr},{gq},{gp},{gy},{gg},{gf},{ge},{gd},{gb},{ga},{gn},{gm},{gl},{kw},{gi},{gh},{om},{jo},{hr},{ht},{hu},{hk},{hn},{hm},{kr},{ad},{pr},{ps},{pw},{pt},{kn},{py},{ai},{pa},{pf},{pg},{pe},{pk},{ph},{pn},{pl},{pm},{zm},{eh},{ee},{eg},{za},{ec},{al},{ao},{kz},{et},{zw},{ky},{es},{er},{me},{md},{mg},{mf},{ma},{mc},{uz},{mm},{ml},{mo},{mn},{mh},{mk},{mu},{mt},{mw},{mv},{mq},{mp},{ms},{mr},{au},{ug},{my},{mx},{vu},{fr},{aw},{af},{ax},{fi},{fj},{fk},{fm},{fo},{ni},{nl},{no},{na},{nc},{ne},{nf},{ng},{nz},{np},{nr},{nu},{ck},{ci},{ch},{co},{cn},{cm},{cl},{cc},{ca},{cg},{cf},{cd},{cz},{cy},{cx},{cr},{kp},{cw},{cv},{cu},{sz},{sy},{sx},{kg},{ke},{ss},{sr},{ki},{kh},{sv},{km},{st},{sk},{sj},{si},{sh},{so},{sn},{sm},{sl},{sc},{sb},{sa},{sg},{se},{sd},{do},{dm},{dj},{dk},{de},{ye},{at},{dz},{us},{lv},{uy},{yt},{um},{tz},{lc},{la},{tv},{tw},{tt},{tr},{lk},{li},{tn},{to},{tl},{tm},{tj},{tk},{th},{tf},{tg},{td},{tc},{ly},{va},{vc},{ae},{ve},{ag},{vg},{iq},{vi},{is},{ir},{am},{it},{vn},{aq},{as},{ar},{im},{il},{io},{in},{lb},{az},{ie},{id},{ua},{qa},{mz}
#		NumEntryGuards 4
#		ExcludeNodes {jp},{us},{gb},{ca},{au},{nz},{dk},{fr},{nl},{no},{de},{be},{it},{es},{il},{sg},{kr},{se},127.0.0.1
#		ExcludeExitNodes {jp},{us},{gb},{ca},{au},{nz},{dk},{fr},{nl},{no},{de},{be},{it},{es},{il},{sg},{kr},{se},{bg},{cz},{fi},{hu},{ie},{lv}
		EntryNodes {jp}

#		SocksPort 127.0.0.1:9050
#		SocksPolicy accept 127.0.0.1:9050
		SocksPolicy accept 127.0.0.1
		SocksPolicy reject *

		TestSocks 1
		SafeSocks 1

		Log notice stdout
	'';

	torToggle = pkgs.writeShellScriptBin "tor-toggle" ''
		#!/bin/bash
		set -euo pipefail

		TOR_PORT="9050"
		TOR_HOST="127.0.0.1"

		# 現在のネットワークサービスを取得
		SERVICES="$(networksetup -listallnetworkservices | tail -n +2)"

		is_active() {
			networksetup -getinfo "$1" >/dev/null 2>&1
		}

		proxy_enabled() {
			local service="$1"

			networksetup -getproxy "$service" 2>/dev/null \
				| grep -q '^SOCKSEnabled: Yes$'
		}

		enable_proxy() {
			local service="$1"

			if ! is_active "$service"; then
				return 0
			fi

			echo "Enabling Tor SOCKS proxy on: $service"

			sudo networksetup \
				-setsocksfirewallproxy \
				"$service" \
				"$TOR_HOST" \
				"$TOR_PORT"

			sudo networksetup \
				-setsocksfirewallproxystate \
				"$service" \
				on
		}

		disable_proxy() {
			local service="$1"

			if ! is_active "$service"; then
				return 0
			fi

			echo "Disabling Tor SOCKS proxy on: $service"

			sudo networksetup \
				-setsocksfirewallproxystate \
				"$service" \
				off
		}

		tor_ready() {
			${pkgs.netcat}/bin/nc \
			-z \
			"$TOR_HOST" \
			"$TOR_PORT" \
			>/dev/null 2>&1
		}

		show_status() {
			echo
			echo "=== Tor status ==="

			if tor_ready; then
				echo "Tor SOCKS: READY ($TOR_HOST:$TOR_PORT)"
			else
				echo "Tor SOCKS: NOT READY"
				return 1
			fi

			echo
			echo "=== Network proxy status ==="

			while IFS= read -r service; do
			[ -z "$service" ] && continue

			if proxy_enabled "$service"; then
				echo "[ON]  $service"
			else
				echo "[OFF] $service"
			fi
			done <<< "$SERVICES"
		}

		case "''${1:-}" in
		on)
			echo "Waiting for Tor..."

#			for i in {1..30}; do
#			for i in {1..60}; do
			for i in {1..15}; do
				if tor_ready; then
					break
				fi

				sleep 1
			done

			if ! tor_ready; then
				echo "ERROR: Tor is not listening on $TOR_HOST:$TOR_PORT"
				exit 1
			fi

			while IFS= read -r service; do
			[ -z "$service" ] && continue
			enable_proxy "$service"
			done <<< "$SERVICES"

			echo
			echo "Tor proxy: ON"
			show_status
		;;

		off)
			while IFS= read -r service; do
			[ -z "$service" ] && continue
			disable_proxy "$service"
			done <<< "$SERVICES"

			echo
			echo "Tor proxy: OFF"
			show_status || true
		;;

		status)
			show_status || true
		;;

		test)
			echo "Testing Tor connection..."

			${pkgs.curl}/bin/curl \
			--fail \
			--silent \
			--show-error \
			--socks5-hostname "$TOR_HOST:$TOR_PORT" \
			https://check.torproject.org/api/ip

			echo
		;;

		*)
			echo "Usage:"
			echo
			echo "  sudo tor-toggle on"
			echo "  sudo tor-toggle off"
			echo "  tor-toggle status"
			echo "  tor-toggle test"
			echo
			exit 1
			;;
			esac
	'';

in
{
	options.services.torProxy = {
		enable = lib.mkEnableOption "Tor proxy";

		torPort = lib.mkOption {
			type = lib.types.port;
			default = 9050;
			description = "Local Tor SOCKS5 port.";
		};
	};

	config = lib.mkIf cfg.enable {

		environment.systemPackages = [
			pkgs.tor
			pkgs.curl
			pkgs.netcat
			torToggle
		];

		environment.etc."torrc".source = torConfig;

		# Tor daemon
		launchd.daemons.tor-proxy = {
			serviceConfig = {
				ProgramArguments = [
					"${pkgs.tor}/bin/tor"
					"-f"
					"/etc/torrc"
				];

				RunAtLoad = true;
				KeepAlive = true;

				ProcessType = "Background";

				StandardOutPath = "/var/log/tor.log";
				StandardErrorPath = "/var/log/tor-error.log";
			};
		};

		# Torのデータディレクトリ
		system.activationScripts.torProxy = {
			text = ''
				mkdir -p /var/db/tor
				chmod 700 /var/db/tor
			'';
		};
	};
}
