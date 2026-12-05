Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462379;
	b=K/tJS2sP9okDn/92wJDuVd8Ht9SZPZlXHPdMp6UULbvAeK/SZlEcW0vTnlz/hwAjffMZ
	 eJ0PJDJT4lOSS239z9Yf09EUeqQrsbwagnu247GCpRq8UO7JN6aqvsNOBifYEJqDnVjRL
	 1TGujSKUTnGFj7uyOYxfTsDLsgg5Vc23cxdDq8qQWOwFdE2MO1lGwjNYviyc56nyeSZPj
	 6AEHCdgUgptdXGouDSCwXPqXtloMIJQdcCnnMlHDJRwoM82v0I+A9WXAXeTzupygrD7Jj
	 6WTOY21seH4MoQuom3E3OlDaYutfXXa1sijh5mEKi0oyuQhcd6deoE5ZArZiFOUnY9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x3Sv+iUzayV9teKutMBWnit+Fx7CYM4SNtgJYDfYTF4=;
	b=xGmKJHpltHqNuy9MNhAIZ49uQXTKGhyfrR1zFb8gNGIQ+igBvTIW2IouZhh2+qqR4wbU
	 9croeCrTmdztLVLwtlWJY1OdPiLajNpAJ/1lvWCEhaFRjLqnUC46jeB5Hy9wYxhIAgUyR
	 QqAXkfRWM12654CeagGLCbRpyxqpNC0ZedSFweFbaI42vSfFL4QryACue7WvdYu82DUOK
	 uxHfFKeAHx+R3xjgHpe3acPsmN/eTkmbaNIjWdhJrD34bU+MUkdASgb1qyyAmVjj9JZK1
	 dCn03R8vXwI4Q0Bj1ftnHk/KaSfomofhKnObrAxxey/8yFnrIkLw/wmQXXeZwXNeDcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cLWwf7X+;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89ED606A332
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 09:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D89ED606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cLWwf7X+
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c31369ae36so1124705e87.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 01:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462377; x=1797067177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x3Sv+iUzayV9teKutMBWnit+Fx7CYM4SNtgJYDfYTF4=;
        b=cLWwf7X+9BGqR+b3MlinvWYE2i6cI//mTyzr4RE8GBF2FARi227XTXA18UjCWwhT2n
         extfzaUmIqckvoqNJx/E/q/p7z+mNWfbTFpOHeYV4FcSZTK86UKHUCSD5gRRq5t21QOj
         CBPLXYpvvSdrNzh19JQEudzJ0+vZjJA1WsAXnhXIGDOl/RAurTh3aPk5Dirf5W6e2awd
         IoFbYVenOCdMN7p1Bs/11B5Ayrqw/hBJsoqUasTQQQXhQaF88p0t4i8p8rE9JJ6ptQ1N
         xP3pv6GnPiXT7MUR3PCCaIEyazcde2V77NuMIodVbKxSiIn+jcRhSb87XfU1LNEMOHt0
         T6Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462377; x=1797067177;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x3Sv+iUzayV9teKutMBWnit+Fx7CYM4SNtgJYDfYTF4=;
        b=hGMuXvNjtP2KzmMLlfmFICS2c7P5OOGYFtzVh8sgNwqYdlcaLCuy9qLDxlF+6gHeFT
         vva/Cl4UNqs5SH572d6/Tp6VpfF0BFUyU10yBAH4H5rTIVXaLqfettEecbBOu/OxQi2L
         T/MyPnUNclulcx/KIN2CT6yFzAB0fYtEWPG5ZaernMmw6INMfRp3t5Yw9CSM7CqvmlOD
         aRQfEVLIQq4Dfes/6OM1hUe2VRvEhpDWX2Z6uEaS/2odgHsnbUjeIPmxNxIQJgPPRtg2
         w/PB59o148nih3RQBQwAIkA9MZZFfZn3atGx2OO1sYz0NGqf09XBLkEVLeaxdbMYqE0t
         0ckQ==
X-Forwarded-Encrypted: i=1; AL+hErESkFVEskHeYstl1Di7fhJeYTzoVC4SdMl8wwC98mI4UTa8jgfdvUVjAsIwFV3EKxwKem4VMJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfQS2++NtjvuyUaev0Xc+fccBsdKmnKeVbkyzsgMDkmlVQpA/9
	aNBXyziW2Fd6GyKlFokLOH5uf3UpEwQudzFEUW2h9K/aVgAwDl9s68F/
X-Gm-Gg: AZFdTZelR6gJGroq/WdV62+ZDmQ8tN80gbWrtE58o1ngZt4dzhmgZpdr5YbIGL/RPh9
	O/4epGVOXV6dQigw6MnieVWOl6IhtSdB2Hr3vfAxd6wXh7HNqj2UVTVby5xPb5CFmDbJxuNK53s
	rEwqaTEVn4ynXrpG7NTCIi+Xcw5r1HYdlRVLeueWjPOXcK4EC0npe8QZoBwDuabAXaUcruMET+i
	tc3iwd3mM8ssy8XNJr9ksgAw3Dn8k6AZwYhyfK5a3iJOh3SdcaLVbxuaT/MqKFp/jJt/sn2S1yq
	GDl0JKqqpdHisKyIP3c8FgB5l7516Qc/msEOk9dX6aC2/9ArLtpsUVmDatS4cmkWCu4R8sTIYtW
	uRb8azUswFYaelFaB3Y/U4B9lyclMfji4QZOcJ8TgBF+zklwFksN52+/+p7oQN7CQqjeJ5vq9LU
	mwcB3mkrQU+Hq/8YgeYp62WWn2BaGhRw73SXNWgsHxSJLT2pCj3LOR6WYyEVAUYESFHxXbWwMC8
	gVcKcaIkLFNv/HLOGzD1gdzibMubDioshwBgfxlkl4po8IqYRdxPtjLn3JNQOJPxUYSdk+ccKeT
	0kktL82/R79uUo1ybM1WDLeLTEGObMWOA13IVztPCEZ2aLc=
X-Received: by 2002:a05:6512:1242:b0:5c1:6065:40d with SMTP id 2adb3069b0e04-5c38616feb2mr1033015e87.38.1796462376467;
        Sat, 05 Dec 2026 01:19:36 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa29c8sm1290667e87.63.2026.12.05.01.19.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:19:36 -0800 (PST)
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
Date: Sat,  5 Dec 2026 12:19:29 +0300
Message-ID: <20261205091933.3244976-1-a.shimko.dev@gmail.com>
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

