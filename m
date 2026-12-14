Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291303;
	b=oQXZDI3ABti9YHi+/OuRcWhtfe28cq1vMsYYpxJLI1Jnf1gEwkOHaSiQDdoRIk857Pww
	 pbduXk1P6TGsGDLtDJBnyRti3HuwE2TYBA++3ECOUZlLOp8tMvr713lG7O2awkTN7cdBW
	 bl59RqNy0Voqsc+LDR+iahETD7x5UYan+UNHhXMOi3annk6HJtaOd3eAvjq317+LR1KJd
	 XXhe2MGBrUnuOP4WM3WfM4219qHJG0n86VTK+XwrCXVHC1Ta+suOiZmY86zxNCyrWq42j
	 2ZGRE/xZz3m9GuACpRr2HfbKzMuv7yVixnvMxDFcpV50L+EziZzolZOWWwxPrgb2Zbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hrkzvwj1vxmvW03GElFy59vDmZ/nITJf2/rhzrVYE08=;
	b=wFdURLyzc8bPwTKHEs2XjIB/iU6jjC+5NGil/ZkTyY6Lh6FS0DdZBO+ZKrvcRRU+aTzH
	 coVj7FMegjWMYf7CNyReF7Ewwxz7Ng3jpiG7ru7fzADGHxwnjdEYR6FSP+9elPW8q6Tt5
	 Zu2JOBRugs/WoS4yF4CSa/PGE51UXaZM7hl3QalTQ34fnVFXcOCvh4o4YkZHfXCamn8vG
	 shEpMj95lLyNkqnbgCMJb+e847BbbXCRtI7Izkq+napP0xFxHsrxVtoQYYJbR7UyeMBlq
	 tGbcokAQGH7SHSDY1aA/tWViUjaNbtj4Sn24/jj1QjVIXhCMjWaI4qW+8VcP6esusEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b="ws1yT5/0";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332CC606A692
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332CC606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=ws1yT5/0
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so134432eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291302; x=1797896102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hrkzvwj1vxmvW03GElFy59vDmZ/nITJf2/rhzrVYE08=;
        b=ws1yT5/0xI7ZEiLLJ1TlY+m0JB96476W7rGKTGd5QMLoerhpscfTf0WMgszZrNtSxl
         +QmW5HuZu8Tln2ftOvZaTOiwoDFP8LWsSyqbUrWD/wFsiobkixc5KoKuRmfud4Wmpi1p
         tQkuy3ch15fuHGHtYRlXr7A9GsG9gk3102SBOVTtvq2OmQMzVCUBKrC4iz9Q1B7a95BJ
         ek8097GoDw+thmR3pD1wJOgpITDUs8nhnkI9+CIOcxZZc2wGIrIzQ+MUhgvhkgRlwl/w
         HYogMViNFPEgiezw6VROTFlowUloh7zWroVs23/DouTbhEp3ArsGQHIoO3pnN1nkrSBI
         zZsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291302; x=1797896102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hrkzvwj1vxmvW03GElFy59vDmZ/nITJf2/rhzrVYE08=;
        b=rO7yKkLDTkt1ZNT/ZX/0g9Z35U6Y/pp5WUIQfXRYKx8p55CuTrezpcnpUBQS/8Vsbq
         BgMFslWTERcdRL8nPmCAUJ8D0fkf3NPRws/IxUMvIsSb8KFd+UZNkNuubVXlG7EznpHa
         n/+L/ZbG6jze3F2tVIogw/UGpbEdmDOLCI1KSeWuMdrPtfr8NCqzoIxrLOnlz6oqjVoy
         U6CwDYXF8YNpEgQfSe92EJI2RiuhN08vcFLp2lWuhf5w3wEdaZ7/ihWYsxqQQ0s9Nr+S
         qlbk1jdfwz1tkOPbcIhLyYodWD8xccA3+lgnyCrTaWzvbyb3wx4w5tyekgQOQFB7zME9
         mUoA==
X-Forwarded-Encrypted: i=1; AL+hErGlzgx1Qrjs+1o+j8HCI2waENJVxYHwWQUWaOGuFJ3c97cyU2ZS26PhASV0dAlG2aGFF/83LLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHooR4+Px1kmKqYD0grOS+U4VGQWIuRSPDq2q9m4NTUQen4Qt2u
	g7TGWQ7QVG8LU1Pu5dAUAVHDhO2FuK+6pt0RIsx/uoituchWMFaXOviB818OrXUxYfE=
X-Gm-Gg: AZFdTZeKKU0/nTaOOyUiLVm4vPbTDMttA7/W0WPchmH3TyfG7o5QAP3YN4UVFpClDjc
	xQjf7m8hDCelK8FGfN3HK2fK5xzK0t/TXa8EoKYoUMbfmyhNto+aj7Gb7DLZEnXEALb2cpYq6jN
	SPnmhh0N80eFXGJ5ni1vZ1+d++g+Zvk/uqYCrcSLrO8F6UB+SGPGdtn6AWQHIli2o2PC1JhlWjs
	bummIMZ1EEy03NpghYW5jdj0byW3gFZV6KX+nKA1zQttpLPt1fMnOCc8NPdeUqEi3nrGV2C2RBY
	OYFJBwOiOPOXv/10gtYVws37FhMxBTE7D6lMNGpVtjM2O6fR8W67MLeujiHQaV0OsxydvDPQvFs
	o4rC97DQGz//UnhxvnVE9kzerq4kf6z1vJwTLtkzLPwHfWf/Y8s9h4ourCWXyBa0V+x/Big+8Ti
	Bljwp89VAuj9mKsuF+bB0cOrKCPMYoJNpRxDX76lET1HC1IKw08/GW2TWuJE7s6evzYMegxQIds
	NxxR/kwI9SW5dE/RhkJ99eHkd8DI+XB4QUN8MUgEv16Q9TqhJ6mSg0ZnXk35enFRAy6O/3Z+O3K
	G4UoInYYAGYUaTku8o6HlcmP/d1OcUf7uNMzg5AC7VhUUedWe8r5CvAUvGHm7DyYgsMl7FPoTpj
	6Htbz4jxDHhnhPzTAg+wO+9GBtIQ=
X-Received: by 2002:a05:7300:1909:b0:384:6487:b155 with SMTP id 5a478bee46e88-38a40b526d2mr331998eec.29.1797291302062;
        Mon, 14 Dec 2026 15:35:02 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:01 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v7 02/12] amt: send the Relay Advertisement over IPv6
Date: Mon, 14 Dec 2026 23:34:44 +0000
Message-ID: <20261214233455.666983-3-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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

A relay on an IPv6 outer transport must answer a Discovery with the
24-byte IPv6 form of the Relay Advertisement: a gateway tells the two
forms apart by the datagram length (RFC 7450 s5.1.2.5), and the relay
must use the family of the Discovery (s5.3.3.2).

Add struct amt_header_advertisement_v6 and amt_send_advertisement_v6(),
which sends it with a new amt_send_ctrl_v6(). The helper routes with
amt_route6(), which the later IPv6 senders share, and sends with
udp_tunnel6_xmit_skb(), which fills in the UDP checksum RFC 8200 s8.1
makes mandatory. Like the IPv4 senders it uses TC_PRIO_CONTROL and
AMT_TOS and passes no netdev, so control traffic stays out of the tunnel
stats. A drop after the hand-off to IPv6 output is therefore not counted
in tx_errors, which the IPv4 senders do for an ip_local_out() error.

The Advertisement is sent to the Discovery's source from its destination
(s5.1.2, s5.3.3.2), which may be an anycast or secondary address: a
gateway accepts only an Advertisement from the address it sent the
Discovery to. The relay address in the message stays local_ipv6. A
Discovery sent to a multicast group the socket receives, such as
ff02::1, or from ::, is not answered, as a multicast address cannot be a
source (RFC 4291 s2.7).

The IPv4 Advertisement is still sent from local_ip; changing that is a
fix of its own for net.

amt_v6() is still false for every device, so there is no functional
change.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 105 ++++++++++++++++++++++++++++++++++++++++++++++
 include/net/amt.h |  20 +++++++++
 2 files changed, 125 insertions(+)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 2f1b9cd04..f4d45781d 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -706,6 +706,77 @@ static void __amt_update_relay_status(struct amt_tunnel_list *tunnel,
 	tunnel->status = status;
 }
 
+static struct dst_entry *amt_route6(struct amt_dev *amt, struct sock *sk,
+				    const struct in6_addr *saddr,
+				    const struct in6_addr *daddr,
+				    __be16 sport, __be16 dport)
+{
+	struct flowi6 fl6;
+
+	memset(&fl6, 0, sizeof(fl6));
+	fl6.flowi6_oif		= amt->stream_dev->ifindex;
+	fl6.flowi6_proto	= IPPROTO_UDP;
+	fl6.daddr		= *daddr;
+	fl6.saddr		= *saddr;
+	fl6.fl6_dport		= dport;
+	fl6.fl6_sport		= sport;
+	/* Route on AMT_TOS too, for a policy rule that matches the DSCP. */
+	fl6.flowlabel		= ip6_make_flowinfo(AMT_TOS, 0);
+
+	return ip6_dst_lookup_flow(amt->net, sk, &fl6, NULL);
+}
+
+/* Send a control message from @saddr; returns 0 once handed to IPv6. */
+static int amt_send_ctrl_v6(struct amt_dev *amt, const struct in6_addr *saddr,
+			    const struct in6_addr *daddr,
+			    __be16 sport, __be16 dport,
+			    const void *msg, unsigned int len)
+{
+	struct dst_entry *dst;
+	struct sk_buff *skb;
+	struct sock *sk;
+	int hlen, err;
+
+	rcu_read_lock();
+	sk = rcu_dereference(amt->sk);
+	if (!sk || !netif_running(amt->stream_dev) ||
+	    !netif_running(amt->dev)) {
+		err = -ENETDOWN;
+		goto out;
+	}
+
+	dst = amt_route6(amt, sk, saddr, daddr, sport, dport);
+	if (IS_ERR(dst)) {
+		DEV_STATS_INC(amt->dev, tx_errors);
+		err = PTR_ERR(dst);
+		goto out;
+	}
+
+	hlen = LL_RESERVED_SPACE(amt->dev) + sizeof(struct ipv6hdr) +
+	       sizeof(struct udphdr);
+	skb = netdev_alloc_skb_ip_align(amt->dev, hlen + len +
+					amt->dev->needed_tailroom);
+	if (!skb) {
+		dst_release(dst);
+		DEV_STATS_INC(amt->dev, tx_errors);
+		err = -ENOMEM;
+		goto out;
+	}
+
+	skb_reserve(skb, hlen);
+	skb_put_data(skb, msg, len);
+	skb->priority = TC_PRIO_CONTROL;
+	/* No netdev: control messages stay out of the tx stats, and a drop
+	 * after this call, which returns void, is not counted.
+	 */
+	udp_tunnel6_xmit_skb(dst, sk, skb, NULL, saddr, daddr, AMT_TOS,
+			     ip6_dst_hoplimit(dst), 0, sport, dport, false, 0);
+	err = 0;
+out:
+	rcu_read_unlock();
+	return err;
+}
+
 static void amt_send_discovery(struct amt_dev *amt)
 {
 	struct amt_header_discovery *amtd;
@@ -3008,6 +3079,21 @@ out:
 	rcu_read_unlock();
 }
 
+static void amt_send_advertisement_v6(struct amt_dev *amt, __be32 nonce,
+				      const struct in6_addr *saddr,
+				      const struct in6_addr *daddr,
+				      __be16 dport)
+{
+	struct amt_header_advertisement_v6 amta = {
+		.type	= AMT_MSG_ADVERTISEMENT,
+		.nonce	= nonce,
+		.ip6	= amt->local_ipv6,
+	};
+
+	amt_send_ctrl_v6(amt, saddr, daddr, amt->relay_port, dport,
+			 &amta, sizeof(amta));
+}
+
 static bool amt_discovery_handler(struct amt_dev *amt, struct sk_buff *skb)
 {
 	struct amt_header_discovery *amtd;
@@ -3024,6 +3110,25 @@ static bool amt_discovery_handler(struct amt_dev *amt, struct sk_buff *skb)
 	if (amtd->reserved || amtd->version)
 		return true;
 
+	/* The form follows the Discovery's family (RFC 7450 s5.3.3.2), and the
+	 * source is the address it was sent to, perhaps an anycast one.
+	 */
+	if (amt_v6(amt)) {
+		struct in6_addr saddr = ipv6_hdr(skb)->saddr;
+		struct in6_addr daddr = ipv6_hdr(skb)->daddr;
+
+		/* No answer to a Discovery sent to a group, as a multicast
+		 * address cannot be a source (RFC 4291 s2.7), or from ::.
+		 */
+		if (ipv6_addr_is_multicast(&daddr) ||
+		    ipv6_addr_any(&saddr))
+			return true;
+
+		amt_send_advertisement_v6(amt, amtd->nonce, &daddr, &saddr,
+					  udph->source);
+		return false;
+	}
+
 	amt_send_advertisement(amt, amtd->nonce, iph->saddr, udph->source);
 
 	return false;
diff --git a/include/net/amt.h b/include/net/amt.h
index ca35782f8..4c096590d 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -133,6 +133,26 @@ struct amt_header_advertisement {
 	__be32	ip4;
 } __packed;
 
+/* The IPv6 form of the Relay Advertisement: the same header and nonce, then
+ * a 16-byte relay address. A gateway tells the forms apart by the datagram
+ * length (RFC 7450 s5.1.2.5).
+ */
+struct amt_header_advertisement_v6 {
+#if defined(__LITTLE_ENDIAN_BITFIELD)
+	u32	type:4,
+		version:4,
+		reserved:24;
+#elif defined(__BIG_ENDIAN_BITFIELD)
+	u32	version:4,
+		type:4,
+		reserved:24;
+#else
+#error  "Please fix <asm/byteorder.h>"
+#endif
+	__be32		nonce;
+	struct in6_addr	ip6;
+} __packed;
+
 struct amt_header_request {
 #if defined(__LITTLE_ENDIAN_BITFIELD)
 	u32	type:4,
