Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122106;
	b=j8yr+dmTmJBQdf0d8CmsT3mFaqaA4ZM4UzbUChZppHpUqlBfgfjHPY3xGKSvqJy0Rl5c
	 NXvL1CJ/Y88i9fj3eGBIuwIJaJd8dVIyCFzyK0cd9ym+RVQSWuo2Ooz6LrTBflt4MAuFB
	 Zxma5pki5T2dQYq+mIxOrQvzqYXktp1sz/16XiKlJXXGjlSP4TCTqT0J9UtPQMvdspfHF
	 zTfjuIxGrzJ2n4pSVJll4koQyLqZsaxSBRmR+rBkjqCq2SFzWv1nSH+mIlOZU3LJdHLte
	 Jy6VWDQ2TB/MriZV6J2k/1s3wmb+K8BfV4+5Hn6G8JcbFadB9q3q6dT+yINeVf/6yQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122106;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=LQaXtDSXiRTFttLaeYtrcYEyWUEQ/FjMsJXxN/2QwKU=;
	b=wO2nLasx9d5JXRIs+mWyef3tLutI2ECXQhGx9e51V6YZk6NrS/D4Aj+E7fdY5tHwaHGr
	 lCdztfVF+PuF8L9P/G2V2zMsAKl+gMODlZTa7gOttRDdtxqyJ5H2aXGstcsnUPgUJz5E4
	 zuQlTgP89l7oG7IENboDMXJ/5oqKGogTNlRhhlIFuPIKv26Q2dLE/+S+mrjAhX3ciOBMG
	 L3CfhdSi4gklIimth/Jdm/rHa7/0vTDsgI8ls8DvTz+KPdmUz310QlK2mKv1Te5WE4S7d
	 OFLH6+1xlZfEs9qBI1TKoFztNd4yQwVCTPzTqU07SIPfvymZFlxtlbYUmELVIkBzfTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCND518O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9F7606A31A
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 00:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCND518O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A40C01F00936;
	Sun, 13 Dec 2026 00:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797122106;
	bh=LQaXtDSXiRTFttLaeYtrcYEyWUEQ/FjMsJXxN/2QwKU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GCND518OD/3vvwTeoXfD4tHx2nO6ahLs8KqHQXwfjSZACIBBDrtRhWnhQvTaEeLbq
	 4MMMpCZ20OXQ7e6wUf6CGTMs2VnpLEg9SEClKy4ajFnpxc1n1ghwF7AdVtIqY60EDo
	 BPQ3zxoVmjiSWEvWPuHPr31DqfOY64LdUlC/VFlzEaJtdm4TrqPyIQAFcAKAeUNAZE
	 bWNUkhjqzQfLqb5tYB8yTUE2l7+3DH8pgbLqw29/+gpxPoqBizC4Pte9IW0yynhzAb
	 avv28qEm92/6ZGptEvIxcniKu+04bCf3IOcYEZAvW0v0I9onUStWJbwtPYPTMZV3GP
	 KiBOq7FiWS6jQ==
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 13 Dec 2026 01:34:32 +0100
Subject: [PATCH net-next v11 13/14] net: ethernet: cortina: Release partial
 RX frames on stop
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
Message-Id: <20261213-gemini-ethernet-fixes-3-v11-13-ecc01681f695@kernel.org>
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

A NAPI poll can retain a partially assembled frame across invocations. The
stop path clears port->rx_skb without freeing the skb retained in
napi->skb. If the interface is reopened, napi_get_frags() returns that
stale skb. The next frame overwrites its fragment array from index zero
while len and data_len still include the partial frame.

This can lose page references belonging to the old fragments or pass an
skb with inconsistent fragment accounting to GRO. If the interface is
removed without reopening, NAPI teardown eventually frees the stale skb.

Free a pending fragment skb after disabling NAPI and before clearing the
saved RX state. Count the discarded frame as dropped under the RX
statistics sequence counter. Use the irqsave update helpers because
ndo_stop runs in preemptible process context while 32-bit statistics
writers must not be preempted.

The issue was found by inspecting the partial frame lifetime and statistics
writer contexts. The series was tested on a D-Link DIR-685 with media
playback and ksmbd transfers under ping load.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/ethernet/cortina/gemini.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
index 4162570f8b39..12fa3e730189 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -2279,12 +2279,19 @@ static int gmac_open(struct net_device *netdev)
 static int gmac_stop(struct net_device *netdev)
 {
 	struct gemini_ethernet_port *port = netdev_priv(netdev);
+	unsigned long flags;
 
 	hrtimer_cancel(&port->rx_coalesce_timer);
 	netif_tx_stop_all_queues(netdev);
 	gmac_disable_tx_rx(netdev);
 	gmac_stop_dma(port);
 	napi_disable(&port->napi);
+	if (port->rx_skb) {
+		napi_free_frags(&port->napi);
+		flags = u64_stats_update_begin_irqsave(&port->rx_stats_syncp);
+		port->stats.rx_dropped++;
+		u64_stats_update_end_irqrestore(&port->rx_stats_syncp, flags);
+	}
 	port->rx_skb = NULL;
 	port->rx_frag_nr = 0;
 	port->rx_dropping = false;

-- 
2.56.1

