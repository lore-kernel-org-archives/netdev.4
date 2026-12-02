Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204053;
	b=TDkt01xx+/1V/Mr/fF35yQDN7F6YI9UnkPdtEAhMbxeshkNvBBO47uf3nklNP658mI7K
	 TrP9oYOhLc1mDgmY4DgwK3W0Rmk9S23/OvWF5doxOH7gJhIXI38nRh6sjVuMUbTq86Qyz
	 UgHgoeLtipipzqwkmGMdLWMX5pGLxVXCb57blKJmBc3A6WHKW5j43fmfCLoPxhlfBa8VH
	 G0v2qBpljkT7cb4fBaKlBTv477pVX5POT6/l38EK7YmuX7/z1krMPXH3mJAGI6kGAU1Pp
	 ODK/dnVUTREmb6H5vg84xMtDl6PnVtZqEYw45UXFyIatBcXxrYCOeKs5EYq5rXyQQBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rglEy9P33Pl4Abjwyhhy6nHGlbuSyC/F2/qnJCKym3o=;
	b=p3xfwgpuoulCrxrbZa/XjUXXPajmyit5Iqx47Tv3qZhHdTjin8AflTGmVitQUDGctX4M
	 JaVVlCIGgQ+onloAn35HxGu0lceWL+PrLfzUvqWAxqTfYNWQnvaP5gJBoI/XKZgip1DrM
	 OnMUh5wYc3gfbaTh29hUXRbEKMHuFI4mvQPSv+tw00h480F1t0Yfr3+n/D2NbEvCBwxuK
	 H9cp7ZRo+ASVbVoQmkHVJSrLDadmWISvgHIO87k7KeNsstmiEZ/boDlDKBAhUbhSax+rT
	 RUAaHCJJk2sHVOivhvDTyGzlfbJ0eryiEpubD9iQAUqxcNuJQoRQ0U0cIusXs5RS6hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrVZNVpF;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B540D606A332
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B540D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrVZNVpF
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e09aa5264so7408169f8f.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204051; x=1796808851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rglEy9P33Pl4Abjwyhhy6nHGlbuSyC/F2/qnJCKym3o=;
        b=zrVZNVpFRT64S96kZREJHA88Clh9tC6fgl2sFUJYXsO1vxUBpG6bMTdfFB1yL15tRI
         J6Nof1ZYahaOP+tDqjeTmuzSnuSyIyPM71oqrLGA1+vZJlTIKJLivuDC76xbHHb+yvWt
         8myGa3bexJMS8oN4zMh1ytAcfSN/SG0jR3eTnoatPQR/w1aC2UV0Zyg96miS+zN3R/ho
         uOdbKBOPaiAfcptgAly4rmPAjbfz9m3CiEIjdMPBf0rQNKryOvPEJC6Tq6zgrqQ5rYre
         WidQZEbH71QyfvAn+L+Jp7JBe4KjePSwUN5dkwkJvOS4qT62zlQbXW3dpEzcokDCDyLE
         3DNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204051; x=1796808851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rglEy9P33Pl4Abjwyhhy6nHGlbuSyC/F2/qnJCKym3o=;
        b=krBaOYivvzFCmL8b8FgTLCO+cZs1OyzdFUL7nzS+le/ypzusuh3V+8IR/uPAv6NTRg
         BqjG7yGXMnsjy6ZdkTy15f8cGdTMQh5957kalyUCbU4aHDIkTUUMUXUdSGIdgYT1Iab+
         rbDLtzdB4uPSnWXCi9+uM3IF6eVYcf2D/zVtFX5XQgsuW7Fh7GEt0S4qozvJyHMOc/wn
         mjmrsIHLKW1df8k7gH7AzvYFm3OAttzeI7qHehxDxyAYBkhaToyk0ejtAtm2L99Hwqkt
         J+CyAiTnq25jqNSok81WPlULMKarmN+yBhuhM9lNArMxVpvghlhSria++x5b413i0MCM
         RTjw==
X-Forwarded-Encrypted: i=1; AL+hErEr2X+sKq051Tbdl/ChqCjzKpKb8zTgTuGcPrjYJnjqM5LCbKwEN/zCXeET4mHB32mkLpuwNJY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Uceb6RTLSr39jspMfXM77uWPxuKy/kPT82vCdLnOhRWmePqvr
	9Q3qojWWy33q8l5/E7rhWLxgKwfzvZ1ZI5I2zujcL2AWAWWckC/7GyQF
X-Gm-Gg: AZFdTZe6r1ezgRE2w0WaNlkrb8UKqHS/FMzDqEwDcuu9s4L14MOaZLRv8szGc1O7pFb
	77XDM+ICSdZ/oFm8vBvFLwP+Wx6LH6FtkSBViC2T0iR4xb0C5k+twTK0ienfk4V8fc1UeqB1OMw
	0z0YpitpIm3hKzhzaQ6+DdqxMbPGLm9h4+HWaK2kQN8NvVNzQRXT3fhYsxav7RY/fZa/ShrpzkD
	FqF7H66U3vXMXXhbtGBsyAvx1HgsshqKtsgp1pfZ21XRTm/CB3jYekcEC4BUiBAK2D03tjMoZ+9
	8IBnVObC3IGgUJfcMAYsTO/9T4UoyWBhZgXpfSOTDl3t4ML4QvGjzaiA/XEyyQn3CQMBXthUXAX
	NQDxGoKV8rA5jzL3cJQb9HlZbxKqnqVbTEnKWxyNtaxl9z1YH+weLQWe3S3Ec2vkYCoXxYZXenR
	sCcLc/9p36uu45VMAI6zYkhc5IhZTe149YClC4tPEQ1JJ4MdOiH/l+uOijCPdVlznpeEUhlTVGf
	/NAWaY4SIM3iSRK+NwVc8O/0FR+Vug/AeP+VYvGikbvKzkre7OdzPm3uqhXNs8Ivn7cyAJY0iCz
	H/mwHvvBGIGKwFnxoNTZJnjlO/x+00d0RiOMaw+cHqGXkAHS1FfgCI2ry1dJaQrkv+gEHalaB5f
	gx+KQzdZLVjGsVBk287e/wHzA9As5Pa8IJUGazex6Hiii98MN0YzYpxcrZC1aiF3gsLkyn/3lvT
	s=
X-Received: by 2002:a05:6000:4704:b0:4a9:760f:183a with SMTP id ffacd0b85a97d-4abb400aef0mr79615398f8f.32.1796204051042;
        Wed, 02 Dec 2026 01:34:11 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:10 -0800 (PST)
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
Subject: [PATCH net-next v6 03/15] net: dsa: tag_rzn1_a5psw: Add RZ/T2H ETHSW tag protocol support
Date: Wed,  2 Dec 2026 09:33:44 +0000
Message-ID: <20261202093357.15693-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Add a distinct DSA tag protocol for the RZ/T2H ETHSW to separate its
semantics from the RZ/N1 A5PSW, even though both use the same tagged
frame structure. The on wire layout is identical, but the ControlData
bit assignments differ between the two switch families.

The common tagged frame format is:

  +----------------------+-------------------------------+
  | Field                | Size (octets)                 |
  +----------------------+-------------------------------+
  | Preamble             | 7                             |
  | SFD                  | 1                             |
  | Destination Address  | 6                             |
  | Source Address       | 6                             |
  | ControlTag (0xE001)  | 2                             |
  | ControlData          | 2                             |
  | ControlData2         | 4 (timestamp, portmask)       |
  | Type/Length          | 2                             |
  | Payload              | 0..1500 / 0..9000             |
  | Pad                  | 0..42                         |
  | FCS                  | 4                             |
  +----------------------+-------------------------------+

The differences arise in the ControlData interpretation:

  ControlData field (bits):
    +---------+-----------------------------+
    | SoC     | Meaning                     |
    +---------+-----------------------------+
    | RZ/N1   | [0-3]: ingress port         |
    |         | [4-15]: reserved            |
    +---------+-----------------------------+
    | RZ/T2H  | [0-3]: ingress port         |
    |         | [4]: timestamp timer select |
    |         | [5]: reserved               |
    |         | [6]: RED period indicator   |
    |         | [7-15]: reserved            |
    +---------+-----------------------------+

Because these semantics diverge, register a new
DSA_TAG_PROTO_RZT2H_ETHSW protocol and corresponding tag driver.
Update the Kconfig help and module description to reflect the additional
switch support.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - Squashed the kconfig changes into this patch
  - Updated commit message to reflect the Kconfig changes
v5: https://lore.kernel.org/all/20261120002549.1908299-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Rebased on next so DSA_TAG_PROTO_RZT2H_ETHSW_VALUE is updated
v4: https://lore.kernel.org/all/20261104182105.1102555-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v2: https://lore.kernel.org/all/20261001154326.754314-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Updated commit message
v1: https://lore.kernel.org/all/20251121113553.2955854-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 include/net/dsa.h             |  2 ++
 include/uapi/linux/if_ether.h |  2 +-
 net/dsa/Kconfig               |  9 +++++----
 net/dsa/tag_rzn1_a5psw.c      | 23 ++++++++++++++++++++---
 4 files changed, 28 insertions(+), 8 deletions(-)

diff --git a/include/net/dsa.h b/include/net/dsa.h
index 09f3043d57f0..a81fe7ae4d18 100644
--- a/include/net/dsa.h
+++ b/include/net/dsa.h
@@ -63,6 +63,7 @@ struct tc_action;
 #define DSA_TAG_PROTO_MT7628_VALUE		35
 #define DSA_TAG_PROTO_KS8995_VALUE		36
 #define DSA_TAG_PROTO_LAN9645X_VALUE		37
+#define DSA_TAG_PROTO_RZT2H_ETHSW_VALUE		38
 
 enum dsa_tag_protocol {
 	DSA_TAG_PROTO_NONE		= DSA_TAG_PROTO_NONE_VALUE,
@@ -103,6 +104,7 @@ enum dsa_tag_protocol {
 	DSA_TAG_PROTO_MT7628		= DSA_TAG_PROTO_MT7628_VALUE,
 	DSA_TAG_PROTO_KS8995		= DSA_TAG_PROTO_KS8995_VALUE,
 	DSA_TAG_PROTO_LAN9645X		= DSA_TAG_PROTO_LAN9645X_VALUE,
+	DSA_TAG_PROTO_RZT2H_ETHSW	= DSA_TAG_PROTO_RZT2H_ETHSW_VALUE,
 };
 
 struct dsa_switch;
diff --git a/include/uapi/linux/if_ether.h b/include/uapi/linux/if_ether.h
index 1ffac52c39df..9fd25c5d96c9 100644
--- a/include/uapi/linux/if_ether.h
+++ b/include/uapi/linux/if_ether.h
@@ -121,7 +121,7 @@
 #define ETH_P_YT921X	0x9988		/* Motorcomm YT921x DSA [ NOT AN OFFICIALLY REGISTERED ID ] */
 #define ETH_P_EDSA	0xDADA		/* Ethertype DSA [ NOT AN OFFICIALLY REGISTERED ID ] */
 #define ETH_P_DSA_8021Q	0xDADB		/* Fake VLAN Header for DSA [ NOT AN OFFICIALLY REGISTERED ID ] */
-#define ETH_P_DSA_A5PSW	0xE001		/* A5PSW Tag Value [ NOT AN OFFICIALLY REGISTERED ID ] */
+#define ETH_P_DSA_A5PSW	0xE001		/* A5PSW/ETHSW Tag Value [ NOT AN OFFICIALLY REGISTERED ID ] */
 #define ETH_P_IFE	0xED3E		/* ForCES inter-FE LFB type */
 #define ETH_P_AF_IUCV   0xFBFB		/* IBM af_iucv [ NOT AN OFFICIALLY REGISTERED ID ] */
 #define ETH_P_NXP_NETC  0xFD3A		/* NXP NETC DSA [ NOT AN OFFICIALLY REGISTERED ID ] */
diff --git a/net/dsa/Kconfig b/net/dsa/Kconfig
index bdeb60af764b..3c18314aee95 100644
--- a/net/dsa/Kconfig
+++ b/net/dsa/Kconfig
@@ -199,11 +199,12 @@ config NET_DSA_TAG_RTL8_4
 	  switches with 8 byte protocol 4 tags, such as the Realtek RTL8365MB-VC.
 
 config NET_DSA_TAG_RZN1_A5PSW
-	tristate "Tag driver for Renesas RZ/N1 A5PSW switch"
+	tristate "Tag driver for Renesas RZ/N1 A5PSW and RZ/T2H, RZ/N2H ETHSW"
 	help
-	  Say Y or M if you want to enable support for tagging frames for
-	  Renesas RZ/N1 embedded switch that uses an 8 byte tag located after
-	  destination MAC address.
+	  Say Y or M if you want to enable frame tagging support for embedded
+	  switches found on Renesas RZ/N1 (A5PSW) and RZ/T2H, RZ/N2H (ETHSW)
+	  SoCs. These switches use an 8-byte tag located after the destination
+	  MAC address.
 
 config NET_DSA_TAG_LAN9303
 	tristate "Tag driver for SMSC/Microchip LAN9303 family of switches"
diff --git a/net/dsa/tag_rzn1_a5psw.c b/net/dsa/tag_rzn1_a5psw.c
index 957663c7c101..fc84f9f109f0 100644
--- a/net/dsa/tag_rzn1_a5psw.c
+++ b/net/dsa/tag_rzn1_a5psw.c
@@ -23,6 +23,7 @@
  */
 
 #define A5PSW_NAME			"a5psw"
+#define ETHSW_NAME			"ethsw"
 
 #define A5PSW_TAG_LEN			8
 #define A5PSW_CTRL_DATA_FORCE_FORWARD	BIT(0)
@@ -111,8 +112,24 @@ static const struct dsa_device_ops a5psw_netdev_ops = {
 	.rcv	= a5psw_tag_rcv,
 	.needed_headroom = A5PSW_TAG_LEN,
 };
+MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_RZN1_A5PSW, A5PSW_NAME);
+DSA_TAG_DRIVER(a5psw_netdev_ops);
 
-MODULE_DESCRIPTION("DSA tag driver for Renesas RZ/N1 A5PSW switch");
+static const struct dsa_device_ops ethsw_netdev_ops = {
+	.name	= ETHSW_NAME,
+	.proto	= DSA_TAG_PROTO_RZT2H_ETHSW,
+	.xmit	= a5psw_tag_xmit,
+	.rcv	= a5psw_tag_rcv,
+	.needed_headroom = A5PSW_TAG_LEN,
+};
+MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_RZT2H_ETHSW, ETHSW_NAME);
+DSA_TAG_DRIVER(ethsw_netdev_ops);
+
+static struct dsa_tag_driver *dsa_tag_driver_array[] = {
+	&DSA_TAG_DRIVER_NAME(a5psw_netdev_ops),
+	&DSA_TAG_DRIVER_NAME(ethsw_netdev_ops),
+};
+module_dsa_tag_drivers(dsa_tag_driver_array);
+
+MODULE_DESCRIPTION("DSA tag driver for Renesas RZ/N1 A5PSW and RZ/T2H ETHSW switches");
 MODULE_LICENSE("GPL v2");
-MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_RZN1_A5PSW, A5PSW_NAME);
-module_dsa_tag_driver(a5psw_netdev_ops);
-- 
2.56.1

