Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523670;
	b=EvFx3y8N+V/jCMKedsu+PH2efsiKdVnvqucWBqHuPbuJL/XXcbSYMCe7XvYCgjoKX31k
	 MhJAwMk/wTsuxsIe2Es7v474XDiU4U4+RU09mDP3G8PyPv0rn72b/wQfCvvIQsaYPFZQn
	 max2yf7AKhhoMCrGgFio6y+rt08BzIzntAcTpRkehNhea6lPWr7ssViDLfK+bndRwK1Fr
	 MjxcuwIpkKdQiwSuHp2F3jOiq5VOI3wcqv2UuITzZFXfx1LVn4uTAA9E8oPw3dx0goxjX
	 MYqApBKupmWrZZELU1dtkoulGfHibOKzrCVX+RHr1zMVShcWISfViKnESvSCAwE2zqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
	b=AF5W8nc1ISBZ32iBr76OcL+FmRz5s5F4FOwr2RXxGbIdEF6wHTP+NEybQsoxcwSI3/64
	 64Ss5/mF0ri7k+4k/o6HBiFiyZ8Mbf1L//67baLbK5qACyQUGqyH5kbSHghO5Ycm+IOXZ
	 ISQlK5bsCI60hMt+pdSllF6hQXBbL+elg7OeO/Hxlknzzcm7iJ98Lm7w4JzBLZ1cFNW5X
	 fvKea+Jij+wsODQEf/mYMgpDV/lnJ1sMi6HgRrSF04dEqVRpF3JsGso/A05taOnhWuhcn
	 BP/Dax3CiqKpr6TFbGT2weWPvfuEFq0kauEUFuhaM+7TrTsbJW8oBry7SMz/5wYyKgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtT+2dwO;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2914606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 02:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2914606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtT+2dwO
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so930449a91.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 18:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796523669; x=1797128469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
        b=PtT+2dwOz1dKhIPAS5oZd+imsgcHbAXN60ux7fOmqplFf/9TE4Zxc7mAsg4/dYxV0J
         R/ryf2lNU4XKjsmDiIy6XVmRTaZy1JYZkbg22DXiTgEQ+yXePHNIhvjo9yAebC/MSEE4
         QlogwRJwQu8D+oUbXbxfv4XXWLmDmh8YLIy+w0KOYSQHGLIhGtCP6cFrD4azdDWxCUKa
         zDel4WaTuaAis6gRfUOMAgLcFR7AE/+lNple1i47wssgAFw/tMOQvRHCgZWjLAKi44Wn
         0lIvl6bSIIc+cBN1BAd0vTvbMoX+KeY1NrgAyS1JeREdjYPm+IE/NhrEZuckvx3n9tbF
         o4rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523669; x=1797128469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
        b=EKRsNfwENXCfaUI3TCr5yFhHbt8/253X3pnzz4E4IwVDKZCjFQp3wRx9Fc7U4Ma8NR
         LRQqPXBq6N/pgtvWBpob0nsyydLUuCIiueGwPeGUURr/ZxfbbrLiWXk9TIrOE6DJ6eDf
         ZCRaMHrAv5N9xgKpOsa6PsX5L2LX/HqAOVOGP5EYur+b+jo3I6Zq9fG4uoEUV1umE8i+
         MrM2J5Q5sCzrQsHd41875VvLJuIUstHB3ZidwcOW9/mE2LSHceQi9upj+Pizii/Yac1k
         PcrFjYRK2+TTElqE//DgLITedjq2yTEBwd8LkvM0esgdx5lO7tyuquL2eTAYKKSrEsih
         8+Dw==
X-Gm-Message-State: AB4q+uFbg/rjgsEMs3+wS9q+1Tw4TCtaQOHe3n6V4bT4To5jzy0GUoJO
	hftGtG3YGKPEfYY1qOJOqcnrm7hVpLr0+JvlclCS/xhPXpRMXHMiS/p1/kBTYeGF
X-Gm-Gg: AZFdTZf/UQoQebUUfasHf0AvGc2rwY6QcakKhvkvTP7mH3uoi4ZfcyFndoYEooVN4rC
	O0+OS4zop3ep/FMXoIKVevzudoUZizzYw0uxHmpv1QSc8ao5Ho0YRMHe6C2a9PuahScVw8XdRTw
	HxtR0MIEaEkPh2bMdsJde/CesxlOO2NvYDeu/wVZUGPBAVvMxZD8tFr9WV3gbsjqxoJcNVEjPZ5
	freyyyOC6Fn9ll8QcrIOZRIXHfeYhMzX/ugC8dMpTUwBivNGeHRQU9uNOvkIZiyJ4vXZ4gLedce
	v865pxe/5MSq2r90UTG4GBPaUu+3WNQO+fD+s9u1kQSXedoqI9r6ydUswSFkINzEBqh/u5AgAYr
	F/cqCutdfVn1t7szJr/DMb8zfDX0m52lNE3jwpJCizIiSOI9e1PX99QKyZk774QNKtWhqOmU9iS
	vo1LtAx7ost8z9BXKVRfRr2atgG/It7Kf1LmeGfSL4tQxIWkcwS/dsIC8FYu1rd64QWor0NSyvf
	j2EeVmW1vaZLgE3GEgjdqUSSajMf76HDhCZFl8YsG+y8JFRe7hHivbZkc5SqEFOClMJCz9ioyq4
	8uIS4KNek1Bf7VcX/Vuh1Ky9hbD79Tb7CGMd7DY1cW219d2KqgEB19t1
X-Received: by 2002:a17:90b:39b0:b0:3b4:fea3:180 with SMTP id 98e67ed59e1d1-3b5e06004bbmr6002756a91.11.1796523669082;
        Sat, 05 Dec 2026 18:21:09 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc7157dsm10435971a91.15.2026.12.05.18.21.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:21:08 -0800 (PST)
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
Subject: [PATCH net-next v5 1/7] net: dsa: motorcomm: Remove local cpu_ports_mask
Date: Sun,  6 Dec 2026 10:20:32 +0800
Message-ID: <20261206022040.4020726-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206022040.4020726-1-mmyangfl@gmail.com>
References: <20261206022040.4020726-1-mmyangfl@gmail.com>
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

