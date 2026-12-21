Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878397;
	b=lhmeA11WoQIZyDC1W9nqIQjaXN8FDsP0tGT4VidJPmUb8emvms1RSMptUMIUY9ofuBbX
	 rUDNtL/YsVs5VPbjOVLCyMnJ7Wr6Bh2DZF63D7v+yl3ZQpWvjAUTN/TUGeWNGvt7FjUAK
	 kjJTVvh8mj+jV0qRpfAImYWOoJoT990XhVCouEN1Jz61OZYrUeQzRMmRu2hk7Fw40BUGY
	 BC0tApxLNfk4wWxRhJcPP6z4sGxU65FVE4FeFI9mjAdx5DxMAUNtMzobZ9fRH0GY20TZb
	 UUOYD+6xG4nMg5P/oFuipIQHcjOqnxAoT2nCQ/OZLN4EEV9XxInYg2NFSMORjQhlZYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JwillElMA//jIe+i5YCyD03LExm+mpwBqeIrHLgLUyI=;
	b=iQiyjoCTbcGblA4xqSZ3LhsDgUukpU5TA9IT3K+3uxDCFQRZF2xVUy+n4Eh9acokcZNj
	 bwrN4bi5K/TVyxXHYy8cynYtZK2orOaSVqBHUMn2vq+hBnapqrWWLr6taTWMuzYuwYcN6
	 pgnFRfz5EdPBfkveoB9s2HQzYIe4m1AZPgpRGI9QcaSInWgO63bfXDr3Sq+6kzPaVqIls
	 RHxkqpyHmSP/+gnCqBVlL8wrMmLEL3i00TcLnYA/Fn5hOAGr7q4Zo7YJPcGqB/USWMADJ
	 YBMkmB9lBpKdC3RyZyuNvdYMwAWu8ibqQnRuytHk/fUJh2lEmvIN1CAh5oho9UI4o/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Y3sFitku;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B915860839F9
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B915860839F9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Y3sFitku
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso12820b3a.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878396; x=1798483196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JwillElMA//jIe+i5YCyD03LExm+mpwBqeIrHLgLUyI=;
        b=Y3sFitku+I8PzhixcsP/q3VyZXKpvEsaFmlySb+AwWMXEQjHLlXeY5p87Wf0x2CJMC
         RUu2xoZttgDf71spfnhEYAfY39sG8GqGBff7AJ6Hh0IGXX0OJ8k+naC+4lZquFIKhtDn
         XQAigNQ9HPJuZk+nwXMIbzIrsg64SW1vHFrPMNNo0LwV34gXFq/rdfKK+0gXO5JRsCgP
         x/zC8FmAcFnZaQnL6IMM7SeDkJpV8nq24FG7EGI1UzjABpz/NGbI9VtJyxtcUEGAsC7M
         m0nCBEDpTg3evA59XygSWbrBDkFz1NgqeGcj3OiamxyfSXgV4VDJ/n5yZ3RdVJAfuabg
         IvTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878396; x=1798483196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JwillElMA//jIe+i5YCyD03LExm+mpwBqeIrHLgLUyI=;
        b=mibqZ6PfxLgjDm5B83/V/u5mhQAOxTPPo/gCwvDK9UrtN+/Xg4YUAqMZVkSEsowqe9
         vuFmm1PwtjUR67FGr/VzVFDXjVbUverEkdW3CqZibU4oc6MjSd6jP1vyYdswW7BSuFBf
         dOzTCmCb1C5X6+FuUEA3em44OpIizWXN9i8mXYOkzkw70rVRadX+ss6NjUqPZinoKbKF
         +aCNKqIqPSANLx55gOr1FR/COcnE8C3Z0+upi8BMjQ7mWi0KFYU1RdS6TiokAzukTh2C
         74XCfdwW3FcUc/fwq4sPnm35ex56XwAqujA8zDmx5rcP3k0QQIWsjsrSHcFwsSTf3/gz
         UAKQ==
X-Gm-Message-State: AB4q+uHbTn0cRfRWMbUcsUze9Fg5wI+sI6hyZGL5lO9uI6RaRUf7tY7N
	Ybdanagf3oySHbaOP5c5XdAQGmAfw1pbyXb5zV2S8JrNhOCV41NtlyW17T/sBh/aVYnUVQbb7tt
	W9LbZKAyvhQ==
X-Gm-Gg: AZFdTZfdyhrfQut31AaC2vYaQ3bs49mltgt0IEh/wUPWanU/d6CawxboRQgXNCPVswo
	ObdACR938L6FCsfqFZtKQR907FAy4bCCHc3buDrt4ZXLZBEaVC/KUALFSrh2PePLxFIBWkuh/m1
	/RjvyghaQjUxBLtCGpUvYfXcHx9GJvCYr5oUsfOsI2rimLUZVPFGp9q2EFCji7YXdB/Y1G6CMdk
	CY7fyPohnOOH8uzgZTZdYSEYPDHWstzb746jid6y8x1tEeA+wNAGAiZxhLfuAZ5cITdn3tllrML
	I8zGVQ59jdAlH6uMLGmKu/9tMyFJ3P91aMXNfPxhv3r3BLi/Jci1eJXEY5GE1qePuDGY34QR7dF
	K/OvtF+eyV8qDNat+K4kVZ9zhRCudtiub5TC7xvU84GkJhxoQeVss7+ASf4WDaLNluPi8MyrD+K
	yQFGM67H8NkvTK4qncG/t+b7vgeNPRh8jYpVmieekTkeKhSWiuBROzOTUyLxxtMusW6UCLohmpn
	D8V+cBLfcyNOGZvLOetfvFaLHEvGo4U5WHLAoN1wzwn2/t2n7/Ky7QsfwfyrXFIIFtDE6YnCSPp
	kmA9rd0B29PoezVMM+9DZbE5YmNlmF7YX6U0RiexzCnGdJSlWUc8wR4YGbCmsUEL7XlfyewlXkD
	I/+xcj+d9tt1hnQ==
X-Received: by 2002:a05:6a00:a21d:b0:8f2:23d7:2cd3 with SMTP id d2e1a72fcca58-8f26fc4c9bamr505114b3a.41.1797878396178;
        Mon, 21 Dec 2026 10:39:56 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:55 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	intel-wired-lan@lists.osuosl.org,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Gerhard Engleder <gerhard@engleder-embedded.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jeroen de Borst <jeroendb@google.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Praveen Kaligineedi <pkaligineedi@google.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Meghana Malladi <m-malladi@ti.com>,
	David Carlier <devnexen@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ankit Garg <nktgrg@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Philippe Schenker <philippe.schenker@impulsing.ch>,
	Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v4 8/9] net: ti: icssg-prueth: free the frame copy when XSK zero-copy XDP_TX fails
Date: Mon, 21 Dec 2026 11:39:36 -0700
Message-ID: <20261221183927.15351-19-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221183927.15351-11-gsmecher@t0.technology>
References: <20261221183927.15351-11-gsmecher@t0.technology>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On zero-copy XDP_TX, xdp_convert_buff_to_frame() copies the XSK buff into
a new page and releases the buff. The copy is leaked if the frame can't be
queued. Free it.

Compile-tested only.

Fixes: 7a64bb388df3 ("net: ti: icssg-prueth: Add AF_XDP zero copy for RX")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/ti/icssg/icssg_common.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/ethernet/ti/icssg/icssg_common.c
index 4a7d1a6f470b1..b1ecdcd5d8227 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_common.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_common.c
@@ -801,7 +801,8 @@ EXPORT_SYMBOL_GPL(emac_xmit_xdp_frame);
  *
  * Return: XDP state
  */
-static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, u32 *len)
+static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, u32 *len,
+			bool is_zc)
 {
 	struct net_device *ndev = emac->ndev;
 	struct netdev_queue *netif_txq;
@@ -833,6 +834,9 @@ static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, u32 *len
 		__netif_tx_unlock(netif_txq);
 		if (result == ICSSG_XDP_CONSUMED) {
 			ndev->stats.tx_dropped++;
+			/* With zero-copy, xdpf is a copy: free it */
+			if (is_zc)
+				xdp_return_frame(xdpf);
 			goto drop;
 		}
 
@@ -993,7 +997,7 @@ static int emac_rx_packet_zc(struct prueth_emac *emac, u32 flow_id,
 		xsk_buff_dma_sync_for_cpu(xdp);
 
 		if (prueth_xdp_is_enabled(emac)) {
-			ret = emac_run_xdp(emac, xdp, &pkt_len);
+			ret = emac_run_xdp(emac, xdp, &pkt_len, true);
 			switch (ret) {
 			case ICSSG_XDP_PASS:
 				/* prepare skb and send to n/w stack */
@@ -1096,7 +1100,7 @@ static int emac_rx_packet(struct prueth_emac *emac, u32 flow_id, u32 *xdp_state)
 		xdp_init_buff(&xdp, PAGE_SIZE, &rx_chn->xdp_rxq);
 		xdp_prepare_buff(&xdp, pa, PRUETH_HEADROOM, pkt_len, false);
 
-		*xdp_state = emac_run_xdp(emac, &xdp, &pkt_len);
+		*xdp_state = emac_run_xdp(emac, &xdp, &pkt_len, false);
 		if (*xdp_state == ICSSG_XDP_CONSUMED) {
 			page_pool_recycle_direct(pool, page);
 			goto requeue;
-- 
2.47.3

