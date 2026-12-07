Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629714;
	b=olpX9cJgawE5Oil+F2r0djoKSrHHQN2tKm4CjvldNKW5nKezW91MXUh+nTJfDaMgMqXo
	 klBjsRhwEh1VkR7m00FvSEUxb7gPH7PGwTTGwts6heaLvVxuJ9v63UIFpygSb9qEEO12V
	 cXfW54coM8yvTW1YMWW0re77qX42WD8xTfpEz2WwSUtmRefiXbFEL+N+rHpSCbybN/bwE
	 oHKtGeiNbgmPGIc0OU3Bnop9RK3lU/lOUZrUP4e4rFoh4/vyFUlaCjr8bB2+wLAfdatJi
	 WYrWPS78e8IrkyPVyT0/FEHv7KhE85xNoYtM3ZzgZ6HETIzj64NUAEQlDMGgjqAzLyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629714;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=O0PXsHpr9ugTJSVxj7Ja7jr3y9aNSUofeWFrPY2smlY=;
	b=Of2McgtLbqDYpvx6aaAFL8++KL0Nk0n80Aniq0l84dq6SkavSjzo1iOuE5nh1Nu2V0vN
	 txRLwPAm0Jrv3UgIUA/Y7sshDD7QZOZNB2gak39sTPAGI5vcxJH4T2/4lEVHxGDccdl2k
	 V9wexdyCMtfrQanIdNQcheM3o5L5jdJPAHf7VK999azMM4g3aJmg0M/yQs3ZcfDT2DIzR
	 bdeGToITVcf2r/O7rS+SRLLmNzVXS9K/BBbaaBzkE3f2skC73Hmi0zqHygNC4PWhqJkJs
	 oFDtKz8pSLmIDst5zd/XsZVgJ+srAXUIgdrUQ47216GWezfKIVFHh7fRICuOb3Mn4uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=0HAnCj2M;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1A7606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 07:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E1A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=0HAnCj2M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796629713; x=1828165713;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Z6iW0FkxUf7Dp9suiVCaupf53PgKEVu62HKOziQZK08=;
  b=0HAnCj2MIKjHUI01q8g1CsOqcjDiRdnn+9/6j1H7EDefh4G1eZWG/SYI
   sjCR8RZAnya2yhRvgrnReV/em5HqqR8Q9Y45plKt9um4R4JdS+L6z22TN
   kGHxxJR/9HSr92IAwR4IYXckhqI6GabaGaicWjTMGFvLhzvPg5WYoNxI6
   Uj5hxzjnKMuqvGotLJvZo/UFrknibEYqz4iM14B+HaTRoDGZB9st/5aZM
   vqd96jIF6TO30iY6sqYqV9ElIKwp4wgYhOKxubes83DiNifeXsgCF128w
   a0GN1MRYwQoQ1F+mPqcwWP19phvhGlpmWCQ78sFh1wsSGOpyFmLsI9RW0
   g==;
X-CSE-ConnectionGUID: d7U+yJmTQ5G65XMZaDan5g==
X-CSE-MsgGUID: OXQOk7nbSVmpNQAjC9+/Tw==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="66549146"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:48:27 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 00:48:26 -0700
Received: from che-ll-i17164.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 00:48:22 -0700
From: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>
To: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
	<linux@armlinux.org.uk>
CC: <netdev@vger.kernel.org>, <UNGLinuxDriver@microchip.com>,
	<Parthiban.Veerasooran@microchip.com>, Parthiban Veerasooran
	<parthiban.veerasooran@microchip.com>
Subject: [PATCH net-next v5 0/5] net: microchip_t1s: fix collision detection on PLCA status change
Date: Mon, 7 Dec 2026 13:18:12 +0530
Message-ID: <20261207074817.735437-1-parthiban.veerasooran@microchip.com>
X-Mailer: git-send-email 2.43.0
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
Content-Type: text/plain


In a 10BASE-T1S multidrop network, the PHY can autonomously change its PLCA
state based on BEACON availability. The existing collision detection logic
only synchronized CDEN on explicit PLCA configuration changes, leaving it
stale across autonomous PLCA status transitions.

This series fixes that gap by tracking PLCA status changes through the PHY
interrupt path, providing a polling fallback for PHYs without a routed
interrupt, and improving collision detection and link-status handling for
LAN867X Rev.D0.

The OA TC6 MAC-PHY SPI driver delivers the in-band PHY interrupt to phylib
through a nested virtual IRQ. LAN865X enables this path for its internal
PHY, which has no dedicated interrupt line. This allows the PHY driver to
receive PLCA status change interrupts through the MAC-PHY SPI interface.

For LAN86XX PHYs, collision detection state is synchronized across explicit
PLCA configuration changes, PHY interrupt handling, and the polling status
path. A per-PHY mutex serializes collision-detection control updates
between PHY configuration and interrupt handling.

LAN867X Rev.D0 uses its hardware CCMFC mechanism to autonomously gate
collision forwarding based on live PLCA_Status, avoiding the software CDEN
toggling used on older revisions. Its link-status handling also accounts
for the optional PRSCTL1 CSMA/CD fallback, selecting the semaphore source
when the PHY can autonomously fall back to CSMA/CD.

Previous submission (v4 RESEND):
https://lore.kernel.org/netdev/20260929125928.611784-1-parthiban.veerasooran@microchip.com/

Changes in v5:
Addresses Sashiko AI review feedback on v4 RESEND.
- Patch 1: Read PLCA_CTRL0.EN directly from hardware in
  lan86xx_update_cden() instead of using the cached priv->plca_enabled
  field, eliminating divergence after suspend/resume with power loss.
  Remove the now-dead plca_enabled field from struct lan86xx_priv.
- Patch 2: Add phy_irq_dispatched bool to struct oa_tc6 as a shadow of
  the hardware mask bit, preventing redundant mask_hw() calls across
  multi-chunk SPI transfers and double-dispatch races. Reschedule the
  PHY IRQ worker on unmask_hw() failure to self-recover from transient
  SPI errors. Gate cancel_work_sync() on tc6->phy_virq to avoid a WARN
  on drivers that do not set OA_TC6_PHY_INT.
- Patch 3: Add Cc: stable annotation to Patch 2 as a machine-readable
  prerequisite dependency. Replace "critical" with an accurate latency
  description in the commit message.
- Patch 4: Explicitly set CDEN (bit 15) alongside CCMFC in
  lan867x_revd0_config_init() to handle kexec from an older kernel.
  Drop PSTC monitoring from lan867x_revd0_config_intr() and
  lan867x_revd0_handle_interrupt() since
  lan867x_revd0_update_link_selection() is a no-op on PLCA status
  transitions; CCMFC handles collision gating autonomously.
- Patch 5 (new): Fix use-after-free in lan865x_remove() by moving
  cancel_work_sync() after unregister_netdev(). unregister_netdev() clears
  IFF_UP, closing the race window where ndo_set_rx_mode() could re-queue
  multicast work after cancel_work_sync() returns.

Changes in v4:
Addresses Sashiko AI review feedback on v3.
- Add a polling fallback to synchronize CDEN from the live PLCA status for
  PHYs without a routed PHY interrupt.
- Serialize accesses to the collision-detection control register across
  PLCA configuration, interrupt configuration, interrupt handling, and
  status polling to avoid races.
- Preserve the tri-state semantics of plca_cfg->enabled, so an ethtool
  request with the attribute set to -1 does not unintentionally modify CDEN
  or Rev.D0 link-status configuration.
- Fix the OA TC6 virtual IRQ masking path so disabling the nested PHY IRQ
  also masks the in-band PHY interrupt source, and retain deferred dispatch
  to phylib.
- Enable the OA TC6 virtual PHY interrupt for LAN865X and clarify that this
  completes the collision-detection fix for LAN865X. Add the corresponding
  Fixes tag.
- Update LAN867X Rev.D0 interrupt handling to use the cached PLCA enable
  state and current CSMA/CD fallback configuration instead of re-reading
  the complete PLCA configuration on every PLCA status change.
- Preserve cable-test polling when the Rev.D0 PHY interrupt path is
  enabled.
- Clarify the Rev.D0 CDEN/CCMFC behavior and document that CDEN remains
  enabled by default while CCMFC autonomously gates collision forwarding
  from PLCA_Status.
- Correct commit-message and register-comment details identified during
  review.

The LAN865X fix depends on the OA TC6 virtual IRQ support, so the series
should be applied together.

Changes in v3:
Addresses Sashiko AI review feedback on v2.
- Patch 1: Synchronize CDEN with live PLCA status before unmasking
  PSTCM, closing a window where a status change could be silently
  dropped. Use phy_interrupt_is_valid() instead of testing PHY_POLL
  alone. Treat plca_cfg->enabled as tri-state so an ethtool call that
  omits the enable attribute no longer disables collision detection.
  Factor shared STS1/IMSK1 sequences into helpers reused by patch 4.
- Patch 2: Replace dummy_irq_chip with a proper irq_chip implementing
  mask/unmask via bus_lock/bus_sync_unlock, closing an interrupt-storm
  risk. Select IRQ_DOMAIN in Kconfig. Defer PHY interrupt dispatch to a
  workqueue so the chunk-processing thread stays independent of
  phydev->lock.
- Patch 3: Add Fixes: 78341049fbcd, since this patch is required for
  the fix to take effect on LAN865X. Document that CDEN correctness
  relies on the hardware reset default.
- Patch 4: Give Rev.D0 its own config_intr() instead of branching
  inside the shared one, so CCMFC-owned CDEN can never be touched by
  the shared resync. Skip link-status updates when enabled == -1.
  Correct the AN1760 -> AN1699 reference. Resync Rev.D0 link status on
  interrupt (re-)enable, closing the same dropped-edge window as patch
  1. Account for Rev.D0's autonomous PLCA-to-CSMA/CD fallback
  (PRSCTL1): force semaphore mode when that fallback is enabled, since
  PLCA_Status is meaningless once the PHY has already fallen back.

Changes in v2:
- Patch 2: Introduce OA_TC6_PHY_INT quirk flag to guard the virtual IRQ
  infrastructure; PHYINT is optional per the OA TC6 standard. Move
  oa_tc6_phy_irq_setup()/oa_tc6_phy_irq_teardown() into
  oa_tc6_mdiobus_register()/oa_tc6_mdiobus_unregister(). Populate all
  mii_bus->irq[] entries with the virtual IRQ before mdiobus_register()
  so phy_device_create() picks it up regardless of the PHY's MDIO
  address, keeping mii_bus->irq[] and phydev->irq consistent.
- Patch 3 (new): Pass OA_TC6_PHY_INT quirk flag from the LAN865X driver
  to enable the virtual IRQ infrastructure for LAN865X.


Parthiban Veerasooran (5):
  net: phy: microchip_t1s: fix collision detection on PLCA status change
  net: ethernet: oa_tc6: deliver the PHY interrupt to phylib
  microchip: lan865x: enable PHY interrupt via virtual IRQ
  net: phy: microchip_t1s: fix collision detection for LAN867X Rev.D0
  microchip: lan865x: fix use-after-free in lan865x_remove()

 drivers/net/ethernet/Kconfig                  |   1 +
 .../net/ethernet/microchip/lan865x/lan865x.c  |   6 +-
 drivers/net/ethernet/oa_tc6.c                 | 237 ++++++++++++
 drivers/net/phy/microchip_t1s.c               | 340 +++++++++++++++++-
 include/linux/oa_tc6.h                        |   3 +
 5 files changed, 573 insertions(+), 14 deletions(-)


base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5
-- 
2.43.0

