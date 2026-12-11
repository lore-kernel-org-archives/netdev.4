Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953741;
	b=2qHNkn9g6udo0HSJl6xN99b/jE7DShsCGITLgdiBKLFFAUOFqCsmlG1GKb4JRer7m0XZ
	 I6jEnoNW0o4CiBMrvHEmYPcl4L+Ce0PQagYHQSWmqynf3z0xdUEoD+y+QsUqrUUC2YGcm
	 pJCsr5kOjc3s7SNJYJP37aIM675hmHN2nG/RZBAoWLOTVXUEjNnBpEPhdXWJPnXMxnOf7
	 cA0INRHIuC8ziDbieqjTq9y0LzaM7vB4U/ifmY5azg4dzBqtmNCHjouVZzEdzLZSj/pxE
	 5anYr0YPpft/OlTzCQU8SxwWrADEKDj454F1gJukHM+UG2R4y795XSvVyh9osMk8s4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cY4n4F738KdsULewPqnVPAK9KxMu3EjAqNjZDfk5urY=;
	b=fUGL/ROoXQTB355YZVG1wGH9dQQiXASRGpicKJU91H7MxPZ97UTn7s35A0EjbvNvhDVp
	 5Q3yN+9IijgWFoXyK1BaY1V+O+KXp0RCp+7ipCQwltoGHyoe0voRTbFJypiV5kuQiz28G
	 odSvcdT7Sd87xt+5uHXeLuTSJ2B6refLi87kWvDFfqWPUqd2gsTOaWKzSlbCfaYsjl0au
	 6ecIDTYNXBjFbRz24PEbG+TzTGPBMin27fq2NVsFLwxytB6ZBpdKWVvSoIdaHf97KFBUh
	 WCNwffIllvN5vnpXKnI3Z2fVAYmPfmObEDECyuMkZ99uCmqsBe4BWIXzoVqSE+F+8jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vK9RJ2dP;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A7E606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vK9RJ2dP
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1010513c88.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953741; x=1797558541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cY4n4F738KdsULewPqnVPAK9KxMu3EjAqNjZDfk5urY=;
        b=vK9RJ2dPYYKo7h1pnOOhRL9cxz0NJUoADskMGBzVfvaHH8vwZAmagvpiWDlTK315IN
         hU5AY/CPGGwgTK9NJqSrV0qy2zbRL5JfW2YXaJLu8EoxEASWsjf8ctEdPZyRqpv+TzLh
         8Et7mfU9JTx0V8I/cOEfCfH4mfig00ht2rRQEdTd0EqmDhMoDURcwmvfjEgPh2zhNnqL
         KG0V7zHQdy6F+0zS4iwrrTu6hgiiyiuYKZ7mWKXOugJ2dwv2mpiiXJhGCnKKP4JIX3C8
         SIFeihluCYt7gLOUx4Te6O3j3tOgTVhtdRMcTP02qPUsFNwyB4HzUgsq9Jw5N4qP0f/8
         0IUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953741; x=1797558541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cY4n4F738KdsULewPqnVPAK9KxMu3EjAqNjZDfk5urY=;
        b=05JF/BSHUJdUwN2EVwOIO2gz8z8CQKHoLddei/DEjosnBm5HUCASKk+wADZA4453dK
         bSluVM0OM2Cm6xpMyfDz1imYMGMIOrr3IFm05h8P3xaDl/1RbMyHJ6RVLp1ujofdqVa9
         9cHXnUPrA9e4ijV2WNI9vfkbwKa4WBjdoeWiuRY6CnBZlaslCovyfHn2y6U8GS6MhScF
         qXMnjd43BtQKHds54W5KhVpfIntUZCGM5m88+U0ZoWG6HhXbaVY4zObX/Knt3QQjBtt6
         SYS59iY7BLd/bzYppvEUMYKgwP+vewwkWHecF2XUEjEjVy23R1DO56ehn+yxNZg7t6jT
         5yBg==
X-Forwarded-Encrypted: i=1; AL+hErHSFSGNHrhlyMOKb7mj38JzNSldFwNKCqOWvv4jQlwRi1mnoLGgM8UIFLCUW7vQBE5vs0cU2Q0=@vger.kernel.org
X-Gm-Message-State: APuU4Z87KNT3jGm+Vky5EAmKRfAkZ0a1YQ1uenr95P9jFfVsVaCVohYE
	G2TpX8ulzcs3K9T+ODYAaAGHPWgoW7YlL5M6k24gn6yFFUelcSB0gTm7X9GokCAd
X-Gm-Gg: AZFdTZcixxxcjsulOq+UGcFPRnwREKkUtVyh3ONBrLxo/7UVkc0ayeOoUIRNcS+b+GC
	cDu2UplplUS6WbVOG+23AOlt+283fMzM+TBWVw8hVhRM1slV7UaaQwOaVcviSUHWTIui8xY3zci
	AWgbdF1WXEsezkLqM+5FpOFs21lp60F2AJMukLnb8rXPjKs/VAVDpwdXtSKD8kLCw79VJRYtmoH
	bHTRvR+jC7KWdJ2faB3HE4YHtFh7ba6IxzFjglJum0H3513hDRsRYECWQpO9C0DMT9i2axpqTfH
	rOkYeR3awuxw614eOPtuLmE4/pNjK5FYTwRmfBgW1Zj30DNpEqot1oAJ5+9Q6P53ECsHQy87tTQ
	lsHkdrfyYHrXFNl67QLEY2VzUGkbaFJmWVIx6mfIiJTeLbx5XuD2qzzTXLCp2i36SCZ97wXroqF
	FQWZ+hbfCg4soVopPYqNwewqNwbvuJus+1s0XmGqWGurGxFS8ymF3VQCX+wfWICObAeOOP3zIrB
	zRFUyGA5sfcezsirqzGB813PnGmglbAmSfFvNl6D2NA6w5SALlMszgVC5pekQA4s9+xqryJRzK3
	uXgDVk1TdELs2onn1qU/3mDcneD1p8OgntUR
X-Received: by 2002:a05:7023:e52:10b0:137:5b9d:cf87 with SMTP id a92af1059eb24-1b614c19e38mr1114536c88.0.1796953740535;
        Thu, 10 Dec 2026 17:49:00 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c27e80sm393283c88.10.2026.12.10.17.48.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:00 -0800 (PST)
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
Subject: [PATCH net 1/3] net: airoha: npu: acknowledge only the requested WLAN RX IRQ
Date: Thu, 10 Dec 2026 17:48:50 -0800
Message-ID: <20261211014852.2956651-2-yyh94306@gmail.com>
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

REG_IRQ_STATUS holds pending status bits for both WLAN RX rings, and
the mt76 IRQ handler writes the value returned by
airoha_npu_wlan_irq_status_get() directly back to this write-one-to-clear
register. Returning the unmasked register allows one RX ring handler to
clear the other ring's pending interrupt bit.

Mask the returned status with NPU_IRQ_RX_MASK(q) so each handler only
acknowledges its own ring.

Fixes: 03b7ca3ee5e1 ("net: airoha: npu: Add wlan irq management callbacks")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index edec6b111..41e3d0d19 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -586,7 +586,7 @@ static u32 airoha_npu_wlan_irq_status_get(struct airoha_npu *npu, int q)
 	u32 val;
 
 	regmap_read(npu->regmap, REG_IRQ_STATUS, &val);
-	return val;
+	return val & NPU_IRQ_RX_MASK(q);
 }
 
 static void airoha_npu_wlan_irq_enable(struct airoha_npu *npu, int q)
-- 
2.43.0

