Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673206;
	b=3DpiQytfVJ7Sj7n6CAXJOqpflbmpf1SeXxHWeJMUvZQQ+P2sb3Fwj5+qt9LwkeNAS1nS
	 tKFV+fYetdKHF52p6zFyZCVDA2bHmI0Sx8mx1dt24nqwoFERqr6TlbGh50HyfiYnRCZuD
	 7vHgJrTiylAKJUWYBQEvxAIYPKUz6WGGyd7X2wEhUZr3RyP98VakuDG+Wo7fB0OvcHHGB
	 zN8V8fXR2i5jHvh2RQWB0/G7lfnOwiJALInk5uOkrXycXWDYU10k55ySh5sKNrgp4MTqM
	 rGf+hJnTlyTNXC3uclzIgG+9ebVkF73OPkf5cPbJasK2xYKlcCycybAlEPJfjuSU1mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673206;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=FZmZYcA3IwKUKFoS6F78seMCyzQF3+Y0XxuUJPpsdTY=;
	b=Nw2lrOJa7Ja2NWcQGPe6PtHbXwL3KKCeoHsSHzMu66qLDcqQtbxfzBARU7LuSWpOAZE1
	 E6zfKtyy7ctBOlDJhWNS6+/K1e36KCPOdD7EPzZMjb667kZSC4HNLxgRJRhgj+ih7V/x+
	 bUEL8H7HGnw+VuTFfhkTZ3nVCyYzNJxqVSp4oM3GqH5dFCsUioV0IqrbxaIsCBEaXhfeo
	 Yr6caETtGiB4skc6uy/OmouUM4b136wC4jzuBkd1kul61eprc2WtGKcjyGI3dAFJdyNRN
	 xAJl56XoIGjgV778Yc1pTr7NjVlOo5zViyam+//IweWbnM/g9qcGFzPxiD2us7Pgz3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y02YHlZZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01405606A685
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y02YHlZZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CE381F000DB;
	Wed, 30 Dec 2026 23:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798673205;
	bh=FZmZYcA3IwKUKFoS6F78seMCyzQF3+Y0XxuUJPpsdTY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Y02YHlZZy8xhWHjXn6i4+2dBrS2PQVMm/6PFsF/GJoatheMz0vs9EtjNzq96PCbWc
	 ZBEIA/Sk9ZU0avgh1oqyrhB8X4O6Z157qeXIlVAxcPJLwIUWu+P4jvn1l+LjRS6HXv
	 zENxnj7SKW24dvnuPhy3O9wI4UR4r1ZVy5ykYAxLOx2xmO16eSBYOi+8n8ZbKmcEDg
	 FsfW4CMkRodxvR2zLCAP2pex/a1ZNlalOO3oMd6KPil+EfSk1+lX8G1AVI6LPTSxID
	 Zjsa1A7RXeRl59R/UCsPannVuFUeoK/WiuI+fJaiDcIW9tJNDNg9uvJLL1LBbOVltX
	 lNhA2087oLSXA==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 31 Dec 2026 00:26:15 +0100
Subject: [PATCH net-next v13 12/14] net: ethernet: cortina: Account RX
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
Message-Id: <20261231-gemini-ethernet-fixes-3-v13-12-b94cbc2739db@kernel.org>
References: <20261231-gemini-ethernet-fixes-3-v13-0-b94cbc2739db@kernel.org>
In-Reply-To: <20261231-gemini-ethernet-fixes-3-v13-0-b94cbc2739db@kernel.org>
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
index 3167dfe1f008..42214f9253cc 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -1933,7 +1933,7 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
 		skb_fill_page_desc(skb, frag_nr, page, page_offs, frag_len);
 		skb->len += frag_len;
 		skb->data_len += frag_len;
-		skb->truesize += frag_len;
+		skb->truesize += freeq_frag_len;
 		frag_nr++;
 
 		if (!(word3.bits32 & EOF_BIT))

-- 
2.98.0

