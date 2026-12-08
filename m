Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689410;
	b=LKm5CRXQcjNXzaT0rsjvO4AlAoFftqO0VqkH/7E6y1v/5QRDG2rj1YUomxPuOhIg/sbJ
	 rgS9HZmGyIN/XGjim1WmHoXeVNLboxrA+K3g3evot8InBhoZ4Kdp+nbD2+uoTh2jRlXJv
	 1mc70mMgW7UIhysELRmI9wyBU5rnOpnOXpovnJaA6bjlE6+nZP1gTPmUQ0Mdx6q4Onrn9
	 ZnTarNRnBeHAI6+vUJ4u/f1e3fU3Ij18tAs4zjVI9xvr/ucYMZE4CjJrP2CpE6tsMEwtE
	 1GiIGVD4MN0rD7CHyzs3j9conTRogZtRzykNzL4hyMv3ux08g6J+ZaCwKWkc8CHZotw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689410;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ydVveT/QE5E15AuZHenYtPeL7ppfl5GILLUHUmxM4gA=;
	b=UdjQ1XEdF1j7w41tMJiokVVXRKCD328ExLv1xr5a9T5vzUYdZhYP4GGhoajGkeTxEd5E
	 ZqcJIE/GejpITwdKxkikZ1UOU4RlbL6bhOE06PFIuPzJICj4X49+vVW4oF/vW8pF05UuW
	 KJZST2XmcYRzZpCyIHoi6W7wO/24AeUYrJPtSkoq3AZ7yyz8PtDFIsOAsTM3NhPTrlGUk
	 EmKfumD6WUW7xBHj9gLdjqH/5nqCSU0fCoZY2OPwKjzJ9Bq12gKnSmkgD5qyf54fDKptX
	 5QwQOHxaCsHFP2UOGhO3ENQBpK8mJDMrxYX8h8j/ngsRLC21lo78h8RmIqya1wzdJhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46B6606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94958650b09so312136985a.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:23:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689409; x=1797294209;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ydVveT/QE5E15AuZHenYtPeL7ppfl5GILLUHUmxM4gA=;
        b=Kfvtt7NNMqMYqxGNRNERTtrUi7e67+SPyaBmn0PQmCxCvSUB7SQH5ghB3Hsu6jJ3f5
         FEjHsgZdX0+ldZsim1LKpa2nOUUpKxO+CnAirwJao73bpw21eKKdmX3f+Il8AlBTLD6Z
         ZGYgQw4sSf8ClAAZoSSaOwKyVzwue9mYurASxUdZbBzTlUPlaQESJDCD3PJhf159wQNE
         gNS2wT3kcBOBB2hZQMdhiOcj071JlImDAc65OsRtmPmqNfpXNbzs6q64sqsihN4YnP4w
         P9QxIBU7H2jtAQuiU9RVNEG0T5O+V5YA1lbFagWIb/V3P35F2MTeSRdAydoFH+qrR0TG
         lCEA==
X-Forwarded-Encrypted: i=1; AL+hErHn/YfwF5NiTjAYT92bZkp47SUcHkT62roIivkRYhGf0zHC9xwm586Ua5ss68iknbNBNEkSxo8=@vger.kernel.org
X-Gm-Message-State: APuU4Z96y4h1oF9x7mb4QGerAk1VIEl+hwC7Gx2sUJlhRJptOVSqFDzq
	L0nV5EIfQepA9BiR6X0iSDGCTFmTHoB20w2YQqvsWRanpTbNjMWb50qg
X-Gm-Gg: AZFdTZcAC5Uo3rdqYAX5NbPc00h7WtXf3klWvvjNMp/gK/mw/W+ZKQYk7qkQfwx3Is0
	M225qpOzh7t/bYDwx6W/i89RW68sCfQ+NM+aFD+Pn0BBXzUy+j4gJp3lBrDkDyJCAXBRFZ9KSDU
	LZqIuFs+NKb6JSSPyQoAFeMjUGH4HeFZz/NEU6QJRTBROJhxtrZHqtMfMdI8uNpNqQyoNTqe5zA
	Jr0uZGjI/Lj9z7H7CgOHSfDI1IwHsLOuqG6u2F9htntWhVwl6WreUyNwKXshtkojyCaSCo4s7K/
	hPdJrFxKIf5v95zO/zPXnKZ4l9RkSuhX2zaPXctALtqjVtVhi5zO9RzGM5DOM86LAX8KUZTTKC5
	56yMXW0tP5GhZa4GInVd3SchEUNW4Ul6v5bz13V4S/MoMXMXrx4ItR4oiG/bKPMZ/j+vFhZi9v2
	yIrf1gQOO/9Q3LU//o55KYwZo1lYEI8hEtpA/TQx1vJ3FzHzD4aKYGwLPdutwPxJpuGqwbYson9
	Ny/l5cC8QGCcyB8tGbmfZuG7k5Q6OPKDCtv15naoYBIRigPQB2wgW6sp9h+jtGuRkwDMbM9LZ7y
	EY1JiN1u1dy8x/BH2FDONMG4VcNngKcK7f+t2P96Dr/nQ9zO2gDQUI3W2JkzBjaRgERUmUCe005
	IhHiGKfayQn92AVJu7QjFZCL+i688hs4XXFBeYH38a+iQLoIQ9dWGkGp7QJgTALrvrMytyBXKK4
	eAfVUh87v6M4YW0qQaPe68NJQ=
X-Received: by 2002:a05:620a:4606:b0:949:a254:706a with SMTP id af79cd13be357-94a827d7337mr2046744685a.14.1796689408709;
        Mon, 07 Dec 2026 16:23:28 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4b93efsm1046287685a.20.2026.12.07.16.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:23:28 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next v3 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Mon, 07 Dec 2026 19:23:19 -0500
Message-Id: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/12NQQ6CMBBFr0K6tmamhKa48h7GRSlTqRAgFCuEc
 HehbpTlz8x7b2GeBkeeXZKFDRScd127jfSUMFPp9kHcldtmAoRERMkJAYD31dy4tuZ5mRljclV
 om7ON6Qeyboq+G3Pvhrc0jez+vfhX8SQz7rr9t3J+7IY5pgNGIlYE4KESkAMXSNKiUSg1XEdqt
 K7PJYUoD+IXT4+42HDQyirIMEtl+oev6/oBvR2TFAYBAAA=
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
with -EINVAL. Wake-on-LAN can't be enabled on these boards, as the PCI
function can't wake the system, so suspend with WoL and PCI error
recovery were not tested.

---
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
 drivers/net/ethernet/intel/e1000/e1000_hw.c        | 141 +++++++-
 drivers/net/ethernet/intel/e1000/e1000_hw.h        |   6 +
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 369 ++++++++++++++++++++-
 8 files changed, 641 insertions(+), 20 deletions(-)
---
base-commit: 2c78a44e7cc8b2a45634d0979d8472d55fc8dc3f
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

