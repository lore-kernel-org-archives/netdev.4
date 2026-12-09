Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789365;
	b=Zp2+iuPAo4puKeiJFFEh00XtqWoMvwmyKJqD6wru0G3Mbo42EnuxYZBDlwTehDe55S1X
	 mtf5cB3Uysh0AfcapCuE+o6IFAs685rkewxaM2w2GDmsF4D2PGk4F4jOuc/a3AuDDkfJJ
	 0cTGYd7z2x8t16oJXvRUFicRULh+mhw/rzEGxDvXLGEIv88jbCmFOWz32VSX3qvlGIR65
	 EXOoBEG0xCS09QyEryYSJlxJeBUNhBPkIX1xOu+e+QaEbU0zZDE0WI0WaWfRGYPlVbN92
	 riGxiQaZVnvmNu9tz1uLztHzc/0hNT1ds2MbcovYYoaLeBe7yDnCmO+LjQrhMJSCdMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789365;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=FAFRVPpopxK6u68/aEExyT+xvcXh2fRbRhphTxfjxT8=;
	b=xTYNO1E0do+Jza2Uh6E1gxuuo64Fykcs/O30lpRLXGR1SzpAUDOCx//KsRHw9KqdhHFM
	 7+stnAXkMCjyWuhUpQyAVC+N1bovVYxX7hniOuhJY4K5RLaVJ6Ttq1vhp6z7Ux10uv85g
	 trfmF44LtcxT3i+381xhYA8iEUkso8XEAsgDIQc9KSrSyEr/zFhQ6kJwY17fYiON2O822
	 /5HuIStbop6DK5zRqv5cCl6ZZmvcaS6f+gE+mIbG7IxTy5O7jtd8OyIbiFCJvkOkcfV7l
	 6FiREo3Jl6jEhDE/XA975qfiK+j5ML6pJAK5Q6Wry+RrjR2zM2ETxfREj99b/bFXZ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=MSOJW7FB;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8B6606A687;
	Wed,  9 Dec 2026 04:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A8B6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=MSOJW7FB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789363;
	bh=J72poJnp8XBqB/loJcP+huerQLmKdGdI5sdpLkpkp4Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=MSOJW7FBaOfl94GKf1BAiWYhCoS/pA1sHj09N7PdaXwZAOnsxSK4bDtnp+JQnUO+5
	 Cw+Zs4NJy8P/QL9PU2Cqeau/1UraAQEnZqDNR8cqYbV8Ncgkchz5iBwcqCPeHRZ2Zz
	 QnarFHWGIBjHqt++EN2GtZesznWSjGAYoPu+FJcE+EzvL7/OApQ+qwW9+ebRVoeRm5
	 HCDrlXMa+3Zj0kMUo8HuwtCJDcRqEcKgdvtL7XwhWZSgItR0Q/mWW3XNQZdHYUqQfx
	 43zpevCxawqvhagHS4dgPyWp95NBz6Ak6fuGwl0WN5WlWNBcmpeiV4l1abPso4K1Xt
	 94QOd7fbvuCBw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4AE3017E0939;
	Wed, 09 Dec 2026 05:09:23 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:09 +0200
Subject: [PATCH net-next 08/23] net: phy: as21xxx: Correct generic PHY ID
 in Kconfig help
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
Message-Id: <20261209-as21xxx-gen2-v1-8-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
In-Reply-To: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: kernel@collabora.com, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

The Kconfig help text states that the AS21xxx PHYs register with the PHY
ID 0x7500 0x7500 before the firmware is loaded.  The driver actually
matches PHY_ID_AS21XXX, i.e. 0x7500 0x9410, so update the help text
accordingly.

While at it, reword the garbled sentences mentioning the firmware
requirement and listing the supported PHYs.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/Kconfig | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
index 30e9d22c8d1a..4ca48b793f3c 100644
--- a/drivers/net/phy/Kconfig
+++ b/drivers/net/phy/Kconfig
@@ -83,11 +83,11 @@ config AS21XXX_PHY
 	help
 	  Currently supports the Aeonsemi AS21xxx PHY.
 
-	  These are C45 PHYs 10G that require all a generic firmware.
+	  These are 10G C45 PHYs that all require a generic firmware.
 
-	  Supported PHYs AS21011JB1, AS21011PB1, AS21010JB1, AS21010PB1,
-	  AS21511JB1, AS21511PB1, AS21510JB1, AS21510PB1, AS21210JB1,
-	  AS21210PB1 that all register with the PHY ID 0x7500 0x7500
+	  Supported PHYs are AS21011JB1, AS21011PB1, AS21010JB1, AS21010PB1,
+	  AS21511JB1, AS21511PB1, AS21510JB1, AS21510PB1, AS21210JB1 and
+	  AS21210PB1, which all register with the PHY ID 0x7500 0x9410
 	  before the firmware is loaded.
 
 config AIR_AN8801_PHY

-- 
2.56.0

