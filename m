Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974860;
	b=xIPfBGM9lxrPuP0ndBZqpKj4LZEtpv8e+kBnvMEcDlytVByrfm7C6pcWnBM/HXFtEmD1
	 3LFOXLJ+E6kQfX6jZB/U3RNqcGrx8LH20SFnqS4H6vJ1zVWoVSE96VF1fD9wzddwQp9Z9
	 8sX60uKWb33/j4EF79XnPhrdGesCiW1u9z6jD2pc8iHtuy8wqnKa0cLsHFakZBg/5j6a+
	 PqN3xGq1p4Wl94jh7bmGys89A+uATPrg04hUtEF1JoJo/8wP5MdbvQ6AuQ8/mpTZYL52w
	 thuCH83jxB1C358BJlAeNMingqNUyUwpLqve+kgy595k9b+e81IKExFdTPmew5SdFEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9SEhi5Ndf28qJ0ridi9IUXG1eDx+8kURmELpuAt/vDo=;
	b=nd+ZrZpVmfwkplsKFMWMkqfJSBepRW3T43+fDwhCwMP7kH+8ZJQtBzHXSDnqIh/dz+XI
	 ZM4nQnJwMvBS7N+Sh9bQTmblTLF2JznyQASdyImg4Q6kbzraiXXQ9owuWh0DovVF3tG0i
	 EowMuv6teaIH8O9XZP0s7wD80CfzOvwPbc1qI1YlBj7OH61LSpUCFJ5yOBaZrI49hdoV1
	 wG75uNE4rNWYIcC7g9arj0hWAAaTbBYqiR7vFYDKl6+X8yYIUI1uvIONCaS7GD8cudoyH
	 N3SYTFz8clbPfbsIzVAJmvc5R/HChSXN4212upGxvrz3t/R3k3Gmmhrjl5L3vBso7vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONCHnE+y;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F2A606A6A1
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 07:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F2A606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONCHnE+y
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c84abcb549so202562f8f.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974858; x=1797579658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9SEhi5Ndf28qJ0ridi9IUXG1eDx+8kURmELpuAt/vDo=;
        b=ONCHnE+ylPfaiEgZ4z9PAFgeFmIAjbP3JKBdP7IIiTgATJHalvEuO0lKKhN2k/B9NZ
         2bCbLKCbSOkPfBQsq5IUk2qYbke2nYAwCrZ61FnPFYkXgJHr06hixHwZXz76LxJAtggP
         m0NDcIkpDmA0oIsiKS2ThAbxlEelLXBYWawW0Foe4UziroV1laMbK0Om3AiugSiXdj/i
         gSYavVmor60WBO0kNwDl0r49Rmi88B8IQrW1VZ8GXZf1TC7gIb1HsBn3w78TVRDwMBMg
         kfqeY+qxKZEHaP9Tb+uJlGV3+jQqEeoBSoLBv0k53Yk06UmLxbJ7Dw57ERREc+46lr7W
         XsdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974858; x=1797579658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9SEhi5Ndf28qJ0ridi9IUXG1eDx+8kURmELpuAt/vDo=;
        b=eOQJgN5t+HkrnG9Py73z2+9Rz7JhS8hIZ8NQaUolYBVa/FoQiR/RdAPzHuVuFd+7rn
         1RfkX0FDsJBL5DayCGKRUuhOXKgDS0GkctylytNwhRw4kCN5Cg62MUvGzXWFURpUxH3a
         ZTcRY2O68cvfo8XZEibG+QMTRQmKNXeurAFlHv1H/Yv2ZCAEzQnbcH83JfzvM5YzfBzZ
         KZnx56kJ6gshmk/pKUpKikNlUaxrIbG3me3Ztuk6uMa03uz0MQQxlz0zptR3aWvcoBEI
         4/br2u544uph0VAP0FWlpeEYlBuK+C4luHT203HYwKo8UsfmPn0M/L2Wt3d2+wkwacpq
         4W8w==
X-Gm-Message-State: AB4q+uHnV1V8UeWOvIVMUgMPKh4Si2Y890NeLhuVh5MmSE451l3qQ3wm
	dP4JqoybzvWwxxFsCkQkc1Ia+o5ps6BxLjsHKMRk8mj9ddayfMUteMf00h5WEziaxm4=
X-Gm-Gg: AZFdTZeQki9ZsBzxVMd5ACRzJK7mpiINTYg/MYmP70CjkP+VuKsFfa95sMNErPMu4U4
	XIqCjcXzkX7gsusR0tjJbEDqf1QlGo1+v+vzmTrFy3lJAljf3cCPZbOrtLQmTTDBFyEro6Un+WE
	PKKAQkyjsrRZmnDy08LH1P0HOmI4fp8G+cpOb93xJZnsUpb3pDgCjyby6vtVOlWGQHxWMf44NxT
	lsPmRy+n/bTJ+JXWDwdchJV5Z1+NYxgH+ZyVOe7cK2CQg79rZheMtnC2Z52eV/rm8XqAsBRI+s5
	2bs9XjlGxqOe/tw85mMw1FVU/OxsHyF/urAJT8Oqhc2ERP9TPrwSeuZcHARXZz5uRffrt1OGV4d
	bxECcUjDP5vUgV7mbBsDadORyIo2wrWE+3hmebaxB4+MKD33KYNE6KHG5MSIbOBoUI6KdfxyfIX
	YJPkW71VQ0WP24Y4Xwc1sKLAvxdSkWln7EJSZEQlCdf1geT983vmoe02lGwg5yQAW9RqtzXII1M
	Nxd6X0dHnDeaRbeWMirWWNo0Zc5iBdZyGDF4jOdSF95khbm+zgnVDSUuYFlNfLGr86LdGQQSAoD
	G2aGyEiOe0tlt7qskBc+6InzwjSq/4ltUIwmf5M+tEj+Q71ulbzvgdPXzA==
X-Received: by 2002:a05:6000:4b15:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4e33cc9ca7cmr2718299f8f.11.1796974857970;
        Thu, 10 Dec 2026 23:40:57 -0800 (PST)
Received: from PWS-DIONISIO-SW.powersoft.it ([151.40.37.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1d99sm3678172f8f.11.2026.12.10.23.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:40:57 -0800 (PST)
From: Michele Dionisio <michele.dionisio@gmail.com>
To: netdev@vger.kernel.org
Cc: Sowmini Varadhan <sowmini.varadhan@oracle.com>,
	Michele Dionisio <michele.dionisio@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC net-next 3/4] selftests: net: add test for arp_link_answer_broadcast
Date: Fri, 11 Dec 2026 08:40:45 +0100
Message-ID: <20261211074049.10123-4-michele.dionisio@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211074049.10123-1-michele.dionisio@gmail.com>
References: <20261211074049.10123-1-michele.dionisio@gmail.com>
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

Add a selftest for the new net.ipv4.conf.*.arp_link_answer_broadcast
sysctl.  A device under test with a link-local address (scope link) and
a global address is connected to a peer through a veth pair.  The peer
resolves each address and the destination MAC of the ARP reply is
captured with tcpdump.

The test checks that:
 - with the sysctl off (default), the reply is unicast;
 - with the sysctl on the interface, the reply for the scope link
   address is broadcast;
 - with the sysctl on the interface, the reply for the global address is
   still unicast;
 - with the sysctl set on "all", the reply for the scope link address is
   broadcast;
 - the peer takes the broadcast reply to its own request as a
   confirmation of reachability: its neighbour entry for the DUT is
   REACHABLE after the ping.

The test is skipped if the sysctl is not available.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Michele Dionisio <michele.dionisio@gmail.com>
---
 tools/testing/selftests/net/Makefile          |   1 +
 .../net/arp_link_answer_broadcast.sh          | 216 ++++++++++++++++++
 2 files changed, 217 insertions(+)
 create mode 100755 tools/testing/selftests/net/arp_link_answer_broadcast.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 875ce04438149..c253eed9f462c 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -9,6 +9,7 @@ CFLAGS += -I../
 TEST_PROGS := \
 	altnames.sh \
 	amt.sh \
+	arp_link_answer_broadcast.sh \
 	arp_ndisc_evict_nocarrier.sh \
 	arp_ndisc_untracked_subnets.sh \
 	bareudp.sh \
diff --git a/tools/testing/selftests/net/arp_link_answer_broadcast.sh b/tools/testing/selftests/net/arp_link_answer_broadcast.sh
new file mode 100755
index 0000000000000..620d01e062bd8
--- /dev/null
+++ b/tools/testing/selftests/net/arp_link_answer_broadcast.sh
@@ -0,0 +1,216 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Test sysctl net.ipv4.conf.*.arp_link_answer_broadcast.
+#
+# Two namespaces are connected by a veth pair. The device under test (DUT)
+# has a link-local address (169.254.0.0/16, scope link) and a global address
+# on the veth. The peer sends ARP requests for each of them (triggered by a
+# ping) and the destination MAC of the ARP reply is captured on the peer:
+#
+#   arp_link_answer_broadcast=0: replies are unicast to the requester
+#   arp_link_answer_broadcast=1: the reply for the scope link address is
+#                                sent to the broadcast address (RFC 3927
+#                                section 2.5), the reply for the global
+#                                address is still unicast
+#
+# The peer must also take a broadcast reply to its own request as a
+# confirmation of reachability: its neighbour entry for the DUT must be
+# REACHABLE after the ping, not STALE/DELAY.
+
+source lib.sh
+
+ALL_TESTS="
+	test_default_unicast
+	test_enabled_link_broadcast
+	test_enabled_global_unicast
+	test_enabled_via_all
+	test_bcast_reply_confirms_reachability
+"
+
+DUT_IF=veth-dut
+PEER_IF=veth-peer
+DUT_LL_ADDR=169.254.1.1
+PEER_LL_ADDR=169.254.1.2
+DUT_GL_ADDR=10.0.10.1
+PEER_GL_ADDR=10.0.10.2
+BCAST_MAC=ff:ff:ff:ff:ff:ff
+
+TCPDUMP_OUT=
+TCPDUMP_ERR=
+
+cleanup()
+{
+	cleanup_all_ns
+	rm -f "$TCPDUMP_OUT" "$TCPDUMP_ERR"
+}
+
+setup()
+{
+	setup_ns DUT_NS PEER_NS
+
+	ip -n "$DUT_NS" link add name "$DUT_IF" type veth \
+		peer name "$PEER_IF" netns "$PEER_NS"
+
+	ip -n "$DUT_NS" addr add "$DUT_LL_ADDR"/16 dev "$DUT_IF" scope link
+	ip -n "$DUT_NS" addr add "$DUT_GL_ADDR"/24 dev "$DUT_IF"
+	ip -n "$PEER_NS" addr add "$PEER_LL_ADDR"/16 dev "$PEER_IF" scope link
+	ip -n "$PEER_NS" addr add "$PEER_GL_ADDR"/24 dev "$PEER_IF"
+
+	ip -n "$DUT_NS" link set dev "$DUT_IF" up
+	ip -n "$PEER_NS" link set dev "$PEER_IF" up
+
+	TCPDUMP_OUT=$(mktemp)
+	TCPDUMP_ERR=$(mktemp)
+}
+
+dut_sysctl()
+{
+	ip netns exec "$DUT_NS" \
+		sysctl -qw "net.ipv4.conf.$1.arp_link_answer_broadcast=$2"
+	check_err $? "failed to set arp_link_answer_broadcast=$2 on $1"
+}
+
+# Make the peer resolve $1 and print the destination MAC of the first $2
+# ARP replies it received from the DUT, one per line.
+arp_reply_dst_macs()
+{
+	local addr=$1
+	local count=$2
+	local pid
+
+	ip -n "$PEER_NS" neigh flush dev "$PEER_IF"
+	ip -n "$DUT_NS" neigh flush dev "$DUT_IF"
+
+	: > "$TCPDUMP_OUT"
+	: > "$TCPDUMP_ERR"
+	ip netns exec "$PEER_NS" tcpdump -nelt -c "$count" -i "$PEER_IF" \
+		"arp and arp[7] == 2 and src host $addr" \
+		> "$TCPDUMP_OUT" 2> "$TCPDUMP_ERR" &
+	pid=$!
+
+	if ! busywait "$BUSYWAIT_TIMEOUT" grep -q listening "$TCPDUMP_ERR"; then
+		kill "$pid" 2>/dev/null
+		return 1
+	fi
+
+	ip netns exec "$PEER_NS" ping -c 1 -W 1 "$addr" &> /dev/null
+
+	if ! busywait "$BUSYWAIT_TIMEOUT" \
+		bash -c "! kill -0 $pid 2>/dev/null"; then
+		kill "$pid" 2>/dev/null
+		return 1
+	fi
+	wait "$pid" 2>/dev/null
+
+	# with -t: "<src mac> > <dst mac>, ethertype ARP ..."
+	awk '{ sub(",", "", $3); print $3 }' "$TCPDUMP_OUT"
+}
+
+check_reply_dst()
+{
+	local addr=$1
+	local expect=$2
+	local peer_mac dst
+
+	peer_mac=$(ip -n "$PEER_NS" link show dev "$PEER_IF" | \
+		   awk '/link\/ether/ { print $2 }')
+
+	dst=$(arp_reply_dst_macs "$addr" 1)
+	check_err $? "no ARP reply captured for $addr"
+
+	case "$expect" in
+	broadcast)
+		[[ "$dst" == "$BCAST_MAC" ]]
+		check_err $? "ARP reply for $addr sent to $dst, expected broadcast"
+		;;
+	unicast)
+		[[ "$dst" == "$peer_mac" ]]
+		check_err $? "ARP reply for $addr sent to $dst, expected $peer_mac"
+		;;
+	esac
+}
+
+test_default_unicast()
+{
+	RET=0
+
+	dut_sysctl "$DUT_IF" 0
+	dut_sysctl all 0
+
+	check_reply_dst "$DUT_LL_ADDR" unicast
+
+	log_test "arp_link_answer_broadcast=0: link-local reply is unicast"
+}
+
+test_enabled_link_broadcast()
+{
+	RET=0
+
+	dut_sysctl "$DUT_IF" 1
+	dut_sysctl all 0
+
+	check_reply_dst "$DUT_LL_ADDR" broadcast
+
+	log_test "arp_link_answer_broadcast=1: link-local reply is broadcast"
+}
+
+test_enabled_global_unicast()
+{
+	RET=0
+
+	dut_sysctl "$DUT_IF" 1
+	dut_sysctl all 0
+
+	check_reply_dst "$DUT_GL_ADDR" unicast
+
+	log_test "arp_link_answer_broadcast=1: global address reply is unicast"
+}
+
+test_enabled_via_all()
+{
+	RET=0
+
+	dut_sysctl "$DUT_IF" 0
+	dut_sysctl all 1
+
+	check_reply_dst "$DUT_LL_ADDR" broadcast
+
+	log_test "arp_link_answer_broadcast=1 on all: link-local reply is broadcast"
+}
+
+test_bcast_reply_confirms_reachability()
+{
+	local state
+
+	RET=0
+
+	dut_sysctl "$DUT_IF" 1
+	dut_sysctl all 0
+
+	check_reply_dst "$DUT_LL_ADDR" broadcast
+
+	# without confirmation the entry would be STALE, or DELAY once the
+	# ping has used it
+	state=$(ip -n "$PEER_NS" neigh show "$DUT_LL_ADDR" dev "$PEER_IF" | \
+		awk '{ print $NF }')
+	[[ "$state" == REACHABLE ]]
+	check_err $? "neighbour $DUT_LL_ADDR is $state on the peer, expected REACHABLE"
+
+	log_test "broadcast reply to our request confirms reachability"
+}
+
+require_command tcpdump
+
+if [[ ! -e /proc/sys/net/ipv4/conf/all/arp_link_answer_broadcast ]]; then
+	echo "SKIP: net.ipv4.conf.all.arp_link_answer_broadcast not available"
+	exit "$ksft_skip"
+fi
+
+trap cleanup EXIT
+
+setup
+
+tests_run
+
+exit "$EXIT_STATUS"
