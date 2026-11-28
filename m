Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884473;
	b=GeOw8XWfArhQDYvup7r9th5wL8OxBFwYXkeuZ7t+WnVCeOTAE36BraEAnLzNVmszLv7T
	 2DS/OcgxKQEZtHmcP3+B3USzKvUzG8Ub9pdnchLSS8DpzjpcH27686aqwMeoH779fyjgX
	 +OaJMt7TbN3vpMci9oxxfLjrVmvaN3ArOjEpGgC3UC8o0YI6n2Wx3ti8gvjN5VfXLLOQE
	 +HpJdT70yfkjN/XNghhzMBXw3af4zSNpgBqWOYX7WxLTj9IuXrt2HghJ/g1kGIqKF4N6S
	 80lUVa8qScODpM/3dpTOj9bMO9trP9xomU+2rhSKVSrpZ3xESvFTyoDig2z2QBrzvEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H2Rm785cGYjt2cnCT0qbIl9bB8TefpHA+zUcP25P8ic=;
	b=XHeCsnrPtddXcLVktS4UNtQmDLpCxtFLJb4qlKYhuyH5+9BLvFa5tUlY9HUaAG8BovQq
	 Aa8Ik0mzfV5qig7lmhb3WR4Yq0R44rTVSURYI2zEDeVxEaaRMtWztYnC3l3rNAp2J4qbD
	 5El55EbAPbd3emwtvgvyUeIlrlpy4uu928GPUIcZc4Uh/kbsruqhh/GGDLFPH2PE+mqt1
	 fh5hpnNut10aVGk6rqGUWSO2TkavkWNKBeQdhwD9jeuiJN89t2knxd5MaOxRhC5xiMWYC
	 6382PJ7NrRkTI04wCc6IZawzZxlTmIpvXAyZHnF7Ad/QMz5ipxPqNmL6Bc8LoxBRH1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bbcpzYLK;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E17606A32A
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 16:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19E17606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bbcpzYLK
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c50aaad19fbso971186366b.0
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 08:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884471; x=1796489271; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H2Rm785cGYjt2cnCT0qbIl9bB8TefpHA+zUcP25P8ic=;
        b=bbcpzYLKwTdEOxsbLmEUXEu4XJ/5fRrnOm9wuY/NBZFIROTGX9n3vgyn5X1dk51QTA
         BS486jD6J6Jt03qmYC3SQapgu/Q6RXR6LTqzPFNXi8yIFLP3wXoeLSl3EqjadHpdOEwL
         p5MBr5llKEdKcxWHAPPsWSu1G6ppNvdXYHBBWA31EjlxcFvAWC5SzjJgNQgvkD9lJccs
         N7BtMSpligsKTxPOrN6mspcTNJ2tuav/kD7vPEcGYJGOyO3ULUXY86bI3nUcowWrCBPw
         yxUfjRNB6y2zkQ6rr5QP50wzlSu++m0xUKvLO7lgTdITnreEbABx0CwI6kzpGAAXqT+2
         P3jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884471; x=1796489271;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H2Rm785cGYjt2cnCT0qbIl9bB8TefpHA+zUcP25P8ic=;
        b=ceMMmUjBCOh75IoL6a+R4zSD5v6ZRKIlJ0xB++lTmwCN1V+9cHYDKxV9uTf3v6+Gzj
         ItFhe8HdvPBxphm/P2Ff+B3tp9Kf+jXdKC5I5uMjpWD5V+CU2rpjrc0OEwWLOKTM22kj
         Cev08neItDoTg5fMr/Kme3ZOdtJutbtGdZxPxnNLM5IB1qe0HGdwT7/ZkiI8JdhHRtBW
         pufj/XgvmSiR4TgUdDKbnatv6hNpF2LCRkmgDw7cc0PykRFV+UJ/Z7+nq7wrQlQHfreO
         yK2EzIJIi0CVeXnOW6/cWoxVspG493VahhWrxDiURWCW/VdASX5osWr5BZOjZ2L/Qcc3
         GKGw==
X-Gm-Message-State: APuU4Z/DCwbcovG2XFMwHwgMOgANcVTbTgrsR3KC4Dflr/txjBDmu2cD
	yEKOJbBJEcvrewPPVMRMIMsEATPlLJzmF6z5ym7CzG5dn5MpKpaBfCqlw1gZ/CiF6luQuXYHvgC
	REZUTnnJy
X-Gm-Gg: AZFdTZf68moQScvVm21yXPRz2RPmWFZdajMdqKjfb9ipqHsZIyfsBvPM9p2GfkQ7TTI
	w02hbM3HB/8g6KAUOY3IaGjXlPIbLVrC+zHEO0PCupB7TBQv2G47Exzkx1aXPwyblNh8jgQxiYZ
	h/Y6Rt/09gyGSUoBYpPmB/tPNgNKHgs8cUTguBOpY8Dtt/B66hl2fa4cta2KtXHExDIPSogIcb0
	xTQpHKtROODDHPK9dGv8xizTHZ5tu3lE7YwOgxPhfNR50XhYJcAPSFY5Oah5f3GocyCT2Dez40J
	AzBORvlLfvWzmvpjv+W2mfsxcYZDaZ5VNyD5WiFCsiJgeXHbHF/DRPzeiuR+7FIGmEmwUJo1avI
	gXfQ+E6vZ2fvPXWfj7RhIRjHiLwiKu8OMnp/aXVGuO7mFB4wkUh77xiyTgxbWWCqAgLWHTjM5o6
	MAvu2otU8gDbs8U/jMOTQifL0iXq036LhGMV63T2/fOXoU35k2Xxz+ezbRB0nC3f2K2DvvHvvJp
	YRkq550A0AR7ExW+KfNGmRBKUzUt8wygfR3HEsyC0Dz4UcmG/M0LGYPRb7yATtTHMJ0HauOxoOJ
	vyjVpkB3qcutsuftyE+HwaRg6ywsPUylmNhS6necWuii9xtmO7kvV/2lqEEM2+UfD4drgzdWf1M
	Myfe2d2xtgoEhcrEyIkRbeuazEqQ4NS/vklzxq9Z+6aRh4KjFcRi3O6EZhJ/o02ea/9uy23GFk1
	ql9jp3i1ZDuwb1aCg9NXGHjSVUyktWhFI7poGxAZQUkPO1kCDDavUIYpaSl7NP9exC5761vR6GY
	9YkY6U5v0nHIXjQ0Baexaa0GmK0l1SJppQU3emnlcFRAE/Zg4ZkkhkItvXKhVBdywkSsf4cnsyQ
	y30Nr6OTTWVLR8R5Hq5ZHH12Lwe50On/psI=
X-Received: by 2002:a17:906:c104:b0:c2a:ad55:b3fa with SMTP id a640c23a62f3a-c513a434889mr2221505766b.7.1795884471410;
        Sat, 28 Nov 2026 08:47:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3537sm954356166b.36.2026.11.28.08.47.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:47:51 -0800 (PST)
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
Subject: [PATCH net 3/3] net: gso: count the SCTP header of encapsulated SCTP GSO packets
Date: Sat, 28 Nov 2026 17:47:43 +0100
Message-ID: <95ea9cf917be201aae1fd8c59d7a2582a7bbece1.1795884313.git.julius@bairaktaris.de>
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

skb_gso_transport_seglen() adds the SCTP common header for an SCTP GSO
packet only in its unencapsulated branch. SCTP over UDP (RFC 6951)
sends its GSO packets encapsulated: sctp_v4_xmit() and sctp_v6_xmit()
add SKB_GSO_UDP_TUNNEL_CSUM and set skb->encapsulation and the inner
transport header at the SCTP header. The encapsulated branch then
counts only the outer UDP header, and skb_gso_size_check() adds the
length of each frag_list member, which holds the chunks of one segment:
every segment is counted 12 bytes short. The MTU checks of ip_forward(),
ip6_forward(), ip_finish_output_gso() and ip6_finish_output_gso() then
let segments that exceed the MTU by up to 12 bytes leave whole.

Add the SCTP header in the encapsulated branch as well.

An SCTP association over UDP with a 1500-byte path MTU, forwarded by a
router whose egress has a 1496-byte MTU (QEMU, network namespaces): on
net the router hands the egress 20 (IPv4) and 28 (IPv6) GSO packets
with segments of up to 1500 bytes, in each of 2 runs; with this change
none, and it counts the packets it refuses in FragFails and
Ip6InTooBigErrors (5 runs, one with KASAN).

The missing case was pointed out by the Sashiko review of the inner
UDP header fix.

Fixes: 600af7fd809a ("sctp: support for sending packet over udp4 sock")
Fixes: 259db53ba593 ("sctp: support for sending packet over udp6 sock")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
New: Sashiko on ipmr v6 3/5.

 net/core/gso.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/gso.c b/net/core/gso.c
index eb95c9d2819b..d62ced6f74f2 100644
--- a/net/core/gso.c
+++ b/net/core/gso.c
@@ -158,6 +158,8 @@ static unsigned int skb_gso_transport_seglen(const struct sk_buff *skb)
 			thlen += inner_tcp_hdrlen(skb);
 		else if (shinfo->gso_type & SKB_GSO_UDP_L4)
 			thlen += sizeof(struct udphdr);
+		else if (unlikely(skb_is_gso_sctp(skb)))
+			thlen += sizeof(struct sctphdr);
 	} else if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))) {
 		thlen = tcp_hdrlen(skb);
 	} else if (unlikely(skb_is_gso_sctp(skb))) {
-- 
2.53.0

