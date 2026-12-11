Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953744;
	b=CQiQjSlnmvqtyibh9TXXtb+agapGw66dzGXj1GBnyw+a6CKZ+uQd6AqsZz/VzCXYB8Pu
	 Z0xTBRBKmq7PT0a8oK0lLde2Fz3ANxGS8BzvBs0JUIFcohYd5WPBNcaZqBpawSRL8X2Gr
	 OEKGqslkVL0fNZVv/Bfq8uXkvTKyo3ActUV+ZJ3LOvrO3LctoA6inQTMpW1DVcCADm3h3
	 D4+C8Vg9jcHYiOu0/vXXpTpUw1ZxlXTuVM14SdPE6hGPkCsM6/xJk6qfwD7QeHo49C4A1
	 8U0Lixj43HYcPg+6hL2S+twW2vZi/M872rSQNLjBkE2g8rkluYeiZjihqHh20whAVCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d2DugLdABRRmIN+Go+QBGIWPXmnfSbMYjb5qsfflB0o=;
	b=G8corD78oezz80UqImCe/jdkQdkXRzkT+jiJxvTIk1wKl+ISIFKu50IcY0nxVQrpQCNH
	 AbZ9+f7v8qUGLLWjgOtfGXNyUV8eAZ3ARENDUVnoF9EBwsglDD3BBFwLYO6Oj8T5LaAiz
	 qabyfpYh1iy9NdKNj3B8hEnQ9CF6Wg6jZS1+sqGjUWK4K9hRtDMoVQaYzMaNqdv3Cd2A2
	 J8HnapIkNu2qc2S16Fs0ZsDmmbAOxksXytP2qQaLtfQ6BH6K/hF8qi23dDm8CUeqiLk2V
	 BpW0O6WKEiIm94W6WhlC6Z2UFlySwSyTtg1NvMBGUJuxX7j8VTY3GOwSUCVgHFWYa6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aS0Kitcc;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A71606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aS0Kitcc
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so1041059c88.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953743; x=1797558543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d2DugLdABRRmIN+Go+QBGIWPXmnfSbMYjb5qsfflB0o=;
        b=aS0KitccmRMWQfoQ7Vc0A1r9/YKmGLU7A0UDhZkpgEj+VaqgMZIWGwNn64vmZgjtGT
         orw/W/f2Bb1VGV97X7UPRj80kLAwxOAElpZ2E86vQFL45GZ3/CUm86+6gKIJ4iJjjqLT
         G2JI5p+xdjF5o/Y4au02vOJPsHPQAZax6zScsSPaHtciGy3iOPUwkT5GrLoF7Q/1ozyW
         MnupeYamyZ8qYddN4ij80e4fFyb03BNtZ6RljlHHoTUCaG1DvJ2U9HDUc6WpRo2Lzioy
         wOfTlsacBQ2y5cfYJqHaIE3yu4fXkMRcATi29HiL2d+tG2u1C4HLXGWk4pSaP5aaDkT5
         GPaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953743; x=1797558543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d2DugLdABRRmIN+Go+QBGIWPXmnfSbMYjb5qsfflB0o=;
        b=CZxzTIXD4aW+WFXuWxBirb/QmcP0iytNvqcRLMksBWAIKSuZhYfhww8S8+dBVTstcY
         gTrmzmUXe10c7lHSh4u9ZrK37rRfcgKyTwuHrYSmJ/5vnkK6R+tc7cAph+az5DQrBv4X
         jY9w8lPSd4hnjynLt7ThHg6KCaDMlrbIsPGshBOvpaqA1nflNCriM0LZnnzIrRaW2/4+
         Dh5MPpuVkByl0Hs+3wABLGsAtrs4e2PB2xx8gOowAYdvgKdGA9GmfCBWlr35f0iFMzJ0
         ZEW7rE9TbvyyFLRdMMaYj5a49jV+CH+hqlI6mS8uXgY8/uYNUoThUn16Mo40En35ebvm
         Eu+Q==
X-Forwarded-Encrypted: i=1; AL+hErF6g+zr0wLI+uFwr/ZaoKXZp01iIhmG+A2Jwx5xFv9/xW7j5ZFEIwDDj2gH7iLR+xwBtuu00tg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pe/cmNIF7tz47V86ELZrHomBnvB6WcsoLBPRZtvCGmOVvI4Cl
	bFeE0BN93AEav+JwAJH88Kd0CWCSo2WnPWDwtnhtMd3NJLqDt9zRQm11
X-Gm-Gg: AZFdTZdwoX06n5ynv3oDZIpcTodeZKINsyy+lUBG3GSPF+b6G95+3iJWmZUc8kHu3P9
	Wg40goDSSLborrCZ2xRpI4yOCYxymaqKuWY+Yczhq+L6N1bw0i7bbNgIDKxMuHInn1j2RuhJxJ1
	pM4oYMgTrqz18mF4hGblZqrebUFNNss0JBeWH28/IwaPKWEgA1LNp2Nqb2vW01cSGV5PznObYdo
	fW9yMcrp7wc9Qt4N9nVIWaAHKtzDIUPlD6uV7cpn+SN4TgDHNx4Nz8Tw46BECeOFNs/03vtc855
	906i9fZrlIUvJzSkFXg7aY787TUn5u8h631gS2yxt5R1fa2ILhFTDbX2XS62maiAiL6bfY5+OsP
	6IHJCZJaCOijWeaDPL7V8EYg7599HLaX6nT1q8V7CNJiZQJyePKi7xJIwF/5OMQiKlw+FA6ZcJ+
	QUdwh170DSIoTgohL68kYd/pqTrwp/V3rsvzrtyUPNEmpuUVEW9Ak0UXqS87rkqp3+5WygvU8kG
	RzWpwhd9DuX2pGpNBROiRkr2oKAm2nNpIkfj4qODcFowboWA1y8zs4iLjRZffxL8HK3IuR0RrTv
	/puggEhWtbpqKRKH+4pOsfPHrm1MNaStEUAY+GRL1Ivo+RgM1W3TExdqbA==
X-Received: by 2002:a05:7022:b157:20b0:1b5:c3a5:3e6 with SMTP id a92af1059eb24-1b614ce95e3mr1258584c88.0.1796953743338;
        Thu, 10 Dec 2026 17:49:03 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c27e80sm393283c88.10.2026.12.10.17.49.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:03 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org
Subject: [PATCH net 2/3] net: airoha: autoremove offload provider device links on consumer unbind
Date: Thu, 10 Dec 2026 17:48:51 -0800
Message-ID: <20261211014852.2956651-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014852.2956651-1-yyh94306@gmail.com>
References: <20261211014852.2956651-1-yyh94306@gmail.com>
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

airoha_npu_get() and airoha_ppe_get_dev() create managed device links
between an Ethernet or Wi-Fi offload consumer and the NPU/PPE provider
(for example during mt76 PCI probe or lazily from Ethernet
airoha_ppe_setup_tc_block_cb()). Using DL_FLAG_AUTOREMOVE_SUPPLIER
keeps the managed consumer dependency alive after consumer probe
failure or unbind until the supplier itself unbinds.

Use DL_FLAG_AUTOREMOVE_CONSUMER so the driver core tears down each link
automatically whenever the consumer unbinds or fails to probe.

Fixes: 23290c7bc190 ("net: airoha: Introduce Airoha NPU support")
Fixes: f45fc18b6de0 ("net: airoha: Add airoha_ppe_dev struct definition")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c | 2 +-
 drivers/net/ethernet/airoha/airoha_ppe.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index 41e3d0d19..2aea420bc 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -630,7 +630,7 @@ struct airoha_npu *airoha_npu_get(struct device *dev)
 		goto error_module_put;
 	}
 
-	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_SUPPLIER)) {
+	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {
 		dev_err(&pdev->dev,
 			"failed to create device link to consumer %s\n",
 			dev_name(dev));
diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index f5369c457..43542ce73 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -1565,7 +1565,7 @@ struct airoha_ppe_dev *airoha_ppe_get_dev(struct device *dev)
 	if (!eth)
 		goto error_module_put;
 
-	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_SUPPLIER)) {
+	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {
 		dev_err(&pdev->dev,
 			"failed to create device link to consumer %s\n",
 			dev_name(dev));
-- 
2.43.0

