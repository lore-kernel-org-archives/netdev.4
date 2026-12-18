Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610143;
	b=1TnE05RrekHIsY4KYasHVR3IiARDlVRoLv8NilGWHWGH8T/wxlYfqsf434aKSD5PIZTE
	 kmC02/NozBV7oZuVyyM4WlBke3AXBUUf6ViZbtZ01LUwYdHdew6Vyzzqn72V7M9Qa4zPo
	 prenNAN1nLGYrNw6VCy1QyvuFnvBahXZXpjxRj5pVPXGOIPP/igUVWObqDMLDFsc+UIpr
	 jpYOs2PQTzQQ9QJq91pfZG9hSqkuF3EnTx8u7jaUynzchEiXUo3bnkQkKVIHgKg5MnhIK
	 OR0ZeiQa3iuKKf/dMaSKEPQ4+DXcUxfdFBsnlztopGukSwJ9r/K9HE5ksTVTVHaX1CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iQ+TKGs7bm3AOEhnAfy5b8was4ZGmhOr0xYSeyp1jCs=;
	b=SwHid5NzX0f1qCrHIFYtnjJB0b8akE1vyAeByrDRax2kD7IwJCjc36BSGFpKVbmyWjpH
	 jA42zsJHxI8SRqsJ3OCaN8IBYQ6uOcMVXn9qstlA+DmyJPe4bm2trqz5r1UnOfyQVQ0V5
	 6qLyKWlZFArsN+8KeLAgySIG/WWy7X4IdRVDM7CE3dlfSLp8u7ioTect6K7+NDHV+DFO1
	 ETeVgfFiiP5GInH1/ATFXw37gmk0I7aji2dfJtQFTl2IPFnL5EhLl7Yft0/O9GomNZvcm
	 12zobQrxrZV3oFPn32YGYCJlzqp+PD0iF8sxSqDswtozmxO1QOUBxsq5vBj4hlkX/6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oItVHC6R;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E77606A339
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E77606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oItVHC6R
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so17804715e9.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797610141; x=1798214941; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQ+TKGs7bm3AOEhnAfy5b8was4ZGmhOr0xYSeyp1jCs=;
        b=oItVHC6RaUOEas99tW1n3PD9344Id2My/Af3Gvkv/g0g/PzS4O/h0j2dUPZ7r1nfHE
         1T60oOb8PUEjpMd/SBqZ98Ls2k473thK1HckCLQxpsU1LT277EJYGklDMq492VlEUcDp
         18pISgMGKcqjZoqNFIlUPuJs7u2wgHKT8z4fbmbypJarGbQb4jiOCxd9FGOc8AyRjKrg
         sBaL/EzB8Y+Po2oaAR1LDU/q0rnhD6Ymk1K8m3cPssT/ADThdUNaa+e8EJbuHHnsJIRC
         Xe5/JdDsTNRG60PkAJ+yohGp7cZjn1U2Jch8fIJxLmp0OPXYZZZNxcDJTWYvDpzMexRx
         vnAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610141; x=1798214941;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQ+TKGs7bm3AOEhnAfy5b8was4ZGmhOr0xYSeyp1jCs=;
        b=oBdaJki52ifjCbH4W4QUBfJ3muxwiPViQ20laTGdWSzMvQrG7WNvqL95gsMSInt26P
         sWzYwthqSOTQrMAnSc6+cbwL/vpU/BBrNlukYMGOms1i+YiaWMj3OMZK0c0SVhK0CDdQ
         bOntFmA1j3ifFghWbguOFNop3LdmI/dOPK3qL0bQEwU7PiTX37zHWS/abINDTP3u9ocD
         qJLf1Zz7YILcGLc34L9n7UMWFb1PFwSymeDGTCoyAUppJs6NH20iGVx66bVxf9zhCDna
         /RNQ1qC/lwUW3o1Pp9CW8wyAB6Sj91HXI8Hlq8YwHMHTZQOamfqszihxexaA+H+jbVyF
         LhgQ==
X-Gm-Message-State: AB4q+uFRsRZSgJ9r5cEwKWSwtIEf/75ZqncrMHcUYZeCm+1KYl4NtQ4M
	TAq9pf/H/lgbXeN6eSYAz0ThchYZJun7jNJpTfL34ukV90znl04fhRTTWmIXhw==
X-Gm-Gg: AZFdTZfkyUxW2M5qaqlmQKI6Ov827tZS96wBG3llgkQ0Qab1WQ+1RMhkz11OPwvnUYy
	VLfGq5ri95WIS59Qzoh3HLButSlvkQwkAsw9645KavNSaJWdfHNmCOsopiOBqpi/dl4/KMA0A8T
	KPYmPgFV/kHuLhA69gC/25WAU6geK74P4/X6stvlI2AHDTGZLbPUBX1Wm3Q6fyB7s34ekz/t1HQ
	PelzJHSMzLDQLP60gJMeqaDvGXXgCDIncDQLLmxOAKB9/6HhrcNPC09yXqd0GMk8WKXCD4HmR2d
	Ib8qmz3pJAesqKlk1DKyS39AM1TQfDs09stn0djD8drUbWaiwpTBRNE1n6Kj74HcDJlBIJxvCTW
	xht14q8/NrGenJW7stzQG9URx3UvpB6AUKV/eNoNC9RGNfouJ3WUdc9S5rBFxu/n3DaB8V5d3j5
	IOLJaxQmWuJH+Wsp9WePh4ICWgVNyS2S/sm+tXL24Q6OiPryxULK8TjovoZxG8Iy1NTLM2MLfqJ
	UD4H8kUodpizTuaer8uyCSpBaHk/1A1wxLpk2gDxWWj5uLAU0g6GtV0F0nlGAlxm1VXvId+pfDN
	S1ZESARLhxr1Kia8FP8bG05Y4IdW02sp8hHm3ImMLxNIvtiNmSm0H0En7g==
X-Received: by 2002:a05:600c:474a:b0:4bd:8c55:bca6 with SMTP id 5b1f17b1804b1-4bd9df4b05fmr105067465e9.3.1797610141217;
        Fri, 18 Dec 2026 08:09:01 -0800 (PST)
Received: from ubuntu.home ([2a02:a03f:a75e:9a00:857c:16e9:3771:5b9f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm21885930f8f.53.2026.12.18.08.09.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:09:01 -0800 (PST)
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
Subject: [PATCH net v3 2/2] seg6: drop the packet if no outer source address is available
Date: Fri, 18 Dec 2026 17:08:50 +0100
Message-Id: <20261218160850.12793-3-justin.iurman@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218160850.12793-1-justin.iurman@gmail.com>
References: <20261218160850.12793-1-justin.iurman@gmail.com>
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
Signed-off-by: Justin Iurman <justin.iurman@gmail.com>
---
 net/ipv6/seg6_iptunnel.c | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/net/ipv6/seg6_iptunnel.c b/net/ipv6/seg6_iptunnel.c
index 3bc47c5614ff..b00e99c8457a 100644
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
 
@@ -340,7 +354,6 @@ static int seg6_do_srh_encap_red(struct sk_buff *skb,
 
 srcaddr:
 	isrh->nexthdr = proto;
-	set_tun_src(net, dev, &hdr->daddr, &hdr->saddr, route_tunsrc);
 
 #ifdef CONFIG_IPV6_SEG6_HMAC
 	if (unlikely(!skip_srh && sr_has_hmac(isrh))) {
-- 
2.34.1

