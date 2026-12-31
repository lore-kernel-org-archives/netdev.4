Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703257;
	b=mCFd2dR/eJAbVK6F+oBbqWTHOnU9zyKbE8OGAoanCW5UfaIyMgaTPhdZa/3dw/0byO4v
	 inNEh+XWYx6/H69TCAAr1S68meXVNTKqXKjfXBIE7y8mLF2uoOR8hKiIofdc0s/FqNFPK
	 s8LLh/LLwgIbb3vMRaVzF4iSACsqnYBl2zw1Kcjnwya6p8aWXBSYGJtuxB/WmjDefe202
	 XIqxA0AiMzprFfYefKE0y9GNGjf7gtKU8BCQ1hVWjegh+2Qa/1dx02VNcTULf3ZBVU2io
	 BXEg+cg1glDREGQYZNwNVOnPTy7Wj/nWrsm6kMylTvUvgTJWRyERtruwvKPF6LprVPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bs2JG+mJqwGh0Z92Ij2cnoLX60Pra3czB1CrYKhtGiw=;
	b=GxPp7Ts32Ma0DEWuNMw1btIAg0mkxxZkergMRqqE7I+kgsf8PkmQOc1vV3Eg1HgNsNgu
	 pPbQLJmOFwX+0VAyHPEBJw5Bmw4sulI130wyQ73c+rZkwryB+zB8yGMHQWGsnkKAExwM0
	 3nVR4uzawQXz3oFLFPzIkcZB+Tc/97AhDHGpgS6UhuaOixzLkrvR3WVKmZhquY7ZWAoi9
	 X3S9NtZMi6XzTeXDOWF7FIM5nNG6gWVIj1n0dQRB9Q2mT4m/BZh0047bGwY2re+lS8Vzm
	 hurUuPgm4IkIGKIwhcJCLWIHrRL8TydBA3g9AqlfDrfr5rKw6WoSWaXMFuy6O1plftg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRDnD00v;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB74606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB74606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRDnD00v
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so3258115a91.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703255; x=1799308055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bs2JG+mJqwGh0Z92Ij2cnoLX60Pra3czB1CrYKhtGiw=;
        b=FRDnD00vs5CixUqI/q+bPuqY5b8K6zh8k4Lc3uWBgUTR7GArYzrsXDJxEZDz4adyJ5
         4yiQtMaiX8/wi9r4FzouUZEO7oglM3tqnhXmpx1wnFrArucx07byk/kQVj5Ddm2ayByC
         oqNtzDoDtmKAI1APbgC4PT+2O8o+OR5OgsCBbiegropsmZO3INEg2RPPrL7xjZbAQYyq
         qtb5yvFJJtwixpjYB3RbT5Qkoxbf8zCw78sr7X8YNlrY7dLR6uetyvvD/ZBJeq7bYjSM
         4UjCKan0tpiZGfu47yk5mR3maoV3Cof+3NWb+MNYXFD5m83rVeKOwbgKDp2HUjINxTED
         M/9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703255; x=1799308055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bs2JG+mJqwGh0Z92Ij2cnoLX60Pra3czB1CrYKhtGiw=;
        b=JPDDIIocPSVSOdq3EnJnE2zl4WSCSlTiKUO8ovocT9h7IYxv04Z5h7XdLg2a83P/mf
         n/1QXCGGRXwKo0gIXqGlzcIdQGMUYC5xSZVGVu+gHNg8e+u7+da4/MXgQqAMYKJAOH2t
         Cg0MGDNNNkscKuqyv/vBo7Ag9L4cXNkUd32T2fZEmSFpj8TSaEHsh2P6UI66TWWhuRBj
         dq/rF2kQNx331XRok+AXbv8jZwZqBHMYHcOTZQGWkpY3JcT/N9WfRzGO2Vrd3e8E8KVx
         4CjS4KhllcVA4JEXQaPdnztxW4aMViLKAXwqLVHR7NE4M+9+H4quI1iSkFmHmXa4JAJo
         UmJg==
X-Forwarded-Encrypted: i=1; AL+hErFyH84VTsmumOeCEoeQGDz66oUVbfqVGkc2IYKOWrX90+ouCRhrTu7knJ0kS+XybynRbyUeVp0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF94TNFlk/NxVQP76ZlMCBOD4I/qtGYlEa0fzUY1xnBwUOFdDbX
	NnRO+KA6HR1wqyQ8jav8nevnzeuQXf4B1x5BfUp4rSarIgIUBeBZdGo=
X-Gm-Gg: AZFdTZe8S72brF+3ASblTL3dJnjcq5XQm8EPR8kq4/jTRXupGUH4g+O0++c5BWmPfQ9
	avO8BjUOZN4gJRSC6myqfnSgBLw8/nClERhcHT/hP/zgt2mj60uS0F7AaqMeTM6JXUKB62GOuqT
	GqnSuhxRi432CQLT8gUGG4eJUMsGQhG5iH64TCZpQYKR5V+ngigodY/GBuTu7JY+of53Q+x10Sl
	2U3goINouTvG+y4kLEb3lh0Ef+M3poNCd+IO6NLz7/6xmF9mbeJixq7muK1+4k+/Rv7tbwIMIRy
	YUpc8UrCy54b0zM0zXHdEaVfjySrT3/oJnvRGJjPlRMI4/KY0lcogzUxJVvMh9RYAjJQ1gn9Ent
	qlZUbIaJKPnD3GT/wFmPFp6n4PDRJqYDsb/xmhsf8AN4WW2+7jno2AbkOh0juGx8Gl9ovAUN6YD
	rx7fU8x67M/7oSRyUzXkdXcBNO5OQFzgbYwei7A16cjWIefh+mkx47zcArGpJ2AKMnp4xtd9KSi
	Ac6saE1xi1XmPTDjVuVvvMIoxLtFNjgZaTfO0t6XtQTTZQ7jtlErqTGIkeZgbnkIzKuK87adDzi
	vOlTJeBpgiyHcgYq6WI055Z0D/EkXdQxCRnKvLMyGdtmGpc4GxLZ2vjJrS7WY7AIWk9LRlTif94
	beoj2aJTvC5d5
X-Received: by 2002:a17:90b:1c08:b0:3b9:70bb:e858 with SMTP id 98e67ed59e1d1-3bbbb7bdd27mr18966195a91.33.1798703255285;
        Wed, 30 Dec 2026 23:47:35 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm21253389a91.2.2026.12.30.23.47.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:47:34 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec v2 1/2] xfrm: reject nested ESP headers in ESP GSO
Date: Thu, 31 Dec 2026 16:47:25 +0900
Message-ID: <20261231074726.2740709-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The transport and BEET mode handlers pass the packet to the GSO handler of
the inner protocol. If that protocol is ESP again, esp4_gso_segment() calls
itself and handles the payload with the xfrm_offload and the state of the
outer header. A packet whose payload is a row of ESP headers with the right
SPI recurses once per header until the stack overflows:

  BUG: IRQ stack guard page was hit at ffffb019400f4ff8 (stack is ffffb019400f5000..ffffb019400f9000)
  CPU: 1 UID: 1000 PID: 63 Comm: exploit Not tainted 7.4.0 #1 PREEMPT(lazy)
  RIP: 0010:esp4_gso_segment+0xa/0x550
  Kernel panic - not syncing: Fatal exception in interrupt

One nested header is enough for a crash in BEET mode. If the inner packet
has IP options, xo->proto is IPPROTO_BEETPH and stays that for the nested
header, so xfrm4_beet_gso_segment() takes payload bytes for a struct
ip_beet_phdr and pulls up to 2048 bytes:

  kernel BUG at include/linux/skbuff.h:2849!
  RIP: 0010:esp4_gso_segment+0x79c/0x7c0

An unprivileged user can trigger both from a new user and network namespace
by sending such a packet with a packet socket (PACKET_VNET_HDR) towards a
BEET mode SA. My reproducer also routes it through an SRv6 encap and decap
first, because otherwise qdisc_pkt_len_segs_init() drops it.

There is one xfrm_offload per packet, so a second ESP header can't be
segmented correctly at any depth. Remember that an ESP handler has run and
reject the next one.

Found with an LLM-assisted code audit. The single header case was pointed
out by the Sashiko review of v1.

Fixes: 7862b4058b9f ("esp: Add gso handlers for esp4 and esp6")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
v2: reject any nested ESP header instead of limiting the depth, new patch 2
v1: https://lore.kernel.org/netdev/20261225080419.201388-1-malhyuk97@gmail.com/

Tested on f69035c81d74 with both patches. The row of headers, the single
nested header and the extension header from patch 2 no longer crash. An 8 MB
TCP transfer arrives intact in transport, tunnel and BEET mode with IPv4 and
IPv6 inside and outside. For BEET mode this needs "xfrm: set the inner
transport header in BEET mode" from Julius Bairaktaris, without it mainline
drops the packets before they get here. I only tested the malicious packets
on the IPv4 side, esp6 has the same code.

The reproducer is available privately.

--- a/include/net/gso.h
+++ b/include/net/gso.h
@@ -21,7 +21,9 @@ struct skb_gso_cb {
 	__wsum	csum;
 	__u16	csum_start;
 	/* Number of IPv4/IPv6/NSH GSO handler entries for this packet. */
-	u8	recursion_counter;
+	u8	recursion_counter:7;
+	/* Set once an ESP handler has run for this packet. */
+	u8	esp_handled:1;
 	/* Max MSS segs per output skb, 0 = no limit */
 	u8	max_segs;
 };
--- a/net/core/gso.c
+++ b/net/core/gso.c
@@ -121,6 +121,7 @@ struct sk_buff *__skb_gso_segment(struct
 	SKB_GSO_CB(skb)->mac_offset = skb_headroom(skb);
 	SKB_GSO_CB(skb)->encap_level = 0;
 	SKB_GSO_CB(skb)->recursion_counter = 0;
+	SKB_GSO_CB(skb)->esp_handled = 0;
 	SKB_GSO_CB(skb)->max_segs = min(max_segs, U8_MAX);
 
 	skb_reset_mac_header(skb);
--- a/net/ipv4/esp4_offload.c
+++ b/net/ipv4/esp4_offload.c
@@ -220,6 +220,13 @@ static struct sk_buff *esp4_gso_segment(
 	if (!(skb_shinfo(skb)->gso_type & SKB_GSO_ESP))
 		return ERR_PTR(-EINVAL);
 
+	/* There is only one xfrm_offload, an ESP header in the payload is
+	 * not ours.
+	 */
+	if (unlikely(SKB_GSO_CB(skb)->esp_handled))
+		return ERR_PTR(-EINVAL);
+	SKB_GSO_CB(skb)->esp_handled = 1;
+
 	sp = skb_sec_path(skb);
 	x = sp->xvec[sp->len - 1];
 	aead = x->data;
--- a/net/ipv6/esp6_offload.c
+++ b/net/ipv6/esp6_offload.c
@@ -260,6 +260,13 @@ static struct sk_buff *esp6_gso_segment(
 	if (!(skb_shinfo(skb)->gso_type & SKB_GSO_ESP))
 		return ERR_PTR(-EINVAL);
 
+	/* There is only one xfrm_offload, an ESP header in the payload is
+	 * not ours.
+	 */
+	if (unlikely(SKB_GSO_CB(skb)->esp_handled))
+		return ERR_PTR(-EINVAL);
+	SKB_GSO_CB(skb)->esp_handled = 1;
+
 	sp = skb_sec_path(skb);
 	x = sp->xvec[sp->len - 1];
 	aead = x->data;
