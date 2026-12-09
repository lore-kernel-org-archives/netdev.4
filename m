Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786601;
	b=roUAJQbZnGTA0p/9bqX8u+gy82QSOVThf3xqZV4U6aUl5iGYToEVRkwKVAmRI1/n0LBj
	 FNkzhHX4DaLRLYsSqysymdHTI9s7bwJZhDqyQxai/pig/ArWmWRbYL9n+hblCpz+FnsN0
	 rMVm5Ruvj+G0BPvXaMz7O4xIyWr0CGtTyRCOzsMl25H0Rvsx7EqkZopGJxqUbbeGzXkGh
	 R42VdiN4Cj2W9gLggUITXOy9HYJ979wpV+PreUO5zpm1EHPfIHmG57oHm+31mcPrysj67
	 GQF9YoAAlcxvBrkM3rIlteoBk1wTZljP7xrEp7Aw3aoAFm7gA4Qg/DHrhY9wTTPP2Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786601;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=Swz5hVSfwox6LZxVg5WR2gGJMI9u+mNNJK6iKx+PX8c=;
	b=OHwGmSnOKNTnaanjuHJ/fWuReaV6mKP9jQnfIL1rHnzdzSOlQXoU2muEHOjJUP3Y6a9F
	 tc3GfqHGf5Ul8OzoL7RqBiAI2WOAttaf8zl4XXMm+A58YQ0O85XxJXvhKLLLCrtoSlR/9
	 qjP6Hkqt6LrQiRjrgRluTqjU8zKC8QRDXx8/IGHh+l3OZRX4P8ybFFxtapOacad3BbZKf
	 Nj2KXuCRFTff0KnG3PnbqRgGB6foZ6nZvmu+D//XZN2YcoapXwJitcvY+TLCUKY867UG1
	 YM1oqOpbjsmzO3l+w/sODFy1mJK5rEFx6xZwfa9De9BPV1jvN/iW8up4MSEYDHWKpHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=TxGS2Y6H;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C55606A333
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C55606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=TxGS2Y6H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796786598;
	bh=8HZmO1ag8MVv9EidzT6TLca1s5KMNOAQImwZZtBpxXc=;
	h=From:Subject:Date:To:Cc:From;
	b=TxGS2Y6H//XF1j7qrOuzK1Y0z2lkZ1XmGk/TcoPDJyPKxJ7u7zvWOuL83HfgAEFSC
	 OFLO8xB/VRtc7igd9YJ2JYzTT0hVanMB+StY7iU68lskRb06gxqGz/UYil83KGAbzl
	 La/XYf7hNO1zieyawXHSfrg7UMupuLpZKl5slhO8LO3hgnLYwceUxIBPKxOyhuKajP
	 UsD0rZOPHUnhUn/MDT9U0SN9Y9CdvtKcffOr2rGTZ9Bcp3MvFYmlil3IEdAA6bBexE
	 lP1Bf9NlAUu+at+9LPsorpPnYsqfgI/wmAci7Qh7NNRHT9ztQQ4IlUPTODOMhSBthw
	 UWHJdAnnsD+lQ==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9EB1817E0BDC;
	Wed, 09 Dec 2026 04:23:18 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Subject: [PATCH net v2 00/11] net: phy: as21xxx: Fix a batch of driver
 issues
Date: Wed, 09 Dec 2026 05:22:46 +0200
Message-Id: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12NSw6CMBCGr0JmbQ1TCAFX3sOwmJZRapCaDpIaw
 t0tsHP5P78FhINjgUu2QODZifNjEvqUge1pfLByXdKgc10h6kaRaIwxqruLLIqboqSOuK5LhLR
 5B96DNLnByBO0hykf82Q7bU9brXcy+fDdqTPu5QNQ5H+AGVWu0HSaiStrjb1aPwxkfKCz9S9o1
 3X9ARhZtgLFAAAA
X-Change-ID: 20261129-as21xxx-fixes-e934adae8841
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>
X-Mailer: b4 0.15.2

While refactoring the Aeonsemi AS21xxx driver to prepare support for the
2nd PHY generation, a number of bugs were found in the existing code,
all dating back to its initial support commit.

Fix them in this series, which was developed and tested on Gen2
hardware, and additionally verified on an Airoha AN7583 evaluation board
with a Gen1 (AS21010JB1) PHY, running a 6.12.94 OpenWrt based kernel.

Note the first two patches were cherry-picked from [1] to avoid bringing
in a partial dependency, since the remaining patches in that series had
to be replaced in order to address all the corner cases.

In more detail, the series covers:

- Firmware loading: handle odd-length firmware without reading out of
  bounds.

- Link status, speed and duplex reporting: avoid reporting link up with
  a stale speed while autoneg is restarting; fix the speed status mask
  and the 10M status value (the mask bug had been hiding the latter);
  read the speed from VEND1_SPEED_STATUS on the autoneg path too, so it
  is also known after parallel detection; report full duplex only; and
  report the settings programmed in forced mode even with the link down.

- Supported link modes: report the twisted-pair port, and drop the
  10BASE-T and half duplex modes, which the firmware never advertises.

- Autoneg advertisement: the PHY doesn't fully support the C45 AN
  registers written by phylib, which can break the link when restricting
  the advertisement.  Implement .config_aneg() via the firmware IPC
  command, which takes only a top speed, so that every slower speed is
  advertised along with it.

- LEDs: return -EOPNOTSUPP for unsupported hw control rules instead of
  overwriting the LED configuration; add the LED patterns that remain
  selectable once 10M is no longer reported as supported; and restore
  the LED events the firmware resets when given a new top speed.  The
  last two are prerequisites for the link mode and autoneg changes
  above.

Rejecting the advertisements that cannot be described by a top speed,
which requires a new phylib callback, as well as hardening the IPC
mailbox and the LED index check, will follow separately via net-next.

[1] https://lore.kernel.org/all/20261028073024.25175-1-ansuelsmth@gmail.com/

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
Changes in v2:
- Collected R-b tags from Andrew
- Dropped the following patches that will be sent later via net-next
  * Fix LED index bounds check
  * Do not write the IPC reply to a NULL buffer
  * Write IPC payload under ipc_lock
  * Handle IPC payload write errors
  * Reject odd IPC payload lengths
- Discarded patch "Release reset before reading ID in match"
- Replaced "Read 10/100/1000 link modes from C22 advertisement" with
  "Remove unsupported 10/100 link modes"
- Added new patches:
  * Report the twisted-pair port
  * Add LED patterns not relying on 10M link
  * Restore the LED events reset by the firmware
- Updated description of "Correct the 10M speed status value" patch to
  fix the wrong reference to as21xxx_read_status(), as well as
  explicitly state the dependency on the previous patch (Sashiko)
- Reworked "Configure autoneg advertisement via IPC"
 * Got rid of the rather unreliable top speed caching
 * Discarded the forced update of phydev->advertising - note the
   unsupported combination of link modes will be rejected as part of the
   upcoming net-next series
- Simplified "Fix speed and duplex reporting" by getting rid of the
  convoluted as21xxx_resolve_duplex() helper and further improving
  as21xxx_read_speed()
- Rebased series onto latest net tree
- Link to v1: https://patch.msgid.link/20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com

---
Christian Marangi (2):
      net: phy: as21xxx: handle stale link status during autoneg
      net: phy: as21xxx: handle odd firmware on loading

Cristian Ciocaltea (9):
      net: phy: as21xxx: Use the correct mask for the speed status
      net: phy: as21xxx: Correct the 10M speed status value
      net: phy: as21xxx: Fix LED hw control set for unsupported rules
      net: phy: as21xxx: Report the twisted-pair port
      net: phy: as21xxx: Add LED patterns not relying on 10M link
      net: phy: as21xxx: Remove unsupported 10/100 link modes
      net: phy: as21xxx: Restore the LED events reset by the firmware
      net: phy: as21xxx: Configure autoneg advertisement via IPC
      net: phy: as21xxx: Fix speed and duplex reporting

 drivers/net/phy/as21xxx.c | 488 +++++++++++++++++++++++++++++++++++++---------
 1 file changed, 399 insertions(+), 89 deletions(-)
---
base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
change-id: 20261129-as21xxx-fixes-e934adae8841

