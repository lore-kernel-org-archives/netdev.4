Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185927;
	b=MXf06JCyIP91IAXGjdc9rg7bwmZ/wZlPj/3foDQEywPNDkwkHXAWFyeTY1a1EV1b36TY
	 45bvYyOE4OCbzeAzvwQIzDtxj/aSyS2a/+fuBhaYEpmhRz3zDqAsIZXKeLzsu2u4zEOBE
	 EbN+bF+aeGcSZMgCQC+P8jGhllqleaa7csMDTHT1bd+L7rltU36SdLyd2mgrzitG4jauh
	 g7aSk/OibuFAZhm0AwH1OFDJPYTk5R2TzukNNtWw3TjIUpYnYZQQ32aQy9f/74VoWu3Zj
	 65uRx0H2YT5glGCiO1cYDF8K/uuMDYWZbZbMe1lXLkdK8RLUa9/FoU6KGAqX45as/DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FxdXjuxlL2FyVSZ2Fm5GMlj2Z1Q85ACuk3RvrvvDrKk=;
	b=4aY9HVqer2upwMs+Yh2WuFU9m0z9y6xTWYgF+mRV/7oMsRJSGf143P2rlv8cMw9axV5z
	 d18DyuOWiVA/jV73+AtnoAwFAw9A3eD8HTLudFiaWJEvB66ZZt/t2qztCMX1V1N32JzMf
	 nkWRLcXyDlmMSrMxng1Ju+cnm7ALSuI/XSpX6AbvtjWm63CrS5YlAcrGulj2Lu8xm5rwQ
	 1fRSNd1Zzu3F4EE23VtgtAvGd+dIWXGCyPVwnj0QSTErPbg93ustXrI2EolYrTAyIh77a
	 9bZUk1POPt2n5kvica1zue39M2uWsvgryMXSxVmTXIzR18Iyow9ISIl4WSbvKPbmrzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=UD+ZqEmW;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB92A606A697
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 04:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB92A606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=UD+ZqEmW
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2761c69fbso21481967c88.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 20:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796185926; x=1796790726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxdXjuxlL2FyVSZ2Fm5GMlj2Z1Q85ACuk3RvrvvDrKk=;
        b=UD+ZqEmWg/1cuepr6IGXK3tgE4egjgJgtmAQWJWdTl1cUP0qQ17d8vnTmmzBLJILYa
         bBzYtJDLtMLQUUGMXtA//LwQFGeNYxSqSAuTXlWO4jkshCc9b7UElAPsrJXJQ9c1QvoW
         AYqBxqUbcQClSJhebNIcoRNy0EbDsAWP17ICPKxEY2E+1p3CeqpKiTgI5GZ8ctTmnPBC
         rji1d+a3Dt8rXg8ArO1zKTz3TiRCbdZBtu6QzUnFBMbfBOiutYlZabiUAD12pFXoBdRJ
         BCD8GQGORlks9H0UbST/o8BdJNbcD0Nihr7JSBK86wDBCc7pvqu2ZGoZxERm9gSBeYFo
         6xAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185926; x=1796790726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FxdXjuxlL2FyVSZ2Fm5GMlj2Z1Q85ACuk3RvrvvDrKk=;
        b=dAcpD0yT5uP1Vj8Wq7KtFve0+RPlKxPZ3qGF1QlK4F91OTj+Alosq/Jl1ZdI2ady1q
         aJipmvxXlwE1e4XGy1nAOFlLVg70jkkuk6NrTObfCMjwdMweUIn6lKXZUF+j1R9pG6zZ
         5oPPYx+iT1yBUdnk4x8e1oxcrCShAZB8DgyELNmnVdP47kg4gOchtJxFymWUbs6N8T4d
         TLWrOFPenbNxAakg2B6K+Ex+ORd+xo0tbK9hr8ikHQdeq/ISmU4EtoLSPAMW8+h9jMrD
         PS5OgOOnt8VahZAtUr8Uu1ZeEAZwZxXeCGPR5KhHHzWywnFr3EpQgs+PMFz6iTv6mefP
         SbDw==
X-Forwarded-Encrypted: i=1; AL+hErHFNH+oowBLkln9nbzQDRjktNCKcUVVbXjmc095Urvp8geVBIylKOwN5t7mJk6o6BlaL+GSvd4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TzQkaShGQZKnDybO9GPabTNE8t33+h9Hu/a8E3MN/9DaWsoIo
	soYP5RO8ckIOfVn29palG4Jonn4oa3krRimFmF63NnFLjqqQHoOix+Kdb8VOTSdGoAI=
X-Gm-Gg: AZFdTZdZcYHlEtCgEHMZtECJpwkPj0zzD+y0EFOqJE+1r3XHmOVeoHadi8XesCTQkcW
	CYCgsK/UnKESwPbST4oCUIhnkfd+34AGy2+U332EKfUsqEeQb8h3367k1UdVVygjIA4ralhQ+JM
	He3ryGWuHJs3Q42CJ02i+1n1c6j7bwL2rCy1BOfSpxxnpCcwQFXXdzF6ftmV5f7lhLEc11KcJ4x
	NTC/g+1zrAWnfgI5lYj+42NfXbP3g3PLXVQXUr2God0zUuZiHMPEPmMa+Z+mo/1hdhJ0mL8Bsag
	Oc0tLrPyF/h/KrVPFJkCxgaOL4GSPj/7TM5Y8/xEoRHl5SuyJQBIzfKA31YyN+GYrxG42/efALV
	0Gzx2BUWPrnrUBP+kEeavV+PZfdUuX049vwRkU1TxFT/OOMguVMk5sfittUHWruAacoihn1COnY
	USUaZaJyulTHZApYkJfWkp2fqd/QikveWkXJyR0GlzpgNrD1giAZW/OtxVQUguPzFvNkX4TYmSr
	U9Yk0FyON6dZNc/QmlG06OL71Tff1oIMSURPY2D/2hNYM2F9K43gbp/sFzaJnJR4jBjLLVff/JO
	PJONGGovlRBKcW6w3vL8+vY6eX3NKf7grbzdEMfnZK0mjL7rKNCVnNkr/iiJB6PU0bSy5nD7j9d
	laVLv1Sfm90oKepM+3LoVB+hCdLE=
X-Received: by 2002:a05:7301:1402:b0:386:119b:731c with SMTP id 5a478bee46e88-386119b9d83mr43403309eec.35.1796185926016;
        Tue, 01 Dec 2026 20:32:06 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm54632028eec.2.2026.12.01.20.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:32:05 -0800 (PST)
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
Subject: [PATCH net-next v6 02/12] amt: send the Relay Advertisement over IPv6
Date: Wed,  2 Dec 2026 04:31:50 +0000
Message-ID: <20261202043200.286260-3-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202043200.286260-1-omar@blockcast.net>
References: <20261202043200.286260-1-omar@blockcast.net>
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
 drivers/net/amt.c | 102 ++++++++++++++++++++++++++++++++++++++++++++++
 include/net/amt.h |  20 +++++++++
 2 files changed, 122 insertions(+)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 2f1b9cd04..e3c69ebf7 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -706,6 +706,74 @@ static void __amt_update_relay_status(struct amt_tunnel_list *tunnel,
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
@@ -3008,6 +3076,21 @@ out:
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
@@ -3024,6 +3107,25 @@ static bool amt_discovery_handler(struct amt_dev *amt, struct sk_buff *skb)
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
