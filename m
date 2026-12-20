Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755885;
	b=p6rj2Ond6VfZJthgEwxyV/YDP9vLVzfBz1omHDmRwUykbP60aqagLggnvpfpZ6PddZoC
	 rIIHl20MO1EIF3s6iiyFytkh9phLgngsnlBIix8e7WT4AdJdi4sXGPD5wyODd5A6Amz9f
	 x4A7IHZtw9aVDYFyLYeKQX0mevEXFSoHXg9LoQuVy7ppSPUDInNk+o71eYLJ8sfF0B0XR
	 exgZQKpClR9jD2OaztIMttJpSdZ6I0DC/mprJqDxfAnHWoENpoP1mkTzCHXPaz5B/YFhS
	 8E/tdjUSEmeKfOR8/lzYmGKIjdGunv6XxGYupbj3WOOXTod7KIHRLd5u/YRS1bxUYjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cS5AHwIzLofx17McHvM3EZhHWkQQAMgzvf8h+fOvNJc=;
	b=499J1LxQGxyNwQCcxJOoZZF2zi7j2P1G2RrjHZHztW8PpYfnrVwaUWBP541uodSyDNt/
	 Qz3TxarXyhFLBhJDxDChSP1/6rG4it2/I57nJVf0irg5H4sqJBDoMF0/fu7XqxYvzSAOF
	 8xP+nZYT+mfCvHF46G1seyRWox7NTi86kFk3xoKHJPG78LKs2G1I/7IxlXlUD2w5/D8d1
	 V9XqYzbJHlBIjplUkrC8PL06wJ544qZGTDt3W5eOkKGNB13ftDuvOftY1PCJ6cKZ/z/C0
	 U0kamuwtQ+rtsasRclcC7y9a8pBsKb65NnTx4CAHs1ksouwpygQ9kSjGfBvRTHH/Xcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Q4YYyES4;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A18606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A18606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Q4YYyES4
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f47a869962so13956485ad.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755884; x=1798360684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cS5AHwIzLofx17McHvM3EZhHWkQQAMgzvf8h+fOvNJc=;
        b=Q4YYyES4+FGTIDsF6KzJ0Nlzyi6qhrP85IOCjnCZktHdSF9a/4Ri4p/MmZOodKo8Ft
         y/HuYDGV4uZ4yXFLoaCG7/C2Rlpz3xjygHfH4YXlt0lfKALUON7Rwo75U33Npz8MuZRi
         KaPtqLgG1gEh1VriJgh0jM//UobltWusSsp/QbD+AGNrZBerGvKaQaS6GnnxRME6NfxW
         HAaDCITMnkZAHAVoMu0Orm+CMy6wvZcQ0xPa/UwZpW3pI+NFh3z4y4ee7Ra8v+5vlk29
         VYs5jzm6BKEguxjX2oXL3ShZcXMPqEz6tTBfuTUV6/JhUqqnw7dRAqhXQq5BTBipB7PM
         Ayng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755884; x=1798360684;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cS5AHwIzLofx17McHvM3EZhHWkQQAMgzvf8h+fOvNJc=;
        b=KHvqv6H6TEvmwmwxGLyFsMumMnfcATcZmQPQLkKFsgmRzBSe7JFTwLakwjIM+10Opa
         IWjypWc2ac8K5wTx3aoxMr93JKZ7h1wePQch6VeUsUckMJe/B3LqeL/6l4XXQdNIn6PL
         WyJAKTf35jBkhdW2XugI4ABW24MX7EKyv40r4cRArchClOFXazAdONoYAmvu3X6pfGZY
         DxF3kMrysZ4cqqK20JF6TPu5ggRfbRDIvRX05+rhRa2ps4s3lexCSfPbQO5tqIh7cyik
         HoboKMhkT3pNmIKZ0P9Az8aHaiXioM6tY+SGaH8htgiUw6NvqDAHVAiw+RH1BtVLLbY0
         BD/A==
X-Forwarded-Encrypted: i=1; AL+hErHCkp/TWEmQxR/uib6UciF6ewjP6AD4YHPDRXqVC/Dq6dk08/n/R+MC0U7REVIPp2xeCvcbaWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFK8IfZODu3f6aBrApwC8nudtdINlNP8eHusUZfTwQVFo0rbVNu
	WAXAhFEe87wS3aU9NkbR4qYjaUyAjnhjBGVv+p2tuY9oTGPWqOW1TX0ajIatr4wuSXk=
X-Gm-Gg: AZFdTZdf/oQqShm8J3MiWn/PnwbbvSAiBy5h40mdfPqvYIUqKkFslL6peFSvvKr1+C7
	So0tR1d1Y5zFmhTuKCqstf7D3W09viGa0WEERJOqoFaU0RDZGPcLCb3M0myatk4kskM0t4R6DlN
	QfpZ5w0IoYogfeYlBclAgVRMb7zdqaFKjgilY/Xbw0V/WJ7asJoyCkcsK/G6ObOtnmvl6IO1itd
	HJ0QteIhT29YXmye+NGPH5O9BVLOBS+4w1A8PB8B3x7nLSzs/Pb4ygtE+ESxvhrw2+mKjWILnGl
	WpaqYOKvMHKk+8fDy+iqDtLAmNwXGGWOBAE8BjrbNqoVXcFwH8o46uPyXaMMWBaQJ+VkSPXLaxK
	noJ1RJ+3zy9Hl9tlL0UmZhRb9QZNgE0PFMysBRve5AIxIN0+FgNGJXcQpyHuEpP4hx1jWMDECRm
	vJQKkh2qeSKebyZO7xduA2EL3dV4ls+E3lX7LtC703WlM2UD1C88S7rePJRDJxdwkCz8/3n+RmX
	NlONDtzKDCTSJr0QdBMaETgIzc+ZEfSiqijPACndCnxHXSBWiBdszDnhL3L2gcqRzkX9GR6F2GU
	KkrulpRgkuONhu5L51WQq4yGUXUop+8M5Dl+/ISmFy52dl/dcFDJp7ToOLkz3vObQl3cTGCLYkD
	tklCazCsIBrH0WbgLgrYNTx4m4qjg47gfyNY=
X-Received: by 2002:a17:90b:5887:b0:3b9:b9e2:2c84 with SMTP id 98e67ed59e1d1-3b9b9e22cd9mr2415502a91.18.1797755884113;
        Sun, 20 Dec 2026 00:38:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:03 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 01/11] net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
Date: Sun, 20 Dec 2026 08:37:52 +0000
Message-ID: <20261220083800.1-2-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftgmac100_probe() writes FTGMAC100_TM_DEFAULT to FTGMAC100_OFFSET_TM
(MAC58) on AST2600 to configure hardware arbitration per the AST2600
datasheet (recommended value 0x18000000). When
ftgmac100_reset_and_config_mac() pulses the SCU reset line on Aspeed
RMII interfaces, the entire MAC IP block resets and FTGMAC100_OFFSET_TM
reverts to 0.

Move the FTGMAC100_TM_DEFAULT write from ftgmac100_probe() into
ftgmac100_init_hw() alongside the other MAC configuration registers so
it is programmed once on open and reliably restored after every external or
MAC reset.

Fixes: af350ee72e9d ("net: ftgmac100: Add optional reset control for RMII mode on Aspeed SoCs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 6d2fe5c2f3903..3bda9eac81530 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -349,6 +349,11 @@ static void ftgmac100_init_hw(struct ftgmac100 *priv)
 	reg |= (tfifo_sz << 27);
 	reg |= (rfifo_sz << 24);
 	iowrite32(reg, priv->base + FTGMAC100_OFFSET_TPAFCR);
+
+	/* Disable ast2600 problematic HW arbitration */
+	if (priv->mac_id == FTGMAC100_AST2600)
+		iowrite32(FTGMAC100_TM_DEFAULT,
+			  priv->base + FTGMAC100_OFFSET_TM);
 }
 
 static void ftgmac100_start_hw(struct ftgmac100 *priv)
@@ -2052,11 +2057,6 @@ static int ftgmac100_probe(struct platform_device *pdev)
 			goto err;
 	}
 
-	/* Disable ast2600 problematic HW arbitration */
-	if (priv->mac_id == FTGMAC100_AST2600)
-		iowrite32(FTGMAC100_TM_DEFAULT,
-			  priv->base + FTGMAC100_OFFSET_TM);
-
 	/* Default ring sizes */
 	priv->rx_q_entries = priv->new_rx_q_entries = DEF_RX_QUEUE_ENTRIES;
 	priv->tx_q_entries = priv->new_tx_q_entries = DEF_TX_QUEUE_ENTRIES;
-- 
2.98.0.rc2.307.g244b56dba8-goog

