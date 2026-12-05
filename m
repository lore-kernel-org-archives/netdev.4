Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462318;
	b=ZTQfdHHcGOw6mTUDEU02P82bRfhh0wh7Nxm/0lPBIH0+lrlGfwC9SbKJcmp6AV8rx33n
	 E5J/kAY/l4nEzJxuZkbjY49CE7I5QCo++aTq+98FR8m7c/SaankgX1fFKV/DJNB2uMZg4
	 hfjILxiMoYOzXZiNAcf6pXDcCe1UYNyZtGAfJw3I6ye1rdeL95iNc/hIqperCy6FDaQr5
	 G1OTJzg+D+XLjwAzo7JjEVN41OP/6jc8w4+BFGm0Av3PuPJODV53PhDQt0ukLR4810ckr
	 WNeuDOTx3esF3vCrq+2yyYbjTQy6c8Fs9MIGyJC9iRygQ4tx60NW5c2hzf2v50nrDHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x3Sv+iUzayV9teKutMBWnit+Fx7CYM4SNtgJYDfYTF4=;
	b=B8Jx4M6/hIlcg/kNzxSYQfqemImnkn4yBgt6VXxVxC619PKE3DouukT5ltevYUMU7zIn
	 TbArlc5UUJ5RPjfcPYlR26G7SJ93K3wC4ECFwd/p6xBpqwmlcIDUjLwJREUiJpdOUcHIr
	 /RojN6MjvTMhD5pZHxYXZhF9YtXcYEVRKQu2Qu4NRAwQXkwwFSwaI2X+scH7W0glqqb64
	 6q2M3tP7fBriolX6nRIm16iJMTd1qiGH7AgI0aHOub2pNnHjjWQmcE3/NNHhHhgKASoiz
	 oKihWZifGKGBTMXSYogHyqXiqvu3nWF9hpyONxV7COd0yslrQ+xSFJtQ/qO5MtG3jAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vi38a0WW;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7747606A332
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 09:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7747606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vi38a0WW
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3683680edso1300137e87.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 01:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462316; x=1797067116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x3Sv+iUzayV9teKutMBWnit+Fx7CYM4SNtgJYDfYTF4=;
        b=vi38a0WWyACrlY4t0/MSYNSIZJkgv3iHtJupEZ3rbTXlIdw8OyhEF3qScKtvYIknkH
         ihTfhLIR9hmY0pOSz3u2+8FuWI/XnuEYFMgQSdvN0kEiK5ffuKhaLcaKyKT239FObtvn
         torrj8skzQa5+OaajsC/cRZAv+NvRcLXH8bnHd4layjiqcZAQTvgwE8vEjCfR7cpQ01U
         XT1CqoboSAHAA7IkOlFbWgD8wECC1uM8k0NyUzzqqPQYTxexhE1Dcv00xgIZkUnojdiA
         TivH8mjZjBC1QpwTPGzZxdRTC9/MNOFqyScJ6o9GkSqx8sOBB56TMe24yabPgmNIeJFz
         54Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462316; x=1797067116;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x3Sv+iUzayV9teKutMBWnit+Fx7CYM4SNtgJYDfYTF4=;
        b=iQY/h/nb8usHpmYKzo5jS6tzTePU4maa9ggEpUV/ycU96ux1aVeviikY+/aA3ma5Y1
         Zh4UrLNWBUWGjUe5p3xMxMwYa2DlwFFeLRHQoCdtg1XYFmIlUw40uZuRke+oO7dqnhZk
         7s5jtAalGeJw/OZ77+o+DU2iDRYLfdiN/H4RV7hMhYV5EDczCnGnj6/QvX0LZDDjiGCg
         daJ0ZsI5nZ6EPaoZjObrc91Qe23FYgmxhLiD+2vIbILvkebfwnmEs0uh/wUr5Eud1tb7
         L1o3xy+G00ao/iHiDBEp0L8IW19gEX1W8KzNEgtLX43gCP6ySdyIBgkXVjkKkt5KMMhQ
         4avA==
X-Forwarded-Encrypted: i=1; AL+hErHRn8VEzM/kPqbfomOfD+T+P5WBgrB02TGd63gPmhb07FE/u3uNCA2l9+Y+g5scSIM7w5F1bQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1aA3t22mVvAybssbalkFtAj7DEKPH7vVDYpyPOp7NdIC7mkDe
	rsw4sHDDXzvWxWdzk24L/J9F8mapjCHGCXKxmAk7fKubYMh052mTjz7y
X-Gm-Gg: AZFdTZeHREqVcSYA6Jl88BcE8UHv/JIprNRve9ikKESS3sGAmQ171y/qHao7z6TvVbV
	pTR2c1pFT11sxW45yhEXxeJIAR97+jVVn01QfwnCFbHljT6KRDkqTu8gK/1qbnjR9RawlQtXZAs
	56WIS0CzidVHudmlLukGbHepqRR3DmHvHcRTegY7Kv2fFAVC33FGnaQjH5sZLodUBrn2lEGVOZl
	sUNTSYuAA0Rm17vB8KWpYHDUj7bvt7RsxJfTKbJqgn3PjZUi5S6qfmtP0FmmFk3rGvNTt0+2jIH
	RBHv/W5ZCSYXUxdM3x5EbfkHGee1oK2I99AHCD5rV7BzpIHZF5o5ZACpPaAtfnoWQihfF4Ocmbg
	kJc24x53ZnWU9VvIcZwIP+0bi+SXvoYM8zZ8Is7XZgZNt0Xyskw69LN6kGK3Oqwkk4d9Woq9FNh
	JyVnDlJZrwtvw1BG8b8vj4+MSPVbvj+WtLjrhca2dCKnebbooFgqTU4iIIN6XjkdWGmnJFMZs3b
	WPzxtDJrZ4qsitoNTDw74AwdDudpv9cxZTDLWpzf5uiI4U0QJkrGrZOWN1B0OqkenX1SX67dLaB
	PvFxjEE0Jnf9gyPjZRPzYqZX5vY2sSu/MxsjpQ6LMBzYj89zbztohnQKQjbNXhG9Shs5
X-Received: by 2002:a05:6512:23a4:b0:5bf:f7e7:85eb with SMTP id 2adb3069b0e04-5c386161487mr1171671e87.21.1796462315668;
        Sat, 05 Dec 2026 01:18:35 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384abc5c5sm1316234e87.81.2026.12.05.01.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:18:35 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maxime.chevallier@bootlin.com,
	pavel@ucw.cz
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next v10 0/2] net: phy: dap8211r: add LED control support
Date: Sat,  5 Dec 2026 12:18:27 +0300
Message-ID: <20261205091830.3244923-1-a.shimko.dev@gmail.com>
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

Hello,

This series adds support for LEDs on the DAP8211R
Gigabit Ethernet PHY.

The first patch fixes mistakes in function comments about locking mdio.
The second patch introduces a small helper to write extended
registers, since the LED registers are accessed indirectly via
EXT_ADD/EXT_DATA and implements the four LED callbacks
required by the PHY library.

Hardware verification notes:
Bit 13 (DAP8211R_LED_ACT_BLINK) in LED_x_CON enables blinking strictly
for the enabled TX/RX direction bits (bits 10/9) rather than blinking
unconditionally on any activity; without bit 13 set, the LED does not
blink on traffic.

Both genphy_soft_reset() and the device mode software reset
SW_RST_MODE in PHY_CON 0xA001) preserve LED_COMCON and LED_x_CON.

Required:
CONFIG_NEW_LEDS=y
    CONFIG_LEDS_CLASS=y
    CONFIG_LEDS_TRIGGERS=y
        CONFIG_LEDS_TRIGGER_NETDEV=y

Testing:
$ ip link set eth1 up
$ ls /sys/class/leds/
stmmac-1:01:amber:lan  stmmac-1:01:green:lan
$ echo netdev > /sys/class/leds/stmmac-1:01:green:lan/trigger
$ echo eth1 > /sys/class/leds/stmmac-1:01:green:lan/device_name
$ echo 1 > /sys/class/leds/stmmac-1:01:green:lan/link_1000
$ cat /sys/class/leds/stmmac-1:01:green:lan/offloaded
$ ip addr add 192.168.5.100/24 dev eth1
$ ping -I eth1 192.168.5.1

$ echo netdev > /sys/class/leds/stmmac-1:01:amber:lan/trigger
$ echo eth1 > /sys/class/leds/stmmac-1:01:amber:lan/device_name
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/tx
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/rx
$ cat /sys/class/leds/stmmac-1:01:amber:lan/offloaded

$ echo none > /sys/class/leds/stmmac-1:01:amber:lan/trigger
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/brightness

$ echo netdev > /sys/class/leds/stmmac-1:01:amber:lan/trigger
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/tx
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/rx
$ ip addr add 192.168.5.100/24 dev eth1
$ ping -I eth1 192.168.5.1

Best regards,
artem

ChangeLog:
  v10:
    - Check DAP8211R_LED_FORCE_EN(index) in dap8211r_led_hw_control_get()
      and return -EOPNOTSUPP when force mode is active, as suggested by
      Sashiko AI review.
  v9:
    - Drop the dt-bindings patch, as ethernet-phy.yaml already covers it.
  v8:
    - Reference /schemas/leds/common.yaml#
    - Add unevaluatedProperties: false
    - Drop items under reg in the led@[0-2] subnode of dptel,dap8211r.yaml
    - Link: https://lore.kernel.org/all/CAOPX744wYc7JLrjcePWWpAyU_Uzbd37hsxBfjwAmUYRwu1nWow@mail.gmail.com/T/#u
  v7:
    - Add clear LED_x_CON in the dap8211r_led_brightness_set() function so
    that stale settings do not interfere with clearing the FORCE_EN bit in
    hw_control_set() when switching back to the `netdev` trigger.
    - Link: https://lore.kernel.org/all/20261127063708.3074433-1-a.shimko.dev@gmail.com/T/#t
  v6:
    - Return -EOPNOTSUPP in dap8211r_led_hw_control_get() if DAP8211R_LED_ACT_BLINK
    does not match the presence of DAP8211R_LED_RX or DAP8211R_LED_TX,
    preventing incomplete rule reporting and register clobbering.
    - Link: https://lore.kernel.org/all/CAOPX747OUSNbg2vqba3LL8r0chrTdpz6hOg1yf-n_wMX+fpQag@mail.gmail.com/T/#u
  v5:
    - Drop redundant $ref to common.yaml and inner unevaluatedProperties: false
    from the led@[0-2] subnode, as they are already inherited from
    ethernet-phy.yaml.
    - Move write of LED_x_CON first and clear FORCE_EN afterwards in
    dap8211r_led_hw_control_set().
    - Report TRIGGER_NETDEV_LINK instead of individual speed flags in
    dap8211r_led_hw_control_get() when all three link speed bits are set, as
    netdev trigger rejects reporting them together. Based on [1].
    - Add checking of DAP8211R_LED_ACT_BLINK alongside TX/RX bits in
    dap8211r_led_hw_control_get().
    - Add -EOPNOTSUPP in dap8211r_led_hw_control_get() if unsupported
    hardware bits are set in LED_x_CON.
    - Link: [1] https://lists.infradead.org/pipermail/linux-arm-kernel/2026-September/1172246.html
    - Link: https://lore.kernel.org/all/179560033613.3135.13122318439070700886@kernel.org/T/#u
  v4:
    - squash extended register write helper into the LED control patch to
    fix netdev/build_32bit, netdev/build_allmodconfig_warn, netdev/build_clang
    fails (patchwork.kernel.org)
    - add andrew+netdev@lunn.ch to Cc of dt-bindings patch to fix
    netdev/cc_maintainers warning (patchwork.kernel.org)
  v3:
    - fix kernel-doc comment for DAP8211R_LED_FORCE_MODE_ON and
    DAP8211R_LED_FORCE_MODE_MASK
    - use FIELD_PREP() for DAP8211R_LED_FORCE_MODE_ON 
    - Link: https://lore.kernel.org/all/20261120081106.2919010-1-a.shimko.dev@gmail.com/T/#t
  v2:
    - add a commit fixing kernel-doc comments for dap8211r_read_ext() and dap8211r_modify_ext()
    - move LED child node down below tx-internal-delay-ps in dptel,dap8211r.yaml
    - add blank lines in dptel,dap8211r.yaml
    - restrict LED reg index to 0..2 and fix schema properties in dptel,dap8211r.yaml
    - fix kernel-doc comment for dap8211r_write_ext()
    - add LED brightness (force mode) support to driver
    - remove rules == 0 statement
    - add TRIGGER_NETDEV_LINK to DAP8211R_LED_SUPPORTED_TRG for dap8211r_led_hw_is_supported()
    - clean up switch (index) statements
    - Link: https://lore.kernel.org/all/CAOPX74709XiLXLoioDJStTSzzhstC2sHpM4GieAO=3-37E18pw@mail.gmail.com/T/#u
  v1:
    - Link: https://lore.kernel.org/all/20261113110546.173624-1-a.shimko.dev@gmail.com/T/#t

Artem Shimko (2):
  net: phy: dap8211r: fix kernel-doc comments for extended register
    helpers
  net: phy: dap8211r: add PHY LED control support

 drivers/net/phy/dap8211r.c | 279 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 277 insertions(+), 2 deletions(-)

-- 
2.43.0

