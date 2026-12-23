Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046388;
	b=BckHM/kD9yDTBXBkrmBLW8y9/HIrIXlINRhKVcqq41KHAl7rXVEh+loQuyZcJnAWNQJj
	 GA4z6gAnN4B6QcXdrdVd+7mhzGgRmyHKTH4VAFeub/rPJmcUKP2yDEvxwROl7gmnYCZrg
	 WEKREnoH8VTPlB2fOfijj7HhrnVbdcZ7v6wWUhkBBGDkPCs6lo4HfRJGakXEt4ZzPb57W
	 82nz1TDt/ObmnvvZ0WXY94LeYQvKDIX8wS2lv0kQtzL1staWk4uGzRTbU1g44Hgr1HgwM
	 auOBmdglM5K2+6xc+cXtzVo5Rw8Tj2dVpHX07333PsPWvVXyif9eZtIrD/qB+jxMAvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I/8QoxRh7IjS9xp4zl4pCRSHn/eOgZ6+0W1q9+T8ewk=;
	b=JqWY99yZ0IpsQ97YF1trURsMro5IqEjyk++j6jkz2Du4LyHGYhWPcpRhWGJwu4JP0u0G
	 945ElJwsqm0kQBAChUlsBIQPpHUslqRqtbQBpd0pJz7z5xH7a/f201LTbPU514uJbHyqi
	 17NQDxYb8Gu4gHfei8lJW1aqsdqA2j+fSFSS9HBde0xyotWYbe0tVURlqmHvg/UieRkW5
	 SveTXzaSAWIn62iiMACC0UeMJ8xgfdEK5fjzmcf0KzNou/dXYo3JyzkTjF7TVvSbwU5kj
	 l2vGRV+IgkvVmRbUdnEzzA9BK7EjaCHQZxhdnabgByiWtV6ea1J/E/WjLpkLl7aXNWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUPKvDwe;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50023606A33C
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50023606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUPKvDwe
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so20275305e9.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 09:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046387; x=1798651187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I/8QoxRh7IjS9xp4zl4pCRSHn/eOgZ6+0W1q9+T8ewk=;
        b=CUPKvDweHRhfGOpG8f6qEi9T0VfRl+1ZNtoJfOpDH3Tr9S3kDQRspi8sTh891a7LUT
         De1aV4iR5JojP+mQ50BFWPdzKpaT6SYbF8xnUyL+xD/TmqGZ/Iu7K3/0EOB7kvzrVvHP
         v7d+ZlWudEkZByOE9BhPYaUgKgalljwogmgc4SDPX34OZQBLVBxzHwVkUcK9wpWfnReD
         fffosT5VzE3nkSiwNzjKaOx41yL/MF1fH9yv8BVce0lSIANzUVrxHISWfo6EjFrU196W
         H7H+FabqfSjzYrsyHr7BpvDgvRyw0/Uy6Zy5/8PifAzW7601MtAX8f5Lm5ljj+MY2pp8
         F6mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046387; x=1798651187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I/8QoxRh7IjS9xp4zl4pCRSHn/eOgZ6+0W1q9+T8ewk=;
        b=mCCNC/ZGJhm4gopjJ0fMKeOSCDn/RpjBNgESCMC9S8BrSZD9GqQY3bHFoDTpWXqyer
         +6Vitpb/nXOUL1WzAQPE+7MNLDD8W0w4mWHacqNIZhvdeP2jHUvl4hpJEhYSZm0rjOrx
         w7RbLeS3OUYZjBpIhoxB+P/KMXlv+tLCtUUSzOiN2xFRZ9vIiU3o0+u2vSXb/KfnaMMq
         W9U0ea3bpAWiko5+dBpC+hj56ax20koUgS+OLZUnslaTYqCpSyrJxkkATHglZ/4Ew9fL
         pvcrPLpZ3F/gi3Nj/VzklwTVmJAaoxUoWm1m5AzoLhUO0seR70+QvbgDj/YaLLGNWS3h
         F1IQ==
X-Gm-Message-State: AB4q+uGM6M0ni1OBr2YozZ0ZwQDGhGtiex+8VsH4+ZcUtsXihoQ/sEew
	vjsgyJNS0358hFa5TINnfnMOrRaNQ/aiDl7XzOAGqXaaWBA8vSCaR7zzK73ddA==
X-Gm-Gg: AZFdTZey8dBTXqjJRn57m1dOdtyZuS4GfH8EWtedlKDvEP2poiMdz4PDgpF4qOkezOo
	VGfkDH17ug/nEtPt7FQet1shEjUbDho+Xuj8S9LbXmsqhZ0gYXOxBWUgTFethrhxrrWR5aY8omt
	MnuYAp4G80kxK5/Q3sWcLxhOBctQxLu58WREdk17qSgdVlsIiNbH68LiZywU+lR+X8kytEBIaW9
	NkvwYHCC2oLkWD/C2PYLSA+Sol9Ccc+vUtzcnf7nbPg4rg/knl+sRtN9XyAFvmlrhRdqbfY7EfY
	UoBAvnU0UO/f+DO4ffwpM2PPWyLujpPeWhYSO2/JBF5q9jSBCMlSeexxieytOQFjiHp8yMCb+DV
	BuZ7OT1JouKcPeIxHQF86awGUoQIZcVJDMUpy+vw583MCaH4KU8eh8tzWTZcU2Lhy/ijaVfzyq3
	C8mxWRMQ11H7xShsCx0F879dpo+qBkz+2K1l1aIE1DpRG1B8N80wQgeCozPRcaHg4dBuz4JikCt
	eQ0jHBdk9wP//pobDwY8smQPVdsbfVTex2QqY1pUTotYiAdFmnl6H/Cpn1XuzBHBxjtoDaDBGbS
	/Gm4vRJutRcH2KDD9u+z+OEeAHYaI8jUhAtbS9Avbr7D/A3JvRdjfKMM
X-Received: by 2002:a05:600c:4ed2:b0:4bd:acdd:b37e with SMTP id 5b1f17b1804b1-4bdcf8c6ademr113584695e9.35.1798046386715;
        Wed, 23 Dec 2026 09:19:46 -0800 (PST)
Received: from ubuntu.home ([2a02:a03f:a75e:9a00:698a:72fd:a24:cdd2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm356277315e9.14.2026.12.23.09.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:19:46 -0800 (PST)
From: Justin Iurman <justin.iurman@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrea.mayer@uniroma2.it,
	justin.iurman@gmail.com,
	liuhangbin@kylinos.cn
Subject: [PATCH net v4 2/2] seg6: drop the packet if no outer source address is available
Date: Wed, 23 Dec 2026 18:19:30 +0100
Message-Id: <20261223171930.7695-3-justin.iurman@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223171930.7695-1-justin.iurman@gmail.com>
References: <20261223171930.7695-1-justin.iurman@gmail.com>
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

When no tunnel source is configured, set_tun_src() ignores the return
value of ipv6_dev_get_saddr(). On failure, the source address of the
freshly pushed outer header is never written, so the packet is sent
with whatever stale bytes were in the skb headroom.

Select the source address before skb_cow_head() and skb_push(), and
return the error before pushing the outer headers. The lwtunnel and
seg6local callers then drop the packet, while the BPF callers
(bpf_lwt_push_encap() with BPF_LWT_ENCAP_SEG6, and bpf_lwt_seg6_action()
with End.B6.Encaps) return the error to the program.

As a result, a local sender now gets -EADDRNOTAVAIL from sendmsg() in
that case, where the send used to succeed.

Fixes: 6c8702c60b88 ("ipv6: sr: add support for SRH encapsulation and injection with lwtunnels")
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Andrea Mayer <andrea.mayer@uniroma2.it>
Signed-off-by: Justin Iurman <justin.iurman@gmail.com>
---
 net/ipv6/seg6_iptunnel.c | 35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/net/ipv6/seg6_iptunnel.c b/net/ipv6/seg6_iptunnel.c
index 76a0d8515d7b..f5002a26495f 100644
--- a/net/ipv6/seg6_iptunnel.c
+++ b/net/ipv6/seg6_iptunnel.c
@@ -107,12 +107,13 @@ static int nla_put_srh(struct sk_buff *skb, int attrtype,
 	return 0;
 }
 
-static void set_tun_src(struct net *net, struct net_device *dev,
-			struct in6_addr *daddr, struct in6_addr *saddr,
-			struct in6_addr *route_tunsrc)
+static int set_tun_src(struct net *net, struct net_device *dev,
+		       struct in6_addr *daddr, struct in6_addr *saddr,
+		       struct in6_addr *route_tunsrc)
 {
 	struct seg6_pernet_data *sdata = seg6_pernet(net);
 	struct in6_addr *tun_src;
+	int err = 0;
 
 	/* Priority order to select tunnel source address:
 	 *  1. per route source address (if configured)
@@ -128,12 +129,14 @@ static void set_tun_src(struct net *net, struct net_device *dev,
 		if (!ipv6_addr_any(tun_src)) {
 			memcpy(saddr, tun_src, sizeof(struct in6_addr));
 		} else {
-			ipv6_dev_get_saddr(net, dev, daddr,
-					   IPV6_PREFER_SRC_PUBLIC, saddr);
+			err = ipv6_dev_get_saddr(net, dev, daddr,
+						 IPV6_PREFER_SRC_PUBLIC, saddr);
 		}
 
 		rcu_read_unlock();
 	}
+
+	return err;
 }
 
 /* Compute flowlabel for outer IPv6 header */
@@ -164,8 +167,14 @@ static int __seg6_do_srh_encap(struct sk_buff *skb, struct ipv6_sr_hdr *osrh,
 	struct ipv6hdr *hdr, *inner_hdr;
 	struct ipv6_sr_hdr *isrh;
 	int hdrlen, tot_len, err;
+	struct in6_addr saddr;
 	__be32 flowlabel;
 
+	err = set_tun_src(net, dev, &osrh->segments[osrh->first_segment],
+			  &saddr, route_tunsrc);
+	if (unlikely(err))
+		return err;
+
 	hdrlen = (osrh->hdrlen + 1) << 3;
 	tot_len = hdrlen + sizeof(*hdr);
 
@@ -213,7 +222,7 @@ static int __seg6_do_srh_encap(struct sk_buff *skb, struct ipv6_sr_hdr *osrh,
 	isrh->nexthdr = proto;
 
 	hdr->daddr = isrh->segments[isrh->first_segment];
-	set_tun_src(net, dev, &hdr->daddr, &hdr->saddr, route_tunsrc);
+	hdr->saddr = saddr;
 
 #ifdef CONFIG_IPV6_SEG6_HMAC
 	if (sr_has_hmac(isrh)) {
@@ -251,12 +260,18 @@ static int seg6_do_srh_encap_red(struct sk_buff *skb,
 	int hdrlen = ipv6_optlen(osrh);
 	int red_tlv_offset, tlv_offset;
 	struct ipv6_sr_hdr *isrh;
+	struct in6_addr saddr;
 	bool skip_srh = false;
 	__be32 flowlabel;
 	int tot_len, err;
 	int red_hdrlen;
 	int tlvs_len;
 
+	err = set_tun_src(net, dev, &osrh->segments[first_seg], &saddr,
+			  route_tunsrc);
+	if (unlikely(err))
+		return err;
+
 	if (first_seg > 0) {
 		red_hdrlen = hdrlen - sizeof(struct in6_addr);
 	} else {
@@ -300,11 +315,10 @@ static int seg6_do_srh_encap_red(struct sk_buff *skb,
 	 * always comes in the pushed IPv6 header.
 	 */
 	hdr->daddr = osrh->segments[first_seg];
+	hdr->saddr = saddr;
 
 	if (skip_srh) {
 		hdr->nexthdr = proto;
-
-		set_tun_src(net, dev, &hdr->daddr, &hdr->saddr, route_tunsrc);
 		goto out;
 	}
 
@@ -319,7 +333,7 @@ static int seg6_do_srh_encap_red(struct sk_buff *skb,
 		 * other info.
 		 */
 		memcpy(isrh, osrh, hdrlen);
-		goto srcaddr;
+		goto set_nexthdr;
 	}
 
 	tlv_offset = sizeof(*osrh) + (first_seg + 1) * sizeof(struct in6_addr);
@@ -338,9 +352,8 @@ static int seg6_do_srh_encap_red(struct sk_buff *skb,
 	--isrh->first_segment;
 	isrh->hdrlen -= 2;
 
-srcaddr:
+set_nexthdr:
 	isrh->nexthdr = proto;
-	set_tun_src(net, dev, &hdr->daddr, &hdr->saddr, route_tunsrc);
 
 #ifdef CONFIG_IPV6_SEG6_HMAC
 	if (unlikely(!skip_srh && sr_has_hmac(isrh))) {
-- 
2.34.1

