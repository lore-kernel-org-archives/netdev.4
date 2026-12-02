Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204065;
	b=CC2z9sZJ7gYp+BsfXJOewaO9mj6OJxh+3Wn7bwlMu3LV4vtfbDybaPcktL6P6wtF72AJ
	 90J1wWpjeyv/H1CXw6tAoZR/hAQHFzlZoX/F4jKmLFVVmNict2/TTHInmBR5Rk2xO8wxz
	 VGSl10R0yKlcoOR3U7DFJuz8AKeweh0cm3YvEMYvpax1yy9q+s4gtTlFLxgpirnurlFu4
	 h7y/4D/w1mclEQMmq3HkRZXdMkTbQYc8fW2Ba06uKjLDWDyNrwNPaFLFYdzoWnQnlhWQ1
	 8IYeTnNlW9Rgx2X0J+KfCsFUYmWsCL8/pXX6HmsMYNqNkyjqHq5SudkI/7PtED7f34w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=U+Jr4OE9iqgoDj/wGFskgLC84kReXNPB1c1yg5li7cE=;
	b=xus/886u9AjSlknl0JkyK0pEMMiuKefY3UVze9dDQ/caoNDZEN+uH8KqM6V7nZq/s9ML
	 R3z46tWvFGOtRVgLbqN87bZCxVcTNnc3e5KbrBHDM0fQMvCPpEWsDMORNh+4U/t+MU1Nb
	 JkNEnl566QQtJTbB+f4Qui7P9bjsatJ9m1Ua5qwzOcRTwPH5ULLTRTK4nVmJcRN4nnDcF
	 NEdYoqhjmT5Wu4B2IIyIF+Y7deUDOGuklo0Jto+dZDvWbLih+MaXkk8M4w+OqmMHhmAra
	 grkWepCaAxFYhpeT6n/UAFQc7SMVB+iKLv2MogvXMjBRnGi/fMRA9sI8HV1gyeq0iow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViI7+j2+;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC402606A6A2
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC402606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViI7+j2+
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so11480266f8f.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204062; x=1796808862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U+Jr4OE9iqgoDj/wGFskgLC84kReXNPB1c1yg5li7cE=;
        b=ViI7+j2+rfHTAkHOrwclp4GK4Q/Nn+bLAU7E65IGEzS7u/J1BZqvM+sSewcLTAFSLw
         xGtMmvUx2xtWLsffyQsun2NA2TTqtJHhaz6hK0OUBB7dJbcyCDtgmuEkObBTqi+wjjok
         Z3kk2mqNmgsRjDl9+f+5wDB1rEyYxHHVTcukxYMW6fUyRaIG6YVGQ0zlKgazR3gdVF5s
         7HHouXWGZGRSAFrtTX/XhbN6ag3gqoYTtcZdPkY/uyR08TNxojuiT0Sbr25b8NfrxkX/
         T3kzo+IgtKP2O5fPElxu3fPsou5Cbc1gmwy2+NaZwABCwjI5kr69QcaWDd0xEqp4xujZ
         yUBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204062; x=1796808862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U+Jr4OE9iqgoDj/wGFskgLC84kReXNPB1c1yg5li7cE=;
        b=Pe3Np55Ym2cf8cgU7y8ucfowv3EdCvVShNRBiZKnPBvsagjj6/aZ73wCR1V3B3WymL
         /lt4lDMyuS7dEHXDzyEk+inyDOOGeahPX62HXL/o1w6QK4axU++0125Yv4TpFyM2NV8G
         rYTfRSGB7laM8SKHJacerJgmejd9MytzoB+UM93knqraISORQvX46vycg7sBOSs+bF6V
         87IGIse7wHWz7iFT+fb1P5U5HaBY1R+TJFw4W73ezoL0pmL9sMhL+rAkLyIvBQbkGvn2
         wMcQQaMBXqzubGRTUlYIugMETYGAySWVZIgggbrDt/FHLICNj/Cg+IgrtVcL8OSMF8CW
         SHxg==
X-Forwarded-Encrypted: i=1; AL+hErE5D921ZAZ871EgvAQ2jHQ6MjXznBmPwKZO3tFF5a0h9wGIrpsU0E/wSpbnqN0VgR2cEsVgn4U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+g6Hr9KCPyAWoJEa1geV4DEyCzmD9dNB/Uy6vA07+WioUhYaC6
	MY/o1jAsjhCn9WTIfaLGp91MibyIyMwK2wDr7lsIqhqWLdLMZg5Jdjui
X-Gm-Gg: AZFdTZfjF0eU9U5Xl8+wZU3TLDkgS0cTfGc/lvzzBX8x+V4l11bWaMYrqZFl+kHH2vo
	4tITF45ae3uGoJMmsHUjfV6GyFEziDI7xn/k8Nbh0yglGdaci8wvV8Q3beOREc9lU1IqP7+k1JX
	NRCsS8ms3hY/2qLPqGhR5aDWoWeNhWNRiiAPFAiNRCuw5pAmXVBgFwG3flMnALN1eLUy0qN7zVL
	N244o6I3X0SOqRkqzJUPBcThI1+653NOZcDKBaP1bHpUEeGgET1VUp6u2d5P8s3+F0pK8Ujw+a2
	ty1uCgjWmM2rhvgCXlpMlrPqeWmKYJJAro7PjD4mN5Q1brkfEf228xNIV2d6v67R3iYav/ohndG
	GJseqrwBr43ZX6QO489IrDgzU6VDjvr4hc+JDvaGHeUX628RxBvmaoNdLJOeNFKNvwwg9IeKXE6
	Y2Z6uVqiC4GJvtGPIvHQ+Hp5x2V0ZvT9RDPWMDwsTfGsAtLKIUV48oDeyPoOw5Ywp54grT/gwgn
	JF6JnamGOS/kpZtc8d7Yj0zpOiY8VuTBBiWPUSxEXA/0LJzTRzyQ+zTDkUYlZS7HoLUSIw84Iia
	inzfBxvTpfmzKm088l0om18Nak3e3jdhBzoYXFAk2hrlH8kbErkPREbngBRQFRpF/0bRIAQUs8u
	9Z8kaG8ls7mbF0v3zwj3YSRFpuMDND/qupso2+keZOONr8JkLitoNgGoQbAj9+C325zyeWlva6c
	Q=
X-Received: by 2002:a05:6000:2b92:b0:493:8847:841b with SMTP id ffacd0b85a97d-4abb400bc12mr48536532f8f.19.1796204062305;
        Wed, 02 Dec 2026 01:34:22 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:22 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 15/15] net: dsa: rzn1-a5psw: Add support for RZ/T2H Ethernet switch
Date: Wed,  2 Dec 2026 09:33:56 +0000
Message-ID: <20261202093357.15693-16-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Add OF match data for the Ethernet switch (ETHSW) found on the Renesas
RZ/T2H SoC. The ETHSW is based on the same A5PSW IP as the RZ/N1, but
has a different port configuration and register layout.

Configure the driver for the RZ/T2H variant with:
- 4 ports (3 external and 1 management), with the management port
  at port 3.
- DSA_TAG_PROTO_RZT2H_ETHSW tagging protocol.
- A fixed management port frame length of 0x3fff.
- Pattern matcher register offsets of 0x3f00 and 0x3f40.
- VLAN_RES fields using VLANID[15:4] and PORTMASK[3:0].
- 4096 lookup table entries.
- Keep MAC TX enabled, gating transmission through PORT_ENA.TXENA.

Add the renesas,r9a09g077-ethsw compatible string to the OF match
table. The RZ/N2H SoC uses this compatible as a fallback.

Update the Kconfig prompt and help text to reflect support for the
RZ/T2H and RZ/N2H ETHSW variants.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - Squashed patches #21 and #24 to limit the number of patches in the series
  - Updated commit message
v5: https://lore.kernel.org/all/20261120002549.1908299-24-prabhakar.mahadev-lad.rj@bp.renesas.com/
    https://lore.kernel.org/all/20261120002549.1908299-25-prabhakar.mahadev-lad.rj@bp.renesas.com/
    https://lore.kernel.org/all/20261120002549.1908299-22-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v4: https://lore.kernel.org/all/20261104182105.1102555-14-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-13-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-12-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added reviewed-by tag
v1: https://lore.kernel.org/all/20251121113553.2955854-11-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 drivers/net/dsa/Kconfig      |  9 +++++----
 drivers/net/dsa/rzn1_a5psw.c | 20 ++++++++++++++++++--
 2 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
index d62f0cccf13d..5af8bc1a4dce 100644
--- a/drivers/net/dsa/Kconfig
+++ b/drivers/net/dsa/Kconfig
@@ -103,13 +103,14 @@ source "drivers/net/dsa/xrs700x/Kconfig"
 source "drivers/net/dsa/realtek/Kconfig"
 
 config NET_DSA_RZN1_A5PSW
-	tristate "Renesas RZ/N1 A5PSW Ethernet switch support"
-	depends on OF && (ARCH_RZN1 || COMPILE_TEST)
+	tristate "Renesas RZ/N1 A5PSW and RZ/{T2H,N2H} ETHSW Ethernet switch support"
+	depends on OF && (ARCH_RENESAS || COMPILE_TEST)
 	select NET_DSA_TAG_RZN1_A5PSW
 	select PCS_RZN1_MIIC
 	help
-	  This driver supports the A5PSW switch, which is embedded in Renesas
-	  RZ/N1 SoC.
+	  This driver supports the Advanced 5-Port Switch (A5PSW) found on
+	  Renesas RZ/N1 SoCs, and the Ethernet Switch (ETHSW) found on
+	  Renesas RZ/T2H and RZ/N2H SoCs.
 
 config NET_DSA_KS8995
 	tristate "Micrel KS8995 family 5-ports 10/100 Ethernet switches"
diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index e4fd4425f52e..3114268e009c 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -272,8 +272,9 @@ static void a5psw_phylink_get_caps(struct dsa_switch *ds, int port,
 	config->mac_capabilities = MAC_1000FD;
 
 	if (dsa_is_cpu_port(ds, port)) {
-		/* GMII is used internally and GMAC2 is connected to the switch
-		 * using 1000Mbps Full-Duplex mode only (cf ethernet manual)
+		/* GMII is used internally and the conduit GMAC (GMAC2 on RZ/N1,
+		 * GMAC0 on RZ/T2H and RZ/N2H) is connected to the switch using
+		 * 1000Mbps Full-Duplex mode only (cf ethernet manual)
 		 */
 		__set_bit(PHY_INTERFACE_MODE_GMII, intf);
 	} else {
@@ -1410,6 +1411,20 @@ static void a5psw_shutdown(struct platform_device *pdev)
 	platform_set_drvdata(pdev, NULL);
 }
 
+static const struct a5psw_of_data rzt2h_of_data = {
+	.nports = 4,
+	.npcs = 3,
+	.cpu_port = 3,
+	.tag_proto = DSA_TAG_PROTO_RZT2H_ETHSW,
+	.management_port_fixed_frame_len = 0x3fff,
+	.rxmatch_config_base = 0x3f00,
+	.pattern_ctrl_base = 0x3f40,
+	.vlan_res_vlanid = GENMASK(15, 4),
+	.vlan_res_portmask = GENMASK(3, 0),
+	.lk_table_entries = 4096,
+	.keep_mac_tx_enabled = true,
+};
+
 static const struct a5psw_of_data rzn1_of_data = {
 	.nports = 5,
 	.npcs = 4,
@@ -1423,6 +1438,7 @@ static const struct a5psw_of_data rzn1_of_data = {
 };
 
 static const struct of_device_id a5psw_of_mtable[] = {
+	{ .compatible = "renesas,r9a09g077-ethsw", .data = &rzt2h_of_data },
 	{ .compatible = "renesas,rzn1-a5psw", .data = &rzn1_of_data },
 	{ /* sentinel */ }
 };
-- 
2.56.1

