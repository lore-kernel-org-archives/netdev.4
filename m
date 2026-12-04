Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351880;
	b=VIqNGErtFY2HoJ4JoWOw/4/Tk8QilmTZasZi/5ChPoH6Kp7CgG70lYjhlj/vZPInHsVn
	 j3w1WLL17RQJUcolnYGF1l88E5JbJ8ETwEFyfEh9v9MItMpNneRv91MKuiQUeu+uVG8ky
	 izaJMpxWfiGCuSRg6fo911E3rEy/j1uizURmuMTOElYNj2mF0ffFbXuROAhCXQ5E+hGTN
	 E/gxiEAkl7UG7Uq3HfsC3OcAlfbURzVNKFR3PZG6dqbgMSeEjEj/9dgNgfRFPjCY2x5Wa
	 I5zdEuG7dsAfwdNdPmnHiGo1n5er/+rPfxYNYzZ0pNNfi9WvqBO08xMD0AhMBskFVVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=BQAQv9xoXL3i2badA2pK98nw1/tb8msGhkgknH4BVbI=;
	b=LbLV3eMhd51fGEDbs9ILJ7ugOOI5L/7hrYjYhghzKhEwsiIx64MoUGRTRR4MvIe+kdUQ
	 W3PMykHZWpZSejYakx3xFlDGl1d3AzWu1AGs31qZYvyG3U8G7IeXEKkarPIDxiv6CK/QT
	 hggglDdw3vLbrKl7mVexNJEIZmqiAO6xUIZNhr5mlkFzcro8Engn147KakuKqIHhkQhTq
	 mFkEXnxW3gs28cj6FA+FvEy4D5QjMK30v5nsF2/RAip9hPcTgRBaMKVqM+mnFLtVuJlCg
	 2mDktfW1q5vgep2o+EDGTxYl2O+oh5CLU4UUJu9SY3aHxNa9CAt08Jtsi53DhRosZtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVWeYDsC;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD257606A683
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 02:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD257606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVWeYDsC
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-862aca1ed4dso210623a34.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 18:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351879; x=1796956679; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BQAQv9xoXL3i2badA2pK98nw1/tb8msGhkgknH4BVbI=;
        b=vVWeYDsC6V2AHKsVM5nZZ3WK5x6d/1FVhFRKkIpRRfe/ZMSjE8ZKxp8VzbLTGMZq+q
         GMxLMzrFgJqVohUxMOkq12TrNjL0GjTMtwjxDufsPblAWe6RbCWcnNVHOKttpEiuFYd9
         hQQ7d20pWIp/lt85IPxq5y0GDfogE6mTaf0+6LbwxTL9Ak9v18oQk5oyftGpFvR5rdsV
         wmdnP7kjuMZq/Pwf4Z/EAsSJoikgAzpmgbP1d4I700960udOH41sESI282wK4/0nWrC4
         PgwxkesbMSB7F4M2XLC2ig6CpNNWgiiwxq61KPKnR2btl6W8OzlpFFUpfQmFYWbTK3SW
         G52Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351879; x=1796956679;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BQAQv9xoXL3i2badA2pK98nw1/tb8msGhkgknH4BVbI=;
        b=DF2HTFKS4Wmb3HrTcsDrO1diiYkfaUD1SNHBw85/wPrBfXwZp3Mpmag9wL4Ju194j4
         wel6c1cBlp3G8bxmq25m5tjSwNcz1Vg+rVacPYTj0kV/6/gdfgBmNwGQenC/0PsWPMI5
         zgS6YhZpzjya6rY0OkejqH7WZYO2EPF/Y3emB9AWc7IuVEhJclOcywznOmVFBqLt5Ght
         XgSopiQScvubEHwEvyzOF4B5KUf9C/CnGrKn0hmXE+J90Et1gKnSS3CTsLqju4z3NfFz
         BF9TwF9fclRL0AD9hUWlIb/1S4rbVuPs5IQaqK5RvMj0h7oSCYRVKxGvtVKzgkcmEayT
         bcoQ==
X-Gm-Message-State: APuU4Z8tYKX2Tvv6lurGrzph1psoxn4r57cIV8Xj3PcOYSZmb7V5f+f8
	LxtCrMOVcZUphPv1A2wbtf3ul9P35w41cCv5avsbO1Xg8dJiOEU+sWuy
X-Gm-Gg: AZFdTZf80f4YDGn3ytmPw85wtfay+F5bzRIzCp0dd6VOObElwPAoOiRqSzX3cFYYwWv
	7weAoIMNarTudB6JLYZ3CLgM3CI+SjmzCP5G4b2Ta62r3iB9aEUw+/NMUU8/qM5aEELY4nIOscF
	EWlndvmTGaAGib5vf2r43rxDLxCrkTzxVStH47l9V1jxKS2ZctAIKzkB41fERE9XwR0XEJJ+qjb
	3EVPOiHkwIUs8w7ZEWM+cKr9/MUI15/ls1d/4cx1I3+MCiOVqZIP0thyWrQt/xZtzTyTk//Esiq
	+LVxU6L5uL5Y2Mgqqxz/p1fGoTry0GbxnjMW4HZDscp+blpYMabo/rWemxRSI1CC2NGYac3hPGf
	7RdHyArhudSSG5ff3wmx7/caM2lgxp2PjzBiqwhLJGNa0yJ3qBgZyUZ1hVOIWzzVm+kzDSnj7QF
	543HyA1TsAmL3lDdKC4vBgVz3emTsvYk7OjO8GFDSd/9Hsd7Ba2oUWt+uY8olQostJeXyr8aMyw
	Uzjm/cBEqkUhv0osMpEqqClgp7W9AgHPGTwMoecOT/6VLl3ZKLfea4hhvwWeS+oi4FI/UnPlsy0
	l6Ox/6Bpm/YTMFaZr2GksXLSiEWzKdcn+p13SvzLfnqKNye4t/RyfLavufj+dAXn80CxQvJcmOY
	VVnngSgZCyS57PufZJdhBh6MWC2ptmumyBmTA/IrUpwXxLk3Bk5HwHbM1CADBP4bpP163+jMs98
	bt4oigeIzyatkhAkJwj4ivBNM4MJgzNvJ951viW6+LOwkxoIUV1OMGxFo=
X-Received: by 2002:a05:6830:4388:b0:804:d4b0:a36 with SMTP id 46e09a7af769-863f89f1bfemr798901a34.27.1796351878624;
        Thu, 03 Dec 2026 18:37:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm876971a34.22.2026.12.03.18.37.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:37:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 03 Dec 2026 19:37:45 -0700
Subject: [PATCH net-next v4 2/5] net: stmmac: dwmac-sun8i: align EMAC_RX_MD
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
Message-Id: <20261203-submit-sun8i-rxall-v1-v4-2-af22aec6ae13@gmail.com>
References: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
In-Reply-To: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>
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

