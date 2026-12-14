Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292671;
	b=W7eGGXaCAGFCQlpINezuQOHlEP0b4vzwYjZc1ZFpV+ERnGxkq0Xy92QQwjVs/3rZ2P8U
	 WTjdoeaA+AqeMRk0VCXUaHnQ004v7ClnlgkEAkOtVMH2eUc1p1xoU4DJzQOLqR5F/H1ZX
	 QmY9AHN5KarlQ7capKWtNOBWG1ie30v5ATsy3aDkReb2BOoyaW6mB7iExLd4DUqz79zDh
	 Qv8jtakSK3mLpWqj1zmP8IxjJ8kGrBBz3CirsNHtdRuMBgFTLsS4bnBJT0d8v88izpQUZ
	 5SytPqd6p0IysDvir3MtYnILM5p+87ejgNgkS+Zlhya60VdOSWSWaYamJqagnuk3IRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292671;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=/ErPGInh0mzXPSNpv4PRwSvvuZ4bZGEL0uF2kfSpJI8=;
	b=a4KjpuOLKJA3/0mPGxvBMBk81k4EnMRb744ngJFPgtws+htazwYocBsOeUB0QvFuU22z
	 RJ0QRYBXBRGxIAveGkaDDXSQoKJCejOlORrthVkBLUgtMjNBlroXqzTMxANDxED9J55YX
	 YxffmovxYZJ6pdvnpOvhTJkgdjttMX9zohwj3k7BrnozvGaEcBVTL7MuWChSE2swe8DD8
	 ldfMrCitoPryH5s5Sp9iyZ8JDcYvPq9kELbmQrACtsx3QOcswX0vSz2j0n8LZgWNFwzbd
	 fnYYjrHxXTaQ4wSQ9k7YBsvRe/aCjUehkUbdM9XhoQRG6t7KWSZbjm22ebdpIacTgLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MmfAj6WT;
	arc=none smtp.remote-ip=209.85.160.228
Received: from mail-qt1-f228.google.com (mail-qt1-f228.google.com [209.85.160.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CA2606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62CA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MmfAj6WT
Received: by mail-qt1-f228.google.com with SMTP id d75a77b69052e-55e0e8bdd43so629291cf.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292669; x=1797897469;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/ErPGInh0mzXPSNpv4PRwSvvuZ4bZGEL0uF2kfSpJI8=;
        b=jOKs442Q0VyA1gdrImOiKhML25Nj1HnzK/pKvEXBCk40bT+kP0eDjqksVzrAIHU7lM
         tmnbdKTCBQ3OH7sWv+CLqU41CxVjrlRZ1Vzs7RkFAP6oDfPWuvN0HGsL/kWTPAnP8PVF
         vd7tC4Q0IaUYAHkV6QpMS+BckFspSC4GXHR5zu+iIhbE2+xawl8RP5gclCAtDWGkdmIw
         khG+AANlotXfmgW/BcAiQwTRP20evLEj2JvLZOVKtjPuhwWSsabiA2817GgBziDHknLU
         Hv6+/eI5lu8gHhP29LEHzz4GJk1nSlwU6TeEsrOYvWVRa26vTfa8xdOgLLu5BDIWdaKg
         HkSw==
X-Gm-Message-State: APuU4Z+qZ6EoKFoudbTpOkO8IPiSFt4iapusf9YJu2GtNgzvSpDgqGdY
	gEkYLqiQgj9i1z7HAPvIA2/ttnU90wczp83eJrBAU7k9UVEoedPHcEYKn2fJsm3r4IV+/SXk8b4
	Y/WoqsZYbAMLif177z7wqsjoMoopHruMWWdaceva0sfAHGnosz1wsGW/DI1IzuAqEjA531Nh+LE
	PsKpIvKxTRI9mmK5sAe3Bkr0KEN7DxsCgVenecQQS25w3WeAlI/reau29aUgBcCDBwqVqoRVJiA
	2AuwX0/xbSkWRFV
X-Gm-Gg: AZFdTZdGaM11K8kkVqvHSFjjf6rliOzXJlQHgsJsRQ3xtLiY2pdQN6I+GrCci5qRlHg
	ffLNJdC8S8uAHaybjVisoGZmMHfa5hEFjkzUNtrva6DqmyU7YdNjs5F+fDnfr5HiOoUXuCO96F/
	NLbf5e7WwIt2iY8LrY+3er0yQU8qGLL0LXp4Kcsza9uoqNuMmOsAceNcCin39AM6n4TZj7ciFh5
	1sbEJH8b9L2GgfUCir/+HHsQfsSzoPMxqBL8IflknKnyviv2E6uQUcuXvvDhZLHVaKoghLSVPM3
	Q/tVfTHdmEzxG2z36oovHrUFHXf6m/2BpQNbdvocWXghG0oRBzZDLQ6BSRs3A06+mb2nz6dg5gS
	8fXUHc90bO3FabUNRgVabZCjVQtZizadMzYWL9WdGhkCGA+zBiVuSNo0M6uMBVdUpRfxnrBiE0O
	j7p0C6Qm9NRs6JD2FQScpk/zn0naO+mSKDPekOJEqd
X-Received: by 2002:a05:622a:838b:b0:560:30ab:4bde with SMTP id d75a77b69052e-56030ab50cdmr6277401cf.40.1797292668724;
        Mon, 14 Dec 2026 15:57:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-56030fd060esm40401cf.42.2026.12.14.15.57.47
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:57:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso306764eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797292667; x=1797897467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ErPGInh0mzXPSNpv4PRwSvvuZ4bZGEL0uF2kfSpJI8=;
        b=MmfAj6WTL/7gfpZXnZYj0/Kqzxrfo61+wNyqNynFmObGXllZQKmuGYtMjHGmkGC9lR
         HZhsGeiTerlYHulSxpSqkLbHQAJ75MjcbDMo22IyTpZeWsfA8h6kpS155b3j4ls3dcCA
         GdXnQBJ3sNd2iE4ddnXlhzGOd3Mjr/tg5cgvU=
X-Received: by 2002:a05:7300:3244:b0:389:f409:bfa0 with SMTP id 5a478bee46e88-38a40b55f86mr398420eec.33.1797292666871;
        Mon, 14 Dec 2026 15:57:46 -0800 (PST)
X-Received: by 2002:a05:7300:3244:b0:389:f409:bfa0 with SMTP id 5a478bee46e88-38a40b55f86mr398370eec.33.1797292665850;
        Mon, 14 Dec 2026 15:57:45 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm365332eec.12.2026.12.14.15.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:57:45 -0800 (PST)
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
Subject: [PATCH net-next v4 0/7] net: phy: broadcom: Add cable test support for BCM54210E
Date: Mon, 14 Dec 2026 15:56:35 -0800
Message-ID: <20261214235642.3644989-1-florian.fainelli@broadcom.com>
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
 drivers/net/phy/bcm-phy-ptp.c | 182 +++++++++++++++++++-------
 drivers/net/phy/broadcom.c    | 233 +++++++++++++++++++++++++++++++---
 include/linux/brcmphy.h       |   1 +
 5 files changed, 575 insertions(+), 91 deletions(-)

-- 
2.56.1

