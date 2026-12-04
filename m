Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417052;
	b=sRpZJnpcaugf9ibnss/GGGPP24WEfBFkm4+g1wnBTl6nYGZTGRyMPHIgQcx7JkhmuEAX
	 9dWvHfUD4RoIAckmt3fqD/R4wxXWpC40MTRjwBXtTcEDXZuDv8bCiO+VKyuMy6ImBlqKO
	 KZ96XLSYp7tOZih04r0+d+Zv4TlE8gIbfT0Q93wsNXqF3Vik5ly8o8UNM/wv30G/tNS9d
	 I0JKMW1w9dnaxEEEPPSSrlerTF5VO0NunCnP1kAsmSp2AC1Jr664bj3MOQowT3g69u8gG
	 F+g3+FVWELKTwJAu8jheHAHSH9zBI/VkSaW8akHTO4MkbgxAzIzRKwaE5Y81YqkWrvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WhnXq8aeB0U0C6OnQQDMbtvyJ7nsiEuH2v7qbA9Mctc=;
	b=edpYzT186WZDEUVAUamimphUaLIjS5K9mOgPu2gPRAjumxVvEJZhRBpnUnDje1jER4Uw
	 9wfrqNyPxmtcLu0Q7T38qmNlOhyQDdxENWvzlcKm5fklwbCbYToQy1Rm1vH/fKDCcMhuC
	 rj1JuxoUHDFeBC6ZyTZK8Xe1ovHLJFcL8QgL5/cN5WmS5B0lmAMc2FTWFEptOyduYIgW6
	 u9oJA9YZPKO4FfQSzh1F94Dj/2+xmyQnsuwcYeTWgBuH2pyVu2Unyemb3nNrHC2mwHHUl
	 yiek+AR2PNKhJiESA4fvajRHcr6rQuIgPrM+VP2nnpiGyNgshpyyk/Q8VvhR+9nYm0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pF6NHaF9;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78870606A334
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 20:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78870606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pF6NHaF9
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e47347279so953272f8f.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 12:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796417050; x=1797021850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhnXq8aeB0U0C6OnQQDMbtvyJ7nsiEuH2v7qbA9Mctc=;
        b=pF6NHaF9RmUIt+ZaCYOTHgs/gTCEcItidrspSyMtCfdruUpuVgP1igx6MYPPmjKm8+
         61Ut8/jeljLr41BCT5YMLjWOQppvCmz4KzFJizSsQ/HXJFbu0jgv61uJ9eRaX7OZw1Hd
         Omc8KvdajdL0PjK9Zw+Y1yYR0sgY7EH184mkSTgmwbTnaPN3Ie2DY+Vnx0/4u/v1VRqr
         zNsoeIX1hn3wrm3ciTQVoRB7Ew8tIthYD6o7drl3K1NrVfnIGwabBUllPHOqds5ZdFXJ
         DCfNmZPzuTWOnPPBIeGtvcifjLcCp3zn8qy5o+1EsR4EpW4liEdlHpAXEitTMv8zjnCR
         D6aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417050; x=1797021850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhnXq8aeB0U0C6OnQQDMbtvyJ7nsiEuH2v7qbA9Mctc=;
        b=ZV38aX4qAuEYkQ6iVIMqzAVYqnjq7XW7HOJCqRnDZmxra9hi/l3QAVV2t9mrNHghxf
         SI9HmXK/G4nLoThjXQOnlIXw5gP7l1PLJklkMZwvMuJKQMLIApQuHfIkaNWvSZUHpYnB
         P9j3F8iEdlp7oHdhnKZSvz8pgw6tTa/QvuQZ6rs6sS1YEODD0Sk/bgJhmN3CTgf88Bkn
         WTkj0CIDhvbUED5PzZff8vrhO/GSMItU23x43E1axTucVsrilrX8yShbGdNAgvg6zMwH
         0rtNb4L/s1x98jeTVMykR+jtjxTSBE1WpuDdO1rfFS/pHnnF1zVCTiE9t5GTsLAFgJky
         aCjw==
X-Gm-Message-State: AB4q+uFuqiCVCYutmm5gkCwlfp7z2DO7b5ARAZ2FzPFewjB3/iJjZhQc
	yLNr5nwVeeVh76bCK1lo1PqlnZg1UIcsTRAMkaq/DxhsjQVBJ29Cp8oU
X-Gm-Gg: AZFdTZeXdNeIygfcP7WiMDVe6kG3OPeDD/bkNPXumjQyqwXFbdp1z/X4oFhF/88mtPK
	rVWs4M5/MZ1TUMqU04x4g7S2a8c1ajkne5366Vow5c96I/bLCeRVVsFk5StFOlLs91AcPXQDHAM
	lGmBed9UJD71tos5zGuTo4h5ZC3HhHEpl8FvW1mAIoVACzMJrG19riymfEDZm3c+ZVVs0dM3a1b
	f2pQLF/tFRAxezJYvIFBkw6b9ZX4B6O7MvUz4JQW/QiC81Z3RF1TXW7F6ejuiv6jJzOGwpPR7jk
	OEWRSLui3vDFTt3OykXOzYUx4z8mo006oyzYi1QKAWLc+hKTU7z+idwRG43Rk4taXIgDnNSPb72
	+vdqvHl9bCbVc/tc0coBishpdiJlOH9/cnAjesVtCNbbTJ1Ci0rahZOCE51us8pg+h7aDTn3j7q
	04lk1lpeLKjIr860glJUSScw33jgTKk4YSKb9coSAn2Lpuw+oL4DbV4RT0DE7Y7TUQA5ybmdVme
	almwuMTVGdSjZi/fuWtdmRvWQkNfpqdlCFXTV4dx12dyPGNiKMm4/CEkCTlX0qZ1msgnshTXyQx
	O/Q7ZyTvEpwJBeRqQ9SCkfclNQQiAvmcRhs3HpXRpRKn
X-Received: by 2002:a05:6000:4310:b0:4a7:790c:4a56 with SMTP id ffacd0b85a97d-4d1e909af5cmr6429232f8f.33.1796417049882;
        Fri, 04 Dec 2026 12:44:09 -0800 (PST)
Received: from turbo.teknoraver.net ([195.182.211.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm7851524f8f.41.2026.12.04.12.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:44:09 -0800 (PST)
From: Matteo Croce <technoboy85@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Mohsin Bashir <mohsin.bashr@gmail.com>,
	"Nemo D'ACREMONT" <nemo.dacremont@dacremont.xyz>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v5 1/6] e1000e: clean the Tx ring from NAPI in MSI-X mode
Date: Fri,  4 Dec 2026 21:43:55 +0100
Message-ID: <20261204204400.87468-2-technoboy85@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204204400.87468-1-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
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

In MSI-X mode, which is only used by 82574, Tx completions are processed
directly in the Tx hard interrupt handler, while in MSI and legacy
interrupt modes they are processed by the NAPI poll routine.

Freeing buffers coming from a page_pool, as it will happen with XDP_TX,
is not allowed from hard interrupt context.

Make the MSI-X Tx interrupt schedule NAPI as the Rx one does, always
clean the Tx ring from the poll routine, and re-enable both the Rx and
Tx interrupt causes when polling is complete.

Signed-off-by: Matteo Croce <technoboy85@gmail.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 32 +++++++++++-----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c55c..996bd6f5fa83 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -1934,18 +1934,17 @@ static irqreturn_t e1000_intr_msix_tx(int __always_unused irq, void *data)
 {
 	struct net_device *netdev = data;
 	struct e1000_adapter *adapter = netdev_priv(netdev);
-	struct e1000_hw *hw = &adapter->hw;
-	struct e1000_ring *tx_ring = adapter->tx_ring;
-
-	adapter->total_tx_bytes = 0;
-	adapter->total_tx_packets = 0;
-
-	if (!e1000_clean_tx_irq(tx_ring))
-		/* Ring was not completely cleaned, so fire another interrupt */
-		ew32(ICS, tx_ring->ims_val);
 
-	if (!test_bit(__E1000_DOWN, &adapter->state))
-		ew32(IMS, adapter->tx_ring->ims_val);
+	/* Tx completions are processed in NAPI context, the Tx interrupt is
+	 * re-enabled when polling is done.
+	 */
+	if (napi_schedule_prep(&adapter->napi)) {
+		adapter->total_tx_bytes = 0;
+		adapter->total_tx_packets = 0;
+		adapter->total_rx_bytes = 0;
+		adapter->total_rx_packets = 0;
+		__napi_schedule_irqoff(&adapter->napi);
+	}
 
 	return IRQ_HANDLED;
 }
@@ -1968,6 +1967,8 @@ static irqreturn_t e1000_intr_msix_rx(int __always_unused irq, void *data)
 	}
 
 	if (napi_schedule_prep(&adapter->napi)) {
+		adapter->total_tx_bytes = 0;
+		adapter->total_tx_packets = 0;
 		adapter->total_rx_bytes = 0;
 		adapter->total_rx_packets = 0;
 		__napi_schedule_irqoff(&adapter->napi);
@@ -2683,13 +2684,11 @@ static int e1000e_poll(struct napi_struct *napi, int budget)
 						     napi);
 	struct e1000_hw *hw = &adapter->hw;
 	struct net_device *poll_dev = adapter->netdev;
-	int tx_cleaned = 1, work_done = 0;
+	int tx_cleaned, work_done = 0;
 
 	adapter = netdev_priv(poll_dev);
 
-	if (!adapter->msix_entries ||
-	    (adapter->rx_ring->ims_val & adapter->tx_ring->ims_val))
-		tx_cleaned = e1000_clean_tx_irq(adapter->tx_ring);
+	tx_cleaned = e1000_clean_tx_irq(adapter->tx_ring);
 
 	adapter->clean_rx(adapter->rx_ring, &work_done, budget);
 
@@ -2704,7 +2703,8 @@ static int e1000e_poll(struct napi_struct *napi, int budget)
 			e1000_set_itr(adapter);
 		if (!test_bit(__E1000_DOWN, &adapter->state)) {
 			if (adapter->msix_entries)
-				ew32(IMS, adapter->rx_ring->ims_val);
+				ew32(IMS, adapter->rx_ring->ims_val |
+					  adapter->tx_ring->ims_val);
 			else
 				e1000_irq_enable(adapter);
 		}
-- 
2.56.1

