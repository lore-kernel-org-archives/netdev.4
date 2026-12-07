Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648978;
	b=re9Bx4MfsHHlPhdM6Rk6hGtu/vGOYlAa18H4rujAZy+FA8wIuCCIHlYHfqonA1XX/m6w
	 S3/i4v9Y9jCMbc8ZFX0/ACCyyRsFteHTuOKICYbbP4H0pehaM+cOLSL1Rvqjj7ZjiYRYb
	 RfUbNjuA6gLQqBhHrhm70/Pu5/H4wPwR9HRWyAqfsbBcyxHtimV7YDree3DXvn7EPpfc/
	 qtFCDR9PtCM+/scZ7oH6vMKFWntR3tOgaEK+aEBueO0+8401fo7T0otLJl8ehF5ycvXKi
	 Aa85U5cl59snofVB2C5TflLsMG6o+OOilKjELwWwKSvKaX4qvgEjNrHmreDp8e4+vqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648978;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=yzkrGkKs/uCkMlQBzrLzS64A/rKPJqeF38pbxgq21Hc=;
	b=4dq8i12Qm3wN2D43f+ncMC5uZImlaJvyQQqw0FVnt8Z+KpCk16N+dyJg84EXh1SXSRQl
	 P/Y9tKq+aPXebiyj9FPcZb92jhpyLhkXlfqk3yRsSUd7P1ZAnoKRVAfS2ghDm9nTnnAb/
	 qYZ0Cgkkoefd3T9ONGgWqkJungKQLpl5biLEws+iDaQT0Xz/+WfswR0l7eLwpLma++3ct
	 zlWoK0Ut1O9BtmYO0fuC5ku7f8NNu+cs2WqhWaKks2BIOTiwhvk0/kZX9hoAX29dCyUBs
	 vXCMKJDRw3W2ro6DrrHW6G9UWDizcwCd07GEbDPLsWOygfeME2F9mGcrL+cuSnWy7bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CMAb1o+V;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F9A606A337
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 13:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F9A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CMAb1o+V
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 84AA2C08C83;
	Mon,  7 Dec 2026 13:09:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 54CDC602E2;
	Mon,  7 Dec 2026 13:09:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id ECF8B11EA15D4;
	Mon, 07 Dec 2026 14:09:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796648969; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=yzkrGkKs/uCkMlQBzrLzS64A/rKPJqeF38pbxgq21Hc=;
	b=CMAb1o+Vs0ua7uiRt5njFrMArZoj//3FEMxR7Hfq25ALdQWctthESTBVS56Tqc5qYf9Drs
	4hSu9oAme67A7KiBQb3aIOBoFs8rHyQE1eC7UNnvh9wFkbn8wrdYduw62cOx/LmpdkrHZN
	bF1TA9QQ9KUeBFenu36ZoN8WYbH+rG1RxgOUhFyv7eiDU11rzrldvCLHWadxM0moWAehoG
	MGSsZto6DtNJxMNNvFYYFcnWB1vgrxOK88G99RzXtm8VE6wv3DTT/v1AoIES7cTwNEo8P+
	xdXziITHu3EEi+/fmX6Zn7l2jdAi/vHWFCc/ZyrLt+bR1CtWx1AS0XdLqirCxg==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Subject: [PATCH net-next v2 0/8] net: pse-pd: Preparation series for
 supporting the TPS23861 controller
Date: Mon, 07 Dec 2026 14:08:42 +0100
Message-Id: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIANqvFmsC/2WNyw6CMBBFf4XM2prONPJw5X8YYnhMpUZb0laCI
 fy7UJcub+499ywQ2BsOcM4W8DyZYJzdAh0y6IbG3lmYfstAknJESUJzE29xDKTKHAXrpioUaok
 nhI0ZPWszp78rWI7C8hyh/jXh3T64i/vdvh1MiM5/knrCRCQL/VkmFFIUfalIqrwqsbi0zsWns
 cfOvaBe1/ULDatmVMgAAAA=
X-Change-ID: 20261102-feat_tps23861-efa9731f0151
To: Oleksij Rempel <o.rempel@pengutronix.de>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: roman@damex.org, maxime.chevallier@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com, 
 devicetree@vger.kernel.org, 
 "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

Support for the TPS23861 controller spans more than 15 patches, so this
work is first sent as a preparation series.

This series introduces new helpers for conversions between uA, uV and
mW, adds VDD and VPWR power supply and performs some cleanups and a few
changes in the TPS23881 driver.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
---
Changes in v2:
- Update the vpwr supply description in the binding.
- Rename the helpers
- Move the sleep out of the reset
- Link to v1: https://patch.msgid.link/20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com

---
Kory Maincent (AddSecure) (8):
      dt-bindings: pse-pd: ti,tps23881: Add VDD and VPWR regulator supply
      net: pse-pd: Add helpers to convert between mW and uA
      net: pse-pd: si3474: Use new mW/uA conversion helpers
      net: pse-pd: tps23881: Use new mW/uA conversion helpers
      net: pse-pd: tps23881: Clean up register defines and comments
      net: pse-pd: tps23881: Factor out power policy configuration
      net: pse-pd: tps23881: Use fsleep instead of mdelay
      net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply

 .../bindings/net/pse-pd/ti,tps23881.yaml           | 17 ++++-
 drivers/net/pse-pd/pse_core.c                      | 28 ++-----
 drivers/net/pse-pd/si3474.c                        |  6 +-
 drivers/net/pse-pd/tps23881.c                      | 87 +++++++++++-----------
 include/linux/pse-pd/pse.h                         | 34 +++++++++
 5 files changed, 98 insertions(+), 74 deletions(-)
---
base-commit: a7814419a0d14b744e01cdb6f3b5ca79fff15c77
change-id: 20261102-feat_tps23861-efa9731f0151

Best regards,
--  
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

