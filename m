Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884469;
	b=AH4T9L1rxN34GWD2URzyL/UooLUqa2QnoYvGFjwIe3uc/8qATgLcfpjxgS2sqZCD8nZC
	 cC+SV5SoJWLwgak4LJO6LAl6SqzWP6BQO3w9FlEf6pwmnYLvPsYHk6TTL9mb3ATq4xBSH
	 0ev69lRSYzDbhpDqLRi4S++6rS864hegKmuefsY2h6fHOg8WZ0oFDYApQHUbAC5PXWar2
	 9+MnEIMOvd9BAs4XJgKpwa8bYU3pyqOZ+Kpdu7auhgxVq7N0KIq7bKwjhV6ArGpIzDN+g
	 zfjZena3NWBF/YMLOvmvu1rFKZfOFK/BExGYHOiyg/nHqKqWrg9EH1knARBqBtu5ISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yy+FaydzDr9SiWrHW3qcDFSD43p28NkuieecsfgB/sA=;
	b=PlKnWKUpYxd3TDKG39WKIxpDdvRqkpCoA7z/HQiwQzld16GASZ0PngwZ8/rDC4HXNPQN
	 /Xz7y/VVj6Rk/992LvPqCzqXCRGDttYvVQIcoOT4NzGck/VLWIZLMYXfa5K10lBgbTum+
	 Tyny8ii3hRxp07xA22uc3ClXpth7KVYIxFGR+umme92jVsKcjvZVjfGoVsb0EEu5Gki64
	 OF4YtLaN40IJr2sNAOezdPOqpJXNmsSUco4IUlVHjMegp+Ujvl5l9sowCf7LNiqWlrIaP
	 05/UeNID79jWv0VPdjztdbGHzcQZyozl7oQ1P37K3Dk4a/ysNYcy0gdJfLQVKPwftKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="MMYdeRM/";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22742606A31C
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 16:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22742606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MMYdeRM/
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5126505cb3so1192597866b.0
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 08:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884467; x=1796489267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yy+FaydzDr9SiWrHW3qcDFSD43p28NkuieecsfgB/sA=;
        b=MMYdeRM/+J8UplLuxjMoasaoJQd6lfkoNZka733Kac2srhmJb+e++NsLR2eP0LSRBk
         lBmtYN046RHkJYauS7wfqj7ih+KA7wtYOm5NvjQOlIRMY/KL1VK94dDBj/hkpxXc56EY
         akXVTpa4/CGe6g4bIxEVOiAnpE7rxQwUNuB5geGIAOihJVDichru0tW2xxDfLhICjydW
         CsS3TY5ES8e8tnskzrma8NG0u0gw4mAl3b/xGvz2vOuHhF8qbHrvClaVcpK660+zqNFD
         bNCUaELp90JGuI4FQ/1p3i3YzLuoOn2knrv8WwPzlEk6RpjgDYRlJYmqvGGXOFnPdWk6
         eaLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884467; x=1796489267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yy+FaydzDr9SiWrHW3qcDFSD43p28NkuieecsfgB/sA=;
        b=k5NKip5SQo16q8hla8O7SG/axpKGI10MImWlg6gcuqiEfWt/EeMiTs0kY/WCqZe7A+
         5x+Hu/w5LUq6n5zf2YiIJWdkRfBVY/jZA1Oq0YeR4SFQJN/bnxu3nktl/dyDewDLACxw
         FGpOORGK8QsohHq7ajcpNQP/92y1XVsUNeDkNKnrynPKCrHmuG+yheTfmhKaB/TkQLPb
         wU0UN+EG2T2WqrxnaXpukJIonp+fXh6IAmzB4Y7TiFfqRw7RF6ftX7/NCgJ1XXTNSPjK
         RO6KuxKcTNpHnZ4FvYPct3fBtk60fligAGSayXsUyXwoWnLX5p1NqLBbAYbor5ovMnPs
         HGDw==
X-Gm-Message-State: APuU4Z8VEFCnB7zNwWuV8RRNybIbmdTcXOCwo6Qhgr50RYNkfig+1t2y
	7fsftCASioGcnLWn+1NltMHFRPbecK/lUZ+e1hVG0c6dBMZGlpeQkBgg85W6+yApajSrUZFKZrd
	N2iOu9oir
X-Gm-Gg: AZFdTZd6aZ3ex5+zcF64gIYlvKv1geOQtEWrwlHnP71vfBkPgnDV8KRuyrxpkQLFBYA
	zOGds7lt6U+3XzNl61W25Q7N1M85ejr4FFdCTdc/W3qX5+0K+uV5+6g1tMfltt8D78ZWUwS+GTo
	oiO2nqvJM5RA+GRqnhNO2oUIA8V5fNbKhGrzyZcrGLRX4HB7JX+8IhRQorln/WsUYgfP7uoHvDd
	4HZOyUnlV8yJZOcQvqv3Dyk7H26YHqv8DOF2u1uqhlRdxLr6pbqytFvj3e+kmPLM4SBXreO3ADQ
	2/F919AYYsuMnUhfjSrcVRub4lqI6renWD6Ni9nspQr9fu609d198U0va3ifQ2mtx6u31bk9t3R
	0zqmVnnmugzPUHrtM0t9ZX4HuqNAs6umAKySPK1urhl6St2AXV1bGKcOBmhIka1rjNno76NRopH
	qNL3nVaoXOBfXmB9GztQI1hKVYnSpaev8Cy9Y2gfDnqHqqtNl4qdGnh7XrXXYSdCvflINM2pqC9
	+T01d+JrErdxPIk02Ba0kBBoj2mg06+9Ln2JxcUwg+aUOTNIde+iI58lqwqH4Ps1ssn6XOWik2R
	DtwEwpnyAyEAR6lUTH4rhfvpBrLvca5+T6PTRTMfZT4waUGGpS1xXbTawQGflEtWSbTsxCqEonK
	5Vj9yBrZ32y1P+KcvWNz7NmYunjXFLSInvtU5NKjLJjToDZ7s/uxr3bcniKjisKVNOh5VlhahBy
	zZR1QctQ97Yd35nlN1SYOrrRqMlYXG4kiLwo0o1B1ZKtYJpNE1FDa+gjnAlSpRSDXDavBKQS0zd
	GptW3WvAX1vu1mW4bdeYqp/rtlvtWxZ0m88vj00/5inGSScWKBxHoTwjHf36Zy0d62cOIgxWUTM
	+ibbdoZ5zSdpXg==
X-Received: by 2002:a17:906:a989:b0:c4c:999e:e6f1 with SMTP id a640c23a62f3a-c513aca56eemr1720694866b.46.1795884467417;
        Sat, 28 Nov 2026 08:47:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3537sm954356166b.36.2026.11.28.08.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:47:46 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	ncardwell@google.com,
	kuniyu@google.com,
	alice.kernel@fastmail.im,
	wang.zhan@smartx.com,
	marcelo.leitner@gmail.com,
	lucien.xin@gmail.com,
	linux-sctp@vger.kernel.org,
	dsahern@kernel.org,
	steffen.klassert@secunet.com,
	nbd@nbd.name
Subject: [PATCH net 1/3] net: gro: set the inner transport header of encapsulated fraglist packets
Date: Sat, 28 Nov 2026 17:47:41 +0100
Message-ID: <bf33ad6cb30391be0c7f80b4714fd96e9874ebd3.1795884313.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795884313.git.julius@bairaktaris.de>
References: <cover.1795884313.git.julius@bairaktaris.de>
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

The fraglist branches of tcp4_gro_complete() and tcp6_gro_complete()
return before tcp_gro_complete(), and those of udp4_gro_complete() and
udp6_gro_complete() before udp_gro_complete_segment(). Only the latter
two set skb->inner_transport_header when skb->encapsulation is set:
commit d51c5907e980 ("net, gro: Set inner transport header offset in
tcp/udp GRO hook") added it to the regular branches only.

The TCP fraglist branch completes the inner flow of every tunnel that
GRO handles (UDP tunnel sockets, FOU/GUE, GRE, IPIP, SIT, ip6ip6,
ip4ip6): tcp4_check_fraglist_gro() and tcp6_check_fraglist_gro() do not
look at the encapsulation. The UDP one completes the inner flow of a
UDP tunnel socket, whose udp_gro_complete() clears encap_mark, and of
FOU/GUE, which clear it on receive; behind GRE, IPIP and SIT encap_mark
stays set and the aggregate completes through
udp_gro_complete_segment().

Such an aggregate keeps an inner transport header from earlier
processing. skb_gso_transport_seglen() computes the segment length from
it, so the MTU checks of ip_forward(), ip6_forward(),
ip_finish_output_gso() and ip6_finish_output_gso() compare a wrong
length with the MTU; qdisc_pkt_len_segs_init() drops the aggregate with
SKB_DROP_REASON_SKB_BAD_GSO when the offset lies in front of skb->data;
and __skb_udp_tunnel_segment() sets the inner transport header of the
packet it segments from it.

Set the inner transport header in the fraglist branches as well. The
transport header points at the inner TCP or UDP header there, as in
the regular branches.

With rx-gro-list on a virtio-net port of a router with VXLAN sockets,
1000 VXLAN packets per case (outer IPv4, 1400 bytes; inner UDP or TCP
over IPv4 or IPv6; outer UDP checksum zero or set) forwarded unicast
over a 1400-byte route reached the receiver 35 to 195 times per case on
net (2 runs of 12 cases), and 1000 times with this change (5 runs, one
with KASAN).

Fixes: 9fd1ff5d2ac7 ("udp: Support UDP fraglist GRO/GSO.")
Fixes: 8d95dc474f85 ("net: add code for TCP fraglist GRO")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes since ipmr v6 1/5:
- Name the IPv6 users of the segment length in the commit message.
- Rebase onto net.
- v6: https://lore.kernel.org/netdev/7b97180d58a027672614af854d79e5639f17d180.1795295554.git.julius@bairaktaris.de/

 net/ipv4/tcp_offload.c   | 3 +++
 net/ipv4/udp_offload.c   | 3 +++
 net/ipv6/tcpv6_offload.c | 3 +++
 net/ipv6/udp_offload.c   | 3 +++
 4 files changed, 12 insertions(+)

diff --git a/net/ipv4/tcp_offload.c b/net/ipv4/tcp_offload.c
index 7691be01da4d..527313547091 100644
--- a/net/ipv4/tcp_offload.c
+++ b/net/ipv4/tcp_offload.c
@@ -469,6 +469,9 @@ INDIRECT_CALLABLE_SCOPE int tcp4_gro_complete(struct sk_buff *skb, int thoff)
 		skb_shinfo(skb)->gso_type |= SKB_GSO_FRAGLIST | SKB_GSO_TCPV4;
 		skb_shinfo(skb)->gso_segs = NAPI_GRO_CB(skb)->count;
 
+		if (skb->encapsulation)
+			skb->inner_transport_header = skb->transport_header;
+
 		__skb_incr_checksum_unnecessary(skb);
 
 		return 0;
diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 243bd75302d8..8c77f6f95fb1 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -972,6 +972,9 @@ INDIRECT_CALLABLE_SCOPE int udp4_gro_complete(struct sk_buff *skb, int nhoff)
 		skb_shinfo(skb)->gso_type |= (SKB_GSO_FRAGLIST|SKB_GSO_UDP_L4);
 		skb_shinfo(skb)->gso_segs = NAPI_GRO_CB(skb)->count;
 
+		if (skb->encapsulation)
+			skb->inner_transport_header = skb->transport_header;
+
 		__skb_incr_checksum_unnecessary(skb);
 
 		return 0;
diff --git a/net/ipv6/tcpv6_offload.c b/net/ipv6/tcpv6_offload.c
index 71feb92aeac2..d1c0b1889d8b 100644
--- a/net/ipv6/tcpv6_offload.c
+++ b/net/ipv6/tcpv6_offload.c
@@ -89,6 +89,9 @@ static __always_inline int tcp6_gro_complete(struct sk_buff *skb, int thoff)
 		skb_shinfo(skb)->gso_type |= SKB_GSO_FRAGLIST | SKB_GSO_TCPV6;
 		skb_shinfo(skb)->gso_segs = NAPI_GRO_CB(skb)->count;
 
+		if (skb->encapsulation)
+			skb->inner_transport_header = skb->transport_header;
+
 		__skb_incr_checksum_unnecessary(skb);
 
 		return 0;
diff --git a/net/ipv6/udp_offload.c b/net/ipv6/udp_offload.c
index 7370bcb80332..79346fc17df5 100644
--- a/net/ipv6/udp_offload.c
+++ b/net/ipv6/udp_offload.c
@@ -176,6 +176,9 @@ int udp6_gro_complete(struct sk_buff *skb, int nhoff)
 		skb_shinfo(skb)->gso_type |= (SKB_GSO_FRAGLIST|SKB_GSO_UDP_L4);
 		skb_shinfo(skb)->gso_segs = NAPI_GRO_CB(skb)->count;
 
+		if (skb->encapsulation)
+			skb->inner_transport_header = skb->transport_header;
+
 		__skb_incr_checksum_unnecessary(skb);
 
 		return 0;
-- 
2.53.0

