Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549016;
	b=CYT88Kch8LV94+3E4P2JLEqiNi9oUYESvGX0WhbS9JqyeKMkmXobB8Q/wnArbFhaZ0DU
	 Udgai6rafcxpVrnHE6qGZgJOXqpo6n4dQvhhNiyL/jsGgqPtkkr/tOzI2BRP0YLZDVvZe
	 vKrX6LffVU39ShjAk013DVw93oDbDkl3/+G1T6cwFAONntRpuyU4tcD0Q+PUQocJ8Q7Zl
	 7hgRaqlMoeDfjzaBmNKYk57HJT16FgTXOdoskaxkScdcFwseWtuLr+r7P6Ou8rbH2W5Gn
	 LlODEHAYZle/se0pu6fSSuaeMLTG08Yv6xpht6QMggSqbW8Z/xeja8hgVORXnAbE9/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mVyZXgCW4Ol+StcceiQnQUROXcjl3bNDSFFLliEgnFs=;
	b=48TjOLXp3iddnGg8Ie6q+hE6wYcanL9tFWgMQRKp0M24IssRvk7qmI4oopK4ubUFt3gL
	 igsSTPmHXIhLVCm56/9nsev577avkGGHGjd7p2FLbVnzP7vwVgeAEpz3WM62ZOKTcMUFF
	 UWpf+8+Ef46YdnTr+r8B3ZX4e0Y5FywxrwzLDBCHRvKWW9rs2ck3zkiaIt/3QJDOSTQ0/
	 kdet3IQ9GfonopGdR3gkK33fGVJmoFjvbfi56bErHCdeTHC3RlzYttTZyTeIBqfnbOFeB
	 cXmXId3tBaFUB42mwmbqMfHzwV5uQ8h7bh27DHwPDRr9bFvQcaNEgVWCgzL9rb/IRfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=o1uBgyjA;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC89606A688
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 09:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC89606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=o1uBgyjA
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso2449267a12.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 01:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796549013; x=1797153813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mVyZXgCW4Ol+StcceiQnQUROXcjl3bNDSFFLliEgnFs=;
        b=o1uBgyjAYxYJzUyJeH7CtS/6gEVKSWwxCoe8j3j0C+HPxUlDJr/RrgFGe2L1NjybPE
         mXcoole5/uKijfSJsD9SThi+22ZOrbWtE0nzPuX98BN9TTihbhIlX31Kzn+A99X/nLIo
         olFo9MT7kkbKKmrKg6JExXamo4a3SHCvgSnpUqF74ooEmSG30Q4fGVpcWGCkAEWztEI8
         5ubsI1m+lkaGsgkzh3J2ndWP/KinSMTuDlWrOkyt/VXTykJL+gngJfA+DzEctZ+ag4kk
         VHPrCyxo0/kIm/VyjF9x2QWZK7M66sGPlsMfyp39D6U52UmyqcMAj3kmF3QkRl1BZZCe
         C8qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549013; x=1797153813;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mVyZXgCW4Ol+StcceiQnQUROXcjl3bNDSFFLliEgnFs=;
        b=C+oJLvwhz8lbqwteFrlla36ORUgtjIF+9uF+sI8f5my1Jxtr3iWxD/DBjLhbBn6IBs
         mGUrLlcEEbqGSzV/iBMTjwVzQiZJSWcjVBSss1uP/Lv1+nBzj7h9GPMdW/9lJKAPWHHb
         DDqEXyhRnYaCepcp7HI5sq+kXQgDVNW7srdOXIA6h4tgW9/A/RzMHVQacJXI5D2uweLS
         HonVbz1reXw3I4fGM1mJiyDqQlC93dCBVJcPuuJJoZPxDZlZC22XEGJiI0MXofD6Y9tp
         312LQ1YlFBBlxAhVVqza/DbJr8btiDd0/a1k2N3rYU801LQM5AN2PmBGyJc8Y/a+D8fb
         oC4Q==
X-Gm-Message-State: AB4q+uG3Q41IMtrdR75w4JBWiV7HgwiddvchcMKPSApERR2e5xTucR0n
	w6gAYgvceABOI64L2io2brCzaQ0irQ6+UsN3j8ysaU0WdW8MrVNnldHsk6UX3Ffn+QI5xHvgGLz
	ceZuMbMmw
X-Gm-Gg: AZFdTZf8dMuiLY4utJH6u1w7PyhCyQTDh8L75xLTTo2AfQlD4uyeVPU8JlsFndctxN6
	/6cGZs3ffD/oQ9IQcvm7hnfp/L8xwwiPJh+0PdpUeF5gPwRk/MHfmw2G/y++RqgMQYaT88aKEaO
	GBSgMozupDh0enMQTzal+2ge4Z2ABK9jFOWczy+Oe3+1PE6VXyFsLTgnDuhd5jV6zNZN5q+6Sy6
	v5MQ31wG+Ni/PCGouYdvI/4aqQAnEMmb1phtQ5JLgefK506VXgDCxk+FLMB8GUIhHOxPcz0Sg7Z
	z53OYMsTYIf42QET406pyNSJvpKPWrJ9ppLdpUFBmQ024mXSfaqgql/VsxkguTjV4dTddt0dd1a
	GH1d26mXlA3VHLIFMHVRsfrlXbRTG2tJ4hejURl9FZkOfmYDCrocKCk9zcPmuQainRMcICW8+kr
	vnbqSoePHOTP2T3opD3FGFobu7VemfKJouXMvwX7p3JWqoLutqJyMdX8HvE1QXrqRLMkjWK7QZ+
	s6sBdLQz7sERaFbBgJPTSpzeRYhAFkN1GW6w7kslewUGS8RVB/HLKQ67bQJrrgUPQvj+SZ8yVol
	UJwQlEjwAVn2skQ/GsFsg503Yo8qzp9B+e2vx40tLYmZdm5NzzbTYZB7x+T/NgxCNkeiPniyn/H
	HAzYR+jxV6BlK8v6YZH7VIsiJuHVqgesmA4PdBKAoa9U+2hPHjEZaN/5P67g2SpcAen+VMMQBKM
	T5EzaehYFi2yRjLXDyBT6HMF5ysoQbAvaHk53Gd9VOPPXvi0wx2RhmdnvkWIjgT+6g8ansZKRf7
	DndIo+gf5XuQMUd96V0zwkbwf1Y3YuIgmUANPxK2dKaVlveRtI7f1+SD1dgz7ldJTWgh7hPgT9Q
	Bf9nFWBy0Wut0YAVDgJbOgHVRRIqE0WkZY4BBMalMcWU
X-Received: by 2002:a05:6402:c9e3:b0:6bc:6b2e:9375 with SMTP id 4fb4d7f45d1cf-6bcc04f3c17mr3943658a12.6.1796549012925;
        Sun, 06 Dec 2026 01:23:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc0070absm2346583a12.30.2026.12.06.01.23.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:32 -0800 (PST)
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
Subject: [PATCH net v2 2/3] net: gso: count the inner UDP header of encapsulated UDP GSO packets
Date: Sun,  6 Dec 2026 10:23:26 +0100
Message-ID: <d35328b48278de27eafce89a6bbb0172aceac8bd.1796548830.git.julius@bairaktaris.de>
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

skb_gso_transport_seglen() adds the inner TCP header length for an
encapsulated GSO packet, but not the inner UDP header for
SKB_GSO_UDP_L4, whose gso_size covers the payload only. Every segment
of a UDP GSO packet in a UDP tunnel, built by UDP GRO behind a tunnel
socket or sent with UDP_SEGMENT over VXLAN, is counted 8 bytes short.
The MTU checks of ip_forward(), ip6_forward(), ip_finish_output_gso() and
ip6_finish_output_gso() then let segments that exceed the MTU by up to
8 bytes leave whole.

Add the inner UDP header as the unencapsulated branch does.

Fixes: ee80d1ebe5ba ("udp: add udp gso")
Reviewed-by: Simon Horman <horms@kernel.org>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v2:
- No change; resend, rebased on net.
- v1: https://lore.kernel.org/netdev/15b45da01382f8b3f96765ed07033aca4083a857.1795884313.git.julius@bairaktaris.de/

Changes in v1, since ipmr v6 3/5:
- Name the IPv6 users of the segment length in the commit message.
- v6: https://lore.kernel.org/netdev/25682585bdc914eaba2f9c5ee7473722bb2ddc10.1795295554.git.julius@bairaktaris.de/

 net/core/gso.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/gso.c b/net/core/gso.c
index b5bd269e56e4e..eb95c9d2819b1 100644
--- a/net/core/gso.c
+++ b/net/core/gso.c
@@ -156,6 +156,8 @@ static unsigned int skb_gso_transport_seglen(const struct sk_buff *skb)
 
 		if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6)))
 			thlen += inner_tcp_hdrlen(skb);
+		else if (shinfo->gso_type & SKB_GSO_UDP_L4)
+			thlen += sizeof(struct udphdr);
 	} else if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))) {
 		thlen = tcp_hdrlen(skb);
 	} else if (unlikely(skb_is_gso_sctp(skb))) {
-- 
2.53.0

