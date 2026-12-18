Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564532;
	b=ihfxvGD6umEUuT+ZDHQoP+OVbgb8scpmMJWJW9whWGEhznmZYGeTrSiUBlbyLAtPe8Ty
	 7n+aOBF/XnZJPrIqtJHS7zeL/cvyqLwqArkBixdoEvNerMtoW9oV85wP9jkW2gJbHFhaE
	 sZWDaeKswBtEGyxemsoG5G/E8JeZUXpFhyOm/ztPs0IAj+1l7mY+0yzBNZS3Cq5IFf4p+
	 s+CQDtADjGaPdDFm67wFPSOfpBbL+sCD80bOVvrbzWo5n0f46OKXac9y1UCIpUx3rmqXz
	 6TFv3uHt6Md1fHm2t+CKn5J1DZm2o/Qeslr6Vl9t8wztwjnOLRoprdmjzCc9QLxgpgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lnhQqDARQ6shOfBdrFKvcMM6zsTawx7Flo6bUls/ylU=;
	b=uEm4TSjXtCLHP7Lsuev0Npx5eb96C3Ik/9KiH3sbjPuGbsMYIwbsIQBsAOO089DTAAGe
	 8XSrW4EjKEx7YQkFNNrYlHg7XjM3ZwII3rW5Usi8BguPLxuVHu4xZ376/VR0yO6lGB2wY
	 KU1ATCVgfJoAa0qRsyn97cdfdLB8BO9XrYuQvJ+QQNpSpAfMhW/vB36p6nge/hPMa01kX
	 cTRslSb2rRqm4sfoZIk9w5yVH2KLsLAATdNm7jHGgcFYzDUcAcEfiEno6oqeM2wXoLyDS
	 UUFaK4GBi3qwZI2FiNsZpZaDufM0xVjNGUTLfYlHLmP0QROMgp/k2SOqokmxCwRjMSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJH3ybqv;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FF460A2626
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60FF460A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJH3ybqv
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1451706c88.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564531; x=1798169331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lnhQqDARQ6shOfBdrFKvcMM6zsTawx7Flo6bUls/ylU=;
        b=dJH3ybqv/X6s8Sa0u8E5cvqiW4O9mEr0X0jYooxqBc3EiEiVPSXjW1cCEVVaU0jCGL
         am/QkwyScDUNcykjVRfFUSCoYICPBHu0M9SdVxqAtZpF/qXhSDI3E5YcjNK06cqRZm1+
         LyYyr6XjEL44zSv96x2uNveO/H8IqT4yCXsh0FqKGVCO+Gr3iQZEDcG0buKjpGUJMMi1
         2bfa6JOJZHanjP43zICckouu8r8aUlWUOgGM0XC9bXBRqEOiE/gYGunVB9QWqBe+Cgec
         TMJGfVwZokJLMS4tWDYxpwnxj2crjX7o8pPO3RdmBmpsxFDS5z/oOAsrCgfzL8LXB05i
         VTuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564531; x=1798169331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lnhQqDARQ6shOfBdrFKvcMM6zsTawx7Flo6bUls/ylU=;
        b=r1vc9jxkDvksZ5uKnVJDhgHrktC7IpVYOy2LcxJ/nATmdEdu6pS5MMM3ckPvIo0yl0
         4700JCyN6OrUWHX7x+eh+L7Mp0AahhCO+dHSo5Omf+lejSpwFGZ6fzkxvKSqwcUIJ5+j
         burtejRl/m2sWq6jG9NowL/O/EWn6Yb7tul2sDY6cZMc3YQQl/TNhsm2ZBGwfrNK4ArY
         JoRRKE3fFN7f/wH1uL2tRSVeDQ95vBLx//1N10ZV/X2CxoOau4CqRcIl90qUQPzpn6Gd
         K79KCUQkjM4D/8Vp89DC8cRuoHbmMqxg809vantngLooWJOckqJtsWsWyHdr91WXhBMC
         xzmA==
X-Gm-Message-State: AB4q+uF/beSimGADyeoIZ433D4Y88nh86JgWxTif9TBmV4dAdSFvz6x3
	3dEymPGR2VklHtQIYGET2oIl9Jer23X8cIAHwe3r89+uHiE7pqe3/6STngcJOLLLsYLKHwOf
X-Gm-Gg: AZFdTZf6rx2j4Fr++0sSbDKO6KzVjDIKEI6+RLnws6Aqtu07CEBJj8cuv3xQCn3V7Mv
	e8TKV0sDBF+T35oJV0oiD5YZjqOP6BjdJaXVqOGKkPYVxZmYgXS34IzpJtHeCVLLKh898ygS5KB
	SCASERBiaFUWhL8tI2V0xGFr41YkxGElXr+P/uqdS8ceH8aI1a+v5Z2AzMs/a+PM3mMKkc5/Cga
	Qtr55UqwKjBE+GiCeOSMHshDkW5YHBnk54tjlI2H7I+rIW3K7rB/ScFki0+HiWimDSEbBAGvS//
	n0Qxuhl2h6VotYuYcN7TxY+TStEsDeyZrZV1LQR2U4p0CVf4zFDOPipEC1e8kBzPCNdQQs0Z1E7
	Nu+GGfwrmx4e+0cqC6YhzY68KWcCH/dXXjGhX2RDf9La4vWe04GS0ERJKItBurB+QrI+o5/l2/B
	BwmFNJNg94RcEnhhSZZLAbXBCdGZI+39/IOwru+UIZhxvwTFdw0ilRWsLVa2sIRWGfr5l13g1SY
	TEkiCS2s2gw6mSukWUu002AdMeNm10XAuN3NFMEO011d/7iThSDeIaPvFZoI61Cz4gFg9nVC00c
	+Xl+aXOEp+Vtcf43txyn0PZ13bswXZl4CKT2DoPPSyDKiO5gbkZmjpn0xhk1nkLZ8duuXZzOWl4
	0WAGzwflSOWrKl85F3Q+BG4IwINYxHdFM0C/7G5z6jg==
X-Received: by 2002:a05:701a:cbcc:20b0:1b6:2c3a:ad13 with SMTP id a92af1059eb24-1bc086fc95dmr3785711c88.12.1797564531189;
        Thu, 17 Dec 2026 19:28:51 -0800 (PST)
Received: from cmgs-mbp14.turtle-clownfish.ts.net ([116.88.205.165])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1be1836f8a2sm3321203c88.2.2026.12.17.19.28.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 19:28:50 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net v8 2/2] selftests: net: add a test for vxlan snooping moving a MAC
Date: Fri, 18 Dec 2026 11:28:32 +0800
Message-ID: <20261218032832.26394-3-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218032832.26394-1-ilskdw@gmail.com>
References: <20261218032832.26394-1-ilskdw@gmail.com>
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

Add a test for a learning VXLAN device that snoops a known MAC.

The first case moves the MAC from an on-link IPv4 remote to a remote
behind a router, and checks that traffic to the MAC still flows. Its
pings run on one CPU, because the route cache is per CPU and only the
CPU that filled it hits the stale entry. This case fails while the
device keeps the route cached for the previous remote.

The second case moves the MAC from a global IPv6 remote to a link-local
one, and checks that the FDB entry records the new output interface.
Both remotes are on-link, so this case checks the interface, not the
route cache.

The third case adds a dynamic entry with a "via" device, and checks
that traffic from the entry's remote leaves the device in place.

This test was written with the help of an AI coding assistant.

Signed-off-by: Zhefu Peng <ilskdw@gmail.com>
---
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/test_vxlan_snoop_move.sh    | 228 ++++++++++++++++++
 2 files changed, 229 insertions(+)
 create mode 100755 tools/testing/selftests/net/test_vxlan_snoop_move.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index baea3e7f0..69d440c5b 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -118,6 +118,7 @@ TEST_PROGS := \
 	test_vxlan_mdb.sh \
 	test_vxlan_nh.sh \
 	test_vxlan_nolocalbypass.sh \
+	test_vxlan_snoop_move.sh \
 	test_vxlan_under_vrf.sh \
 	test_vxlan_vnifilter_notify.sh \
 	test_vxlan_vnifiltering.sh \
diff --git a/tools/testing/selftests/net/test_vxlan_snoop_move.sh b/tools/testing/selftests/net/test_vxlan_snoop_move.sh
new file mode 100755
index 000000000..e4df6d587
--- /dev/null
+++ b/tools/testing/selftests/net/test_vxlan_snoop_move.sh
@@ -0,0 +1,228 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Check that a learning VXLAN device fully updates a remote when snooping
+# moves a known MAC to another VTEP:
+#
+# - The route cached for the old remote is dropped. The old remote is
+#   on-link and the new one is behind a router, so a stale cached route
+#   blackholes traffic to the moved MAC.
+# - The output interface follows the new remote. The MAC moves from a
+#   global IPv6 address to a link-local one, which needs an interface.
+# - Traffic from the remote of a dynamic entry keeps the entry's "via"
+#   device.
+
+# shellcheck disable=SC2154,SC2329 # set by setup_ns, run by tests_run
+source lib.sh
+
+ALL_TESTS="
+	test_move_behind_router
+	test_move_to_link_local
+	test_same_remote_keeps_via
+"
+
+MAC=02:00:c0:a8:00:0a
+
+ping_ns()
+{
+	local ns=$1; shift
+
+	ip netns exec "$ns" ping -c 3 -W 1 -i 0.2 "$@" &> /dev/null
+}
+
+ping_pinned()
+{
+	local ns=$1; shift
+
+	taskset -c "$CPU" ip netns exec "$ns" ping -c 3 -W 1 -i 0.2 "$@" \
+		&> /dev/null
+}
+
+add_sw_port()
+{
+	local ns=$1; shift
+	local dev=$1; shift
+	local port=$1; shift
+
+	ip link add "$dev" netns "$ns" type veth peer name "$port" netns "$sw"
+	ip -n "$sw" link set "$port" master br0 up
+	ip -n "$ns" link set "$dev" up
+}
+
+test_move_behind_router()
+{
+	local name="IPv4 move to a remote behind a router"
+
+	RET=0
+
+	if [[ ! $CPU =~ ^[0-9]+$ ]]; then
+		log_test_skip "$name"
+		return
+	fi
+
+	if ! setup_ns sw ex a r b; then
+		log_test_skip "$name"
+		return
+	fi
+	defer cleanup_ns "$sw" "$ex" "$a" "$r" "$b"
+
+	ip -n "$sw" link add br0 up type bridge
+	add_sw_port "$ex" e0 s-e
+	add_sw_port "$a" a0 s-a
+	add_sw_port "$r" r0 s-r
+	ip link add r1 netns "$r" type veth peer name b0 netns "$b"
+	ip -n "$r" link set r1 up
+	ip -n "$b" link set b0 up
+
+	ip -n "$ex" addr add 10.0.1.1/24 dev e0
+	ip -n "$ex" route add default via 10.0.1.254
+	ip -n "$a" addr add 10.0.1.2/24 dev a0
+	ip -n "$r" addr add 10.0.1.254/24 dev r0
+	ip -n "$r" addr add 10.0.2.254/24 dev r1
+	ip netns exec "$r" sysctl -wq net.ipv4.ip_forward=1
+	ip -n "$b" addr add 10.0.2.2/24 dev b0
+	ip -n "$b" route add default via 10.0.2.254
+
+	ip -n "$ex" link add vx0 type vxlan id 42 dstport 4789 \
+		local 10.0.1.1 learning
+	bridge -n "$ex" fdb append 00:00:00:00:00:00 dev vx0 dst 10.0.1.2
+	bridge -n "$ex" fdb append 00:00:00:00:00:00 dev vx0 dst 10.0.2.2
+	ip -n "$ex" addr add 192.168.0.1/24 dev vx0
+	ip -n "$ex" link set vx0 up
+
+	ip -n "$a" link add vx0 address "$MAC" type vxlan id 42 dstport 4789 \
+		local 10.0.1.2 remote 10.0.1.1
+	ip -n "$b" link add vx0 address "$MAC" type vxlan id 42 dstport 4789 \
+		local 10.0.2.2 remote 10.0.1.1
+	ip -n "$a" addr add 192.168.0.10/24 dev vx0
+	ip -n "$b" addr add 192.168.0.10/24 dev vx0
+	ip -n "$a" link set vx0 up
+
+	ping_pinned "$ex" 192.168.0.10
+	check_err $? "ping before the move failed"
+
+	ip -n "$a" link set vx0 down
+	ip -n "$b" link set vx0 up
+	ip netns exec "$b" ping -c 1 -W 1 192.168.0.1 &> /dev/null
+
+	bridge -n "$ex" fdb show dev vx0 | grep -q "$MAC dst 10.0.2.2 "
+	check_err $? "fdb entry did not move to the new remote"
+
+	ping_pinned "$ex" 192.168.0.10
+	check_err $? "ping after the move failed"
+
+	log_test "$name"
+}
+
+test_move_to_link_local()
+{
+	local name="IPv6 move from a global to a link-local remote"
+	local ns
+
+	RET=0
+
+	if ! setup_ns sw ex a b; then
+		log_test_skip "$name"
+		return
+	fi
+	defer cleanup_ns "$sw" "$ex" "$a" "$b"
+
+	for ns in "$sw" "$ex" "$a" "$b"; do
+		ip netns exec "$ns" sysctl -wq net.ipv6.conf.all.accept_dad=0
+		ip netns exec "$ns" sysctl -wq \
+			net.ipv6.conf.default.accept_dad=0
+	done
+
+	ip -n "$sw" link add br0 up type bridge
+	add_sw_port "$ex" e0 s-e
+	add_sw_port "$a" a0 s-a
+	add_sw_port "$b" b0 s-b
+
+	ip -n "$ex" addr add 2001:db8:1::1/64 dev e0 nodad
+	ip -n "$ex" addr add fe80::1/64 dev e0 nodad
+	ip -n "$a" addr add 2001:db8:1::2/64 dev a0 nodad
+	ip -n "$b" addr add fe80::b/64 dev b0 nodad
+
+	ip -n "$ex" link add vx0 type vxlan id 42 dstport 4789 \
+		local 2001:db8:1::1 learning
+	bridge -n "$ex" fdb append 00:00:00:00:00:00 dev vx0 dst 2001:db8:1::2
+	bridge -n "$ex" fdb append 00:00:00:00:00:00 dev vx0 dst fe80::b via e0
+	ip -n "$ex" addr add 192.168.0.1/24 dev vx0
+	ip -n "$ex" link set vx0 up
+
+	ip -n "$a" link add vx0 address "$MAC" type vxlan id 42 dstport 4789 \
+		local 2001:db8:1::2 remote 2001:db8:1::1
+	ip -n "$b" link add vx0 address "$MAC" type vxlan id 42 dstport 4789 \
+		local fe80::b remote fe80::1 dev b0 nolearning
+	ip -n "$a" addr add 192.168.0.10/24 dev vx0
+	ip -n "$b" addr add 192.168.0.10/24 dev vx0
+	ip -n "$a" link set vx0 up
+
+	ping_ns "$ex" 192.168.0.10
+	check_err $? "ping before the move failed"
+
+	ip -n "$a" link set vx0 down
+	ip -n "$b" link set vx0 up
+	ip netns exec "$b" ping -c 1 -W 1 192.168.0.1 &> /dev/null
+
+	bridge -n "$ex" fdb show dev vx0 | grep -q "$MAC dst fe80::b via e0 "
+	check_err $? "fdb entry did not move to the new remote and interface"
+
+	ping_ns "$ex" 192.168.0.10
+	check_err $? "ping after the move failed"
+
+	log_test "$name"
+}
+
+test_same_remote_keeps_via()
+{
+	local name="Traffic from the same remote keeps the via device"
+
+	RET=0
+
+	if ! setup_ns sw ex a; then
+		log_test_skip "$name"
+		return
+	fi
+	defer cleanup_ns "$sw" "$ex" "$a"
+
+	ip -n "$sw" link add br0 up type bridge
+	add_sw_port "$ex" e0 s-e
+	add_sw_port "$a" a0 s-a
+
+	ip -n "$ex" addr add 10.0.1.1/24 dev e0
+	ip -n "$a" addr add 10.0.1.2/24 dev a0
+
+	ip -n "$ex" link add vx0 type vxlan id 42 dstport 4789 \
+		local 10.0.1.1 learning
+	bridge -n "$ex" fdb add "$MAC" dev vx0 dst 10.0.1.2 via e0 dynamic
+	ip -n "$ex" addr add 192.168.0.1/24 dev vx0
+	ip -n "$ex" link set vx0 up
+
+	ip -n "$a" link add vx0 address "$MAC" type vxlan id 42 dstport 4789 \
+		local 10.0.1.2 remote 10.0.1.1
+	ip -n "$a" addr add 192.168.0.10/24 dev vx0
+	ip -n "$a" link set vx0 up
+
+	ping_ns "$a" 192.168.0.1
+	check_err $? "ping from the remote failed"
+
+	bridge -n "$ex" fdb show dev vx0 | grep -q "$MAC dst 10.0.1.2 via e0 "
+	check_err $? "fdb entry lost its via device"
+
+	log_test "$name"
+}
+
+cleanup()
+{
+	defer_scopes_cleanup
+}
+
+require_command taskset
+CPU=$(awk '/^Cpus_allowed_list:/ { print $2 }' /proc/self/status)
+CPU=${CPU%%[-,]*}
+
+trap cleanup EXIT
+tests_run
+
+exit "$EXIT_STATUS"
-- 
2.54.0

