Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739744;
	b=Y36ERPPhopdpSf2TF1hHoiVSXJCyrXGb0JyAbHCxdw+P2crTmO44EWjJ/7Rm/vcWDSIs
	 PqJ6IXMXYZ5QHWGJU4icazizmhqYrrjCh0+wN69ZzCpEqR4/r7a0EZLBDTpQndJ5ebkiX
	 lJrbvKlSw6CHEu/4I/87oyRq+JalfGb0xTGNzp5bjpSqYDPuw6W+lH9+F8y42Bi70vyju
	 ztg32n4z/62xfPkOyJkdGIayV2cIZVbgTbGUEJMQPjFGS/cJGu7NSONkVWt/ZCfUS3c6u
	 xruAWxOoWRRJNOmSo+TvUZh2WifZqqZOLO4kyK6rReDU2xVQsC1Btr4p9nC2+1vqPMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KI+B6ttO621OHDNRPg64lVv/EMUfvHI6fB7n0Xxw7V8=;
	b=5SzrspaT1f7vyneO3uvrFQ+EjRtENg/+VRdEeRrmWhTsK6TRjCSe2TtO8mTgL4WzkRZl
	 q8tuU7bmopFg/6EhzqlsLzWg2cxoJotkp5oKCm8bZyyJITi85NwP91HRJVJRvG4S9tjKY
	 fb5wEaYem9+12VTItb/QXvUysU3hAA8XWWHm64jh5PI2bgYHqc8nCIBFkDVkKnFWHkdgM
	 ttodySaoevZup8f1LVRPjuWq7CX01qcG5iiHN8HvPiRwalKljNCSkY6gT8t5HUT1oyYv4
	 Rwo3d5OrzrMvzrFRofETFE13Jat4Ea+Zm7trtb2ndOfH2300FTDJoc59vPPhKAhB5yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFCaDbgs;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDA9606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FDA9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFCaDbgs
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso63205765e9.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739743; x=1799344543; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KI+B6ttO621OHDNRPg64lVv/EMUfvHI6fB7n0Xxw7V8=;
        b=bFCaDbgsGAx8u6DebPa5DFNq4RsRtcUqMy3t9pXt3JlotgbyQQd4ZgE/P+UuJwd7qe
         5vFg1NeoLCpvlwJrjo4uBND3k5Qm5fGIHji9+qk57cAXckaylPwOSO/N7VniX/839hoE
         ZAIm65h9NzOybn4Z4i+AToT0B644s7bMj3vcd/VNZjEecbVunEfgF5qe6T8SMVikeBD5
         wX4P2QwI1ttYEVBicPyRIpzyG1nv+vvnzhJNeX+4sUWW1ulcJ5cbT9PkutQW/x0Oc+2m
         t2ZvwQGlX1uv3ZNCQRYiTm7vF96mVnemGCTEGGY63bv8e0ti/6//MuiVY0lb4WJGAKNu
         Tl+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739743; x=1799344543;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KI+B6ttO621OHDNRPg64lVv/EMUfvHI6fB7n0Xxw7V8=;
        b=hTYG9kR2GqVoEIwDagqANuDTjzuTC7DEGmbZ533mOrKAw8LWtmZhJE4yi7nK4pH5O+
         yyAbHZbrG9nhOzNONUzkljMhqL4GEuheUwNK/6XLYnkPA3WOrxmyBFmk1lMjcVc4kNgI
         +hTeZBuSo64nvDqB/OzI4zDLtmTphUiSFWcMDMLkf0yi6HZ5m8jlVXPBQdjuxR3esfXT
         w6OEmi7DZY1kurAl0m4CHOpufCYSVTrlIylyc6Ef2GcrjBzsFLkXVaMrdETcWm1UlJS7
         ZB7yQ1iTK9+kgipANNdA5M408JPFU9/jpkXt+PM84qKTte48gK12CmKPl5a/lJ2WiUrp
         RZVw==
X-Forwarded-Encrypted: i=1; AL+hErEhBoiiq/6CtF/IQ4fggpBjyaNTVWsXRkw2ZooDX/gV5M1gPFkqyByBKHzC9UBmJ9RSlN2zIfQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3rsR9hZtZhd4gbr2RsL8gqHQbcbkQSqMhSej+p7RP6Tv8Ne8x
	UjMwPzU0VhZqp62IUQ2OfWIDhhF911D25LuqadE1E/tbUHqKkwXzIG1l
X-Gm-Gg: AZFdTZfzAHaYepARqVEGXvFJiTHgOHPBvn3u6bikUrc5DFVCGKWsAk+33vfQFuQ5Wuw
	bgWKK7yBl8cZpKop0Qfj0tsS8cuLehnhyI4T5wDYhE4m2eInawtInMyGrZj7Qa7iCI8/F3rQdOV
	5v6srdwhU3nOXF77eKeN0d4Oq/he/JEU1d1RfanB8nC3tT4j7zHP44glvfchUHb0WOUWxGcRHEn
	G86Pi4i8KZuU2c8Dj0xiEycHI4VAiIB5X5abtTBylBeTEoFlox2OWXKk32Tf9a8fYq+7Yu8gee/
	xxIsuFP2E/ZNcZ5gzniAirZ9f4OE1cEWqzkOCEDjZaNwCOasdXLfoNEwLRgekJGlaQtMiF3dGu6
	xfDVNYdKU1lzi5rxtHZZ4P47PhIt/rtm1litxe1NunK1HZVKjJ5jLy7rbyZwFSkK+II6mnpp1LX
	klZDbunFES5OSxk52G/MTbidtA5Gj0m+lQZWfQAf48INwvrN1C6spIwCcrb/02G+y7kiCYW9Ojw
	pZcR+dHiIiHCSC7RPimPZ94yHxYy+8bXEua5mZ1FrqeZgUyHISXYzWgMjgGeqiS+APyGcrw1j08
	bXQVs4d6k7iwDDdz6pGXcV0dB0kM+WWrxg+1VhpHdeRbnmm2
X-Received: by 2002:a05:600c:4e88:b0:4bd:bb06:c60b with SMTP id 5b1f17b1804b1-4bdcf8bea84mr506797205e9.8.1798739742536;
        Thu, 31 Dec 2026 09:55:42 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm641499755e9.3.2026.12.31.09.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:55:41 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: stable@vger.kernel.org,
	Mahesh Bandewar <maheshb@google.com>,
	netdev@vger.kernel.org,
	Matteo Croce <mcroce@redhat.com>
Subject: [PATCH net v2 1/2] ipvlan: pull the L3 header relative to the network header
Date: Thu, 31 Dec 2026 20:50:59 +0300
Message-ID: <20261231175502.432864-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231175502.432864-1-omermetekaya0@gmail.com>
References: <20261231175502.432864-1-omermetekaya0@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ipvlan_get_L3_hdr() uses pskb_may_pull() with L3 sizes. All transmit modes
call it with skb->data at the Ethernet header, so the last 14 bytes of the
L3 header may still sit in the frags and stale data past skb->tail is
parsed instead. The address lookup then fails, and in private mode the
packet bypasses the isolation check and reaches the other slave through
the lower device.

Use pskb_network_may_pull().

Found by Sashiko. Tested in QEMU with 5000 byte packets that have 14
linear bytes, sent between two slaves in private L2 mode: 10 of 10 were
delivered before, none after the change.

Fixes: 2ad7bf363841 ("ipvlan: Initial check-in of the IPVLAN driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v2:
- Only the commit message: all transmit modes are affected, and the stale
  data is past skb->tail, not in the headroom

 drivers/net/ipvlan/ipvlan_core.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ipvlan/ipvlan_core.c b/drivers/net/ipvlan/ipvlan_core.c
index 9bdfe403bb..685b101dc9 100644
--- a/drivers/net/ipvlan/ipvlan_core.c
+++ b/drivers/net/ipvlan/ipvlan_core.c
@@ -154,7 +154,7 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
 	case htons(ETH_P_ARP): {
 		struct arphdr *arph;
 
-		if (unlikely(!pskb_may_pull(skb, arp_hdr_len(port->dev))))
+		if (unlikely(!pskb_network_may_pull(skb, arp_hdr_len(port->dev))))
 			return NULL;
 
 		arph = arp_hdr(skb);
@@ -166,7 +166,7 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
 		u32 pktlen;
 		struct iphdr *ip4h;
 
-		if (unlikely(!pskb_may_pull(skb, sizeof(*ip4h))))
+		if (unlikely(!pskb_network_may_pull(skb, sizeof(*ip4h))))
 			return NULL;
 
 		ip4h = ip_hdr(skb);
@@ -184,7 +184,7 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
 	case htons(ETH_P_IPV6): {
 		struct ipv6hdr *ip6h;
 
-		if (unlikely(!pskb_may_pull(skb, sizeof(*ip6h))))
+		if (unlikely(!pskb_network_may_pull(skb, sizeof(*ip6h))))
 			return NULL;
 
 		ip6h = ipv6_hdr(skb);
@@ -198,7 +198,7 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
 		    ip6h->nexthdr == NEXTHDR_ICMP) {
 			struct icmp6hdr	*icmph;
 
-			if (unlikely(!pskb_may_pull(skb, sizeof(*ip6h) + sizeof(*icmph))))
+			if (unlikely(!pskb_network_may_pull(skb, sizeof(*ip6h) + sizeof(*icmph))))
 				return NULL;
 
 			ip6h = ipv6_hdr(skb);
@@ -206,8 +206,9 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
 
 			if (icmph->icmp6_type == NDISC_NEIGHBOUR_SOLICITATION) {
 				/* Need to access the ipv6 address in body */
-				if (unlikely(!pskb_may_pull(skb, sizeof(*ip6h) + sizeof(*icmph)
-						+ sizeof(struct in6_addr))))
+				if (unlikely(!pskb_network_may_pull(skb, sizeof(*ip6h) +
+							    sizeof(*icmph) +
+							    sizeof(struct in6_addr))))
 					return NULL;
 
 				ip6h = ipv6_hdr(skb);
-- 
2.43.0

