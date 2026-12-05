Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491359;
	b=YO6mp2s3SKOZd9ZNT7rkK7oP3PXIE/DNx8RiTeU+bhIuZceXcBRhKert7+u/M200jdlF
	 nTLvTYvZoELnbAsZvihbFTAljVhWyV8Lzi/PwntliXwuPBcr1kY/8L+/zsS6tjSeaOmS4
	 iS1RCs5FUcRYGwQvf4ggbbwrfEmTukJ2bv6Hi1Fq0K/LgqYvyW8bbOuPg3poJuS6eF9ZU
	 XFMHPeSxeyZFJyRCWc/HHXviv8TktrsW9JaM3fzAmpYwXUszlaf+cP9kgk80Nd1OQuAZR
	 88I3+kxuEazA+FB15D12pIJ/+dLuA2dr0AQoHzPTKICQYkCqyq15XoyyNbqFh4qmfaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cf0EggvPvuas3MhDk7ychANpYolebQ16TLXEe7u0cR8=;
	b=b43gzNt2Mn1V6DTfF9DEfG85uAHtOmex/Ab3r9fCfnNYfgYqah5AfzxWCx8kFoq8kqXb
	 Mnn5NvGZtT0gCHlNy/jkPp8A/cjsvn5Qkx2fTiMJ40mhRKWyMjwyVZp1/7M2CQkm+GruN
	 bvmECy7WWHHQYoP4ayQAyvYvg8DJ2MRuju/twk5Jpurtmtws1ztzXFIwUHqpjhjWditT8
	 IjZJGB8+//zrqcHmU/lbTqrtUSJX2jdkzcMZnf6SZE7b60VVucLs0To9Px6lzfoo/IXZ3
	 QBn2PApiTB8uHWlY1obdKitoPjGHMLKskXzw3rLWWsnJ4TLHK0xUN7oku3hdB+6Bv0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GnDUD/c2";
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C934D606A33B
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C934D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnDUD/c2
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cded3aee68bso1120466a12.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491358; x=1797096158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cf0EggvPvuas3MhDk7ychANpYolebQ16TLXEe7u0cR8=;
        b=GnDUD/c20l3Jr1ozxyuCjb8Z8aMWqSI0xzx3DxUGlFohHoPRTw7XVVZaJQ6+gS4NL1
         7pbj2G6a9nZ0t52GYpocqAyo2rA27vcu0raP+dpmZyrLXyABzERjl+CZE8BMPUAvJe+I
         r319TFnwGbksFZl9s+e8T94OMhw01DM77Mho6I5zsOE1jaMJqJ4+B5wkFMtcZL/5b+6g
         iNAYYWGvn25rE2ODyxb8z5U+HmZ+yE17kHXn+7Gmq10wgPDpWJV1ayer1riZ8CJq6gNg
         6paF611pM1dgzBWIHu5CECTchuvk/dUnP+MgKz3vn1C4GQsHF6UEPRJQCoI/mJekHHVN
         B+0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491358; x=1797096158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cf0EggvPvuas3MhDk7ychANpYolebQ16TLXEe7u0cR8=;
        b=FePxi6xEPTUMYw5wF7XliIzxByuVPMJxraaeQLnIFazFdzawYWoBiypqhqql0EITET
         JIoVcUZc6mO7iiX+/dLXSLuXmrBltlomkJnBhHSpoi/+BBQsM+p/QvvbGJpofLhB68Ck
         uC59+12r+Ci1bLd8yNTfI7mEp9HtgLMU/3CWEdCarnbHZsKndtkpArZmD+IJtARImZJr
         zq8bJhHzhySGiWIgBw9Qyt4ICiP6AZKpBCfgvZSpurxeWFDEe4JPPe2N7DYExfhIpy3J
         t1QWI0IozBPdAtyk34zP6lE79SSdoNwPbvW+ntdIFeDp7y/Qdg3Z+isTXJZk27NctPkZ
         08Tg==
X-Gm-Message-State: AB4q+uFzxrEMg6uUY+9Liap09UviobA2T+ncJL3MR4NOUlUe5CDb6ubp
	9hrHAV0utNthVCytt2ZIMGRH+sdpzWPrH2UVjvEpnN/UUruz0dJRMIDY
X-Gm-Gg: AZFdTZfaGASVZbNpZ7gp36QlIcmg6d7adrVUeuqWN+Sb7x8dg6n4Wyj9/v4J0biMPDU
	4AjsGYZzj1pxhU5uFpFmb+PqOkad7OMs8LA0rOpCU12XuxBUayirIfhTJelEf2X9fBFb8xuXOLi
	gaQpnOJ0dd+xFMfCBstYzY7AoWxKkqSnGAxpEgSYCT9gquwypMZ6FpLUjaBnqXEhpKuiNw0kucw
	/ImLqGl1+yGvQ9re9SZlXCXgTofw7F6Tj0JhVGBf8hVJqXGn+3PMgjG4P6ENteQV/5vH0/8I35w
	83VvB/vkBnkxKEWxFyXyolGEP54R0uX4mwzxC831xc+xLMmJcl65i8sOFMrmsfLDxmjfqgyoO86
	Pd0x9PhRACpgD71picEH+xooxRpxHDHnFsiiEUwjp9o3uy3R+F02s4JBFaJvUivlXCx+LM4B9T3
	4GCKxIE3rLdk6jFREbbYnepjhUswKs9YynWyrdGoCGDVbjRu57RjQD5jo3hevZnok0E0zX01QI8
	DHbQ69pFkSmgcryn143K0WccZhJZjrvD2aUxjR5bQtgvNdrUviG0wQQzdaRbK7yat0DKyDSNCM6
	XDdO+GJ01azjPA0cu7lB+eFjmLCG9P3L1ZkilJs2QAtmA0QKvBkGYdhl6trzi91V+BDwCqRyQ3D
	KyyKSYyfz7Hhu98m4ge6X7lEI3Nx5JHVVglteTUefDlGf
X-Received: by 2002:a17:90b:53ce:b0:3ac:b6eb:e0de with SMTP id 98e67ed59e1d1-3b5e05490a2mr3716826a91.4.1796491358097;
        Sat, 05 Dec 2026 09:22:38 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:37 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 04/13] net: ethernet: mtk_eth_soc: complete PDMA TX on the right MAC
Date: Sun,  6 Dec 2026 01:21:43 +0800
Message-ID: <20261205172152.3142989-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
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

Prepare for RT3883, which has two MACs. mtk_poll_tx_pdma() completes
every skb on MAC 0, which is only right on MT7628, as it has a single
MAC.

Use the MAC id stored in the TX buffer, as the QDMA path does.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index a52f6a57ee..4099d7c426 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2541,7 +2541,8 @@ static int mtk_poll_tx_pdma(struct mtk_eth *eth, int budget,
 
 		if (tx_buf->data != (void *)MTK_DMA_DUMMY_DESC) {
 			if (tx_buf->type == MTK_TYPE_SKB)
-				mtk_poll_tx_done(eth, state, 0, tx_buf->data);
+				mtk_poll_tx_done(eth, state, tx_buf->mac_id,
+						 tx_buf->data);
 			budget--;
 		}
 		mtk_tx_unmap(eth, tx_buf, &bq, true);
-- 
2.53.0

