Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598321;
	b=xw3/d23oyojND1P0Lxdi/vWx0TPRYm7L84qU2xRhWoPZ5KAM1ebARXBdQH1+nNgh/lFM
	 KYTPpSur+IF7AZPgdSoufEyj8RV1azYcOzPvUlZUrjxBGermheH8aXWHBmYuEPYCp2uEy
	 1uZ1o1apsc3eeoweX7fTWKtt4O4NOsMsg8qpOwm4rS+Cawzg0dWQAFRnWnWrlkQ6FhXwh
	 19X8Qmdvcz7TwYEeTobGMQI6GyhbBLIZPBIDsOHQxUFZxHFHaX5xex0NVGfuxy2zNcerF
	 1NUqy9R4OaaqMvq/I56rOODe91Pp3RD9QafPdxW6s8wU0W1F7aiSOvXjuDhET+lNs8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H7e8geo1Lk3sK1aweyfFGf5fkk5lEGgYyMvxoG67CUg=;
	b=T5JNAxUQF55M3DR+8XtVJtpukN8TbxmpjYEVW9cFzz6njXvICz3YHwCZ4FVJk0AhftGx
	 JMUHmfVCnDwIsHSFvwZVCFHazGdjCln++rzni6BbTOnD2gxidFXBZCqo/m0vM6XuhA1bY
	 yt3uZ5mDQtTR47LPjJoBbZhOkFmCtbuogyREl7jlb5Fy9YXVRpEjmC2wNqwDInivV5BHg
	 A+BWQQTwDksyAkwUb9nMgpFuEC8qrX5eZOlZb9iewpyGn0kkj6/mrZpukD5kf1fmR1g3c
	 afbjzX0+1X18Yg0G8t4qQImb9HSuX+A63qTWX0L68GtWElgp1pbYo2fhrj4/1Gs4E8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="E/QR1hpp";
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6703160A6F74
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6703160A6F74
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E/QR1hpp
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5255770bf8so478973566b.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598320; x=1797203120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7e8geo1Lk3sK1aweyfFGf5fkk5lEGgYyMvxoG67CUg=;
        b=E/QR1hppjsib9L2cb8qBCEQVkxqeJGpU4VX014FQjmM2VRlxoYa7Ljemz7fa08oQu8
         NR7vdXMtsbwPe/g+If1mgUkNvzcSpz91ncX0VB0U+rl7OMLZ2IqNLKRxV7NTfsmoUlVS
         O8D0wxx3NEnM5+TvsSZTqI4vzBnd0m5yqhQmz4SEyQ1tYhweKuuVFgbkZA9PFgCxO7C5
         gohONxV1Mtywf+0eB3+e+c6A6AhneJEnE1lG4/eQQxaaOdsmR4ZT+5HP5SSOYGYuBc9y
         F7Oy4wKYJLF78gMUTN25AkGCrMUaqa8Ch4jBDM8XGUvIS3WQvWQ3da7RnQAzUlBsCvxT
         HStw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598320; x=1797203120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H7e8geo1Lk3sK1aweyfFGf5fkk5lEGgYyMvxoG67CUg=;
        b=b7PhZUUVPC5mEodPKUItkukRCr8VkZ5VJmH+oEXNJ9ezs8C7gw6eHuxv2jFcTwlaMe
         spiNV1V7D84+JuRSWykVN/0gQ7yiUckywPSmI9etlyuSOsDbRK0ToWZa1MggIRp+u0xf
         2cEDy5ip0dIWTkqwWrW5rushanqZHx/cpa87IBERnu0u3PMSqygbET9tL5RXAbI6WC4V
         u0KcOUZg/5NqELRpdZS0k/LIcueMbFYdh9AeYu4119m31fV6Bb10XrjZKvCVcYcZ9/zM
         i+pYGvG/BxJgM4rWHTb/pg6MnPMtjPNI3P9WxmPKXLuuIryXkkAYe9FZqgTWscLV7q/O
         zdUw==
X-Forwarded-Encrypted: i=1; AL+hErHhYk+7VCDyLaZprOS1cLVQqgya41v3JgXduu++UkzTtaqrOSWqelpvcW3FzHL4uNHh6YAql+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEToKBtL+2cO6wc9j8LIKQgu0p8fNI1yN/CinVRxtOhIlhFCX/a
	Shd+/2lakP3EwxrDegye8Hr2xQEhJYAhScK21JcY9PFvTxXCLF/nhzAjmzQU8pXhlw==
X-Gm-Gg: AZFdTZduMz3fomL2LFO+p8Lwv7jey6IrqrVRPiB/t5ntdtDJIcKguPkqoIyoi6suuQs
	bFhzNdZwt2eAdiHsjL0/ypeUn1e1Vh3GlHKZNW4okWusC4lujDBDWVa7vsigBCR2uTdQ3bfSh//
	t3gDPi0LQ1npsXs4/gKzPX/2rgnErJzLKo5vqJXN3NJUwGMDS+P1vv/za9oezjDubiVU3ooOZJ0
	5IomJ1UQXm1B+sKuMi8AlmlYAWvSc/K7IypZfDp5McXAif82q7tryaPH2PDxLIWLrr5pAM8MH0C
	EAxrIhb6K19GKzvA6x7903KmfeFbaI8mAsRFfNOCXeYIArRiSy+RkY4tmNhAvVBi8avxmCzOQls
	Db+5RrwztTlRP/Dw4n+tlN6wXm9CmlDlmdYQjDDYqMTzZuTxzVsG19L0cc9953XmfTWbsEt37uR
	gQ8UxGWtoJZ1Jo4jDV4HWNZ/NedEXMbz6NMGSRvkbQwk53eb5TAypM4U0MQshJ3ivyhpdmEqmwB
	P7uYVUniGkrImN9aPq4QwqtafwtLaRIyHc8SQXRZd6ghR9OwBZi8oal7qvs0zUcKBSA9opuodNK
	ismzgeNuRjhVAsAuqE6sDyeRNzePK6M2pyprYDBmGCoPcHopPOocJbPw5zue57es+42sArZnJ1R
	CEQUWAZJ1BDEZzbvTBHlwqR8T1dDQvj5UZyASUICis2QvVOqXMfM5lVrnTTS9LHwKk+V/PV9wo+
	pSUJXGYidu2GxdhAdtHojRpHjnWfYwgaN9mFW7nHC9UtzxU9vC2a2X8gSwMT1k/qUkJYLm7X2G6
	wdapR4LeBMkcLNglCh6+rFGleLL4326+6/W+BNee3z3lKguvE8yPCT9rZ+Z2Bb56ytyk3EQqcbU
	h2GuE4ibrqeNFvf5H0pMEMnbEYgWpGHheos+XcLJY9A=
X-Received: by 2002:a17:907:9403:b0:c55:5ed1:4583 with SMTP id a640c23a62f3a-c555ed14c42mr77438066b.7.1796598319833;
        Sun, 06 Dec 2026 15:05:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm369946266b.42.2026.12.06.15.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:19 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v2 2/4] selftests: netfilter: nft_flowtable.sh: cover the untagged pvid of a bridge port
Date: Mon,  7 Dec 2026 00:05:14 +0100
Message-ID: <20261206230517.631458-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230517.631458-1-julius@bairaktaris.de>
References: <20261206230517.631458-1-julius@bairaktaris.de>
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

Add a case with a vlan filtering bridge: veth0 is the untagged PVID
member of VLAN 10 and the router address is on br0.10. ns1 sends its
frames tagged with VID 10 and receives the replies untagged, like a
switch that tags the frames it hands to the CPU. The flow has to match
the tagged frames, so the forward counters stay below the file size.

Then make veth0 an untagged member of VLAN 20, keeping PVID 10, and move
the address to br0.20. An untagged frame from veth0 belongs to VLAN 10,
so the VLAN 20 flow must not be offloaded and both forward counters see
the whole file.

Both cases run for IPv4 and IPv6.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../selftests/net/netfilter/nft_flowtable.sh  | 132 ++++++++++++++++++
 1 file changed, 132 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable.sh b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
index 449c518bd947d..22b5a7b888c62 100755
--- a/tools/testing/selftests/net/netfilter/nft_flowtable.sh
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
@@ -847,10 +847,142 @@ ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
 ip -net "$nsr1" link set up dev veth0
 }
 
+check_counters_slowpath()
+{
+	local what=$1
+
+	local orig repl
+	orig=$(ip netns exec "$nsr1" \
+		nft reset counter inet filter routed_orig | grep packets)
+	repl=$(ip netns exec "$nsr1" \
+		nft reset counter inet filter routed_repl | grep packets)
+
+	local orig_cnt=${orig#*bytes}
+	local repl_cnt=${repl#*bytes}
+
+	local fs
+	fs=$(du -sb "$nsin")
+	local max=${fs%%/*}
+
+	# no flow: the forward hook sees the whole file in both directions.
+	if [ "$orig_cnt" -le "$max" ] || [ "$repl_cnt" -le "$max" ]; then
+		echo "FAIL: $what: counters $orig_cnt/$repl_cnt," \
+		     "expected both above $max" 1>&2
+		ret=1
+		return
+	fi
+
+	echo "PASS: $what"
+}
+
+# Another test:
+# veth0 is the untagged pvid member of VLAN 10 of a vlan filtering bridge,
+# the address is on br0.10.  ns1 sends frames tagged with VID 10 and gets
+# them back untagged, like a switch that tags the frames it hands to the cpu.
+test_bridge_vlan_pvid() {
+local vid
+
+if ! ip -net "$nsr1" link add name br0 type bridge vlan_filtering 1 \
+     vlan_default_pvid 0 2>/dev/null; then
+	echo "SKIP: could not add vlan filtering bridge"
+	[ "$ret" -eq 0 ] && ret=$ksft_skip
+	return
+fi
+ip -net "$ns1" link add name br0 type bridge \
+	vlan_filtering 1 vlan_default_pvid 0
+ip -net "$nsr1" addr flush dev veth0
+ip -net "$nsr1" link set veth0 master br0
+ip -net "$nsr1" link set up dev br0
+bridge -n "$nsr1" vlan add vid 10 dev veth0 pvid untagged
+
+ip -net "$ns1" addr flush dev eth0
+ip -net "$ns1" link set eth0 master br0
+ip -net "$ns1" link set up dev br0
+ip -net "$ns1" addr add 10.0.1.99/24 dev br0
+ip -net "$ns1" addr add dead:1::99/64 dev br0 nodad
+ip -net "$ns1" route replace default via 10.0.1.1
+ip -net "$ns1" route replace default via dead:1::1
+ip -net "$ns2" route add default via dead:2::1
+
+for vid in 10 20; do
+	bridge -n "$nsr1" vlan add vid $vid dev br0 self
+	ip -net "$nsr1" link add link br0 name br0.$vid type vlan id $vid
+	ip -net "$nsr1" link set up dev br0.$vid
+	ip netns exec "$nsr1" \
+		sysctl net.ipv4.conf.br0/$vid.forwarding=1 > /dev/null
+
+	ip -net "$nsr1" addr add 10.0.1.1/24 dev br0.$vid
+	ip -net "$nsr1" addr add dead:1::1/64 dev br0.$vid nodad
+	bridge -n "$ns1" vlan add vid $vid dev eth0 pvid
+	bridge -n "$ns1" vlan add vid $vid dev br0 pvid untagged self
+
+	ip netns exec "$nsr1" nft reset counters table inet filter >/dev/null
+
+	if [ $vid -eq 20 ]; then
+		# veth0 sends VLAN 20 untagged, but its pvid is VLAN 10: an
+		# untagged frame from veth0 is not in VLAN 20, so no flow.
+		bridge -n "$nsr1" vlan add vid 20 dev veth0 untagged
+
+		if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+			check_counters_slowpath \
+				"bridge vlan untagged, other pvid"
+		else
+			echo "FAIL: bridge vlan untagged, other pvid" 1>&2
+			ret=1
+		fi
+		if test_tcp_forwarding "$ns1" "$ns2" 1 6 \
+				       "[dead:2::99]" 12345; then
+			check_counters_slowpath \
+				"IPv6 bridge vlan untagged, other pvid"
+		else
+			echo "FAIL: IPv6 bridge vlan untagged, other pvid" 1>&2
+			ret=1
+		fi
+		break
+	fi
+
+	if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+		check_counters "bridge vlan pvid, tagged from ns1"
+	else
+		echo "FAIL: flow offload for ns1/ns2 with bridge vlan pvid" 1>&2
+		ip netns exec "$nsr1" nft list ruleset
+		ret=1
+	fi
+	if test_tcp_forwarding "$ns1" "$ns2" 1 6 "[dead:2::99]" 12345; then
+		check_counters "IPv6 bridge vlan pvid, tagged from ns1"
+	else
+		echo "FAIL: IPv6 flow offload for ns1/ns2" \
+		     "with bridge vlan pvid" 1>&2
+		ip netns exec "$nsr1" nft list ruleset
+		ret=1
+	fi
+
+	ip -net "$nsr1" link delete br0.$vid
+	bridge -n "$ns1" vlan del vid $vid dev eth0
+	bridge -n "$ns1" vlan del vid $vid dev br0 self
+done
+
+# restore test topology
+ip -net "$nsr1" link delete br0.20
+ip -net "$nsr1" link delete br0 type bridge
+ip -net "$ns1" link delete br0 type bridge
+ip -net "$ns2" route del default via dead:2::1
+
+ip -net "$ns1" addr add 10.0.1.99/24 dev eth0
+ip -net "$ns1" route add default via 10.0.1.1
+ip -net "$ns1" addr add dead:1::99/64 dev eth0 nodad
+ip -net "$ns1" route add default via dead:1::1
+ip -net "$nsr1" addr add 10.0.1.1/24 dev veth0
+ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
+ip -net "$nsr1" link set up dev veth0
+}
+
 test_ipip
 
 test_bridge
 
+test_bridge_vlan_pvid
+
 KEY_SHA="0x"$(ps -af | sha1sum | cut -d " " -f 1)
 KEY_AES="0x"$(ps -af | md5sum | cut -d " " -f 1)
 SPI1=$RANDOM
-- 
2.53.0

