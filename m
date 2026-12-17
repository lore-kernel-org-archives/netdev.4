Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530974;
	b=BJH2+os3fmueS8agvE0iL3anfNmpJSygMu1fVSRgH+8Exft7tQotEaTMCKs4pU232TWd
	 grDWdAZ0nRTTbi5Xsvr9aLY0F85eZwseSRyKlTmAGrSnQJIp7FX5w8jnd2OCE6ukmt9NC
	 gtEBk5zmNljgEfhXPUwL1E0+49G4Ri7CLfLRJHhg1KGNYso8RrUeZogmRPhEF/2jj2nt/
	 mgkoxQoCCHRXEz4f/JnlhiE/0GkwFrjxw2UBCLk5uK/IL8IsCbacjfBQw8FX6BFuyF+ft
	 aUo5gTYWYvGkTVY772v86nqIoqMN/OMdzH4SVyy6EyT46wx7CX+TWqshe4XoO8NrVPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
	b=VW2JgDxbV4jcuU3hpC8wLkOpU24l9lww8U4m31/gpt+mpxGiG6mj/CwFqDb1Mqx8J8nm
	 7iDjlQeND70jLhhCTwT78NfJ78V00wTxhK+H1fCUoAZ0yyp3dSOnbtDAZrjD5y0nihnAG
	 grJ64698ypwZcFbV3Xl0pOYYuCfGME1ZiZitvf4irsViel8AV4Le5QcUQFySQJL4x6qUz
	 /LyO3QzEVPFH0Yjh4jixadGlCef3pkMU35lcK51uvI0gc9Ec9AwqLIEjXKU0gcS5Xpwoq
	 lCTfzxBsKCYVzGQQw/kOe2qSvI/tC1NondgrT1D/s+uk77EV/vbO5hD49n/HWJc39hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LM5wx9Pm;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D23606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58D23606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LM5wx9Pm
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so486252b3a.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530974; x=1798135774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
        b=LM5wx9PmJQLLpmk9i+fZ5UFvf8RZqp2w5U2lEtD/FPky3afsrcgH/gvSgcUkODt75+
         /z8LrWmxj2O1ec92J8lRTA6qIq+s72PUcv1KxHuvlwOuno9hM4bRRQwCv6r5MPzFjx3v
         eVyBE0dCL7n0BWlUKv9g4MA68MjroHVvu4E8HxHTcrRTAZUd1vHp5Xycmap3TIYgP1N0
         R3v4Qga975uR+ms9ZrXgo1scF3jsM1cIHOE9AWdas4Hs4AYFJo3ogD/MMZAG1iTd/Qvh
         3hFgURFhMkNBCp3n70l4Fifmkf+jvlXwGCiaArxUQl+gJFrYRLyAOz3BjR2UtFpbdzp2
         Sp7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530974; x=1798135774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
        b=NNxOv4Z689g1AjsX/k5j++jiUNg0g76xwEKNI7Vu5xJ83egrzqodx70Db//WDZBsil
         647AP9kvsKC2lL2BJna53YpnqY4n+MxHLsb1eVJTZOspNJ8zBa2/F16X69EMTAAkiW8g
         fgrQ7XgOzkJbv0SFFSbBjUIM1J9ng7WRroX/H44U9LazGFg2wGVqP8RgjmGaWS44xHI0
         Eo6EJQN9xFyyzcRJbXYuFBQ6wZY1g9RDMvzSk3/GRPrd+y/Agjj2gXO2FAKP6t2luHF5
         rfWRU21c9j9Yiet/pcZGS8Nkyc1ufAwVpbBkhmresSKLQNmPg306vbMauiUa/CeJQdzU
         baKw==
X-Gm-Message-State: AB4q+uFigIV+tiPLBRMfOHvk5Cdd57YpVBIwZKLlzBo5z9GMAwoeuv//
	r3JqkgDVRMRP8R4PnV225Sg3I1pI2F6WCVr7oHO68f2jRmjDiGq5EPHHVQxVug==
X-Gm-Gg: AZFdTZdV5xyW8n7S6Ldi2Pb+SW+J9/MoxovMBMKYkEu1gwKlRBZfOZdEywvnI3Tnnfn
	Pb4lCj+QNOvZ1JqLY/kPXwvU6J4qFJGa9Jow5VBW+pRRXuLl7rOVuP4lii6ECQ2c9wcJussiJFs
	nCKZolrSHuItFuqbYGYYx0UP86U5Hih+Y+zw4Nj3/x0TjHOuzNtCzGAh36D3J2+QrisG8L6dKnY
	1GQnIjZcDRmC/s0Mj7vEGT+S4HfGp7G2zYOppvaQG1DkLtA8757siLcvRVxEUuE6z7YqzxAXUB9
	9X94NIcf9anxHc7wEcB2oFOFuKGfCvtQDYaQZ+VzTehPqcLEL+fYH1ULmN97pWDYirt0gsu1BdR
	BvxUg6RqJLRRgxwjhUA09FmDFQpjBEj2SelD8ZJjbPMNkrgjk2zo9qNgYz2u4TrvvJbsa5U4IQ2
	OXG0oAB4rfiY2y1k2qJP5rDQgq82DFrWPt9RwdCbwGvBAHgd1UWMt8WMf1emkXh/fVbfmXXBkmT
	LgxrbmcOjhxO+s33iB2V/zslIcd2ITO5ByBYQzh1EHThl/8zemBh0QGjAoS2TUGmrLUmD3zvaRe
	o4WeVdl8au+3dEy2KOYKHbRR6wnHgGWBeLYadhU6le8u0hCd0aTIZ76SY9KIgj76dFfZg1aooPC
	dqw==
X-Received: by 2002:a17:90b:35c2:b0:3b7:e55b:c4cc with SMTP id 98e67ed59e1d1-3b96fe842e7mr1979453a91.3.1797530973436;
        Thu, 17 Dec 2026 10:09:33 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm16872041a91.0.2026.12.17.10.09.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:09:33 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v9 1/6] net: dsa: motorcomm: Remove local cpu_ports_mask
Date: Fri, 18 Dec 2026 02:09:08 +0800
Message-ID: <20261217180916.3472398-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217180916.3472398-1-mmyangfl@gmail.com>
References: <20261217180916.3472398-1-mmyangfl@gmail.com>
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

