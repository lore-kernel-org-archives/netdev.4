Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735553;
	b=NTJAUnTJvUTu/tDejrWSPzE+HD4gUTX+48mkdg4xj2jsYMhIrHu8xG39B1qt2kz/eMdU
	 h8i6nkQ7AhLoDT3B9hxsNHrGQQfgJGhFHc2i5O2yHpnsrDS7eN1bFmGPxQPBthHhDQZmq
	 njIzLeD8RhvLduISqE7ExbSM5N24XzMTKaxk63JliN6oiWZYDEK7Sessmu5xceRiXk6Am
	 6OulWrmNQIF8M87kMMyHs5KCHNLTxncIyUo4oc+x/3eRcGb1N/3Z0c3YSZpashLcbpyuE
	 1ByKJVpTvOUJthNuGa6/1TsoFrtdtydsNdPkTANNS5O6LP6UyN8itbYbkPtKvRSfIqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=W9KX6i9ttv06fGMeKV+gNwF449aFqqN0NGcTLw8bu54=;
	b=whjlzJdypQBIvzs1/9JIpaQoGGZQ90I/sPEMfcgGqWHEP9+orU8laU5nZfmkkj1vEdZ7
	 ZodVmTylbqzpQ05uZ3QPdY0zZoPXKRSuhVfkVH+9e020x/71v7lnxeXVsXh/Rpb1416U0
	 MqUpPOGQ6MDpUndWTn+/4lqP7XjqIpwieg/ScKU6AjHBumyzMHr6fsUA/ejprjIBULEgJ
	 Y8ro4Y2vY6OoJay1qcFOz1UZg4peDqcvJl34HkH9YcQPjSzNGmSa8cSfhP25X9zhJFPn4
	 yQEVNMzRAld7HeI9v/IXwTJqVELs1jFjBnibxOhNMwYGoI5jOVqm5GY7Vw6B/dy21sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3Tfrz7Q;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41BC606A335
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B41BC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3Tfrz7Q
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-864d8135184so1917419a34.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735552; x=1798340352; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W9KX6i9ttv06fGMeKV+gNwF449aFqqN0NGcTLw8bu54=;
        b=m3Tfrz7QL4JzWYyl+FkX9LTiGL2D1l8rkdMa9Zg95NrqckLJZIJ+kDAXRn2TmySskO
         pzYlazcBc2InKFEudNTJ7AqFoGT+Yt82T+lgZ7RrzSA7iCj3Qlkb0+mrxuYzbEXnPqj+
         2rkk20sxaVTrRVx3yv4MaBzpQb2RlcV0fxK8eYmhbCm+gHhxeNHIha2sgzWp8753DVLD
         W8gSG3mrTNkUgvd2NhbZEGWBRoEN9DM+qfyeZ3II+U9jDv1ICoPoTAESHo5rk/Nffs97
         ueLJuP0OvgsrTxSU/j2njUsKy1u2Oq1OmQ120nvHXg+mzyL0kho57liOeQ5Q8hEa8iFH
         imjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735552; x=1798340352;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W9KX6i9ttv06fGMeKV+gNwF449aFqqN0NGcTLw8bu54=;
        b=kOry2GhwVUChcUlbzB7QJaF5c1yN1Ee8tiLYYrPBChKSVz9GRrBCLpTKV1cqQyHo98
         5r+LlcOXZ3aG/ncVqaEnqaM4Kcrxf8cmRwxaNdHaZHU/b7TytaHFpCA62pWCMkFH3nAe
         9q/mWClFhhfCpbL0bHMb+vXTGTXulIwWrlMhQDy/ARVMbOXILddGgBGU3NMT/hwcY1y/
         xEASn01khLmqQTzFn5cK6iB+s680g7g8r7U6aIRRLhEbg6DgrqX16o2bqGNmR1G6kcgZ
         M8l0T83hHHPw038gGfHYxQDSaxsw/PCtDeWGB6B8AuJdJYQJV3gS6e5W8Fg0jvoHppvH
         9udw==
X-Gm-Message-State: AB4q+uEnlrl8AqMTWqCy/8tl8RDSYoWm8uYTPzfxj8LG1TqHb0GjQtJB
	2YDzc0O0AuPsZRf68nSLDv7YkFqqpA45D+tWLrr6mN3zpjj7vBaHIWS1
X-Gm-Gg: AZFdTZf74Q95FdAbpdG4us79hm9xi88BVM5mHIyFlsElz8zQFDHFXo3myhgk6x3ZbHQ
	kgwQ1cLADmKeF3SUYdHj2aHR8d5dGNrZB+fCuHLU3Q5oGZTpZYtFSEXEIkWTP564Gj/QPILpHYl
	b8PMYsSzHijIYsgWA56yXk7jweInbxSBlc8WHSegkyOtrV1USeCzjMQNJMKr185kHfm51eKpVcp
	uv8S5vp7VTiILBeHpKVm0MnhL6qmUIr4IAxTJ6Ib/uiQvFY7/DQTuA1bYSa0RiHMDqLrkH2JBnY
	TpAwWS9ONFnVP1H/MzyMBZIMCh9EHBxsGoekzVHdw4Nv/y2jpQNNL4jvEpiNnR6XdrCh5HyiKLZ
	dNTDbK2y+nfJat2RGTjV9gGVlAffJUR/idCEWMG6CgovYzfshvUuzxN42S4wHzhaY0EcLbxgMRn
	4q5ESls+CAOT/iKD+379JUAEFqW6NfYIi2Q3DmWKlYV72+H606t+xw8qj61v3JCNU7pBvvt5pDM
	F6owL5vllQKmiJd6iMDofuNOE6gKpxk52pHofR4PAdgAe6Dqgf6OpodFFhFO374k1LP2D13/88M
	PvaXvGXWR4ITMlPwEWRyj1SWHFn3ahxOm7+rXOZA6w9roh1lE1BPOhr2TIlPkrccArKS4V2glZ9
	gJGvCI6tBVtZgRhXpP3mJDGSRTVC7BvYfz4GsQTWrrBTdgiM2Dz8mvXLKS/gIf4c9XTGBgLCVcK
	El/Ek4PUmFgfZCoVhNOE9XU/SRtM/oRE4oq3diCBwZ2IyWD/68YV75fXtrI2Hwl6xvLPDxxx39X
	WwCNhTp8ANADC5i/ovnWav0
X-Received: by 2002:a05:6820:83d6:10b0:723:bc03:53f7 with SMTP id 006d021491bc7-72ec9f8e055mr1508610eaf.67.1797735551691;
        Sat, 19 Dec 2026 18:59:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:58:58 -0700
Subject: [PATCH net-next v7 3/7] net: stmmac: dwmac-sun8i: align EMAC_RX_MD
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
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-3-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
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
index 91188b72d71f..bb20caa8ed17 100644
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

