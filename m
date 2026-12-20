Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729656;
	b=YOJSME/VXHXxsmiZt9Bd350xRaMEJVbJ5fiXo4Z+ZvvA85QqoDsXQU0sgIEhILGwR/fQ
	 Jc2ZSABoS4KSod4186C94XQWN6fLJVNC6r2SU2nbczmriNbeA+zlJ0wxvWVn1Tmxe/O+w
	 seolmoKYjhXStLknGC+vGJg+EyCgz9lWCDRsXbVIcaO3QpgTi/Wh4V3L+zPXnjuPZruRV
	 wsYQMgrUIXlzK17Q2ZypULG2PJ4LiM00R7jBKbWVXpuq9oxXD621ndfJ7ZQ8Qp/V5ttzr
	 pAkLJVd1VEH6QqIrliDxF+kkcenP/YVymWTp/lxhIny231zNIxZel0eVbjxV4wgyKLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mE9g4M26Isa5YutaxSQkEODAzqTaSbX8uBw8Lt4R9us=;
	b=jXAMW9uTNhRVsaXRgeOZqTnQ3CWDS3R0K4WX3SYiNvb1N2XiBJYMNigZDvrE3tMt4kYK
	 2RBLfHzxMbEwxrUaT9BWE2PG/n1VvO50B9WfgsOtKfIV2NONNqeNxQi1lu8OcIztfqXR4
	 oDgD9cq6ZkyfoX70k8Ec0SiEIpH0lVn8GtMlTJ/gUbNyXU+LiQANXYRWD7IhXVZSGUR+N
	 9bK+isYBp/VtE26Cm2rq5lBqYchtSrCshmIvozFnYMS+BmpJZpmd9b0ZK7REKEpRAT7Vf
	 3iMaEPd7poQVJtAlKBmEIV29I6s6RXcRDgT6h02Pj/B2Gb+DwmAShvr3ZeFS/xL4VBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yClhuOhA;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99337606A333
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99337606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yClhuOhA
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso713001eec.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729656; x=1798334456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mE9g4M26Isa5YutaxSQkEODAzqTaSbX8uBw8Lt4R9us=;
        b=yClhuOhAhySGpi465RLMAoQHWoBxrmYRVaVFAO/FlGG7ia42Fs3kNcFq8znQ0D5jJQ
         yc0B6kQVKCOoEqpNDsanfk59634yK8PJEmpugROs5l2CkL1PHgMBQEqrddZBR/bjEbXT
         PUdecNprD0b0FQMRObG0LKWVcJ+OSK2HVx0Ut3EF4Cyf5FFolYHtTbilROUf81yhd8gE
         9I4YUVB9RRsZlMtBG9PbekjAR+2Dnd91UYsae8zv+c9t/s5mVFX0/Vs0AD84MD+JyvaP
         I2dT3t8zAe2NhwNPZCkHQNAYFkMgcXL+vgA/o2fp4q76MK5jKynIaCcueYt6Ib5pve+J
         QfNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729656; x=1798334456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mE9g4M26Isa5YutaxSQkEODAzqTaSbX8uBw8Lt4R9us=;
        b=jD1eCMCxYA+nyGgERYZGbczoPPEKdJbH9zw2/YuB1jag4nWRheCzQOPalYNB1WRMCV
         GISDY4/EC8lhVoDAVA2MKdXXjzqIQT6esK7djalAURwYhjV7/urivoYeTyYtM73IeBT0
         +K26rxWhFJOsyy/MDF7B9/EV2Jyj6EfmDhXFFtKU3ggoEUhN2n1j+8E/FDNLtu4t/PCA
         DjSc2ssR1cBvn4g2C2Lp59aZa/CfAmvLcPSK21Nk2e2PolqNyc6xRNXNhGSj/X1u/mMp
         DNYWmrixro2XlR08Sb3tiuh+gftBhINxBqMBt7vTdMlsTK0X5Qpexq/SfqjQxyyk1oOr
         W8ww==
X-Forwarded-Encrypted: i=1; AL+hErGNkLISPAjSs6BtMkLBGH7c7MUzq267t8tZuh0pgUU1si3NCcFf00DjzZLwsRoGkx4fY/ubEU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+zoi5v5lu+H253/BA1n3HCGUmoU8uOC3FFJjGwawuV5mMtDfu
	6XLMEmXC2f79thf75r9dJ6suEV7bKGGSPDCeFEinVZ6DYIuO3xca+orf
X-Gm-Gg: AZFdTZcTwUqlEDEl/jzbDsDbzYLX4Yc24MjPjdcIYgHkyNv7D6Ojl+KImqqFgkVnuq0
	j2dLgTPbecw763KJCILObyqIxwa6FVCgyb6DUu7LflwcG/6g6RxBIoa+ptL1ES6CJZnheyypN6N
	2jeB3lhU0yXf34itkBJxN6oDU4eYzvLQTjRoGl1pPxfj9ABlZnBmlyWhVdmZAv4It5+eK5Rxn8a
	Ysd6BaJokuN2MYbbFQa660MfJLeRpJnX0meBsXOaetJxToELfOb06Tuyvf+BOARkAUWKjWaag57
	fVTlM3alwVR7LCLpMQhuzVli0npk5UYtp1Gr6uU3qd8iYs4XO8u9d4eQxL5rwSfpmeYpN8VfuK9
	DXvIfIUEefVIrPkBu0YDlYsVA/ixPKimakwB+GAKQQTP76JsIeol/jcHbm7Q/h0sBsQNJ8kDiwj
	hE+boAHGqsDNwOk7Tq30NMWE7+OzjV1ZpCpNYc8fC39ZGVbxstO1o0ygMxe0MGXhA5Z6hKeFIGB
	jwg/Z/5adByUcTNMOkIQUN/M+5lFgsrKEudRMeN47E3HVwFoLhJKqmOQMgBEkU3SxQS+t4iGyOC
	YF2NewnUQIc/2EgGfmF2uPvRvpdlPpU4DnftCwkV+zBPCcnUp+wFZkaG6NdWn61kE/s0ER9vZ83
	pgy+ZiZVfXCCm
X-Received: by 2002:a05:7300:7488:b0:386:b351:d5eb with SMTP id 5a478bee46e88-38a9a38e586mr4970442eec.7.1797729655685;
        Sat, 19 Dec 2026 17:20:55 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm11042697eec.9.2026.12.19.17.20.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:20:55 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Jiri Benc <jbenc@redhat.com>,
	Edward Cree <ecree@solarflare.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Jesse Gross <jesse@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	David Lebrun <david.lebrun@uclouvain.be>,
	Alexander Aring <alex.aring@gmail.com>,
	Nick Hudson <nhudson@akamai.com>,
	Max Tottenham <mtottenh@akamai.com>,
	Anna Glasgall <aglasgal@akamai.com>,
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH net v4 6/6] xfrm: clear encapsulation metadata after tunnel mode decapsulation
Date: Sun, 20 Dec 2026 10:20:04 +0900
Message-ID: <13178b0db26fe5b8c0dada9baadbfe320f0c0c00.1797722463.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797722463.git.kyuwoncho18@gmail.com>
References: <cover.1797722463.git.kyuwoncho18@gmail.com>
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

xfrm_input() removes the outer header of a tunnel mode state and
re-injects the inner packet through gro_cells, but leaves the
encapsulation state of the skb alone.  A nested IPIP packet received
through the IPIP states that IPcomp tunnel mode creates (via
xfrm_tunnel_rcv()) keeps the inner protocol and the inner header record
of the sender's tunnel transmit.  After the second layer is removed,
inner_network_header precedes skb->data.  An MPLS push then keeps the
stale offset because inner_protocol is set, and OVS fragmentation uses
it as a negative length.  ESP and IPv6 tunnel mode states leave the
same state behind.

Clear it with skb_clear_encap() before the decapsulated packet is
re-injected.  Every mode that removes an outer header (tunnel, BEET and
IP-TFS) ends there.

Fixes: 48d2ab609b6b ("net: mpls: Fixups for GSO")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179752402947.3147.14305599023090182482@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/xfrm/xfrm_input.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/xfrm/xfrm_input.c b/net/xfrm/xfrm_input.c
index 5ed87d51392a..1e7c3a52ac8a 100644
--- a/net/xfrm/xfrm_input.c
+++ b/net/xfrm/xfrm_input.c
@@ -747,6 +747,7 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 			sp->olen = 0;
 		if (skb_valid_dst(skb))
 			skb_dst_drop(skb);
+		skb_clear_encap(skb);
 		if (async)
 			dev_put(dev);
 		gro_cells_receive(&gro_cells, skb);
-- 
2.43.0

