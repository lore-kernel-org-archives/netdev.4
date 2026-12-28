Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497727;
	b=0EWa5s2cioJdhP00HNfXNrOq3gu5ymD8FAf9oBIlkOY8/9nb0dJgPXya5b34WbJ3ZFHD
	 cO+39D3yP5FO/an19YDKHkPx2M7Zkbpu2JKCC7ejJ0tatX390Hv8FYhdrfWc3og24UUen
	 2VpBUC4mwjaUOsTD0hrfZKy54y1NK2eBjqTdUuEPynzg2FcPLxJhWRZbBycJOtUMtbhmW
	 hw0ek90PXwZ9yBRkP/ChVwdOyHWAdTJtN8Eu1Kx/ixe47s4W5FQEyzRbVFuJ3B59jwxwr
	 HEpRqL3KqIoediGh0xSAXsDC8VFrsiDx3Fep3/71sDzAQcYnOIzUGmArxBqXn2oauLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497727;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=tpYkR32EtlIbQkghTEqwCV5od5O6hROZywhzyIZX6Zo=;
	b=c7SPJBLkBSaWccOx8ns4/z4XysIs9zwo406NpvYb39ieYLcFI+lsMI35V7dmhpZJk6S8
	 DEbAUBuBT+ZcrTZ//krexZZQas01f5I3HI0NvwqBn+7JKLbLWIkraMcG7aSv5rWapCYe/
	 5u6NtDo4j6WhQOjxSjHYjllJUUDL4F0sorVzcX+fic5oCdrhYwA+KA/AqjEd96KrDai76
	 e/mirGhLqOPbEdZfj+HKcqfDj+eR3tReLtkTwTL2Tcs5bo2Ta7O3S/5BktJlhwH87MySx
	 VU0Q88/5mzUwyA3xyBHJ27ky7efWnrBziXXkRLKCb2epcK9tItOsrbF1CbVL1k/97BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=D8XfibZ6;
	arc=none smtp.remote-ip=136.175.108.4
Received: from mail-108-mta4.mxroute.com (mail-108-mta4.mxroute.com [136.175.108.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C00606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 22:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55C00606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=D8XfibZ6
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta4.mxroute.com (ZoneMTA) with ESMTPSA id 1a2bed14983000b42b.01e
 for <netdev@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 22:41:56 +0000
X-Zone-Loop: 0c6041619009cd380f231c885caeac0635ab00549704
Received: by filter007.mxroute.com (Postfix) id 4jyrtW5MVWzWZpc;
	Mon, 28 Dec 2026 22:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=tpYkR32EtlIbQkghTEqwCV5od5O6hROZywhzyIZX6Zo=; b=D8Xfib
	Z6MnCnuWKnfAvRKWsgq4RC30+md1Qo7ilRHRqIfGCybULqu/42VyHrXj47XsREJxXvbTaJsRK5pNb
	zAE9abAiWA+afWaFiuKJ5X42McfkAGgj/9b3qbKwdACZhFwAABJkuBEcFjEsGiKUZZuI0C2ztzse0
	IKJ2de4w9giSPC0Ct9eFZXSmdgaiACIPmZoTRgeJeRVjDVCWWtrXNm8lELawFo7g5IoIUFXtEE8Ia
	j6qaHq63uNB+TQ4b2msKmg+VbOy0X7AyomTHakx9FczcZq1wyFmiIHxoAR+wsoLZuUNtJh48DeleS
	fhHZ8ItnA6DXIVILqFfJcfoOiLGg==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiJPd-00000005vJJ-2NRp;
	Mon, 28 Dec 2026 23:41:53 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Valentin D'Emmanuele <valentin@devling.xyz>
Subject: [PATCH net 1/4] veth: reset a verified checksum when XDP changes the header length
Date: Mon, 28 Dec 2026 23:41:04 +0100
Message-ID: <20261228224107.3297441-2-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228224107.3297441-1-valentin@devling.xyz>
References: <20261228224107.3297441-1-valentin@devling.xyz>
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
X-Authenticated-Id: valentin@devling.xyz

GRO or a NIC can mark a packet as CHECKSUM_UNNECESSARY. If an XDP program
on veth then removes the outer header, the mark stays, and the stack
accepts a wrong inner checksum.

Reset it when the header length changes, as bpf_skb_adjust_room() does. A
header replaced by one of the same length goes unnoticed. Other drivers
still have this bug [1], and so does generic XDP.

This patch was written and tested with the help of an AI coding
assistant; I reviewed it.

Link: https://lore.kernel.org/20260721183256.6f49d6e1@kernel.org [1]
Fixes: 948d4f214fde ("veth: Add driver XDP")
Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
---
 drivers/net/veth.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 482100bce2..9dcc723b07 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -904,6 +904,8 @@ static struct sk_buff *veth_xdp_rcv_skb(struct veth_rq *rq,
 		__skb_push(skb, off);
 	else if (off < 0)
 		__skb_pull(skb, -off);
+	if (off)
+		__skb_reset_checksum_unnecessary(skb);
 
 	skb_reset_mac_header(skb);
 
-- 
2.53.0

