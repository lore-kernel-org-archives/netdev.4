Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979554;
	b=0BIrs5RLQXmNNDArMNxmRp9nGXyAzoXqgmGGX2zMG7lmvmPdPi52sGpfBoBLFHdzAEBx
	 iV0WOBZRWzOOknHvhrGejFPcZxsr6b1uGGpxjTo7hPnMra1w6t7LGitlp6mLnPU38GsDa
	 /KnaM7gBEI/VlOgLta4sQHLZMRpd6ZwXyTZCKaFDkyvVQEReEcGC3xl6iOslTwPwr1BKL
	 HpAZm0oPIswp0XZO8cI7KcA6PEbPk7d23ZISbm1QjkorCdfY/+cTjTaUM5JDUdLDiai7b
	 rHpn00z9H959/M699lvqyNTRaE3RwEc64wttvgPaBoBy+g2ka1s8PFpgxuWRMrJLbqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979554;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=DHnhOLWc2Hq2JV0ACH/XWr/Th68Gcz6EdcLEIkFX1lg=;
	b=T2NAJgBWiDL6RgC72kAR3WzqPWiIkw+qFMa5IpM2Y4aT4c5kqLkycKxHiYqWBRogK+rT
	 +ucFydHf4Ogs07vNmCemwFXjezjzPQqspPQZ3mJ36BjlcVsVfKSKkkRyE6WViFvSZ1Dg2
	 FnCEQY30xUH+n4imBGf5CVUgfQk3D7XQyB1V2MMlSahmEbUD/41HwaXR72hxik01FRQi4
	 H94ndyLpKKoouLHrZfx6R5OmYnGCijcTxURJy2YJ8TkFliBkUiJVOQr/QnOolmyxgrz3r
	 v1tiH6bceq0LiS2B1BrBNWB7pdXyHhdZwQfyE+fa24crKko5eNCxXrk9L3em1XOJkmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=33SA+jz7;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDEF5606A338
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDEF5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=33SA+jz7
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=DHnhOLWc2Hq2JV0ACH/XWr/Th68Gcz6EdcLEIkFX1lg=;
	b=33SA+jz78iLhh7yZLfOXHY7chozsRZfCujeZoTSakkInO1RDaIoj5oenSR5W9PCV8bFRAhqT8
	rDUUV0XS2+wU8pzNGzaozWu/kGodTuYb7rkF2q/vSBtxiUDGNdfdlmZ7+nAP47Npibob+V38mRW
	Q0olfTu5nKAVmWKZQvWGiWY=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jm3PT55c4z1T4HG;
	Fri, 11 Dec 2026 16:57:49 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 5C6F440579;
	Fri, 11 Dec 2026 16:59:02 +0800 (CST)
Received: from huawei.com (10.50.85.128) by kwepemk100014.china.huawei.com
 (7.202.194.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 16:59:01 +0800
From: Yue Haibing <yuehaibing@huawei.com>
To: <dsahern@kernel.org>, <idosch@nvidia.com>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <horms@kernel.org>, <tom@herbertland.com>
CC: <netdev@vger.kernel.org>, <yuehaibing@huawei.com>
Subject: [PATCH net-next] ip6_tunnel: validate encap before updating tunnel state
Date: Fri, 11 Dec 2026 17:23:54 +0800
Message-ID: <20261211092354.657467-1-yuehaibing@huawei.com>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk100014.china.huawei.com (7.202.194.62)

ip6_tnl_encap_setup() clears the tunnel's struct ip_tunnel_encap before
calling ip6_encap_hlen(). The latter fails for an unsupported or not yet
registered encapsulation type, so changelink() reports an error to user
space, but the live tunnel is left with its encapsulation cleared while
encap_hlen and hlen still describe the old encapsulation.

A failed changelink therefore silently disables encapsulation and leaves
the MTU/headroom computed from a stale encap_hlen, so traffic is sent
unencapsulated.

Validate the requested encapsulation first and only update the tunnel
state once it is known to be valid, matching ip_tunnel_encap_setup().
Mark the stores with WRITE_ONCE() as IPv4 does.

Fixes: 058214a4d1df ("ip6_tun: Add infrastructure for doing encapsulation")
Signed-off-by: Yue Haibing <yuehaibing@huawei.com>
---
 net/ipv6/ip6_tunnel.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
index d743904425f8..bbb21ab0e9fb 100644
--- a/net/ipv6/ip6_tunnel.c
+++ b/net/ipv6/ip6_tunnel.c
@@ -1839,19 +1839,17 @@ int ip6_tnl_encap_setup(struct ip6_tnl *t,
 {
 	int hlen;
 
-	memset(&t->encap, 0, sizeof(t->encap));
-
 	hlen = ip6_encap_hlen(ipencap);
 	if (hlen < 0)
 		return hlen;
 
-	t->encap.type = ipencap->type;
-	t->encap.sport = ipencap->sport;
-	t->encap.dport = ipencap->dport;
-	t->encap.flags = ipencap->flags;
-
-	t->encap_hlen = hlen;
-	t->hlen = t->encap_hlen + t->tun_hlen;
+	memset(&t->encap, 0, sizeof(t->encap));
+	WRITE_ONCE(t->encap.type, ipencap->type);
+	WRITE_ONCE(t->encap.sport, ipencap->sport);
+	WRITE_ONCE(t->encap.dport, ipencap->dport);
+	WRITE_ONCE(t->encap.flags, ipencap->flags);
+	WRITE_ONCE(t->encap_hlen, hlen);
+	WRITE_ONCE(t->hlen, hlen + t->tun_hlen);
 
 	return 0;
 }
-- 
2.34.1

