Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902058;
	b=hYolRHTVhygC5+EL8AXIaPiOtOoHapB0O3zUxc4U8jMzBgL8qlncseJZTRaLUmyjM+49
	 W/L9hrJPE8NX0jvS1Payj7hGzdbuWUohlkk6KyoUcBEWQS/YHYx8f9x/EX6xUO2bJCWmc
	 haE6T0o+06pgOZVafM0aYXT6mGJjoHalWXqJ3eYKZUvEv/77I8qJQmjsfzvyfAaCoKTzH
	 LRVkVfDnsnq7z3EW6k0vmFJ8TZeLRqvnhTZoZ4c1KDUsACX9RM/deZyJuGV0uy7wqqQ2A
	 UZQcPu5IFnIKk6eGHZiFBoxLS2uBc6OsPBjJpVU5CyePjT1QlVo2TaPYDjNDJmBwVXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902058;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G7i0V517kHkT+BWpRJX7YFUkWeqV+sFZzInjlhRw3Xo=;
	b=ckJH8YWe/gD9QvvplutVNChCWWjUIWZm003vFeJG/CSknCo1uRxnoXHexCyWEjBrRWTP
	 N3yNT6xGbAdaO5JIjbVJxf6uP9u36dLFwxw6JVenh6ZRvcv2p7bGCs99q3pYKdPO8aUL+
	 cENW8vu44sq+FJ6iYRVfAIeLsKMSk5/ZhQPFBhC8AQCJi66DZPVYnmY/WGab+vFT98BQr
	 6HfPxncuulxqw9hJdOrqdy75hsNv/VA5UKmmF18fJD3QGxpNRAWniCl3dlKNWESsTTuZa
	 3QC9u44RjpSAGgAXggEEqLSfwCqXI27fVjZdW3H8D5W4xh45HX2CD8t8k9earwS8x7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=X9lZdfRd;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0DWhc01H;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1894606A684
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1894606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=X9lZdfRd;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0DWhc01H
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796902053;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G7i0V517kHkT+BWpRJX7YFUkWeqV+sFZzInjlhRw3Xo=;
	b=X9lZdfRdMe2UBwNi6zraVZNa2IUGnAaPdmsbF6CSF7LxIXwej5SPtRSbgmXE0kIwpGglQP
	z17dTonWPrXV4sMwAt8aH8Q3j1Yke5p0ofmkv6c+ZAgyhVJjMPPh4SdtbkbbIVF0+I4NU7
	HS9bff1ft4AV6aYSHsVe/uiYONPFfYqGV/+W0pnboNEpXwpFY1ksCPDU92xpRq9KjpOAvr
	TWmfIkHLasT+J7kV5J8TE0m8uhQWu2gUzXzhv/LPXNj5wsv/pvxKSVadFu376mNnUXSwD/
	WHWz5txiHx5XQPTQVtiO99ZFf9PpkAPNCHw8QAtMB8i8yUJu4S0LNJZiYKAVxQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796902053;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G7i0V517kHkT+BWpRJX7YFUkWeqV+sFZzInjlhRw3Xo=;
	b=0DWhc01H+28WGxcfgKmKGN69kbFzVS/pBARIfMD1MPztjC+5eEx4p8HRAfzer65P+qpfHm
	NoeQS9ikIDw6EBAQ==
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
Subject: [PATCH net-next v15 6/8] hsr: Assign a socket for cloned skbs
Date: Thu, 10 Dec 2026 12:27:22 +0100
Message-ID: <20261210-hsr_ptp-v15-6-a18a18130a52@linutronix.de>
In-Reply-To: <20261210-hsr_ptp-v15-0-a18a18130a52@linutronix.de>
References: <20261210-hsr_ptp-v15-0-a18a18130a52@linutronix.de>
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

