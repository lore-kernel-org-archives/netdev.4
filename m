Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083662;
	b=UhTT4eUPTUKFJrPTaRcTKR4tV82n7Ccm+vgeFUM00UCEpnzypvkmudDNsaoZZCIAlaO3
	 u0UTH8KqIL6VHpXaZqfok34SSqPLhLvFlGfX6VIQ9AjzO2jS6ZXvJ4KTqfyik37rXEqHw
	 FbnqVB4+9f9R6fifu9NLYH4yxN3fpXS+LkE2aZHBGxUToIkKmynI/WSGyiNEbitfT8C8b
	 NQ3vCkInS3gVWVNjZBYfi13sPwN6yaTEtiJlv2fehtlrFkHFh1m4S7OkhQAtkBarztC9X
	 cVLRKw1OlVC5Sja+6zWmq1JkTu2rP5H3vj9BP6O3wrLrg5sTyfhtS4aCVgc7LARziJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iNDpb826/qf40TvtUQhPL0vwM+9Zht9SZx3PQdFbDWQ=;
	b=vxn6YBE6EgNceQqxnD+Ks+0wDjQ+wQ8btodIcEKAFdii+qWUBPJAzkqAiPfp+AIhNl+l
	 bquTEUDlCalQbfqu1q+G604Fp8+HnDSJnok90bYyIhdKtFpZCqp+aj4TcuOHZfpWV6wCg
	 5rqbZmvX/nMphRdRj5Agi8/S1kT3Dt7es88gw7DZGC9DWg3c0k/WhlLQ4yiA2+kvhMu9e
	 hlNM/aLk645fzVVlFAKDRmjavxvVw5PMdaq+mUqBCNgU5mTfk1AT2Uij9c4k6ovzFoUOx
	 bzF5KhfJLiNDc08BwgZUCSDLYrMiK8iCMOz8wR9geab2/IZZuKFNfMdEcU8n8Y3B2Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9sSxPWt;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7052606A335
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 13:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7052606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9sSxPWt
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso19159935e9.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 05:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797083660; x=1797688460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iNDpb826/qf40TvtUQhPL0vwM+9Zht9SZx3PQdFbDWQ=;
        b=U9sSxPWtsXZO/2zisjP2VcokPdlLjsIrfPOqFCVYF2qa1gZU97+Z0ad2bHRLFRc3l2
         efNMgAH7X9hpaPQJyGaGEmFweQC5G4tfFFgl/qlMttmw/SL4PfIoNDj+53V1w0R5zLoi
         zRZNEHur6403pzjBC8mI3waLgqK8WthwpOl2DeYYEsPdo1Y94xOXf4ATneaCohxYObcG
         686dun1rSs6ayX8qBbe9ZfLcHldIe/ro/Ryp4neBISVZkxGy5vF7G30+IPjdyZAyqe5N
         89pz/1u7Ga43D920Pd+5t0mAoBnqcakXsbrJ8z014JJrI3IhiR0QIk2peCmDbs9JqWpE
         uwKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797083660; x=1797688460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iNDpb826/qf40TvtUQhPL0vwM+9Zht9SZx3PQdFbDWQ=;
        b=0cbKAr/kSj/8D5mjQqsVjg21UytcttOSiKiR1xNlKH09yhhKYyZsoNeHtBmtSa8rtj
         soxSqjs1bEFN91zIUAS+omgdRefGlmBYVKJUMBCXb3nJ+eik4vKq2UubDFAf1OGfLXaC
         rD0ahXMrVzcNRHZuaIqD+CCEuUZkva5yPJDhEmvOwVNKQaaNk070rcaLLuZwJEDqK2Yh
         trGXYAAHSiUveYihWYmcsqYkDDyHLwxz+xZU4uO/70ZcIih0PqRepW0lKoy8JK53sDsO
         oi4YmX3ADadei77plZc9/HXH/OLcddJbO7Rlk53IljJaUpfoxhbtRdjNMLcnt9LSBefK
         jLUw==
X-Gm-Message-State: APuU4Z+Dh6bL3UH/uiP096oFNEhRnuS0YaBDk/HYVdqqHlYKKbYqusoM
	8oLINtbxJbL+rg4Jz2eEpO84rO141Xz3N737WxWd5vDy7VxwcNfujbnj3L5o1Ltw
X-Gm-Gg: AZFdTZdjxG/FkHW7lsiURMuJmOm+2E6y2rLWisDHsZn5abDIjMQquuWcQVo0g/tJ3Uu
	6vYewWSl5sT2m28auG/3jdv9iUXjhhZQnXg8Y0nyqjkvAbY3PHj208iOgaLNzUNLDKYcXWzhY58
	bpFsG95tZYDlwylZJuAB1hKe8RN8duCjaCx7ppADcy2HuSePdAjXTTkmUtY3B9LztzIfBtbostM
	LnFOV3RCndSqZckO814y4c4IkToP3HwHO3CAu0fgrvNMRpThPciiO/jpA/MJpE52ok7oAR2nebu
	c3JnISDUoezqfK025aO9rkdGNihzqre1VlcjWbiNHIShHjaRfl2cfBdP5KD6rWfkxkFEoiQoX+e
	DWufWtFWacw/whxR5VpMF4qRh6xVpsGZiaUYRQ9hfKHAYC8aAxo1KfbWZrlv+bsly4qr5f4TJMY
	0BgbiYBLb8Ewf4+k86yGj1SHocAOtw0ESV2kREMUGq8zB4eWfhH/qVxqrjx1stULgMsice12Ro3
	jQIn75cV+UAgHgX8sqFHzhSJvZKYE5DMMbrd7DuTN8Rkr48tE3/XM7zRqH8PyKAnKqvoIeeXSKh
	+zxDT8LG+vARD42uDcuCM1bOR5w+CXQ9flaa
X-Received: by 2002:a05:600c:1c08:b0:4bb:69b2:d3df with SMTP id 5b1f17b1804b1-4bc3689f5c5mr27324325e9.25.1797083659959;
        Sat, 12 Dec 2026 05:54:19 -0800 (PST)
Received: from ubuntu.home ([2a02:a03f:a75e:9a00:55a6:84c7:14c1:2068])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm100643295e9.11.2026.12.12.05.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:54:19 -0800 (PST)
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
Subject: [PATCH net v2 2/2] seg6: drop the packet if no outer source address is available
Date: Sat, 12 Dec 2026 14:53:54 +0100
Message-Id: <20261212135354.6310-3-justin.iurman@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212135354.6310-1-justin.iurman@gmail.com>
References: <20261212135354.6310-1-justin.iurman@gmail.com>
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
return the error before touching the skb. The lwtunnel and seg6local
callers then drop the packet. The BPF callers (bpf_lwt_push_encap() with
BPF_LWT_ENCAP_SEG6, and bpf_lwt_seg6_action() with End.B6.Encaps) do
not drop it but return the error to the program, which is why the skb
must be left untouched on failure.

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

