Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610256;
	b=1L4zKmtmST1SxjJXhxFA6U8QUDbUOsNXfheTCb1doVvwNx4VsMRqnphoYEI+0x3+b7fD
	 sj+KVBHkJ5vMsPS4SUtb1SP4AIoYzB0p5UkYG/GzpH7yOvmKdml1BUvuikwHpODdm/Nt5
	 V3i801Fbhy+636WrSqnyIklwKEfpURGDwMchdEVUKrpDNTh+4ldsfVBaIoVHEj8t9kkM8
	 40EjCmkP4PS5589p6GWNZUiz62RLQ7C/f+mvJL/8UfrLAd0r0lXrfqHV3v6Z4xxgyX1pj
	 bUBEzeoGfViYlzf3GNkut8H0pUBInL4cm78VREW4OVG72HvvOAQP5//a/T2oq1/YBpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
	b=0bcpmk25mVWqhmF4acyE2wUbfMbCWmlnC5U7mztx/nb/M5y7+a8feKQzviye8AVkK30L
	 8VXuiW3AD1Q0bldfAgbtOb1mQIasTRSlujHM/O2gTGYflGimfd9Zf3yZfzuWvuKtjGcnq
	 5CRYnZnhCIMi7L+/cW70FgH6211e/cvwVpdSIj/Sxsxwr2uJiZF8qvN4OKIKPRxPPS1ES
	 h8S31YX4vMNf8fsSlNZI5shSOP0N9/ogtJ2h3lhW+J8GaKWrcnbThBHZwR97fzM87ozvI
	 zXxVcMmFGHoEOycD55HYqmw8Ozs145ijOcNGpL49W9hy5BXAhkwYXdPkUJT4NejH04A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LQrhftR6;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9837D606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9837D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LQrhftR6
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f11330e550so16784455ad.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 18:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610255; x=1797215055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
        b=LQrhftR6LJY/ilkmGsiRoCuq743KrsgKuG0b/LSwMeRTxVC1yRPMbpv2JSdpn4wiY2
         3sOjE9EqMHXlupOH+AhWXoXgk8DQz9IOofJLGYwXb1c1zoBkzZNMF2yAW6LQ6a8bnZ5F
         AvNVWTQmaELEFTI+6QiJU+rPTZUD+zZKgZkv64R4qf/YYaT8toPd5Rdu6jvuR2GhYmL/
         j1Kg3Lsh+caxBHAj2LXhqNssm2G787yP1eBY3nNr0Maqcd2JxxTiqViznbVa0bmgHBQm
         PdUKSsooTdMzk+RcF0UyEPe8PfAg2+EdfWc6ohivecZy7eQJi+0BeA2cSakVzQujM/F5
         lCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610255; x=1797215055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
        b=TKDREcxtkQfbktlYYtoK0l3HRLQORpWCRmo0TomykzywpnXtzeQn1wHxPxSVlSG0w1
         V7VqVdgadhwlcbMr0jVNyCgaTMI8t0ov14LE//xCWRfUr4WkLjiec66244paXhGzfIZ9
         /bgg5rWklGBplCae8dxU50q2amBXLa29EOLphPDCIKy7QC6gKXZDkDsN4MDxo37LgWnl
         R/kg2x0Blr7Q0HERB4bc90lqISGmZ9XYbf2LPHSunuXPach7kIQ8EzteSfgnpv0v9bYi
         H8S3X/A3VGJtvHORafAl8P2yfE1wlgs2uKaNFtHOsQq3X5uRyFxEzMPJR0PZzoTmEHuN
         ddnw==
X-Gm-Message-State: AB4q+uH+F2fKnvtZmRaTgW+LZHx0+SPXL1SCRWuJUxHxLDTxp/1KaK2d
	7Vzxa66UCqPOdFdO1TxQ3nv3Dw8Hcccn03Mlmu3PP/kxxC9+Y9kecJWfhYG448xq
X-Gm-Gg: AZFdTZd5niFKvqZcWZE191GbNhaSo9sK72VX+2yEAV9hk0gIGkun+Xc5JiVl2cKdgsa
	ERyLiGLcNxUCR8j0SpbSXABG7APNknRVCKU1VHdh0Yoru8u+bbpUmoT2LJ2n/EFwXI2zA+kCTbZ
	LRM0jVH+JjO23mSpruG/BK1Q21nUb1E9nrKwzYAA4pU792BnjxsmYBZqnxOYa+lHaal+MXdsxXn
	WtcW8jb61Wq0/ZYRkeFfdMcliP2uXDgrJp3zlIbmRkmZb2pfi3YKwcaWrDeko+UmbzPrE4LlIzN
	AdYfYM/AH8JXf/h6nQoj5x26n+iZfWfF4jvvKAVhb4uZrKB3iwSTO3PAcfwjr516LnTHy44ru9v
	c7oV8/wmQ3g19EZQA5QPBcLL+N4KZ8WVNe5xlCbIrPCLXzaMY7NnOH+AdPtVXxeaEKXiHE0RmzE
	ASu0nMLSQvuKj33sLHQv+bGcnPoZYOYQzLfxZVeLwnte921Kr1b+J0VX4BQE8UrSjVYMjpPB5vY
	oNVTkIKaCnCHsRMOlB7R6znjh8TGSQmJG+owkCLt4vTsaij2jR7KtMAnoaGKOOHviqHrID75Jq3
	0iT99cC8WmUgq1Lrw96DtzsMn0+M/H2kiquPWgBBI+Tn3bcK2eTq3qY=
X-Received: by 2002:a17:902:ce08:b0:2ed:2176:244f with SMTP id d9443c01a7336-2f1ba22232amr88511555ad.51.1796610254521;
        Sun, 06 Dec 2026 18:24:14 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0e3sm40003505ad.33.2026.12.06.18.24.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:24:14 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net-next v6 1/7] net: dsa: motorcomm: Remove local cpu_ports_mask
Date: Mon,  7 Dec 2026 10:23:50 +0800
Message-ID: <20261207022358.37700-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207022358.37700-1-mmyangfl@gmail.com>
References: <20261207022358.37700-1-mmyangfl@gmail.com>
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

Use dsa_cpu_ports() and dsa_is_cpu_port() instead for a clearer view of
code.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 18 +++++++++---------
 drivers/net/dsa/motorcomm/chip.h |  2 --
 2 files changed, 9 insertions(+), 11 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 82f364986aeb..c96512faeca2 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1101,7 +1101,7 @@ yt921x_vlan_add(struct yt921x_priv *priv, int port, u16 vid, bool untagged)
 	u32 ctrls[2];
 
 	masks[0] = YT921X_VLAN_CTRLa_PORTn(port) |
-		   YT921X_VLAN_CTRLa_PORTS(priv->cpu_ports_mask);
+		   YT921X_VLAN_CTRLa_PORTS(dsa_cpu_ports(&priv->ds));
 	ctrls[0] = masks[0];
 
 	masks[1] = YT921X_VLAN_CTRLb_UNTAG_PORTn(port);
@@ -1256,11 +1256,12 @@ yt921x_dsa_port_vlan_add(struct dsa_switch *ds, int port,
 
 static int yt921x_userport_standalone(struct yt921x_priv *priv, int port)
 {
+	struct dsa_switch *ds = &priv->ds;
 	u32 mask;
 	u32 ctrl;
 	int res;
 
-	ctrl = ~priv->cpu_ports_mask;
+	ctrl = ~dsa_cpu_ports(ds);
 	res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port), ctrl);
 	if (res)
 		return res;
@@ -1306,7 +1307,7 @@ static int yt921x_isolate(struct yt921x_priv *priv, int port)
 
 	mask = BIT(port);
 	for (int i = 0; i < YT921X_PORT_NUM; i++) {
-		if ((BIT(i) & priv->cpu_ports_mask) || i == port)
+		if (dsa_is_cpu_port(&priv->ds, i) || i == port)
 			continue;
 
 		res = yt921x_reg_set_bits(priv, YT921X_PORTn_ISOLATION(i),
@@ -1323,7 +1324,7 @@ static int yt921x_isolate(struct yt921x_priv *priv, int port)
  */
 static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
 {
-	unsigned long targets_mask = ports_mask & ~priv->cpu_ports_mask;
+	unsigned long targets_mask = ports_mask & ~dsa_cpu_ports(&priv->ds);
 	u32 isolated_mask;
 	u32 ctrl;
 	int port;
@@ -1436,7 +1437,7 @@ yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 			u32 ports_mask;
 
 			ports_mask = dsa_bridge_ports(ds, bdev);
-			ports_mask |= priv->cpu_ports_mask;
+			ports_mask |= dsa_cpu_ports(ds);
 			res = yt921x_bridge(priv, ports_mask);
 			if (res)
 				return res;
@@ -1511,7 +1512,7 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
 		return 0;
 
 	ports_mask = dsa_bridge_ports(ds, bridge.dev);
-	ports_mask |= priv->cpu_ports_mask;
+	ports_mask |= dsa_cpu_ports(ds);
 
 	dp = dsa_to_port(ds, port);
 	brport_dev = dsa_port_to_bridge_port(dp);
@@ -2382,10 +2383,10 @@ static int yt921x_chip_setup_dsa(struct yt921x_priv *priv)
 	int res;
 
 	/* Enable DSA */
-	priv->cpu_ports_mask = dsa_cpu_ports(ds);
+	cpu_ports_mask = dsa_cpu_ports(ds);
 
 	ctrl = YT921X_EXT_CPU_PORT_TAG_EN | YT921X_EXT_CPU_PORT_PORT_EN |
-	       YT921X_EXT_CPU_PORT_PORT(__ffs(priv->cpu_ports_mask));
+	       YT921X_EXT_CPU_PORT_PORT(__ffs(cpu_ports_mask));
 	res = yt921x_reg_write(priv, YT921X_EXT_CPU_PORT, ctrl);
 	if (res)
 		return res;
@@ -2422,7 +2423,6 @@ static int yt921x_chip_setup_dsa(struct yt921x_priv *priv)
 	/* Except for CPU ports, if any packets are sent via CPU ports without
 	 * tag, they should be dropped.
 	 */
-	cpu_ports_mask = priv->cpu_ports_mask;
 	for_each_set_bit(port, &cpu_ports_mask, YT921X_PORT_NUM) {
 		ctrl &= ~YT921X_ACT_UNK_ACTn_M(port);
 		ctrl |= YT921X_ACT_UNK_ACTn_DROP(port);
diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
index fc315f1d8f87..d5ed580f8a78 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -509,8 +509,6 @@ struct yt921x_priv {
 	const struct yt921x_info *info;
 	unsigned int meter_slot_ns;
 	unsigned int port_shape_slot_ns;
-	/* cache of dsa_cpu_ports(ds) */
-	u16 cpu_ports_mask;
 	unsigned char cycle_ns;
 
 	/* protect the access to the switch registers */
-- 
2.53.0

