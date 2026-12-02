Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192766;
	b=P+Hzl8qgsh2eD815YyTXYUJMVDcKNqSqJvvGNg+uZh4ldr0ckp84uPnwSjWLvtdI6CjQ
	 4FxCyC4YzyFwdJYqWered+S+o5S1f//kNuwbeTq0nqFuWd03DneWN0RH6yvWU4lLdYjil
	 O5pzzQrJVdS6mc2OtylJrfJoZanwqWPbAFz9WVHpn31elAxnamda4yBU/GF85dcj3sHMi
	 0Hv3tCsdqk0MFBH4+qwNfnfD3FelcxCE/WU8DviS/C/pWaJQW3R7VuH7b/0K19/9+FMOe
	 U6rvvivATOLwPitw4pz+9O/lN+mlq+4320vjHe6DI3+jomxfgF3sBaZ8GKZbfeDd0sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=BQAQv9xoXL3i2badA2pK98nw1/tb8msGhkgknH4BVbI=;
	b=oi6anev8SpuaRSupL0konLOxhytQA2axmPbUDzGxXYH0eA2wH5PBPfbYkTyDjf7oaLtn
	 z1muuv9jF3+NbThJ1spq6bbX5xIL0+cgi4mRoiMs6IPUNvdIBp4/WG0xb7p8IpHo806uR
	 VfEaKYhO2+WoK4LKyydhcNGH8m2spUrIi0WU5yl98cy+q7kAWjbqjO+MXqnd8PtXwhi3W
	 bI+nUxPWTA3nK/z09tlfmBBSLNdMEb47KeLsbZVVxPnb5Uk3QPqnl9G+cBxxodTakI7CI
	 VBzplMIO4DxmqFfRRopuQajsDxny/qpMtfkRloz/YcK7dCw2pX+d+u1P1igEUqUPoGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRlC9cV5;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F0A606A33B
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 06:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F0A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRlC9cV5
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-702fd86d674so8580687eaf.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 22:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192765; x=1796797565; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BQAQv9xoXL3i2badA2pK98nw1/tb8msGhkgknH4BVbI=;
        b=ZRlC9cV5tZWBs/gDrc54OpShANWHs4K6x5O1GOl/e1d6u6W3NvQAzGnUZi/jLj+7UM
         6fmLjZ1SofEOKyt+5n8s9L+oDUxcgZT3AjQPvcS9ZyCRevVdtiMibsyl3dE3pTQKd4Hy
         y7gxwoE7fvNrPG2tkdRb/NKLGSXOe8BaSAyt8zSlAhqdFjM7xVV4SJcqOglYiNhs0dxO
         0iicUWJBsT9roE8+P4ih5i+F9f30Q29iHGwfSPq80T0ROg0pGzTX4v1Z5yKMzNU3v/SZ
         C1oTSMyU5Bn3L8cxnmnxZbX5RSqswOW9hWwW7/cgqhQR2x80phhQrz0xYVRKr+TXZLgo
         GZKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192765; x=1796797565;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BQAQv9xoXL3i2badA2pK98nw1/tb8msGhkgknH4BVbI=;
        b=2L9wh9XeIRxoYfNlDgPg2bnbvwX4l5cklRUdlOv7ah353MRYVjUaacR+jXcTgT5ve4
         3sgp5PGw9OCfirEXO06g9ybggCMiyZQ0c+/1yXUeKXVsTHfiygFvTOhS2Ec4DImcUThH
         2u8FS91Kj7JGT28prt3daYs89SkcQP00nm/aUugVdeTzazKjW0VM3mb9JnQYs4YIAU+z
         VQpLnzEs/V3hUuPD1e9aIXvh20WRlnt7Sj3ZQWfHX9TmPthXI+3yCsxowDS1nGlAmr7P
         NVI6gYvPt1NTULoi1VjIsXwdeSS7F+l7Bhyb0jC/HmZoouGHgNdsaJ2n9lkQMHou41fI
         VlVw==
X-Gm-Message-State: APuU4Z/AJf91t5etEME4oQhOLjw90Y1D68Nkl4KpBX9V44f9Fa/3IXL2
	2SB2LAVc6dn9ReDrL/ygyDmb/RCAbVZvQp0CCQrtrYejDwAj2xtU2VOXFj21T3mO
X-Gm-Gg: AZFdTZfrTwCQK8iYYFYEda4BccPrKj38s4MpA/h/GiRwdjAKqyUBQvMB24o0fJr5Dh0
	r4IUdTefdJlQR8Yck+ncr8ym9zJW4j1L4478/Y78Z12V5Zi7lM+a3dwPnW1pgPcMMGO6S8Dq0Bb
	Ezc6SiFDExgjAiiIhTsgHFBevBOLO0YhSFGgUTd8+8b1ZZCOHwJKldV+QX4kLIdI3W4QsO+DGjP
	MSRkIXW0q3242UD0yfiSpD5qFBF1QLBiC0bXI9eHUC6C8zYV1mqU0a+21xPQqAfh5e4Oth/0eJt
	SurZ8tfOwNH02aKQNzKVY1lCJiOWHejDM4emwfhOwuPCypABWMWyei9x559+cr8SwB7qNL2EpxR
	9nC6bd0ntA+nQ5cLDzkDEFo8K1ki9ZB5LlaPE7+mkTQOIxdkMqal6pG0Hf7aIniLwgbw6kE8WYg
	2+e6WJ+Q4cgFmLp1D/mehHFZUowSyGOVGXp4i/c9FQdOjhnP6TTx7a70Mq4Q6kx3QpxHbdxWWoA
	MCx5kF5DkTHpDc44Lg+hp+qt2r3xIcRgghgy2ATnts+uDSAWfOYB1BDjqHveITu9b1O8nmoJiBF
	LunIB4qmyZmjX3Dnh12o4atNLE+WrLXs5dFQ3OrHtObjdlfzy7dKQJj/VSzr3Ow+DzX2WkWNu+m
	F0vsQ4AZ2dzi0nOGhBNEquyvQ3Wq9M9OAqvl9EynhIcJccJaJIY5XayrbjsnpQY8wid3R/pP9vk
	t9DuJlhVdb4EH1nwV1HrisqHQKmjw8V+fNH2Va1nF7IL61nqQ+B17eoA==
X-Received: by 2002:a05:6820:1391:b0:71b:7e03:9d32 with SMTP id 006d021491bc7-71b7e03a160mr19502447eaf.90.1796192765317;
        Tue, 01 Dec 2026 22:26:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d766sm33499846fac.2.2026.12.01.22.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:26:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 23:25:43 -0700
Subject: [PATCH net-next v3 2/4] net: stmmac: dwmac-sun8i: align EMAC_RX_MD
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
Message-Id: <20261201-submit-sun8i-rxall-v1-v3-2-01aa6280e6ae@gmail.com>
References: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
In-Reply-To: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>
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
index a7e4fca50141..8377dc798537 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -197,7 +197,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 #define EMAC_FRM_FLT_MULTICAST          BIT(16)
 
 /* Used in RX_CTL1*/
-#define EMAC_RX_MD              BIT(1)
+#define EMAC_RX_MD		BIT(1)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0

-- 
2.53.0

