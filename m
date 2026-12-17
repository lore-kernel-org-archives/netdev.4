Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466373;
	b=E5YmJeIVsn7npSojdLTYeoWBUA1kJ1UMCYixWRjKxem+2NRuAXMxlorhi8g2RJF86WOf
	 22i93VkaJDJkUBu9QyYFBmIY6zAVHOdaH4/sVka1Bj3URSyM3A4G5Ga0KfAO9U9Ql1Af8
	 +jHeR/u5/3sxKjjJW/DMNT88jV1+Tc2qAeUD0OVVbmlA6ACY5lHOEbc4Q9b3JBlfcBNDo
	 O1UE1ewuUDCRpioSCK5J5r/zvwBKURWdmKC+ff3dB6di+wCV+ZUvvKrrQtpQI4ojLPrVQ
	 hpFo57KMUaFqMgrk6H6Doyy4DcIt3t8i/XAycgRFoKCV0malhDREwtzqUVxAwc6dk0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ncTq2MK0nqsWCny8VQSQ9X9VceMxJked5XlJj9FBONc=;
	b=Dp1/VtRBrM4WTDgpnI0Gcy/UJ7aMjW5e5rT/eFhoarNo8pbadMpFUthNfmnFTuI12ym/
	 VHm7RmduxyUjpqdDyuuTs3RkUg/6ooGo8sUPecLkmqqPvJOABFNiKKw8BV17ul2jy/C5b
	 4k9mumbzu3Bvx/zubsmzurTamV0I5Op0LzaKDbH9x9nNN0pNexwqnEhIJfdTa7Yvrlb4L
	 tb6kz66S0z4loMMCnX3FnhmsXS5i2NQyTXIjxuf8Ttq/5RudB/HhJJN/v/rxif9EI7EwR
	 /stdTayrkY8yfMRABoE4zlkX37kCSr/RvDCVB4BQc9Y4i/YzVy7lnLCi2yIvNSS8Yjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=lQzE9iyT;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F19606A321
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F19606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=lQzE9iyT
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-502576c8b06so74735fac.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797466371; x=1798071171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ncTq2MK0nqsWCny8VQSQ9X9VceMxJked5XlJj9FBONc=;
        b=lQzE9iyTLtBG22UK7ztjzwxEO6nWfm38lCbIFAkbfib1+0NR++r6qCGD3FfFijg5hW
         ta1plVo8Gymh0rBmbktSRo9OM5KN9q21NWEnedQFXYXeL/ist3NI39gpc/N0vGXNPYep
         IP8t9+ri0WdrjTwsRnD2mULzCefT1AcdNDjCQUobNjO7BFkD8mvy2FoearaodhYDzk3t
         uioDmxTHCaYXY+gKsg0APnVwyZ0eypExDkMMiHSxYmfaKvdAk74N36aqn6ID18cswhM/
         L4igQ09bysB42efvEBXTyAGvO2y5ork00RT6HUwlUPWEwopA1k/eyH1dIjGnHLyxCr42
         Wy9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466371; x=1798071171;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncTq2MK0nqsWCny8VQSQ9X9VceMxJked5XlJj9FBONc=;
        b=cL+g8RZ6XX5QnIgO3cP1BU2lJRi5p4MwDIHSXcnccLflsHCIoqqtHA8huJkwhPkvP8
         8mGI6aFFGwFzysYEUy01591bWl0kE0iddT7mPZoGC4uEfkY5G0vb2FazxFePswfCWegl
         9IMGZBCEzRv6FaR9VCTNL/ZDqme65O9F2YgcCf4GqSIAK84om/qeXWOHr8RmbznxYhCW
         6RrE4iy4XSnYwfQlRaW0VcjmKRucUQPr/l8DBYEBWXjOGXnQBQUh0OITPviYrXpzIHFB
         bD73A5BWRtNDVZspbUJQLz+fIa2BVlJK7nNYo0IUGZYjZkuCEHfzxwjBR5ffRo1Cg2M2
         o5Rw==
X-Forwarded-Encrypted: i=1; AL+hErHx5rf5OBvA3pC48HTXtsZW2QvygtS+gkMNm2sUnH/u0GPPIc5YDYPgiQx7W0G0vhunDRDRyXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzsE6/hsMEoMrzlGPoK0WJ3EIX8T4J0L3X/um63XPd7760BRDp
	izeopaNCMx+l/0L3mrcfAaOVl1LNucZ0MUVxBleLi+YeaoXh/thm8Cjcz0lxQXndEcA=
X-Gm-Gg: AZFdTZd4SL6ZikRYTUJAEZm4ft9Z/w1BkxdkFv0DvEqjkEjPm+yhu04YSvRCFLkOK3U
	7LPfpbum/Coe4JpqZsAUknl/Id5f3lJuBQt0auLRdpj2uvb+carpZgF0q7f6+2JyyI48OeDwIPJ
	txSKiw8ZVd131AvkB85IyDqCHv6MVLiUwsEr12asF/eyS9Cx+MQyFtoghn+W1fwD2OLJ2WTMJzO
	yyBurk0+XqShPsROg2BWBMvBTGTMcvXW27IxSQpGIMmTBjaueioinxWV56+co5eoXBnGmkXbQ7K
	KwY/ThS/IFZ/G+alKqxZxWuXDaoZZaQt4MukT78keUg3B/oonA31GSJNPrrdJrFuS+e8Ekz/VJF
	4pWspO2YU66U+I5aOqDNhHaEsA2WN2dI3TXS5HUIIjsJy+biJe0tQ+V1Ib4axMfTV+qFWBEhqzd
	LFtEIU7NSwe1yH+bmfIP3DnFSzUMByc+auz6NHCC7LcgN5D74cm6SKn7W+vej1KmA5ACagDQvrG
	UusmQ5T4gokxQBhE8frt2ZFScKjGyXVFmr8L4dUj5/ubfxC9ZCV5iry3sB/f6WfiY9VFuYzyXnu
	NtFW7nJBoRLJ4aMc1nUd4jB0j8+4PsY1ZpmqMcW/Y1JJxSsPMXjnb3XBfKNBAfCAAiaZZUMEzh9
	lQX0=
X-Received: by 2002:a05:6870:e249:b0:50b:3765:cf5 with SMTP id 586e51a60fabf-50c8bcb71d5mr45545fac.26.1797466371672;
        Wed, 16 Dec 2026 16:12:51 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm6077088fac.2.2026.12.16.16.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:12:51 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk
Cc: ansuelsmth@gmail.com,
	donggeunyoo.kernel@gmail.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	daniel@riscstar.com,
	devicetree@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 0/2] net: phy: qcom: add qca808x support
Date: Wed, 16 Dec 2026 18:12:45 -0600
Message-ID: <20261217001248.2558159-1-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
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

The Qualcomm QCA8081 PHY (and compatible devices) has four power inputs
available.  Not all designs need to control them, and some might connect
multiple power inputs to the same rail.  This series makes it possible
to optionally specify these regulators.

The four optional regulators are looked up by name, and each one
that is defined is enabled.  When this process completes, if any
regulators were successfully enabled, a delay is imposed.  The
delay period is defined by the PHY's "reset-assert-delay" property.

The datasheet indicates that 23 msec exceeds the worst case power-up
time, so that is what will be used for the TC9564 board we have that
uses this PHY.

					-Alex

Between version 2 and version 3:
- Added Krzysztof's Acked-by tag to patch 1
- Added Maxime's Reviewed-by tag to patch 2

Version 2 is available here:
  https://lore.kernel.org/lkml/20261015143849.483339-1-elder@riscstar.com/

Between version 1 and version 2:
- Add a devicetree binding update that was not provided in v1
- Remove #ifdef CONFIG_OF from the body of qca808x_power_on()

Version 1 is available here:
  https://lore.kernel.org/lkml/20261014172300.292324-1-elder@riscstar.com/

					-Alex

Daniel Thompson (2):
  dt-bindings: net: qca,qca808x: Add regulator properties
  net: phy: qcom: qca808x: Add regulator management

 .../devicetree/bindings/net/qca,qca808x.yaml  | 16 ++++++++++
 drivers/net/phy/qcom/qca808x.c                | 29 +++++++++++++++++++
 2 files changed, 45 insertions(+)


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.53.0

