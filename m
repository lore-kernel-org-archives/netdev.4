Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278434;
	b=UFLY3fxpLnXGeRH7kuK9mEOwLiFwSPLrcY6KvhL4JRihXMP4b6L6l6Akcho4HD7cNWi9
	 t5zAUrjUEj8Mz0xXclA3YESitZRL+L09uIB0/OYoPoH6sy0CKKPeAJ2XLamBMvSLeF4HJ
	 U+p6sstb/fjXRtb0WmZzc5ZfLo1I1t/BFnZYidu6Go2Zv5ROPA+VkaA+n+9qqUIXkRxPV
	 LWNhywspFgkeo1Ye4qDZ9hmVRlmKSM5/KxMIRlcZl2DlezSM09yEiWcFPO9QNnDASXubi
	 2JtYHhMUoh0T0xllO8mK76AxU1xqxkU2iXPz8SumE0EwaNik9EznFO12Xgxle45xWDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278434;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=YWcuFiR88YIL3UETEsNeoK3Nnis9tesz1BB0oaOfK6c=;
	b=FthBJ0OgsKFUro7ImJVyucbLVX5Cdc2VwKt3GF3JKTAx15Je9HfWDRXuXGgeGNtBh4bG
	 wWeMesxzf+GX8/uhHAMfZ+GMkAwbsXYna2iAyvZ6hlLCi4vI1LSvF8yyqj4GrJZuS6mH0
	 CDrQ7J3BunSwnAs2sKIdZiQ1H3Fm9BVWDzpcCFyBzlIyqSwTufoRuceZZEv/Pejzkc5+Q
	 qF0D3QNWFfjVQJUf9w3f93hc/TUNVUv2kauKvrNkT6qQ42hrbdmG6vU3rfCy7i/DmmXZQ
	 NrJP7Wz/FHO1VKYzmW4zxzaTGE199zhkq51TlRWDIgrtp14wymZpdSjfPLg1YPQTh+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A02606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 06:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A02606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-537548b811aso111254681cf.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 22:13:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796278433; x=1796883233;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YWcuFiR88YIL3UETEsNeoK3Nnis9tesz1BB0oaOfK6c=;
        b=n7THoCoXtbqHkog4Y6BF2pch63SeRqZHfv8wZoqNOhpJOX4DJ8AOvzNJXGcum8Ud9u
         TXQIIsfMWOUpGvkyONfvLD8xgzpN3MJ+b8QeRo466hK888Rqa2528HdfW0CyNEUH3wrj
         AOtnCOFttP8Xtias72M5qTFaSLl+yP8g8fJVr9y4nU7R28pktHjjxsNnLH4EM/BP2FX/
         VvaARrs1oZ7MrPKGF//H2Q9jRPXrDuNgyzc5chEudaQLRKQauTaQIWnaYC7ZWudDkTMk
         zYC7R+2HycURlug4Y83vSzjwjeqhHARnRCZ6Rz+g/W0z1tqIAw7BWIPXmpew0uPRjX8z
         pUPw==
X-Forwarded-Encrypted: i=1; AL+hErEZxlo0IFEZV7hZvy7Cq0VSxn/HPAvU3yk3Sm023OYK5yrMnXmRZSPaeE1InOsLOM2/iNZ4tp4=@vger.kernel.org
X-Gm-Message-State: APuU4Z865t0hOvgpzvniqvBldRaQthr9411fSBJ9oV4NRNUU2Uuc5k73
	ewZde48V+wp7VoQx0Hxy57LRBFK6bBcDehg7tVGHlDDRZ7GgKSQpYqgR
X-Gm-Gg: AZFdTZc94eIdczAoS+ChkPZ2ohp4GmOrarqIm35KRNUd3sbGBkX20xN7et80XRUjqQR
	FYaFfBZSxU32rgQgjuW/0yeheda8dNlpzmR9bGhpOHkK/6e57s9vc2qJd7207z2qboERybP5SXl
	Jv/ZhTgHIMccZB48GE1dfUQAwuZT/EKXJVF2Bg7vc/c2TyiuQk8NpCtpNsvyweCL6tB239Fo1L8
	QJk5E12aQw5mn9NEqTELpG0vTMnK9jnlhUhf2dbOeqdwBJX3J9BAqgxKh+colj3rNbHHJFHskYg
	N9gUwJzXTBLEMygt1YZXnegPV43M7fLiZt5Zklq7nrJy6KxQdp0dLj5UZBCMpdb6VtaDW9mRHnP
	OpxqJYt9ZPzsfqOdhEAEIlyTQnoZzB1SVfyOQV1Lh2xAj60gh9AXpucmo4zPqmualDebavF3TLv
	Ih/JNIqVu2L9dJ9ha3pNKvFwFFWRC9+5ndgUJ7s3XTzOUdfV2pVnj2VNIWyMkZEFrqPboF807qu
	cgIyxqhdoN2Fq+luAct3cEp7fTcnuiN1K8yHdDFuF3aGerNRvzMxUPPnOG2eDnWYy30DWEovTf9
	IvIflSuYunrZ3EU/O3Tnas2r+geUt18NEDGOjtINRlT0F/dyzupktulgA+qoc5CCi9EMAXThDKY
	Q/YUbjdFwYpRZnZVrqi9VRDWZngqx3J3zObcExKMjJtrzztsng26Y36Zo40RtasN5cUdXvqSO/g
	rJfYYKQN/jvubUvQV9x3ZqG5sY
X-Received: by 2002:a05:622a:428d:b0:55c:54f1:a9fa with SMTP id d75a77b69052e-55d769e7ea5mr806455461cf.30.1796278432658;
        Wed, 02 Dec 2026 22:13:52 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca98d9d6sm3077137885a.18.2026.12.02.22.13.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:13:52 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next v2 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Thu, 03 Dec 2026 01:13:46 -0500
Message-Id: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/12NwQ6CMBBEf4Xs2ZpuExvx5H8YDqUsskIKaWuFE
 P5dqDePk5k3b4VAninArVjBU+LAo9uDOhVgO+OeJLjZMyipNCJqQSilFFO3DOx6UTYXa215rU1
 bws5Mnlqe898D+DMIR3OE6teEd/0iG4+7Y9txiKNfsjphJrJFSfyzJBRSKCTdor2iNvIeaTCmP
 zeUoNq27QtfIiSlxwAAAA==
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

The GbE of the Intel CE4100 family (PCI 8086:2e6e) has an RGMII
interface, which can also run as RMII, and its own MDIO controller.
e1000 only handles a PHY it drives itself, so a MAC wired straight to a
switch port fails to probe, and a PHY on the bus never gets its own
driver.

This series lets the device tree describe the link. Patch 1 documents
the node, patch 2 hands a fixed link to phylink, patch 3 registers the
MAC's MDIO bus and attaches a PHY through phylink, and patch 4 disables
EEE, which the MAC cannot do. Without these properties nothing changes
at run time; E1000 now selects PHYLINK.

Tested on two CE5300 boards, on a backport to 7.3: one with an RTL8211E
(1G and 100M, MTU changes, ifdown/ifup, VLAN filter and offload changes,
pause, autoneg restart, PHY LEDs offloaded to the netdev trigger), and
one wired to a BCM53125 switch with a fixed link (1G through the switch,
STP). v2 ran again on both with lockdep and CONFIG_DEBUG_ATOMIC_SLEEP,
without warnings, including MTU changes while the PHY was read over MDIO
or renegotiated the link and, on the switch board, an mdio node next to
the fixed link. Suspend/resume and PCI error recovery were not tested;
with Wake-on-LAN enabled only by the EEPROM default, phylink does not
keep the link up across suspend.

---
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

 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  |  92 ++++++
 MAINTAINERS                                        |   1 +
 drivers/net/ethernet/intel/Kconfig                 |   1 +
 drivers/net/ethernet/intel/e1000/e1000.h           |  17 +
 drivers/net/ethernet/intel/e1000/e1000_ethtool.c   |  36 +++
 drivers/net/ethernet/intel/e1000/e1000_hw.c        | 135 +++++++-
 drivers/net/ethernet/intel/e1000/e1000_hw.h        |   6 +
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 352 ++++++++++++++++++++-
 8 files changed, 624 insertions(+), 16 deletions(-)
---
base-commit: 784a6d32afd726628b70dea1da74c9a7b37fbf82
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

