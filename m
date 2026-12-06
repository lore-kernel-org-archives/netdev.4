Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549015;
	b=0HJlEPEHrfdtBmLu1YPNb5KI/A+M8NzfPDBTmVtsNrMeaOxZOPYr2xoEKU6ozvIGi4dd
	 JiW9yRw7sFt7L21biIUPW7j/0xj5m3Sg/NSUYGNYqjNk0i0C4KVE09EwXJaESlmU2gAZw
	 ogCEqi6sUSnyMV3mmUwpxSANbvKZ4/tcPh+Dgd78g10dhdxivVMMjnFvaXj3PZm3UYgud
	 ybp0ddK1GAa46x/y2/Ct2Hk7M7JUOf2o0Pzj7k+wwX4yYGOxrZqxNJ+ThpLFMpQHBGxA3
	 T4vA900JWIvRC0pfLjglOFq+6/ZWx1YpBpTrNJbTxAgRwGRzCYHPvEr2fEh5LVZaa7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NWpNBsLa989pLzhZG9E0cXKnh2MbaZCWi+C67k6SfS0=;
	b=48JA9CzTVpKOfC6iJsHowlyovjWjM73RILnKBCna0MLzCc7Vt45aovPDekcHLbUgm/uL
	 C9rzawk7UUUgBwdq38roSKGty7yXdCOBh6D6S+EdxIkW0yNlvR9WAsZDv15g1yzcBuIQ9
	 +uc0gMq0lB+Jy1PSslALe52LtRkDEnFMwg34YchU7N8fKO/QBO4986kniL/3zgAN9ZRUR
	 HAqAQZbRQw4f4VwLSXmZsgpDRZQkWt3M03PsncQLffrM/rbr2DrNYYS/3Bt2pc0S+2PvF
	 21DJ3obLqWrNqkzofz+t8PCF+vb+bQGcS0JAWRtIMx6kp9KUam3DgqxLKDu4oqUnsmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OKPGhmWu;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8638F606A686
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 09:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8638F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OKPGhmWu
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so3073884a12.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 01:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796549013; x=1797153813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NWpNBsLa989pLzhZG9E0cXKnh2MbaZCWi+C67k6SfS0=;
        b=OKPGhmWu+KQPOtKRiHtmVCf3ZgBgmdPryEROlJY8Y0DLVoWLwlUkfijiAFITYzK5I8
         RsEKX52HXesr+enKSwyntOdNNftgMuSu6oL4uWXgivKjvjCNcwO8+g8mJ6C7pfvvT1BC
         xwczfU26l65lFUH9m+3sI1lhfvPm0Kk4yLgGqM5+isRRF1r6MUGWwq37IFHTspec03l1
         m2Oeuz1hr9y+1xHshOJxHUiE3T/4Ak/GEVW33UBLEsptTaFc1WfyqM/e2UzKVI7WrdEq
         YK0bsJ8t9/rXnEOgYOVQRN8PGW0RqIlYVp4wePIDf4PX0c2wIihyG2Cs7P25PiqYP3hf
         9Ybw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549013; x=1797153813;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NWpNBsLa989pLzhZG9E0cXKnh2MbaZCWi+C67k6SfS0=;
        b=MPRPIn/tLvLtzsOjih4IdRBhrlNVzj+38+4v1PRwOdZKhEOdZ3wDP7zptCsFcRlXkv
         ppR6eifSjhgUuXaZtyQAvq+2lJque8+8W8cCFqMSUG9LJHdPUKP3+U2eMsryowGk43QH
         Vd5c6umLBOFzetL3mlnnVS+XEgDLcKMzSrExoGEl+KEc+RLllzTiSnu0wr7hVHZLv+g6
         h69tYkt2o2F2OPnst2PK+dwRj9ntBwcuxMsSHfciC/PvXbTbLz3gH9czqzfTjNjd9V8W
         7BVXTU7IhiiI5yxFOLdiaZX36WCEKDHq6sjkCQjQq6/r3s5EHNg2gy6TBBrPldOPRAzC
         1+3w==
X-Gm-Message-State: AB4q+uFhqx5+cWo/6KlJLXLCYvUVThRiuvZVafhyDguw4Wda3W/3SRsq
	W6wWaYUeQO69GazZZRjNvZglwnC5gk23gEClDsbnplQIkNdy0Dfa/DB7cw6rLNfs4AtMNtgOwAI
	9dl2lGgy7
X-Gm-Gg: AZFdTZdYC/uczlZYtPPKdV3yr9B0Ugcm8qTYfWzljrwmXWXa16V3dl0olhhw9CwRJb3
	KI6TP46X4Oo02KskdKJ5OJYRCwdmfkbxEF4LJ7hwlSoR5UQ7uvxFHGi7aj6DORblguYcWTnENlo
	BEBkKWHr0SQhWEFe/IIPSvGnryuH0EfGlAiFyMJhG29Bf4Q2VtXk9NEP5rO20Jwn/PGEntfcNpM
	kvznFnVIeS23fCjF3HvKb4HF9k2XT9bRGv03Ard+0ScSrF+j0HyhCrIPnkHViF4xBcyYJkGGzn+
	GZP5ZKAhqkE5p55a18jdjU6BUUzLHZdCm7Yqm/mdlvPHvOQpn4hxhB2tKHuUDqdGAxN3+61nwCd
	NJcVQcQ/faSp68YSso2BsAzqBfecRQaH2ZddRo1EGu+OX7A6GCkXZowKcT4zga/0RTRUBFberQ5
	g8WV6FcaYub1oBDaQDFC/af1iJd/30TH2DHo9uumeu2fSjxO23GID3lfXU+lfid+RRldG30aq7T
	YRVZyp4zw7wu0VL0UhmOJh+XnKUwYkvHajh4RE8wis/L8xoj8G9SGjQBLpLemPuxbRko4WGVJF4
	rnLC7/Xw3oeow9i+aKpbUNhHwkj3Fyw7vmppdT2PjOMIrtKNiYtmLtCIptAkA1Ucynh4jak5WtZ
	5yLwweOyCT+iTOxI5Z7rQNzk8Az1bLtMX/3/thhQqf1MzXvO4gQwK1q8SGsty3dvDoYhU1Pw2E0
	Qgq9hGAICyf4WDLauv8nA6GFT1em9MKIEg70eWCXyAiyHRZYF5Hm6ISgpJA5a3ziHd1EPSE1yIL
	9VCCyKlLPAcXcUB7nXnX20DUQbK1orgoQPWXNWPFqZIRjm9cWmL9TrM8SPqhCCM8vGLV5v0byPJ
	BYk0fBkRZGSbA3ABwPGFVJHLCvUzGBnzUHugK8VMWX0=
X-Received: by 2002:a05:6402:4598:b0:6bc:df72:a55a with SMTP id 4fb4d7f45d1cf-6bcdf72b01emr1940456a12.42.1796549012073;
        Sun, 06 Dec 2026 01:23:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc0070absm2346583a12.30.2026.12.06.01.23.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	sdf.kernel@gmail.com,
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
	dahern@nvidia.com,
	steffen.klassert@secunet.com,
	nbd@nbd.name
Subject: [PATCH net v2 1/3] net: gro: set the inner transport header of encapsulated fraglist packets
Date: Sun,  6 Dec 2026 10:23:25 +0100
Message-ID: <8ed3779da909096d09806cc2f87d79a5c4b89bf6.1796548830.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796548830.git.julius@bairaktaris.de>
References: <cover.1796548830.git.julius@bairaktaris.de>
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
Changes in v2:
- No change; resend, rebased on net.
- v1: https://lore.kernel.org/netdev/bf33ad6cb30391be0c7f80b4714fd96e9874ebd3.1795884313.git.julius@bairaktaris.de/

Changes in v1, since ipmr v6 1/5:
- Name the IPv6 users of the segment length in the commit message.
- v6: https://lore.kernel.org/netdev/7b97180d58a027672614af854d79e5639f17d180.1795295554.git.julius@bairaktaris.de/

 net/ipv4/tcp_offload.c   | 3 +++
 net/ipv4/udp_offload.c   | 3 +++
 net/ipv6/tcpv6_offload.c | 3 +++
 net/ipv6/udp_offload.c   | 3 +++
 4 files changed, 12 insertions(+)

diff --git a/net/ipv4/tcp_offload.c b/net/ipv4/tcp_offload.c
index 7691be01da4d2..527313547091a 100644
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
index 243bd75302d83..8c77f6f95fb1a 100644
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
index 71feb92aeac28..d1c0b1889d8bc 100644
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
index 7370bcb80332e..79346fc17df5a 100644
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

