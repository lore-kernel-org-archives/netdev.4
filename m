Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093004;
	b=WKrml5EaVDgX+yvapbx4zwLIy6PmvDDJJ4rCNyqIJVf4WCbe8jnhbHGq1d+j5/e5pPKL
	 2XP7QP3FlCBdZWaLfbOHHg4qyOEj6v/I4llvorih6ksPuoYmYWTpV4KKjq2F6vqzgP9VR
	 lweWqaZJaRLrGGPO9ceP1oklHQne9jZxMpYUMEspi26RCCVuOaa0qFvIadBwJCOaU40+8
	 xNV66XfyX6Sg2cdXHsmG2YaxtKoYnXJnpkKNOqKKt5HJq9QnT8HEsdvFjvCFiOgDDNUdf
	 Dw/QkGQYMHjlKSJUZPCamuinHC408icZdectBJbLsDUd7/xC+d+2I8AOdQcRsSpJnyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0wl7QpwobEqTF4AgM2u1/HdvH40NoYLDVGvkz8GaUmE=;
	b=4WVAELn2GkdVslZH5SH4H88erei9yjpC5n+VmIkGS0lHitgXtnm+9FgWxn07LYTYEDTf
	 i5bKO2OKMe71T2MvbUSOF1gk/Z3QoWhaLaiOSUthPFJJQjtLI08M16mHdNcel8QFy53fd
	 CTCIQiycOjSqh9yGDUiwB2EDuTtFS3e6RHdGbxC5MjYKa3LaTa/W7O6pp6kh5dR6Ugf6m
	 ZFy3rpf73pOxQ56bSgj9oY2kTS5Os/JIjsABdZV3mxsQ6vZ7K0XL+KKnk1FFDjeqEwghH
	 RtpoIQTnYQ/Zd62ItqMvxsiYH2oeLnpIEFIa4YQYFdBqXHGRrd+fEVGSoc6cSzbyDuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=iSXd8sxP;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE7F606A696
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE7F606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=iSXd8sxP
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5273da69b9so364051466b.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797093002; x=1797697802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wl7QpwobEqTF4AgM2u1/HdvH40NoYLDVGvkz8GaUmE=;
        b=iSXd8sxPSDvVPpiSijhPy4qOcTmk87+LvGKNBc6S/agiFx4dvNz/JnrRdlnQmQJumr
         v0UqINKgrOeY1CghXSo9XF4vdhDTxmgMW0So2zw7qr1/Iabo+jQ3ZWEY8GTSvrm9cHSY
         o+UftdIhu21il+ncH3EDLL6/Zrg6QhTALJBdADir1WyuKzYHeBjxoRynAH9xpKhuYrsX
         Vl93cLppICT31uzkChVkyZzBBi1t2g90kjl/Ut5eTyW3TYkIARKm4M2b4lqslDov9xxj
         H8YRQN6JONH7P89o7tGcnAzvyCP3kGhdUz78Vg0E/wpCkUCkedRMJv1wjjUSpYLxxXNe
         2I7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093002; x=1797697802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0wl7QpwobEqTF4AgM2u1/HdvH40NoYLDVGvkz8GaUmE=;
        b=DRo52deh8/iYEiHEajG4XjGCe59m2GrEH8mYiPs+P59560qtb+H9GKr+QahzmiapcJ
         RCHF9AcXLgcUHMcMwPnOIrKnc7pNp4AUCeox/UYBeT88jLyapd9Z7JO9VR9YfxVR1YQk
         fKyHfRBF60sU948vhbqKfsXN0Cd/AoTNGB8942cASDRTisv06yzN/WoUMU9PXnhDtip5
         r4MKQVN1k7iZ0mr5taoaTxzZ5TsRe2y1CUUl6kUpk76YHuUUgLmMIr07lbGuauFcNePH
         gxho8BJdExeCSxFH2cBrRVkBhWNaXMWGx7ck9Kl1kA1r3BEsQF/AmbyHdqLFaGwQJ0VH
         PDUA==
X-Forwarded-Encrypted: i=1; AL+hErHANAjZ0lGhPpu2nEFgQ8FlPy6oQ+uWL1P5cp/NE0si8WAJb25ajusuKdh/46EB9Os3S99Hr0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uE79S3CUR4tL+Nad8b9fWcCeK3x2S8JMdPLCK0Jsm4LF+3KcHBw
	VYww9WVX8A1+d/FbbXNr182AggjxUJR7Ma12zPJpZcVjKffqv61K8PWVgwnqyYg5Lw==
X-Gm-Gg: AZFdTZemoG2nZ8Kz/7fofskHcz63L9cW8Zr6TJRu8fVRBo3lPKSDSjOarv4bLdQTTx6
	aGB4nHJNz1MeBDhD04BLE5vRfQtkeloywy2Zc4hpfBcStr1lIqBR8M+upYdYxnK/ZOC4nFmpry9
	wrL/MFCOXrhvbkh2uMNaheb9SkQD4Cq+wZ82esorVIdy/At7IZ1+lYJKNbIdiQhXEkx3YiGSzHF
	URzUWN0ToQRI1YalBXGdPcwHXKUXQBEWLXvB4UZkyXFgUOxlof9/RKHHVk7bI2Il5PbhFs/HsHo
	sOOYaDOoHZcc81BYa2UfTBV30Neby2AQVONEk2ZIYUwpjuF0QTlBv1/CAmTDUFmqwha2oXy85nT
	baz3772tY04u9rJTr3LqICnS7N5vmXFPNXO/1mEYO0yLnnanToxVje551IdWQdawhVwW0aXTvlJ
	2bEbE4ENUS4E9PqtMk3e6oNrIBJy1E/bVn/dJ2g3/g0I4E6YZXv5KqEQahi2cFJMNy8ealHb8fm
	lq59xeyrVkoZ5ztZZMCoLSUX01wl6cus5EjYSJ2CrCCUs5xjWGX8woWmdZ6hntTH/dUb8ynRdtC
	obae+pcGiH1xIqDejf8sZLKJDC0Gh3C0r8cApG0XSAvvCDYqU/xGifK7OU8QUutxiV8IIfIq39a
	Hg6jUOw7j2wnz6/b//FUk9trn7qN7BJ/d+sTA9r6mRiJVPxYOkt6tASXACoI40vy5d2c4xpzBzD
	rkYfJL+kXP8bS/xPp8xv/e84Gzp6xRITrYHIZ5OuK70tETflOaXJXwj9f7LzuTwFJP/AAdCfcq2
	MImS3vgYJ6axkbfdNBIVG1AE1tP2A2cg5zlSp1utYKKSzj8Wfdqh9wrMSAzLT/T0KeK23THMq7O
	520fqqyjGdg=
X-Received: by 2002:a17:907:2d22:b0:c55:7123:77e3 with SMTP id a640c23a62f3a-c55f39a4107mr96309266b.22.1797093001727;
        Sat, 12 Dec 2026 08:30:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55f07459a3sm63919166b.5.2026.12.12.08.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:30:01 -0800 (PST)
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
Subject: [PATCH ipsec-next v2 2/2] selftests: net: xfrm_state: test TCP GSO forwarded into a BEET SA
Date: Sat, 12 Dec 2026 17:29:53 +0100
Message-ID: <604817b15aa767c433938b75f058de99426bf006.1797092914.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797092914.git.julius@bairaktaris.de>
References: <cover.1797092914.git.julius@bairaktaris.de>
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
they take the ESP GSO path in software. A case passes when b receives
all data, the SA on s1 carried it and s1 dropped nothing on its egress
device. Without the fix TCP still completes through retransmissions,
so the drop counter is what catches it.

BEET carries no inner addresses: the receiving gateway takes them from
the selector, so these cases use host selectors for a and b.

Add CONFIG_INET6_ESP and CONFIG_INET6_ESP_OFFLOAD to the config for
the IPv6 case.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new (Antony Antony).

 tools/testing/selftests/net/config        |  2 +
 tools/testing/selftests/net/xfrm_state.sh | 70 ++++++++++++++++++++++-
 2 files changed, 71 insertions(+), 1 deletion(-)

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
index f6c54a6496d71..2238221bd577f 100755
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
@@ -548,6 +566,56 @@ test_mtu_ipv6_r3() {
 	return "${rc}"
 }
 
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
+	local tmp
+	local pid
+
+	command -v socat > /dev/null || return "$ksft_skip"
+	modprobe -q esp4_offload 2> /dev/null
+	modprobe -q esp6_offload 2> /dev/null
+
+	tmp=$(mktemp)
+	ip netns exec "${NS_B}" timeout 60 socat -u "${listen}:8000,reuseaddr" \
+		"OPEN:${tmp},creat,trunc" &
+	pid=$!
+	wait_local_port_listen "${NS_B}" 8000 tcp
+
+	run_cmd_err "${ns_a[@]}" timeout 30 socat -u \
+		"OPEN:/dev/zero,readbytes=${len}" "${connect}:8000"
+	wait "${pid}"
+	recv=$(stat -c %s "${tmp}")
+	rm -f "${tmp}"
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
+	setup ns_set_v4 namespaces network xfrm_beet || return "$ksft_skip"
+	beet_gso TCP4-LISTEN TCP4:10.1.6.2
+}
+
+test_beet_gso_ipv6() {
+	setup ns_set_v6 namespaces network xfrm_beet || return "$ksft_skip"
+	beet_gso TCP6-LISTEN "TCP6:[fc00:6::2]"
+}
+
 ################################################################################
 #
 usage() {
-- 
2.53.0

