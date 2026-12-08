Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701134;
	b=BzmBUbOzf3mod3yMQ1uNP9izb/tIn1TL3PkpkIkrNM8RF87/Mwy4u+VUlbzPvi7V9qwk
	 eTqWgDI1d7ghQVt1bMv7s4JMHbfvA/mKTiSExJj1luOdu8YjgLa8hA0TpqXixans6IbJB
	 XDOv60QCzX+aXCD/HlwtICBuekBnpPIqBArW6hPX6HFO34jpnCXHRwXwneFPfLdR7rtpf
	 6bKvRBO3SmumuyTC6ZY1msndblTstdb7KeA1VLKJ7S3jWcqRpu/VUIhT8k9EhsWlKphcx
	 bmg2hlXusOfjN60fK+CmYLqU1f3uu6QPp3klIeP0+iXc929OtOqj5qV+97wI23EiQRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lm+xUOG8NDThpPspNmaTF0oX0xby/geCVNvCOr05JXY=;
	b=VFRl1kmrrY0QToQNI7Zo/yS5IDG+H8z0Du019q4nR96sWJ2A0mmHCiFt5eGoSajRsuj1
	 yH/yB5WlEg6WbWpHMIzYtehe6fb2W5PHyFfZ+pzK4vKEDvt9vOlK9c0LbUMe8PqjKR0uI
	 1ZVtSmR+RBlTEHRcpiCVTiT3IV4dknJvHuAYImvr6qwx5X0sJ7ZT8bA0ap8+Pahrbg7iK
	 aY3iy71CgsLYGOwWHX8xbKhosgsf5KUKnhoawS41eJXqtd+Y7ZBbJ/MJMsX17pWno90qD
	 FO156fzj6Gd5ypdX7ksuo+XARytdQcbTRYkr+X5tR6EfSQQOVOMD99Q4wD5SwfxI4zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXiIrT5k;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7901E606A339
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 03:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7901E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXiIrT5k
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so81673866b.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 19:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701133; x=1797305933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lm+xUOG8NDThpPspNmaTF0oX0xby/geCVNvCOr05JXY=;
        b=lXiIrT5kXDfh01nhnO+jHeXnFbs+7FmPIflIWIi0rA6bHRGp/RWzFU0KC+HGZ5Mn+l
         LbFJN3gJr+Epk60vZ/jI2m9DkQqxIVj9uYDapcnyZHAwHEjfNsYIYY+WleboQfy1R49t
         U2kYRPHjHXsIF/h2BM+KFyBmKWATanhHJEMsXetU/psJ2mrd6t92q0ECb9f2zlAQmlXB
         VnC2YI+GPL2gqO3xSgKXp+DvFpoyAVKGutrxXPgALLr3nGO3xL/ALKgGyWGClg12OAUB
         GDs8Dw3VsPIn3lQyrIflwJRz0XqzmfElZVM2jCy63UfZlG58VS1FLQegXc2CBC/jfSvo
         VGNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701133; x=1797305933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lm+xUOG8NDThpPspNmaTF0oX0xby/geCVNvCOr05JXY=;
        b=ujWk+EFB+zssWhNrqjj/gLl+ffw7Zv+u2dg3pEsgCvjjf3Jv5IuDVLla+iW3w5QPTW
         q1TvqX9g4of9qIDohqWx36kIWz6TOswgOj9cSiMtDgKqJ0uG/2IQn6VVlalKjkmcZJIb
         WqFIX4POK9iXEl658zit5WQR9s97eNbT3/EEYfYdi2uWu/LjySX4Arm9BhMQsdsAr3bs
         j1ocj3CQ6LbR3xTnFytotAwrWpp3FaAIlb26eYAB8PTyS7RydFAfvEvClgbSpu7idvXp
         8XcSUT5EQUywdUFtynEZ1v3zujYbFcPi5C0oA2nRI6CwIQOWuinZEWaMtHbytBW2pNOj
         jl8w==
X-Gm-Message-State: APuU4Z/Z1u6p0eMeUIuBkvQky8zHT8NIXJXJgywj/RtKNk6dInmgOiIn
	hUemBHnZHG2GJBxz/XloFstdDCekww2OHrauAwegno4NrHyD8mxXHjaCQjsLOfUW6Kc=
X-Gm-Gg: AZFdTZfY4d2YC1RqSadK2ZWPSLYIIw9bFlahDMPZo4XLJjTkicoJpzCbqBF0x9Lqh/m
	1EGdGy59BZGG60g0RRDjEbwnu+F0QvB6oNXeZDUwVlCwVicvFLFZloe/a5AokLFJs/Qf20W74Zj
	8b4DqfBK2aoqw7oNAmbI7sHn3mR3VuxV82uJp/mGabQ4378CBaVGdtaJT/3qxqm6CpSamp+0aGy
	rZ25b6lAF1wZ5cDyyNT1YtMWPW0/LgbVDxZlFJDKRB9OzDMygdI12l+T+K/FvdkAvIUGI6hzWD5
	9/HgD4xruWtFuqiS6ghBtP/mUyKYfKNUeG2JQByyK5hC4kMhR291qvG3M6pEUhuuIFLJYBdLemJ
	bHeCGrV7MOwzBfc4famVxM5kcRK9/pf04bDL2Qv1RUNhGIrqwv5GPluzHvUgj+UFZSXi8h7ibtH
	MdAgF2BwOGD5PA6aOpLYyITV1G5To2doIaaQ1vqWZFjCkoKdcbBakqq25yJAMb6UvwlkVazuKsz
	hgzhOfTRmMKyayqBHpdVHr18duxKQXAU8vYAVwebQS5lWlSFox5Us/tbi1mp6rpMtOfyQ7m4QGq
	qSP19WeSk56LH9jVDiSbEHi2xcIRv1F891TlbOGeoH7ZYOEDwf00uIimBoOVJCu6ZxBqcYhgqg=
	=
X-Received: by 2002:a17:906:9c89:b0:c3f:dce3:20d5 with SMTP id a640c23a62f3a-c52621ff886mr781004066b.22.1796701132927;
        Mon, 07 Dec 2026 19:38:52 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b381f73sm483469066b.22.2026.12.07.19.38.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:38:51 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Florian Westphal <fw@strlen.de>,
	William Tu <u9012063@gmail.com>,
	Meenakshi Vohra <mvohra@vmware.com>,
	Matthias May <matthias.may@westermo.com>,
	Mazin Al Haddad <mazin@getstate.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v9 4/5] ip6_gre: use the inner protocol for ip6erspan xmit and the MTU floor
Date: Tue,  8 Dec 2026 06:38:23 +0300
Message-ID: <20261208033824.215908-5-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208033824.215908-1-littlesmilingcloud@gmail.com>
References: <20261208033824.215908-1-littlesmilingcloud@gmail.com>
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

ip6erspan_tunnel_xmit() still uses skb->protocol for several decisions
after the inner protocol has been classified. When skb->protocol is a
VLAN EtherType, a tagged IP frame takes the default transmit path and
the inner IP length is skipped when setting the ERSPAN truncation bit.

Use payload_protocol for the inner length checks and for native
ip6erspan transmit dispatch. Tagged IPv4 and IPv6 now use the fixed
or inherited traffic class and the configured or inherited fwmark for
the outer route lookup. Tagged IPv6 also honors flow label inheritance.
An AI review of an earlier version identified the traffic class issue.
In a VM, tagged IPv4 with TOS 0xb8 and tclass inherit went from outer
traffic class 0 to 0xb8 on both ip6erspan v1 and v2.

The native IP paths also apply the configured encapsulation limit when
enabled. Emitting the Tunnel Encapsulation Limit option adds eight
bytes of destination options and reduces the available MTU accordingly.
For tagged IPv6, decrement an existing inner limit or send ICMPv6
Parameter Problem and drop the packet if the limit is zero. The loop
check also drops tagged IPv6 whose source equals the tunnel remote.

Use the classified protocol for the minimum MTU in ip6_tnl_xmit().
This also affects ip6gretap: tagged IPv6 now gets the same 1280-byte
floor as untagged IPv6. On -EMSGSIZE, ip6erspan sends Fragmentation
Needed for IPv4 and Packet Too Big for IPv6. Oversized ARP frames
with and without a VLAN tag were dropped in the VM without calling
either ICMP handler.

The advertised MTU can still be too large. With native ip6erspan v1,
underlay MTU 1400 and encaplimit none, the tested base
(3a3cf3118f1f) and v8 delivered inner IP packets up to 1330 bytes
untagged and 1326 with one 802.1Q tag. One more byte was dropped in
each case, for both IPv4 (DF) and IPv6. For tagged IPv4 the tested base
sent no Frag Needed to the sender.
With v8, a tagged IPv4 sender received an advertised MTU of 1338;
retrying at that size produced another Frag Needed reply. The tested
base already advertised the same oversized MTU for untagged IPv4
and for IPv6 with or without a tag.

Signed-off-by: Anton Danilov <littlesmilingcloud@gmail.com>
---
 net/ipv6/ip6_gre.c    | 10 +++++-----
 net/ipv6/ip6_tunnel.c |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index cc3aa76e37a3..69f5452f27fc 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -1011,11 +1011,11 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
 	}
 
 	nhoff = skb_network_offset(skb);
-	if (skb->protocol == htons(ETH_P_IP) &&
+	if (payload_protocol == htons(ETH_P_IP) &&
 	    (ntohs(ip_hdr(skb)->tot_len) > skb->len - nhoff))
 		truncate = true;
 
-	if (skb->protocol == htons(ETH_P_IPV6)) {
+	if (payload_protocol == htons(ETH_P_IPV6)) {
 		int thoff;
 
 		if (skb_transport_header_was_set(skb))
@@ -1077,7 +1077,7 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
 			goto tx_err;
 		}
 	} else {
-		switch (skb->protocol) {
+		switch (payload_protocol) {
 		case htons(ETH_P_IP):
 			memset(&(IPCB(skb)->opt), 0, sizeof(IPCB(skb)->opt));
 			prepare_ip6gre_xmit_ipv4(skb, dev, &fl6,
@@ -1122,10 +1122,10 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
 	if (err != 0) {
 		/* XXX: send ICMP error even if DF is not set. */
 		if (err == -EMSGSIZE) {
-			if (skb->protocol == htons(ETH_P_IP))
+			if (payload_protocol == htons(ETH_P_IP))
 				icmp_ndo_send(skb, ICMP_DEST_UNREACH,
 					      ICMP_FRAG_NEEDED, htonl(mtu));
-			else
+			else if (payload_protocol == htons(ETH_P_IPV6))
 				icmpv6_ndo_send(skb, ICMPV6_PKT_TOOBIG, 0, mtu);
 		}
 
diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
index 931911b5e8a8..3d8b2d5851ef 100644
--- a/net/ipv6/ip6_tunnel.c
+++ b/net/ipv6/ip6_tunnel.c
@@ -1227,7 +1227,7 @@ int ip6_tnl_xmit(struct sk_buff *skb, struct net_device *dev, __u8 dsfield,
 		max_headroom += 8;
 		mtu -= 8;
 	}
-	mtu = max(mtu, skb->protocol == htons(ETH_P_IPV6) ?
+	mtu = max(mtu, payload_protocol == htons(ETH_P_IPV6) ?
 		       IPV6_MIN_MTU : IPV4_MIN_MTU);
 
 	skb_dst_update_pmtu_no_confirm(skb, mtu);
-- 
2.47.3

