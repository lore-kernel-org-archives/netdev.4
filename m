Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970015;
	b=FZ2oajU6m2nrLJQZG7LUCnBK4ELNrbtXgtkuU8C+MaUehlIA4CseAZ5zqrb0Ij1RbHbr
	 hSPlF/2Rwc63dhmNzB8Ol5NVgHYjM8sCPV1eRVQvzxkMSts5/H3Sbb+V+fDsXVwK/oB/m
	 6zJPAG+pghy4/yrfKlZEsD0cDjyi7d+WkZUOECxAJvknuYEmSyqeuM/yeTaDdPgK9Fict
	 0kSrascD5HF5vARESPOoBdQ4qBEfgoDbzc9c8CYBsQPEruIUFTzAqvY8+W8Ukj0eii9zk
	 +Mx+ZIZs0N7VdH3d4yCcl67VGbiNwFEh5+vDGeynp4Vjia2HPHxyZ/y55grRjVpmkrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=P8kCcMKnT35tkO46GdV9FV9oghnuxNpzx/NDxygKods=;
	b=e/q/Br1g/IAXrFVC2bmw6ItVSiwCzzqe+AKsRC6tunjPFEZP59jTE6WxW2tFrgp5fnkk
	 suFkS9yBXTceUqXZE34uMI8ZJAhlpRkwsOJfDcq6NcUHVDUZrmZ/wHFJRaVJUc2b/A1Hj
	 fSiYN2o4TrV1AJ4lJu+2X/V75AIIRc9eyAfIAVN/S+iPnUo3YgUl4wtYjjwmuW+oUZ0aE
	 voPjCsgOD2X57NDnfG3oTcw64SU1xmNiLxjwtj1y71NYu13CexniIiofFV+Yy7n9soBBa
	 uGQ5U8chN9bwBhM00ZyXNK5QIt0zNpFXQ2vfw9Z9XINkXF/sz0FxxDdEDG1y/GvhVOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i+gxPeYj;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52906606A329
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 16:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52906606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i+gxPeYj
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93cb7f9bb86so1800444285a.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 08:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795970014; x=1796574814; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P8kCcMKnT35tkO46GdV9FV9oghnuxNpzx/NDxygKods=;
        b=i+gxPeYjt+jRnk9Ebm2XJeXLielzACc88RuBoZDPtRZD6JR3tVSvWFzfct4cnIUChd
         CIMjNWvnq69fDtNfYc4JYe2YziNFf8qDaIfFbGihyk7FqaF3rPfP2qHagx6g8E1XKzcn
         Xo7jq/XwOjVEo3Afs2AYmsOUHP9vx8JDPON+vPWHBtUlUP19bmzPwPI5pBEpHsueupXK
         84zbLJd/+EX0RKozt9ue8Gq1RXGfEnD9gdCf6flDrYwsRJVU9g5Z/ltOIkR7NAP+sujV
         NVOmPd+og5kldgbebIKyZg9Y7oulpJDARFbX1wQPLQE2H/GSg6YpoK+2BHERh+ufyk9w
         cnHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970014; x=1796574814;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P8kCcMKnT35tkO46GdV9FV9oghnuxNpzx/NDxygKods=;
        b=TUd61zCtIYDPMXIPSta8803yWNBt64rJLZTbkZ/HlSBAGkUjKXGkdDIqTS+BhHd0SH
         S5C6XExTDYBT67azfByROz5sGzXi9xDIrp/XNdwFBeiCRF3tK1PgL41T943AjJBqglES
         FjR5qDefpVpE+CUPHSADF1ysv/tpvFYYHzaNjTNBj2ijxqejQGjZ7EJ+7e7PRmDdL1Xh
         b/UEVSkvWs1O3phLOjQ5ex7Y+Fg6PrPM1ZB0mJEwUo/ulBT+GsVIGeKKch9LKX0lb8G9
         TRt0TpbmALur5DvUc6Pe329ulk/evhyiXR+LGZWXJLPo2ixFYHt1/GNyFHmvrQLK3KnL
         7bmw==
X-Gm-Message-State: APuU4Z/UhSPtRX3KGXWtznFlqZupVPZ1lKe+fD/yy67pyWz6uXJSKQWi
	BnzfVx6h9gzoXH6yqE1xhtxArlGHFpQx9VZ3zRgkqdaf4VMvpYi+Vzun1fWAU1NtJ0sKgCQssnd
	dW49VgLZwWDV91I39zOhPK2Ve7OHUvDp3/Stkbo2QR55WrBTRNA3KndoTZq/759DwN1M+X05Jyn
	9eokNe68hE1lj3E15OAewhAqH+j3UvKs5UktJitqZshw==
X-Received: from qknox7.prod.google.com ([2002:a05:620a:8287:b0:93e:50ce:7aa9])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:3944:b0:93b:d7a0:d9e6
 with SMTP id af79cd13be357-949baa10f98mr5579792785a.64.1795970013931; Sun, 29
 Nov 2026 08:33:33 -0800 (PST)
Date: Sun, 29 Nov 2026 11:30:37 -0500
In-Reply-To: <20261129163327.893403-1-willemb@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261129163327.893403-1-willemb@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129163327.893403-3-willemb@google.com>
Subject: [PATCH net-next v2 2/5] net: remove header_ops->validate and dev_validate_header()
From: Willem de Bruijn <willemb@google.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, elder@kernel.org, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"

header_ops->validate was added in commit 2793a23aacbd ("net: validate
variable length ll headers") for AX.25, its only implementation. AX.25
was removed in commit dd8d4bc28ad7 ("net: remove ax25 and amateur radio
(hamradio) subsystem"), and the CAP_SYS_RAWIO bypass in
dev_validate_header() was removed in commit 3b9a324e646d ("net: remove
CAP_SYS_RAWIO zero-padding in dev_validate_header").

With both gone, dev_validate_header() only checks
len >= dev->hard_header_len. Remove header_ops->validate and
dev_validate_header(), and replace the only callers in af_packet with
direct checks against READ_ONCE(dev->hard_header_len).

Signed-off-by: Willem de Bruijn <willemb@google.com>
---
 include/linux/netdevice.h | 16 ----------------
 net/packet/af_packet.c    |  6 +++---
 2 files changed, 3 insertions(+), 19 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 694b6d29f680..930899a7a577 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -326,7 +326,6 @@ struct header_ops {
 	void	(*cache_update)(struct hh_cache *hh,
 				const struct net_device *dev,
 				const unsigned char *haddr);
-	bool	(*validate)(const char *ll_header, unsigned int len);
 	__be16	(*parse_protocol)(const struct sk_buff *skb);
 };
 
@@ -3587,21 +3586,6 @@ static inline __be16 dev_parse_header_protocol(const struct sk_buff *skb)
 	return dev->header_ops->parse_protocol(skb);
 }
 
-/* ll_header must have at least hard_header_len allocated */
-static inline bool dev_validate_header(const struct net_device *dev,
-				       char *ll_header, int len)
-{
-	if (likely(len >= dev->hard_header_len))
-		return true;
-	if (len < dev->min_header_len)
-		return false;
-
-	if (dev->header_ops && dev->header_ops->validate)
-		return dev->header_ops->validate(ll_header, len);
-
-	return false;
-}
-
 static inline bool dev_has_header(const struct net_device *dev)
 {
 	return dev->header_ops && dev->header_ops->create;
diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index 037b4e55ca3d..0ea3036bee24 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -2080,7 +2080,7 @@ static int packet_sendmsg_spkt(struct socket *sock, struct msghdr *msg,
 		goto retry;
 	}
 
-	if (!dev_validate_header(dev, skb->data, len) || !skb->len) {
+	if (len < READ_ONCE(dev->hard_header_len) || !skb->len) {
 		err = -EINVAL;
 		goto out_unlock;
 	}
@@ -2664,7 +2664,7 @@ static int tpacket_fill_skb(struct packet_sock *po, struct sk_buff *skb,
 		err = skb_store_bits(skb, 0, data, hdrlen);
 		if (unlikely(err))
 			return err;
-		if (!dev_validate_header(dev, skb->data, hdrlen))
+		if (hdrlen < READ_ONCE(dev->hard_header_len))
 			return -EINVAL;
 
 		data += hdrlen;
@@ -3136,7 +3136,7 @@ static int packet_snd(struct socket *sock, struct msghdr *msg, size_t len)
 		goto out_free;
 
 	if ((sock->type == SOCK_RAW &&
-	     !dev_validate_header(dev, skb->data, len)) || !skb->len) {
+	     len < READ_ONCE(dev->hard_header_len)) || !skb->len) {
 		err = -EINVAL;
 		goto out_free;
 	}
-- 
2.56.1.839.g22a8290db9-goog

