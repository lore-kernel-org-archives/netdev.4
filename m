Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672811;
	b=HSo6fRizz8kh4A0ipsVWR/DikQAfyI/ZA8ewwGD/Qpljm7en9TsU1nRCIjj65XKEj2P/
	 vhOzK/yJgEdmJuix1AL9/7FibX8skBS5rARGBJvYKpSO/hqWXWXn/4+K5N8D8n1CqGu3q
	 EfSBdFT24UUp2ei8Gn9fIbIqQN4KOZBIAi/zx3a03b3L7zlN74bbWHbzaUV2ed8buRvSu
	 ZPSlAAq6/2nq8OwN4YmOIplJCis2NMTUsIARxv/AhtC5vvdSMkXO3Xce7RiBHnQXNIL/c
	 ZOVtiCo+Vd9Q91w2iUF0+iOMuOrSUBuFL7zUOG43t25XXhohHgb3aW7IbF7QHivoXCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672811;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=OtdDjFP2G36WemM/oVvt9Yzx1WZe3a/aPhacnpUzLRk=;
	b=1YWyeaq5vMOOsuzhGOa0kNL6a0OWVqfzCPKJheJZMiRF/X2aBU1RXccE6rKr3heproiK
	 pVCxySRLQ1tObWUv4/HdAF4AGsLFmxexpgX6WYemoP8AZJSQxZRT+gbXA2Z+qxyXpnCkF
	 BjBGSIX7MRgKOZrTlsgoLsTKUuutSZRZ2sNr4mJD02MTAAsk0Aui9Snqx6LCbfca7Dpiu
	 kB39RRxd0Bum4K05de8cuoN9/sD5DaSJzOViL3vr+LEeWns9tSf+6U+sPUTxDpMk19e4v
	 nKw3j8vxPexwOEFKkJeqM6dw+/kx8Xk0w5Hn60DHp4iVARM6a19Fnq/NKaMuY/yoOfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QocZjw92;
	arc=none smtp.remote-ip=209.85.222.225
Received: from mail-qk1-f225.google.com (mail-qk1-f225.google.com [209.85.222.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB31606A31C
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB31606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QocZjw92
Received: by mail-qk1-f225.google.com with SMTP id af79cd13be357-94a7abed56aso406367885a.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:46:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672809; x=1797277609;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OtdDjFP2G36WemM/oVvt9Yzx1WZe3a/aPhacnpUzLRk=;
        b=0AKQw6v4InhlP79HPL7uuY0LdskUogjKIsTFgmxhZO29yuYSeex/0GSDqIyUutIeRf
         tphL9FaIyPf43RQp0UpOx96P1WjSxm3pN4UnqLxJm/ioOXIzKc83ADtK9dXpf5MiwQWr
         TpkFL9pTjCPzLxLU2m5PcnwniUpgt5FQ/jixvcCAjXTsT0NerlVc64TpHXSTRqAb7kVo
         O8c6owGSu7NNisYTD3lKoWeS2X7rSKReIRD1rWUk55bEnkHkvY/B+ip2v49PTLtSg/9k
         fNzls1UxcVgGZ9F5GsaPz++MKqEk2ygCaN1ctWxJfHCd+lvL5kr1WROz/rEW0s3UveSs
         0sZg==
X-Gm-Message-State: APuU4Z/dHU6YCT0ADFx6++tHU4lfpZbXUy87u3AEtGQltCzFW/WggAEe
	OhjepMtAT4IpxN3/NujgW2iGQCw99aqF9NmGdUsc/MME/BhxJC1zjwwhUJWXOR2aJr0nPwbS4s2
	Vn8eIG/Qp60Raonfz5CYxO+eLUtdXASevxlQqnceU2kpad4rPTk7zh6mOSfOaAItOXmPReD+LPt
	8w6LwoLC6OKPODGDueg1OL0E/FohqRmiO1YtttmfodFKOKK83RY04hr7C2kEUM+jaf1IKO9EdsM
	c8OGZ0VUuDt/3KR
X-Gm-Gg: AZFdTZcBuLaejAwZSvKBZMCvmGk23Nsl/pxW8QaEd+bxMvJanX+A4rJxn0lR05A9YQq
	lZz3t6gUbBFkBGBLUqRypcpeSE3sSsBoR4VtC4wHOWwo2v+hEj5T0m8CJEMY94oSqGPpryiqjCd
	pO5Bpni4uKlSoEeo1nIkxZWmD6d90qoyd2s/n4q8YH6lQRUynCyrZKPnMMPpxZxuftxF1tReEAc
	UM7Rc7vkZZQEQP04voI+TV/ZI+8Ll5aS9KopJlH1sennI58UC/PpqvwpgX0qwrVOGgTR5PbNQiZ
	eqiDT2ozUYhDxVA+4mTWUUGxplib1UNsFhHBzou72bkqeHSOk0OJ8781tY2NdBQGgpuHmoXNJNR
	Irn5mWGokAuaf4UV8W/Cnmqwifyg17XBoMandeShJcpqGdi/b1Xt1V/wqWeXAx7SNXcomywEtZw
	tziShz//hFTGVclk7cLgaq0qiF6ls2zx+tfERJTo0/
X-Received: by 2002:a05:620a:6491:b0:93b:bc51:b40 with SMTP id af79cd13be357-94a826b70f1mr1527429385a.2.1796672809547;
        Mon, 07 Dec 2026 11:46:49 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-94a7e63cbfbsm85172985a.2.2026.12.07.11.46.49
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:46:49 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38355b03cb8so2692819eec.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796672808; x=1797277608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OtdDjFP2G36WemM/oVvt9Yzx1WZe3a/aPhacnpUzLRk=;
        b=QocZjw92OT8wrzth/OdGpaeYR7CCYrrGnqs3BSgyQ31UEzwIO9G51Wqk+rSykf30zC
         1XDs1ZFB3Kw9bfKDu/O1IUqNxDcjlGdejJoYGYGWjpja5JSUV9Lb61UPv94XbnfLUdKC
         OseWY1m8svtYINmkpKf+tcxN7S92Ttpvh2yek=
X-Received: by 2002:a05:701b:4242:20b0:1b2:4871:b1f7 with SMTP id a92af1059eb24-1b5d7253577mr11504464c88.39.1796672808266;
        Mon, 07 Dec 2026 11:46:48 -0800 (PST)
X-Received: by 2002:a05:701b:4242:20b0:1b2:4871:b1f7 with SMTP id a92af1059eb24-1b5d7253577mr11504418c88.39.1796672807434;
        Mon, 07 Dec 2026 11:46:47 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm38046662c88.1.2026.12.07.11.46.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:46:46 -0800 (PST)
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
	Michael Walle <michael@walle.cc>
Subject: [PATCH net-next v3 0/5] net: phy: broadcom: Add cable test support for BCM54210E
Date: Mon,  7 Dec 2026 11:46:35 -0800
Message-ID: <20261207194640.1454021-1-florian.fainelli@broadcom.com>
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
PHY recovers when a cable test gets stuck or is aborted.

Changes in v3:
- Patch 1: always read the length register so that a failed measurement
  (0x47ae) takes precedence over the decoded fault type, including when
  the pair reads as OK; report the distance only for OPEN/SHORT
  results; add the missing Fixes: tag (Sashiko)
- Patch 2: fix the comments in _bcm_phy_load_values() to say "clear"
  rather than "restore" (Sashiko)
- Patch 3: re-apply PHY_BRCM_EN_MASTER_MODE after a completed cable
  test, or a failed start, since the test clears MII_CTRL1000; factor
  the master mode setup out of bcm54210e_config_init() (Sashiko)
- Patch 4 (new): re-apply the PTP timestamping configuration from
  bcm54xx_ptp_config_init() when the PHY is reset and initialized again
  (Sashiko)
- Patch 5 (was patch 4): drop the .soft_reset callback, which made
  phy_init_hw() clear phydev->suspended unconditionally, and reset the
  PHY from bcm54xx_config_init() while in PHY_CABLETEST instead; flush
  the clear-on-read statistics counters before the reset; preserve the
  LED routing regardless of Wake-on-LAN being enabled; make the reset
  best effort so that config_init() always completes (Sashiko)
- Re-tested on a Raspberry Pi 4 Model B, no regressions observed

Florian Fainelli (3):
  net: phy: broadcom: Implement cable test initialization for BCM54210E
  net: phy: broadcom: Wire-up cable tests for BCM54210E
  net: phy: broadcom: Restore PTP timestamping config on PHY init

Nicolai Buchwitz (2):
  net: phy: broadcom: Report failed ECD pairs as unspecified
  net: phy: broadcom: Recover BCM54210E from aborted cable tests

 drivers/net/phy/bcm-phy-lib.c | 202 +++++++++++++++++++++++++++++-----
 drivers/net/phy/bcm-phy-lib.h |   5 +
 drivers/net/phy/bcm-phy-ptp.c |  69 ++++++++----
 drivers/net/phy/broadcom.c    | 165 +++++++++++++++++++++++++--
 include/linux/brcmphy.h       |   1 +
 5 files changed, 385 insertions(+), 57 deletions(-)

-- 
2.56.1

