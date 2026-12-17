Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528948;
	b=t8tc7nPlic6GYKi7v4T4iCr+bQ8KZLMARWcx792Jc23focsiV1XQpQbvX2a/K8dHSEP5
	 bDznpHyh3t28Y6TLbgz/smTSuwhWRnCMH+cGdNXH7eoeJe+7pSlqIosij9qmFZdmTAEmH
	 sVWXRJosZbZl/ZhCBvXH2AXYJq3iqpJYgvV5e+3++NZsrYD71VommC8Ex/wNNXNSh/pYQ
	 JAlKmXP6xHseCHZXTMbdcVoegm40ZR7lxxUEdHVuQW5yOvH9DKckqH7g5LplJ2PQh4EaE
	 j9e5FGYFemY3MMVRdKR5CdxFCoTA19cOaul8lLLFobzCV3SbVB6RDT0w4CkYSRt8S/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528948;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=M/GfSSrjHAdnMQ1HawugHRDnGTsuH/T63GLdP8fa21c=;
	b=AOerm9NnHeMhPSxcflWNzJw4LZ3IKHZWQ7do45XojLCyoRAHCZNW2cwTO+kyla7Bb7zG
	 H1J7Tcdhx0JcPsezlqoKGsU/uB6NZ3nCDAajJkBHYQOZaSUyBziHbdqco5x5FRYQJLPPr
	 SO9gAtt28KCtHOAsFCARjL6i4anhrDjPS5DPaYpA7irtIXGxaUYUtW4tkiudtQbN+ii7B
	 PlTnppUJ/5TyFMBO1107r/N9aApRZYYJGMkJTyP+K9yvzCLvIbdmd/3eK7/E99pM0E0hF
	 XKwJDRKb90QPOy0XOOIh27gbiE5OIR/Y90O+DEd1BrDv4ybGgQaki3gg7m+BlDhA3qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Bf60GcU8;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0DC606A338
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F0DC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Bf60GcU8
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso467812a91.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:35:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528947; x=1798133747;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M/GfSSrjHAdnMQ1HawugHRDnGTsuH/T63GLdP8fa21c=;
        b=VYIKA3QWzeA7DDsbQQbHPxoSS+2OpNJFNKmUaIjCQqMgQS4n5Q1ZUBWfJehiRnzXsz
         22UDXrEZ9jMcK6sTBYOjMbO3QlVQ/x8a84QV0rLjVg2gozMIgGWb5b6AR57BeyLSCi1D
         VcVZnIjODxGlfYDcybV1u4szP9AWDHoNEOJ5jER83JkFkLVmV8teBaehb8mntHWvaEro
         VA2xcc9u4oaPj8p6dvyeaFpteRf8ke2/p8CCCNHjwLfVUsiGiV1RVb9p1ch/2wo53V/f
         l9Gm0bINNR3nBpc1pge+z5VrvBgCrGuo4X2/MtjI01B3GLEl9zCi/8rQu1HRMtc385gR
         /1Hw==
X-Gm-Message-State: AB4q+uEZQl1HAMaqn2cTTCoH17f1Q54gdh/BwvccIS0oDg1/Zz0AXacf
	asnZ8nBhMUEcIyL5WnluGS/ld/OUtgzMZA4TODKasA20lQsDV3CB+I6fi4tCmEnPTMAhcRHINDZ
	KP+M3nczP/GjWkutT5MsLrOK0CokScE7+HhbBw8wseVSm6kwo0Ha2CULArwmzmSIbXrF/ZkdLOg
	bOLYRIZtuIZ9Zyd6olYM4/PjBo6AU/2vhGIJNH0PXDggMGMcRmu8ZmK5gSyhAtQghZn/FXPVmex
	YdxjoqsNsNWgy75
X-Gm-Gg: AZFdTZfEIoXLQhgjMniv6WyJ5QX2MgzIFgOctfH1lOh1nPmMgvBjKu5kMpzYxTKRtLW
	hXkPB0g1cORzFnBGCV7p1oZ5Rt/OiajubtGMGsU2GefSqvJ3C/r7TK41gsHvaPVw8CUqtxMWyNy
	YG2wfaU7rzihkzQ54sh8ZYei5RgOXjpXUzL0/ml/dH5gd4fCuWZKhehIsM3EeZIjOqzB12NKR2O
	+HPe/sFjCnWl8amwgPdcUhnyvtNPrZTuRmKukP4dI314exA4rX4S9bOB0oliUvUHRSW1+ElqctB
	s9e9nOgKmtwgTz7I22ti3Nc+IhTNVAMKG+4etQZ8rbRs2YHdJ3u8uly6gg06Pri0Pik/XSNeoSJ
	iFuqpwePyqz1DxB2S45M2Kp3bEjv6mmHLlGfQ5H4MxvfP72exSBGECOjxRWePv7ZXy1yJcxzUy9
	xSgpXHcXqtdPA7rwiMUtTqlMWx2im4A1kf2xYqgtuPtZpRWpS5
X-Received: by 2002:a17:90b:5246:b0:3b5:460d:eb80 with SMTP id 98e67ed59e1d1-3b96fe847d8mr2141115a91.5.1797528946734;
        Thu, 17 Dec 2026 09:35:46 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8ef7a5a2202sm254054b3a.8.2026.12.17.09.35.46
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:35:46 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869865a304so2382830eec.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:35:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797528945; x=1798133745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M/GfSSrjHAdnMQ1HawugHRDnGTsuH/T63GLdP8fa21c=;
        b=Bf60GcU8NNJCrFDIri7Jtoc59Oj6R27VgFarsxA1C0EN9PN2yoKViinzUsEkbSCk3T
         iOtbQH1wgv+Nr5Ja3HucxyvNLpGLvXOgfSQ8EX0Zb9MVc+G4I7sTSSrk1WW69IEsZs7s
         rtoqSOqp4H2WiPa1o797ubeb/x88kybMTraT4=
X-Received: by 2002:a05:7300:a2c5:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38a72603a77mr3370586eec.20.1797528944624;
        Thu, 17 Dec 2026 09:35:44 -0800 (PST)
X-Received: by 2002:a05:7300:a2c5:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38a72603a77mr3370493eec.20.1797528943651;
        Thu, 17 Dec 2026 09:35:43 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm23691810eec.24.2026.12.17.09.35.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:35:43 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Michael Walle <michael@walle.cc>,
	Jonathan Lemon <jonathan.lemon@gmail.com>
Subject: [PATCH net-next v5 0/7] net: phy: broadcom: Add cable test support for BCM54210E
Date: Thu, 17 Dec 2026 09:35:18 -0800
Message-ID: <20261217173525.2300801-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This series adds cable diagnostics (ethtool --cable-test) support for
the BCM54210E and BCM54210PE PHYs, reusing the ECD helpers shared with
the BCM54140. It was verified on a Raspberry Pi 4 Model B (BCM54210E)
and on Raspberry Pi CM4 and CM5 boards (BCM54210PE).

The first patch fixes the shared result handler to report pairs for
which the ECD engine failed as unspecified rather than as a fault at a
bogus distance. The remaining patches add the BCM54210E specific
initialization, wire up the cable test operations, and make sure the
PHY recovers when a cable test gets stuck or is aborted. Patches 3 and 5
are prerequisites found while addressing the review feedback.

Changes in v5:
- Rebase on top of net-next

Changes in v4:
- Patch 1: propagate a failure to read the length register instead of
  dropping it, bcm_phy_cable_test_report_pair() now returns an error and
  the status handler bails out; document that the ECD engine refreshes
  all four length registers on every run, so the failure marker is never
  stale (Sashiko)
- Patch 3 (new): make bcm_phy_read_shadow() return the MDIO error rather
  than masking it into a plausible register value, which made the
  "< 0" checks in all of its callers dead code (Sashiko)
- Patch 4 (was patch 3): when the cable test fails to start, also
  restore BMCR, MII_ADVERTISE and MII_CTRL1000 from the cached
  configuration with genphy_config_aneg() before re-applying auto
  power-down and the forced master mode, phylib does not reprogram the
  PHY in that case (Sashiko)
- Patch 5 (new): BCM54616S stored a struct bcm54616s_phy_priv in
  phydev->priv while using callbacks shared with the other bcm54xx PHYs
  that expect struct bcm54xx_phy_priv, move mode_1000bx_en there and
  probe through bcm54xx_phy_probe(), this lets the PTP hooks added in
  the next patch dereference priv->ptp safely (Sashiko)
- Patch 6 (was patch 4): purge the TX timestamp queue since the reset
  dropped the pending captures, serialize against bcm_ptp_hwtstamp_set()
  with the PTP mutex, mention that this also covers resume with
  PHY_BRCM_IDDQ_SUSPEND, and add a Fixes: tag (Sashiko)
- Patch 7 (was patch 5): stop the EXTTS/PEROUT pins and the aux worker
  before the reset like suspend does; save and restore the PHC time and
  frequency across the reset, since it clears the NCO, and log when the
  time cannot be saved; also preserve the LED selector shadow registers;
  drop the saved clock state if config_init() fails before it can be
  restored (Sashiko)
- Remove Gerrit Change-Id lines, fix Signed-off-by ordering

Not changed: bcm54210e_cable_test_reset() can still be reached without
phydev->lock through a raw BMCR_RESET write via phy_mii_ioctl(), which
is a pre-existing phylib limitation, and PHC read/set/adjust calls that
land in the reset window are not serialized against it.

Florian Fainelli (5):
  net: phy: broadcom: Implement cable test initialization for BCM54210E
  net: phy: broadcom: Propagate shadow register read errors
  net: phy: broadcom: Wire-up cable tests for BCM54210E
  net: phy: broadcom: Use struct bcm54xx_phy_priv for BCM54616S
  net: phy: broadcom: Restore PTP timestamping config on PHY init

Nicolai Buchwitz (2):
  net: phy: broadcom: Report failed ECD pairs as unspecified
  net: phy: broadcom: Recover BCM54210E from aborted cable tests

 drivers/net/phy/bcm-phy-lib.c | 230 +++++++++++++++++++++++++++++----
 drivers/net/phy/bcm-phy-lib.h |  20 +++
 drivers/net/phy/bcm-phy-ptp.c | 190 ++++++++++++++++++++-------
 drivers/net/phy/broadcom.c    | 233 +++++++++++++++++++++++++++++++---
 include/linux/brcmphy.h       |   1 +
 5 files changed, 579 insertions(+), 95 deletions(-)

-- 
2.56.1

