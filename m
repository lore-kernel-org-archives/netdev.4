Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936308;
	b=e2IJPSwuLHZ/RVI2a6NJd0kuYw1n5D3OZxmVLbjBvszTvkp0zmSUGYCB9tO8t00Iha+6
	 woV4tRMMazoXpl1dhBAs2TsDaJtwI0ludDX0+vNwwQaESlzVb++IPwSXMLQyCVuGNoGXF
	 VZk0qNV41560hWB5wCE/fV4yaCijB3/aqzEK/o4Jcf5R+IsruCy622SxEobT3VGeQAYS1
	 SJ2z1/a4weffP62YwB1ugJCNLUvbz7PqVJ3hFIsTdnnNQXIFxGhAahtqlmhVl4iFUTyjI
	 xnHbv2iV/mJYKHQ3f/e+zQV8id6Tj/twB0owGuxI9IAYgykuC+IY0aABejEcGov9xBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n3iDNItJ4Lz3V1LwXF4WemQbZXTolPWHI1Zc5aoPSAw=;
	b=iYXhpKUca6mzMYcDsnmidpZC+rEUhCRaOt/u6XWYLy58hSo8i5xM4eUeTLLrULIFY0KT
	 Hm5n6JwFvDWmife2tcvTdDdBIiylPsfMJp30pdHD0HGirPtSfmtOCFF9y7svvL1EJQtey
	 d70C5TU5vggTvsU6Jeb3yrW+Jx1aPXC8eiao6eUVn1rsSqJIHOcaHt8earh/9ypcXCMfG
	 +TUbnRumUFNi7Uxz7kidqhUYJQHrt0qA7L7VY2JsanqphRUjL6nKES/4hbKBCYrIZnQ0W
	 3WUe0Xb9M47yTr8Ia2MOefJQuK844ub7jvkDv2DVIqhSzT2u/fpCgXeY6vc+upBpPYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUBdJkNP;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1BB606A689
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D1BB606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUBdJkNP
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso208420a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936307; x=1797541107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3iDNItJ4Lz3V1LwXF4WemQbZXTolPWHI1Zc5aoPSAw=;
        b=NUBdJkNPMB5zevwBsmqXBSIqpXFblnIWgx8uXBKYG4KHtBycX4dZ6kgPA/O5nsEEM+
         q/faOPWs8avJhV5y+CtmMvaVswvtlz3R+QIbcv1dAkCfzlz363y0D/y/4jLEm9mEuM6f
         Q1ftY1V7hANcGz6PpE+cwF2KUWWlUOyIgj0jb7YO32VCvHDp0PkKVwAITSxrRx2+eCa5
         77BDfazTPO0puyB3toT6Q4V3aonqAp+PZCnGMpCGyPKVuMtOZeM7OU3oDajRVbascceK
         tOMjgexWac6LxWDD0SCEC3sggI7qhGNQ3j5RLh68IlICmzRxmWi6WAPFwJDTbwmlDodX
         B6mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936307; x=1797541107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3iDNItJ4Lz3V1LwXF4WemQbZXTolPWHI1Zc5aoPSAw=;
        b=gCoZ3PyZay43D4IasEcw+BilSFT75BTE+O+sDpqhhwz2B5rs4YZ8rJRJYcoX01H32m
         dMx/tbQqWqKrq6XfCkxb/axi64FHi4wofplHxf3HPe4PpuxB6b5gFuc6/xbdkg+yYpb9
         sqlaFIBoK+bZ/GF2958HchFY/NFD1qe6eUrl8sVD0LIYJTGMmYMx5I3xMzb6/K6Jtyw4
         XJaJqM1TKPJAQ91QOO+JsX3yareDwDMwVCM8QwBsmF+VImkpVmO8QdAPyFy/rfzde8Wt
         6J+Gc1uhD2vy/ro7X/7mgplWkx4kkeCbLK8P/wk4QTO3Y7YLo5UhXcJn5DjRmFWPs9ox
         ADRg==
X-Gm-Message-State: AB4q+uEz2+y+gfPMwUH/jxA7XapzfW8pwKUBPGTT4VxgXizpWrhAL9zc
	dfpZRuMkzsKxfV3tLv8jIZ4NqRejwkEONNB6QAyqrlhHl4yUgoebDzD2rhGccZJB
X-Gm-Gg: AZFdTZdAnPul6xAekVQLFehzOORMA1dnQ3+4yydj8odATxwmeW9WpjFePkeWRwhpqsr
	npuVYZXXyrcBJ3BLaDimkOslSJ3K4JbgSfBquIXzo9GgU91j4wRNLsTZw3PJF4r942tgVDTHdAE
	T1xAe+uzpJQnnycYHrLVISochGws1+uOoEwoaoQeDLtNp//gWYKGRTTxnSQHnnQa95b9ruaVhzG
	rcyi6qS9GS3eNykW6P/OdQD/z+qYpczNkT9sWRlAKjgdANMq89qH2MqyeMEqLwSSe/1L9JuufeA
	wTjIhtgTkpfOHqHQOIL8qzbIcGREq6bxzudi+RA5nVNGlq7EjJarIYcqAVI2L2PsuG4vaQabVr/
	2KjBHyhAssRmsRLtZeCInaYbyisu4sgHz3PArin0KsFFdqV9SYylD4NCtbqlw2rc65fvpOJH/d9
	uS/RIz547qilG+6JMQFsuRPx7WBX9Z8ws6XAqX75N8uNEapmONs8uKLLTB1vJMCuOu+d6NMbjLK
	rI0haDE3AsUdE3ALHhnXe8kXje6+Dasp2ejUhRkcsmXRMs9AeUf3q/4/5StasSt7T22wbQWLpuq
	KbEuF3Z5fnb4ZO8fCBpb+3I6l13Nea+EJj0ti/+2
X-Received: by 2002:a17:907:3e0a:b0:c50:4983:5d8c with SMTP id a640c23a62f3a-c55d1183346mr31263266b.34.1796936306644;
        Thu, 10 Dec 2026 12:58:26 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c60c::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950653sm12933166b.18.2026.12.10.12.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:58:26 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 2/2] net: bcm4908_enet: use netdev_alloc_frag() when open() fills the RX ring
Date: Thu, 10 Dec 2026 21:58:22 +0100
Message-ID: <20261210205822.701768-3-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210205822.701768-1-kudzo51@gmail.com>
References: <20261210205822.701768-1-kudzo51@gmail.com>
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

bcm4908_enet_dma_alloc_rx_buf() allocates the RX buffers with
napi_alloc_frag(), which takes them from a per-CPU cache meant for
softirq context. NAPI calls it that way, but open() fills the whole ring
through bcm4908_enet_dma_init() in process context with BH enabled, so
a softirq that allocates from the same cache on the same CPU can
interrupt an allocation. With lockdep, the lockdep_assert_in_softirq()
of local_lock_nested_bh() in __napi_alloc_frag_align() also warns about
such a call.

Let the callers say whether they run in NAPI, and use netdev_alloc_frag()
when open() fills the ring, as bcm63xx_enet does. Called from open(),
netdev_alloc_frag() disables BH around each allocation.

Fixes: 3a1cc23a75ab ("net: broadcom: bcm4908_enet: use build_skb()")
Suggested-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index 21b228c197b1..124f15a5adaa 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -284,7 +284,7 @@ static void bcm4908_enet_dma_rx_desc_arm(struct bcm4908_enet *enet,
 }
 
 static int bcm4908_enet_dma_alloc_rx_buf(struct bcm4908_enet *enet,
-					 unsigned int idx)
+					 unsigned int idx, bool napi_mode)
 {
 	struct bcm4908_enet_dma_ring_slot *slot = &enet->rx_ring.slots[idx];
 	struct device *dev = enet->dev;
@@ -292,7 +292,10 @@ static int bcm4908_enet_dma_alloc_rx_buf(struct bcm4908_enet *enet,
 	void *buf;
 	int err;
 
-	buf = napi_alloc_frag(ENET_RX_SKB_BUF_ALLOC_SIZE);
+	if (napi_mode)
+		buf = napi_alloc_frag(ENET_RX_SKB_BUF_ALLOC_SIZE);
+	else
+		buf = netdev_alloc_frag(ENET_RX_SKB_BUF_ALLOC_SIZE);
 	if (!buf)
 		return -ENOMEM;
 
@@ -377,7 +380,7 @@ static int bcm4908_enet_dma_init(struct bcm4908_enet *enet)
 	int i;
 
 	for (i = 0; i < rx_ring->length; i++) {
-		err = bcm4908_enet_dma_alloc_rx_buf(enet, i);
+		err = bcm4908_enet_dma_alloc_rx_buf(enet, i, false);
 		if (err) {
 			dev_err(dev, "Failed to alloc RX buffer: %d\n", err);
 			bcm4908_enet_dma_uninit(enet);
@@ -707,7 +710,9 @@ static int bcm4908_enet_poll_rx(struct napi_struct *napi, int weight)
 		slot = enet->rx_ring.slots[enet->rx_ring.read_idx];
 
 		/* Provide new buffer before unpinning the old one */
-		err = bcm4908_enet_dma_alloc_rx_buf(enet, enet->rx_ring.read_idx);
+		err = bcm4908_enet_dma_alloc_rx_buf(enet,
+						    enet->rx_ring.read_idx,
+						    true);
 		if (err) {
 			/* Drop the frame and give its buffer back to the DMA */
 			bcm4908_enet_dma_rx_desc_arm(enet,
-- 
2.56.1

