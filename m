Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372094;
	b=AYfi0pTtSAkjUjQovU4+IKt6gqEVv9zeJa5+0wavvsuU/YE75fIEu3Skuys5ACpvCnr9
	 Y8usxwz3K89Ex17k7ggmpqkZVvf4jNtUVpS7yioI/GxWiCNKP59Yc7vJSbwYp6vy7Jbo3
	 0NFxunF5KpLfzWpgZgx26mBaLSjNoSR1uabHLEEH5x1SFKF7GDlBjd1BRBA9/NtFthIVh
	 eILyvE8mVtXUmlOgO+5dh1tRmVgyNIFdFleZ5l9xrjok5kdckFKNXOrfwn9OlMzA3YxNY
	 moE6Le86Xp8bmugBXSTq7LGZoTDYJ8P/Z0Ix6zaqwFqjuO6lZfZBqpAxk7YnGqy8acw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=03QCVBBawApWsLp4hH5oRKQgDnrHYZZHWAIay4QFDaY=;
	b=A368dUiVHz00YACOqA4HjxIgNckEqO070fdcQ67iJ5RGaHTpUO7ZmtK1y/cudK//VN2Q
	 Zx/MScUuSE+hOQLAAuxcmxIO+iPlGTMMmeDUlEu6F41t1BTYlvFtw+XxPtY7O8ha4lip+
	 pow44KuF6/slNmPb2Tf4eriN+BzRk3lApwiQK6jFpnI1Cr41QxENGa9Pj/kNkGAfuTLBy
	 pPmhnhbTZx+TqxcwrW5KjpAWy/SrH5MZqHpPIt893PRPSGGLnyMHjTj2CU6tAvEKFg5Wg
	 2zBr5giDmaCpDLOF3BNphIchxSiNH1J0DiWLtdnEUPZtgLHv6a7Ycj4/ehsgEf+nrsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivQB034k;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EF4606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 08:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72EF4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivQB034k
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso618408e87.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 00:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372093; x=1796976893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=03QCVBBawApWsLp4hH5oRKQgDnrHYZZHWAIay4QFDaY=;
        b=ivQB034kEn1siD7kdOpGtlal6GvycxPtxk7XWKRZPI6ONly3v0NIGpY3Pf9LgrIwyT
         2U4jXu0cALnJFVA2ysVwa0haWUxjzMOPZ2fpN8r6mcT62mtjzwMHZCpq8HURrm4k5G77
         fhr0yn7wSb0XIgzwMzBNC84fJ8PUQ4x0XHrX3+9QvfoI+GnvjTj6zu56qUq49fkm5N/j
         RtMXbGCyHCdodI8X/c7o9vGoGvgzktpqAwuaE8HUq2lBq6od0AgHRMsB2MD/xlp1N8nL
         qir85tPbU/C8rzxH35Sfq2h239M/mJzb8Q0jPxrLcnMuTOHSbHIbJaDYsjBPAy1DR2N2
         HhaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372093; x=1796976893;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=03QCVBBawApWsLp4hH5oRKQgDnrHYZZHWAIay4QFDaY=;
        b=wPevB6L+51xagtEbqAFKstgfOu9M6rE5+3IQf7pQYZ3UCFOqsNwDFXIwyU/kXgVi+N
         3c9ieRE2eqVoKvmxHLo71RjJZ8qX7PKLgFbqvYcNBC/sxYfm9CCROyYJM2IDGvaHq+u9
         O7M4aYM+aFgbDjjMasNUYN5EvLjGTAJEL5IboGVUxGSUf8CWLc4Ymz3ZCdH+nDXqojod
         FPsi6QuDslFPpmcJgoiBL/b5l4o84Q+wefh51Tzir2jO/7xWNd7HpronSPUOnGQfsNU0
         yvFjZzlzi2enBL57bubTZrnV2cYIE52/Pneg264BV20E4mjbLXiauT27jQGRBTUt1BId
         9Lng==
X-Forwarded-Encrypted: i=1; AL+hErFhT8xQCkkjzLWfrd+NfVjFZ0gDwQkivYg0spFncuaI5rYoJEUgbGVEgxQdLJxcqR0R008wSmk=@vger.kernel.org
X-Gm-Message-State: APuU4Z91j38lg04IaGvRlJ2HnMxTp3ieCsWRrRX/oOnRbvX//I1ma7ty
	n1VI/Vd2n11dOltUeGePQyfWi+bNy4/+dRqPqLEHdrADLTY+hBojUns6
X-Gm-Gg: AZFdTZcsKsyXzmIxiu2GSpg0KK92D8QjuUoOZgvyelsw1MhghJSmqkptL9iqHGXhXUG
	WDw6hAX+QrJcp7GEtTXaXgBplPUIqx5YZdLYs4iDzXY7BaYTeU2L7GDf34EIC9MO4V6zkPXdfLs
	GcJSfOVRy85MdkOysbwz1zQmC75naAiBoTbeaJVS2Cdn9f3WhTouO9VZ7lbR9ayZdOjrOS/5Ju9
	jYM2Ntqkr+MpOL1tSBfusqw/JeyEwuLYNh0FlL6HFdF57Y31LVYKOOB0P5R6bS49js0K+Sal7M1
	6ku7hmQ5V/K7yCCKLAfyccisd2p2Yu1P+EgqpXmfgsfWCtD6vKvp05DZJ8GKNrqv2yOJe+ckCow
	/YurQqu3+JdyFI9fLLrMkAcMkZTCwifnvQbs+/gD7+AIQoViX34pl+6pUfk1193GHxmBn3qzP+l
	oYh7U9SIvErwDYQHQvk3rxAROvXNZ3bLdICJPntbL0eCrrKQiNnlrw2LnrdUMvfghxYqZeRGkni
	S5VUVXk1BP9jFoVdIP0GpGevYkeVeTnr256rN2k57boGvAXTKJ+1hxSfnSYNwPTbORt2rB4qHcS
	exhiLlqMlP7+sfNWsJxNYKL3dHYqFw==
X-Received: by 2002:a05:6512:124a:b0:5c3:7f98:6db8 with SMTP id 2adb3069b0e04-5c3861e7c86mr266421e87.66.1796372092424;
        Fri, 04 Dec 2026 00:14:52 -0800 (PST)
Received: from NB-6746.. ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a5f1csm434572e87.7.2026.12.04.00.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:14:51 -0800 (PST)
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
Subject: [PATCH net-next v9 0/2] net: phy: dap8211r: add LED control support
Date: Fri,  4 Dec 2026 11:14:44 +0300
Message-ID: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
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
The second one introduces a small helper to write extended
registers, since the LED registers are accessed indirectly via
EXT_ADD/EXT_DATA and implements the three LED callbacks
required by the PHY library.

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

--
Best regards,
artem

ChangeLog:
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

 drivers/net/phy/dap8211r.c | 272 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 270 insertions(+), 2 deletions(-)

-- 
2.43.0

