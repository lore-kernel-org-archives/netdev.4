Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018189;
	b=j2awpkn5+2fegDeTSJSO5SkI59klukkpzGWwJQLnQqWn886/BydX1IeWu3uuBUa23ieS
	 eDIkdoVrZDtXe6EFHY1fMQqwyNIFpKpufnVQuK1D+JEkP+r+A3sl2Uo6flXkcYkpSRdiw
	 TCQfe+6J0UB/pGLT8TMp81N2rUKU+UnOzx4XWRHjRRwloi8v2KtDizfQp87S1Obxy7TEC
	 NqK1u6F+EYyVBSBoj+pziUvvSYmAqMMV/7sMwAzt2aCtEaNTk8/1uyW1h7PgEpuMW5i0N
	 XIVe2wfBRo3AkL/oNljlcWWRbxaeR8pKrrnotIlEJFhUBN9EvvMYzUpgc1RzlW6447w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A0p/SxYu2swlH1ORlt016t0Blw322AH2UOcS4ijD2yg=;
	b=Qj3B4g0t2a+RrpUbjSoq8lVjHOY8B5J4G84DmAvXrgAXTQdQq9/0mDtQa6gjXwYSREi5
	 Y//9yegLls6/n2jdVjKiWt3ZhaTv6z72IMp5uc0U+PtbUMBzmFj/2ixt/DJw09DLV3FGW
	 c8narm7hJfUCh7BVNCqoyF8baIgxkJ5aufw0uGfWVoLxIAuE6aNzlPfSkHIqi39Xt99Il
	 bAbiRzMXrMIX4SfvSPeBHSQ4P1I9FXpdjmu+cFIix3CfXxCFlpeWAT8gMa2axw0Dc3LZ0
	 5Gf+FB6UGr3h+h7HyRsZu1nATEbeHi8Bs9KKAxKOGCUyLLXHKtTZHNP4KeHcLQTRHLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlIMWUyg;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16759606A32A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 05:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16759606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlIMWUyg
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd6acc50b8dso4904620a12.3
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 21:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796018188; x=1796622988; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A0p/SxYu2swlH1ORlt016t0Blw322AH2UOcS4ijD2yg=;
        b=qlIMWUyg4CGMumuV75TRA8DWuB+nF2NljIPb66yXS9hw22KTXghawjk1s6SXRPE+9S
         neJePJYq941pJjPQoEqBq1ScORYcG/+eEBA9LCIcBa/fJS6LlxHMMbk+iPG778oe1Wum
         wTL4ob2DykuRIkUPqkG5Cev20s226imqgFWP69/bvVt76OGlCclculgwibhfswRhVuJg
         BjGwVvfPqagC1HrFdPbjqEl0repl6su/fs6J+Zvb3bnmO5qbEYLi0p11+GmrMAoo1E6H
         Ca+k/OIiNQH8RGBZF0RHYJyCm+qI0BgnWMVGrQFem9sIm3tXZHE0i8XibWVNyyHb2bdh
         vIPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018188; x=1796622988;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A0p/SxYu2swlH1ORlt016t0Blw322AH2UOcS4ijD2yg=;
        b=2Avde1ZCAKzOTLVqpvU5wSAJBa6hA9QkVUNMo3t/U9wEr1PCVvOBE3a9rrh3DlljZo
         S5hSdLTrkkAycBPGqtO9DPLWctpvss7UQCoYMTpIoGkbXnPKxeHtnoq/SDMEtu16wOKT
         zsvs5wO3OSCcK81zxmY1KhoLBg1E+7mFrWgM/4EiJG1HCfMMRt/AMk/+WOAVWbEKsu3S
         Eix1/wXpQXS1BTctQWgauJZQdNIcUrPUtIt5FOoapQnZrjQJ1WbgWTLDnuxBItBnOnBG
         BRapxODFAFEaDAUSqjDHr7srUzUuUqVp9pU2w/bNOWU6bmqBkOIuk9VAvaXGLxSVmqfP
         pb1g==
X-Forwarded-Encrypted: i=1; AL+hErEjl4GLPk0nOw6FemJRCqONru3lOBAtcXw6ppSNH3t5Gk/0r+EKieStMLe5nlElsyA/ZR4F1e8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Jreyq5NH1zoU93mGdD4mAUq95itCtppzk242fTa2bq4aygYwW
	zMtVCpBy2DvfY6y8Y9lnBzizmdJj2d/EvtykSyiLROVj2z0rehIP7ChV
X-Gm-Gg: AZFdTZcsiJ3aMX++AFKeI5ONclnNZ8Dy1Y7ErH2105BNt6NJGQEiYuybf+zwyE5TbgU
	6BxZuNFKo8HWdgjfbhBd4DICEkorwRX1exC7ZY9N/6GvXOiBqklNP3/7V5gzGnlNPs8eWdp9VEg
	KC4d2UTEN+Hl4fXJYT38ohcwkVXNIrQGAUe3IcdhmzqSBqsTM+cxOrFANqMJ5N6QVdwKD6z4dz3
	ItG59u5TpLb610sPaXUZVHxDz0D4GseI8z/t4Bc3VMLPFUBkeUua9Ib8hovzz/ILHnP9OMGzIX+
	hpwvaFjn8s1ez52w54izugZC8LGogudTahExNSgEu45qFZUN/JEShfBEsh94L/0CkJgoG8XK75v
	HfbPENt3yGCDWYjR45WFQLXpnrGI2LcXzKErxzsNR328LV+RSgQUxaV85zJPK3CQ8ky0AevvMuL
	tGMNgthU73qBl0slbYsvI7jUo6DrGbyDYswKAfZXx8dsJXYpuQ15+gQENrJG0cgfl13vT0yXhZh
	8cCT/DT9YjIuvBCFxBqNde2rLnPVZ2FXWKjG40h7bkoZOK+0e41URVySfBA8HWIRsUov9A6iCJU
	sZqQFPY1HSUIOT7tgZ4kNCyu5Lc7gnBsTE8CNa7ZpVQ69Hl+yiQoOI1SWAhyU1NxsR160Rt+/BO
	yt03ZCdnsDopL
X-Received: by 2002:a17:90b:3d92:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b41c8de8d7mr28334779a91.18.1796018188393;
        Sun, 29 Nov 2026 21:56:28 -0800 (PST)
Received: from d20be28ee783.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea770asm17578233a12.3.2026.11.29.21.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:56:28 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	David Ahern <dsahern@kernel.org>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Dmitry Kozlov <xeb@mail.ru>,
	netdev@vger.kernel.org
Subject: [PATCH net v2 2/3] ip6_gre: clear the optional GRE fields in ip6gre_header()
Date: Mon, 30 Nov 2026 14:56:16 +0900
Message-ID: <17e06d085fe6b995d91ebea6e46965820acfcb52.1795755931.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1795755931.git.kyuwoncho18@gmail.com>
References: <cover.1795755931.git.kyuwoncho18@gmail.com>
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

ip6gre_header() pushes the outer IPv6 header and t->hlen bytes of GRE
header, but fills in only the IPv6 header and the base GRE header. When
the tunnel sends a checksum, a key or a sequence number, those fields
keep whatever was in the skb's headroom, and a packet socket bound to
the device copies them to user space.

Clear the whole header before filling it in.

Fixes: c12b395a4664 ("gre: Support GRE over IPv6")
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/ipv6/ip6_gre.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index b5d6ed8f0c36..9816c62c0c50 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -1394,6 +1394,7 @@ static int ip6gre_header(struct sk_buff *skb, struct net_device *dev,
 		return -needed;
 
 	ipv6h = skb_push(skb, needed);
+	memset(ipv6h, 0, needed);
 	ip6_flow_hdr(ipv6h, 0, ip6_make_flowlabel(dev_net(dev), skb,
 						  t->fl.u.ip6.flowlabel,
 						  true, &t->fl.u.ip6));
-- 
2.43.0

