Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412193;
	b=PlmtvzevLzDWLl5/WYsjAjCtd5qs7UTJ3+SXfyBxTdjvhFxXDwVAuIQ8GucilXVRWsrH
	 yC4QsrJXQLP79VNfZPAMZFyA8TEL598rDoqtiDSMwDjGDI5iEzP8nc3ZKVPlLDLeqZaS/
	 8q8J1v8ujBEtsBVyz/Xylf8wvFq5zEX8aEj9flWnHck19lsezV4ztS1EovSxRLSZP+TK5
	 L47E3a2pHUnyNJUI9b3W759s+u8J360EWaVOjdoLsWluqCWkBL/uwONAuTLXEEkDtkiSM
	 3t8juArzamgcOOHi8JeXzAOQVhFTi5EcnPhUGzLP4B4bnTsA5ZQcJF2cnwxg2TXQAGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412193;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G7i0V517kHkT+BWpRJX7YFUkWeqV+sFZzInjlhRw3Xo=;
	b=DUh2SUSUwt+/Xqx1vWI5Vjib85MZ4YakXLSjuvGmmDjbTtgBD2Y5jufI//vYIH+6SX9C
	 E7LCXuGYdLPX0aqjlLH7AHSwwPjee4P1Zq+CofXpSam5rA5ilqWyR4CzvAAoSlK53inMF
	 OkGLOl1EGinh5GyldDcd4OI44peRP6GfkKG0RkAZMhRpYEn+ATdWwI6ZG/xJVZ2okVf3Q
	 G73e3UWRPp7LLlwvJRrpkEgDHDcS8GkcRDux/J8qcXyANcg3SJUoqEOCAlCIxa4SXllfw
	 F65ewzf/uXfuKg5BKxTOTdVHZZTnNfnijTTy9bhMxJkwqRk3oxVptshLjzACuNSpVTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=LzVIm2Df;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Lnwuhb8p;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0545B606A333
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0545B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=LzVIm2Df;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Lnwuhb8p
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797412190;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G7i0V517kHkT+BWpRJX7YFUkWeqV+sFZzInjlhRw3Xo=;
	b=LzVIm2DftYww0kOzS5kcNI1NhJ6dcPimtj9fm19P13Kq8A5zmFsp2ao2r1tnLoTROSJcbC
	FHFp3QOC69TDy2J8Uju9wjdv72HnzwBfnnFpuGMP0IYpBWSZcwZlGiIflxBQMAH+VQcQkK
	PhQDanDCJ9zpetT2SSxUFb7V2tLZ8Hh2UJfEZ66HVDyXDMge+ASwhoQNNZ8S9B0EkCYQa7
	+XfF/EX/PIMBtFtxz8y8t5dsPUSou9Ipyer3FOKE9maQaZox9S08U4VQucZI5AdXzw1ZtG
	aGO5vYYYr/PGIGd7MGL581L3wgEaZkwfkh5g5ePHtms1ZDowybBpN/wLfYNxPA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797412190;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G7i0V517kHkT+BWpRJX7YFUkWeqV+sFZzInjlhRw3Xo=;
	b=Lnwuhb8pPeekGaJ2vTKX69J2yT5Hj30YGtvBXg0F+/gkkVLrVTOnnJGw7VBwmzaKXc4iwE
	wlcsAavedVfM92Dg==
To: netdev@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	"(JC), Jayachandran" <j-rameshbabu@ti.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Danish Anwar <danishanwar@ti.com>,
	Daolin Qiu <d-qiu@ti.com>,
	"David S. Miller" <davem@davemloft.net>,
	Felix Maurer <fmaurer@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Neelima Muralidharan <neelima@ti.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Praneeth Bajjuri <praneeth@ti.com>,
	Pratheesh Gangadhar TK <pratheesh@ti.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Eric Dumazet <edumazet@kernel.org>
Subject: [PATCH net-next v16 6/8] hsr: Assign a socket for cloned skbs
Date: Wed, 16 Dec 2026 10:09:15 +0100
Message-ID: <20261216-hsr_ptp-v16-6-4e49015e0e14@linutronix.de>
In-Reply-To: <20261216-hsr_ptp-v16-0-4e49015e0e14@linutronix.de>
References: <20261216-hsr_ptp-v16-0-4e49015e0e14@linutronix.de>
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
Content-Transfer-Encoding: quoted-printable

The cloned skb does not have the socket recorded of the original skb
because skb_clone() clears sk_buff::sk. The original skb is never
submitted but freed in hsr_forward_skb(). skb_tstamp_tx() will only
submit timestamp information to the sender if the socket is recorded and
the TS flags are available.

As of the recent changes everything is available except the socket and
the requested timestamp gets lost.

This does not consider PRP part of the stack. The specification says
that PTP-PRP packets do not have the RCT therefore these packets can be
sent directly from userland skipping the stack.

Assign the socket of the original skb to the clone so the timestamp is
forwarded to the user. Clear any timestamping request for the cloned skb
if there is no socker assigned.

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 net/hsr/hsr_forward.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
index 1d1d75ed8cd06..719d2657df942 100644
--- a/net/hsr/hsr_forward.c
+++ b/net/hsr/hsr_forward.c
@@ -12,6 +12,7 @@
 #include <linux/skbuff.h>
 #include <linux/etherdevice.h>
 #include <linux/if_vlan.h>
+#include <net/sock.h>
 #include "hsr_main.h"
 #include "hsr_framereg.h"
=20
@@ -347,6 +348,11 @@ struct sk_buff *hsr_create_tagged_frame(struct hsr_fra=
me_info *frame,
 	if (!skb)
 		return NULL;
=20
+	if (frame->req_tx_port !=3D HSR_PT_NONE && frame->skb_std->sk)
+		skb_set_owner_w(skb, frame->skb_std->sk);
+	else
+		skb_shinfo(skb)->tx_flags &=3D ~SKBTX_ANY_TSTAMP;
+
 	if (port->dev->features & NETIF_F_HW_HSR_TAG_INS)
 		return skb;
=20
@@ -582,6 +588,12 @@ static void hsr_forward_do(struct hsr_frame_info *fram=
e)
 		 */
 		if (frame->has_hsr_header && frame->skb_std) {
 			skb =3D skb_clone(frame->skb_std, GFP_ATOMIC);
+			if (skb) {
+				if (frame->skb_std->sk)
+					skb_set_owner_w(skb, frame->skb_std->sk);
+				else
+					skb_shinfo(skb)->tx_flags &=3D ~SKBTX_ANY_TSTAMP;
+			}
 			goto inject_into_stack;
 		}
=20

--=20
2.55.0

