Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681654;
	b=Sc593kfZqMTw298FpRQ/3c65LL3wRLc5oWepMNOjofEi2+87/lKD0kGkGK+SM1gdEcdB
	 hQjuOZHSBmA1IByysNeeWpYH1tyPyOPhbc+kpwJP9yBD8xCkWqjS1lHfwg2YU9sdN+Pab
	 YzxtIMcZSW1gNCg3GPr/nQdrFSQvgiqOU6WIuHS4SXOblGZzZ8Qx23pfTn8QQhDQVj3rl
	 Euxc+nPRIi4O4BS5KUILRdBdXBs7PcrGC6Ix1de2rqNKiyA8enZ1k1cY4Fk/U3O7skABJ
	 VwFCgUUfNkBTSvFExVoRmvgck+g5oneqKJJ6i6nhpNJmlP/AY5tAwZASo1TN7V/rExA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0AcqifibGPn2jCJRtIsEgTrfIRI796NWXLKrQXUGJSI=;
	b=Q0zeCtcAW+CHiaMIioW0DCkZXFlrY346J7VR9jde4ZqAbQNdApQ6nwVUCxUnXuUxgOmN
	 7dcezlofsUdCeEcBNOelmIvV/wVWHR638mFdN2vZrVIl7NtFg/6E69YidNOih+81HPwVp
	 1gCpXri7SeyPtioVsocZPtK0dvRdqk5GvUZDD250Sg75hHtN4R/AUc24sixs8KKPUvy9G
	 Zn2thVVDBMkI3Iu2fM804IMRJVlF/JfgiowlOEUjQIvkjAnkbtERbEbZ/NM2Wqk7KJ8vR
	 kpIRZkD2LBMbcwpDya9lGH0DSuwQ6vT3TDU7y0DKzQ2qv1TPn/KWTX0Vyb1F6a+Zcig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rax1gqQm;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43603606A697
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 22:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43603606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rax1gqQm
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso37695915e9.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681653; x=1797286453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0AcqifibGPn2jCJRtIsEgTrfIRI796NWXLKrQXUGJSI=;
        b=Rax1gqQmqeKQ33rd22wGTOnX2DQDVw005WjQ8p4kLdmSy3Fr0L/ytYjv0LKxdQImuC
         Uk0u7hyWylMh5zvM7O7OF06KCRfuZmS4qtfprGEsFSObCw8i7YdVe2L6C9xlNbyZGZQS
         s+U3VQg07LKZ+77EmdrIhH3cDeavNdJszafVb5zMseSKptnbvRRuyyDIavlpqdRKNXuN
         fe8QzHOq0S9SKpmHed4qlOTu+k0GIpVLvYFhQbFBt6KPUBPjlNopRqJZd/LRA3U6gttR
         aD6QPSsrXYw7P2vJ2i313VmRYK+J7SwrQizRLzSuOCOIA1Pq8YX3ptmDU6rdRDttb92p
         HrdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681653; x=1797286453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0AcqifibGPn2jCJRtIsEgTrfIRI796NWXLKrQXUGJSI=;
        b=yCXj1sh9od6BYmyIfd+A3HSbPlFXKPEi/6B2vvei7LavA0ZGf4YZYQ364nGb5l7MSR
         7rQoEEjbIOQoj7twe41g/od6dF8ezYZ5ktM5E0fvaahuZMoIK3EYl0fh0QIBlEbI/hxo
         kg6dbQjw8vjC+Tv8oM/ES6CcmiPiI+pyRODKTkgYpTI2Y3jSUacEW48KBKZ8ccboMUeZ
         i95E3My65p9i/tCjEEMZVzgT/bnPR6uQQ0kVsc64wyTiZVMNAJ80LXzzccAemmaGd5PU
         l/Rx+vCDJRTN7qQ8JSh8829WhPPeE+Npi7aOW2wjVFdApzF4evdOYuyY8LRliyHvDVAU
         9KLg==
X-Gm-Message-State: APuU4Z/243WwXxKU1IMh0oviafYO78kHPOPAQrP56jEXOylJnIiVNv7+
	dYAOPiwGT2eaTE7LHYITGl/U5MeWthbvgaDwKLshL8wdYwvi2dM1m48R62Ba+6au
X-Gm-Gg: AZFdTZeYm9E8RUo9TeX78sws2JDI3VwtZslB5s5I7DwSNPKelEv2Kt+xkQKx7wyrZ11
	sSZLFz7NqbgzW+q4f9RKVGqpgppGdVkOdHESY19F4o9zYGz1aqMN/HyzmMrmQG7Kd2wS3zlBqHk
	W1zh1c5lf/p9Y3uWD1eu4wPWwil+4CYUnyWezmfnXvj/m+Qyv6J4xL2bsXkI0LJc7ljxhfZVL4o
	LT0z+nyL8YWTmjnNkjqmjNvJpesbmDzjIzCggceRfnrmDI6iq3UYj/2mcLAhwMVqTkSdo6YcCO5
	VCPGJi/bXe6lDBfOOqQbwz4RAtFKCfl6Gq/j4ZTkWBPOGqahKOzCzgSESDVRiyc1NfhnG39DrOH
	aWI0EPk2w/frzB6Lkrwp3912JqNYInDsg1jgNWYw7KSAE38Spiq1n/JPDhBTYbWL/rk96asby10
	Ck/BQPOXhpsB/AxUgPkTIN/96qi1zQdF3PJuhZaTiqRGyo5s8b+hcmgVOdO1GAaa5j775aJd5+I
	Pxgfwjytz4JQOXJAhA0NsnxC89qDVt1yoJM0L5v8RYjEXECxJ8Qa/dxsikSF+a49zSqVwhRLocq
	wRevHY8CHj+rKQfpSomgo0e6XDiMYZ0pey7J1hLwai5UtjDEWpLJvbv2PrwNeWubmElsYSC4JON
	S7XUzWWSXToFJL6ZgbQ==
X-Received: by 2002:a05:600c:34cc:b0:4bc:8dd:dafc with SMTP id 5b1f17b1804b1-4bc08dddc4fmr18565e9.25.1796681652629;
        Mon, 07 Dec 2026 14:14:12 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf39a0sm10819665e9.1.2026.12.07.14.14.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:12 -0800 (PST)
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
Subject: [PATCH net-next 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Mon,  7 Dec 2026 23:13:52 +0100
Message-ID: <20261207221352.64396-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207221352.64396-1-wafgo01@gmail.com>
References: <20261207221352.64396-1-wafgo01@gmail.com>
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

The IMP port of BCM53134 is a SerDes. Until now it worked only
because CFE did set it up. After a switch reset it is in default
mode and no traffic passes.

Do the same setup as the vendor driver: enable the IMP SerDes, put
it in fiber mode and force 2.5G.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 29 +++++++++++++++++++++++++++++
 drivers/net/dsa/b53/b53_regs.h   |  7 +++++++
 2 files changed, 36 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 2a18a6393103..3b2ea282d00e 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1519,6 +1519,30 @@ static void b53_adjust_63xx_rgmii(struct dsa_switch *ds, int port,
 		phy_modes(interface));
 }
 
+static void b53_53134_serdes_write(struct b53_device *dev, u16 reg, u16 val)
+{
+	b53_write16(dev, B53_53134_SERDES_PAGE, B53_53134_SERDES_BLKADDR,
+		    reg & 0xfff0);
+	b53_write16(dev, B53_53134_SERDES_PAGE, 0x20 + (reg & 0xf) * 2, val);
+}
+
+/* Force the IMP SerDes to 2.5G, sequence from the vendor driver */
+static void b53_adjust_53134_serdes(struct b53_device *dev)
+{
+	b53_write8(dev, B53_53134_SGMII_CTRL_PAGE, B53_53134_SGMII_CTRL,
+		   B53_53134_SGMII_IMP_EN);
+
+	b53_53134_serdes_write(dev, 0x8000, 0x0c2f);	/* stop PLL sequencer */
+	b53_53134_serdes_write(dev, 0x8300, 0x010d);	/* fiber mode */
+	b53_53134_serdes_write(dev, 0x8308, 0xc010);	/* force 2.5G */
+	b53_53134_serdes_write(dev, 0x834a, 0x0001);	/* os2 mode */
+	b53_write16(dev, B53_53134_SERDES_PAGE, B53_53134_SERDES_BLKADDR,
+		    0x8000);
+	b53_write16(dev, B53_53134_SERDES_PAGE, MII_BMCR * 2,
+		    BMCR_FULLDPLX | BMCR_SPEED1000);
+	b53_53134_serdes_write(dev, 0x8000, 0x2c2f);	/* start PLL sequencer */
+}
+
 static void b53_adjust_531x5_rgmii(struct dsa_switch *ds, int port,
 				   phy_interface_t interface)
 {
@@ -1678,6 +1702,11 @@ static void b53_phylink_mac_config(struct phylink_config *config,
 		if (is531x5(dev) && phy_interface_mode_is_rgmii(interface))
 			b53_adjust_531x5_rgmii(ds, port, interface);
 
+		if (dev->chip_id == BCM53134_DEVICE_ID &&
+		    port == B53_CPU_PORT &&
+		    interface == PHY_INTERFACE_MODE_2500BASEX)
+			b53_adjust_53134_serdes(dev);
+
 		/* configure MII port if necessary */
 		if (is5325(dev))
 			b53_adjust_5325_mii(ds, port);
diff --git a/drivers/net/dsa/b53/b53_regs.h b/drivers/net/dsa/b53/b53_regs.h
index ee049927a63a..33ffc5903083 100644
--- a/drivers/net/dsa/b53/b53_regs.h
+++ b/drivers/net/dsa/b53/b53_regs.h
@@ -60,6 +60,13 @@
 /* CFP Configuration Registers Page */
 #define B53_CFP_PAGE			0xa1
 
+/* BCM53134 IMP SerDes, MII registers at 2 * reg */
+#define B53_53134_SERDES_PAGE		0x14
+#define  B53_53134_SERDES_BLKADDR	0x3e
+#define B53_53134_SGMII_CTRL_PAGE	0xe6
+#define  B53_53134_SGMII_CTRL		0x00
+#define   B53_53134_SGMII_IMP_EN	BIT(0)
+
 /*************************************************************************
  * Control Page registers
  *************************************************************************/
-- 
2.56.1

