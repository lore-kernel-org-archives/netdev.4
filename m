Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673209;
	b=Q53Cyy8S/hebsUcnpY66t+kEuzK5ScB6QA97HW5UxS3BFNU/XVr7hTBAZ5/CbPpzJhDR
	 VEelk5pFfcqnjRNDlMuzecs+wU5maPocnRSeNobVQNI9+HreNyo2lZW19099Teyn80Lgx
	 gOuBhffML/MTq9h5ju110c+JUt5rIHBvENuJ8WiSktV/KzRAFIG+s3HKrYHfyb2ntagXm
	 75yajJy2zoT9i1aQUtpSBWFaNj34q/00MRc/Bdbb+z2qOiMt7K+5OGNNVpzPm78NoNxvK
	 Y/SO6nZL7bQnVFp0leqrmpHvypBW3rl52srYzFgTLEvUpI6rrXQgFCtZOZj7GP5aMYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673209;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=yxbGcZrTU9sgFGm9jIKPyqMHKXq66BbgFd8Gocu+ULw=;
	b=AIh5m/Uveg1w0rLwRxCqQtkm757bdEgqzmTuTpDNxVWDqlPOmXgdWG2duI9ukW5aLlnk
	 j0SHdPE4n11VZuZ1I6iSqYNuw+264iXJibgrP0KCL007fGYBBQIyjJuKR9EbNBFm6FTZz
	 pJuemBmQOfTJLNitX0vuy07a0ctjQqc0zjv1v2joq4vSA3YT9qwjwIWL1lVKaum7OEg8H
	 yTQFfRl/7JUIRGKFu+WwZx56afblgyZKxZgnmg99AWAGpf81rvJdxBXVuIEWw72VoaIeb
	 W83dZbToHzAT7ouUUoc6JDelzKKv+WhVxWByzGme4FaPn0uUAP64KiEBcYWD2HJ7YMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IrZrfm3K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317C1606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IrZrfm3K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 656571F000DB;
	Wed, 30 Dec 2026 23:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798673208;
	bh=yxbGcZrTU9sgFGm9jIKPyqMHKXq66BbgFd8Gocu+ULw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IrZrfm3K11gpeZl9BkFdEKsHrR3t15W2C4VVAFAogS00yXjD0TiLkanJgh4gS8CGN
	 eq2KuIyxeOmXdoOweD+XGUXXUvL39SEj/vHwFyC1s6bf/AXMywjO5G+3jVTzYJo0bz
	 3B98MydEHHFxqG3eCA93eDI/yFRBUDp0QkPcY/yaTv2kWPg9KSS/34fUiX0PM0+4sj
	 Mha97nbzMiNWb6Fn9VfsQLPMHNZBA7r+decQ8t8Vg8HHG0keCBgWk6COm+g58T1VrI
	 /ocfMXQ3y25lFfEpX80ZB7/UF9eQ7JkM5pcFB5ig0LYea/Gy9rykB/VgawXh96dEb1
	 H+El4/JUYUcRw==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 31 Dec 2026 00:26:16 +0100
Subject: [PATCH net-next v13 13/14] net: ethernet: cortina: Release partial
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
Message-Id: <20261231-gemini-ethernet-fixes-3-v13-13-b94cbc2739db@kernel.org>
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
index 42214f9253cc..3739636d5919 100644
--- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -2330,12 +2330,19 @@ static int gmac_open(struct net_device *netdev)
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
2.98.0

