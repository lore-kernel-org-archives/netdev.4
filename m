Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405747;
	b=gmosUZdLRawmEVBwl401LxA+1ajD6jyc513EGxT/SptbyEZtPoXT1FZi0YBHej9hPCdh
	 wI5XHQuID8XTwxSh4pFefZj94sITK58oKFIp1IXdGRzGkzS3EwJS0+UJK0/9mnKuhQwLr
	 KimQN7HuKAFR6Sfs8EWmF1Ue4J1lbaNFtEyjhC2FI1cJ6JKdjkI7OI228tqUOPf/6XsRx
	 lXNCvoKxqF2+WiRntqbDI+KjnfKLIr7FhNbosYluHKtjK4CPCT9bO2+NrKFvCVCpenVIG
	 3XE5KchJyRfRj9tyu/XXDZPZRKgOQL/+ubmiQc6/BclIDEnACVIw+MToRPiAF3zx1sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405747;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KtMFsiYa4uL84cWcTJOKREX9ox/NyMQv2mJ4Sh0TH7E=;
	b=wabmUGrxxYQa2D3yATUfJDION+CWCoQVn58Djzsze5wZ5025s0oFW6bz1eKReXIv6xtr
	 D9ZeFRbFDK6z3CrXXJrRruf51CMvBk1zY3ryyQtBtdLmFXWKdancaTBzLNeGS9UeGjz/d
	 EPdOgd1LYePaM5E+Iko+Yczuz1xgYl9/v/uammE+A5UyGu/wj+IIxlerNlzefUxyIU39u
	 Ae9z7NvkVUhAl3ePebL3WT0MXuXIeQoS5P5raYS66Rw9g9ssagsBI2lp74qnxJZ5zOsir
	 n2FEWmykDz4/HgrhwSTH2v/zh3jUeo7a/sgGe94L/FfIXyDzvJsLeC8cgYwTQ9aK6jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F58606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F58606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921e7e4b493so17483796d6.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:22:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405746; x=1798010546;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KtMFsiYa4uL84cWcTJOKREX9ox/NyMQv2mJ4Sh0TH7E=;
        b=dq4kQJcatr6m3UXhplMhK41WKMsVtYRxweH/oULM2W7FbfalwsZUc4nddbVRrEGdvv
         XD17OZMvcrzy3lojrn149lr/xRWDF5303zCIgcTG5XqbezKh32y4WlwFS5lQL7GNDLbD
         Wwhkc9LXGxVzTqNY0juqmgnobfuHkAP4T82R/ekGc0AvMO7i5aooiIYVQPTeiI8cFfQa
         oB2Qdkyr/MWZ+9FDxplj1QP0T0BifGGruUEOvj//KJysGafb03T46w5tJapBEqUInBpC
         HFmzLQY83LfMn085mK0TH60gsXQOpttiukhj8POfOahmp4eBWx+ni2r9Hd7kB1324loG
         k1jQ==
X-Forwarded-Encrypted: i=1; AL+hErHkc3kPnL5ShKw2pj1UATJEelagEcIwjsizhlq0gfVrI9cN5Lzgwgd53Do86h5w/JZkeQrJKtI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5vrPrLgmftOnPetftzJBoBf95ssHg0F51VOm3oc5nUCvJUTMd
	lBjd7f0BW7wzu55qC7mFiM1GUyAcpFFg70THOrRgE4atHJGtWqc7b8/7BFMaZ/sQ
X-Gm-Gg: AZFdTZc7xE/yMc6EXTBX7f+6pw5ZzH2UWj4vq5FZ8gTXCcI4AjY9J2USf9krPz21sB9
	qxy5UUtLIPtgjGk7WY7uk50erFG/Z5t+VgSH4liiSzuSgbouYnFL/S5E8J/wGILz2lv/PaXO3z+
	mgyIGCl5d0s3YbKM/Estht7c54QpP5pgtfXj8UkcwqqXEygBjZyt/6wLLp7nJEtGaW+IiOJr6lY
	3BIjay35E6OFuWgCqFh9KtRCrGeCkq+e+5QB4huprRsNtNWoieaiMfBB5RQ4Uoj1fZbmpXd7alB
	I2tQPkxeODIfmQSF2NNHOk8nktxKih+nd4Xk1f3jlvOyeIKeWrl+KX579f58AL67reFp6KshuyS
	uxzS5rJxsfk4BIIGmX7UiynA8d3K6wxALHL2n0rdzEhAkEyUDiUqtxsr+aN/qrQrElMH3MT82CM
	uWN9VO/kfY9eeLjXhhgsSzRilPzwpFe2cH3ANRRBwfaomjd9glPImc3aIXaHeRSKrpsaJK62mtA
	wYirlpOlzbmnWAUQg1/i301SHl8Vt/PNiJHnLWa4sANSaqDFMijq/eitGk5aAsGZEt3TzMNO/Mw
	WHTmigY0OFRPrNCRlSr9B8rfsIrjWetB0YFlvsLMZvUMcWZSf3wTCR7k052cI8QHj1emTWKDT3K
	iM15OT6AnmdmXomQG2DJSQh1sUWPmfQ+dvgZvCjCtaKOSUTESeBI30TZQrz6O8J0TnJObzds1oL
	FrgNI/aEdZtH5g+z9F6vPy2NqDVX6GvFTlwGPS8/B/htmXKA==
X-Received: by 2002:a05:6214:3f92:b0:90e:96a9:4c5d with SMTP id 6a1803df08f44-924368034c3mr27551636d6.15.1797405745619;
        Tue, 15 Dec 2026 23:22:25 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581e516sm12852896d6.27.2026.12.15.23.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:22:25 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next v5 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Wed, 16 Dec 2026 02:22:20 -0500
Message-Id: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XNQW7DIBAF0KtErEs1AwZDVr1H1QXGQ01jOZFxa
 aLIdy+hG9dZfs28/+8s0RwpsePhzmbKMcXzVIJ6OTA/uOmTeOxLZgKERkTNCQGAX4bbGKcTt73
 y3lvTuWBZMZeZQrzWvncWf0Y+0XVhH3+X9N19kV8edY/fIablPN/qdMYq6ooA3K1k5MAFkg7oD
 WoHbwuNzp1ee8q1PIstl3suCgdnggGFSmr5xOWWt3suC/fWttoLaNqufeLNhiPseVO4aaxz4KA
 LSvzj67r+AnRYHVKEAQAA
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
VLAN changes, in a kernel without lockdep. v5 ran again on the RTL8211E
board with lockdep and the hung task detector, without warnings: six
suspend/resume cycles through pm_test (devices), after which the link
came back and carried 1G traffic. Wake-on-LAN can't be enabled on these
boards, as the PCI function can't wake the system, so suspend
with WoL and PCI error recovery were not tested.

---
Changes in v5:
- 2/4: READ_ONCE() for link_speed in e1000_set_itr() and
  tx_timeout_factor in e1000_clean_tx_irq() (Sashiko)
- 3/4: hold the PHY's lock around phy_init_hw() on resume, so its
  interrupt handler can't run during the reset (Sashiko)
- 3/4: FIELD_PREP() for the MDIO command fields instead of the u32
  casts (Andrew)
- Link to v4: https://patch.msgid.link/20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev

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
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 398 +++++++++++++++++++--
 8 files changed, 664 insertions(+), 27 deletions(-)
---
base-commit: 7a58d2a78dcc87d7cf728cd4e6c11cd25db2c6ef
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

