Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584220;
	b=EV8on9kdJKYclmwyOwUvbLHjLh7nalwuCVpXV8ZheJQ+lSDdPORjhW6nq4FWo5A6hech
	 c2F0XshlqZdkf95FxXdP2H+Rdj5kvaQa2DfayA7Z2SBLXMqhfwpvAYr2f504hdFvpw9Lo
	 eCZAL1heDLwTriocGaiH7StGik1Y/dg7HFxzbzh+LSxX/n6ncaqCpv+ooucEMj7I0Qt/7
	 tpRL87dHILjVNpKSUIXjhbWfygINDq4X6i7e2w2ZnMMCFFbUaKWCYyeIAOyDuiF9HSYUz
	 xocFgXWJLxcB30B9iBlZUVeL9e/U7Mx6cGQa3RhR3pV8XL5NXiAKAzDXkyF5q8zh1rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zCL7wj/WFDQz/UJUnyIVh2AYhh6ETnVP5oOmoPOsrxI=;
	b=usaEgRKkgyXQG5NY55jj4LFVdrOeCrDSSIKSA5XC/NvBDoBXUnYXtmgwiE/uOMuCbzPL
	 twMvD47H6QOBV40+urz8XfVcCh9hDVsMSgZUjQvluZVuXh793eCoYri02jBkNwZARTvOQ
	 wok9yPM1YtUymgo+HeAHP0zbD15bB9fP/UI2TPYIfqhMBUzheE4uoGFH8NJEcAJqUpnep
	 YvIYtp04k3cplPrvabvSgfr+dZyGilhIVDWQL6vbpes9m2jQKP83lOGM9DaLpx3vCT6QQ
	 VQnrca6/1timsh9DcABaTaRADHsl6VIMu7Lb0wEaKsZo8E7+pe1Z3JhUSo3IAT5apHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=j2V8Fbit;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AC0606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7AC0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=j2V8Fbit
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so1014053a12.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584219; x=1798189019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zCL7wj/WFDQz/UJUnyIVh2AYhh6ETnVP5oOmoPOsrxI=;
        b=j2V8Fbiti1mAcI5wNyw0A4kBOyAZz/83wRUDtgHt6Fi95aKalfJWnb4I14NVYBHSpa
         8TCenz2DePSsX3TnAv2yyCB7JE29696CoOcHf1YLJy+kKn4SMrCFWuLHmxtwVaAs0QX7
         uf79VGx9UrN2J96YEVZ2C6rXULQ9shl9jq2FBq9k7RhzA1WBgLxdBhLzK0MuX+aEO66b
         mcmUQqNLRJ4x2xqn+Xolrza3NtnbAZXShnusjhQhKV74ajFsxPwgIKb898INODomFK4Q
         Hlr+KI9dLpiah0q1vvEeaSpjrJ+Q9NdXLSldwiKSw7mi3qEl7UcMjoSEMlj210NLBVMR
         B32A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584219; x=1798189019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zCL7wj/WFDQz/UJUnyIVh2AYhh6ETnVP5oOmoPOsrxI=;
        b=RtZTjZdeDFohUN/HpCklMr0lJ8WNtakxl1sLPuUGt59vhDhyXG2TESTor6rsNUK6IU
         7Dtwvk24fXZWTYgsaaQeTC304oe/9YQa2zavkOOdiRohI9Y3G0dEtvfy4AFb+r/u4oZN
         KpO6cMziiEswIY+ECividKsi14k5qtjNUdVnl3ibgXhggovhVoqBuUT2bIztQ1CMLh1B
         Rap2okKPJ6bmMuO395UowRbJFogV49u0KkmrPzNZrXJn28YShGqFBjL5PNA0HwlR4rt7
         GKMfBAkvS6V4I+lenLYoAmSpngISbcu2R3DRwH6fz/zHCiwKdDmWXmFyUdAewo2Q+8tm
         Zukw==
X-Gm-Message-State: AB4q+uFJIkIsKnQFItdj2/1T7cqEacgjR3BtSwiFfZDSSY6tALgjzhui
	lJUt1A4ZBGB6rkWEDrYWXQKZvbRmN4/dkXWHfavFp5EX4fHYnqy/G3IqLDvAIyKI4Xw=
X-Gm-Gg: AZFdTZf62OkYLmkC506LZFO68dWdsCD+tNzI9D54Sc6oifj2OtjE58Wqf3XoaLEShrF
	X8riPrYvaiVWmL33F4u9v5f1WUcfkOik2XNMB7yQaSK+HzlTAREr/BURQ0j/nQKx5Fy8Enz/nFB
	c1JKbyI2t4chMB2fuNHD5RbPN7Tw0FsGoSPn1/U06SfhDSRXV5xkJsKyHhWnZuqHE0pG3CDOCs3
	/EXm7PXUjcZXP+z1HkB0PLn5hm05zwRKQ1Wm0ZKis4DB9zvKLTChJKY+bqqE7DlKdtYWZzf8Ss3
	ApSckKj9s0iSbuRXtScmObBH3ZvtBoupVSQ/Ed3E+3icsIBOUHD7HYVgTv8uCybS8l7b8k+YuMV
	EqUoSUieGqZ+GiMmc4N1Oi2xodEM0V7vz3UIwpXZvwSefcQ5H3Se4VArN9hDIo5STAtiz635Uah
	74mG8opjSWoyin7qg3gIsHCRGyqHqTMUJagI63ghQ8mYV5qVmPVwmwTi0245+OLOmSY7OWXaa1E
	S9fTr5R9a95iVEMfRiCreiIh83nR0xlWVPF4bq5ZV2j0uBcB47F3HdaIfV8nZ8XDQo3bpzrwNc+
	8eCahUGo9qHm13jZgGlK7OttweQ4lJYJFG3MSZ3Qd/Mw8UN4l2zpkCM8htIIiXDAGSgbABWEkxP
	HTi018ZDWOt7eoaWqVstSvktMm5LDfRNc2KeMqbTf8g9wB727tkPvxnUX
X-Received: by 2002:a05:6a20:430e:b0:428:72fd:63e4 with SMTP id adf61e73a8af0-429e58fa86emr4910278637.12.1797584219262;
        Fri, 18 Dec 2026 00:56:59 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.56.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:56:58 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 01/13] net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
Date: Fri, 18 Dec 2026 08:56:44 +0000
Message-ID: <20261218085656.3904602-2-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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

ftgmac100_probe() writes FTGMAC100_TM_DEFAULT to FTGMAC100_OFFSET_TM
(MAC58) on AST2600 to configure hardware arbitration per the AST2600
datasheet (recommended value 0x18000000). When
ftgmac100_reset_and_config_mac() pulses the SCU reset line on Aspeed
RMII interfaces, the entire MAC IP block resets and FTGMAC100_OFFSET_TM
reverts to 0.

Move the FTGMAC100_TM_DEFAULT write from ftgmac100_probe() into
ftgmac100_init_hw() alongside the other MAC configuration registers so
it is programmed once on open and reliably restored after every SCU or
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
2.98.0.rc1.299.g237ac43ce3-goog

