Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500401;
	b=qSsOTBPk3F1wPrhpaqbvtlh1FfNda+N+pKecTY1eYHry9qNW53AvSSyzBHLV74m6Nq9K
	 D/OOqpCw/pR4dZkcuIlfrRMmWYY+ooTRgobUD4XhEBvXSKB16XOIykkSwk9XSJJmwSx1r
	 6z08Lv/VO48JHVpfOWHlyIPXKsPx7XUuydLIl4jaIqWqmzH2NXCD2rphcVSHUFH98U5lS
	 kh35AVx+xQpjEFWVFbc1Fsoah8OCpBKLzPg+KIRvyxvtPx5tbWycZGtHL0SehBkggof6X
	 LRKjmA1GCZialOcevsqCLwhiQ1f6nL6pUUC2QK3p+H3V+O0GAQ3cNbgJAUCcmbCtlCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500401;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=yjJxD0GVxsjlSF4BdJ/KLtdStXgt9PE3+Hrjaonii/4=;
	b=z8R3NBSe3cAolaRsWYuzf4In+EpgePvq9vt4IxgGgAHN7HhEHvNJQGV6EjA17w1EugiM
	 8wk/S7yq/VB1b4fLoQzQ71oDAOrMY8lf/6IxdZd/153C5+U5BZwQIthmlcHz6MfFy+c11
	 TeqYVOvu0mhzUmrUuosZQKERkj8x9wYZBa6jEU6COgSolbiAeUHL5aMJvWFNYC1bAu65v
	 An4AkAIeANDfZT4apmte2GEaXzDxzH/ZCBuXAtwZDVgXXnwgPtkBEDAMyOdhoDyeqA54y
	 IoxLu6KBOuh49RuwcW5jyB9qTXBXyIyt7FTx2bBi7ORBavDT2RtPvf8jz+ZczlPKTYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ds1NIY1d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0EC606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ds1NIY1d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31F301F00936;
	Thu, 17 Dec 2026 09:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500401;
	bh=yjJxD0GVxsjlSF4BdJ/KLtdStXgt9PE3+Hrjaonii/4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ds1NIY1d8zEGmrGFiciSEAR5rO/+lBTRmnBG0gkvbJYCK/8ldKFnwk80M385k5YFW
	 q06rgHNoqcbd8YDCSxzYlEFEMhX+CK1DI6V0eZFCeCxyK1J9Iu8vzBI9lJh5IvxzRg
	 t+XOrfPK/KIVCZW6Bh+ZOjI933B6w2fZ8109iDNloBYIqQSxCTlYrnFo97/xnAHS9w
	 VCb6hSjGXu5BaRBVqxxE3mHT4IdFAK/rHThi7Be1top9sHc+FjQmIb9CXDTjfq1kam
	 TTRrESALki5n10McnOjGqQGrUZXFMx2LvRCDN7hGGDkLEVNEDZEhHJ+OH866wsGrXo
	 QzMNds2scpZAA==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 17 Dec 2026 10:39:29 +0100
Subject: [PATCH net-next v12 13/14] net: ethernet: cortina: Release partial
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
Message-Id: <20261217-gemini-ethernet-fixes-3-v12-13-5734fa072481@kernel.org>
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
index f3e61c901142..308b873009fa 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -2315,12 +2315,19 @@ static int gmac_open(struct net_device *netdev)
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

