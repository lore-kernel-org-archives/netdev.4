Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507246;
	b=uYYNXjBwsiHPu5mpJpHohYlP0r4KDpMv293nVE8feGq8/jFpvj4mmhA4RoRTUneBQIdx
	 LM9ji9JleriAhlUDiTXwXiNaBFJfGrVww26rPxmqVUKOKVVfWr7JZIbu36zr/8RRfghmD
	 L3F+rr+dfGKZ11H45diZMUJj5Hk23XtorlRC06tNTqoUWHjVxnq1ruER29LHBpcnu+rcH
	 ZruLXvt+1SwEMeDbOPGweKQJRJhHRDbKF0r28GCi7V4BBqgCbKWXfjAdmktmuh/0Bw9Jb
	 42CVFGlS1srViYhDh2HeT9hqWWBmSEKK1VjtjolCL3g4mOlDupsAp+WAuMBMKK7e7yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507246;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=XaMvItSLZyY7NKb7vxfu6dmMGPa7oCrYGroIwyvJnio=;
	b=Fy0fd6S1399HNexQEK4Gtl1G2mLlwwUNhpy7UVKX1fzzKri6JGOgv+MCP0B9LMww8vrl
	 uZkmpxa+GDdwOIaM1pcuUjpAcrMAq05ERF1EKZp0iNEzleu53HZ0B8WVkolpHLANU+Cjv
	 oMff+5TuQUHvfOU6a1SeKUwgwrniA9XcOSJFxUejJcx+QeK5nXV03hg8TR4/s6P3Vs9rF
	 wpZslp13SyG3Ezqp2M8fa3GHfHuKZjLvvVv1S2xzhxkfrOSYuwmuMl4CRPZ9FIo+WnC7O
	 DoI0Wxwv0/yg8yBcDOxbt4cD9x5IAWt/w++ypbp94GU8WnSFP3Gzx3hL5efx/cVtEmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MrmOIGlp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBA3606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 21:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MrmOIGlp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95391F0092B;
	Sat,  5 Dec 2026 21:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507245;
	bh=XaMvItSLZyY7NKb7vxfu6dmMGPa7oCrYGroIwyvJnio=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MrmOIGlpp9Ytw/KeIFTQmCd+EzrRmh+bV+RcjJs5gqYv01hic+0WwgFsSK1SytvMY
	 orJViavzZO2ERAILbVbXGCZNpVuI3VfDAnK/LOreXBkH4uaFc+Q+nkYyhB+qJtEMgs
	 twtiuW44hBwM1icnum/PzcMAu0a9mPIjOsljx1ROp2m48wOGMIn5cpBzYOCrTDun+s
	 BBjSnSwSQFGNXBHnawm6FN1DcZf3qQWIDNZWm8f4giRuj/t0+ObDKR2VhJ+pBdlPwj
	 4VWXyTfIeX1EloCaTteBZ62K2ZmPexVO88cr0N8Hw7C23Jnh9TKqA9q3aVmld/add7
	 C68esXD/yFDTg==
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 05 Dec 2026 22:46:55 +0100
Subject: [PATCH net-next v10 12/14] net: ethernet: cortina: Account RX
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
Message-Id: <20261205-gemini-ethernet-fixes-3-v10-12-9edd2057429c@kernel.org>
References: <20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c@kernel.org>
In-Reply-To: <20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c@kernel.org>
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
index d23b625e4760..1089cd0a4b07 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -1907,7 +1907,7 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
 		skb_fill_page_desc(skb, frag_nr, page, page_offs, frag_len);
 		skb->len += frag_len;
 		skb->data_len += frag_len;
-		skb->truesize += frag_len;
+		skb->truesize += freeq_frag_len;
 		frag_nr++;
 
 		if (!(word3.bits32 & EOF_BIT))

-- 
2.56.1

