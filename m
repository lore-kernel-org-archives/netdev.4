Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379206;
	b=LJ7giXml55j5Ti1FSm6yppb1Jpa8Q9lCYjGXyEijjP8e9gUiFkSF/++EzfwAcgf14vNU
	 EBGeF6Qth1ryI0XAvr9v3dDSEIi/sV+SpSfY7vaTPb3kMvMx8Ri9j/zLo2hKoCJPSLial
	 7zcF+WSPQg6svzXua49ofdlrKM/tqFeUe7Yu1OsXrdBIPmSluFsTmQa253tKuETO08Is+
	 JaKvB2DCk93588OL5bWLgPOXTyZHLC2axkU7pNzlUu5tfIBSfLwhE/VasRh2q9tdhCF9J
	 Q7fqz12KKjMDcQCJJIeMULFzhkERUERkx7yY7/mtl+SHeYqCzfzWq4V9qs/CT3+/CPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LhOfm/HEY270Potc4fGaSprByYf6yMTrDjigDuqrLhs=;
	b=0+vuLtEWvj7MkLbq4NjJXHkMWuaFzfdX41BgSxpKgKG3hsklaT/5OMG1G+Pz2QcUf1Vz
	 13AJJMBIdQWuH4o8jiRdoX0t97iTtYZ9fmxG5ZeP62xpk106y78+1ZSjH+Fd3sKDo8YQj
	 YiLs76oz4SLYlLNI0EsCo2z2dUUaZgzk0xETYUc/RxpqdF0YTrloYiToDctgSJT/PzSqs
	 QChU/V0uyraEXa4ognNu10lmJyBJDYVolUzmBcqwa62Hvpk4dB5OX/93qWULdY7Q0x2yx
	 HeH+vmBY3kwtv2tCm3+MJ0uLIe/e0TZ7C+6c774Fnvwa7J9VynZpvDdTm+bxBoNTd3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwPl0c8w;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D180F606A333
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 10:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D180F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwPl0c8w
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04ad2c46dso4507815ad.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 02:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796379205; x=1796984005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LhOfm/HEY270Potc4fGaSprByYf6yMTrDjigDuqrLhs=;
        b=gwPl0c8wWBkgV4fH/4P+FLZ/KFVu24fGP11STMI7wDGoaek8zBLwQ2v/Wzu9pSF0jA
         qdtfPx1vmt139TzWlZc8n3qqAlPZamIzW/1q4KXGctSFaFc0yT/9vAODZP3JocVcPOoh
         HJ0/ki+FgoUWNHxZXSDiZZ+kKFKXQ/86n/gvThVrts0/LP0m3YAF9cUlF+ldC9mcct+z
         GQ86F/j5EhKlWKWCbX1Vb2Ocr/oXO07m8y8FoYTk0X8NVMx/3697IGr91+mTx8DlnzKJ
         JFiO3AwIFGdAQ6IGWwGXDWQysnPdzzMTAF/u9JWjJCHY+JDDpJ3ko4iQ5Xc5ab4LtSgq
         +mrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379205; x=1796984005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LhOfm/HEY270Potc4fGaSprByYf6yMTrDjigDuqrLhs=;
        b=L/dCe/3Wfw3lcOKbeNZ0uL/ECZwKVQh8vSH5u7/sLleNbS7JquQGW3pkdpbcE8b+O9
         oyRuqza8k0rhh8czY4t7cUV9mynQnDzYJ0Mxg9rCiXgBmMFKX17lpr85OVT105/jEwft
         icCvRP+GGx42UOwS2ut9I3HKZIRaAHHVvAi/WAe4CMaL+4RYqc0iILWXpK+0c9Mt8wQa
         nj8F0DAMuda7R0fuuCarurkXMjmr6AAUGf+mleMFDluA4FfrikMEsSlFb0DhXv+PpjCV
         cQs8IxkGvFUIRBIMuGULVrFdOzOaNQO8EuOsMOyyEP+I8qbnEOVtMUoQix04WPViLBg0
         /wqQ==
X-Gm-Message-State: APuU4Z/76WNul5pnmcCMwMhXCxT0WrqwqoU76SQ11qKxeGikgsf4Ey3W
	oakThiRsbDlpPJU9yaiE9bsTA0BaxKZIZqNcw9JbjribdF2y0IQud4J/hH2XNpn6
X-Gm-Gg: AZFdTZfoy05nj78P9kTc0VQaJgqTZpOv24gUKWX0RX6WRkbfEeJls1X3SdZ1ZmQxGVi
	jQ3h2XuFuZVkrh0QbAMGRTrZwk7B7+t875v/tWS4Bvw55zExEjq3nUuTk0F9AFQUC4IOksr0AmT
	7kPIYPro/syJB0HAnC08jHYkvALuRy9Fyu4NkMy64uLlSkxHLZ4xWVOnArWqZmzC50hBCqwsjqw
	BFZJtpu4v+JnjBAmQrC6qi9OUejp/ymuOZTASd0v9SqC4e/uTsmyw/2s5fOF04Wy62PDgJadxWD
	cwS8H6WNDFrNCI618AiZxNW/NTfItynVOE8tX2hQyIZBHJlMX36VRDpAedMnHBvzuWI1e3OSUwg
	tu9WGjXnCtiNie0P3VKP7V9JjU9WpAgm5Ws+brZtfY16wGbC69sYibjzyccyXN9IeDxCIm0MWnr
	beJ3J4p4fo7cSZ1KbR4NqxuYmYs/s6EVTetx4QFZIgGq81gAvV9Kxz2Q/TWNKKjF26ILkGNz272
	lPRuvJYLGOOwv3nxwQmIm7b6kK4Di/JBtsVMNLqgzB8UycDfsjJoeSJiiat/rRxbXAKtdcWDMJu
	AE5u9DxsoX2SzWd/oXjH5IMKR+SWHXGny0agJHGFlWH7oOdKvUtJj8U=
X-Received: by 2002:a17:90b:2d03:b0:3b4:d312:8fb4 with SMTP id 98e67ed59e1d1-3b5e06bdfbfmr1238666a91.43.1796379204932;
        Fri, 04 Dec 2026 02:13:24 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76c0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm3155195a91.14.2026.12.04.02.13.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:13:24 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v4 5/6] net: dsa: motorcomm: Reject bridge flags that break redirect rules
Date: Fri,  4 Dec 2026 18:12:56 +0800
Message-ID: <20261204101300.3680838-6-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204101300.3680838-1-mmyangfl@gmail.com>
References: <20261204101300.3680838-1-mmyangfl@gmail.com>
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
 drivers/net/dsa/motorcomm/chip.c | 43 ++++++++++++++++++++++++++++++++
 drivers/net/dsa/motorcomm/chip.h |  1 +
 drivers/net/dsa/motorcomm/tc.c   | 36 ++++++++++++++++++++------
 3 files changed, 72 insertions(+), 8 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index a71a8dd5dc63..323c1705f613 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1525,9 +1525,52 @@ yt921x_dsa_port_pre_bridge_flags(struct dsa_switch *ds, int port,
 				 struct switchdev_brport_flags flags,
 				 struct netlink_ext_ack *extack)
 {
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	struct yt921x_port *pp = &priv->ports[port];
+	struct net_device *bdev;
+	struct dsa_port *dp;
+	u32 ports_mask;
+
 	if (flags.mask & ~(BR_HAIRPIN_MODE | BR_LEARNING | BR_FLOOD |
 			   BR_MCAST_FLOOD | BR_ISOLATED))
 		return -EINVAL;
+
+	if ((flags.mask & BR_HAIRPIN_MODE) && !(flags.val & BR_HAIRPIN_MODE) &&
+	    pp->acl_dst_cnts[port]) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Cannot disable hairpin mode while there are hairpin redirect rules");
+		return -EINVAL;
+	}
+
+	dp = dsa_to_port(ds, port);
+	bdev = dsa_port_bridge_dev_get(dp);
+	if (!bdev)
+		return 0;
+	ports_mask = dsa_bridge_ports(ds, bdev);
+
+	if ((flags.mask & BR_ISOLATED) && (flags.val & BR_ISOLATED)) {
+		struct dsa_port *other_dp;
+
+		dsa_switch_for_each_user_port(other_dp, ds) {
+			struct net_device *other_brport;
+			int i = other_dp->index;
+
+			if (i == port || !(ports_mask & BIT(i)))
+				continue;
+			if (!pp->acl_dst_cnts[i] &&
+			    !priv->ports[i].acl_dst_cnts[port])
+				continue;
+
+			other_brport = dsa_port_to_bridge_port(other_dp);
+			if (!br_port_flag_is_set(other_brport, BR_ISOLATED))
+				continue;
+
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Cannot isolate port while there are redirect rules");
+			return -EINVAL;
+		}
+	}
+
 	return 0;
 }
 
diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
index 749fe12fa852..4085a3c52f20 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -459,6 +459,7 @@ struct yt921x_port {
 	bool inband:1;
 
 	unsigned short acl_cnt;
+	unsigned short acl_dst_cnts[YT921X_PORT_NUM];
 
 #if IS_ENABLED(CONFIG_NET_DSA_YT921X_LEDS)
 	unsigned char led_duty;
diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
index e65baccda99e..7691da95d76f 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -1403,7 +1403,8 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
 	unsigned int binid;
 	unsigned int blkid;
 	unsigned int entid;
-	unsigned long m;
+	unsigned long srcs;
+	unsigned long dsts;
 	unsigned int o;
 	u32 ctrl;
 	int res;
@@ -1422,9 +1423,17 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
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
@@ -1466,6 +1475,8 @@ yt921x_acl_add(struct yt921x_priv *priv,
 	unsigned int binid;
 	unsigned int blkid;
 	unsigned int entid;
+	unsigned long srcs;
+	unsigned long dsts;
 	unsigned long m;
 	unsigned int o;
 	u32 ctrl;
@@ -1539,8 +1550,8 @@ yt921x_acl_add(struct yt921x_priv *priv,
 
 	/* Activate ACL if needed */
 	ctrl = 0;
-	m = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, ruleext->r.entries[0].key[1]);
-	for_each_set_bit(o, &m, YT921X_PORT_NUM)
+	srcs = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, aclrule->entries[0].key[1]);
+	for_each_set_bit(o, &srcs, YT921X_PORT_NUM)
 		if (!priv->ports[o].acl_cnt)
 			ctrl |= YT921X_ACL_PORT_PORTn(o);
 	if (ctrl) {
@@ -1559,9 +1570,18 @@ yt921x_acl_add(struct yt921x_priv *priv,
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

