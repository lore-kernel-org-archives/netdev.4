Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789359;
	b=Vx6J1M2jbJu/iqChD48l533xhaTurURRGeksNuAeylNSBQKj8elx+7XIk5797w8/gbVi
	 oKDikrHuIiwn2ie5qHtsrKAgo2laG3axgPjhFnPOhgFvPDuE9as75DvsyrVLPimsRmlBr
	 fAoYmO4jeSqvBpkRCzQOsvGX+L7qjJ4Z6xOJfTB+dUf9b6h7s07fTTdd853zWEUreyp4B
	 6SujVOuRUOieg0zqJoWcndvgaEtQ8ZWP1KSgo699EQnH9OC2lWZaC1bQQm9ENtc0attJB
	 bjbyhBOjs1MpXbkFDXUfiNdec0EgTm4Ahnvam0T0kMkN++2wVU4eqLlKkZu3DTdDg0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789359;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=Cf0vqIfV6GKIf1z70b6niuIw1qX6YpP861H+xt1rCIM=;
	b=X6khS97RJGWOAHseYjg6ps9HN8CkWs03yrvBYML1wvIyHML2sT5k/AQ1OyFBIbuY7gu0
	 WMzoisUiSAcZiOUp5UJM+rifA9t+qaAaVu75bllnsSEyPKQUEIBMvaIT3egi/uzUr2A53
	 Ux+ZFRe5IVtSrBo74gAKowFJ1JtTPGu/2hgXxNjEIYX9X6ryM83RCKHngkMcl9z/raZ2a
	 vXIPA9i1u15vructGUkdgu/tVlvNW+/69fkRdJktpFr+EJMzfH5ETWtwqCgRWC7OoxqSx
	 YL6YAYtVfj+yjMzjwpIUB16/ifRLIH1xR/Uu61rECmfIV5PufkHlP24d0xjkyjLxXOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=flGoxRpE;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDD7606A320;
	Wed,  9 Dec 2026 04:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDD7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=flGoxRpE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789357;
	bh=W0VRgM7WRlwRsguVEJY+270nKeQIDIi5bLsQEHoo7UQ=;
	h=From:Subject:Date:To:Cc:From;
	b=flGoxRpEs6Ob+ZQvVo/HGLleW9F9av+MfXBOlNxmmOy0dcxQzCNboPJ+4yu9xEJYB
	 x9VFu4d1/MoUKIvq7U4ofJ0BKmDXBoWz9QTVxs/dE9kPnwrxdI18hSVeaZB8Jm6dmr
	 xi/yQCigptRwLgqkrMBYlzJJbih/JroC9xjfiCgH2+yJgSOxsOEU+Go8dn3OS/m0U/
	 tU3ZUQRRmiSGpxar3TXJ/6fLB6ls1+u/k6FTtZkcqJKilX/jIcIIt086ommPWHiMxs
	 srQDf9CMYldCgpaz+uvJmNubIeSdxTgyz2iqFXtYZxghVqpp/T30sUZ89ltc7Y6Qdt
	 QQplXYJfkcX6Q==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1AEE117E3A7F;
	Wed, 09 Dec 2026 05:09:17 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Subject: [PATCH net-next 00/23] net: phy: as21xxx: Provide support for 2nd
 PHY gen (AS22xxx)
Date: Wed, 09 Dec 2026 06:09:01 +0200
Message-Id: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/0XNTQ6DIBAF4KuQWZdUqD/IVRoXqKOlidgCGhLj3
 UupbZcvM+99Gzi0Gh1IsoHFVTs9mxjYiUB3U2ZEqvuYgWe8ZDyrqXKchRDoiIbTsmKiKAaOouI
 QKw+Lgw5p7goGPTUYPDSfi1vaO3b+vXb8WnwuUfRH4QdKkjjG/1yapVhfctUrFCJnck1kqxzSb
 p4m7SX5kudJaQPNvr8AG8HV1eAAAAA=
X-Change-ID: 20261209-as21xxx-gen2-671855f2e872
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

The AS22xxx is the next Aeonsemi 10G PHY generation.  It shares the
firmware loading sequence, the IPC transport and the link and status
readback with the AS21xxx.  However, it differs from the AS21xxx in a
few ways:

- Exposes the generic PHY ID 0x7500 0x94a1 instead of 0x7500 0x9410.
- Keeps exposing that ID once the firmware is running, instead of
  switching to a model specific one.
- Supports 10BASE-T, but still without half duplex capabilities.
- Requires cycling the DPC FSM for the DPC configuration to take
  effect, while not needing the PTP clock to be enabled.
- Drives the LEDs through the firmware via the IPC SET_LED command,
  instead of exposing the vendor LED registers.
- Can swap the MDI pair mapping for boards routing the pairs in the
  reverse order.

The series is organized as follows:

- Patches 1-2 add a .validate_aneg() phylib callback, letting a driver
  reject advertisements it cannot honour before they are applied, and
  use it to refuse those that cannot be described by the top speed the
  firmware takes.  This completes the autoneg advertisement fix in [2].

- Patches 3-7 harden the LED index check and the IPC mailbox: reject
  out-of-range LED indexes and odd payload lengths, do not write the
  reply to a NULL buffer, write the payload under ipc_lock, and handle
  payload write errors.  These were part of [1], but were moved here as
  they do not fix any reachable issue and need no backporting.

- Patches 8-10 are minor cleanups.

- Patches 11-16 prepare the driver for multiple PHY generations: add a
  macro for the driver entries, switch the generation independent code
  to the aeon_ prefix, describe each entry through driver_data, make
  probe generic with a post_fw_setup() hook, and move the LED register
  access behind generation specific LED ops.  The LED patterns also
  ignore the link speed rules the PHY does not support, so that they
  remain selectable through the netdev trigger.

- Patches 17-21 add the AS22xxx support, including the DT binding
  update, the LEDs driven via IPC and the reversed MDI pair routing
  described through the common enet-phy-pair-order property.

- Patches 22-23 are RFC, as I am not sure about the approach: when a
  reset GPIO is described, phy_detach() asserts it and wipes the loaded
  firmware, leaving the PHY unusable once reattached.  Add a
  PHY_DETACH_NO_HW_RESET flag letting the driver skip that reset.

Tested on two distinct Airoha AN7583 evaluation boards, one with a Gen1
(AS21010JB1) PHY, and the other with Gen2.  Both running a 6.12.94
OpenWrt based kernel.

This depends on [2], which is the second revision of the fixes series.

[1] https://lore.kernel.org/all/20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com/
[2] https://lore.kernel.org/all/20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com/

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
Cristian Ciocaltea (23):
      net: phy: Add .validate_aneg driver callback
      net: phy: as21xxx: Reject unsupported autoneg advertisements
      net: phy: as21xxx: Reject out-of-range LED index
      net: phy: as21xxx: Do not write the IPC reply to a NULL buffer
      net: phy: as21xxx: Write IPC payload under ipc_lock
      net: phy: as21xxx: Handle IPC payload write errors
      net: phy: as21xxx: Reject odd IPC payload lengths
      net: phy: as21xxx: Correct generic PHY ID in Kconfig help
      net: phy: as21xxx: Constify led_supported_pattern array
      net: phy: as21xxx: Drop redundant goto in match_phy_device()
      net: phy: as21xxx: Add macro for PHY driver entries
      net: phy: as21xxx: Use aeon_ prefix for generation independent code
      net: phy: as21xxx: Describe the driver entries in driver_data
      net: phy: as21xxx: Make probe generic with a post_fw_setup() hook
      net: phy: as21xxx: Move LED register access to aeon_led_ops
      net: phy: as21xxx: Ignore unsupported speeds in LED patterns
      dt-bindings: net: aeonsemi,as21xxx: Add AS22xxx Ethernet PHY
      net: phy: as21xxx: Add Aeonsemi AS22xxx support
      net: phy: as21xxx: Drive AS22xxx LEDs via IPC SET_LED
      dt-bindings: net: aeonsemi,as21xxx: Allow describing the MDI pair order
      net: phy: as21xxx: Support reversed MDI pair routing on AS22xxx
      [RFC] net: phy: Add PHY_DETACH_NO_HW_RESET flag
      [RFC] net: phy: as21xxx: Avoid firmware reset on phy_detach()

 .../devicetree/bindings/net/aeonsemi,as21xxx.yaml  |   44 +-
 drivers/net/phy/Kconfig                            |   16 +-
 drivers/net/phy/as21xxx.c                          | 1161 ++++++++++++++------
 drivers/net/phy/phy.c                              |   11 +
 drivers/net/phy/phy_device.c                       |    8 +-
 include/linux/phy.h                                |   21 +
 6 files changed, 889 insertions(+), 372 deletions(-)
---
base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
change-id: 20261209-as21xxx-gen2-671855f2e872
prerequisite-change-id: 20261129-as21xxx-fixes-e934adae8841:v2
prerequisite-patch-id: 6ec8ed5fe417324bd0d1db5012f7bc57866a6aa2
prerequisite-patch-id: 3ef3ef59304ead1db01b3ecf3c7b73b6706b941a
prerequisite-patch-id: 74171cd58357e592c743ced90bdeb6834ce25820
prerequisite-patch-id: d7781eb6ca78e434b03d065114094c4709653c3f
prerequisite-patch-id: 128ba8b8633361af1cd9c95e77b9ddf6b496e190
prerequisite-patch-id: 1bb94582ecdfc51bc58a3b46ded3291bdb04ecdd
prerequisite-patch-id: 61367b11586697036b5a20af75c9386afde70122
prerequisite-patch-id: 5b303e3bbc67f14ec2cb05da25bd6c6bff79df5e
prerequisite-patch-id: dc944934178e25df983bb3621a23626154bd20f7
prerequisite-patch-id: b3fd81094aac539fc5124c8bdff62ad5c7dcde6a
prerequisite-patch-id: 6903bc537175d776f32db224d1d20c8c98751894

