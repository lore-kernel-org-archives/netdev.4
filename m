Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795953453;
	b=Xx0L1M+dhetwSNT4P56667W1ap3Jd18ucUsndTFSOSt2ruryY0JMZyhhg5nuCVjYTDRm
	 8Ck5JPJ86vM6o4CGpnE1dUq9JUxodUSH5F7ISXf5d18LLobHCd83WAHxHw13iepIiudd1
	 mKgo9gFs6xc1JqvZxIrhDK4c0bVh6KtMQ3AfHYvndV1+Yd4oiMqQjoFC+VE3tOzk+EIi3
	 iuES1THlZHhZFwQbtB9I1KK8rJyiGGVlWWAH7URWFVeFfUX9PXFDu1M/It8svECX0DKTk
	 CFqyxt6luPMIevnl7OONaip4kBZPDiFTwinFz88tmNJjfh8TQU/d5GwxJ8z9fmNntTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k/9Tk6GunsgH9okenLx7KRHBKikStP2eISK5LWKAQW4=;
	b=v7djTIuu4wVIIoP9N+8cU4tKczx1JftEdJxm7gnZTdAvMm5o9+ckxTbVZ4DabYWD1TlI
	 iSB9eAs1hjhcZuX5MurgeRjmMotM7ZFhqrwSXZwEMxE+3OSqkqe4/oySLF/XOeQDnJoPS
	 P3j9QTJS+HHUvx3ofIGuwI8QZ29RHQ7s67b9qJong+ZjJLWJkiJjBIoZM0zWG6nQ/3iuj
	 M8uuPGwni+M6DFx9Kz2ifWn3pObv2AXQizm52bDBhn5QOqiK3bGGqbk6u3VzjG/8kftxY
	 Hyce4ODY17LYgpbKTluEvLMpFwywgCWX1aeGu9k+FbUHi50CW9C10pMLpFLJdeEz1YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7PpVlZX;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A2D606A33E
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 11:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08A2D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7PpVlZX
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3ae6b4c669fso8035854a91.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 03:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795953451; x=1796558251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/9Tk6GunsgH9okenLx7KRHBKikStP2eISK5LWKAQW4=;
        b=U7PpVlZX+OiFb4QYlEFDOtTPwj2P188UJ7rw9EXqtrjUPaAuebky24HvQsSxA8aWwC
         g6vOdAgndXueoXQ2Z/gdWfHeTFORFFEHRZ0Fy7NUclWPB2dds0P8nNg06ZwUPIaND07s
         aEPhv3ttHolV8DmYdhK5F3YZTJXf9fxs9p3GECxfsm+xzn0cYAaJIPUCC7j2Z9u0t7MM
         R2LTycj5ULkF541tUy1ynIX4OB8FICe+O8TQYOGI77X3ARB9lHO19hEWJKV9safIydAL
         ng8UMC+fWDMYO86fKcB8pjiEVyL9C9uqeLwMsHAl+P0eVSbqVEs4JTR3YUVbfCYhO8QG
         wB+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953451; x=1796558251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k/9Tk6GunsgH9okenLx7KRHBKikStP2eISK5LWKAQW4=;
        b=y8d7H7aCTwigghAx/0FSBxyAzuUcUSN5ezJPDEbU8HLJRIZJo7ZJTjG4dk53NWeNJu
         V4QaED1z1YjSwrpGW44TbUsWGRKDOJJ+MQtf9axaSNq8eMIR9QkUnNYVOjbXwPJtXEvb
         vKgKewPxTHo+vDqcXZXAke23y9fLLALm7pb3oQWHt/3zKoMD4zuLTdHsYSfmldzuaWL8
         56uh5Ls7kLM0bSQUFOBhR+tKvWnsGiZlj6Q7PhFh0lGXw7nykCpSdTPjjC5rUl+3r1M2
         p1qJ0CVcLqYHF8mDaTYSlALjCmKulWjUrRhOSuGKBJPYx0OJ7YUX4lpQn28CxknWghjU
         /lbg==
X-Gm-Message-State: APuU4Z+lvkZNdefKkM3BU/AfHV4VfpXhuSCkipdlkRBTvIdnbpd+B6N8
	34vOzdEFhdHAs4ovJW7P9jgejbiNb+0Ad/2eCXyU/88rRYzATQs1F2rHhXWZmw==
X-Gm-Gg: AZFdTZfhMRN1XcIQioIMeC9dwhsqmgFnC5xVsueZJbhpO8h2VpgNMtw18iNV5NpzJwt
	G84yIwv1JPstFrfXF4OVy6Fu/jyrDBs4iOCxG6xr5JhGVRxhsix00CGgSPFMym9UiOfgKxV/42t
	6vv0TLDIiVX2k4VfeSqSvXhSemZqPbDcqj908BtFe/Z5bViO2yt0qUTwdue00pWQMBmhFsaj2+m
	oeRb00EFodLRjKNkcPhRa8FRUyFlAd0NIbWAX9wNxnBtlIzkuMHpU5wZzxSKJn1pyCV777Quu/e
	b0yGJOozr4rJyJJnSINiQF8LnYTwD+f57bxj4bXnhm28N0kx6tHxss27wv1P9lTztyA7bQ4Z/mw
	wk1r2CYXRP8e9kwX/Lx2KBl8h1PdxIFNTjxAsj8xS3xUhIk4Pd6YAzv0+NON/gelqV7kxnJdcj1
	UZyPETavQksbjTTeBzY8GvDM4jo/pqdokOY++A7lKLx0ZQiksne+LOTtCavb2Y0ijR+eliY8orM
	9F1Q7Gp5ZeqiDfYi4sIY8AAYpsjLr/SeQpDwIXVNMrN6u15UkOdLZY5aQvoXXQxjOW8mFWdeeng
	fvkzBPJioTn2pka4lXAW5t7rCjJ9JDoRj0xm8uRnDNVYawfOyK/A62Y=
X-Received: by 2002:a17:90b:380f:b0:3b1:bd6d:fcc2 with SMTP id 98e67ed59e1d1-3b41c97c88cmr19511220a91.40.1795953451299;
        Sun, 29 Nov 2026 03:57:31 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:7680:d30::4d0:13])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm49233040a91.13.2026.11.29.03.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:57:31 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v2 2/5] net: dsa: motorcomm: Cache port isolation masks
Date: Sun, 29 Nov 2026 19:55:49 +0800
Message-ID: <20261129115556.1669188-3-mmyangfl@gmail.com>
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

Keep a software copy of PORTn_ISOLATION values for future use.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 6 ++++++
 drivers/net/dsa/motorcomm/chip.h | 2 ++
 2 files changed, 8 insertions(+)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 49c9055c7512..bd89823aac55 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1256,6 +1256,7 @@ yt921x_dsa_port_vlan_add(struct dsa_switch *ds, int port,
 
 static int yt921x_userport_standalone(struct yt921x_priv *priv, int port)
 {
+	struct yt921x_port *pp = &priv->ports[port];
 	struct dsa_switch *ds = &priv->ds;
 	u32 mask;
 	u32 ctrl;
@@ -1265,6 +1266,7 @@ static int yt921x_userport_standalone(struct yt921x_priv *priv, int port)
 	res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port), ctrl);
 	if (res)
 		return res;
+	pp->isolation_mask = ctrl;
 
 	/* Turn off FDB learning to prevent FDB pollution */
 	mask = YT921X_PORT_LEARN_DIS;
@@ -1314,6 +1316,7 @@ static int yt921x_isolate(struct yt921x_priv *priv, int port)
 					  mask);
 		if (res)
 			return res;
+		priv->ports[i].isolation_mask |= mask;
 	}
 
 	return 0;
@@ -1357,6 +1360,7 @@ static int yt921x_bridge(struct yt921x_priv *priv, u16 ports_mask)
 				       ctrl);
 		if (res)
 			return res;
+		pp->isolation_mask = ctrl;
 	}
 
 	return 0;
@@ -2046,6 +2050,7 @@ yt921x_dsa_phylink_get_caps(struct dsa_switch *ds, int port,
 
 static int yt921x_port_setup(struct yt921x_priv *priv, int port)
 {
+	struct yt921x_port *pp = &priv->ports[port];
 	struct dsa_switch *ds = &priv->ds;
 	u32 ctrl;
 	int res;
@@ -2071,6 +2076,7 @@ static int yt921x_port_setup(struct yt921x_priv *priv, int port)
 				       ctrl);
 		if (res)
 			return res;
+		pp->isolation_mask = ctrl;
 
 		/* To simplify FDB "isolation" simulation, we also disable
 		 * learning on the CPU port, and let software identify packets
diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
index d5ed580f8a78..39b7721cff40 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -464,6 +464,8 @@ struct yt921x_port {
 
 	unsigned short acl_cnt;
 
+	u16 isolation_mask;
+
 #if IS_ENABLED(CONFIG_NET_DSA_YT921X_LEDS)
 	unsigned char led_duty;
 	unsigned short led_cycle;
-- 
2.53.0

