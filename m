Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132685;
	b=Ll8QPAld+J24vMlt5jcLAd5tVcwIKVHQ+0YWcqm/Bg+wao1rv9oHar6r+BNoNpBIxTrA
	 GIAudB0+FdYm/ypUMzGex69/1VO6M7QXWjnMB4AsyjT9l9DtiMOpA0S8t/1Tewm6TLllO
	 cX7FHXTJVcMcebo8tNCPTTnLiHXz7crwhkpjUGNZVbU/EV8r0VsM2/svbPZ373R1YcUwJ
	 9CNx/T1L2+ZOc3j45eZWOkhrKtx5fdvXf0zDrhvitgROeJFKLPxiCH3ugQaeTAyEDPpgN
	 Af+pHPNMudHXKjIFQlI42Fh6HEZhEOsmBwSNkLgzDJn89fk0qLc0jqaKnF4hdId3c2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
	b=TvEfLGEb5ZaA5T83BPfWNiXxC30+rpH2LGw8uyY0QjyQ7lqtHohSVGk2oAStLWUVh5uI
	 I0d7dh9FMpYF+JbbxzEWs5yi7rxzFPZSauYbE+wP14M6FieHgKtaoMswasOv0OoVT53Mc
	 rbfedBA8IxHxczwiZUyVlWDYR1bZsbERlkxN0uOIR450wFfgkdO7nfzSTmlgyB6v60fcv
	 IIzWM6tstAaa/1BJPyVbyvKwgQmNkqcSxxmOv8lG481FnQhLeCfMQcynXP8tdvHQIwh8A
	 s6s9Y1avzmliuHPeybhYQYrmqC8/2QSQyOYOAYFeMZhZqzN2hwo7wdZkUjPLSTcDxhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3JEHzDp;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC66606A68F
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 13:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC66606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3JEHzDp
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a9be758734so7505772f8f.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 05:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796132684; x=1796737484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=J3JEHzDpRJpUbh4ATBHLraiXUyoo0lq6ahw2ljnd3F4ZDZzp9bbPk5+S6jjKH9NpCK
         Poa47k1IWrMbYolNm9hvADjTf1P9vUwkEGEAZKRBHJGKlPPKiT82+wibsV5Vg0S0VJKX
         A9RcLAbQYpFKAUEWo/pHdAxvLzK5oediaM/0qqKTg30oYmcH/QAA/D6/UK9zR4tP7ELB
         FO0lr/GUJm8cCLhZmic4qXQ6A6lT/T2eewKDJ09kh96i74M5GGKw7z9FAnh4OEqKZKlX
         99xNuW8ovz1xeAhtUTIwS4CqK1S+TFasl/iBTNwKbxQPMm4Zf4BzThQrts2zV8UMjluY
         6U1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132684; x=1796737484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=URVVIHia6btVwSu7WRODByDwzPFwvwq3UhWUWgpe1cVYW9XTi5h+Cbk8Y6SJUMZNhP
         0Uh+AkhXZ7K1yKI6kWIX68ZfqfBeuwZv4rSIQjCL0cou0qnZyww9wq9MUnESTPzHe4mZ
         /k2QdN+0JczFHsT1uom8O7tw8tTtj0+cTzWy09svobOJRfCXUs36YQa9u6sr+Aold1hE
         nRPonJ00eMiv1gt2PzmxRQYyjFnHk4hT/2E7Z4waGNbwyEeM1BPUH9FVzM0new+0YuJx
         WjbYAgK6+0pURIO/6hT63vl5V/GFCbiTwX19h/CJ3mx/EVC7aDD9pdPFEXK+J4+NIUb8
         48OQ==
X-Forwarded-Encrypted: i=1; AL+hErFA/8T0mza/Bbc/RxTGzi8iOMylwZdeApzPpvavH70U1Yop6tq+9wSjUo2WrqTQ4zjsaub0ZpI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8N19pku+JKjzURprwl1AN2GlI29sxNDqze99PIFvFMVf4pZpcs
	zLHjuTImih9yJLzNUf8LsyqmMqxZm2iwIxBz5/+cTCYv0xJ640+aVaSR
X-Gm-Gg: AZFdTZcWNKylV3kOHpj1oHhxCmym3wwtL+hDdKQNvwFzWazrccwpyYRjx7E1+g1VvCW
	33uvxa/Tt5J1M+2X9LHV5sjLn428u7DFxBD3U8qV2CdrhJJ7Jm4ViVD6IrD8agq+lCkjmeOLrnK
	huJ7AeyrEqD5Emh1qPE37toedh7n0gyc9Dp6FvxzDQiPHOrYy0KHycjS4sv67p/h6Flldd7DFO/
	YJo6V1GWRWCLU4QmF47ldnWyMB8ivdY9jbYpUqdBXA8X/1qW9TlpMqv4JsNEicsvmDvcESBMUhY
	XAfeLH26ofYP45fMa5GSd9K5b14fmUhzg+rDdBd656aKajjQM6vvCA1xndCMt0TJ7hL4jKtn8wh
	07bNSb98bmD0Nr5WbFNR5VWKxxouLrBQUUEEv1be3Fw1AFbfxniTw7/9+xqv6VkTR9Tlcbb12iT
	hiqKMyw5L7enY915u8CBV1fszvGoCXMhv/Qv9rdVMlGUjcys2U5SK4seuntHiaGTZdctwBErbHH
	8PyYKf7HiZQZiI6pCdfXrE8K0htLqzbOGZU04S8stK+rfeIvR9Z2ylfBV6L/BkJObcHVYQG8e/d
	zGAxXcr5TKLPu4fwWHzhq3I5PrQmHDRw1gjCoYb3pEKnyPjBdCqhlZMnLiRz8MxzIjQGmeTkBjA
	BPmVHJEGftZrgxXTkCA8=
X-Received: by 2002:adf:e010:0:20b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4abb348dae1mr53710871f8f.41.1796132683807;
        Tue, 01 Dec 2026 05:44:43 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm70195987f8f.4.2026.12.01.05.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:44:43 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v6 4/6] net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
Date: Tue,  1 Dec 2026 14:42:05 +0100
Message-ID: <20261201134415.137116-5-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201134415.137116-1-ansuelsmth@gmail.com>
References: <20261201134415.137116-1-ansuelsmth@gmail.com>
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

Now that the Mediatek GE SoC PHY are split to their dedicated config for
Mediatek and Airoha, we need to imply also for this new Kernel config.

The correct config will be selected automatically based on the GE PHY SoC
depends rule.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/dsa/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
index d62f0cccf13d..0283bbbb77d7 100644
--- a/drivers/net/dsa/Kconfig
+++ b/drivers/net/dsa/Kconfig
@@ -56,6 +56,7 @@ config NET_DSA_MT7530_MMIO
 	depends on NET_DSA_MT7530
 	depends on HAS_IOMEM
 	imply MEDIATEK_GE_SOC_PHY
+	imply AIROHA_GE_SOC_PHY
 	help
 	  This enables support for the built-in Ethernet switch found
 	  in the MediaTek MT7988 SoC.
-- 
2.55.0

