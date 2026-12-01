Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109685;
	b=S+m3dImc4pSckJPWqIS1QzCTtCecm5m4fsWpDhs2s63B0AVYLwn7kJlXXoPiQ77HqzMz
	 +8+RijHfdFx3go9yZqqqCkTXwjQXKsgf2JNb+9m0fhmn/zZseC9k7bdAtv9EnTh61fw5Q
	 yakBxNLes0cPbEheW8DftqmdGwHj8TocWgRQ5m8rS9EBFvR1nxVg4Vtu7LEt64ImuaEsM
	 a0nyRczoYmjGwlZUf8fadlJQBCkD7Wz+20OlVrLsDXgtgvaCoA07A/g1HAINp0atyjPVp
	 BFuiI0FJ+MzJTJHKrQahBCiNAlDFkgIuG7qJv0+i9aQOgMf7trepdt9CMyZaiSXZBrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109685;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=IzitqabT4xo8fn0p+sgK+x6+BYhgdHNUAWdDJ8HLQxs=;
	b=3ZyzvflWwJxwtsutZcWVIJZwUZezFyPvJnrpFJoLt8YeVrRDOG2ttdSlPmifnOjgWPWh
	 AHMMZoXeNj2LZUr+hfuIjHE12RiUnQHLsxHp7oj3Eem82On/pkkERApEmOmTN8USw9odz
	 +/LxHOp+JoH/5nH9sMDpymz4IYO8AbogDMvBJAkoLZaM5JMfJ8ls2ZCfO7m8fb99vPF3y
	 LcMPEuKYqncu6Zgekd7OzrTlFzERkS7twGh/qYCxw+tPgP0+C8M0COmR9ACwTGCBS+MlI
	 1VXbSR3yJ8SU4W7n3AwEovVD9ZyHTfYAXCtRArNBT1xBUmQ90X/wf3CQ6rCh0x6KLfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE42606A68F
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 07:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE42606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4d6981c67so76817697b3.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:21:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109682; x=1796714482;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IzitqabT4xo8fn0p+sgK+x6+BYhgdHNUAWdDJ8HLQxs=;
        b=LjRpuUo1NdiZiKCPrMS2IhErR0jVKOcyYIq1Oacl9uzVshokDI0ML76Sk7zpVYCbKm
         XhFLnzVqBx7c9smNtvHtDC4Cu2I8Xk03X6pZLlwZjWrDBh8uFeXTsgTP6SCDuUmcWHGX
         PdTik60OA7Je07zEGiV+1tq0nyyhzJzJFMV9fe7ffAej76YvXsCcB+A15JCQKKLXTP5I
         lf1b3h+eh0qxISCMMaOT68i3X6L2PSvkLxhuSX0GXgVp1jKhWKazoXoKEcOVIteUbMFY
         tfyIgI4SDubyEDlC3bBCYYSehsBoejSfLKfOA/wY1rjayu+o4VPOT15DaMWa+jZCjseG
         z8lA==
X-Forwarded-Encrypted: i=1; AL+hErHx2uKK64I8VkSeIF83MywMkExdOQWJTGvjwl8GuRythdJxdeS8d9VngSN2HDq8oPcC0ojlAIk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PBJJekQB07JelSdNkbCB7DzoWet/EYhLTz436N0NhySEwLqps
	snJjpKiBjd5PVwXedvrLgtdZeWTsFyhwcZOLTYy0wTbuTEnQuRvuTkBa
X-Gm-Gg: AZFdTZeysoJiMSH0k9QU5KBs7XttLR0KG1U17LpzQti9zcLA1A1FV5jeO84bpPCR8HT
	HU+xhiebUrsbnH63RG9gs53lrPQzs2351BjDjdNPy/8XOqguxLHptHrx7Zt8O1a/2p6UM4SZiOW
	GS+659vNAT8nSycdvEtApsQZAU2UrvTtf86dj+NFHifUt7M/MpkOt/uUl3vihfd9oB9Hy1WaxJR
	sZwChy0dToipKYn0tDKkF2NX83vuInqIrUzSJdeQKopMh23K/jqTkhLB6SYo67jQDIEhRrc0fgK
	oTmE2yrdf8vYpXdJ4KLXq5d9bJtlR2HroOBo4VC2RLXY6CnvJwAo3JVI4Z3uzlo/1faFlZlAYoX
	lOzUgsnapI1kZ10l5urezosHZyKzy/RxX4ieuzzCufiQujFRwbx2/VFXIdOxiRG7ank1CcftIAp
	d0cK8sQZEqYu9Zs3+I9Xqtl9hiuXZ6B2M6rxhKdnl3i89Xjta1PcqXzwNMYla76BUdUA3BkZj/4
	iPShjP01HmR5YDPavkxm6lMTrldz97ZlSGxC6tbGL0MWdDjSCJPbFtnT9ibFq18klnulyDIrMm3
	mTni2pGclGFwOyroYNomq/NiJGQLTbWmJClfhiY27cM7rS5r0W7g129L1oRKyEmshYC6XP8J1Db
	useKFfSdDpePHCsMGfhMa+5CaTj5AyRYRuI0ZFVaVuQG31jcIelvlGMkmtU+xXjR+gcPfn0ne17
	g1UV9KVAczUANrP0IbAF5cUjg=
X-Received: by 2002:a05:690c:6d87:b0:88f:ccf7:25d9 with SMTP id 00721157ae682-8b520504b49mr194480457b3.60.1796109682090;
        Mon, 30 Nov 2026 23:21:22 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028c7f5sm141501177b3.12.2026.11.30.23.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:21:20 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Tue, 01 Dec 2026 02:21:16 -0500
Message-Id: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMwQ6CMBAFf4W8s5t0SSTWXzEeYFlglVTSomII/
 27F42QysyJpNE04FyuivizZI2TgQwEZ6tArWZsZpSsrZq5I2TlH0/AZLdzJt0cR8aem7jxyM0X
 tbNl/F9h7pKDLjOvfpGdzU5l/O2zbF7/KnS97AAAA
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
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The GbE of the Intel CE4100 family (PCI 8086:2e6e) has an RGMII interface
and its own MDIO controller. e1000 only handles a PHY it drives itself,
so a MAC wired straight to a switch port fails to probe, and a PHY on the
bus never gets its own driver.

This series lets the device tree describe the link. Patch 1 documents
the node, patch 2 hands a fixed link to phylink, patch 3 attaches a PHY
on the MAC's MDIO bus through phylink, and patch 4 disables EEE, which
the MAC cannot do. Without these properties nothing changes at run time;
E1000 now selects PHYLINK.

Tested on two CE5300 boards, on a backport to 7.3: one with an RTL8211E
(1G and 100M, MTU changes, ifdown/ifup, VLAN filter and offload changes,
pause, autoneg restart, PHY LEDs offloaded to the netdev trigger), and
one wired to a BCM53125 switch with a fixed link (1G through the switch,
STP). Both also ran with lockdep and CONFIG_DEBUG_ATOMIC_SLEEP, without
warnings. Suspend/resume and PCI error recovery were not tested; with
Wake-on-LAN enabled only by the EEPROM default, phylink does not keep
the link up across suspend.

---
Joseph Telaak (4):
      dt-bindings: net: add the Intel CE4100 GbE
      e1000: use phylink for a CE4100 fixed link
      e1000: attach a CE4100 PHY through phylink
      e1000: disable EEE on a CE4100 PHY under phylink

 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  |  90 ++++++
 MAINTAINERS                                        |   1 +
 drivers/net/ethernet/intel/Kconfig                 |   1 +
 drivers/net/ethernet/intel/e1000/e1000.h           |   8 +
 drivers/net/ethernet/intel/e1000/e1000_ethtool.c   |  36 +++
 drivers/net/ethernet/intel/e1000/e1000_hw.c        | 135 ++++++++-
 drivers/net/ethernet/intel/e1000/e1000_hw.h        |   7 +
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 325 ++++++++++++++++++++-
 8 files changed, 591 insertions(+), 12 deletions(-)
---
base-commit: eacacbbea61ffb13e053f9dca732f007b924ef8a
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

