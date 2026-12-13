Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122103;
	b=Yb6/uTYdGGZyBw6dTE5xmUjGHQGLLZZWZmDsgOgY9l+wcD9mxixnlbpF520bevgGZ02U
	 DbGutB1fm/uwFLem/wEKg45WMXuasa5le/UkB5KB3p8CanSMFUOtgGnwfH2yTwigHbrgB
	 e05KalouRwNzxWKskgJBNORnvoXvyq5E0EM9XGXfCb/2vzUh1pmma1w1BUhPEPX2aL7ji
	 Txtbx+B7YczWqvDj4+MUwqhCtjPlwLjCkMdOM1Q68DmEJpYwvRlYiydEJb+I0uK+ZhhBf
	 qmjP/zQ6sEMexQxnpECTizvspVM6eS4wnENmJGTo80ryv6qOCPPVdbFuH/JdlMlYeEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122103;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=YzZyz3N0l30KRtxb9Jt+XAEXZs7fsJ+XS/nWZM4EW+I=;
	b=IsVBEQZpAqmpmcsKKhu8GosSGNQL7HxtkelSDp9Wf4X24+XjR1y9YPsDaes2rnuPEm8R
	 TAvIHrhmp1ymGsF9YH0cqziodonlHvYgeSR/r9zSdeBp2c1hacqytKbrsCg6ITfg5UFxN
	 Pt1KQ0QxR/IX/DAWRrRFx5BrB+n1K6FmWclBWTnoflrDdZD5vQSAlJsPRTJqA4JFSWOrY
	 +rDfOAia97IeCb8q4u0tKJwIb7O2nPVPHUKYCBx5iUlOHTHCdG6EIAkstBV0Tze+24iad
	 BmDm+ijfuHrQYoKXLPRjODvYlwlMQPOJW1mXn2o5D5wicB3TSPozfb/v7x4KAXdGY0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R/QbeBoL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87CAF606A31A
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 00:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/QbeBoL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAE811F01566;
	Sun, 13 Dec 2026 00:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797122103;
	bh=YzZyz3N0l30KRtxb9Jt+XAEXZs7fsJ+XS/nWZM4EW+I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=R/QbeBoLmubJa24gzFah6aQhEU2zi+kXS4cUcsMiqYmqjBKiZE0Ibtpyq9y8v4ERJ
	 /LlUipowLtl/28bXM/OUmQwHabYpKVtaVaLs+rBMmBQNcn5rbpOnXa1IPovP+fW3FU
	 da9sHfWYtPgQcR9aTUbkMaLklGBJ3sWSrKVjU9D2q83HUtFNeS9+HgjZ7kFPr/sVKF
	 YFuplOQ8s6NIFaeYjsvS+EWysxtUCH/22oSAJO3pHvMnXEoPaKIpIyOn6fMohVRdan
	 YzoFHYyuFQ6oYlcIIJpEDeFOA26lc5rWSVw3/7Is9HPEf76piugzEXfhWJ+hmCFE6r
	 tUDlafp3zgwYw==
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 13 Dec 2026 01:34:31 +0100
Subject: [PATCH net-next v11 12/14] net: ethernet: cortina: Account RX
 buffer size in truesize
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-gemini-ethernet-fixes-3-v11-12-ecc01681f695@kernel.org>
References: <20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695@kernel.org>
In-Reply-To: <20261213-gemini-ethernet-fixes-3-v11-0-ecc01681f695@kernel.org>
To: Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Willem de Bruijn <willemb@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Myeonghun Pak <mhun512@gmail.com>, Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

gmac_rx() charges only the received payload length for each page fragment
attached to an skb. Each fragment pins a complete free queue DMA buffer, so
short packets understate their memory use to GRO and socket accounting.

Charge the full posted fragment size for every attached fragment. The skb
already accounts for its own head separately.

The issue was found by reviewing the RX fragment accounting. The series was
tested on a D-Link DIR-685 with media playback and ksmbd transfers under
ping load.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/ethernet/cortina/gemini.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
index 42f1355f2cbc..4162570f8b39 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -1917,7 +1917,7 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
 		skb_fill_page_desc(skb, frag_nr, page, page_offs, frag_len);
 		skb->len += frag_len;
 		skb->data_len += frag_len;
-		skb->truesize += frag_len;
+		skb->truesize += freeq_frag_len;
 		frag_nr++;
 
 		if (!(word3.bits32 & EOF_BIT))

-- 
2.56.1

