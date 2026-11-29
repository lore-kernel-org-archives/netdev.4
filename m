Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924019;
	b=1tUBEq0V/fpsEFJwpqGK2+t//4DFs6V0hfmLZ7VDqDDHAk8K3CNzSxaIn4aMSOEud1VS
	 qR+lujNUC4Fups5mdVOjT+T4YPQQmI4DVNrwJL8vF0dLXrdDQ0Z7/BB+RCOltpcxbC7G1
	 UwNgNP2fZD2yVfVjEp+6skfLmNHLYG5JmjO0DaUFe+g1jAL+HXTzJMhdSLluCBiMiiT8l
	 mjmC8qKyJ9Pq+GfL6cBsUqvTwuZG5W9/RTss8xLaCoM+7cE4rXFwczX3/AbDziXB9ITXW
	 XnELdK8mM+/TQ/lqB31PJevexA0qPBdUI9Iuh/c/Zf4qcQxDPOGBSe1tpIJCOG2cXbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rLsQ/GlDzGOb8CaVAi+lRi51pZAWGSStX7fuTRtzazk=;
	b=uBu0AqzgpU9zbrpfSt1V662hgNelFj0ivDjsP3XJSdiQThxlajtpqCzCz6cIru63kkuD
	 NBGLH04iXBQVXyX8S459Yt2Z5qitjyVePSZykp860GvGv1YtYQVN70vIJ1RwFqGUNEUYW
	 T3W+VxuQr7GIWtFFzoefvI3uBUVwPesuEr3FwlZqJ4mRw1a2Lkbw/lgqwaZCs1duVjNK1
	 8UG8+EQnZlPfsIdy6NXJ096tfLbZBD+Ij1Imih0WYr9f4sFCzrzP3sgdaWcbNJz+aEZEh
	 NsnKh9N2LmVNvLyBWj8zUAGkW3aQou2/eUz18I9vdeW+TGdXWS9N9aoD2KjsE5rIErg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=CDvipskd;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDC4606A695
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 03:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CDC4606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=CDvipskd
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-15ea896ddc8so15307812c88.0
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 19:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1795924018; x=1796528818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rLsQ/GlDzGOb8CaVAi+lRi51pZAWGSStX7fuTRtzazk=;
        b=CDvipskdLBGIs8xGZU6dPUWLpjfcY+x47HCYHMnjlf/qmCA0FO00tquNOZ5tbGQcQN
         tbW+kdk/XI3JXPrfFNzzHdBPSLHyi78tLCiKDWdc4qfC3EVDPDpBwsMWHJO81O0UtohJ
         SKWWr2jM/9cRoa2xtC/r/7GKMxamDGyozPhuKhZYO8bMza0vwGWLn23cItPwi6xcSWCj
         akqhVWpLTE/c4EZm0wbmOOP3jBCM0khYC78vBtuGUdMe10JDuxY2RJflf67P1ENws5dC
         JTjivtxVSjw1tSEE6nJqFw+NZkuFhCkJu9GdEApSyN9A7wLcA5DvmbhWrKgbdT9fLjyq
         4A0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924018; x=1796528818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rLsQ/GlDzGOb8CaVAi+lRi51pZAWGSStX7fuTRtzazk=;
        b=aCPf8/24WG4+8uU8OS6vWMptz3YcqWxU23305fZbEQP175x6GjSJPcGNvhprxZakA2
         S8vZWjHzBYt9fNuqCLKdPje+tRsLsT+NU8ge4P5SzZLYHJkGNpyiUVAD/2Ag7M3yki4x
         g7Ww4Y3j6/+Oeniqo+lpSVWe5GVSrA1AyX+IL3g8c+8ihAzZC7VbX33fJUq6tZ+kV5tj
         Du/D8MTUPItHTEXCxKPGcbJqZVnjYw9mLTlsncHYQ51YT/5oMFySbBhUC4Wt7P2X35qO
         q9lk7oBYqZ83aDEZ0AAHs4Pp9MOTmYDW02xE6X1bJ4zfJtFhqHjcJEvEfBCzSwGVbYAy
         NGUA==
X-Forwarded-Encrypted: i=1; AL+hErHvguZJoO5EOxCJYdQ/D4GX4ur+3SO6itzNI0AN3RCrJm2KqzB0WeiCHyU0QfqVTTaJ2rq4g08=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mAVYdiZoUiWTAltvENlJfmda4/c7kY4eDEbAyFDFgJbbAC64b
	f/2Ig2ecwTWvlpcoXVeZKrLYeZCqyLTH9UddQa+PiWkIkWltGeP1mzfBtXY8yYpOvE4=
X-Gm-Gg: AZFdTZeo2Ik2IYq5Zl+T0qwhIhrgz5ZD5fhrIR9XV1DtDXYX2jnUnTMb4B1oqv5Kyf4
	WpuXMUj1pVsWSb92uGjSaAk9XRB+0Rhg96n+I4xWeinLZ0yR9Ag2YWK30HMD96WSJ0fr5DOsQV6
	m9Bj2LlnwSPfDx5AOXIgBfJlY254ShAB0vdQa5dj+1Cehngnw0v6yRML13yhdiUmB+KBG52wvEt
	NDe5jrJ/rjq6+PjTKxhtODIB6ccqbuq3hzY5VAb+VLx6XuhNiZx37XydDgA7am64CyUwprZVB2e
	GVGugfnVWev93mnc6MV+KfFkCS9MsfnVRdNlkfEIuC6GpvRdqq0NK79xIiWwGxHyLQcwjeo1S29
	Pi7rOzl84IPVrVQTAcinZTOIIM5Z98UFjTSUi+NdExiqMPUthCHRhE37ZwQTduxqpdHFPB6yJ7k
	5cSffi9zDGNlww68JcL57hhunXyEIqyvOOWyyxcqP3L0qGdn5PC53Xz5iQtInplIB/IDq8vu3Zg
	yIZBIQ1oxuBR+FJOsA3fjYTSlC3Hw7YEXpdu2ylc2OGKhcJEg/K+/zrONZGhG8ctfVW1fcMNKyu
	+Z2iqKOx9VJoAH1Tr9Hza8BF1KkHSIEOd7wOzg8PukzMUuPqWHmKv3QByPtQl37eSahaGMIloWr
	goX0wgBDL/PCeJc7f9Rt2NRt+fSx7
X-Received: by 2002:a05:7022:2641:b0:1b5:1ee6:b6a1 with SMTP id a92af1059eb24-1b5568fe47fmr27436497c88.38.1795924018401;
        Sat, 28 Nov 2026 19:46:58 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm61119077c88.4.2026.11.28.19.46.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:46:57 -0800 (PST)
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
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v4 02/12] amt: send the Relay Advertisement over IPv6
Date: Sun, 29 Nov 2026 03:46:42 +0000
Message-ID: <20261129034652.1853485-3-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129034652.1853485-1-omar@blockcast.net>
References: <20261129034652.1853485-1-omar@blockcast.net>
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

A gateway finds its relay with a Relay Discovery, and the relay answers
with a Relay Advertisement carrying the address the gateway should use
from then on. RFC 7450 s5.1.2 defines two forms of the Advertisement:
the same fixed header and nonce followed by either a 4-byte IPv4 or a
16-byte IPv6 relay address, and s5.2 selects the form from the IP
version of the outer header rather than from a field in the message.
An amt relay on an IPv6 outer transport therefore has to answer with
the 24-byte IPv6 form.

Add struct amt_header_advertisement_v6 for that form and
amt_send_advertisement_v6(), which fills it on the stack and sends it
with a new amt_send_ctrl_v6() helper. The helper routes with
ip6_dst_lookup_flow() through amt_route6(), which the later IPv6 senders
share, and sends with udp_tunnel6_xmit_skb(), which builds the UDP and
IPv6 headers and fills in the UDP checksum that RFC 8200 s8.1 makes
mandatory over IPv6. Like the IPv4 control messages, it marks the skb
TC_PRIO_CONTROL, uses AMT_TOS as the traffic class and passes no netdev,
so control traffic stays out of the amt device's tunnel stats. Passing
no netdev also means that a drop after the hand-off to IPv6 output, in
netfilter, in neighbour resolution or by the qdisc, is not counted in
tx_errors, whereas the IPv4 senders count an ip_local_out() error; only
a failed route lookup or allocation is counted.

amt_discovery_handler() answers an IPv6 device's Discovery with the
IPv6 form, sent back to the outer source of the Discovery. RFC 7450
s5.1.2 makes the source of the Advertisement the destination of the
Discovery, the Relay Discovery Address, so amt_send_ctrl_v6() and
amt_route6() take the source address from their caller. The socket is
bound to ::, so a Discovery sent to an anycast or secondary address
reaches the relay, and a gateway accepts only an Advertisement whose
source is the address it sent the Discovery to; answering from
local_ipv6 would leave such a gateway stuck in discovery. The relay
address carried in the message stays local_ipv6. The same socket also
receives a Discovery sent to a multicast group the host has joined,
such as ff02::1, and a multicast address may not be a source (RFC 4291
s2.7), so a Discovery with a multicast destination is dropped rather
than answered by every relay on the link with an invalid packet. The
handler copies both outer addresses by value after its last
pskb_may_pull(), and sending does not pull the received skb.

The IPv4 Advertisement has always been sent from local_ip, so an IPv4
gateway that discovers the relay through another of its addresses drops
the reply. That is left as it is: changing the source of an existing
IPv4 relay's replies is a fix of its own for net, and nothing in this
series depends on it.

amt_v6() is still false for every device, so there is no functional
change yet.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 115 ++++++++++++++++++++++++++++++++++++++++++++++
 include/net/amt.h |  21 +++++++++
 2 files changed, 136 insertions(+)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 3f3205d2d..52ccaca08 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -708,6 +708,80 @@ static void __amt_update_relay_status(struct amt_tunnel_list *tunnel,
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
+	/* The packet carries AMT_TOS, so route on it too: a policy rule
+	 * that matches the DSCP must see the same value.
+	 */
+	fl6.flowlabel		= ip6_make_flowinfo(AMT_TOS, 0);
+
+	return ip6_dst_lookup_flow(amt->net, sk, &fl6, NULL);
+}
+
+/* Send an AMT control message over the IPv6 outer transport from @saddr.
+ * udp_tunnel6_xmit_skb() adds the UDP and IPv6 headers, including the UDP
+ * checksum that IPv6 requires. Returns 0 once the message is handed to the
+ * IPv6 stack.
+ */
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
@@ -3010,6 +3084,24 @@ out:
 	rcu_read_unlock();
 }
 
+/* The IPv6 form of amt_send_advertisement(), carrying the relay's IPv6
+ * address. It is sent from @saddr, the address the Discovery was sent to.
+ */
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
@@ -3026,6 +3118,29 @@ static bool amt_discovery_handler(struct amt_dev *amt, struct sk_buff *skb)
 	if (amtd->reserved || amtd->version)
 		return true;
 
+	/* The Advertisement takes the form of the outer IP version, and
+	 * RFC 7450 s5.1.2 sources it from the address the Discovery was
+	 * sent to, which may be an anycast Relay Discovery Address rather
+	 * than local_ipv6.
+	 */
+	if (amt_v6(amt)) {
+		struct in6_addr saddr = ipv6_hdr(skb)->saddr;
+		struct in6_addr daddr = ipv6_hdr(skb)->daddr;
+
+		/* The socket bound to :: also receives a Discovery sent to
+		 * a group, and a multicast address can never be a source
+		 * (RFC 4291 s2.7), so such a Discovery is not answered. Nor
+		 * is one from ::, which has nowhere to be sent.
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
index ca35782f8..52d77bc6b 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -133,6 +133,27 @@ struct amt_header_advertisement {
 	__be32	ip4;
 } __packed;
 
+/* The IPv6 form of the Relay Advertisement (RFC 7450 s5.1.2): the same
+ * header and nonce, followed by a 16-byte relay address. s5.2 selects the
+ * form from the IP version of the outer header, not from a field in the
+ * message, so it is a type of its own.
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
