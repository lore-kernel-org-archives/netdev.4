Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511136;
	b=bM/jg0/NQnBk6VSMv8JD3Fau/t97MeEkQFPITbiO9d1LEBLUe+lV5WC0IJS2fy/fAadT
	 5uXPEkH1IqFYTJdUu/aOY5e4ka9r0+0Y233sn8k+0b0S0pxzNsFWG0gF0gBUySfk3BJHe
	 pmzFjq/l1dwkwbhEbwYb2Pi+vJdGaNfesk6mS0e9hvbpY9F4J/RCSEXhgR0Zf0dmImptH
	 5WS54ly0yFc3aZR2NDLt5vFUe7TkLeuGImxZ8VJveF2LltcBjwmkYmDSIZbggjijONgNs
	 Kd/K5QiEQ+ukS2P8K0RyX8OWgjUhRZlFwJy01SPvAvS7w5FwC37qKaXcaX4jhTWUECA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=GnBkCf+KiOsADJVQQeVpBTR7y0ehOxeppCKmrASx4fg=;
	b=jQoZJR+18o/f9qocVUMcFGNFBjt9z6qm2rXxJibES1yCjs+puhXcmVDOOrKavXBTP6KC
	 O2O/26UCLnuvyyaVUfEwsiA/xvLtOuCb3Y6tTfVwvrBcFQy4/m7lP2cq0Y4OTdnlnG+kV
	 r6duqZZ/eTwKln/AE6H9NeXSw4LEsYj1N0HIanHTIgeUOwSujOZqUuDgnDPYSPJ6lAB2C
	 FTm1f0+JsHWi0YxMPCI6yCuB6m/9oh7ane4qaQ2PsykmOyAihPIyI4thPbqxc7eIbjbRJ
	 OfFR0vqG1Y2Hta1Yy6z6gxOztQW8I71nTfrhdwDYwnOAqRShGX8BZ2u2Ptw/GIP7VGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=QojVYFOZ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D030C606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 22:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D030C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=QojVYFOZ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso18472955e9.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 14:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796511134; x=1797115934; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GnBkCf+KiOsADJVQQeVpBTR7y0ehOxeppCKmrASx4fg=;
        b=QojVYFOZ6ImkBZK8h8lvYC9rRNt/tkciNeQWqrlkTWfElnawfizG3jyHWd8MbsGqbI
         2Apu86syXA5NWO7nPLeEpYNfrRCYuAqNwEge0y/2heLBOVHSa8pwsmSj5PBL1vZDa4cR
         6pPbe93MGC9sEvcTOx6BhwlYWdQs27TA7b3BQMRSEmnUv3HMhI1ZoYeaBk1ACX4J53AP
         57GQS65JpuBrTzlKQRJ9aQCyYGB2T4zCOIvchCBmL9KaZvvD3znxQstHzxI20hiiu0fA
         CpSrA8BnzzeIfpVvsvTzgMFv27wOQXDypxZcKEGsvWmR5ORpOUSfyNLovgkJSSTfvxme
         0zUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796511134; x=1797115934;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GnBkCf+KiOsADJVQQeVpBTR7y0ehOxeppCKmrASx4fg=;
        b=Qxa9jfxUz/AcAs8W7r43+l1Q4gko3Iq4lTwdnFPhCqQm/mw+nXjKuOYoTSsZLRKOWd
         cIYNNmqvpRcnpDJIIty14TUSJH3crErn0vdfoA8HLoQdex3F7BiaNpksRHUrALQQsNx5
         ++hjka0IkYTbgdE+gs+18UwYT+zc9vlUrAsU4+x27+3+mDsRxHowYoqQ+7UuuXUqkWZF
         4awQ0VBT30POa2uqElas3vUUgCflG8Sy6IWO8kDVo35a02KezRJ8cbde4TvidAxe1PiR
         IWNWZPjcc6J2bao5pPOyemoEJQIiL7KAesJNuHn5h/IB7C+6SzK6CbHzvFcF6NeSx8Vp
         PZpw==
X-Forwarded-Encrypted: i=1; AL+hErE1+oavez36lNGf2FLqtbzNWi+KYeuWULlkSwUfoPlSe4LmZPmjQglmw3oWCY2blnGtDoPWWsM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mvAI0sOYWuXJJwTGyWB7JAUzKaIgoEau5xj73yFtjGwTBySmu
	t6QrFS338xMYhS7hos4az/gWejarW4ZukcJt4IoPU9lmLBO8WrXuBufSVT2IIWsoSg==
X-Gm-Gg: AZFdTZeIv5dGC66GrMCbwtB/t0Pk9YKeDjeHnK9UQPqeP4RU+qn5T3SOAqjIEL/miSf
	iZnnRILyt7iXYQb/aMg5RABhbOb8dpEBo74ioaCSbnzgLLx3CiGLH34uG6X75LXpqw08V2eAoQs
	YI9zemJR7TNJ86domtHCKeZWmHfcZhP7zsvMNrx1hPEVx6FBRundsil1TjVFr2vvk3JulkQn7a/
	pjChz+oMS4EXctZipZk/fXxnllgHj6csULRL6JlQmFYftKiMewb94fGKEJF8jS17vWEWwfyU9qE
	G92bpsikXzT1YfU/DtkHi4udeumm26DUajRQFL7EZ7izkbH5vdHxfHXwM/vkJFrS84Wtt6tsZHE
	LA9t1YRb13GzOYWOKuL5LdDFGCKNaM1PN95ckZI8ma8XLKH9H5n0Nk9QvLszcOSY7KQmKwfHI+Z
	vRsW/m2ni+kZ4HytAdNV7Ib1lJNDxA10SFG3NJ/qyt+Mwy7TSDmgygaOUxYGOQZCTk4m0ic3nGo
	6WsBRjZLCSlNkOg5S08LsHV6c4O2K89xsLzYqXZqps/R7Prat3qKYvWWuI5g8DstGuQPBoqlkWx
	r0BzzFOIqIIRA2u0fX75yxMKSX1pUlGvVWF9UoFSgc3N6sR7PrMWoEYyUS6SLv5FBkMzYAoS
X-Received: by 2002:a05:600c:1da5:b0:4bb:76f6:d23a with SMTP id 5b1f17b1804b1-4bbeb8be73fmr138975995e9.21.1796511134010;
        Sat, 05 Dec 2026 14:52:14 -0800 (PST)
Received: from [127.0.0.2] (5073F89B.static.ziggozakelijk.nl. [80.115.248.155])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm163082845e9.2.2026.12.05.14.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:52:13 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Subject: [PATCH net-next 0/5] net: add HPE GXP UMAC support
Date: Sat, 05 Dec 2026 23:51:37 +0100
Message-Id: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNT3dLcxGTdJGPjRDMg38jEyEQJqLSgKDUtswJsTLRSXmqJbl5qRYl
 SLESmuDQpKzW5BGSKUm0tAJzW6CFyAAAA
X-Change-ID: 20261205-umac-b33a66122424
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 Georg Hackel <georg.hackel@9elements.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2815;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=SEJKmhRk7jeKJxgCTlKLsTciPrTlJE21l/C5MycfVKU=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrFJWR6UxXeg3id28CCfsrphG4TogCRsBJdn64g
 XzVWeXHTAKJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxSVkQAKCRBimpLMgN6T
 yzE1D/9w2mUkoo/L3aD9d9VLb7+Q4ehDEyJ0LkuR1qaiJlLxVV8r/bQZ8XFckDcxS4uwP82MZm3
 632vyWvyZKASc9YasLHWOJBMBteFY6WrFUOHwajYxJsrBlq0uWc92BH0tEPfiKw5i2Fn38owJbL
 ddekuM6eRs3aj5giomP/ROLhUwnKK4tTKr7XfQNQErqlCCuvH3ebQQRDIq+7UgeI7GyCQpiytI4
 oj08T3TxENVY9jGBycX8RHp02S+aA+04BPx1LPklv8kspPV3LA+7spCoM6+sEInw/mIyy9iT1S3
 X/y6CQdQS+bXjNyOgHC6jb3DCC7bOIlVsBlP3Z3EciIc+id44mNKW7p+miKk6/NHtTsa0iSqVQR
 qPuTtvzbJnu8dzTjlaNDIdf+Bv2+1HAD/BE+1nOaXKDj+6CuxHveGOpTZ1cIrX7Py4YjvpF4ogC
 RIfpjaGOnqcnP3SCrDGAIH4J7t/bPnFbn56Fyr8cC5v5ItqfaYjkq9U5LTsU1qjvQKn7wYa21Rr
 y3dKIZ/zBbYpOro1Ko5oyNkGXg82TRWyI5TvTa7is2W3G69pcFxQXsHsP7DvqPYNjBMpxHOAgyt
 5+FG5IrHllVzFO8B8TWYAkmiwHK9QV9XUGlbGpUJPhQ+IwsmNljTrAh3rc19fILyi+1yXhqWYKb
 4aZaD3bt8sptL4w==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Add Ethernet driver for the UMAC controller found on HPE GXP SoCs.
The GXP includes two controllers, first is connected to an external
Marvell PHY via an SGMII interface and the second one uses NC-SI
for sideband communication with the host NIC.

The code is based on an implementation written by HPE in a hard-fork
downstream that is available as tarball [1]. The UMAC driver is
currently used on the HPE Proliant Gen11 boards that run OpenBMC [2].
Parts of the code were submitted previously back in 2023 [3].

For stopping the interface while the traffic flows, and for the timeout
handling, also add reset controller, so that we can ensure
that the DMA engine stopped before freeing buffers. It uses the
reset-simple.

Each UMAC block contains its own MDIO controller, however, these are a
bit "weird" on this hardware, i.e. the internal SGMII PCS instances are
both reachable only through the MDIO controller of the second UMAC
block. So the first UMAC uses its external PHY and the PCS from the
second block's bus. This was handled the same in the HPE's downstream
device tree.

Tested the following on DL365 Gen11: multicast, RX/TX integrity,
repeated renegotiation, unbind/rebind, no lockdep reports on a build
with PROVE_LOCKING, NC-SI traffic, 1000/100 full, 100 half and 10 full duplex.

[1] - https://osfci.tech/ci/get_custom_repo
[2] - https://github.com/canopybmc/canopybmc/releases/tag/2026.06
[3] - https://lore.kernel.org/all/20230816215220.114118-1-nick.hawkins@hpe.com/

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
Marcello Sylvester Bauer (1):
      dt-bindings: net: add HPE GXP UMAC Ethernet controller

Michal Gorlas (4):
      dt-bindings: reset: add HPE GXP reset controller
      reset: simple: add HPE GXP support
      net: ethernet: add HPE GXP UMAC driver
      MAINTAINERS: Add HPE GXP UMAC entry

 .../devicetree/bindings/net/hpe,gxp-umac.yaml      |  156 +++
 .../devicetree/bindings/reset/hpe,gxp-reset.yaml   |   40 +
 MAINTAINERS                                        |    9 +
 drivers/net/ethernet/Kconfig                       |    1 +
 drivers/net/ethernet/Makefile                      |    1 +
 drivers/net/ethernet/hpe/Kconfig                   |   37 +
 drivers/net/ethernet/hpe/Makefile                  |    6 +
 drivers/net/ethernet/hpe/gxp_umac.c                | 1407 ++++++++++++++++++++
 drivers/net/ethernet/hpe/gxp_umac.h                |  117 ++
 drivers/reset/Kconfig                              |    3 +-
 drivers/reset/reset-simple.c                       |    1 +
 11 files changed, 1777 insertions(+), 1 deletion(-)
---
base-commit: ccb81d5e317b0ae2cc66ca1c628c0ca907928f94
change-id: 20261205-umac-b33a66122424

Best regards,
--  
Michal Gorlas <michal.gorlas@9elements.com>

