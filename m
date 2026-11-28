Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884479;
	b=jL50Zz7O0ffzFNEwbZB2KHbX0foAdmV7VZ6TycTTeSA1V8HTH+pJ0PXtcH7ilTXqpJ2C
	 hHbZieHiMcofqGAV39ueiLJv0YBfM+JpSBeFYekgAIDfnkzFfdokjDhKOmo0UinIU0a2c
	 +u8dYR4EvQulBs/GYXeKxpGCigFtSpgALfeSSB8E5K1aNty94JYfyQ8i2IX4wbuhXZeO/
	 UkDmoRaP0+3TLDKp4A4FsWtDAk0V6fAbQ2OLhlFfkz6QRBtbbV2Oelz37H91ltVs0JJ0m
	 2LZdNq2D4PR/9L73chH28WbldD9Zkx6vojuUHOkBP8bddN10YtKJkBn6Y/WauhwaBCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MryBdQhAZoXcsZM9b3TVloM68j7M6uy86PnsDwXVbX4=;
	b=5MjfLAixJ8MW9wYGYfVIpOmmPsXxdf/sJIYUQDq/tspDw5V7fzcvo+E13manPgTOfO7Y
	 A7kpXH06qH4rkiaPkI1Q/ZLlTwORC/N6ttcjjX4sA1E4ArGlTC306pQelbJQS25bl4Ycr
	 HaD3T4GRX5r9mq035fhz4Lf2iXaiTqC+mGIbELUqaXSwi3IvTuFS3qUOLiDBzUgNdPfUX
	 yf3H9tmyXhtClTzU565Kmk0+eGvCBzUewd0iwdHmAs3a+NQhwx7c8KHJNFSI5Uct9AFHZ
	 C8j28oKROeR41rOE9K6ty1utNUrKEnZ0HCKKeKHH3qS15EPNciiIZ5bwul014MvNBzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YbmZSgzC;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB06606A32A
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 16:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB06606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YbmZSgzC
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so10588537a12.3
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 08:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884478; x=1796489278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MryBdQhAZoXcsZM9b3TVloM68j7M6uy86PnsDwXVbX4=;
        b=YbmZSgzC8TicAyGijegSwSmSUTejwDqYLxhTIsjBvJi+0yjr45Qg44yZMp9o8wHsY5
         KkRIuFtZ7TG20fNnl5kPNyKen93kuoFMEk4zgAU1fs+FtzsZ00PfDCaPwP9CD1LkLAhM
         76PQ8JYr7qwLu5tAXuSuBGcmRNi0MhICVjpfTte3W0FLZ00AiT2tYRby0bVBPm8fK2w+
         +hQWD69O9FP0zOYtODIMikAYiyyXCWaoQIIcaMdKq7yggw546LJBlNE6SHRN+eh+2J3I
         VaNTcz6dsASNDXoqVMBTKtFexB1lalPxhi3WnTiYCCycZyKPbXIni1NXA/CpO4Qkbvh9
         bFYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884478; x=1796489278;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MryBdQhAZoXcsZM9b3TVloM68j7M6uy86PnsDwXVbX4=;
        b=fyu0Bzzjve+wzfGLxusTyQZbY49Zo0lghBFch4ZxaJ7calg52lpvTsNjcj1ONwGMdJ
         ZtRaKd6dZJCYgLFybVSRylDhecxx8ei7pt4nIvRzl+jzNCnXGfyyJ6/SHCa26IBUoAxc
         875HJRFkdxJ0UDdSV8ND3oYmO+v8cnHc5QyiTsQNvk55JI40e4d4ZEGDjDprjmaXdZHo
         4w1VScjRyFxazgyXCdHvnq05mZA7vdHV2oQDSC/HWbefW6J7cO1lEw+ki3g8Yu8iNhOF
         UHUBgxrxF6d2SIvmBXsAaAuGobs4qLqGGGD82dex4XpNcERKvT7uuwYrTAFJlmBW0PrG
         1ZXw==
X-Gm-Message-State: APuU4Z99wbJ8hwd/1P+gTVV6K4UrVF7lOAUHospVeqVk/K+S9qz5wUq0
	wMX2FdU24R4nSpKekTbHLlD7OjA+6dIw4WHSEk5jTPQEMp7qhigD0WL7xc5aHmRtZEQY9gNFM2H
	7945a2egS
X-Gm-Gg: AZFdTZdnpleeUtDDZq+aK81NFtBqShAmNQ6dRuP68KIC3NtjLA/jv8hb2Tjx5J3lVqc
	6z4GxX7MVk15IImyKw3NBMTohs09Pt2fWPBqUi7W2r0Jr4Vlc1m9Qazot8LtpM+L5lyzDxqGKhH
	wdBOWIbLE8mbSvUY/57EtLG8muLxTTmb3m1bQkLjvvTYX1BVY838mQl+SoPO6voi774NoouEDOs
	G4R7D3zERPjLRwK4zbuddC8T7ObtlDeRd+6NHuLPYtLhsxndN/YkXPzVfnGYyf23U/8ey00Xy70
	KDqGtyTK3Z+sqnoqcX6AsmS2jUEC2hncxIw7RXGns1YEtQ1QeBN7V1e8I8DVJR/cp2VTzjZG73G
	GtQRxMU0tcKfqBPtHn8p/rxnB6tYpQislswoxhntHBkkrVhBjzhz5CuFbvzhk2DFVVHGUax/WyA
	5qeAqrFHoHL3+RroHgZry3C7LaVoZA2XtHGO7Y1IEcnUF+Jt/WRLIxIRjUBxS5bkOIIg6/me+6q
	Q8YQzApY5neq2w9ddtZi+7KqlMa56sORWJiFCgWOxMP8X7/2TOFlK0EcSmLmksO08DCPvnxPi2s
	kRKmin98zhbtSRDjMOi4zxs9jvRuxl+0aNTtRUmeFXrlT4sz74PYyLpHOi87GEimSnANeLMLytZ
	BY6qTnHorcJIip4vaS5hTdUW/9fxzrFe6Bbwm6i8h5QltJChmWkpzAvZLc0JKRGiPFlT37B9wUl
	OTW0A7WPWVQVTDsybbRkhhKQKHZc7ws0u8MNG00zYEPVeJpWCWy5EZLXiDCZRPPcAJwDTfwY2MM
	RB0TV9QrQAXkhYWLHoxv/Uul4WmN5oyaikrG8NuHKxQ/y/nR9KzyelqMgO93pXj/fG5Koytiwqn
	BICd0qM4EaUbcw==
X-Received: by 2002:a05:6402:5411:b0:6b5:7fe8:5275 with SMTP id 4fb4d7f45d1cf-6ba37ec7ca1mr21490711a12.38.1795884477639;
        Sat, 28 Nov 2026 08:47:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba9b131d3bsm9488979a12.34.2026.11.28.08.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:47:57 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com
Subject: [PATCH net v7 2/2] ipmr: do not drop GSO packets that fit the MTU after segmentation
Date: Sat, 28 Nov 2026 17:47:56 +0100
Message-ID: <9f5d91ecbdb82fad2cf29c1668ea2584eb3a2e86.1795882892.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795882892.git.julius@bairaktaris.de>
References: <cover.1795882892.git.julius@bairaktaris.de>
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

ipmr_prepare_xmit() drops a packet with DF set when skb->len exceeds the
route MTU, without checking whether it is a GSO packet. A UDP multicast
stream received with fraglist GRO or UDP GRO forwarding enabled is
aggregated into GSO packets, and every aggregate is dropped with
FragFails, while ip_forward() lets the same packets pass by checking
skb_gso_validate_network_len(). Do the same for multicast routing,
leaving room for the outer header on tunnel vifs. ip6mr has no such
check and leaves GSO packets to ip6_output().

On an IPQ8074 router with fraglist GRO on, a 10 Mbit/s stream of
1316-byte DF datagrams routed by igmpproxy loses 14.5 to 15.5% (n=3)
and 0% with this change.

Fixes: 9fd1ff5d2ac7 ("udp: Support UDP fraglist GRO/GSO.")
Reviewed-by: Simon Horman <horms@kernel.org>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v7:
- Rebase onto net; no change.
- v6: https://lore.kernel.org/netdev/feedaf85d17bfb8b0e4587729d8cfa5898f94183.1795295554.git.julius@bairaktaris.de/

 net/ipv4/ipmr.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/ipmr.c b/net/ipv4/ipmr.c
index fc2ba155a9dc..078079016fc8 100644
--- a/net/ipv4/ipmr.c
+++ b/net/ipv4/ipmr.c
@@ -1941,6 +1941,7 @@ static int ipmr_prepare_xmit(struct net *net, struct mr_table *mrt,
 	struct rtable *rt;
 	struct flowi4 fl4;
 	int    encap = 0;
+	unsigned int mtu;
 
 	vif_dev = vif_dev_read(vif);
 	if (!vif_dev)
@@ -1973,7 +1974,10 @@ static int ipmr_prepare_xmit(struct net *net, struct mr_table *mrt,
 			return -1;
 	}
 
-	if (skb->len+encap > dst4_mtu(&rt->dst) && (ntohs(iph->frag_off) & IP_DF)) {
+	mtu = dst4_mtu(&rt->dst);
+	if (skb->len + encap > mtu && (ntohs(iph->frag_off) & IP_DF) &&
+	    !(skb_is_gso(skb) && mtu > encap &&
+	      skb_gso_validate_network_len(skb, mtu - encap))) {
 		/* Do not fragment multicasts. Alas, IPv4 does not
 		 * allow to send ICMP, so that packets will disappear
 		 * to blackhole.
-- 
2.53.0

