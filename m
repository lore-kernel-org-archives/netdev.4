Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829622;
	b=QV6T6oWiAIwAUrQ+VDuuvmisHMjYUBiArWc9XY+EYiP5SGIDaLfX/pKVbtqUmu6bZfe6
	 +kQG6Bnxv0tjRhC0z8RCWB5DgpFU0w3Fd6MHZvmzTBmo7RgSFaBG4YS8JbVRdjvOJAvoZ
	 l21kMvXxlxDKOeQQqr2UDm4yKf0YnrgI9UUv8s4J7Qm+qHYNLyuXd+ICuWz/h9J0jt5v+
	 NdkaRPMHfkw/94CEyrWeqCK4PZ2Rcjj5buU3aIdhm2wEDfSg1EhDG6wdKfvQk9t2YT6DN
	 YUINlcW0aqFGMjrDgvwkMxN5QAE45umO3sPnbFqopa9KcRiEAcX3OeOlEQjylg2wRwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n140hIqIuSgdnkSh1q0mCyOhQG+178rMNqwwMoeM2xI=;
	b=5EMM4EI47njRn/ejzh3WxURDx1L+OPGEmJ0/fnpEOJZr/geJ4RNBEMrQh7KQcEmIuRvW
	 DwAysjjbzgq7OFWhd1iBzQoSQyeZIBltoGyaygrEd6GR6evgQqSxpRKOgq/3UEtHfQDDr
	 hD2v2wNul+RjdeE+rhSdVfzLucgmldWVMBUAwF+ifesZR8V7wEp9NhzH6MuwI7jw/liKD
	 aiTzwPJ08Sywy48UnNqxYzG0sZi1V13tHmQepuMyTHWQ0qjTI0zFxpA0klPoj+K5YlBD5
	 vv4RGrxZB1bSum3oho8B/cj03QM/k40d2lRsRqHeQttLpde+5AIEmg9L3cwUjkwajpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGHg47Lc;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E46606A33C
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 15:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E46606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGHg47Lc
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4d28f75d62so139537366b.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 07:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796829620; x=1797434420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n140hIqIuSgdnkSh1q0mCyOhQG+178rMNqwwMoeM2xI=;
        b=OGHg47LcR20wuG0BjhfVTZ2P5yQUiG6x7JUNAwAiB77latO+Dt2E5TnLpdgdfVm+Ov
         vdtpdaF4xAFitJwDN9L3gepNsHMpmA/ayg8svKEbzMPcNNATPFRHW2YfQWvIgB1l6M5j
         GCXM8u138TAh/RqxT+c3NI/GQC2Fm9xKV2lxJzo1OwwdppX44mRKIDPxboeNHKb28LNV
         j5uGUAPcPIS4hGlmTtHKpchiAeAexe0EK4YweikCEwf5BOc2vOS+Pu/Oxzlnqq1S3lvp
         S1jUEyI0ae3z3lzhgabPh2R1PRaZ8jrqqcr66OWRXBfHo6YY2Xem7FhLV4q/e5jBnnb1
         e8sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829620; x=1797434420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n140hIqIuSgdnkSh1q0mCyOhQG+178rMNqwwMoeM2xI=;
        b=mL7AL44qXpvVadaLg2u6Rk5Uz0M1+e9iAaxk9QZpWAfuZRy9GNarjkJU9P0+wOZdC9
         wkT1cCDL0Rlc+lUCTu+zoeAucxFL0ZB/FRp0nvNj/OswtZzze2qCb2TsdozCOZBY92Bt
         XzHOeTYRvikTIFghraTbQMDoxoqGdTK8HZ6StYFTtTiC5w1q7iIRzYDvvrhRVfbrINa5
         N8lZZaQTpOKMYjcrv68pMfXsJXlulEmhSjTv1VTm6n9y81QjPHom5WKZTDGKP0K5E5gk
         tRjQ6DZjItYTcShpLUEAFz3gisVwl+YTTYgDM95Hv1iU1WfyoQ3JfXQAaqL2qCUYx5Vc
         JXXg==
X-Gm-Message-State: AB4q+uGkqVQBG1KQCHVMBlMaXd9u6bkd8SX8NRacYdHI3bHsOV5a94YQ
	vXQI/GOgj2B+tlgcrR8azGuwz/n7BFCIcL+Bu/GmTtVEY720Ag5KpkH4XvgWxkSO
X-Gm-Gg: AZFdTZdIAB9wpkWbmifvwePlJPN1meLB8Cu00N8MRrVSc4+Xxe0HZtSi0O408SIc0Ef
	XJ//BrS1KyEIzHwySkUk6Z38hc61YE+MhmssMDrxLmFNUn3fuuV+HWt9DfBbKFCRg7MiR77zmeM
	JnaBQo9et6QHFiOrP6LE94dhlbVMYS2r9d1L0nJaYup7RhzhR1vQa+bcz5G7wDmaOe8vfQ6P4ms
	m+gLKpOK5va7ZT950S83+Fa54niNf/4TCOadRr4IRRVdyqTQkT0r+sXd9W7p3gmmDOnBCauI50h
	7dBhTmKqEXgFqsxz1BLO5+VeJ+TzhaevgFECYXnXB3GALAvCUhdYVvVP6LR//UCuh38jDN/iK2X
	0Wvcn9HqURttr9v61/OmT+TNVlwo/37GzUuAT4j2EhZ1dUuqsDI6uLiI5VCEUvPXoVhlbkpay56
	74LQr/fy4AR+q0rb12iSc9quT2DaTdxmJjYbV0nPS2OjB3h9f3roHNHeC9u/vw6bDutZ2niE6MN
	IG8E3aPOxo5oJ8xiGb+rwb46KKPqPXKIQd26SoWm8NImOfaeunkR7jipLwpqEkyjw0WQbvFPyX8
	mZFkPGEPavCErU5ZhuCl5yoC0arzAU87fQXWgDto
X-Received: by 2002:a17:907:1b02:b0:c55:913c:f80b with SMTP id a640c23a62f3a-c5596459af3mr244271366b.22.1796829620103;
        Wed, 09 Dec 2026 07:20:20 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm91119366b.87.2026.12.09.07.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:20:19 -0800 (PST)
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
Subject: [PATCH net-next 1/2] net: bcm4908_enet: fail open() when the RX ring cannot be filled
Date: Wed,  9 Dec 2026 16:20:15 +0100
Message-ID: <20261209152016.3293927-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209152016.3293927-1-kudzo51@gmail.com>
References: <20261209152016.3293927-1-kudzo51@gmail.com>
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

bcm4908_enet_open() ignores the return value of bcm4908_enet_dma_init().
When an RX buffer cannot be allocated or mapped, bcm4908_enet_dma_init()
unmaps and frees the buffers it has already put in the ring and returns
before bcm4908_enet_dma_ring_init(), but open() goes on. It enables the
DMA and the RX channel with the descriptor base that
bcm4908_enet_dma_reset() has just set to 0. The descriptors armed before
the failure still hold the bus addresses of the freed buffers, and every
slot of the ring is left without a buffer, so NAPI would pass NULL to
build_skb() or skb_free_frag() for any descriptor it finds completed.

Free the IRQs and return the error instead.

Fixes: 4feffeadbcb2 ("net: broadcom: bcm4908enet: add BCM4908 controller driver")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index f42ad45a47ea..21b228c197b1 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -528,7 +528,13 @@ static int bcm4908_enet_open(struct net_device *netdev)
 
 	bcm4908_enet_gmac_init(enet);
 	bcm4908_enet_dma_reset(enet);
-	bcm4908_enet_dma_init(enet);
+	err = bcm4908_enet_dma_init(enet);
+	if (err) {
+		if (enet->irq_tx > 0)
+			free_irq(enet->irq_tx, enet);
+		free_irq(netdev->irq, enet);
+		return err;
+	}
 
 	enet_umac_set(enet, UMAC_CMD, CMD_TX_EN | CMD_RX_EN);
 
-- 
2.56.1

