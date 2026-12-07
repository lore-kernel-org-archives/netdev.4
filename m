Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796614755;
	b=IvtWi1/MZgI2lN9RxKDThj11SYEsCA9xSeMzCDBFW5qrIgymVbo7SyODM4GwPNAk0KeF
	 D+Vk67S/oqF6l+6rNS6YXEw95Ue5nVsGyOFKq5lRWqOgKK9YamWPNPalyoHjB1xHyY/c/
	 X0yKduvL+gKZO9TAjeuPaDCyrZiCLunhqmhPPjT2Qz9sg+/w22SbrnbqM5TJjOjTZzVi2
	 Ag5oql9VlpEDv8sps1Fv+neeAvLUdX2DxcN/cmXxXbXeZM4NvHR1yScmCbFt4qNTXKI0+
	 0w+j53pmiVLTDb2DtdkEGoUJH0JDAHkuOc4e3uF7GYalXaVueJ/VVnGpDnv/jyDldyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=PjPvCLcq1KSbtUMdSequolSdXcZ70ie1uBnZpz17BnU=;
	b=av+xqTZ//LZ0RMJiSvXAWTXOS7f81A4+/W4SbasEtOWrRFc7HCTrQNyP6A7oJbZpDJQ8
	 1frVvLcuEusFmLmeqE2QxsJQO2z2N5z+Tv+9pyXUm72RUQceT+XqwKaozeUaR31HgtnL0
	 G7lE9enEeMIIhhqCjncfQzZ+4dh8aJntzb06cllJDzNiREOM+lvMjDp+zAhD6Kd6Q0Tre
	 3SCD8fdxv0cjPMljqI2afscvo8WRv62/OvnADqwhgBser0DU6Nj77TZoIhB4I2FLsLPHq
	 fB7wMSb4RIVC4P9C5teT68TQKtyn5WOMeNcLhuE3gC1AyobjxNBPTbC+TTi6M64YnmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXcl4IaX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C937F606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C937F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXcl4IaX
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-475920b9ca2so868860fac.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 19:39:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796614754; cv=none;
        d=google.com; s=arc-20260327;
        b=SIoG/rBXJRigANeTxCySWG+wHzGdJXiVGRNdRsP4dxyQh/w/EU32qSt1QC+2r+YPAr
         TmM3egTLl/ZAEmh8CLp6HFgFB0ShxlXtJ6heib7jkJ7rxADngNRpTQzLO5xwA7+TJ8Z8
         JG8MgFLu2Vfu6qxDv6S6MufLlzBeklYuifTQ0pt6izkHDR8JN/Y4XfqlFcEHJ3Yo7N/p
         R7sJJe/iO31ybp3q79yVmPeHtziDtK9tqBGoliJqnF3KgAg9SmaoJ6ipXW3rTWXxoICs
         Cdz+6fwMooF9hI2zfRFb0h0TrBNSeaNhMe7xGDvBBVUvVbU3lEgjbRq0EwNSwquOOqbT
         Hsgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PjPvCLcq1KSbtUMdSequolSdXcZ70ie1uBnZpz17BnU=;
        fh=+NMXrvZL+YNeri9vCIRyOLjyDQTRiOezuorBZQAIaD8=;
        b=oXisXIlBwa8dQ36mR1NFkjSf8X3G+WO0fYYgXVcxTFeLLSsOTKAQShmB/2AUR1zCw3
         BEi6FXg40FF6E/InjZyRJzJwm7UL1UI1ErPyhZdoh1d9TPZxM6f5HaQ3U2CfIg05L/ox
         iMtpwVWedi6sj4MSfqZGn/D/2QzFTfUt/xRJPGEzhHZWvqqAzXSVAHPpamCElxkiTgTt
         iYEEBLpbA9K8TjIKeCXpsstvpRcpNMJUoyTbV5bB74h+Xg2Sd3EijxXiwIrx8kgNH68w
         t3cv4S81LJIoPXtYymniUvrkJZlGQUomGHWFrk/bO2khFCjOSAw0nBfNWd6Z2xcpfDT1
         VrKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796614754; x=1797219554; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PjPvCLcq1KSbtUMdSequolSdXcZ70ie1uBnZpz17BnU=;
        b=OXcl4IaXXpN0ANgrUAeIMId5mW+ytVmXt8UfHy96S1X2riezfbS0qvvOapDGjPycmW
         SmmFMk7Zj84NozzprU6GwSQX4wWLfCGC9IT+8W/8AiPYkU7w0Ya2QtNmDD50e+3ZK0TO
         gtb0oJxgVnHrNIbm1q1/Z6HTAu7M7ERudXdZM4WmKB3bMEIvmJzWGw6ORpOJHdxTNFvT
         7+h69K1mKXhtAqZFjGUvtKu0XAexcKzw6uQRH4b7kTsaO7GVbqVQEeGlJKTaTNSAXiv3
         yN327MFmjV3y1L4yo5F/uwDpnma2Z7YduLUJU68gWcsXk0b0WutBPFSb3Hj/4Gx3UOSH
         uVrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614754; x=1797219554;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PjPvCLcq1KSbtUMdSequolSdXcZ70ie1uBnZpz17BnU=;
        b=lTLC7aNWUWuRKs/5TsYqAV7mW+yPMyzr4rtkTYXIrvdAWYD7s2G5L51vm11VTCVQrb
         z2ktcyz+vQ8EekssQmuOCEJd9roe1ygrj6NDGz6g207SK63vZbhc+anTvPM7g6QFxIjW
         vUtn7nLfiJjSUz6H74nn5SBC9SUA/uxigxr7WdRRl7wVPX85KZDHz4jBxnOxEiY+Q9Ej
         fAVxg9IYLghA42yAxnz3A8eM7H83vnSJtur6mjvEJAk1ZQPMsappjPut/oQFMcF1YPt7
         WV/optKtOpIwwG9dq3xrkoEE6mUdzWlX6A5yvq3RxYzJ0OKYAjbfV6f2hCJdFZ0tSThb
         zFpg==
X-Forwarded-Encrypted: i=1; AL+hErGwvhqdVQM8RFu816rFzqSsESaZ7UUeVBda9S7NwOj7DyiQgnAIQyMbG7HYcWsMvSl6I2CgEus=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+f+NfJg2S6M5NUhRWe2dkZunV3yLXN88K8ZfOqEssgLL1X58S
	gOt4ymgoivlRo2OPHjJUzw/uvHIYScRg64Zo4ZWXVvAkeFz+GW1JX1MdXQZF2uBYJho0teHVd1f
	9aoJ4wQOdaFG51BvJkU2XmlBlOWw0RNXV21y0
X-Gm-Gg: AZFdTZfKb0QOygxlrwR3h8oDXaTRikuh/uZSKOSCEECbupGRJfqawW0Gyd3ZLUvRhaG
	5oSZdmJzMFdI1T2+AZhuWbhydv0Epz5iWBOn0rOgshfookUosZiKUKJwRqi/RJDruZBM2bVYCBa
	qEjEKbguMdirADTVnoUYcbjAMHLhY7FMJihWL8rdtqZdM5oMKCJFc2MCnlQAWBUIQI+oZ5vyEZC
	gPn93LiYMJvJmNKk904esuiWx8vYWJLKHoiQa0u0CBeYe9PJyjbIqLPooTvyU8K8ppD3qLZfuQb
	wJIEbrqDfl0gVuaTiD0bRFbbOC8+LlvwlaXLHq6X/bBqAriSvXkY/E+fGZ/v++YqqbK6mmAiQdq
	L2hxbR417UK+RVrbMtZ/nkY7JcANW7U+h7KANfrdmrVV2gm9oRM1nYLPT3rlbc0rCQoq4xywM9t
	wx3SOjHMN98/O76RyWPmlNwjh2ub8=
X-Received: by 2002:a05:6870:e08c:b0:4bb:17cd:b97f with SMTP id
 586e51a60fabf-4e3d680c766mr7385398fac.25.1796614753776; Sun, 06 Dec 2026
 19:39:13 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hashem Amireh <hoamireh@gmail.com>
Date: Sun, 6 Dec 2026 22:39:03 -0500
X-Gm-Features: Aa3M54rEYBIisQyrenBFVe1fieprUbVHkn5ln8g7P_mbCuO_B9vaKvncoXDvgfg
Message-ID: <CANSCMJ1bvxY2vSBY7uR2LxnwdYDyPfF95fx-kAj-Tbb5c0ZpzA@mail.gmail.com>
Subject: acx00: AC300 100BASE-TX link unreliable with one link partner,
 sensitive to cable and tuning values
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, 
	hashem.linux.contrib.certainty482@passmail.com
Content-Type: text/plain; charset="UTF-8"

Hi James,

Thanks for the AC200/AC300 EPHY driver. I'm running it (v7.4-rc5,
with your H616 PWM v12 series for the AC300 clock) on a BliKVM v4:
H616 with the co-packaged AC300 on EMAC1, SID EPHY config 0x0506
(AC300, calibration code 6, no low-calibration tuning).

With one link partner, a T-Mobile TMO-G4AR gateway (connected
directly), the 100BASE-TX link often comes up after autonegotiation
and drops again 0.6-0.9 s later, over and over. No frames pass during
a failed link-up, and the error counters stay at 0. 10BASE-T is fine.
However, when connected via a TP-Link TL-SG105 switch, everything
works.

I counted, per setting, the share of link-ups that held, over 10
autonegotiation restarts, with the other registers at their reset
values unless listed. "Long" is the original cable to the gateway;
"short" is a short, thin patch cable, which is also the one the
switch runs used:

- Driver values (auto MDI/MDI-X, page 8 reg 0x18 = 0x00bc,
  page 6 reg 0x14 = 0x708b): long never settled (*), short never
  held, switch 1.00.
- Reset values, MDI-X: long and short never held, switch 1.00.
- Reset values, MDI: long 0.91 and 1.00 (two runs), short 0.03,
  switch 1.00.
- MDI + page 8 reg 0x18 = 0x00bc: long never settled (*),
  switch 1.00.
- MDI + page 6 reg 0x14 = 0x708b: long 0.20, short 0.02,
  switch 1.00.
- Driver values but MDI and page 8 reg 0x18 = 0x0007: long 0.25 and
  0.57 (two runs), short 0.03, switch 1.00.
- The same plus page 6 reg 0x14 = 0x7088: long 0.92 and 1.00 (two
  runs), short 0.05, switch 1.00.

(*) From earlier 10 s watches, before I counted restarts.

On page 6 reg 0x14 it's bit 1 that matters: on the long cable 0x7089
held 0.86 and 0x708a 0.30.

So with this gateway the link is marginal: MDI-X never works, the
driver's 0x00bc and 0x708b make it worse, and on the long cable the
reset values in MDI make it reliable. But on the short, thin cable
nothing helps, while the switch works on that same cable with every
setting.

The gateway itself looks fine. An Intel I219-V (e1000e) on the same
short cable to the gateway held 10/10 link-ups advertising only
100baseT/Full, in each of auto, forced MDI and forced MDI-X, with no
failed link-ups, no errors and no ping loss (and 10/10 at
1000BASE-T). So the AC300 seems to be the weaker end, though I only
have the one board and don't know the gateway's PHY.

A few questions:

1. Do you know of AC300 receive-side sensitivity (the page 6 reg
   0x13/0x14 equalizer values, page 8 reg 0x18) to the cable or the
   link partner? Where do 0x00bc and 0x708b come from, and do you
   know what they buy on the AC300?
2. Have you seen MDI-X trouble on your boards?
3. The driver currently always sets auto MDI/MDI-X and ignores
   phydev->mdix_ctrl. Would you take a patch for net-next that
   supports the ethtool MDI/MDI-X setting, so that a user with a picky
   partner can force MDI? A device-tree property would be the
   alternative; I carry x-powers,force-mdi and
   x-powers,keep-afe-control locally for now.

I have the register dumps, logs and test scripts if they would help,
and I'm happy to test patches.

Thanks,
Hashem Amireh
