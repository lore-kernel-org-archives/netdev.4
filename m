Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670841;
	b=Datq62qjuy9ZRzH/WTrycEhuEwldFmFA/rVqHkaTsYgGRJrfVX4n9IE96q31WfBMkSYV
	 K1Aul9sYuB/Suk/t3o8sxk4Xo3mG9Q6uYHpZvNU/yqPz8Mu9cBGz8py7Kazs84fh1UHCe
	 dQ8kQoIgZDEQYVUmYUCpwJ/y5mZQwW7quWbzoRZK7h1CvKg7sFrekKaRQ9UrZa4p0rw0I
	 I0MNt+zVbpncEFanNcuK+Oi/wwmPlLlZ/l+2zyDLQAyEaZQ5INKML69RMP7xiFs4RGjuO
	 nsmtXm2AqpwSHonsVYWASfwkBrZuAK1Easc2WcIMZMpyXmqi9hMenTWw/a0xrdzvDfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=hCgYj9xKDdD38k8H7dk1dHafZhOGYpPwPKtuVprXffw=;
	b=juauzIwL+WAJ0s6FVY1eLcM07k1GbJJLY8L1aqv6Ii2jBb1QfIeEnPfaU3fnkfwB9v+I
	 8Kbh/jT3JhWo0F6M9azBL29iNAJ2nPNjsbVnAtvs3VKJwGQN1dq+UWPmD9SczRjvt7N1w
	 sHZTMFyXCQAO2DjKFSxkeH3zR6NbwCgSEg4lnSx6qx8PhpDJHXr6KCMPNRcCJdr9HTw+m
	 M8pr97wDwhZbdhMcyfU7JVbjOqqxXgp4ZgAuN61FGbLmNS37QICgfVdGUlsb/bykZpHNG
	 gmwSBexNYZ4sswUGwP16Qx1JlNe9EFAgB1KtDnJ/y9Nl+VJLTaE3c+gnSbozbilD6ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MrLGMuxH;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9880606A338
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9880606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MrLGMuxH
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4b5138f0991so78751fac.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670840; x=1797275640; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hCgYj9xKDdD38k8H7dk1dHafZhOGYpPwPKtuVprXffw=;
        b=MrLGMuxH9QDtKz3xYO5g/GY2RW6yVBVfjcHSdjzOhaC3FOSKHhyiPFH3loBeH/1hjy
         LzeaJXrDRuyFPHWrdUV77+1FYggdNEAf3B/iEM0dJGbkTCfSNgis99F1rhQpph1ccmhB
         vjnPgcbN+sNoEoa+p3r2wuVVNacv0d1HUq8+mfjtQKpfXjLIH+eU8bp65cKT6tAPSBVh
         /158I2bca0rydzNyQXgZOGDs/w2+ftMrPnKM9tf72oj+nNvg0JQIao+OJ1FN4k0d5v8G
         SBf/Kjn++rBR0CiCNFIS7C8zz5MVTe7/ZgvOJ/Vk0PTExczrC9O/R/mQ/V6Z+N9iNlxf
         Lo0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670840; x=1797275640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hCgYj9xKDdD38k8H7dk1dHafZhOGYpPwPKtuVprXffw=;
        b=paLPeqdxfG/PqMb0ACh7kVUnopLRSCza6FdQGrJALD5La3ahnWOEo/3yCVdyY16FVQ
         4Cgb+3KOFfWKA87ZfVPpBbBiXUyXmSw02wQQqs5O4ggmrlcEpiar1lOxBYslzTk2lhYV
         qBiLpUBF5aS4pHzhWgNg6uKhVrDIjCDG3D6N/aa3nNHt3XgB+vgEL4YFIZDk4WglaJjO
         TwmzoUf4PBru2lucEQ3nUbKdTNGrOJAPqgPR8bfnjJFS3w/ax67Oanaqu3ifUNUMGM+3
         d5UlZ6cJqShxlhPk+eu11rnd1j8eD+N1SxYUT4mGdo7XYhTBmazbBz/l9jdiMn0hEP+8
         D8rg==
X-Gm-Message-State: APuU4Z8ZKRKfMUrQmcokk9g+HFf/qfsZFyomt7zX1wSAabcZm+Lqi0WB
	UkPcKHYt+UTLSG6u1PGbKASNBjGs4h3hEIb8PzXY1cYgOHxTXJnWaIY3
X-Gm-Gg: AZFdTZeA54AnqB6xi/dptc21wNfys4/UwZQBS2pxYlgz/LvbDPxWOZg8ft9beAFmrrw
	GbnZCkwmdsjd5WGVTkes3riiP4b20+KhXTZRWQ/1qcem+1xg/K7AcsOWjPSZfS6+kTHklP23Rdz
	2BJbKSoHfO+MDJqxHqw7+uMMd37JBj0MYtxM54IE/Mv+SLVNwZzuQMrOXEl2NQE5m8UPnwEnxdW
	aRte3znexjKEm2t+r4LN/0WEnnlkFEk5oxS6A9It1xv7eis+e4/o1jnybwhDjRA1v7cZHowStj8
	V1PwZi34aKmAUL/qMyLcgaI756PKSIuVSknPpHUAHQgQE1pDcwpwm6KMTqWzA3jdxvv6fjcY7g5
	SNEWo91QIyE9DYGiJk1SJ5Iy7eH8kq/gTE50sw3dtA+c0JFB2Xd/Q7Wx9NLcyY5vK6fTQgMwzSI
	TAFjZX7P+X1wtJ3IYb1Tz3feVisZ+84wwREtbrQ8nCTrNIgxYzv2LejJ7ZawWZiL1fcrCrOiQfy
	3mHgU5rwbTv45jxwv8XghbQ104tQKm5Tu/p3jFJ1zRqtdg1sVQ8LAjxDPEcsjtUXBiru3QRQebw
	3nWUo/UQDrX8kF1/kczEmqcFPUZVJM8OTafxpaqmNVFT0qQTlokeTPzcYTICjAYjJMLPyKFEjSl
	vsSZkLQzjTblyZWUeh3tTLY5uH9Z62+8F1ilalaH/BCAVu61/+tqDszx93lnVeltUPo5w7u99a+
	pwtArY+NwhAQSFXVL/4KD+ylmuTERqBfvP8m0jvyArPIc+Q9QwRRPGjuc=
X-Received: by 2002:a05:6808:1a02:b0:567:ad23:2435 with SMTP id 5614622812f47-57f7aaeb632mr354426b6e.18.1796670839825;
        Mon, 07 Dec 2026 11:13:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm7791944b6e.10.2026.12.07.11.13.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:13:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 12:12:26 -0700
Subject: [PATCH net-next v5 2/6] net: stmmac: dwmac-sun8i: align EMAC_RX_MD
 with tabs
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-sun8i-rxall-v1-v5-2-218cf8d99913@gmail.com>
References: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
In-Reply-To: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Use tabs to align the receive mode bit with the receive error and
threshold definitions in the same register.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index aca604fc8354..f9c39c0f3bfb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -196,7 +196,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 #define EMAC_FRM_FLT_MULTICAST          BIT(16)
 
 /* Used in RX_CTL1*/
-#define EMAC_RX_MD              BIT(1)
+#define EMAC_RX_MD		BIT(1)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0

-- 
2.53.0

