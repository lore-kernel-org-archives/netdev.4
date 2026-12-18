Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588339;
	b=vT+9o+vkNPrR0iBSM59ZChYe/IznNSOo0m9pvQu8/Vr4tEvB/0uD0Guwa9zO6TyTg5uc
	 V9jTFIntRwthQXl1mSFFyI8w7sGaY7EsJbpeR953JD2o2hxhvEtwxdHhhOcmx9MOpdYw3
	 BomPjknr8g7nYoD1O5PUIJK3os15jLb2lKokxNVVwdnTjLs/7o5V/VVrPm/hwOFkPdgFF
	 dKM+4ykM38SS9+8uXRj/9+gtvs4RnaKhbLwi8RPxoSoQp3uiUIODHT0vt9c9fjl/sq1Y0
	 tRVsIcJc3bXzmEO/Cu4Jj/xGj9XxA2COjO3GyrzQY2mQjjA7tUZVfes0NKHK/sKPQkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3APopDPByspJ+MSYrlP3IMDEtnMaMXeD7QEu/0qk/8w=;
	b=5H60ZC64VSUYNEWPbUVADftT+WkOHgrgdIHFhOkgv1MJb+8IB/mwQX4jmzzLnvERyV1t
	 eeLRd9ItpFpbAUtA0VulviazZB/i3eFBa3jbAdDN3sA7NPubzjWRhaEOlEYMMeENkKzAm
	 5ibzO5co4UmfF7ZvuCRnwkzyjd3H7yiRgOqTkVvOTZQeeBLZdtfdIO5iARUewA+4OeHlk
	 ovWPMw6ZcdOGC/kWH2tQXO4WMh/dDl9ABBOwlKdNBwvggfGmCaf2n4Ct2b7FIsnWDbZjD
	 RsTK4fvzyliWeDY3jbh9SwMMEWafxTdEDIfwcU6avdSAdf2sTRP5GWZDrhhC/OhLH6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nIWRW/Oq";
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9517D606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9517D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIWRW/Oq
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3bc583ed90bso1471641fa.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588338; x=1798193138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3APopDPByspJ+MSYrlP3IMDEtnMaMXeD7QEu/0qk/8w=;
        b=nIWRW/Oqvb81y437eS4xAMKrYsS1f3W14wjSe+r5UpTy/8jM5o+iwTc+qHJ9crAaVY
         ULrCyCsTtB3Ra7bgwg6A5SXq2XrXZFd8w5REpPAoeyEUc8XB/1vXX4y21+wMhFXgW5cz
         9Jidkjwdx40n8XsXdxAQzVG6uJX0q2pBLTPJezGz0tf+7J7a+mPGZkDhZnFzSRcasowN
         Ti9bW/Q4HvWQoMpdu82SxLi8QJZcbOswqT0c6gvoTII5lbiWw+tl7tHqhE2BvoPtb9bL
         VeySgDINPJKNd61r9ABc3L9qn0jkY+ZYjfwrvnfM4wB5TdGWUtHTUJI4Pv0DmDHCMje/
         ZkDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588338; x=1798193138;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3APopDPByspJ+MSYrlP3IMDEtnMaMXeD7QEu/0qk/8w=;
        b=kc2l1G+CyTLjiwoJ0rD9exWqmC+edjkwS+afIKYgMcF+/QVPlqqN0a0cWzq6xH0X0W
         KCT5tjBs+PnT30ABrZ4eKnpsa0ckrpxfCzcR262/1vaWG8vlx3TbHj3CJkpQQbopX6n2
         g9Zrnwh9lABYz91zg73VG8yV4L65j6sigDTgrDKJbEBr7hIFGXrqprW6RgGhNsshTeYa
         8MU7rpLF/6MRjLPPwJWaWD+IEG45TqqfRhTxopijeR74QIw+L00PtawnyC9+O+htagKI
         gr9wlI+WioOvrGkM+PxQPUCTw3oXigy3uy1nwN16YABYtq+cpVntMcrN760g7Io5fKkZ
         gYrQ==
X-Forwarded-Encrypted: i=1; AL+hErHJjg8soIXHXdlv22K5LOVRalwdMmHJBuh4U/Lz5y9cZDFlHmBX4LEohgtEDDvONlVH7isj3Eg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf0BeMFywH/mFLGwGEzi6JVkuXO+gJzrMMI9xABuwTUvKktF03
	qBkidmg1AlDYu2kAPdrCSjlM2pXzPSSrUPf4QQb8B+fp+eJQ+pG/DRXUXiZyOcXx
X-Gm-Gg: AZFdTZdevqPwhx+oAT5/Mq3Ueijuf7i0IX7X05jpp0V/M52sb2iYmScOtEao16BXKIw
	1/PtGiwMcb9aVn9HHbAx1X2Ba6+rf0mAlrS13pVvCNmNgc4fBE3iHL+ximC+ar/vFvnnZi1fq7b
	NO8xDxm+qoWeNyB+w0FF0sAZoitMRsxV0yVEsCugPiXTK8WSKrZUDso+x5AXb+PrAkUaGlb2d6p
	O5vxrcZJhZ3OuxkyFulp6WFTa/1ivBP4I+toRQ0f+a76OEGxXaCI5INnYNWJXyMk6y3iVTp/rjq
	Iiiiasvjrg0mtCkHjPDzAZinguI/2lWsPJsEm5bsnF0Y/My1Xp1Xcf+LdueXnFeTEFMDIN1rt4h
	SZ0rMFvoMsbgoSzdsGjw/ZGu7KuUz0cgzqgAZjg5Koo5uFe02CXF9OdJAUXsGY/PooY+xpwJAsY
	Tg6asOemv3DOhBBQQqCfdxozl4Cv+aO3VIQnzUPsgyt9cBObMcFyJmHxa2VkgzeTJkrigyH20L5
	icl6FBlXfpaxtEESQ8hI6K4gq5mENug26Mn2CsamJYnTm7mgu65ytKNBQ+BAdDqHnATPEf+QzwS
	qBNwpOSzJfu32/rjQYAZTQ2ENFiIYk08JvPlH+syHyi5aDGPw77ZhBBp0W4HLcE00wJS7pFmGLK
	2EW7POGil1i43tkhriUq+KJXdr/ILIBEf8DVdeJYk
X-Received: by 2002:ac2:4bd4:0:b0:5bf:fab6:c41a with SMTP id 2adb3069b0e04-5c55af1794emr1352407e87.3.1797588337409;
        Fri, 18 Dec 2026 02:05:37 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm19340834f8f.35.2026.12.18.02.05.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:05:37 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org (open list:FREESCALE QORIQ DPAA ETHERNET DRIVER)
Subject: [PATCH net] dpaa_eth: unmap the last mapped buffer on skb_to_sg_fd() error
Date: Fri, 18 Dec 2026 11:05:21 +0100
Message-ID: <20261218100524.67822-1-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

skb_to_sg_fd() maps the linear part of the skb in sgt[0] and fragment i in
sgt[i + 1]. When mapping fragment i or the SGT page fails, sgt[0] to sgt[i]
are mapped, but the error path only unmaps sgt[0] to sgt[i - 1].

Unmap the last entry too.

Fixes: 120d75ecf043 ("dpaa_eth: fix SG mapping")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/net/ethernet/freescale/dpaa/dpaa_eth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c b/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c
index 9da505271bde..551492263659 100644
--- a/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c
+++ b/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c
@@ -2089,7 +2089,7 @@ static int skb_to_sg_fd(struct dpaa_priv *priv,
 
 sgt_map_failed:
 sg_map_failed:
-	for (j = 0; j < i; j++)
+	for (j = 0; j <= i; j++)
 		dma_unmap_page(priv->tx_dma_dev, qm_sg_addr(&sgt[j]),
 			       qm_sg_entry_get_len(&sgt[j]), dma_dir);
 sg0_map_failed:
-- 
2.53.0

