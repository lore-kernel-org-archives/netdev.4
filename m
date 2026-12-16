Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447389;
	b=k3TWGIQTwjIps7QfVDR0ocsnFFZYY4JTvd9mmJJvlMXJm/G8TuflCSHBrf0AGLQmxQHq
	 As6H7rClOUo4smO8Mz20VfwSjkKfeyHw5857DtuikR573A6sNCh/WTEuh5EooDN7u2Fj0
	 C5jkO1bIfn9to/6s8Ta2iad7zw3/drcDcF2mwNCTn6vdvPR13wdIJ++BtSg7U/jpwu8LM
	 5owPj/KwwATm+GF4HTtmcGsPCIPhAZv+86a8qza2PH4yFlyzlZbwqrA/Kp+EAdhF5oL0u
	 tTMa/Ps2DxwoTkbhmjON8kOoIMbqDIEuKkHHk4m+wXFevifaU7hnRu+35SsAJe6GfZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gMWIHWQKAwv1LkqPyqmmsPw8x3PV+GuUvRqa0zske9w=;
	b=bXafQG2/ogZ1oByIuj51PGLfkEwuo5GBkF2F4s1iFEInexOsPIF6/Y5G3zfUzupnOGRg
	 KWldKBPo8KFBRXkP+onV3o81lPs8D9Y9iDpe5Sld4Gqpi0axRe2YZGX1igiYdNg5Sq1mL
	 bi1qKfsISKY4uD/nJY//ixmUuQ2uAdrTGBTJWJBSpl+JH9wGE3q46CWuNc4nrdH7VxSq/
	 R7kZGYIs6aY+LR3szFVBUcCA4uYLhhsQ8WqVOzCRFbsIkUfe6TaePhShvppxAh/BMFU68
	 ftBPyM0i/FPwnjb6dLiApSPsjFDINkuOQ6uZ+/XndqMF/lskN18aKmJqJkbfRuqtjqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=J4TVLxXI;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC9E4606A334
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC9E4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=J4TVLxXI
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f06ff94acfso14628465ad.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447388; x=1798052188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gMWIHWQKAwv1LkqPyqmmsPw8x3PV+GuUvRqa0zske9w=;
        b=J4TVLxXIfnlyJPDJs3F5RPtcSm9q0DXAREQlkx/QwvEBt7sc5N96g3s47DzOtVPcYJ
         /wIr3tu9gL/wR+sISbPe1YZkITNERuLABSrPbKvw6MmI0jUqXHSeV4w69KUOjpntGJ5Y
         TwS4UoDwTQuWjB0QPQkCppj2LawJrZEdS0nGWLcLqt2DP4pxJd1Gr5CUgSWoSiCfL/aG
         akvP8rlqX79dgMvdxqiBFCw7DfRgu5TD6c2MiU0mEjHz9AHwpOAYxrGj1pJtzXOJokIx
         WYjHt5N4g6yR35pg7rrYcfrs1KIsMxJi2oX+kQ7JNsMklvpDXDKfJwYSP8IRoIxprbVA
         +zOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447388; x=1798052188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gMWIHWQKAwv1LkqPyqmmsPw8x3PV+GuUvRqa0zske9w=;
        b=rNmEQSDdQ692uwn/tHc2zLnTVRS0xQJ0YIaWCKFkKTB1wIGIr8aTuEE5CO6i0feLw+
         1Ix6+jLxf+lnfENvkxW/EyH/bw8+V8H40ttzw+PEIcgOFkvhFe432Wm5opax7IpP/hb6
         OjdMcPpu6MgsjV/zg2Hqw1S6JpmmMr8UcdoSskxdR45f/8iYqbHqunFM8515pmdhsZdc
         mfYgeJcAtRc517goaQM8Qmgu+G+znYIDZtCgKN/Hgtbvkl4QaUcLK7j9x5NJglet3em0
         jrNLJQJsZCyZgQHfV64Mz3cGwBr9ZsJ9tWMabulSFx44oljTziNCFqZw/uoaUeSyQuFd
         o/qw==
X-Forwarded-Encrypted: i=1; AL+hErGXPgoNRqGrE6icBwMLIEC07VTxdICj6oHNrIEYGzH21iVpX12Mwej9n9zoZ3MDsOMEJldcbRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsxi0fb27cdH7MoZNxKq6Nqat08Vuvo/ORq6FB3XrO36GYDsNR
	v+Y59BJhZ8EKDze9gKWlPaF9MaD8G/70Qy4YxP8Ql+ZZvQUUZx1NnEn6EP0REkBxobg=
X-Gm-Gg: AZFdTZfK+nCvY5m8xGuAZVOBDDhLQldYYB54YhSG612cJzV0Yv6WQkBXhgz6Op3qcCe
	IwPKhLG11TKItJYaRTaP/Xmj8faSxOFbS/Og9zt6QIpRls/rRuMMvldoDL7VuuzW6DWSTEYANOk
	CHj9uG+T7e4y1PzHDAE5DwdEgTCP/w9WYzD61iUI3Cq1eEzAAB9L8hZbSmzdf8AishRavGqK7cF
	qfWkuJohL5voyyovOLsaeJoBx9x7ivO3uJMIXPqXVUPS2Jje3BUL86vD48aMthprsulIVkQXcO3
	A9j+N6GlW+xNjrHqhw1nYDzoSA32V5hCUsPw92DLbpNDXtirbiEg8n4YCMh+hCinKUSV8EEgEUY
	swvmyla6nhu0tltuW/+In7O+CeMnyZoB4h7NwMynQgyEbabnBpd/FC73xezbsYOWZzjjgTuVddk
	ZQLmG2IudUaXMcO9Xtr+/0RZY52b+jWTQ8xFdN0upj7QGyZ5toPEdsHikqfoGAHDhUIkBnj+/6Q
	9R7jlXdTjYvhw7yXCmyfRZ0m7lHvsHpRxlVsBv0+b2sSQahfBNlWoXROJw8Sc429aPciP6EtCOv
	95E74eVz/n13R6LxHXNgCfpZhnBu529p4KQaR842LNCgGOl/7axVEXRyjR6yIJ6XXQlqj0EMeJZ
	aNwvf5asn1VHxxA==
X-Received: by 2002:a17:903:1b0f:b0:2ef:e9df:2432 with SMTP id d9443c01a7336-2f51f26006bmr32649285ad.68.1797447388418;
        Wed, 16 Dec 2026 10:56:28 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:28 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 3/9] i40e: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
Date: Wed, 16 Dec 2026 10:56:16 -0800
Message-ID: <20261216185622.5655-4-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216185622.5655-1-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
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

An XDP frame with frags uses one descriptor per buffer, but only the
first has tx_bi->xdpf set. The cleanup for rings with an AF_XDP socket
treats the others as AF_XDP descriptors: it reports bogus completions to
userspace and never unmaps the frags.

Clean all of a frame's descriptors together.

Compile-tested only.

Fixes: fe63ec97e394 ("i40e: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_xsk.c | 71 +++++++++++++---------
 1 file changed, 42 insertions(+), 29 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_xsk.c b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
index 5f5f33b2a097..8e38b124d625 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_xsk.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
@@ -622,19 +622,38 @@ static bool i40e_xmit_zc(struct i40e_ring *xdp_ring, unsigned int budget)
 }
 
 /**
- * i40e_clean_xdp_tx_buffer - Frees and unmaps an XDP Tx entry
+ * i40e_clean_xdp_tx_frame - Frees and unmaps an XDP frame
  * @tx_ring: XDP Tx ring
- * @tx_bi: Tx buffer info to clean
+ * @ntc: index of the first descriptor of the frame
+ *
+ * Returns the number of descriptors used by the frame.
  **/
-static void i40e_clean_xdp_tx_buffer(struct i40e_ring *tx_ring,
-				     struct i40e_tx_buffer *tx_bi)
+static u32 i40e_clean_xdp_tx_frame(struct i40e_ring *tx_ring, u32 ntc)
 {
-	xdp_return_frame(tx_bi->xdpf);
+	struct i40e_tx_buffer *tx_bi = &tx_ring->tx_bi[ntc];
+	struct xdp_frame *xdpf = tx_bi->xdpf;
+	u32 i, nr_descs = 1;
+
+	if (unlikely(xdp_frame_has_frags(xdpf)))
+		nr_descs += xdp_get_shared_info_from_frame(xdpf)->nr_frags;
+
+	tx_bi->xdpf = NULL;
+
+	for (i = 0; i < nr_descs; i++) {
+		tx_bi = &tx_ring->tx_bi[ntc];
+		dma_unmap_single(tx_ring->dev,
+				 dma_unmap_addr(tx_bi, dma),
+				 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
+		dma_unmap_len_set(tx_bi, len, 0);
+
+		if (++ntc >= tx_ring->count)
+			ntc = 0;
+	}
+
+	xdp_return_frame(xdpf);
 	tx_ring->xdp_tx_active--;
-	dma_unmap_single(tx_ring->dev,
-			 dma_unmap_addr(tx_bi, dma),
-			 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
-	dma_unmap_len_set(tx_bi, len, 0);
+
+	return nr_descs;
 }
 
 /**
@@ -647,9 +666,8 @@ static void i40e_clean_xdp_tx_buffer(struct i40e_ring *tx_ring,
 bool i40e_clean_xdp_tx_irq(struct i40e_vsi *vsi, struct i40e_ring *tx_ring)
 {
 	struct xsk_buff_pool *bp = tx_ring->xsk_pool;
-	u32 i, completed_frames, xsk_frames = 0;
+	u32 i, nr_descs, completed_frames, xsk_frames = 0;
 	u32 head_idx = i40e_get_head(tx_ring);
-	struct i40e_tx_buffer *tx_bi;
 	unsigned int ntc;
 
 	if (head_idx < tx_ring->next_to_clean)
@@ -666,18 +684,17 @@ bool i40e_clean_xdp_tx_irq(struct i40e_vsi *vsi, struct i40e_ring *tx_ring)
 
 	ntc = tx_ring->next_to_clean;
 
-	for (i = 0; i < completed_frames; i++) {
-		tx_bi = &tx_ring->tx_bi[ntc];
-
-		if (tx_bi->xdpf) {
-			i40e_clean_xdp_tx_buffer(tx_ring, tx_bi);
-			tx_bi->xdpf = NULL;
+	for (i = 0; i < completed_frames; i += nr_descs) {
+		if (tx_ring->tx_bi[ntc].xdpf) {
+			nr_descs = i40e_clean_xdp_tx_frame(tx_ring, ntc);
 		} else {
+			nr_descs = 1;
 			xsk_frames++;
 		}
 
-		if (++ntc >= tx_ring->count)
-			ntc = 0;
+		ntc += nr_descs;
+		if (ntc >= tx_ring->count)
+			ntc -= tx_ring->count;
 	}
 
 skip:
@@ -764,22 +781,18 @@ void i40e_xsk_clean_tx_ring(struct i40e_ring *tx_ring)
 {
 	u16 ntc = tx_ring->next_to_clean, ntu = tx_ring->next_to_use;
 	struct xsk_buff_pool *bp = tx_ring->xsk_pool;
-	struct i40e_tx_buffer *tx_bi;
 	u32 xsk_frames = 0;
 
 	while (ntc != ntu) {
-		tx_bi = &tx_ring->tx_bi[ntc];
-
-		if (tx_bi->xdpf)
-			i40e_clean_xdp_tx_buffer(tx_ring, tx_bi);
-		else
+		if (tx_ring->tx_bi[ntc].xdpf) {
+			ntc += i40e_clean_xdp_tx_frame(tx_ring, ntc);
+		} else {
+			ntc++;
 			xsk_frames++;
+		}
 
-		tx_bi->xdpf = NULL;
-
-		ntc++;
 		if (ntc >= tx_ring->count)
-			ntc = 0;
+			ntc -= tx_ring->count;
 	}
 
 	if (xsk_frames)
-- 
2.47.3

