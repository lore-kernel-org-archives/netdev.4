Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466058;
	b=zGXU6/JVe1+jufJ8VJ+V1BtOTNZq0qK2e+UM2N41vSmrYSEKD0LOy0HizfyFmbtiWWX1
	 pZJ2+IXHsVsSUS3yn183t2TRzrxIsBCVX3HIeoUEMO7X+7dccRRVRkvXGkfI/AkjHr4vB
	 BbnAr5UheN8T0CsB03M2Lauh90JPP19zjP0SDi+0MPT7vD4v6/qfGYDJ3K9ZqBNkrIcNw
	 lagskWQtRxpgnrM6jLxoZ7Js1HBB1C6fG7PmTRvdqhwlNP/p8Bplwz6Oio4gXgwcgjD3T
	 AIg85ZNHEnPrgGXHUds22aZc0yapX72JqW+7AiClxTAeQmzF6+ID8L3KgbMn2k30SXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SUzysgb4+uarClmUvFp8+qkGeraq0tAnXfEyo6q4UVo=;
	b=vSdvWIv73InvPMCk4ZDrDny7P17qEI+Cv0seH+82s/6+qNcyF0J8huLf9L6MIUTBHlY+
	 Q/xZBLrNzfUCJEys8zO/somRmvm1hV5K+/Y5lpczXAp5NTZqsWpzWkewP4LwP/Za1Wqc4
	 KlSB6DVed3b7hkoXA/8WOAbD18PbaQ8Mbqk/K35XtY3+Bkyxd2Q453aY0nPH3LKu2Q5LC
	 cK2bIcxEDq/DTuSzLRFvxOekTG10BMdPUcvlmqDP1nSYkLq5+dR4pkYc7IF0SLexmV5SX
	 O/b1zZ+Yxr5HFWAHF3DK2qRUXwxXbramVhiA3ggfxv0QeqkFpvywCxfPSIrPBIohT8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U3XUcAwr;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E033F606A6AC
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 13:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E033F606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U3XUcAwr
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5552e47aa3so704531866b.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 05:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798466056; x=1799070856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SUzysgb4+uarClmUvFp8+qkGeraq0tAnXfEyo6q4UVo=;
        b=U3XUcAwraCEF2jpeYIPftLN2jJgKULG3Kn6Z5zgR/oS/0+xl2+rKTB+D1vBXDH2AaI
         R5ScQJfIJy0afNg/zAEW0hSbsAiFMFU1WHJl9vsnqDqxIPRaovDk0IVd0p7zMkG9yARi
         9MA45WKiKqg7BLT0iWAbROpU1A+IjZCBZuRWzHJGQkslWtS1DjVE2AXdLO9qTQH0hWOv
         LWB8ZtCyJTo+YdwGIr5ZUdEOcaSga6lQZIc8Bifr12M+lPBfnzLPAwXTJvywk9e2j8pb
         eeS3h/sFEF/pgCwP3WdcW4dhBs5Mb+GtHJ4er0QaWlN9vjFN6wbcLirqCZnn/d6+nu7O
         tRfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466056; x=1799070856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SUzysgb4+uarClmUvFp8+qkGeraq0tAnXfEyo6q4UVo=;
        b=tgEVIaWyCgCrJ30AyL/wHNPHdMiinj1bzhkGHrwFTTSSIV++k7AWD5di9b/FhAQpIy
         PQSt/FQmx8cZpJTdIaSBU+PQ0PmvWpHzPwtiZoyM3FQNYS/5/4go8Zx5BY1vrwEtKBeI
         6vON57c3V2cCcwTwgEwyFQprSEWa4WzL+4G1c7147hVz2EcWbZVT69Ynhyq4XUBKXKrE
         R4QibLuCsJnsx1u0AzSglLL9r1R7Q+AZKaB7OFwLt1X0fIatGWiUZieBaGMgtr0ICYlc
         rhEiwxY1SBZfurc5JvEiqDNM6CF9qTZmI9Jzzx+5Glx0DeyZH39pjxmfWwJAxRbbIgnQ
         FQ4w==
X-Gm-Message-State: AB4q+uEELqpYVNRj6ESu0wbHBwCWPGy8AHxXOMJ7hdszSyeNnBI+5wpX
	RYOSOcuH8WSEAoboSk+dydKPUfZkREmcwBVWRCTsZlW/B7IZEdvKmVwDIHoWDTozgcmkKkYIFTG
	Gangctdh4
X-Gm-Gg: AZFdTZfNNi/+UJXYaNtGZh08pQ6admS6AQg0Ua2nNWA/Eg3oMz2gXlw4lGofTe0Y/cD
	zcZiNP1AD/A7Zd6qabCqa8QQdXjZQ1COdQZi2Ogu3yyrxiWsie/3RnWB0BWuyEWvcD/7VUOoUvb
	bk4yvUaAyJVlreyDo2DEhuX1qR64tAb6JlGJLJnWtR0vEJ65A3xNUiSOgdhxDrsSriwNhGIMDkY
	1452pj03Wn1jH9h8cFhAXPH1Wjl7e3coKRXLMsK6+eFr1RIQ9RXlBEaPKa/3yl3aPQ5ncfRAv1f
	myFunzxShwKM8ZElWx7RhDj618yCKZoev7MYOX/XvYatTNs7FV5KK1bcPpAPhTH76V5f+nI94kB
	m8Guu99ClGTg8bKalx20yVBvh27b/MNg3Z2bKVRidSzYNBYm6NP+R1MNoolQYBZcDZtYDTTtArG
	n21UOc2gLWMenMzsb9MtHnNjcnLaN8VpqtZYZgJk/iskSnY3LllLjuVBOYOs/qe4v883C2q4QBD
	+hpTIQMTFqr9D9YIYhG0H6BBtScZMxbUElm+ILptotAD/9UsgS9UJqVNK4erkY0p7xqzcD9ai5b
	x1ZUW5gRVD74DVXZ0nuqpdC9F2q2YwyaSjKWk+UHCnwNVqJzVvt0zcPnj7TBquwNYILQGThZpba
	LgXdopiGoUQ2TIHOgdHUTruTrrpclRRYaGdntDCEKIvxwUIes3Toh8maSs5MvwbPUJIyM81XKeW
	Gh6Pz3tQnYEksn3J2GXnJI6/WUt9g8qoqN3wN/tft6awzVAeC+TcPZJlC6JqTzbZhJEgpDnFwsd
	qtTGO3XcCoCakdWf5eByMUutFl5XDjE6m+5+6hFVzqfrqwBWmC3bI7zjC1kYFjqmnLSf/nrodjz
	4WwIhnsLe5HinNLTWKFXDTAZ3hQiZikNJHVoO3oNSE/BoOp+PulljO/prc1Lp6k=
X-Received: by 2002:a17:907:dab:b0:c51:982e:28be with SMTP id a640c23a62f3a-c59ea815e86mr1128972166b.26.1798466056287;
        Mon, 28 Dec 2026 05:54:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f789sm781973766b.12.2026.12.28.05.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:15 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	steffen.klassert@secunet.com,
	nbd@nbd.name,
	kuniyu@google.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/2] selftests: forwarding: add a fraglist GRO forwarding test
Date: Mon, 28 Dec 2026 14:54:10 +0100
Message-ID: <a8b56d563ccaec29ecaee7b3e8a2f359f82329d7.1798465950.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798465950.git.julius@bairaktaris.de>
References: <cover.1798465950.git.julius@bairaktaris.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Send UDP packets through a router that has rx-gro-list on its ingress
port and check that all of them leave with the decremented TTL or hop
limit, for IPv4 and IPv6, unicast and through a multicast route.

Filters on the egress port count the packets that the router's stack
sends. The test fails when none of them is longer than the MTU, as GRO
did not build any then, and is skipped when more packets arrive than the
stack sent, as the hardware forwards them then.

TCP is left out. Plain TCP GRO also gives every segment the TTL of the
first, and the packets do not show which of the two GRO types built
them. The code under test is the same for both protocols.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2, all from the Sashiko review except the last one:
 - Drop the TCP cases. They passed with plain TCP GRO, too. The checks of
   the listening socket, the change of the TSO setting and the dependence
   on the default TTL are gone with them.
 - Count the packets of the flow that the stack sends instead of
   comparing the SNMP counters of the namespace, and skip the test when
   the hardware forwards. It passed in that case, and other traffic could
   fail it.
 - Fail when the sender fails.
 - Skip the test without ethtool or when a feature cannot be set, and
   leave a feature alone that has the right value.
 - Drop the UDP packets at H2, which answered them with ICMP errors.
 - Use the adf_ helpers and cleanup() of lib.sh.
 - Silence SC2119 for adf_mcd_start (NIPA shellcheck).

 .../testing/selftests/net/forwarding/Makefile |   1 +
 .../net/forwarding/router_fraglist_gro.sh     | 226 ++++++++++++++++++
 2 files changed, 227 insertions(+)
 create mode 100755 tools/testing/selftests/net/forwarding/router_fraglist_gro.sh

diff --git a/tools/testing/selftests/net/forwarding/Makefile b/tools/testing/selftests/net/forwarding/Makefile
index 1bdfd141c0fb3..ae2fb1531d54b 100644
--- a/tools/testing/selftests/net/forwarding/Makefile
+++ b/tools/testing/selftests/net/forwarding/Makefile
@@ -75,6 +75,7 @@ TEST_PROGS := \
 	router_bridge_vlan_upper.sh \
 	router_bridge_vlan_upper_pvid.sh \
 	router_broadcast.sh \
+	router_fraglist_gro.sh \
 	router_mpath_nh.sh \
 	router_mpath_nh_res.sh \
 	router_mpath_seed.sh \
diff --git a/tools/testing/selftests/net/forwarding/router_fraglist_gro.sh b/tools/testing/selftests/net/forwarding/router_fraglist_gro.sh
new file mode 100755
index 0000000000000..01a2739075aea
--- /dev/null
+++ b/tools/testing/selftests/net/forwarding/router_fraglist_gro.sh
@@ -0,0 +1,226 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# With rx-gro-list on $rp1, GRO chains the UDP packets of a flow into one
+# SKB_GSO_FRAGLIST packet. The router forwards it, and as $rp2 has tx-gso-list
+# off, the stack segments it again on the way out. Every segment must leave
+# with the TTL or hop limit that forwarding gave the packet.
+#
+# +--------------------+                     +----------------------+
+# | H1                 |                     |                   H2 |
+# |                    |                     |                      |
+# |              $h1 + |                     | + $h2                |
+# |     192.0.2.2/28 | |                     | | 198.51.100.2/28    |
+# | 2001:db8:1::2/64 | |                     | | 2001:db8:2::2/64   |
+# +------------------|-+                     +-|--------------------+
+#                    |                         |
+# +------------------|-------------------------|--------------------+
+# | ROUTER           |                         |                    |
+# |             $rp1 +                         + $rp2               |
+# |     192.0.2.1/28                             198.51.100.1/28    |
+# | 2001:db8:1::1/64                             2001:db8:2::1/64   |
+# +-----------------------------------------------------------------+
+
+ALL_TESTS="
+	ipv4_unicast
+	ipv6_unicast
+	ipv4_mcast
+	ipv6_mcast
+"
+NUM_NETIFS=4
+source lib.sh
+source tc_common.sh
+
+require_command "$MCD"
+require_command "$MC_CLI"
+require_command dc
+require_command ethtool
+
+TTL=64
+PORT=5000
+PKTS=1000
+
+# Set a feature until the defer scope ends, skip the test if that fails.
+adf_feature_set()
+{
+	local dev=$1; shift
+	local feature=$1; shift
+	local val=$1; shift
+	local orig
+
+	orig=$(ethtool -k "$dev" | awk -v f="$feature:" '$1 == f { print $2 }')
+	[[ $orig == "$val" ]] && return
+
+	if ! ethtool -K "$dev" "$feature" "$val"; then
+		log_test_skip "$dev: cannot turn $feature $val"
+		exit "$EXIT_STATUS"
+	fi
+	defer ethtool -K "$dev" "$feature" "$orig"
+}
+
+router_create()
+{
+	local flush_timeout=/sys/class/net/$rp1/gro_flush_timeout
+
+	adf_ip_link_set_up "$rp1"
+	adf_ip_addr_add "$rp1" 192.0.2.1/28
+	adf_ip_addr_add "$rp1" 2001:db8:1::1/64
+
+	adf_ip_link_set_up "$rp2"
+	adf_ip_addr_add "$rp2" 198.51.100.1/28
+	adf_ip_addr_add "$rp2" 2001:db8:2::1/64
+
+	adf_feature_set "$rp1" generic-receive-offload on
+	adf_feature_set "$rp1" rx-gro-list on
+	adf_feature_set "$rp2" tx-gso-list off
+
+	# Let GRO hold packets for 1 ms after a NAPI poll: veth polls for each
+	# packet that mausezahn sends.
+	defer eval "echo $(< "$flush_timeout") > $flush_timeout"
+	echo 1000000 > "$flush_timeout"
+}
+
+setup_prepare()
+{
+	h1=${NETIFS[p1]}
+	rp1=${NETIFS[p2]}
+
+	rp2=${NETIFS[p3]}
+	h2=${NETIFS[p4]}
+
+	# shellcheck disable=SC2119 # The ports of the test are enough.
+	adf_mcd_start || exit "$EXIT_STATUS"
+
+	adf_vrf_prepare
+	adf_simple_if_init "$h1" 192.0.2.2/28 2001:db8:1::2/64
+	adf_simple_if_init "$h2" 198.51.100.2/28 2001:db8:2::2/64
+	router_create
+	adf_forwarding_enable
+}
+
+fraglist_ttl_check()
+{
+	local proto=$1; shift
+	local dip=$1; shift
+	local desc=$1; shift
+	local chained single good bad
+
+	RET=0
+
+	tc qdisc add dev "$rp2" clsact
+	defer tc qdisc del dev "$rp2" clsact
+	tc qdisc add dev "$h2" clsact
+	defer tc qdisc del dev "$h2" clsact
+
+	# Count what the stack sends to H2, in segments: rule 101 the packets
+	# that GRO built, as only these are longer than the MTU, and rule 102
+	# all others.
+	tc filter add dev "$rp2" egress protocol "$proto" pref 1 \
+		basic match "meta(pkt_len gt 1500)" action goto chain 1
+	tc filter add dev "$rp2" egress protocol "$proto" chain 1 handle 101 \
+		flower skip_hw dst_ip "$dip" ip_proto udp dst_port "$PORT" \
+		action pass
+	tc filter add dev "$rp2" egress protocol "$proto" pref 2 handle 102 \
+		flower skip_hw dst_ip "$dip" ip_proto udp dst_port "$PORT" \
+		action pass
+
+	# Packets that reach H2 with the forwarded TTL, and all others.
+	tc filter add dev "$h2" ingress protocol "$proto" pref 1 handle 103 \
+		flower dst_ip "$dip" ip_proto udp dst_port "$PORT" \
+		ip_ttl $((TTL - 1)) action drop
+	tc filter add dev "$h2" ingress protocol "$proto" pref 2 handle 104 \
+		flower dst_ip "$dip" ip_proto udp dst_port "$PORT" action drop
+
+	"$@"
+	check_err $? "Could not send the packets"
+	sleep 1
+
+	chained=$(tc_rule_handle_stats_get "dev $rp2 egress chain 1" 101)
+	single=$(tc_rule_handle_stats_get "dev $rp2 egress pref 2" 102)
+	good=$(tc_rule_handle_stats_get "dev $h2 ingress" 103)
+	bad=$(tc_rule_handle_stats_get "dev $h2 ingress" 104)
+
+	if ((chained + single < good + bad)); then
+		log_test_skip "fraglist GRO forwarding: $desc" \
+			"forwarded in hardware"
+		return
+	fi
+
+	((good + bad > 0))
+	check_err $? "No packet reached H2"
+	((chained > 0))
+	check_err $? "The router forwarded no fraglist GRO packet"
+	((bad == 0))
+	check_err $? "$bad of $((good + bad)) packets have the wrong TTL"
+
+	log_test "fraglist GRO forwarding: $desc"
+}
+
+send_ipv4()
+{
+	local dmac=$1; shift
+	local sip=$1; shift
+	local dip=$1; shift
+
+	$MZ "$h1" -c "$PKTS" -d 0 -p 1000 -a own -b "$dmac" \
+		-A "$sip" -B "$dip" -t udp "ttl=$TTL,sp=4000,dp=$PORT" -q
+}
+
+# mausezahn sends IPv6 UDP packets with a checksum of 0, which GRO does not
+# take, hence the UDP header and 1000 bytes of data as a payload.
+send_ipv6()
+{
+	local dmac=$1; shift
+	local sip=$1; shift
+	local dip=$1; shift
+	local udp len pseudohdr checksum
+
+	len=$(u16_to_bytes 1008)
+	udp="$(u16_to_bytes 4000):$(u16_to_bytes "$PORT"):$len:CHECKSUM"
+	udp="$udp$(printf ':00%.0s' $(seq 1000))"
+	pseudohdr="$(ipv6_to_bytes "$sip"):$(ipv6_to_bytes "$dip"):$len:00:11:"
+	checksum=$(payload_template_calc_checksum "$pseudohdr$udp")
+
+	$MZ -6 "$h1" -c "$PKTS" -d 0 -a own -b "$dmac" -A "$sip" -B "$dip" -q \
+		-t ip "hop=$TTL,next=17,p=$(payload_template_expand_checksum \
+					    "$udp" "$checksum")"
+}
+
+ipv4_unicast()
+{
+	fraglist_ttl_check ip 198.51.100.2 "IPv4 unicast" \
+		send_ipv4 "$(mac_get "$rp1")" 192.0.2.2 198.51.100.2
+}
+
+ipv6_unicast()
+{
+	fraglist_ttl_check ipv6 2001:db8:2::2 "IPv6 unicast" \
+		send_ipv6 "$(mac_get "$rp1")" 2001:db8:1::2 2001:db8:2::2
+}
+
+ipv4_mcast()
+{
+	mc_cli add "$rp1" 192.0.2.2 225.1.2.3 "$rp2"
+	defer mc_cli remove "$rp1" 192.0.2.2 225.1.2.3 "$rp2"
+
+	fraglist_ttl_check ip 225.1.2.3 "IPv4 multicast" \
+		send_ipv4 01:00:5e:01:02:03 192.0.2.2 225.1.2.3
+}
+
+ipv6_mcast()
+{
+	mc_cli add "$rp1" 2001:db8:1::2 ff0e::3 "$rp2"
+	defer mc_cli remove "$rp1" 2001:db8:1::2 ff0e::3 "$rp2"
+
+	fraglist_ttl_check ipv6 ff0e::3 "IPv6 multicast" \
+		send_ipv6 33:33:00:00:00:03 2001:db8:1::2 ff0e::3
+}
+
+trap cleanup EXIT
+
+setup_prepare
+setup_wait
+
+tests_run
+
+exit "$EXIT_STATUS"
-- 
2.53.0

