Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562468;
	b=aVhFUKA7yyEZPw1bX03qc1hT/MivAIVr2DfY2AxIQnMSIUZMnajjDo4sXtfZ4e7Ahb4/
	 jcGxmQChyLUIVNcYWFZxrk+j+QVAGBLEFZZjom0ceH42MgbcWeKMrTJ21XaYM+LrVtdPO
	 ujT8IdAdDXdjwCOnTolS+H4kmghCjCdSySaDnxSpqbQApaS7ot0Z0n3cXWaD4ZVbKMCRa
	 qlaXaiMOgKgpx8rYcWMO1CbbkAEHizhX5m+ua3cOJAw8GbgFUJa3dHB03rq//3BMHmeU6
	 VMANKhFtvn61wdxU8od8C8pBaQjWml5oT3jlPB2l3XX9lSld4EqmMfiPzUnbvDJpVvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=7Stg4vvOX3DaxvOYd0KMryWKFmqaTeprpRiQi8Ba08g=;
	b=ydZ0RrIHfGSmIUcLZLy+mlUSZhHO1bXU2R0+BJ4qUX+DT3pPK1DOPoBwc/xXIZ/q3NCv
	 9qXc0yK8DzRuPZ3sVC4+6eZ7Ets0Khu4j9SgKFp8fQf2oAy0g9upFae2lQgOD+iuOe/Tq
	 W1pzXXOJWR/lR7k58dr5Vvz/QqAXj/KtiaRnELzqZ0QEbM8QZ6dHZtVgyK/f95Lx1DsbK
	 iekIbuqw9Wsfj91qnQp3Nqz3vC5Bj5bMSrGXipSopoq5xQGwjrEDqTkjLRzMiEYG5cutn
	 JhflqVgfrID9LjRgo547gkn/vRqWIvDeVZZSAqvEu9pivLtYiShbHf84zXtWYKNFK9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EuPTKwaI;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133BD606A689
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 16:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 133BD606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EuPTKwaI
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-91256a7b7b3so75780706d6.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 08:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798562467; x=1799167267; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Stg4vvOX3DaxvOYd0KMryWKFmqaTeprpRiQi8Ba08g=;
        b=EuPTKwaITf/9V3haZ+Q96JDR2weZep9r6/5hosKzPWM9h9l0GkUPUun3z8Phk6dVIV
         /3Lyn8KAVs7uWKryv7vMlS3TA3vKO5HXBSHjiLNoR2XPhKzc+gEfrdEwOq5dcatpnfH9
         IaeNihYOzzGS6Fbv9qVvfo2D0uGVXet4KcgzzPifSgfJvY7nfPXvberc+mM5x2kDfePG
         pgoCQL8gy/tjEop1Op+ooOqSf98sMxYLEUB9ZjxBQN6vsg+kSo7CTMOvKaDr9FSUOdo4
         +8F0/6hXzWAAlYUUAd9K+k6MTyOpg+8c9dnnYp88nMd204lttxO/w+MRiHB9tmc6Izaj
         5DVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562467; x=1799167267;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Stg4vvOX3DaxvOYd0KMryWKFmqaTeprpRiQi8Ba08g=;
        b=HOU4sjwPqlBeBMlnRS9wi5Igp8VQf8uTpxtwjdF2KqQxpWK27396kB2XXJBpbCRDhQ
         quPzmw9VzUEHx2xdKAzWx6e+9L9I739Rxui6sIadaJj1snNPEyh7GgDRYP6QHW66yfL1
         B67RdzeER2m041thtMzHGWLMEdZ9II85BGRB6KwOxTAc5pWuRk50S7ByebuWb80CHZuy
         H4biXwI0MdlrX1o6ifCPf8Xq4GCDx4v693XXqrART4/oqwA9FujbkhQXapTG54JePAQx
         6K2be2eOZcj5tLe8PGeyofBazTjJ7GyW2Hvohx9tYuDtHLFhRYqDDTwiBp0Ufn8T1Ggz
         V1NQ==
X-Gm-Message-State: AB4q+uHxq2/XD9LtwNs6hvZEcVrhm3PjCyLiKF3aUBbAfH+Bslbj84YM
	8YSA9zSlzK2lOONUzPNE2kic2liw2j5rdew7DmS4UgvyVdDzT6H8aXETGcTPI4mY5tVS1+8mxr1
	xk7doPLxgh9aK2F8brH69f+Q3IbzR5fMpcSRbDj/zEHMZpCO5xuNsQo1F4Ds/H3Gw2CVNr2IzoI
	qas42nSeoLe4XGsNt1hP45+Sd8mG9H2c6Rl1oyiUXE9A==
X-Received: from qvbim14.prod.google.com ([2002:a05:6214:246e:b0:926:88e7:afc9])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:19cb:b0:924:9c19:c687
 with SMTP id 6a1803df08f44-9249fc724dcmr402386696d6.19.1798562466476; Tue, 29
 Dec 2026 08:41:06 -0800 (PST)
Date: Tue, 29 Dec 2026 11:36:37 -0500
In-Reply-To: <20261229164035.659440-1-willemb@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261229164035.659440-1-willemb@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229164035.659440-2-willemb@google.com>
Subject: [PATCH net 1/3] packet: hold device reference in packet_sendmsg_spkt()
From: Willem de Bruijn <willemb@google.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"

packet_sendmsg_spkt() looks up the device under RCU, drops RCU to sleep
in sock_wmalloc() and memcpy_from_msg(), then retries the lookup by
name.

If the name moves to another device across the retry, the skb headroom,
tailroom, and network header layout match the old device rather than the
one being transmitted to.

Hold a reference with dev_get_by_name() / dev_put() instead, and drop
the retry loop. This brings it in line with packet_snd() and tpacket_snd().

Half the line changes are just un-indenting the former if (!skb) block.

Found during an LLM analysis and verified with a custom repro that stalls
memcpy_from_msg() via userfaultfd, renames spkt0 from tun (hhlen=0) to veth
(hhlen=14) and resumes.

Fixes: 1a35ca80c1db ("packet: dont call sleeping functions while holding rcu_read_lock()")
Signed-off-by: Willem de Bruijn <willemb@google.com>
---
 net/packet/af_packet.c | 78 +++++++++++++++++++-----------------------
 1 file changed, 36 insertions(+), 42 deletions(-)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index 5aa539d04eaa..019e4d11db70 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -1994,11 +1994,13 @@ static int packet_sendmsg_spkt(struct socket *sock, struct msghdr *msg,
 {
 	struct sock *sk = sock->sk;
 	DECLARE_SOCKADDR(struct sockaddr_pkt *, saddr, msg->msg_name);
-	struct sk_buff *skb = NULL;
+	struct sk_buff *skb;
 	struct net_device *dev;
 	struct sockcm_cookie sockc;
 	__be16 proto = 0;
 	int hard_header_len;
+	unsigned int hhlen;
+	size_t reserved;
 	int extra_len = 0;
 	int err;
 
@@ -2019,12 +2021,9 @@ static int packet_sendmsg_spkt(struct socket *sock, struct msghdr *msg,
 	 */
 
 	saddr->spkt_device[sizeof(saddr->spkt_device) - 1] = 0;
-retry:
-	rcu_read_lock();
-	dev = dev_get_by_name_rcu(sock_net(sk), saddr->spkt_device);
-	err = -ENODEV;
+	dev = dev_get_by_name(sock_net(sk), saddr->spkt_device);
 	if (dev == NULL)
-		goto out_unlock;
+		return -ENODEV;
 
 	err = -ENETDOWN;
 	if (!(dev->flags & IFF_UP))
@@ -2043,58 +2042,53 @@ static int packet_sendmsg_spkt(struct socket *sock, struct msghdr *msg,
 		extra_len = 4; /* We're doing our own CRC */
 	}
 
-	/* Keep the allocation-time header length across retry. */
-	if (!skb)
-		hard_header_len = READ_ONCE(dev->hard_header_len);
+	hard_header_len = READ_ONCE(dev->hard_header_len);
 
 	err = -EMSGSIZE;
 	if (len > dev->mtu + hard_header_len + VLAN_HLEN + extra_len)
 		goto out_unlock;
 
-	if (!skb) {
-		size_t reserved = LL_RESERVED_SPACE_EX(dev, hard_header_len);
-		int tlen = dev->needed_tailroom;
-		unsigned int hhlen = dev->header_ops ? hard_header_len : 0;
-
-		rcu_read_unlock();
-		skb = sock_wmalloc(sk, len + reserved + tlen, 0, GFP_KERNEL);
-		if (skb == NULL)
-			return -ENOBUFS;
-		/* FIXME: Save some space for broken drivers that write a hard
-		 * header at transmission time by themselves. PPP is the notable
-		 * one here. This should really be fixed at the driver level.
-		 */
-		skb_reserve(skb, reserved);
-		skb_reset_network_header(skb);
-
-		/* Try to align data part correctly */
-		if (hhlen) {
-			skb->data -= hhlen;
-			skb->tail -= hhlen;
-			if (len < hhlen)
-				skb_reset_network_header(skb);
-		}
-		err = memcpy_from_msg(skb_put(skb, len), msg, len);
-		if (err)
-			goto out_free;
-		goto retry;
+	reserved = LL_RESERVED_SPACE_EX(dev, hard_header_len);
+	hhlen = dev->header_ops ? hard_header_len : 0;
+
+	err = -ENOBUFS;
+	skb = sock_wmalloc(sk, len + reserved + dev->needed_tailroom, 0,
+			   GFP_KERNEL);
+	if (!skb)
+		goto out_unlock;
+	/* FIXME: Save some space for broken drivers that write a hard
+	 * header at transmission time by themselves. PPP is the notable
+	 * one here. This should really be fixed at the driver level.
+	 */
+	skb_reserve(skb, reserved);
+	skb_reset_network_header(skb);
+
+	/* Try to align data part correctly */
+	if (hhlen) {
+		skb->data -= hhlen;
+		skb->tail -= hhlen;
+		if (len < hhlen)
+			skb_reset_network_header(skb);
 	}
+	err = memcpy_from_msg(skb_put(skb, len), msg, len);
+	if (err)
+		goto out_free;
 
 	if (!dev_validate_header(dev, skb->data, len) || !skb->len) {
 		err = -EINVAL;
-		goto out_unlock;
+		goto out_free;
 	}
 	if (len > (dev->mtu + hard_header_len + extra_len) &&
 	    !packet_extra_vlan_len_allowed(dev, skb)) {
 		err = -EMSGSIZE;
-		goto out_unlock;
+		goto out_free;
 	}
 
 	sockcm_init(&sockc, sk);
 	if (msg->msg_controllen) {
 		err = sock_cmsg_send(sk, msg, &sockc);
 		if (unlikely(err))
-			goto out_unlock;
+			goto out_free;
 	}
 
 	skb->protocol = proto;
@@ -2110,13 +2104,13 @@ static int packet_sendmsg_spkt(struct socket *sock, struct msghdr *msg,
 	packet_parse_headers(skb, sock);
 
 	dev_queue_xmit(skb);
-	rcu_read_unlock();
+	dev_put(dev);
 	return len;
 
-out_unlock:
-	rcu_read_unlock();
 out_free:
 	kfree_skb(skb);
+out_unlock:
+	dev_put(dev);
 	return err;
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

