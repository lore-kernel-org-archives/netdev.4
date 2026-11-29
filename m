Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795953451;
	b=XB9DOY6OS2NSE5sx1dVwfc8UQZgiUOub4NceunjFbalPuXiCIi0PqoWzWCtN83bhow8T
	 I27gqo1oLJYKTXrrNbucH7I9+dXGiSMz2RnTAW+DZQmrRC/9RGP95n3KaTVeklEaFw1Gq
	 V00uzK/xRm5Q6e6CkhewKDMyONHLxBGDGPctZ6YhWwV5O+xCp4WuE+UyYAlGxelaehsiT
	 m5D64aPx4NK9lLAvaaZeEpyrHo8yKR9bNCaHLcSvOzLbeNPtS99bTuXTw1cnw7g+NP/5Z
	 LgIbCZAkj/haB+W/ij6jlmz81ozqxYSjGuezerG9VdcSoJgM7Gu3SeozBgHOALZWNuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EvQSwGI5ZUPRfIIZHvQC5T88zgvOAliEBOOpBBp5oOY=;
	b=HjK8i+7652ZSI8sAbHA8AXwtqhWRt7CGzPG4fmsK3q8qUtNbeYDP4EqX1W2MLFrxWjUJ
	 S0Bhnwx6CbTmPQFx92as9+hG1h3j5HvuslHIFyBOeAz0gD1ZfFUrIlow2xnaoXqtIzzlh
	 mkQD6aZXjVUIpibZEioeq7Zn5YUG3V01rdgV6eWj4xlrsom0+w7DHVCmamh0/YYI+7KCF
	 kxlZxbu9Z73x3IVHTgAMjwVyZxXyjUDGoFrKZv5/Ji0DkPXId5AuOpL7GNSYbYwfdq4GG
	 yQt2/gY0O3431/YR63qchfN7t18bGxsBUuWveGXEz92C93nCgbZEoEsRfDCThHBbR8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUMFJpwr;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A0E606A331
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 11:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A0E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUMFJpwr
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so4157773a91.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 03:57:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795953449; x=1796558249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EvQSwGI5ZUPRfIIZHvQC5T88zgvOAliEBOOpBBp5oOY=;
        b=dUMFJpwrKmkeVQOdodWbxfYoDXQO20PCsmr62iCHBpCaPAAxprjcbtGGKVp8EnU/4K
         Xmf0NW7lgsZuGDrmHb+zolLGJqvrp7q49N3Ia7cdLy6LlYR5MuSzSMnwDZ7urG1Xs0Ie
         oLekr0mcce0Mt7n1XxmCdqNiS6hmBkN7U1v5Ux2LUMpgSYbBVBOI1U45OtEjdu1p9FnH
         xw3kSUiITSzQ+DnCExYTy8Ps+4vvXMhDb2lgpWBKf4z7w6F0t4qim8ZIFtLsEbBkZIeQ
         RVbySAPx0xF47NAmarVNXIHY3RseVBtmap3Y+9cSLXPK2NGaP08mk3MwlbPrXxd+LZ55
         Urdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953449; x=1796558249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EvQSwGI5ZUPRfIIZHvQC5T88zgvOAliEBOOpBBp5oOY=;
        b=A8E/+u00tEglpTswO6K2P9MGuqaEjQ+Ago7MyfUfM/MCCYxk80+5Hp6svjg3zxpWTt
         u118BEtmJCRfwgkBpoyMS2TBjWLh2LBD2GqHrZLD0G9Wss5NGdJzry57Bq9A4mpsq0oB
         XakmZb5Q2Mtta6y5g/4rk2uVSbbYHfhHA3VqyLdlX/fVKuqa2wsx21RpLC54T/NPJIIn
         y3dHiAvJFbe80ZAWBhEUC0vqwEJ2jwNznmEC6mEsSvXSM0r04MJK29bsKUFUz+PVT/xG
         OtaekMMfBhtLPto+HTOdybHtdyf1+BOr25WlEwNV1pXAvTmw7icdO1VEhWr3mxIL63bO
         /lOw==
X-Gm-Message-State: APuU4Z8MRZ9XUwJH/EusEBbYSk+/xfSen5r7XQujFIBbrVcijRrthlXh
	As5zM+KDkJAm9kKonczQ/MvS9qx1UzbZMvM9yK6KwDsjsJH83qo84pSwbrN80A==
X-Gm-Gg: AZFdTZd8cc5GkywDj7U+3HHyOXaFVh5XWPb4O3LIBR4QhRTxiGj0kjObT4L+MoVYwYT
	XL3gas7Xav90dYW8IFlWRtsBTMWAxIJJhYcbFOyp3bKHr90a9bGxKcdplnQ4Kgmwr63TU53jY9Z
	7wGxGUe1VBvE28dEvWBPwdWZfLZVw3jglSR9O6n+U+fsRpHLFMiEl+JgIs2la5e6iZC2Zhu7G9+
	RCC2VqU6yU9Omj9VJiLLRhPUfHUxc0dHPbWJ5dJIZZ/BKXy7emYFf4Nh4sqqQujPzCu/4QkmnfM
	6VG8YOkOKhWNEk5cOgAWm1g/RPz+L9jsc2I7DdCLZrdJy03gPLwOQZm9Kqvf1WEqnzsR6a3qR2I
	4eB3JBe1EfarO4tcSW+Fzk87RPipyK7NUGAQRp7qkIhLX1PzoemTC8bzwQ77q6wL+NmhVbJT77j
	7cL0kg1nrwWKAg6+cwu8pYWMI3zwNDDE5ixLRu8AuUhj/sfp4Lt+gswqJWvaLCXicDdJXYXYlq1
	zFHbyexnQlwab/OhXxFbiMCOcmJ4xS/2FaNorJ/7Pcg5Jdup2tBtypPzAX7toxBbhdQkk0gaVf0
	4PgjTdYzNyHqe9bkE7ejwW2tuQVXH/VNsrtT1WnpAyUgqxtU+61gUpQb
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b41c9e45c3mr30891531a91.28.1795953448778;
        Sun, 29 Nov 2026 03:57:28 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:7680:d30::4d0:13])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm49233040a91.13.2026.11.29.03.57.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:57:28 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v2 1/5] net: dsa: motorcomm: Remove local cpu_ports_mask
Date: Sun, 29 Nov 2026 19:55:48 +0800
Message-ID: <20261129115556.1669188-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129115556.1669188-1-mmyangfl@gmail.com>
References: <20261129115556.1669188-1-mmyangfl@gmail.com>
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
index a21d4bb5e141..49c9055c7512 100644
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
@@ -2377,10 +2378,10 @@ static int yt921x_chip_setup_dsa(struct yt921x_priv *priv)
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
@@ -2417,7 +2418,6 @@ static int yt921x_chip_setup_dsa(struct yt921x_priv *priv)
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

