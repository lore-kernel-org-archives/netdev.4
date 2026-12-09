Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852152;
	b=hbYNBMgsyrbGG0yeEYcbbnmlHG8luZzzKoxeq76oXXobL/uMuHe8JWGlruA95fqNYl2I
	 q0xdGxsIQOOuHbRfFTZGYBzkAj2pcPR92BpZMcWKitRYSbO8fLxb1N0M2W6EOVFGhsZwN
	 JO0pkw/W0kmNvQdl6B+8JPC8dz7kh8xhgVQcSlxaU4tWGnmibZUHTc5qxNedBu8eVr5jp
	 Qom6A7BW/JS8mNjQCBRt1q4old8KkVXE6sLAksAIXsLlhZWchq/5aI4lKILRHHdQQxvQV
	 fju8Jc6TBdrIWxza4NwAOv88aeYXaCqqHtdl4d77h0ObDmXH8RkOSzHmtSH9vY7FMtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yL252BKvIJGC4QOE9WijMjCHqv7qvVl1MeIS3B3x2q8=;
	b=uLvkJHqGIue8+1jCl8+RPr1KTjCHpM+xEz8VhAp6sxPL+llp5aPbwNnBvq2pbMrIIFBm
	 2r8a+i+ZzAXTqCEA1rYdG591oKsygv6PZDIhoPREZej4rwEyoJHdeL5rnHmGftAw9E7i0
	 bsOForc9kk/oLoz1MmipfhshOd/0ah3NGSL27F+VX74WExAeWbj0sxmiq3bNgn+rrwtga
	 T4nZwVlxmpVtMC6FnJmzUpvqVOTbyenmrIyhcosxpbvREJcEY5FT3Yh9QBif2uuw6uSjb
	 2S049z7S92bMMSDVAVjVkGdZ113zwWWmDmJ4+AHyEucrKPwXR9/Zpu6M9qrryBDXQpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B0hK1o/y";
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27875606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 21:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27875606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0hK1o/y
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55725f83eeso178469566b.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 13:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796852149; x=1797456949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yL252BKvIJGC4QOE9WijMjCHqv7qvVl1MeIS3B3x2q8=;
        b=B0hK1o/yd2c4XU2euTtosBbvhXiWNyhQjgdX0btftO2eC1lEx/KOQTxavkRzlQa+We
         s0JXSltqdiw4B4nsNRTJvpO81iu9ltQb1zEkoRnjdMYHfFdSeeg+RWE9Gljj0SrjvaAt
         LoaVV+gj1Z5DIdtgn4sV54cigc0goDA81OEakKm9gBhC2Y7ckHTvTWYfEeNnoqpU7a9J
         HVmO/3Ij3FWY7R5pONbGdN0KFk0YRDxjb9PGnSc09Iup10gsxZXiZhiG2mcRf0CN3+FB
         pyUldQw2U6YuAMvNz7EVmKadop2MCum1o1cejuAYZQpr0OlFXCc6wQfO65nej4mawvke
         HUXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852149; x=1797456949;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yL252BKvIJGC4QOE9WijMjCHqv7qvVl1MeIS3B3x2q8=;
        b=BJS5knxe86tinwpONFcllUBuYpSd1u5WpZEELXwUw3fR38sPnGuZ4wU6YPr/ZzDxb2
         jUMmxv+DyIStwied3J6kSH5EmYBiqTyx8APfJ1yk0I4ZvGhGyuHyqE5mTssr6RL1kH0N
         x4DFhP1bLhuDOhnwUp1GSUV3Y2itEszS+AEYu+OZtcxeQdRCaO9MhITmPhigGa4ChnF1
         nuqfVpUj/+0Oa5euvQYEHncL2pCygwp2XkxgEl2szDrV6Br24fqi1LiH9VALdVfcX8uK
         4oWqkmC+KIewRnRa+bEKpfxhmE+WykHukuVzwMVZPRalBKLxDf+4BWSGFURb61aH8U36
         Ncfw==
X-Gm-Message-State: AB4q+uGE3N8JWh7FqGD4eqBp03+y/L7+aI7udLpszXDCKFoE2LR9DR/+
	a4gkRoNE1RzSAmwjf0Zi1EbM020Vn5pUrMbh338I74u3q51bWYc/SU04QaWLptDG
X-Gm-Gg: AZFdTZc6Tvt3svUppiwNC71/kiRHKya4jzSgs0QGue1F9hBnqEOd2Shq59vov4yCQOD
	VBLfGB+oae2di8Ha/W8NRjhQSvUmYimqfZ+t87G4X2tJ+Lqbp6cQcOldeS4xfu+ARIflqC5Dszr
	/WMpTjC2TovQVFud2u6u2JrDgvqzhKamVG3IioCtceAs7fHIm3eu8G+k+saefpTjxPLj8qCCTtR
	lrj4otmo36mq/hjWArwqWPT6tTREx2Lp1Vx+83WpWN59w5LtypjdlrvAfxYGsl6zjjBSJCYgYde
	qBXM2xB24pe2ub09S6yimIGmBD7acd7+3t9VIUyY3pk+1xxoaVhaowRFKhjTv9DiVHLcRJCcZMB
	kUpOLuKmKdahiPu+BI8bgk0V2YzGplJdq4gocVpnkcXxl5dRVi8MQirRAV2NahQSGK3rgJAMMre
	8hWau273VPa1zb7TVmBo37yka/IYkgZ6QOARwv6ClX3Hynlx/RiJ+xtPosM43xyRnoFY1nmMCNn
	B1JP4cgKBxWtvk4hPUN8rN4WEp+Zr8HCDyOddR8gOPivXH+z8WfwQQ8fsjbM6gMuiqs+wywsA96
	EtygQzrLoyaNzyp+Slz70ocQRuJXuwF+FAWGwtmrwzZMyFQ=
X-Received: by 2002:a17:906:38c7:b0:c4d:906:e979 with SMTP id a640c23a62f3a-c5595994c4emr227981766b.3.1796852149175;
        Wed, 09 Dec 2026 13:35:49 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c8dfbfsm112064666b.74.2026.12.09.13.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:35:48 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v2 0/4] net: dsa: b53: BCM53134 reset GPIO and 2.5G IMP
Date: Wed,  9 Dec 2026 22:35:36 +0100
Message-ID: <20261209213540.409737-1-wafgo01@gmail.com>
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

On ASUS RT-AX56U (BCM6755) a BCM53134 switch is connected to the SoC
with 2.5G SGMII on the IMP port. The switch reset is a SoC GPIO.

Until now the IMP link only worked because CFE did set up the switch.
With these patches b53 can reset the switch from DT and set up the
IMP SerDes itself, like the vendor driver does.

Patch 2 changes the reset GPIO to logical values. The BCM47xx GPIO is
marked active low, so the behaviour there does not change. I could not
test BCM47xx, I have no such board.

Tested on RT-AX56U after cold and warm boot: switch reset by GPIO,
SerDes PLL locks, 2.5G IMP link, ping (also 1472 bytes) and iperf3
~930 Mbit/s both ways on lan1. Without CONFIG_B53_SERDES there is no
traffic after the switch reset. The board DTS and the SoC side
(SYSTEMPORT driver) are sent separately.

Changes in v2:
- patch 2: use gpiod_set_value_cansleep(), return GPIO lookup errors
  (e.g. -EPROBE_DEFER), BCM47xx returns NULL for an invalid GPIO
- patch 3: add Florian's Reviewed-by
- patch 4: rework as Florian suggested: use the b53_serdes PCS with a
  lane map for the IMP port, port 4 MII page, one lane; only the 53134
  specific setup is new; check PLL_LOCK; DETECT2P5_CTRL as 32-bit
  read-modify-write; no magic values
- needs CONFIG_B53_SERDES for the IMP SerDes setup

v1: https://lore.kernel.org/all/20261207221352.64396-1-wafgo01@gmail.com/

Wadim Mueller (4):
  dt-bindings: net: dsa: brcm,b53: Add reset-gpios
  net: dsa: b53: Get reset GPIO from device tree
  net: dsa: b53: Allow 2.5G on BCM53134 IMP port
  net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G

 .../devicetree/bindings/net/dsa/brcm,b53.yaml |  4 +
 drivers/net/dsa/b53/Kconfig                   |  4 +-
 drivers/net/dsa/b53/b53_common.c              | 27 +++---
 drivers/net/dsa/b53/b53_mdio.c                | 24 +++++
 drivers/net/dsa/b53/b53_priv.h                | 10 ++-
 drivers/net/dsa/b53/b53_serdes.c              | 88 +++++++++++++++++--
 drivers/net/dsa/b53/b53_serdes.h              | 24 +++++
 7 files changed, 161 insertions(+), 20 deletions(-)


base-commit: c6178d99575e0f97246ac255c7b086393bb6af90
-- 
2.56.1

