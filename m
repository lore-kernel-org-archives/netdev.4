Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795953463;
	b=NI/JcYqLhrAi5rOuuLQb/wFlKSq6IfblwJWr1R9OJM57nqacRFXXPSF9Bxrx6tTSAOxN
	 P5HZDro1uiltOy3ColGBIGeWvyJU3buq/CWZcZUhZnTRFUtYqUcWmviUo0d6Ctg4rRrcs
	 yqYvMVKfikZrMeRdEIDzDTecIIqGjPOXzjJo3EPA2QX8mHs1J7FfRd3VYUbwCYDosj/sb
	 yEUWTh4J9EOChp39ZA76CHDZQCQ9WH9eReYu3VSbLwqq4JG98w6LOnusd02K2lMGnxFCG
	 rxKS9Gb8G0eCL4jEshLGMWboCxhQ/wPqjpLLxfb+bOf9zyxV0LxUSbV4LRvRq4sMBHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vVCXGxnBYQIexzLg4xfw2Yk/0HGkdP0I1JEXfRt4P4c=;
	b=foOAhH2O/IwCxdoJcMcXLYFibhK4Q06utNGbX7UbKysZUHfFxYezlP1XM1jcFATDkjdy
	 PuR0piRqDXEb3t+EJrnpHf5fwJcTVLFvFIZNeXBSeZjpA5AnNq9A+8QXrOHvXlIHm7SWW
	 LQflK/0YCas7aPLSDPSDB5/fCSCxOjEszEXQuLiqFN6G/DUFbUO4OeHjKgAlcFu0M+ie+
	 6WfA/d/4rPKnyvuD7mWuDY9HdjDBltgid5E58NVngbBlF4X3dki7Ky8OfKOWVNxI9K9ry
	 N45tkgG7E0O0jbeXb5aGrzieqHHauuIBDH+aIzBeSS6G68B3d1K0TAOiqrUAxbCYRvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDaZTNko;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CDE606A33C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 11:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CDE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDaZTNko
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cded3aee68bso848247a12.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 03:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795953463; x=1796558263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVCXGxnBYQIexzLg4xfw2Yk/0HGkdP0I1JEXfRt4P4c=;
        b=lDaZTNkoQ12jmV0SIzC5fwpsqBSfywmg7EYb5xeX4a3lb4lq2jeH60MGIe+S/aw575
         pmc2LnjtveV2uW7bKtO/wbIqDdq8EnG68K5jRuKUK9lWrisvBUIsm8WviVffJn1n0PQq
         TEBzeb0q3TTyKXADVFcE6ftAGbuMEq5batOR+sc3rFCwnLvpyIbLcYXtEOVbHD+QZTdZ
         g37Xos9cSdjZ61Xjv3u9wAL1M1TeYkin4vH+NNKUCRrrK1aSrOTPpPFd+tWc0sZIoShC
         lA6ExX0O4qEE63mwpQndk4LibIeM+n4THOc1TCxuzwQ2tLAP5iSeqndrnu2vcraBGF9r
         DDoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953463; x=1796558263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vVCXGxnBYQIexzLg4xfw2Yk/0HGkdP0I1JEXfRt4P4c=;
        b=qaUutZQTKqQY4NPgjZ+HXNtsp2D2MUiugvrmF/Crtc0leOdUcOt3t/WNP1LRc4k8eV
         elQA6TFdRzZzkDAXCQeXHb8tP6khXUvErocZ4Nv3rZLBeDVi73y9YFTzg9Zydlc4CsDX
         lty6HyShmBDCBSWKA3qWk0/JWgL4fB/I93ISYtx4UG7Q+kOeFrSbIB9QQBsvIlWWMh4x
         D+u1Wt93sXq6RJyW/ElcjqLa1Q1a+sg02w8zyLKYv1NrRPF6SJmYEipAKtMM6X5oyQhn
         YUkE6LnK0sCa9SrUBpk9dlkcIKZHpT/wCnFaO8mvSggogzYjtYvwQ85mnxKL3DzrQI1d
         l63g==
X-Gm-Message-State: APuU4Z9WpYyLkY3qg60Aft/pkm4DU2Ext3bOutZOejBs0sB1SxVzsL5G
	EV969bQopfpCpIpotCj1sHQkrLc+K3gV/HkiPQTVrPMIAlGPl7aaky8BpwMvUg==
X-Gm-Gg: AZFdTZfBg8+/Exat2JWJ+ikDHY4r20IU4KQDeXoFbXX68kL0+NUJnJMPQs8wdnAglxI
	z3C7yMs3EO3Qe4RpfKc4y4f50+QeUs8+bmxQ/u+i+vfHkxAHOawZ347txl2+iOK3fRbb34ci0wS
	27U7bIN7S+p6KDP3Y1GWvG9Gtosamf6UaAbcxewqCZV9MzrfKKcAVQZkSUkY9i8hmP9yBhbzdhd
	TL1nkO8E7pLNiM6KY9rxqMxxScYZhXXW2I96XfbHg4tCBPKnD+/4hHKiF7GPPzAuvD5RWJra/E3
	21IlwiiI2YU5oM0v9LC+j0GL+XHg2iyQptZqVj2h0xHS981qAe1LzLPp96hNttV8O4q+E2Xd6Jr
	75S5zwzvV1z5wWjc0LndqhUTfXBMkufZYBUp7dYZHDn2dwfWtja03PITX7bEBeDXBeUqlTcdjMq
	fpEqYVKnLcgznhj/7qbEjzGc7A7QFL6fCBPArZ9nhy4CjZalSlzLu1smRYDf4jEUFvqM+iz691U
	Edf6UQApqBfY0Qm8uWgZTYkfNniaG9o9zvYTMR0EzPnHgwJ9wGPQfan41ssoJwJqJWFQ4OZT/jx
	zgqazYqlMWHR0mc0pSpAsEsV9decuF7lQFfDSdPkJzpZIpcqygtgRU3QX1JzQbKHRrwAu27byOZ
	i
X-Received: by 2002:a17:90b:1a92:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b532db040emr5919868a91.18.1795953462686;
        Sun, 29 Nov 2026 03:57:42 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:7680:d30::4d0:13])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm49233040a91.13.2026.11.29.03.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:57:42 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v2 5/5] net: dsa: motorcomm: Reject bridge flags that break redirect rules
Date: Sun, 29 Nov 2026 19:55:52 +0800
Message-ID: <20261129115556.1669188-6-mmyangfl@gmail.com>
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

Bridge flag changes rewrite the isolation masks, so a reachable redirect
rule may be blocked by port isolation.

Reject such changes based on bookkeeping counters:
.port_pre_bridge_flags() is atomic.

Fixes: 8eb9e7520b17 ("net: dsa: yt921x: Add ACL support")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 35 +++++++++++++++++++++++++++++++
 drivers/net/dsa/motorcomm/chip.h |  1 +
 drivers/net/dsa/motorcomm/tc.c   | 36 +++++++++++++++++++++++++-------
 3 files changed, 64 insertions(+), 8 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 7282bc0693eb..40d0334f3d74 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1465,9 +1465,44 @@ yt921x_dsa_port_pre_bridge_flags(struct dsa_switch *ds, int port,
 				 struct switchdev_brport_flags flags,
 				 struct netlink_ext_ack *extack)
 {
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	struct yt921x_port *pp = &priv->ports[port];
+
 	if (flags.mask & ~(BR_HAIRPIN_MODE | BR_LEARNING | BR_FLOOD |
 			   BR_MCAST_FLOOD | BR_ISOLATED))
 		return -EINVAL;
+
+	if ((flags.mask & BR_HAIRPIN_MODE) && !(flags.val & BR_HAIRPIN_MODE) &&
+	    pp->acl_dst_cnts[port]) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Cannot disable hairpin mode while there are hairpin redirect rules installed");
+		return -EINVAL;
+	}
+
+	if ((flags.mask & BR_ISOLATED) && (flags.val & BR_ISOLATED)) {
+		struct dsa_port *dp = dsa_to_port(ds, port);
+		unsigned long ports_mask;
+		struct net_device *bdev;
+		unsigned int i;
+
+		bdev = dsa_port_bridge_dev_get(dp);
+		if (!bdev)
+			return 0;
+
+		ports_mask = dsa_bridge_ports(ds, bdev);
+		for_each_set_bit(i, &ports_mask, YT921X_PORT_NUM) {
+			if (i == port || !priv->ports[i].isolated)
+				continue;
+
+			if (pp->acl_dst_cnts[i] ||
+			    priv->ports[i].acl_dst_cnts[port]) {
+				NL_SET_ERR_MSG_MOD(extack,
+						   "Cannot isolate port while there are redirect rules installed");
+				return -EINVAL;
+			}
+		}
+	}
+
 	return 0;
 }
 
diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
index 39b7721cff40..c697082b5235 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -463,6 +463,7 @@ struct yt921x_port {
 	bool isolated:1;
 
 	unsigned short acl_cnt;
+	unsigned short acl_dst_cnts[YT921X_PORT_NUM];
 
 	u16 isolation_mask;
 
diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
index 146db2a37c26..585765aa42f3 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -1454,7 +1454,8 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
 	unsigned int binid;
 	unsigned int blkid;
 	unsigned int entid;
-	unsigned long m;
+	unsigned long srcs;
+	unsigned long dsts;
 	unsigned int o;
 	u32 ctrl;
 	int res;
@@ -1473,9 +1474,17 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
 	ret = yt921x_acl_commit(priv, entid, aclrule->mask);
 	/* the kernel never rolls back on failure */
 
-	m = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, aclrule->entries[0].key[1]);
-	for_each_set_bit(o, &m, YT921X_PORT_NUM) {
+	srcs = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, aclrule->entries[0].key[1]);
+	dsts = FIELD_GET(YT921X_ACL_ACTc_FWD_REDIR_DPORTS_M,
+			 aclrule->action[2]);
+	for_each_set_bit(o, &srcs, YT921X_PORT_NUM) {
 		struct yt921x_port *pp = &priv->ports[o];
+		unsigned int i;
+
+		if (!aclrule->sw_assisted)
+			for_each_set_bit(i, &dsts, YT921X_PORT_NUM)
+				if (!WARN_ON(!pp->acl_dst_cnts[i]))
+					pp->acl_dst_cnts[i]--;
 
 		if (!WARN_ON(!pp->acl_cnt)) {
 			pp->acl_cnt--;
@@ -1517,6 +1526,8 @@ yt921x_acl_add(struct yt921x_priv *priv,
 	unsigned int binid;
 	unsigned int blkid;
 	unsigned int entid;
+	unsigned long srcs;
+	unsigned long dsts;
 	unsigned long m;
 	unsigned int o;
 	u32 ctrl;
@@ -1590,8 +1601,8 @@ yt921x_acl_add(struct yt921x_priv *priv,
 
 	/* Activate ACL if needed */
 	ctrl = 0;
-	m = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, ruleext->r.entries[0].key[1]);
-	for_each_set_bit(o, &m, YT921X_PORT_NUM)
+	srcs = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, aclrule->entries[0].key[1]);
+	for_each_set_bit(o, &srcs, YT921X_PORT_NUM)
 		if (!priv->ports[o].acl_cnt)
 			ctrl |= YT921X_ACL_PORT_PORTn(o);
 	if (ctrl) {
@@ -1610,9 +1621,18 @@ yt921x_acl_add(struct yt921x_priv *priv,
 	}
 
 	/* Bookkeeping */
-	m = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, ruleext->r.entries[0].key[1]);
-	for_each_set_bit(o, &m, YT921X_PORT_NUM)
-		priv->ports[o].acl_cnt++;
+	dsts = FIELD_GET(YT921X_ACL_ACTc_FWD_REDIR_DPORTS_M,
+			 aclrule->action[2]);
+	for_each_set_bit(o, &srcs, YT921X_PORT_NUM) {
+		struct yt921x_port *pp = &priv->ports[o];
+		unsigned int i;
+
+		pp->acl_cnt++;
+
+		if (!aclrule->sw_assisted)
+			for_each_set_bit(i, &dsts, YT921X_PORT_NUM)
+				pp->acl_dst_cnts[i]++;
+	}
 
 	if (meterid < YT921X_METER_NUM)
 		set_bit(meterid, priv->meters_map);
-- 
2.53.0

