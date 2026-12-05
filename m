Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469752;
	b=LuhN32H32fEoBPZNmXTTbWSzl+GXO4djwn8v0WRPkTid5RHZud4AQEtwlYUgwBTJdhbo
	 lNvPfzyJ0b4IDeq/bYgSE7GNaaPSsEgFLryBXb18EpdNML+Vj5Q4L8U7DN2O7OjxGW+Cc
	 +Vk+fNu9ggn7vD/Y45sMMR0w6SVVZ0Mc0R5+/nonJTTZpgV5kQZe9UO/Cw5oVIm6YOqhD
	 chty+NVWDxNBsFlWWIax4DcFLy9y0+gI4yS2Pi7exZ39D2EXcaknrh7vn0CnYaXESoPbJ
	 VoWNoY1icFlYcCKkjm0IAp6Q0CRF9ZHsbB96xEoM3Dxq4/a1h5f7gX+VWjTxD8HzqjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=J17oH/XeEqj9zCAM7+oYudNVHykIyMSdYTMOl0aedGo=;
	b=3O0l26sptff4xL7WrXRm/oKcDqDRGWPcw4sC6DEbDO0SeMAQB0XP4gPkEq50dRPH7G/h
	 KAR6WHDoqhfaW2sZfSiOA0cbDw31gfmKlbr1JCEyuPvzN/B/xCgl7Sdb7vRiZntAy/vxw
	 eiAxWDzNHc/QmlNYVe60zkguYTeDzFq5ap9ZUnJosdCHngkSR2W8uh4GQaqL+Y/Bmpx/k
	 wm/hnT/1ZrBzqWpdCQb5310LlU963X/PBl4G8u5WoV8UWvWFVKOsQHz2u5kgefeANffbV
	 h3k4aX+Zl5WmmZzmVdDtyUiaJqPibBkHslxHLqIv0QNcDWfM6Qpe7yq9UneBRTkEIrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BokqpXSH;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A78606A685
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 11:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A78606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BokqpXSH
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1064173a91.2
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 03:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796469751; x=1797074551; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J17oH/XeEqj9zCAM7+oYudNVHykIyMSdYTMOl0aedGo=;
        b=BokqpXSHg4IZC9WKNi8T7UO05+myPNSlexIdij5/xhkhmXefM+d++ul/BBTqWMKSTt
         RxAYF9GyZv05j8MS9TuImKzqbyhGpvHS6ru8ztoSWmV/2eoUcPG+WwFwsiuuGmloBZox
         7A6sxh121d99iMGaJdAJy9Oh/y7xEFLn1tj0GCx4DdIiZN7GVcrhjIaPYQEb3GWhekJw
         LlXcs52QLDAS9iTKHxLFyv6Ng+8XHKiewVBNgnOFY2lKlR6BbFDKFzC1CRkqEgdtlhEp
         4DOzuBiOtvtxgvMOPP6kYne/T87qMxCHxsGYovEb5wy3Q3iJue7fCsJNu9iff0G69SaJ
         BLZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796469751; x=1797074551;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J17oH/XeEqj9zCAM7+oYudNVHykIyMSdYTMOl0aedGo=;
        b=2hNRMD0I+P2yT0MEXEtno5XicHmSehlLsp61Q9ywQxaRBL8a7rg/e43ParO4twnG1w
         zzdhBYgPBZLcuOxKjN9tv1zz5KpJohQaVyEp4EheOuR7mZjGJjooR1KVTZ+5pFZtiJEC
         t89+L7v7DrVkHbadXTIPQBO8JayhwfuhCV2q4RYpUVWK8lB4JbXOOKGU3cdZgK1gfWlC
         HX72KgKGdbH64BjyquvsPyeDViDSzmdKSfvLNuF7mFBnBfZ3addjclUifaROIpWw76kO
         PtEaicxn/LjIkEdL5ltnqwRvVkjrpm+/KchySufGYclmPM6XnWieKgo6+5WT6xV3uUdp
         8uFw==
X-Forwarded-Encrypted: i=1; AL+hErHTdCcSgl2TdY2iJAjcCgQPfzHF2zB4atqpn4VvHieLPTCWVYkIMqaWSrzXKHK/hiN762mob6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbERK3vTuLc/jl+ieYdhU9CyWcwzWJBcV2CD87Lde+6384VEi8
	jO8v+PFE6Qc25EzXCsKb22Qn+ayd9qAGCOGsPfOoW0xO2J8rH2cpIC1b
X-Gm-Gg: AZFdTZf+PDYFRX1IanHTpSESfBzCgTDJeBWWwUrEDQA9bQgcUvcD7KOXkQmjnTd0K0/
	0SpsgfRUJRKOtudi7IQKWNzbABAbrECv+FBhrZ5ux9lcR4c0ftEVUZwwvjGege5VdvFK6c5VXwf
	Hu5ifRyWWLk5gVTgE4xSx2gdfR0cod8g62hpMj19WkpsNaQV/GbJkxWTdnXThZC9Km+g1GRzbUT
	ppF5PFnmlpUbQ7t7B/wJFP6saO3joGr9e4+Gbjfzoab8mqLeaFW+xzFp7d/WxxhtvilEFIb48ju
	1ktaAidr6XpHhyOeRwsd+2Q45sdpZZJJmsUyXrARFXYW7kuMSmDx/oOpLHXAQ9hei1XbQ8M+UYI
	kYaE1FMn62yx037cqDgP1lebf6s2pp6G+Q6HbSw5O5t8v4KCAWQIJu8eqp9AjyKFiRVN/VE2AGw
	bSj5JosEkQsKFcj9OyA9ryKMKTucUaW0IR35AReu4yoRldzfGhCau7tLIxi56Kmkp0fGLQH8WaQ
	1vnOUfEFthkhe5TGcnImPMpHX5Newbz775HY7ugwWhfeADWI2+R8tcA+/vuEtCBXuf+ECxL0G23
	6KUztuphFt3Oim+ShdvYnDpRh3qATXEpXDejsydchloknqrGPUy/AKEwkcEQk3y+WJNnP2Oigkq
	c72eRbqSzfj10qkRkS9gk3ipWVAkYQDYXEtsBdw==
X-Received: by 2002:a17:90b:3983:b0:3a6:e99b:bbdb with SMTP id 98e67ed59e1d1-3b5e0697d30mr4598706a91.50.1796469751454;
        Sat, 05 Dec 2026 03:22:31 -0800 (PST)
Received: from [127.0.0.1] ([140.232.64.5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm13816113a91.12.2026.12.05.03.22.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:22:31 -0800 (PST)
From: yusuhao <ryusoohow@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, David Thompson <davthompson@nvidia.com>,
 Liming Sun <limings@nvidia.com>, Asmaa Mnebhi <asmaa@nvidia.com>,
 netdev@vger.kernel.org, yusuhao <2025461029@korea.edu>
Subject: [PATCH net] mlxbf_gige: propagate IRQ lookup errors
Date: Sat, 05 Dec 2026 11:22:30 +0000
Message-ID: <179646975038.118578.13289418743188183076@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: yusuhao <2025461029@korea.edu>

platform_get_irq() can return an error when an interrupt provider is not
ready. The probe stores all three interrupt lookup results and later
passes them to request_irq(), which hides a negative lookup error as an
invalid IRQ number.

Check each IRQ lookup and return its error before continuing the probe.

An AI coding assistant identified the unchecked returns during source
review and drafted the fix and changelog.

Fixes: f92e1869d74e ("Add Mellanox BlueField Gigabit Ethernet driver")
Cc: stable@vger.kernel.org
Signed-off-by: yusuhao <2025461029@korea.edu>
---
 .../ethernet/mellanox/mlxbf_gige/mlxbf_gige_main.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlxbf_gige/mlxbf_gige_main.c b/drivers/net/ethernet/mellanox/mlxbf_gige/mlxbf_gige_main.c
index d1f8a72cae53..fe225b7b3c6d 100644
--- a/drivers/net/ethernet/mellanox/mlxbf_gige/mlxbf_gige_main.c
+++ b/drivers/net/ethernet/mellanox/mlxbf_gige/mlxbf_gige_main.c
@@ -453,8 +453,22 @@ static int mlxbf_gige_probe(struct platform_device *pdev)
 	}
 
 	priv->error_irq = platform_get_irq(pdev, MLXBF_GIGE_ERROR_INTR_IDX);
+	if (priv->error_irq < 0) {
+		err = priv->error_irq;
+		goto out;
+	}
+
 	priv->rx_irq = platform_get_irq(pdev, MLXBF_GIGE_RECEIVE_PKT_INTR_IDX);
+	if (priv->rx_irq < 0) {
+		err = priv->rx_irq;
+		goto out;
+	}
+
 	priv->llu_plu_irq = platform_get_irq(pdev, MLXBF_GIGE_LLU_PLU_INTR_IDX);
+	if (priv->llu_plu_irq < 0) {
+		err = priv->llu_plu_irq;
+		goto out;
+	}
 
 	phy_irq = acpi_dev_gpio_irq_get_by(ACPI_COMPANION(&pdev->dev), "phy", 0);
 	if (phy_irq == -EPROBE_DEFER) {
-- 
2.56.0

