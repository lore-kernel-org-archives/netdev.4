Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598306;
	b=tv7RPdTE4x3YtPAOQydRwcAkaG9l6FyKRrznl7LRnYY6zglDRIDOyJMNVUiEo8sZRRNV
	 j/2JcnPG6yIbl7nCoMCu10RuGvaAUaq+sfGz31WiI2ip7qPE1CBcfMVEZ032tIeAbe40e
	 QQ97Pbhj0tJdYEMjiK8qA3dTohb3xJzZJgD0XleHcP63AZbpDsleDnYp/QJMvqMX4My0p
	 Ctnf2NjAyBXnophPkUa0pM/4+3o9zodr2K0qkEsuGA4eUllJZ1Ma9Pe7E0PzUq4HNG7uD
	 X1Ry13/gHLzrh/ThZXeWvMsU86ODQMg0PqVHHeRHBsaO7u/C6C3KT9avTFbi1PB5N+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0OeJJS9+L4020J5AsN9+BJUPcLK4Lw0hRnWadkiNfPY=;
	b=2BMXXtIP2VUgHr9GljUgp89qUW4+1GyaX3i06laSkiEdSgqb3cSMBIBIANmrNClEBZIX
	 dSiXc43+ejP0DsEJFbCzFVGkXHOfm8iIr2dL+hVkOBh7cMxZ+SHHN4DsYVgCYoZeA1SBn
	 Tcs0MEx75RfJKX+IC+2I7A77IW444IlETHu2caxDKrj80RynPbiW6S1B5YbtySuHgjx6Y
	 Pc30EXShSOLgy1ZHz7HpEHJ+vZEk9uhstwC2xj9y+dIeD32Ss6WwEYarMKAMDfkeWUCt9
	 BQu9Q91oN0/CWKXWF2AiWLEB8dLb3RWpEDDWbQnOLYptQFRJdfzNO3CAmJr/aFYXrcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ml0mCq0s;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AB6606A334
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1AB6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ml0mCq0s
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5276c2a802so175666966b.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598304; x=1797203104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0OeJJS9+L4020J5AsN9+BJUPcLK4Lw0hRnWadkiNfPY=;
        b=ml0mCq0sxx66hrVxOP9HqTSI69B97jEFZ+lr/WNqJGSmDBq3FJ+FShbNfQ43kj5AD0
         jwQSJGutHIrVc4DaWeNdBeln4Iny2hw8A/qx2aKzUIB+UE+aEHM6Ky6UkMb8Z11PF4VK
         JIvHZqa8F4De1vmp/ThJJBouOCHZjuYmqRIiW9JyhLGqXztAHw/yO8SUKwDzmGhy7+q+
         syoOf0Skyq2xMYwGW8lN3vlBmzUEka1wxz0hXyuQ/Y2tXa+3jmMYYbWvM8CiLHALYILy
         CNgZxX932rI6AsPpqFCWGTszDeuMX+MrMeFCwS59Rh5wb/INBJbhR32XjKz8Csop6wSe
         yNEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598304; x=1797203104;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0OeJJS9+L4020J5AsN9+BJUPcLK4Lw0hRnWadkiNfPY=;
        b=eJ7rt/0At7u56uAMYgRsQ3b7sm8eSXAWQ9OxG4UIv4vC1EwVqzlNLJzg3XkuHRxGE8
         xFtaofE2qwfQYg4ahd08onNwgG604MOBsGK/z7rIaRVlxeba/6VTytQewIHTvsxpINlI
         XYDFCbg7w62AHnzMVfeMXqmaZj4aH8wToLVAGsB+NVTAM75tYJFc18UO7OLjgXzi3vQF
         TXrc7GnolqAQuThf/QDZe2DhahLM9VBh7nTK5HiN4Vr0rdSwFtyRQDAC9F8AMndcpwcG
         bvvxmD21OVTS1d5Sq7/qYtf8tb3D7nYzKcgn14tXeUxMmqpe/BO0W6+XLLg7S+igfb9/
         ZguA==
X-Forwarded-Encrypted: i=1; AL+hErEMFVK9Opc0lLkLMh9UC+LYJZceC7AIcfaE8Tp8S6aIFrl1vnKbTQgTZvFpd2FyKstTGsbaIdw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HFS2Cbz+QnJ3NPAa+0U8RWgWgR1tYr5J2lwIBO++tfaWvcySM
	vUsvJUyDfvSrklNg0uExs47n/8DAiWgutvIpNgq8FGoz3SDNlARbpFQ/9gMPm2xVFg==
X-Gm-Gg: AZFdTZcYzU4PoKC3EcVyF3RGIoaE0v4CbBt9Igm929aMdia+JXih5Z7iD6urxYTQZro
	2mujTUQhjwlRqvoirLwklHcAaolqk3S0G9+MOGzMrm6RcdHzjaMd6GjQG+1Aa5YjtKtBdCtF61B
	Wot0uCMaSDHg2Be9dET20odRFwDn0gP+8Ygog3SpZiA8rozHV4GBSA5nwVoLTB1s4uCAN9tpGra
	ySU13MODQt0CI2iuHyv46/k6KEwjEpxBtpLoGp+P6tAR8ZIP2IXKqwv1KdcAF43J1RNEBHWeDRY
	UBkv1Cl/1Mhj3pY5ZnbwL8RB6eqSLRoIONRH4rxcTH4ZKk1loXJU90x/0WmNYOmJMqDd+32msmw
	86gcTvEDv87rpI/0KfMXZkS3cRmRSDSQeooRNat+vea40AKCTaCmiROGv/2M2HZX3IVNvstL5GN
	ZllVqLBRPSpDlb5jivTqWUmkPgzNXFmhiXuG85m/2cpOse82ASN1EZCeAkUWcpyt2t/C86WwdAk
	nk5TO6DRAPoRT0n+QJ8cnNYi5obeDKeAEKoqnef17TxzMD6OxxsIuf3Hf1LAAJ49ismvYO9qUKO
	smD5POD4emrev5nFb+b6pep1P/Cdl5xK9wtRyr21ERcer/Ic/YEoFBJd7BLyS2kbCyA+FJsQTXI
	g1TEIbyYFAjnnf2zF3YhV5fO+Kf6AB3MsyWoUg9QtFFNA4oMR0ktC8JOk1rGJ1cAM0NgUxdqCOb
	UyPq40xqo8y5xJUKJNjFu5GN9ROuWT8B3c3bLLM2/SmzMrG8M2TzxiQDNOAtcLtmZJk3IoHB+AV
	kl2hXuOjS8UjIw5eFeDVxJ41FG7naDSWcMjEklsaC8jNcsSmpELEqfZ1eO1IWjq3+ybe+12Pj4I
	gdGUnugTIuP2c6zBdnuyrtspK+3tZBf/Ks5i08H/mORW4sL732nQZ+O79/cP8SnAAw==
X-Received: by 2002:a17:907:3e2a:b0:c55:416a:a908 with SMTP id a640c23a62f3a-c55416aab51mr252860666b.19.1796598304431;
        Sun, 06 Dec 2026 15:05:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380300sm373150466b.23.2026.12.06.15.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Ilan Tayari <ilant@mellanox.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: set the inner transport header in BEET mode
Date: Mon,  7 Dec 2026 00:05:03 +0100
Message-ID: <20261206230503.627379-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

xfrm_output() marks a GSO skb as encapsulated whenever
xfrm_dev_offload_ok() accepts the state. That covers a state bound to
an offload device and also every ESP state without one once the ESP
offload type for its family is registered (esp4_offload/esp6_offload
built in or loaded): xfrm_set_type_offload() sets x->type_offload for
every new state, and xfrm_dev_offload_ok() returns true when no device
is set, so the packet takes the ESP GSO path in software.

Transport and tunnel mode save the inner transport header for it. The
BEET encap functions do not, so inner_transport_header keeps whatever
the skb had. For a forwarded TCP packet that was never encapsulated it
is unset, qdisc_pkt_len_segs_init() gets a negative inner transport
offset and drops every GSO packet as SKB_DROP_REASON_SKB_BAD_GSO: TCP
over a BEET SA stops as soon as the packets are GSO, with or without
crypto offload.

Save the inner transport header in xfrm4_beet_encap_add() and
xfrm6_beet_encap_add() as transport mode does, unless a tunnel layer
already saved it.

Fixes: f1bd7d659ef0 ("xfrm: Add encapsulation header offsets while SKB is not encrypted")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Found while chasing GSO drops on forwarded tunnel traffic. Tested in
QEMU with network namespaces on net 6902a2bb708c: a forwarded TCP
stream merged by GRO into an ESP BEET SA, once offloaded to netdevsim
and once with no offload device. Without the patch both GSO packets are
dropped as SKB_DROP_REASON_SKB_BAD_GSO in each case; with it they are
segmented and handed to the device.

I used Claude (Anthropic) to help write these patches.

 net/xfrm/xfrm_output.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..e52d924fe8798 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -230,6 +230,10 @@ static int xfrm4_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	struct iphdr *top_iph;
 	int hdrlen, optlen;
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	hdrlen = 0;
 	optlen = XFRM_MODE_SKB_CB(skb)->optlen;
 	if (unlikely(optlen))
@@ -367,6 +371,10 @@ static int xfrm6_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	struct ip_beet_phdr *ph;
 	int optlen, hdr_len;
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	hdr_len = 0;
 	optlen = XFRM_MODE_SKB_CB(skb)->optlen;
 	if (unlikely(optlen))

base-commit: 23e2765f3805a334b6b6dda454df2ff7b7cb1889
-- 
2.53.0

