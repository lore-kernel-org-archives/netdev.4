Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951272;
	b=c1ETCB8HzODMbC3rapa9QfYVsgWwQ14xtu++RoMLSFJCa1tEqsI5hAF9L38GMUkLVFoy
	 y8uJFrTVlsupTgOs1HPCr35rCk0hlX0dz8cfn8H7l4ywjfXY+BT25WgBXvg3fLwKzuehA
	 r6cqRWuZ96PE5n1rhCr4UGNTTENYlKmud/FcUrbbvCAy1xWxS/VG1I6pTRamGDzqpVJV9
	 /QHZwwF1tzYAHfSQmadbazZQFiU8pnSpEp+5Ixxn63e7enIbJylBkt0VovS+sUNzgvS+x
	 lEL5U8AUJWcQHgMkclkkVj9YspEMlBMkR2v5YcYJ5lackrxMo+nrqcQPQ6UEOn+v7Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951272;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=oIEjPmUYb7cE7YvJenbXoXyTmj1PEu69M/Ff91aBfaw=;
	b=1fqFoVZSr/OchohXTFPsipww0iItfBXAb0uAfop7tOWkSBjFiuXDPh3EV99kOeYWXtbv
	 E/8pDu3aL1wXM+CLgSqp3oq0+oco99E+9Tj1VYy+Z6B+KAlQI2US+RRG70qhaIls/iYsx
	 61Z5P2rClg+FbO1JPFu/lO/wpO8TZDG7Y+uRgKnT0QIxmHTwhPbjH5eWYy6DCLuyY0Mey
	 RpMBxrtvnzARqXtqsp/gOu9JdK7R4e/TbOshU9+a8sGcTW8qiKVzW5WJHacdUhJ1ks5Dw
	 ogcakPPBRXYK1H8VTY80fFD4vbhK5VJYLvnUSri6cYHEEbdlC37q5e+yMFvCI6u4Jkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5817B606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5817B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b335eeb340so4595547b3.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:07:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951271; x=1797556071;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oIEjPmUYb7cE7YvJenbXoXyTmj1PEu69M/Ff91aBfaw=;
        b=aCXqhznTpDXzHw7RmNFXaKKGCzXKIw42iEYnQWcM8TS+ZKSeWkTKv7ntv7BRSc/8EZ
         sXcoUYtkCLEX54sGHEuH3GyZzN+LkgeVUjQpxKbv4/XYQ7IaO60sxUDsPFeaL9gbD6Fu
         aXHXHYPKbD5pMh1OoJbbpy1NvwGywPCtwEktNMl4Z0VQb3thQzVVOcMPt/DHjM/JEeEP
         F/qdXenNYmQ6K5upfANP8kWbOTpXuzNo0l/TBQeJU9/LsDujJQJby94WTfwuBLR4Co0z
         HMVSks7CoEy0CwtfxR0WaAhOXEnewLgwXXKqIbeFLFPOCCyIQ5aOCNDujbfJzzN/WW/u
         NSmQ==
X-Forwarded-Encrypted: i=1; AL+hErFMefQxUjfjWpDOaYYyULlNAjH39tHp+r63YflEo8YGa01tJDlhLvJuRgZQ3pkdbTw6erTLHdc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/guIl0O5wJm94SDcakHNDI0fdY5l6LItPKzM7dadVJC+ILfAj/
	1oRHOikiCteJRnl1Mdbaw/yk0gixLEfRd5f/LwgnOezsYGDdR/av9+SV
X-Gm-Gg: AZFdTZdWH3GCIC0OytlpBXWwEALG5/UroOReg4vM5t7gi78B0DQCfEjrETEsTCmUy+6
	4GzlpI+uyeYkUw7qpTTR4YXRr//pOEmH6oCMlMbjty3536VpgoTLQ3o+QAUB6ikS0zt5gvUz7YV
	4k2PUaW9EcNpKDFRcAqHaH8lrCiD7fXBi9hLawZBwHP3PAg7aVOTKXksa1DasYZ2/+NcJGoUZ9g
	CoNLnODLmwTpt8/2caFaNOASvkG4977H36P2bgU/pDU2zduizlsIhWlTOk4KGL9hyHYqRTPvoa6
	0GBWCvdiYQlBMMFoMpy/I9J335v/gaXxDwmbd0tWCyxVGznDpa0xmAjz9JrypRolPz+qrl1aSE0
	ACBQ3JlFvYg+rjRc2Onz6H+p9fF5nME/u9KSjsyIXrF3YCHl3DW/CVF7nlQfWFADeKUahOrnr3A
	i8CgYki5b9KTAygrX1g/wr7wR/uhWDr5EgubB+Q/rSBm0spoUSoGwzcKwH8y+45319XdHjnNttu
	GUTxpnbRArdpbIuW+OW9xXulyce44mE3Hnxaq8BdJ+u0HOtN3O8ffJUHbftQPDWLvTpi1+97IYr
	r603xr7Xzm1/WhZPRh6DAI6ggNuv0q2hsZeSfTbzgTLoGfw1N4ZLcISQkLxCN4Bu6WVu2oHogjk
	p3WxYn+EX2zjusvvL5/LNFFH/NPiFEXl5RfwOSokYiHBsFNnOF/axEemKN8fOKGjrMimIi72xBl
	lgfrC0Ue+YlcN8fbvyrvxLQTCF
X-Received: by 2002:a05:690c:c057:b0:8b5:6583:a09f with SMTP id 00721157ae682-8b75eb2cbcemr3654257b3.100.1796951271213;
        Thu, 10 Dec 2026 17:07:51 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea60483sm3904717b3.6.2026.12.10.17.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:07:50 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next v4 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Thu, 10 Dec 2026 20:07:46 -0500
Message-Id: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XNQQ6CMBAF0KuYrq2ZaaVQV97DuChlkCpBQ7FKC
 He31o3i8mfm/T8xT70jz3arifUUnHfXLobtesVsY7oTcVfFzAQIhYiKEwIAvzVj67oL11VmrdV
 FaWrNorn1VLtn6jsw92h5R8+BHT8Xfy/PZId33fu3cX649mOaDphEWhGAi5WAHLhAUjXaApWB/
 UCtMZdNRSGVB/HN5ZKLyMEUdQEZZlLJPy6/eb7kMnKrda6sgG1e5j98nucXgzi4xkUBAAA=
X-Change-ID: 20261116-e1000-phylink-9d5ccc98baf9
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The GbE of the Intel CE4100 family (PCI 8086:2e6e) has an RGMII
interface, which can also run as RMII, and its own MDIO controller.
e1000 only handles a PHY it drives itself, so a MAC wired straight to a
switch port fails to probe, and a PHY on the bus never gets its own
driver.

This series lets the device tree describe the link. Patch 1 documents
the node, patch 2 hands a fixed link to phylink, patch 3 registers the
MAC's MDIO bus and attaches a PHY through phylink, and patch 4 disables
EEE, which the MAC cannot do. Without these properties the link is
handled as before; E1000 now selects PHYLINK.

Tested on two CE5300 boards, on a backport to 7.3: one with an RTL8211E
(1G and 100M, MTU changes, ifdown/ifup, VLAN filter and offload changes,
pause, autoneg restart, PHY LEDs offloaded to the netdev trigger), and
one wired to a BCM53125 switch with a fixed link (1G through the switch,
STP). v3 ran again on both with lockdep and CONFIG_DEBUG_ATOMIC_SLEEP,
without warnings: the same tests (VLAN changes on the switch board
only), MTU changes while the PHY was read over MDIO or renegotiated the
link, and three suspend/resume cycles through pm_test (devices), after
each of which the link came back. SIOCGMIIREG for register 32 now fails
with -EINVAL. v4 passed the same tests again on both boards, except the
VLAN changes, in a kernel without lockdep. Wake-on-LAN can't be enabled
on these boards, as the PCI function can't wake the system, so suspend
with WoL and PCI error recovery were not tested.

---
Changes in v4:
- 1/4: Conor's Acked-by and Aleksandr's Reviewed-by.
- 2/4: the link callbacks store link_speed, link_duplex and
  tx_timeout_factor with WRITE_ONCE(), and e1000_update_stats() reads
  the speed and duplex once with READ_ONCE(), as the watchdog now runs
  alongside phylink (Sashiko). The lockless reads in the NAPI path
  predate this series.
- 3/4: probe sets the ethtool wol_enabled flag when the EEPROM enables
  WoL and the PCI function can wake, so phylib keeps a PHY up across
  suspend (Sashiko). Only phylib reads the flag. Resume warns if the
  PHY can't be set up again (Sashiko).
  The MDIO helpers shift the PHY address and register as u32
  (Aleksandr).
- Link to v3: https://patch.msgid.link/20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev

Changes in v3:
- 1/4: dropped "managed: false" (Krzysztof).
- 2/4: suspend, resume and PCI error resume check netif_running() and
  call phylink under one rtnl_lock() (Sashiko). phylink is stopped on
  suspend whatever the WoL setting, so a PHY's state machine doesn't
  poll MDIO in D3hot (Sashiko). phylink_up uses READ_ONCE() and
  WRITE_ONCE() (Sashiko). A failed phylink setup no longer pulses the
  PHY reset (Sashiko). open() leaves the carrier to phylink_start()
  (Maxime).
- 3/4: the MDIO accessors refuse register numbers above 31 (Sashiko). A
  failed MDIO bus registration doesn't pulse the PHY reset either.
  Resume initializes the PHY again before phylink resumes. An mdio node
  without phylink is still refused: e1000's own PHY code scans and
  resets the PHY, so the bus would have two owners.
- Link to v2: https://patch.msgid.link/20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev

Changes in v2:
- 1/4: phy-handle and mdio no longer depend on each other, and phy-mode
  also lists rmii, which the MAC has. The driver still refuses rmii with
  a phy-handle or a fixed-link, and an mdio node without either. The
  fixed-link example says the switch adds the RGMII delays (Andrew).
- 2/4: dropped the bool in struct e1000_hw that duplicated the phylink
  pointer (Maxime). phylink is destroyed after the PHY reset in remove()
  and the probe error path. The phy-mode error no longer names phylink
  (Maxime). Probe drops the carrier before registering the netdev.
  e1000_down() clears TCTL_EN under phylink_lock, and a link-up during
  a reset no longer enables TX again (Sashiko).
- 3/4: the MDIO bus is registered for an mdio node with a fixed-link
  too, and the phy-handle can point to any bus (Maxime, Andrew). An mdio
  node with neither is refused, since e1000's own PHY code would drive
  the bus too. phylink is set up before the bus.
- Link to v1: https://patch.msgid.link/20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev

---
Joseph Telaak (4):
      dt-bindings: net: add the Intel CE4100 GbE
      e1000: use phylink for a CE4100 fixed link
      e1000: attach a CE4100 PHY through phylink
      e1000: disable EEE on a CE4100 PHY under phylink

 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  |  90 +++++
 MAINTAINERS                                        |   1 +
 drivers/net/ethernet/intel/Kconfig                 |   1 +
 drivers/net/ethernet/intel/e1000/e1000.h           |  17 +
 drivers/net/ethernet/intel/e1000/e1000_ethtool.c   |  36 ++
 drivers/net/ethernet/intel/e1000/e1000_hw.c        | 142 +++++++-
 drivers/net/ethernet/intel/e1000/e1000_hw.h        |   6 +
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 386 +++++++++++++++++++--
 8 files changed, 654 insertions(+), 25 deletions(-)
---
base-commit: eaa70393761c84ed0860f2a13dc54836eca039d9
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

