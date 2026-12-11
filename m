Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025070;
	b=H8yHtcJAkEVkqBtmZAnHBRBMUXqIfyj6NfbGPjwmAHyz9uWlMHlT9NTc8ANIXqyNggf4
	 WiGinjgIGUN/AKsDXP6Qk777JLQqyOX4DWKLq6qb5dn7yT64rO8+MdQuNBR/HLn4lr/+X
	 lMSngsx8CXQ0KsrSApsd2aShRKdfj8ZWgtOXEzh2rY/NgvyNyBgkrKYeuMxRTR+av/wO0
	 DKOMKUrfdB7ogEuSKkKuHBKEBdL5x8SDc7Nt59MzyAGJwBlHUJ3bfBCsvlEQMVYJQKpWi
	 +Ifm3pKQOPnEhvS/+pbZBf94jyrzNgKxksfxLmQEZEQLJGJvvmjFnB6cq8GFw6FDtoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
	b=PHNpkp6Cwgh9iX1Bf1/fXW4i6Q+sSfnGugq9tMnmIo2HoGI6fnZFo6M8kpfrg7g/Hqtu
	 1PJsA9E/k9N6K74oTqMtRqheuhPfpFkLRxOl0EeGKqCFhxlek1VABOF4770JumVbkHm5Q
	 GgANYzkjwnGTSQVltwdk6Bhgd2KCrOkrU4FSl7cILqbCan7Mw22eY8gvAxQaCP0z297ky
	 8zqae099jaVZ2kGHfRSiXZqG7xTKXcPeW7nOAnp9746gf99hY0jzSsMPEYtSb6oLdNtZK
	 9pA9Ba+e/Yb7HScrIPreM0jdFMGZQTTl9iA33sShAGWDylqJsRRssuKiYX9etkajkyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVWHBXKw;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447D4606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 447D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVWHBXKw
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso1010522a12.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025069; x=1797629869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
        b=wVWHBXKwMDjxzkJ74w3znwFnss9025g1bYvhqU5m1dSdKyBx/uz0h5IWeumj1YCYD0
         q/YzbkK+izCE5zTgNtrN6dVk1wa8XH97L0Y4i20aGi64ztF//oSkofbuquE6OAjJhKdd
         WGCPLJmpXOYMujk8n7utBht2GGz997IZyvLkv4n1RTnlBOxRSy9GW8Hes0FhCEBCDpwW
         DiPyCQ5OpjKQVoNMLLmiytsIGMV+p4PMpJuFT6wpQPk8jKYJdelpdEUUq3HzT3SDqbyv
         ISBaUxnexQHtwXjoJvq6Gg8G5pdJKcrVyavjU7vKj7KM4Y+Cf5uXB+Y4V0idQZQehmZ2
         qy+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025069; x=1797629869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9EkYfK9HD/I2a3PXXVbWnpWCKTC4eQUzaK+hsE9/qys=;
        b=2vQEqBVyodt4yLF3ngR+I11l44/ABjgutCC6rLiZfke/n0oSb5rQM1gJ1KQhg8hkwo
         Lxk2XpKcH/F5HPkYcNKdwlVDd1mtL5puS0IQHCVVMzGnaaHpnoA2EzwlH6Yypme+pX/M
         g9HfyTrmjrfqqFbRsMaRoTiryRKX+t6NsC8F4nIcl11c8dV5ZDtFOb8xTxN1zEb1ZwZV
         ARbFsTtEXdpyBmRGyYHW7F7mkhk8jTqpULodSLkuSj5fnUqw5Q7YQXWYclbRMH5PhVIz
         F/rUaD3wojHfksVGnwXkSWwlDvj1tEOrqobDNblR7fS8pfKNetArZA/oaKOaCfvPuJWV
         kjwg==
X-Gm-Message-State: AB4q+uHw4ECsOmtbOyunBLllaWmrVsfsk11O2MrV+4pBllVJJ16Xo9ZR
	i0OF7UJ7+3Z1/Z9JBKov6jrZsCWFs//80hajpW0O5SpqjTyY2g2wdf+wOyV5rw==
X-Gm-Gg: AZFdTZdkxC1+bdqxBTA0KCmxAhNuBcUVWJkcDd7xlF2gS8gmM49lhK19kABMO6kyBGb
	TJlGbKKVKZvD/ReIu/8hKbYAAXhldCIQw58v7w0IU+m2rl2rURGHn5Gw+ElhBsBh0U7Z8U2kqEe
	Ax9RWbCB/7K0lT24tq/AEcyf/b1PbZse02POxczQaV/Z6jQOMyFwM5zJ74WJcUbcWtIkRJ8o3PM
	dLjpD2YeZSAl26efEO8mQWiEURR0kimKMyvwhD19D48MxAK/4CdzJExlmcFl9oMTcfb/czlFvo9
	FaFD9o4g+mo7QP25v4efTvTRA3cyNgalitJGztIrVpmiEMLJSSwDYJoO1Di5cl/z7yvReAAYFb3
	sXwpfw3TTxF/IdDeFckXQx6kIYtcaSSI7up5KXzBozeg9sL3FQUrkDWLfCFjWdC5uVa7Jt6136i
	DLmdwhPUbEPwi7g03usg3HwiS+T8vdzxpzApem4/x8dE9dTWZALg0TUzwXpqOfT1vwl2DNQiU1h
	Ho5HPM4Dybmdr4kBdeqlpzK0TyitMYOro4tPCEfmf1cRx7FVKNUe0MyetpxjmD1ZMzf/isxRc1x
	KAFCNV8WWlTnGVVidY/qO3jqZ8VmgClRgklgmWIzD8UECAbTf6MfRZen
X-Received: by 2002:a17:90b:4c0f:b0:3b3:fd13:683a with SMTP id 98e67ed59e1d1-3b8ba80c839mr3482150a91.59.1797025069465;
        Fri, 11 Dec 2026 13:37:49 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c5c0bsm5346969a91.16.2026.12.11.13.37.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:37:49 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v7 1/6] net: dsa: motorcomm: Remove local cpu_ports_mask
Date: Sat, 12 Dec 2026 05:37:19 +0800
Message-ID: <20261211213729.1433287-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211213729.1433287-1-mmyangfl@gmail.com>
References: <20261211213729.1433287-1-mmyangfl@gmail.com>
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

