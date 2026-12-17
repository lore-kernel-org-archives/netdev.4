Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500398;
	b=LZeqUn00UI7MAC9z9ytZ8t2E8EHsr7S0/x6sI0+YPKVvTrkKKMws+gMeP602UfmB85xy
	 VxnzcTMpQORDwE0WeZrsyBiY+KhbHcfOSdG5Aa00Q22KnEbE7iYrV/y9Vt2tRZZirEjGX
	 bAa504FihyJO3iZcgzvfR/K7jZOIBQ/HoFXDgsw6AFjNEWRB7U+ktpkXCBy7h/bTONKbU
	 vX/K5GlioxuvstkJWkUx6aJbcgpLZZjYtyaiWaXolpW5awFPaEHk5zV5iDdgTqxQ8UW9M
	 wReVneQuPsjjUMdvr4Z5TM6IO8c2lCjQUu5j7/u3MhVmRQns95m8/w2XSbsdGvZsSYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500398;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=fFLrIDOOBprRkMDtMrupRJKqPHEgbO3vLmO6Z9jlp3U=;
	b=Ydw0yZaA7htTnxMEmKDTwOJuw0mELO+l9v0yvMVTKBmAwl6D2LnpHPjRlrQlVywG+jO1
	 oPeN4kbaF0xE+Rh/EkXZgqEt7PQFw7jsTPdqm4cKqL//Wmtc3A4c3gT2VB1GXUxRBzhCY
	 QcMD9662si1jGw0d2lYtpiHW/+DIGt3J5UcN+G4oi/Z+GLEM4PPM4vHSGrLQTzBWuPMsf
	 K+en4oalJsJpU9QdM58R78o2z5xGF4ZjLLPWLG4IBC1V++Ob/GvZgn3b/vPUhYTQ4ndER
	 Z4MXfXbAzW2v4rUx1tiqnLNbHbG/+ssEDFcFrI8OKoYlOigCGtB49bAK+zijrixXbEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3wOXMe2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C16FD606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3wOXMe2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 391D51F00936;
	Thu, 17 Dec 2026 09:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500398;
	bh=fFLrIDOOBprRkMDtMrupRJKqPHEgbO3vLmO6Z9jlp3U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=K3wOXMe2rgDOBEVLEgjUxUFXV+XPhWoTY7G9oULLFMAFPt1FCBMyhzX+rzso89Knv
	 +6yrWuwRqBaUrAU4YXBNJcJTJT+1PDQ9xpnUPLlxhrdJIaQ3SO9W/RnuuiYEqynbHZ
	 AfkPdYPTZvgxrESniulGqJOc9mUqySMG84asQ332g+uDpNw2GMr+lpWdFEYLG8Z5ak
	 VSRtRtByMnhMHYVyn5g3HSC/TTJCH/M+5mKFV5PxldUCg618LuW7SIxuMKSt3EavfV
	 sY9zXobgrt78/1yAJr8sC2QqYluDL7jYIVMyTLCubNgagRsPhkeAisXIaqm971AF0X
	 EUFqaOkxo8G3w==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 17 Dec 2026 10:39:28 +0100
Subject: [PATCH net-next v12 12/14] net: ethernet: cortina: Account RX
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
Message-Id: <20261217-gemini-ethernet-fixes-3-v12-12-5734fa072481@kernel.org>
References: <20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481@kernel.org>
In-Reply-To: <20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481@kernel.org>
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
index 984f412a2985..f3e61c901142 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -1920,7 +1920,7 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
 		skb_fill_page_desc(skb, frag_nr, page, page_offs, frag_len);
 		skb->len += frag_len;
 		skb->data_len += frag_len;
-		skb->truesize += frag_len;
+		skb->truesize += freeq_frag_len;
 		frag_nr++;
 
 		if (!(word3.bits32 & EOF_BIT))

-- 
2.56.1

