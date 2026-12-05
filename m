Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507249;
	b=BM9SlKPU2+qUE0bfDj5WxPrFUsGGHSlSkRCNXz8dCxHYuBXKP+gp9wRn1kiQbtI70GEB
	 7csuZgqlAgREiICjFftInrJ5f/bi3KvT9lYLsQ9xbYApfS1SsKNRAcBiZYogEMRKrbtt/
	 0eqYa/N2xiDBWF91gWikbPNQwHg13g33uOpJNh+IqoVSXA1mgXPiidctL02bwbhNTpPwI
	 YNY8FDlDTXCjdITQTwFvlS5P2LTbi1kk1WskJhyAyulaUPF7AcrcgySadSHi5WHXX4gPs
	 SM7E/XSexXR1BTAi8MbxYLwJ8taq0hECc8F56VJsO6YMKCyozJ3+NG+v2T1JPLFus0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507249;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=MUgClKuvbawuChlQKead0loIdDEqy2m9mWb40BIm/zE=;
	b=kvupIqIDIi0TT9gStCxubowOM948jTgX4mdae+eJxbWKZ5WHCA+/b54xG/YKJL0JkO7J
	 uupTdNB/KgLTKSS9Lt4xd2KgA5LRYEPsAVOXxuPeNtoFGFX2676K8Q88fgaKp6vtDYfNq
	 hyxVzd78fKgkIWZ/+401WM0VSg98cKYODguPgmmujgziA0cfeZ12QOWjG+d5pajtHz8R/
	 +IOYuFUbPZnj1kqZxJoH1cYw5U6atWwcVodjcC7jdKg9auNuOYhiIMwCoAF6d5qv/2ONU
	 fUiKxhVpVJsASfJ6T+z4Xl/s4rcK+strRqL99ys4+2lh/ayx4YIySki4wAs7XuT+AVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XZXH/ep7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3FC606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 21:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZXH/ep7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2924A1F0092B;
	Sat,  5 Dec 2026 21:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507248;
	bh=MUgClKuvbawuChlQKead0loIdDEqy2m9mWb40BIm/zE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XZXH/ep7mFdg5ooN297GtO+3YJJlV9AzfmnuV5Dk7JZ2OD2c6ITDxuGfrWC6uzP3s
	 LkNZaNSgYzU5KmeNeGUr+4+MumjvylLoGyRQwnQeqrToFt75djvdftzNAgWtqbWCNf
	 OF+pJnuNA4oimUiLExoIbC6jtH4WH4Hvsi0ZXIg7zRyRRO2qKM9mM1+XXoyyLfpw7T
	 7Mt2+QmO+RrfU0g63KJgzqwuT9VtYotM+jhNhn6VxY+NR9F1S+WE4czY2BVUW8DRQy
	 qxfS1tftqoN5fqyHuWhSThetRV9m4P9KvLFDQKZDrpxrOrEr0KWhXg5i/+fg30FFz6
	 nCJIV9RyQeP/w==
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 05 Dec 2026 22:46:56 +0100
Subject: [PATCH net-next v10 13/14] net: ethernet: cortina: Release partial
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
Message-Id: <20261205-gemini-ethernet-fixes-3-v10-13-9edd2057429c@kernel.org>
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
index 1089cd0a4b07..dc6e36ebadde 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -2269,12 +2269,19 @@ static int gmac_open(struct net_device *netdev)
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

