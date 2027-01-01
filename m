Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798773956;
	b=s/SjBhOYjvx6ZDPI+tWbm2OI6EV4OBFAl2pHfC2FdR5h3Ev3SknJ6719gpfS2ZJmymxS
	 Kk+e4xzVqlu7MXE+0KNoEazynmOSQ3zRdcaiT2/KtBBjtSZ2WjSo5Xy06yFesjAAQNXDF
	 8p5lNZvhRrFKRJeILcWq/ufKxt9bNVnPMOtomYbDRvI7vW+YpotQqavDuldyuv2u/ikMN
	 82H7Rk11Z4vc31z/3Oh+tzHpUngXRxltMoovxIo3t8wqZOdkuAcloe+YVixF7CLUXc73i
	 ls1gaAKCzQ5NcSzLhwKrnexZTqCY0QdM6hZ0i+/AUak8wXooZC8KdVAPbFDFI0gVKIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NXbr+1yKeeunVQjpg1c8fxfJzwAsf5vx50geR7hfjfE=;
	b=UyJhuW0VFx6W5+qEQZUaRIpnlR0K8X5pPEJlJOr/OY9pFuAIv0NWgrK54Q372ak/kYss
	 guvFNj/XaqETiURpSSTOQqM45GmhqzzBJxWJk5rqB9xQbwdrCWMyXP4T+WFe6NEWy0aVO
	 WcnmeYu7NQusW2xhu1CCzDs1bJWxlDon8v4Cl/cvFnBvbHvY52P0tJ+vLSd3t77yNfLR/
	 0VFawVrDc0GbXvFXV6hNZMsRRInIRT8lIwY8Fb5ESAZgtXjA8UQjQmktmewVT9vcK2cnI
	 oq/UF5YKc2yfSOCnnK91mvroywewWf0dz7hDHTvwvIeYg8rEy58DCAyc2UI3aEjT2uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTEbJBGq;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BA1606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 03:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45BA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTEbJBGq
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38d03109f4cso1818025eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798773955; x=1799378755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXbr+1yKeeunVQjpg1c8fxfJzwAsf5vx50geR7hfjfE=;
        b=dTEbJBGqEBshVQ0alQFZ6m17TVdxYl43Xy5/bWz6+ZKdYFaU1XV//nXzXZcgxpas42
         0L04/PtMCudA4U8AwxkmE+1av0atpT8jmisnQrcdVeWH4o4MtahM4DSyN+Ocf0eMDtjH
         Ji21SsmnqnvI4kPpMrP8fXROquUtBlbKcp7y55StWDsOmhZg71vuZGtfD9gHRoaWF/CU
         pE+WHc4TLrqT4U8OHexq28PISJ+RAuMv8wF6ok7Kr0O7BSpcIXYgd9PvS3TagQcWbqoi
         3GOjTd/GSXGUckHVHsV8oMiyJQL610FzXmJTWISN3+w056LcbSUNmpdI9D6uzpB/Roqj
         4wEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798773955; x=1799378755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NXbr+1yKeeunVQjpg1c8fxfJzwAsf5vx50geR7hfjfE=;
        b=mvwDbAJzCU7tHzA/bfAdhkEGuXCCs7SBN1fySA26Z5BCfBJBH167tlM1skP/AsVNSy
         oaEvbZxMIQot26SOJWWo8kH7kQ9Z8k4xv+1Xy1894oUaz0y+9zd00kT8BanMI19hkMvP
         eT2wbpLGiOCXbjrlCiHMRu9q3RLTzkT7INz/gjLwN53Tlhw3f3kCbF+boCYfz3Hgs+Of
         bGwQCnF52avyYjwIFdi+p81O5zGcza1y7Lz/tCDjF/oLwrnFpbeaEZXPdmG2r7/ew4tu
         wojEf86uR2R+aJ3lrhzm79WGjt80P/YH7Ah8Z4W2ykb5bfOYVEGRS4uW3PaKPYjXKPng
         qeYg==
X-Gm-Message-State: AB4q+uFjh+dMnFRJ/KN+3BfG4JGPJ1DDsdBfdv0gH0x6rU8065XfM3WV
	nD3Ai2Cu52HjxDuW4ilhzcsrkAIJ3MT6FR9la6VtLN1jLNcoqSRIvbo+
X-Gm-Gg: AZFdTZeqbmyjwS07nTKd1AdHYdeSGQEoTDA8Ub4vVMVadsP65oosACGJmhqHjrxRN59
	lYO3VL8l1VhsPaj6JNNg4mPXRl4GxR/3T38+xAVaVCzQcsuyvmWVCBpqGKPXvNatfrk3knP591E
	nD5i+T58zdb2lUpxaddOZ+kYWdAIK6Ft52FmlY95x1w1/3lNwenMWyeX3Pd4i47LctHcr3UoQfU
	vQfj7hjo8O9q2yqsjMK3X3lRZJA/4dLRzZdvNlPhlGLDyfDKG7IB1OMQW2F4neCkMAmRUeZ67Yt
	nB1VJ6womO0qshvywbt5ug3m45X7Aki02wIn6EaudiaNNSUCPKfjF5LlT5q8L5ELVDtzvnll7+G
	kZ8OcsMJTqm/+vjymQkvJ/SHlDRKojGkZkpWeJhv5ePeNkBtqbgmBu+DC7HZYfo72LkEltEfC2d
	bRjXoyvr2faN1ZDwsU35F4xHQ8f7qa9MXjwpct3vpdHVY7u8JBX/o0KoiNXx6/hR1J37Ybs1ZhH
	L2LRlmdsah0eckly0ofIotvNBZiPVRK0IVWXoU7d3bcI60N5WaVsfoc+Z1lBrVaoBdj72XbOb6/
	C761sPqn3LiGCTq+O99cMXZd83kuXth+doSqn+ybsaNanlWl75DPsC9hysZnCDE0+HGyLS/82w8
	grf/m+YFuNOeMnAiQRuw1p5FVbpArWEEMgy2L/42vBu7IotzvmqKtk9JrcsF792F9nlw5YlnC2H
	AZUJUQzXpP4KrbVtwYKII=
X-Received: by 2002:a05:7300:d709:b0:386:b089:3520 with SMTP id 5a478bee46e88-38b182e03c7mr42390937eec.19.1798773955271;
        Thu, 31 Dec 2026 19:25:55 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm115605096c88.5.2026.12.31.19.25.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 19:25:54 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	aleksander.lobakin@intel.com,
	maciej.fijalkowski@intel.com,
	dima.ruinskiy@intel.com,
	kuniyu@google.com,
	richardcochran@gmail.com,
	gerhard@engleder-embedded.com
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net 3/4] igc: convert RX hardware timestamps in NAPI to fix UAF and pointer leaks
Date: Fri,  1 Jan 2027 11:24:30 +0800
Message-ID: <20270101032431.31469-4-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20270101032431.31469-1-kerneljasonxing@gmail.com>
References: <20270101032431.31469-1-kerneljasonxing@gmail.com>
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

Commit 069b142f5819 ("igc: Add support for PTP .getcyclesx64()") stored
a raw RX buffer pointer (ctx->rx_ts) in skb_hwtstamps(skb)->netdev_data
for deferred conversion in igc_get_tstamp() during recvmsg().

This triggers UAF in igc_construct_skb() when frames <= 256 bytes take
no page reference before igc_put_rx_buffer() recycles or frees the DMA
page, and in igc_construct_skb_zc() right before xsk_buff_free() releases
the XSK buffer. It also leaks the raw kernel pointer to userspace on
paths reading skb_hwtstamps(skb)->hwtstamp directly (such as TCP,
AF_PACKET, BPF, or !CONFIG_NET_RX_BUSY_POLL).

Convert rx_ts->timer0 and rx_ts->timer1 in NAPI into hwtstamp and hwcycles.

Remove igc_get_tstamp() callback.

Fixes: 069b142f5819 ("igc: Add support for PTP .getcyclesx64()")
Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 drivers/net/ethernet/intel/igc/igc_main.c | 42 ++++++++---------------
 1 file changed, 15 insertions(+), 27 deletions(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index a3b153bbb081..beed42ee0bd5 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -1962,6 +1962,19 @@ static void igc_add_rx_frag(struct igc_ring *rx_ring,
 	igc_rx_buffer_flip(rx_buffer, truesize);
 }
 
+static void igc_ptp_rx_hwtstamp(struct igc_adapter *adapter,
+				struct igc_inline_rx_tstamps *rx_ts,
+				struct sk_buff *skb)
+{
+	if (!rx_ts)
+		return;
+
+	skb_hwtstamps(skb)->hwtstamp =
+		igc_ptp_rx_pktstamp(adapter, rx_ts->timer0);
+	skb_hwtstamp_cycles_set(skb,
+				igc_ptp_rx_pktstamp(adapter, rx_ts->timer1));
+}
+
 static struct sk_buff *igc_build_skb(struct igc_ring *rx_ring,
 				     struct igc_rx_buffer *rx_buffer,
 				     struct xdp_buff *xdp)
@@ -2010,10 +2023,7 @@ static struct sk_buff *igc_construct_skb(struct igc_ring *rx_ring,
 	if (unlikely(!skb))
 		return NULL;
 
-	if (ctx->rx_ts) {
-		skb_shinfo(skb)->tx_flags |= SKBTX_HW_TSTAMP_NETDEV;
-		skb_hwtstamps(skb)->netdev_data = ctx->rx_ts;
-	}
+	igc_ptp_rx_hwtstamp(rx_ring->q_vector->adapter, ctx->rx_ts, skb);
 
 	/* Determine available headroom for copy */
 	headlen = size;
@@ -2756,10 +2766,7 @@ static struct sk_buff *igc_construct_skb_zc(struct igc_ring *ring,
 		__skb_pull(skb, metasize);
 	}
 
-	if (ctx->rx_ts) {
-		skb_shinfo(skb)->tx_flags |= SKBTX_HW_TSTAMP_NETDEV;
-		skb_hwtstamps(skb)->netdev_data = ctx->rx_ts;
-	}
+	igc_ptp_rx_hwtstamp(ring->q_vector->adapter, ctx->rx_ts, skb);
 
 	return skb;
 }
@@ -6960,24 +6967,6 @@ int igc_xsk_wakeup(struct net_device *dev, u32 queue_id, u32 flags)
 	return 0;
 }
 
-static ktime_t igc_get_tstamp(struct net_device *dev,
-			      const struct skb_shared_hwtstamps *hwtstamps,
-			      bool cycles)
-{
-	struct igc_adapter *adapter = netdev_priv(dev);
-	struct igc_inline_rx_tstamps *tstamp;
-	ktime_t timestamp;
-
-	tstamp = hwtstamps->netdev_data;
-
-	if (cycles)
-		timestamp = igc_ptp_rx_pktstamp(adapter, tstamp->timer1);
-	else
-		timestamp = igc_ptp_rx_pktstamp(adapter, tstamp->timer0);
-
-	return timestamp;
-}
-
 static const struct net_device_ops igc_netdev_ops = {
 	.ndo_open		= igc_open,
 	.ndo_stop		= igc_close,
@@ -6994,7 +6983,6 @@ static const struct net_device_ops igc_netdev_ops = {
 	.ndo_bpf		= igc_bpf,
 	.ndo_xdp_xmit		= igc_xdp_xmit,
 	.ndo_xsk_wakeup		= igc_xsk_wakeup,
-	.ndo_get_tstamp		= igc_get_tstamp,
 	.ndo_hwtstamp_get	= igc_ptp_hwtstamp_get,
 	.ndo_hwtstamp_set	= igc_ptp_hwtstamp_set,
 };
-- 
2.43.7

