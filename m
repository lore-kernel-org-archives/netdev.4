Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589379;
	b=Rbx2NtKkPLmuSlYgICZ2Hy70Ce1nk2rYqGf69PQbQ5SRo41CbGQJqqwI9xMdyJzX0Msj
	 u//BHTIwWYjKOsz5q/oekAmdSsttEc3o3s6vRs5L/Be+MYVbFsjhI6xRT1ZGfbXr/a0j9
	 wP/MWlw3v9XCw42s20lsI5pODqBdBfajY1qaWMp40ycOSA5aM7D+Id9KjvUJmZtBe1VlZ
	 /umPRMLiFGoKZ/aQC9N7LdHh5qXMCjJCbh6Vqj2hTdnzLICm/MFw3ua8mzqP/CVsWNeBR
	 EBJu7zG4htcU3BAdiplKGo23KaiKQmd1zda8MlYF6ZkXr1ZLiOF90/hzUkVAgm1n8IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Kcb4OPjjjmH/2p0o40m2wqC5hlGlv+TxCLl7Ik1k4Y=;
	b=uikVMmrg+8m3wpJnuJh+zRey9h1BXbWNI2nOmSUtjbPv+ztpYi666FVS5lLhLlFXiNRA
	 x2gUWH7F59lFPKL7YeuBtJKRoyqC0F3wgrvK2BaaMMHin0H45VRHK6mDY5u/bmHQ9FSpO
	 skLDccxGlVrsA6x4DLiBUSlDAj/zDbovVf6UaDWXSaVClx6uur2xkENklNrHlSGHPvY3s
	 n3wuTBkwUHwFQthZ+0uXH8IpvFNUB8hxLsLJdrRX8o5ljcU7hXXEVtns0QaQ9CIAQ7ci6
	 6GjSArpJwPAh2vCyYvts8+UsBDbj1NF803jdd2PkCGnt4kpLJ1huZTHyZDYPD12mKkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Be4cUHWk;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAF560A2629
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEAF560A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Be4cUHWk
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c7f70dd51aso2523214a12.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:22:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589376; x=1798194176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Kcb4OPjjjmH/2p0o40m2wqC5hlGlv+TxCLl7Ik1k4Y=;
        b=Be4cUHWk1s/HLbx/u94G/k+qfDWT8xArni3BHigWCtB/v0umhxhoPNrKauKTMjFcwI
         prHVLOHcSA3fSL5Ym4BrmRjZv5BIefked6IotHbYMUkxi1N3uI/RcsBc9yfGON51zznR
         MJxrE/VVQHenr/TgpXxHPfQDjl0UuZO+w1U7hte0RuizbWESrAu6+XwBTjVwpw1r32Oc
         /i3zIoHGYSycYDB7tjDuzp6R2TikYQFWEDDYkZJ8zsolhXTPrtcrffp0/5cruIZMhCXy
         e22ilIPMQhS45mVn6Ea06aQaZoaMCJ1sxgvhw+MThlIgpDCsqoL6453Jy0C7swYuDjsT
         sOzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589376; x=1798194176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Kcb4OPjjjmH/2p0o40m2wqC5hlGlv+TxCLl7Ik1k4Y=;
        b=L7wsDU9KpvVvdrKGK5rqkHVUSbcWDryBe9ZBCtklnsMVZIfvLcOGXCQ1xtcCOfcSBu
         WrMtChfL6aiAgvr5F/bmkl7NRxnSCmjkwxgDVseJNU1oe++G/oNGD/U6iG6YIJw3TXkN
         yia2asX0C/CQWXQNZlMH8vh+yCntRiuAJ4jSzzjf7vNZTcWOY9fDp4OiKxW8KFJl8t0u
         b5n7NIhceIilTC4SpJ6iWkccfIlBO9zunVz+N02lphYanwHO9S7odMwqMtHafrtTfb4z
         jOaWAjSokCAvJYSCWgmJdCJ+6h4N6mK8XmHpWw4MQjlXS1XTf3Lix5Sg6GyAncOGBNR2
         pRFQ==
X-Forwarded-Encrypted: i=1; AL+hErEiiB83tHjaZ6kMA4w9gVuEyjx70l103FE2dzp5DV+wT50cjvOOGa/EwfYzzp76OJt4IOeTb+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8EdSHU1aEt7kSGCsT5tBO9EbUr8QkdJBdU8Zy8W4vhLb1LMiJ
	adawj/9uBUKECUzKigZkUT7HFDyQIP8Y8wn0dZY43aTDZd0za371pxgNDTgV5keK/A==
X-Gm-Gg: AZFdTZdIqT+ue173/SuYPPeYS+qboSxYwbp4oUZDZ/QTfxnUg6zo7uU04hh5JplMjs8
	7/PXa9EenvE7mxN4Ka+xNlVkP0qfl82CBgHVDtQUKpGCsgrNIreISOC4vOnc5oq+afKHM7wC4A1
	eOPKnFQD34AwoWG1ithMTI7Jd7vhT7JrS733itMZX9jSuYREkPGS4QsMKUB+zSARBO6Q5FhTeqG
	hpT1tmg9/+uUbawUkZo31B1YzASxSWMIUhaGPOkXbAtt2glGLtzXTZAP7Aj3V9UPu8J2LFXn7qd
	Z4ZRX2HOdT3511768GXLq1txaYD/V78PKu/yhZnolo52ddnt+eBunls+1dXlp3wbVlgcMpTKhL7
	BPLu3OSsRecg6fuJwxAhtHKoIFEFuTOJ/2Qu8OuizjqLJPuUyaJsJLlJmGEDrZqcrb2z0LrKjje
	96HNZwTAKmDba4wct6ZGftE4IiYPqX24lPk98bNxnzn/XUcs45lEOXwM+tzwMdQ+P3bjBupzIwF
	QoNCU8HfHvWv07eLDh7j587qpI5vhCP+afWeaXr9yDGA4wlLb3CeIbvDpYL2m6DyQ4tub6N20oo
	f7AyVTMmuW4D1kwdOD0j8XWN+bb8yyS2vjl7PmUMPlwTwCcxFUzK+vY+Ci0hiqvpQc0fnfGit6g
	/7CpgCHDBtOQvidfEgwm4a/KyH/8M3VimxjHf9ckWMu1gFnIQFIIwBXpKC7KC7US4XkgX3u6wzp
	r5uBkNc6kCUxWCMSpzfqOCS3nv9dgySH4jReSKEHIYdg1nZD0zGd2AJeJOiomesls5WnPVmF0lr
	rpn6GyDBYu7ylU3tEzzW3m7WCJY6HjHOa9mhC8JpfojCyqE+dtJGmhpV61xErPd1+E3Hpxyz0yj
	venLet4GlOitRaFIzAiLx3PY+kOL+ckUjl2A32e9sgA5RKKafWlp6+yJ
X-Received: by 2002:a05:6402:1e90:b0:6c3:ad9d:f3d5 with SMTP id 4fb4d7f45d1cf-6cb34d8fcc5mr2939001a12.9.1797589376276;
        Fri, 18 Dec 2026 02:22:56 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3891592a12.21.2026.12.18.02.22.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:55 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Ilan Tayari <ilant@mellanox.com>,
	Antony Antony <antony@phenome.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v3 2/2] selftests: net: xfrm_state: test TCP GSO forwarded into a BEET SA
Date: Fri, 18 Dec 2026 11:22:52 +0100
Message-ID: <b7350686c6608c8bea8b2fa9afec7f67c4b7c98d.1797588978.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797588978.git.julius@bairaktaris.de>
References: <cover.1797588978.git.julius@bairaktaris.de>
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

Add beet_gso_ipv4 and beet_gso_ipv6: gateway s1 forwards a TCP stream
from host a into a BEET SA with no offload device. veth passes the
sender's GSO packets on whole, so with the ESP offload type registered
they take the ESP GSO path in software. An SA takes the offload type
when it is added, so each case loads the module of its family before the
SAs are set up and skips when it is not available. A case passes when b
receives all data, the SA on s1 carried it and s1 dropped nothing on its
egress device. Without the fix TCP still completes through
retransmissions, so the drop counter is what catches it.

BEET carries no inner addresses: the receiving gateway takes them from
the selector, so these cases use host selectors for a and b.

Add CONFIG_INET6_ESP and CONFIG_INET6_ESP_OFFLOAD to the config for
the IPv6 case.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: load the offload module before the SAs are added and skip with a
reason when it is not available; reason for a missing socat; stop the
listener when the sender failed; remove the temporary file in
cleanup() (Sashiko).
v2: new (Antony Antony).
v2: https://lore.kernel.org/all/604817b15aa767c433938b75f058de99426bf006.1797092914.git.julius@bairaktaris.de/

 tools/testing/selftests/net/config        |  2 +
 tools/testing/selftests/net/xfrm_state.sh | 85 ++++++++++++++++++++++-
 2 files changed, 86 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/config b/tools/testing/selftests/net/config
index dab62cdfa27ba..88fe78da843ad 100644
--- a/tools/testing/selftests/net/config
+++ b/tools/testing/selftests/net/config
@@ -19,6 +19,8 @@ CONFIG_DUMMY=y
 CONFIG_GENEVE=m
 CONFIG_GTP=m
 CONFIG_IFB=y
+CONFIG_INET6_ESP=y
+CONFIG_INET6_ESP_OFFLOAD=y
 CONFIG_INET_DIAG=y
 CONFIG_INET_ESP=y
 CONFIG_INET_ESP_OFFLOAD=y
diff --git a/tools/testing/selftests/net/xfrm_state.sh b/tools/testing/selftests/net/xfrm_state.sh
index f6c54a6496d71..b76e5e31d6447 100755
--- a/tools/testing/selftests/net/xfrm_state.sh
+++ b/tools/testing/selftests/net/xfrm_state.sh
@@ -5,6 +5,7 @@
 # Currently implemented:
 # - ICMP error source address verification (IETF RFC 4301 section 6)
 # - ICMP MTU exceeded handling over IPsec tunnels.
+# - TCP GSO packets forwarded into a BEET SA (software ESP GSO).
 #
 # Addresses and topology:
 # IPv4 prefix 10.1.c.d IPv6 prefix fc00:c::d/64 where c is the segment number
@@ -42,7 +43,9 @@ tests="
 	mtu_ipv4_r2			IPv4 MTU exceeded from ESP router r2
 	mtu_ipv6_r2			IPv6 MTU exceeded from ESP router r2
 	mtu_ipv4_r3			IPv4 MTU exceeded from router r3
-	mtu_ipv6_r3			IPv6 MTU exceeded from router r3"
+	mtu_ipv6_r3			IPv6 MTU exceeded from router r3
+	beet_gso_ipv4			IPv4 TCP GSO forwarded into a BEET SA on s1
+	beet_gso_ipv6			IPv6 TCP GSO forwarded into a BEET SA on s1"
 
 prefix4="10.1"
 prefix6="fc00"
@@ -101,6 +104,8 @@ run_test() {
 		mtu_ipv6_r2)         test_mtu_ipv6_r2 ;;
 		mtu_ipv4_r3)         test_mtu_ipv4_r3 ;;
 		mtu_ipv6_r3)         test_mtu_ipv6_r3 ;;
+		beet_gso_ipv4)       test_beet_gso_ipv4 ;;
+		beet_gso_ipv6)       test_beet_gso_ipv6 ;;
 		esac
 		ret=$?
 
@@ -394,6 +399,18 @@ setup_xfrm() {
 	setup_xfrm_mode tunnel
 }
 
+setup_xfrm_beet() {
+	local hlen=32
+
+	# BEET carries no inner addresses: the receiving gateway takes them
+	# from the selector, so the selector names hosts a and b.
+	[ "${s}" = ":" ] && hlen=128
+	s1_src_net="${prefix}${s}1${S}1/${hlen}"
+	s1_dst_net="${prefix}${s}$((imax - 1))${S}2/${hlen}"
+
+	setup_xfrm_mode beet
+}
+
 setup() {
 	[ "$(id -u)" -ne 0 ] && echo "  need to run as root" && return "$ksft_skip"
 
@@ -406,6 +423,7 @@ setup() {
 		namespaces)    setup_namespaces ;;
 		network)       setup_network ;;
 		xfrm)          setup_xfrm ;;
+		xfrm_beet)     setup_xfrm_beet ;;
 		icmp_filter)   setup_icmp_filter ;;
 		icmpv6_filter) setup_icmpv6_filter ;;
 		*) echo "  ${arg} not supported"; return 1 ;;
@@ -438,6 +456,7 @@ cleanup() {
 	# shellcheck disable=SC2031 # fail is set in subshell, read via trap
 	[[ "$PAUSE" = "always" || ( "$PAUSE" = "fail" && "$fail" = "yes" ) ]] && pause
 	cleanup_all_ns
+	[ -n "${beet_tmp}" ] && rm -f "${beet_tmp}"
 	# shellcheck disable=SC2031 # fail is set in subshell, read via trap
 	[ "${EXIT_ON_TEST_FAIL}" = "yes" ] && [ "${fail}" = "yes" ] && exit 1
 }
@@ -548,6 +567,69 @@ test_mtu_ipv6_r3() {
 	return "${rc}"
 }
 
+# An SA takes the ESP offload type of its family when it is added, without
+# loading the module, so the type must be registered before the SAs are.
+beet_gso_check() {
+	local mod=$1
+
+	if ! command -v socat > /dev/null; then
+		echo "  socat not found"
+		return "$ksft_skip"
+	fi
+	if ! modprobe -q "${mod}"; then
+		echo "  ${mod} not available"
+		return "$ksft_skip"
+	fi
+}
+
+# a sends TCP as GSO packets and veth passes them on whole, so s1 forwards
+# GSO packets into the BEET SA. With the ESP offload type registered, they
+# take the ESP GSO path in software, without an offload device. All data must
+# reach b through the SA, and s1 must not drop packets on its egress.
+beet_gso() {
+	local listen=$1
+	local connect=$2
+	local len=4000000
+	local dropped
+	local recv
+	local sa
+	local pid
+
+	beet_tmp=$(mktemp)
+	ip netns exec "${NS_B}" timeout 60 socat -u "${listen}:8000,reuseaddr" \
+		"OPEN:${beet_tmp},creat,trunc" &
+	pid=$!
+	wait_local_port_listen "${NS_B}" 8000 tcp
+
+	run_cmd_err "${ns_a[@]}" timeout 30 socat -u \
+		"OPEN:/dev/zero,readbytes=${len}" "${connect}:8000"
+	[ "${rc}" -ne 0 ] && kill "${pid}" 2> /dev/null
+	wait "${pid}"
+	recv=$(stat -c %s "${beet_tmp}")
+	rm -f "${beet_tmp}"
+	sa=$(ip netns exec "${NS_S1}" ip -s xfrm state list spi 1 | \
+		sed -n 's/^[[:space:]]*\([0-9]*\)(bytes).*/\1/p')
+	dropped=$(ip netns exec "${NS_S1}" \
+		cat /sys/class/net/eth0/statistics/tx_dropped)
+
+	out="${out:+${out}; }socat exit ${rc}, b got ${recv} of ${len} bytes,"
+	out="${out} SA on s1 ${sa:-0} bytes, s1 eth0 tx_dropped ${dropped}"
+	[ "${rc}" -eq 0 ] && [ "${recv}" -eq "${len}" ] && \
+		[ "${sa:-0}" -gt 0 ] && [ "${dropped}" -eq 0 ]
+}
+
+test_beet_gso_ipv4() {
+	beet_gso_check esp4_offload || return "$ksft_skip"
+	setup ns_set_v4 namespaces network xfrm_beet || return "$ksft_skip"
+	beet_gso TCP4-LISTEN TCP4:10.1.6.2
+}
+
+test_beet_gso_ipv6() {
+	beet_gso_check esp6_offload || return "$ksft_skip"
+	setup ns_set_v6 namespaces network xfrm_beet || return "$ksft_skip"
+	beet_gso TCP6-LISTEN "TCP6:[fc00:6::2]"
+}
+
 ################################################################################
 #
 usage() {
@@ -568,6 +650,7 @@ exitcode=0
 all_skipped=true
 out=
 cmd=
+beet_tmp=
 
 while getopts :epPv o; do
 	case $o in
-- 
2.53.0

