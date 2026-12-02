Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204062;
	b=Ur3BXcaCpYP5hqRK/yXyb5WEbAXPEl6THZXmQlSV3s4UDTZ+mC/+0bGDe5toHri8n2b3
	 b0NPGLB/xZ66LE/sTh+hadKiNeHdeSsVt+AZPkyk52q1lyjzet19s35BRA7Ei9cpoN2UA
	 VM+ShO6+FBrVVjXk0IY1Lv+zsTZ+Hggfw+Wokl9AdsH7B6yVlVGifzXbKJkR/UpZEWi4R
	 UegCDs/0B1JA938EVI8B/BX0TsXJWi73HKsbzW+n9F37JjP43xOTN8p+l/Ig3eavBrVem
	 Z5Wstxn54qfsf99rqnP4jddmLRzaO2BRRRCaDmuIW/T1+KExyvaWnJ6OpaEzo6Utfxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uWa0io9QUnYzCELcxbrhoArfh0ccLi5pmZpPVLDc5lY=;
	b=EKQW63BEQbw1BIcWvaXlbXsFeAvNimJ2zQdPGGqyhS5O1Xm2w2tjWoHcsf61BtG+K35f
	 RzmS1Qtt1mel7TYzRAOJypjg+xYet3uZvHg2iSh3p34IyDZXUXFkKG+5Oo0+j7cfbbD86
	 r+ATFxtzGM12hAdYAHQ6ohiQVmBMfFy0rjpOYA/6JqVyHkUwxiLKSCiXzK+crWgtaPqF8
	 xrr/T7D1tFPGnSHBagTSj8i/WcLXq2DDLsbk7Lvosr2u7fDVo+N3DKuBqVZfpvHoDUaD2
	 3uljObiejVSoR2Tn9Jiwz2CtD4vIkq18DzgY6dbE4phTi5HzPwFZJUJxWc9rrHh+KVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nljyplSN;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A41606A68E
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A41606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nljyplSN
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-49412eb1474so8608074f8f.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204060; x=1796808860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uWa0io9QUnYzCELcxbrhoArfh0ccLi5pmZpPVLDc5lY=;
        b=nljyplSNihP2tLEY8rpJpueaHt5jfAgosiROtpEPyF9QvrjitmgXto73FOq4OrdU8N
         ZIY3tX2O7KAFtxP0QFdwoWUuEuZv80MBVQugfoiiye7OpuUohPuN8nb62vovob8lDowj
         h+VEE2BjpzxdvA2U+16jRfxQQccE9HciB7jrzIB09S9rUUfSUj+oXOHs1tI+0XWdzO/Q
         xZv0yNxHxAvow1cCsrcWy4YITipkqNtvYVEgLwNqpux/lAEmiMoBycjEB0vCYMBoL2gv
         SgSzrAotqxGJKB3vdrpxlgQF8GkdGsCG7LqzbDvi9avWJUu8rVqCgvnuh4RS3OkYMXDo
         BMGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204060; x=1796808860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uWa0io9QUnYzCELcxbrhoArfh0ccLi5pmZpPVLDc5lY=;
        b=yfKdgzxnyr1S7iRXaCb2POWYEuWKTSDk26XZNygkQ9QiAB9T9Y3LEjJ/b9Dps7r93A
         xMYZDzVhl4jZRXHIb9a3YEz3MAUDUTaWRMs5BpLgn0AIe5sPQ3SsCr9QaEnnlpRDCWYP
         fp+HJXFIvsnjXriG0Yqu+AZwZXtScz+mWbN8Efco4AYshLQJ2J0cM5CPlnFUnUp668aW
         eZ7Xv1m/CuEiUoQ5yruAcSnA/ZxOQb1MsGsYaz9vGnIQd15RRn9N6KNKhG2ghMVc1nPk
         ZIUIsLfCiPif086XVqUiwrFD5n3m49KSO6Ts8w61Jgy19eHKHYmaXv8c2owFj6PCVwCB
         FOZg==
X-Forwarded-Encrypted: i=1; AL+hErFlfQwyIHrKyP57tuXo1RzBncBuk6GW7nmD+UzAxbryEVEVuWN9Q1opg7/WkG4n27j6id0hGZ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XAXt4JTF77aK6tV0EGdZcx2cm16naxBWm/nkzQs6Qor5TK5IW
	snnQF1EPM8M+KbIozjsS4KeivhrY+U3Ibdo2aVKvQkXgEtSvUOQ91KZe
X-Gm-Gg: AZFdTZeW9xCbvbJ/KbnbcuskVlzlOhm0vRig+SpteSytaWmoHr0yyDDklBKdCPFL3fR
	s8XkrDHexOqNSwy84fREaDS0I5EXXbftTSbTIXDU372OyZcX29tKE845wmNE8S4+ZT3UMN/kZ1e
	jKDKgJhObaEcgtByk0YqaNV8bmbS/fA9lxRomAaobj2mmJsXZiSu1qKWYP6ART7kvdZnXXvOHCD
	5GyZc5N5BXXKkSv4TqO1hADipWUDYhz8NvLwufYkksXzdNECyusVqB/J/DoPSUyDva6Q3afL83C
	vI+KaME+YDUkG5cCIFlzg9wfQuvjoCKiNI3eWw2JuTaoZN82vzFroPgisO4T3G/X1MmwTnByid/
	ae42cDA64KCh9h/G6hF12/pA7GKLpb6PmFwMh4RGOnRBDXhzh+zLtzPhu/aeHrrJtsd8wgRpqXj
	qxOG3AnyD0FFUVgaGOqRe/IvLGxvzfu7ViO5nwDoQQBdwIWF1Qagbl5hNR6O2W2lYtx/tZGfKip
	Jbd+rm4WRgSa2LjaNVD+Wpsuae2/gD7Xt5CbIh2gN89n/iC6oZ4z0qc1scX7+0XeIX2wMH4rt64
	CbDLYal3VNxqeheKqWtS/xhgH5MmGFfBsUoFz/RgNmimgz7MP9vxavglV479d54hWBNTEO38CD3
	3canMPa7NCp1RExl5ULIbVn0IjcTIwq2BIvRZMBIW0bqh6Qkckz0OLyK/w4Wo+1XFEP5Lgur9wN
	U=
X-Received: by 2002:a05:6000:4a14:b0:49d:7e8c:e89c with SMTP id ffacd0b85a97d-4abb6a26cfbmr73502177f8f.42.1796204059162;
        Wed, 02 Dec 2026 01:34:19 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:18 -0800 (PST)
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
Subject: [PATCH net-next v6 12/15] net: dsa: rzn1-a5psw: Add fixed frame length workaround for management port
Date: Wed,  2 Dec 2026 09:33:53 +0000
Message-ID: <20261202093357.15693-13-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The ETHSW IP used in SoCs such as RZ/T2H and RZ/N2H has a hardware issue
where the internal mgmt_tag_vld signal is asserted as a level instead of
a single-cycle pulse. This causes the frame length counter on the
management (CPU) port to over-increment, so valid frames are falsely
detected as oversized and dropped.

The recommended workaround is to program the maximum frame length
register (FRM_LENGTH) of the management port with a fixed, large value.

Add a management_port_fixed_frame_len member to struct a5psw_of_data to
hold the SoC-specific value. When it is set, program A5PSW_FRM_LENGTH
for the CPU port with this value in a5psw_setup(), and skip updating
FRM_LENGTH for the CPU port in a5psw_port_change_mtu() so that MTU
changes do not override the workaround.

No functional change for existing SoCs, which leave the value unset.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-18-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v4: https://lore.kernel.org/all/20261104182105.1102555-13-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - No change
v3: https://lore.kernel.org/all/20261014131906.990077-12-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Marked of_data as const pointer to avoid build warning
v2: https://lore.kernel.org/all/20261001154326.754314-11-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added info about the IP issue and the workaround.
  - Updated commit message
v1: https://lore.kernel.org/all/20251121113553.2955854-10-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 drivers/net/dsa/rzn1_a5psw.c | 17 ++++++++++++++++-
 drivers/net/dsa/rzn1_a5psw.h |  3 +++
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.c
index a768b0545e02..05753538c5ed 100644
--- a/drivers/net/dsa/rzn1_a5psw.c
+++ b/drivers/net/dsa/rzn1_a5psw.c
@@ -217,6 +217,10 @@ static int a5psw_port_enable(struct dsa_switch *ds, int port,
 static int a5psw_port_change_mtu(struct dsa_switch *ds, int port, int new_mtu)
 {
 	struct a5psw *a5psw = ds->priv;
+	const struct a5psw_of_data *of_data = a5psw->of_data;
+
+	if (dsa_is_cpu_port(ds, port) && of_data->management_port_fixed_frame_len)
+		return 0;
 
 	new_mtu += ETH_HLEN + A5PSW_EXTRA_MTU_LEN + ETH_FCS_LEN;
 	a5psw_reg_writel(a5psw, A5PSW_FRM_LENGTH(port), new_mtu);
@@ -993,8 +997,19 @@ static int a5psw_setup(struct dsa_switch *ds)
 		if (dsa_port_is_unused(dp))
 			continue;
 
-		/* Enable egress flooding and learning for CPU port */
 		if (dsa_port_is_cpu(dp)) {
+			/*
+			 * Workaround for ETHSW IP issue, mgmt_tag_vld is asserted as a level
+			 * instead of a single-cycle pulse, causing the frame length counter
+			 * to over-increment and trigger false oversize frame drops.
+			 * The recommended workaround is to set the maximum frame
+			 * length on the management port.
+			 */
+			if (a5psw->of_data->management_port_fixed_frame_len)
+				a5psw_reg_writel(a5psw, A5PSW_FRM_LENGTH(port),
+						 a5psw->of_data->management_port_fixed_frame_len);
+
+			/* Enable egress flooding and learning for CPU port */
 			a5psw_flooding_set_resolution(a5psw, port, true);
 			a5psw_port_learning_set(a5psw, port, true);
 		}
diff --git a/drivers/net/dsa/rzn1_a5psw.h b/drivers/net/dsa/rzn1_a5psw.h
index 58690f5f3887..942931cbc402 100644
--- a/drivers/net/dsa/rzn1_a5psw.h
+++ b/drivers/net/dsa/rzn1_a5psw.h
@@ -237,12 +237,15 @@ union lk_data {
  * @npcs: Number of PCS connected to the switch
  * @cpu_port: CPU port number
  * @tag_proto: DSA tag protocol used by the switch
+ * @management_port_fixed_frame_len: Fixed frame length for the management
+ *   port to account for the HW issue.
  */
 struct a5psw_of_data {
 	unsigned int nports;
 	unsigned int npcs;
 	unsigned int cpu_port;
 	enum dsa_tag_protocol tag_proto;
+	unsigned int management_port_fixed_frame_len;
 };
 
 /**
-- 
2.56.1

