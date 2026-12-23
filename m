Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028050;
	b=IFqVcpXX1a2aFFoeag/0OxWCzPyBjYdBTGlDlGs+5YrXOn8WWltyY088q4JLVB88rYLw
	 RiUTmKmFi6EiYMUgbmJNu+m8HKiN83Rn1ZQb/MPyx0aJ17oNe5FGphsrtQVPyoYcogjj0
	 dDAkvcQSbG2CWFW92CFE3uAfh94wwzbf12BOk1M/XCkRe+jNdngfx/wTMwDe6VLNa2ieP
	 z2ST161eb5PIWenHoXdr8w+hK7SJYKPzCmQGB3ZUcx8drQwbRZ+ofeERB0gy0juRYw2FK
	 KeZ0XOS7XSqGTJfaj8dKQ61tK7ckrRcfXyZcZllcep4ta+eAx843FfhtwOgsVbG/M2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KEnVhlMhRr93qdW+Fjdj6OX1klf+oGqufstpPct76t8=;
	b=zV2MoWVkgkpJ8vI7kZpUwrpgH63OHBzZm9Ac3iBiS8ikZOsDNZM8KxkWnu0Hfyoj8fF+
	 /1crdwoBoS+273+lGTMwmle0Tu1L8ZzYynS5qeFvkpePyAcNIrCSMCVjwcMsT/lT/1ltt
	 l0XipAcoxlgs/sAQBvmWJ7W6t5W1W7DZuhT7XnBPasV7dakXqapp5yJl/EgFzjV1821PQ
	 wguhIZM5qrzpKt0fQiVgFik9u8vrCqJKQYBVZ6CGihJv/MwaW5F+o+PuXPcUjRYKqvk38
	 13ILQ3QmlFnZCzOBmiIVrz53DA3Fjuj8vsLfPcVfFyNh8cOxqXNI3H/0S2B+1HIAxXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b="t/9n7sB3";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E6B606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09E6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=t/9n7sB3
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab58f2d41so4078207eec.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 04:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1798028049; x=1798632849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KEnVhlMhRr93qdW+Fjdj6OX1klf+oGqufstpPct76t8=;
        b=t/9n7sB3QSQjOORa3Azw1fqrggDWVaJeQIl+CTDRts4ZMObkzH14VzYRO3T0Vh+dIe
         xpJ0xdv13uuhFE9QfIPvpiAHMzriiGTrrFt1y9fKHiYWydOVAK8rbP44LW68/G7pfLw9
         NkBPjf1ootfGEYrbf21CSR1Tlzfg2Eal4BIXquaMz9H5wuJVITvLEZ3RzngC6KKUOzxC
         8PgkW+PhNFIvNvkr2DJX04EtoXhrZk8zwaJfwaPClGUTskr698pg+nrNdh7O8fB8dvUf
         TTBvcbWLcFe9C5SUcGuzkWa9EEuwNhxVAGJL3D4yrwcWoNZql06YIC/mSTRVU4WiXIwM
         cOHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028049; x=1798632849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KEnVhlMhRr93qdW+Fjdj6OX1klf+oGqufstpPct76t8=;
        b=1PlVXYd6xk41KgPFonHOVxBGYw3Z7VtocXVknckZsWNi4L5kOAls8JRUzVbXHxfdhY
         KjycbQFTa/yjI8JooCOvF5Zs98ybHGAby0+BTufJmNsz29jwA2ga5GYqE4lOpeyhEU1U
         L7MdeKKO4pZB8Nn66XRv4YiplBfuTtQWWFPgRkg/hq5Mm5sVnuoT421RA5gQrJZSq9t6
         IsIGX89G7XKTIVC/JXlq+VY3E+I2m0MUvkhLrNlPPKnCtenUil+Q6zB4Rtdi1Fly5IxG
         5e5bIbDr4Kj9WqRNEAr3s1dNmHF7gdVsmWb86u0cQ7V7Sx9BE4ciB+bebGCiFPEreRw4
         Hucw==
X-Gm-Message-State: AB4q+uEsi6fhSl9Aa8F/x7ewC4W7469YXeEA1cB7GUl6IWprz8sQT/TE
	wIN7692CIS1CsGQvpcBsnc7CFY4BUnUkLVWzRNEJXHOOV1p2w0EKvXVJFMdwxR10diY4zrmqxNi
	ih+xr6Q==
X-Gm-Gg: AZFdTZdBin2pi2I0Q//dmCwujowGoboKLl9u8mS6A4aq5/dofd7ljg8Gjokefib2NZg
	eCHCxMv/WagxsC3JrcvJEveuZ3G7xxH7iJqr5/XZyhOXe+Ga+1dIq5hdhdmR+rzWhTGbvJaZOKl
	Z8m+mhQGuTJAxLH1uLVQG6fgQn094yUQZWpqnTjqImSfZcxATG5BYrlOcoRzpJugPYZ8rEdB4t2
	mlY/QFFp05/zGFv5Fa0QtZb5TxLWUobZ8jKysGtEKffAfL3DkEjlIZW/9SXQGRhIVzrisXAUhIQ
	WDlwnGAOd1MMOVRpBbDXAdTFOM8qzkKKaqmVS9pxI288Nve5AG3qnBorKWTD5cK8isAl+otzun+
	5GN1TMZW9YiZnYtpWxaJqbiJhrLX7+VORoUC9yNpuE3vJ/RqzFTvj4Vcg/13jzvca7YVIUsQapB
	RZ+bVdVybCU6EFpMlS+FBIg+YRfPnGu/ajrujhpzTeiwwTDjJlKeyE8XXr2i8nzTS2Fn6WhYD1x
	CTCX8ELq5KeXiew71KVGdtQ15RtMgj/n83EJNx/KslLuBbbevZol1hlB2ulIVvJE0x9j5rkUFco
	CQMRQLkDDYk7oRdOIGutXGtPOxdnGJYNFg17UAS2urgEuqhXlF0MX/R/SQg=
X-Received: by 2002:a05:693c:2211:10b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-38b2790ab01mr5128236eec.20.1798028048954;
        Wed, 23 Dec 2026 04:14:08 -0800 (PST)
Received: from enjou-Legion-Y7000P-2019 ([155.94.157.51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm6419950eec.16.2026.12.23.04.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:14:08 -0800 (PST)
From: Ren Wei <weir@nebusec.ai>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	code@timstallard.me.uk,
	vega@nebusec.ai,
	zzyy19904204639@163.com,
	weir@nebusec.ai
Subject: [PATCH net 1/1] ipv6: icmp: set selectors before preferred source lookup
Date: Wed, 23 Dec 2026 20:13:57 +0800
Message-ID: <3399b09dad4771fa705c6b8488e78dfe7bcfb990.1797827831.git.zzyy19904204639@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797827831.git.zzyy19904204639@163.com>
References: <cover.1797827831.git.zzyy19904204639@163.com>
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

From: Darong Lu <zzyy19904204639@163.com>

To: dsahern@kernel.org
Cc: idosch@nvidia.com,
    davem@davemloft.net,
    edumazet@kernel.org,
    kuba@kernel.org,
    pabeni@redhat.com,
    horms@kernel.org,
    netdev@vger.kernel.org,
    linux-kernel@vger.kernel.org

icmp6_send() probes for a route preferred source before it has populated
the flow with the reply mark, output interface, UID, flow label, ICMP type,
and ICMP code. In an L3 master setup this can inspect the wrong routing
table and then pin an ingress-domain source in fl6.saddr. The later lookup
cannot replace that explicit address, so ICMPv6 errors can be sent with a
source from the wrong routing domain.

Populate all routing selectors before probing for a preferred source. Compute
the multipath hash from the original skb before source fallback, and mark it
valid even when it is zero. This prevents fib6_select_path() from recomputing
a zero skb hash using saddr=:: during the probe and reusing that different
hash after source fallback. Both lookups therefore use the original skb hash,
including its zero-hash ECMP bucket. Other callers retain the existing
zero-hash recalculation behavior.

Fixes: b93cfb9cd3af ("net: icmp6: do not select saddr from iif when route has prefsrc set")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Darong Lu <zzyy19904204639@163.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
---
 include/net/flow.h |  1 +
 net/ipv6/icmp.c    | 33 ++++++++++++++++++---------------
 net/ipv6/route.c   |  8 +++++---
 3 files changed, 24 insertions(+), 18 deletions(-)

diff --git a/include/net/flow.h b/include/net/flow.h
index ae9481c40063..2178c4ba7d38 100644
--- a/include/net/flow.h
+++ b/include/net/flow.h
@@ -41,6 +41,7 @@ struct flowi_common {
 #define FLOWI_FLAG_KNOWN_NH		0x02
 #define FLOWI_FLAG_L3MDEV_OIF		0x04
 #define FLOWI_FLAG_ANY_SPORT		0x08
+#define FLOWI_FLAG_MP_HASH_VALID	0x10
 	__u32	flowic_secid;
 	kuid_t  flowic_uid;
 	__u32		flowic_multipath_hash;
diff --git a/net/ipv6/icmp.c b/net/ipv6/icmp.c
index 9fe95a4774fc..2dbe44d8cf0a 100644
--- a/net/ipv6/icmp.c
+++ b/net/ipv6/icmp.c
@@ -752,6 +752,24 @@ void icmp6_send(struct sk_buff *skb, u8 type, u8 code, __u32 info,
 	memset(&fl6, 0, sizeof(fl6));
 	fl6.flowi6_proto = IPPROTO_ICMPV6;
 	fl6.daddr = hdr->saddr;
+	/* Set routing selectors before looking up a preferred source. */
+	np = inet6_sk(sk);
+	fl6.flowlabel = ip6_make_flowinfo(np->tclass, fl6.flowlabel);
+	fl6.flowi6_mark = mark;
+	fl6.flowi6_oif = iif;
+	fl6.flowi6_uid = sock_net_uid(net, NULL);
+	fl6.fl6_icmp_type = type;
+	fl6.fl6_icmp_code = code;
+
+	if (!fl6.flowi6_oif && ipv6_addr_is_multicast(&fl6.daddr))
+		fl6.flowi6_oif = READ_ONCE(np->mcast_oif);
+	else if (!fl6.flowi6_oif)
+		fl6.flowi6_oif = READ_ONCE(np->ucast_oif);
+	/* Keep the preferred-source probe on the same ECMP path
+	 * as the final lookup.
+	 */
+	fl6.mp_hash = rt6_multipath_hash(net, &fl6, skb, NULL);
+	fl6.flowi6_flags |= FLOWI_FLAG_MP_HASH_VALID;
 	if (force_saddr)
 		saddr = force_saddr;
 	if (saddr) {
@@ -768,16 +786,8 @@ void icmp6_send(struct sk_buff *skb, u8 type, u8 code, __u32 info,
 			dev_put(in_netdev);
 		}
 	}
-	fl6.flowi6_mark = mark;
-	fl6.flowi6_oif = iif;
-	fl6.fl6_icmp_type = type;
-	fl6.fl6_icmp_code = code;
-	fl6.flowi6_uid = sock_net_uid(net, NULL);
-	fl6.mp_hash = rt6_multipath_hash(net, &fl6, skb, NULL);
 	security_skb_classify_flow(skb, flowi6_to_flowi_common(&fl6));
 
-	np = inet6_sk(sk);
-
 	/* Don't send parts of a decrypted skb onto the network, see
 	 * __icmp_send(): no error about a received skb. Before the rate
 	 * limit, so that such an error costs no credit. The check of a
@@ -797,15 +807,8 @@ void icmp6_send(struct sk_buff *skb, u8 type, u8 code, __u32 info,
 	tmp_hdr.icmp6_code = code;
 	tmp_hdr.icmp6_cksum = 0;
 	tmp_hdr.icmp6_pointer = htonl(info);
-
-	if (!fl6.flowi6_oif && ipv6_addr_is_multicast(&fl6.daddr))
-		fl6.flowi6_oif = READ_ONCE(np->mcast_oif);
-	else if (!fl6.flowi6_oif)
-		fl6.flowi6_oif = READ_ONCE(np->ucast_oif);
-
 	ipcm6_init_sk(&ipc6, sk);
 	ipc6.sockc.mark = mark;
-	fl6.flowlabel = ip6_make_flowinfo(ipc6.tclass, fl6.flowlabel);
 
 	dst = icmpv6_route_lookup(net, skb, sk, &fl6);
 	if (IS_ERR(dst))
diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 824f73ef4525..5eb078146cb9 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -475,10 +475,12 @@ void fib6_select_path(const struct net *net, struct fib6_result *res,
 	if (skb)
 		IP6CB(skb)->flags |= IP6SKB_MULTIPATH;
 
-	/* We might have already computed the hash for ICMPv6 errors. In such
-	 * case it will always be non-zero. Otherwise now is the time to do it.
+	/* We might have already computed the hash for ICMPv6 errors. In that
+	 * case FLOWI_FLAG_MP_HASH_VALID is set, even if the hash is zero.
+	 * Otherwise now is the time to do it.
 	 */
-	if (!fl6->mp_hash &&
+	if (!(fl6->flowi6_flags & FLOWI_FLAG_MP_HASH_VALID) &&
+	    !fl6->mp_hash &&
 	    (!match->nh || nexthop_is_multipath(match->nh)))
 		fl6->mp_hash = rt6_multipath_hash(net, fl6, skb, NULL);
 
-- 
2.53.0

