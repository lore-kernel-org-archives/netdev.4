Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099548;
	b=K9R0xwLGcPG59lzUGYTMYmFe1rQv92z2T0qDkcOaM8jFuSWBP0IKhm5wZqTWAXTwlsMS
	 /Sp9mZY8VkqfRMY2XkqjN9JVHbCMqOPpVNSavH14AX5dZScXWEDrLXs0LteO/YU5iiWUa
	 tDsIs2r8p0XV6z1dSDXrqAh3H12gNTb9zSnvPioswVSFndmYlL9vVSEXjBC1ODO3Wrxql
	 LqVxXRE4pzJk0Jc40fp837iZKLZenxGCLEjzFfm/bcfCXUHPcj6eBfB5VjM8Li9MB8coE
	 2CdTV1j75u5H4eAFdHAtKqyewZvu5rzgRvP4vIS8rUfREE+iy09hzfOGYXNg5Pz4Zng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QLpFvAEsrKIZwuPh19ebZMtZTAztcrRu8g8PaQm+3rY=;
	b=YXaXH2sZ5n3qlQ/sO+8kW4VY8mo5Eb5EbvmnxbKh2Vqso8GKSSdloTwF1RQhXd4S0Sg2
	 TPDtcqcGdMUL6gMann7PYr0rcB/0FnkxKqnsxBKA1iYctEo4XOyNDqA/9p8ec+CaUFFXO
	 gNERwctRWD5Cj9Q3aRAzcdqq/s2Mr7TB3C7VOvkxf9t2wKD/exPDIAISQBLb7IjluUWiJ
	 7O06JDyW6JFhKLsxgsirRV69kHZnD+dHo5rsLhpd0vN/61S7Tdvz7BqXQrmBMnHP8ryyo
	 bbvg5fszrtSLS93u+Qy0Wy70tY00q7TEH6P0OI86r82ARFTi9fDcXSFRHQ0WUsNI/vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaO+fjWT;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66CA606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 18:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D66CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaO+fjWT
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1256681b3a.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 10:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099547; x=1797704347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QLpFvAEsrKIZwuPh19ebZMtZTAztcrRu8g8PaQm+3rY=;
        b=uaO+fjWTxXMRbVaj65hasSUfvziiFqEJPtu7J+u5Tca4CFBFqbikJI3vbHSprVaO/F
         p5+ew75MBI+ny53z1BtavK0PyQgO+xDieUXsCKb+wp8+Q82F7p+t/Z/Xd4wWVyv0M4YV
         1haedOmCjHm7gs05wxUimMAaNVkZ6iFFN2eu6kiy91XuWi6O/I9uotkNSvu1qsxTmF0S
         7NaiuZCh94+io4ZQ/vn8CjcyeSH0gI9J/mRH/VI4Ygir1gQLzx4vgWgtZ9bR0DAi51V2
         SaPTsOaMdsdzo2HgYMpakga8SM/GH5X4kTo/v6BdZovEAhQLHMARc8mqXq64GvzijSGJ
         EHvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099547; x=1797704347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLpFvAEsrKIZwuPh19ebZMtZTAztcrRu8g8PaQm+3rY=;
        b=HoL2Uc/nCENGSHg4GUUq0hQAo9NPyvTOtpIQF45XLpH7BIwD8Q7F3qF7IXvotDqG/O
         p/PYvSm20/vLHcrVY/tIv/B+PgyUfmO73S05+AZd0MCtGs9fXMaEKrNR66oQiH8KtcRJ
         vfYT3Cq5Vo/05Ua9NSjUbRtnplGab5VrjAo7Wa1OTgv4mm6aJ4yjmiVhk3HqgycGGttM
         Prame/2FTKJin0iyO6M1MkvHgDslLiepKlo3atMRpapIuEs+erpBmPb43FdClx16OAah
         3rCvFPEUyKhUkm8eetxmIqdcbR49cuRSXnObY9wFrvxw3/DhYZhgep6oo/qw5aSyEtFK
         m2Jg==
X-Forwarded-Encrypted: i=1; AL+hErG8lvlnZXrs3ECYdK0J5lWfNb3nBOTYi3KwCmb87g6CfDdThkeBWsRfnIYgVuU1QktHnzKvOG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfHTFKOd5Hx4JRX0eSXjE0uylboRaCEqdlBzdewAi76Iy5OdNl
	SjWiYXAWKeAUTCLJ/zTR8wtE8uFUcMOzgPq7T5iWkqwEpFRgdafUOVZW
X-Gm-Gg: AZFdTZcb4QOUFtemYITxzwZfZG5sc58RkTjdrauYcU0TkGgXx0jNH8cd5FNNl+FBKw3
	8KY2U3rG48duYMb8b4PlPqwU0qgSMMAVK6nnoGwqv2RmWGo/aYYD32dO6mVCQRcC8tKwqAfObCY
	3x1Z58ghHbjT6xHL3jo9OqpfRaHiIqrZunZnqWLd3pvNCG5bS/wWdUyC4grMAK02Lk10rVzWxt6
	uEqnUVXH0K88bhuZIXKZXr/5cG8nFcXTaLJz6/p6W479wrHgRHeKykEiVTqPfPCcZUwo5y1y3u0
	9+3cOw3STu9JKL50t4YZv378N+F+1/1Ugcsjsta/T5JBfguCUX89RDRrcPOF5TibEwdvrEpqfMj
	bNZOL/ZDI0M5M6cS0ErAcnkE30LERpUqxaqWB15+UZcD2YOIZIzDHa8asdsFfNdY41e8bcM2thC
	4PxVMGe6DEcEwx0qaPDOAbg3qBnTsxkjXNao9ZGN1eALQBpI21CIBS+rPJPU+uXcox+dIoJOVGj
	R0+Py0l3usEGOIcMesI7ftjTbfnBeYjgSVav+qsDkznPBVnSN7gfmoz9mjdAmQh06bgDbtrm1xi
	HkBUYirhrXWx901UkAJdLS6+mMIe8G2fD4KY/9TXxoeb8m7FIR7P2bDONuG6v1MvgFYXmLzDo4P
	7VpWP1CsikOtBg6Z5+CD74hDByoLwmB7FVvPKhUVCC0hszrYj1VCSw58=
X-Received: by 2002:a17:90a:dfc5:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b8e05bf17fmr1743164a91.20.1797099547074;
        Sat, 12 Dec 2026 10:19:07 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf508c5dsm9310960a91.15.2026.12.12.10.19.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:19:05 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	Damiano Melotti <melotti@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.6.y] ipv6: fix potential UAF caused by ip6_forward_proxy_check()
Date: Sun, 13 Dec 2026 01:18:55 +0700
Message-ID: <20261212181855.59396-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Eric Dumazet <edumazet@google.com>

commit 7aaa8f5e45a92678256c1e17f1fa2c2f45c61dd1 upstream.

ip6_forward_proxy_check() calls pskb_may_pull() which might re-allocate
skb->head.

Reload ipv6_hdr() after the pskb_may_pull() call to avoid using
the freed memory.

Fixes: e21e0b5f19ac ("[IPV6] NDISC: Handle NDP messages to proxied addresses.")
Reported-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: David Ahern <dsahern@kernel.org>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20260505130056.2927197-1-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    Build-tested only: make W=1 net/ipv6/ip6_output.o (x86_64 defconfig + MAC80211/IPV6=y), no warnings. Not runtime tested; no reproducer was run.

 net/ipv6/ip6_output.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index f00a4058030..ff8662fddea 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -457,6 +457,7 @@ static int ip6_forward_proxy_check(struct sk_buff *skb)
 		default:
 			break;
 		}
+		hdr = ipv6_hdr(skb);
 	}
 
 	/*
@@ -573,6 +574,8 @@ int ip6_forward(struct sk_buff *skb)
 	if (net->ipv6.devconf_all->proxy_ndp &&
 	    pneigh_lookup(&nd_tbl, net, &hdr->daddr, skb->dev, 0)) {
 		int proxied = ip6_forward_proxy_check(skb);
+
+		hdr = ipv6_hdr(skb);
 		if (proxied > 0) {
 			/* It's tempting to decrease the hop limit
 			 * here by 1, as we do at the end of the
-- 
2.53.0

