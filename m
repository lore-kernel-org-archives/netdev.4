Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112956;
	b=VBldQyw0I7rVqIUgTOI0mzOPj0Pdc9hFd/G16VQY7A7x5mKQR40tzM0dsKUC1l4AVFuJ
	 tAcyHtvWaBKzDshz+rk1JCYy+HEcFhY7KXpl+yGs6UZ/TkcX+BJoKGIxXFLCApm0xK+dF
	 niAOlS8VjYVm6CUm5g0iEyipNxWM37YCZK3yGZSdZ5z7XxURFZv0TjHw5bs9n39G7SrSB
	 xhH3/Keb1xhhabAmqg80e6/QodnSo4WcfTECvhYX2C087LZcIYhMGcoIK2QkX0DVBZ46l
	 caf6hBWZY9nbLW43f+332yXZHpXAwFSlKFY3FL2l/cX/LfO98hYfKzCbWY6YY7zn96Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EvQSwGI5ZUPRfIIZHvQC5T88zgvOAliEBOOpBBp5oOY=;
	b=AZILjNAyuwXRRHBBZVc2It00qZFMYI7Kfon0WdCFnWswLKM2Ib6c8PvEi8OZalS6D1I/
	 nBBBfRSKTowyeNvBfJRpcROyhYiU6kaaCvDUTXmI/xIULZuOqk9lNNvwh/eprmgbzFLLd
	 NmJsIYqYrAlD5blCmEAZLQp1pOb2iRpyCBT88WzRiT0uaT2YNtR9yHraX1CYwWnA5Ld49
	 ycvNL3aUc9ZYT13U9oC9L7GImHGnjqBNw5hMbBKMHn46hHkp5fkqOyuLpbnJJskq3lQ3f
	 oomfN41lQj+StV4IkqGzAavvBCg+UH8NqUeEB73ceWDL48Bk/TfLwJX44VmQiAw915A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVaZjdIv;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A88C606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A88C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVaZjdIv
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so2803415a91.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 00:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112955; x=1796717755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EvQSwGI5ZUPRfIIZHvQC5T88zgvOAliEBOOpBBp5oOY=;
        b=QVaZjdIvz16EOuMY0hZuGTPX3Qp2MbuSKK8AOdlOqx2RhBnUTsm2YuwXBoJnsqdG7O
         OqKP3dzVp38IInD7Ln/MnTlr7U4fHqbOtEYBtu68ZcaDtHC/kQNn6BcdvLNbvv6O3juN
         21gngtzvErm7xlQSlv42pKgm6luQ7Qp4tues4OJ6FJrfsKQl3SI0XuONVMnP/VGO2bJC
         vVRxOH5xvyGUT7YKxSu7XZqnPfuRC7yOzNQemzsAjC+Nw8BliPS3E2Sq8WnWmtLENDPo
         hV40bUz/F2RAZtayT9cx0+aGEmbbfwGN8alP1TUUV0RDiV04PLvNlmKsw/9SqY4n6RcG
         ftJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112955; x=1796717755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EvQSwGI5ZUPRfIIZHvQC5T88zgvOAliEBOOpBBp5oOY=;
        b=mfflkn77c3//x4Wesi1/I7J/8c1ciXjWxrXkCBRhEEdBFmNC87ESIydbgXEtDVfPVF
         uqi6A4WWdguTK9CrRKHxA62NtspYwMw1tNmNu2LJSaCNhFjF4lSDWViXQQFhNjTlhoWx
         v+RT3+5sPLSAFjkZjnfUp/lq7YQRMudeltw4vKPtejJMqnkpUdlRGilnMTO76lDHGZBK
         6PV8+Mcz8eTmwkMIXTj0f2v28Qf1xS0WGEWTLgzrXayEULWoIKEfOvdU4XcYG8NQTj3S
         +pr1Seo0yKF8P2oaumYH4yoGNH03DZuaz0ZI0Bf/5X2w1q2wtfxmvM2E79gYMLtXajIz
         kb5w==
X-Gm-Message-State: APuU4Z8zWRliSC0Xs/zNeE3eMHCLE4djD4GXPKrnW8pgFYNbU64tXWPv
	FmNkVVmF1OuQz4L5x1AUSRYdhjd1KFAIcNHUIGCVBNZbBNlFx/MFyTxfHL9XZrRs
X-Gm-Gg: AZFdTZcGSzZFSzhmGsckaX4S5NuMS1CACwGGDqBdwHi4YmWN2t6sZ/KUCXM/A4Kwvrg
	QuaVZR7mNVkapPwnyXglW0UTwpdgdozj39FeBZYQZwOV1grCwuzFs2tV3jPKU/aP0jZKc4efvkF
	4hQ4R3eogNrFcvw53NLyh1oimHv2dGJaH+SvpW/rYbamia9r5QZGx2Mp764WxIOiuOf4ghEGIsr
	uZiMVqG19CeN5ccwmNJgL+nCS+60Z97c3RPvXteMtG2JBZb0lj0B9dk44z0aMGTq1cGhbNKsnOS
	9H/pCoYcRzSdwLcx6QuHlgHhFVw//A1jNTPl7sjY5LhiMg/Im7Poclop6Op25sdiDTn+bztWSm7
	VuhwAjjzqBSTIXx8S3mhQY78/i4w4CmCaYGUgMCJP7guLOpNmd51zFVVhYCH6yP3dZiIzodigrg
	YFulvAJntsajmHC50c9UQfB58+EWHJQdYMuc1Xv2eQ1p6yDoE1G0mmTTka4ZVSl3x0V603hb9gn
	l1V+lzovg12hv1yHSZkDkdPuF+uKkD+Xx8/ZV83T9q5ZDYZpqUSD+dHgDRRWXOZFL3oR9phu3zR
	+YaWNPDSUqvdZ0f6uf+loCvSMOa6ubxnEf45FhxRaPwPhI0QMndBLO52
X-Received: by 2002:a17:90b:3f10:b0:3ac:af8b:6f3 with SMTP id 98e67ed59e1d1-3b41cb0caa7mr30622899a91.52.1796112954563;
        Tue, 01 Dec 2026 00:15:54 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:7680:d30::4d0:13])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58456434a91.3.2026.12.01.00.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:15:54 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v3 1/5] net: dsa: motorcomm: Remove local cpu_ports_mask
Date: Tue,  1 Dec 2026 16:14:52 +0800
Message-ID: <20261201081459.2104904-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201081459.2104904-1-mmyangfl@gmail.com>
References: <20261201081459.2104904-1-mmyangfl@gmail.com>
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

