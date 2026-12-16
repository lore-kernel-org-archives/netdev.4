Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458743;
	b=wo/O5wWL3Z83irlXgBJy+Qhr4GjvSLwRFFQIK2QOvkdyv1a8ullsN1Fage7g9r0Sm5Jz
	 FcCAwVpiBZU4uDLj/UExmjjVbPOerEecUvpVwlYKW8QEbKBY8pNg5DEVvc9Ty0bo78WCs
	 8jLapsQlyaZRxzigm98xh1ir3b+qoV/RcdMgi+RPgep5btIMOikUfGsgVjJcjniCsCg8g
	 FbY0uNmXwzJx7uEA87TB+Jy1GVzcLtyCQUL3PEtY9NkexwUyS2yQZg171Ez8YPBASosKy
	 dyOVTcLCbuEsIbZQkj+Ga2wsqB/9cohvnLB1kLJ0MCmd1By8N5HsCMgcVuVaY9gy26g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dK/ThTHoyOP3dUQNmdWHruHdntN15SCeEM0SRiQQCqs=;
	b=4YKWlnTgqdGhTpdO9Y9BLb2fVVNcjlUGL/tfx1BrFG1Dfq/mP4HEbNAy/bKGbI5vmCNM
	 kS9SM6niDLVMLM5/+HWvTJ0nM+kO+ABqTwJjH4RdaCaj9VYnIKuQ95h6PX5oAz6ibl5jN
	 Qrml/T9QVYYsm/F9ZGGcASKJxNapmBa5Gtb/Cff6KRis1C9zLr1HDEQTRCiW5406Ec2Xf
	 XUJFepbAaEOts32cQPY2/juqaSgm1/KtLITuu2zUvKucXGdNhZXZ8gL3OaJ8Urqb+xFe2
	 UmyO8r2uhKfg4Ih9uVfa5e/dScq+N2iPP96QZLqoJEXv3wk1TmWMCkzJwDQTUGDQ2TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5jUSyO7;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7E7606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB7E7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5jUSyO7
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so56404a12.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458741; x=1798063541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dK/ThTHoyOP3dUQNmdWHruHdntN15SCeEM0SRiQQCqs=;
        b=v5jUSyO7BdYvnRqqnJTtjqxvOGHTP8+FH/vm/5sAbBUCkhq2a0jE1Aw4AE6hCT7nvI
         lFIzcBdsSBfHR9sPlez0WpGtLE/7EZ8YpoGHvjHSNjYk6TyJS3r9DAWeXrJSFrU8NyIL
         TnV0xtYh9dLg3ZiKfmU9EFh/fv/tPhHp73EHesWl/w489paZoEWrR2qYqLSRaBBihOFM
         L64Bh8o0E3XjLESVuu8XLxttk6XfP+AkdNlNNIN9sc0wONioIGrC0GMA/g/LbwaBA/Wt
         wKxbp5XX6HDaV/yWBxJ+Eg94EbLCVGPdjhIzv6PVX1qe6etkdYlJbOUWa8Jire0nmj6X
         rdGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458741; x=1798063541;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dK/ThTHoyOP3dUQNmdWHruHdntN15SCeEM0SRiQQCqs=;
        b=pqVP012DAY5wIXtowdt2TlBCHpolj7Vrs6DEzA6gKd/zwOIeOVZNsBmyGRqGjcO2yP
         26BzZsA7DXLAB+to6dK0oX4wPsU940Sa/x2qtfSWZ+Nr4OSHJ/1FoGf1aY8qrHIiR03e
         /HtRPrBSwhU+k0ttBpUY4oAYkphDAR3L1sApsPeTvolBArozDCSX7ls5HiIMGmn46oSa
         DVHZ9i/7vZZCTe4Q+4z4ixlxtAvuWHdvXcFKuEGBjCQOmr+uxHTp3bS1PHzBHh9tVXu6
         RjxtYXj5u//mY1GXHIH1SvYye8QmIvcgvl6ZygeUOg7Y4SB3TWI3F3Nwbmd2ViZ0JU3V
         fnNg==
X-Gm-Message-State: AB4q+uFJ1sUSI3pt87aeu2pIwuJ/0vRMHzjWRzc8QjTEtzmFTKBNw046
	fXEj65jMoHP9uoe1vPsgruX/C8Zp8JQ/sKiJpExi9n7y1NVdvvzNYD7cQL7LFGHy
X-Gm-Gg: AZFdTZf9fkAcx8xruV9H2uwsXE9Xf7kE8M7P+aKJOMoobQuwURAGD2D1fkNWJVzvXi6
	ZnWh+i94USxUUtf8IVhBG5g4TjQk8o2BJjWiXasTGYZZyZF6MlWrsxb4FFy5TNp/qa7a31TNFEy
	DI0StVvvazm3LE3pF3m3v4CVrifAyJPTaR8IyfvZKh1ctTV4ECcU8zgzpNaBeY60FY/j4HZWhs2
	f8hW3K1n/+iYj55FcJhWA6KzUNi41yaQo84OklOQ79GojMVGBhBgjxg2a/Cs4pfBttcuH17Ehh+
	8JtUrnINCl9c1z39PxrTPGVmqfju+54WT0U4ux9VNwUy/4e4iWyuXZ8qi4MDiai+ww0jvnbUqwP
	FpL+Gte3wvYcLe7sAcUlbjNTssKXPOPsGHX619zmJ7H9pInXg2AeTBjNnHMk9BywcxvEHu3Py5X
	44sEyt2HJ6BJR4TcpxS7KSzoSepAvybjHVirDxhpH74gfXt3+4ouoqDM4hk5h87moAG7x33qUAE
	85kON7QTdGV1VI2nA/6Urjkz4nEwINQpegTXwhoqvTL7iRRV/tOKRVWtWMoXnZYO6ZHNZGYpRtI
	Xz6b4ftb86F05H4m4bZyHb6bGRJiXRNfaI+ZZTiOS2wWnIU=
X-Received: by 2002:a05:6402:a0ca:b0:6ba:4a8b:96ca with SMTP id 4fb4d7f45d1cf-6c96067cceemr2155723a12.8.1797458741255;
        Wed, 16 Dec 2026 14:05:41 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fa90f3d4sm1531391a12.1.2026.12.16.14.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:05:40 -0800 (PST)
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
Subject: [PATCH net-next v3 0/4] net: dsa: b53: BCM53134 reset GPIO and 2.5G IMP
Date: Wed, 16 Dec 2026 23:05:32 +0100
Message-ID: <20261216220536.320251-1-wafgo01@gmail.com>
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
with 2500base-x on the IMP port. The switch reset is a SoC GPIO.

Until now the IMP link only worked because CFE did set up the switch.
With these patches b53 can reset the switch from DT and set up the
IMP SerDes itself, like the vendor driver does.

Patch 2 changes the reset GPIO to logical values. The BCM47xx GPIO is
marked active low, so the behaviour there does not change. I could not
test BCM47xx, I have no such board.

Tested on RT-AX56U after cold and warm boot: switch reset by GPIO,
SerDes PLL locks, 2.5G IMP link, ping (also 1472 bytes) and iperf3
~930 Mbit/s both ways on lan1, link down/up of the SoC side. Without
CONFIG_B53_SERDES there is no traffic after the switch reset. The
board DTS and the SoC side (SYSTEMPORT driver) are sent separately.

Florian, in v2 you asked to move b53_serdes_init() into
b53_switch_register(). I kept it in the MDIO probe, because
B53_SERDES can be a module while b53_common is built in, the same
reason srab calls it from its own probe. If you still prefer it, I
can add an optional callback in b53_io_ops for v4.

Changes in v3:
- patch 1: add Reviewed-by from Florian and Krzysztof
- patch 2: on BCM47xx only -EPROBE_DEFER is fatal again, other GPIO
  request errors mean no reset GPIO, like before (Sashiko)
- patch 3: say 2500base-x instead of SGMII, mention that SPEED_2500
  is now handled for all chips (Sashiko)
- patch 4 (all Sashiko):
  - check the return value of the register reads in the 53134 setup
  - warn if the SerDes can not be set up
  - do not restart the PLL when the SerDes already runs at 2.5G
  - no in-band AN on 53134 (pcs_inband_caps), link state from the
    SGMII status register, poll the PCS on the MDIO host
  - no serdes_link_set on the MDIO host: in in-band mode it powered
    the SerDes down on link down and the link never came back
    (tested with a local in-band DT)

Changes in v2:
- patch 2: use gpiod_set_value_cansleep(), return GPIO lookup errors
  (e.g. -EPROBE_DEFER), BCM47xx returns NULL for an invalid GPIO
- patch 3: add Florian's Reviewed-by
- patch 4: rework as Florian suggested: use the b53_serdes PCS with a
  lane map for the IMP port, port 4 MII page, one lane; only the 53134
  specific setup is new; check PLL_LOCK; DETECT2P5_CTRL as 32-bit
  read-modify-write; no magic values
- needs CONFIG_B53_SERDES for the IMP SerDes setup

v2: https://lore.kernel.org/all/20261209213540.409737-1-wafgo01@gmail.com/
v1: https://lore.kernel.org/all/20261207221352.64396-1-wafgo01@gmail.com/

Wadim Mueller (4):
  dt-bindings: net: dsa: brcm,b53: Add reset-gpios
  net: dsa: b53: Get reset GPIO from device tree
  net: dsa: b53: Allow 2.5G on BCM53134 IMP port
  net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G

 .../devicetree/bindings/net/dsa/brcm,b53.yaml |   4 +
 drivers/net/dsa/b53/Kconfig                   |   4 +-
 drivers/net/dsa/b53/b53_common.c              |  27 ++--
 drivers/net/dsa/b53/b53_mdio.c                |  27 ++++
 drivers/net/dsa/b53/b53_priv.h                |  15 +-
 drivers/net/dsa/b53/b53_serdes.c              | 141 +++++++++++++++++-
 drivers/net/dsa/b53/b53_serdes.h              |  24 +++
 7 files changed, 221 insertions(+), 21 deletions(-)


base-commit: b7b7a42a794cd3db87b993dd6ae806271a039263
-- 
2.56.1

