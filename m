Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523681;
	b=Cq+ANRTXdi6XObaT9sZbfnAsbBxsWFg076H9Px4q/lSPsZ1GEriUxf1Byd7Ykt9mV1Lm
	 MjevcNd5Nuu3hXujdU5++f2OKXwUkwEinY2K9Td6jc6obsxXAmA7J4ZgvF0QDjpQzeVKW
	 /Kh5TWRwQ75+NbUJcCEQErNteSmXAHDIygCyEzuFaRD+4oBN8Og/vviDQIng5lW18CkOI
	 qbRWRtiUk4k2P0lGZp7N0Hu52xMZNAOxSYdq+rqNWeIBlF2CJLbShxjppQd7xu6QXH+v1
	 XzNIj3ZeLKuAGOAGqgCC4oojqEbwcW3ID7v2F6KyRZluQ8uSkStGDZStyRlApZihS2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nTFxguyKJnOWYFhzUJH1eSozcShr9L66sgSQ7EY5e38=;
	b=Dk5iyZAfbbqBaskCumGnWZDdrDVcJqSmviPowZsuamx4inpvw7q5FNKH/4zPZ4F7GOVp
	 A7RXMGt2YQhgZ2S1HbEDHRmvtS4Dpv7pKpNbbZPaXgi/khyopH3/y4JL3SHlmX2z8eanO
	 0aBOcwxG64Y5j2ow3N1FApgMEQE4MBNv7iWiI5HhMBwVGpYltmGMkSTcQ/IL9jqOOvbQe
	 8SZwL3M/UoRXx46qjjQsOLb1QvDJOGnB7yJng4E3hm+sGjrAGCHj88E6mucj+cMmUtBWz
	 B1QMFnef+EHVWRE6mtR2JeGJoBvPtcwstI4/hPXiJoID6YDFX4WQgUbzACVg9w36KRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XJepGvCE;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C95606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 02:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C95606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XJepGvCE
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8ddcf080ac9so1099810b3a.2
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 18:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796523681; x=1797128481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTFxguyKJnOWYFhzUJH1eSozcShr9L66sgSQ7EY5e38=;
        b=XJepGvCEZY8Y5vuan3mjKUhLcGnx6XIE0J8VEkspXImUgTrVLN8K4usZAWfI4nQfJg
         UZPym9Az1p04Lp5ZfZLkCCieN2CRotSiTX3hjtPwlA6xqGcCtGKH8IciB7tbVcL9OCGY
         fjiWtRarrllAPnXSoMpLcQ9kLM2wAwUF+YbO0GqCCBkm5j3E5bqBdYHaiOVoOSas0mRh
         esc8SZXa0aSKG6nnG60Vsqq9uwu+sxkXI+1KLNp8gkDkzAX8nko9em5kSrr8TkjHxH49
         /2ewV6IiNsSE3Xebzl5eZZsqSzzejsCnIydI4SNncS09h7FEPCrwJ5HA6l2OGQkPVLIY
         0MWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523681; x=1797128481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTFxguyKJnOWYFhzUJH1eSozcShr9L66sgSQ7EY5e38=;
        b=DABtBy4hwXsfqwGstCsGIjTKLsQb1DggdN7OlyBPyyj6rIizAqNBmmNIWNBjrVnpSt
         b4s/RJxQ1V+USkSGT5N0h7uEs5HIOGxci0bFEXyr9v8RDb0LS/RLo6osGypfjrtYHT6o
         uDnc0mrTNmSBVPQ+4xM1p+xSFefKa1/TfSQgM3bYlO8UASJPvHzr9ebcvXaVg7Urxt0k
         ewO4ZDkMpYzB8ZlLFIKWLPWlZtQg/sM8fPcZAJ4opigy531RRayuGY2Jj0nmDnxvMwzv
         CRe3v0Xn2W5tt/yB8Zdxkjjx0V5NB5DGDRI64T968b5oRe726QWXN4C/cLwnNzehOStR
         UQpA==
X-Gm-Message-State: AB4q+uEZOVJdEkRaTLlvYH3Iiom+abCUIgMmtZPKOf84srsDtxM9QmGr
	jOYDz7C+H+29YrydO9b2HAj0NmQgtPpi14IlGWv+K5xhj3E65/m1e6v6xGe3hbdy
X-Gm-Gg: AZFdTZePGUyDwSqgyV2kwTsSUTvI4528amiIZYLC9C5BQR8OjB+tidlseKzt14Flm5N
	nwmRnbXkmpiJ5/uJo1Gb1GE5Ej+DDflC9VwO0PHEqP5SRY4R63WSsocm9Oy0tuzMRA6vJ1DZEh2
	R+Q2ymI89xbe9xz6JRKyrktyybNtZ33wdl4eHc7SFXoJjMks+VoMTRPSXeviNTRRJDSUkorR6lq
	d8gffBCpJ2GrJDiTmD/bQP5BT151Ne4BS61nYTfTUhq+3HpsLyXvd2fAPdJPJeBni0b9qeT36b9
	ZH6j9WQ7PTNig6itbIHfeloH0cw+HtphQafUXGZq9mcDxunbbpil1vyvQuKNr6EZR6CndL0fatl
	7eRMK3Z3/ZUto7QFbu8CU+YHzbAiWZPNcG7+vK8w0bgDhEWALhfc6rUeyc3YLt56ix5wZxDrxMo
	3JvJcveaBz9fI9YqN05r5aerVwaDsle/HwYlyrreITR/cAWT/lFzIkFcpkTrOaNjBLFwDNXA06r
	Q9NjvaNMqGt2CUDiZHOKAoPYSggb9N3X8N1ER+ot00j2qsENpzpz2mfYCp/+z4bd14wtmjztG4W
	2P0Uoro5+Cwj2IXe6uc2Uzvs93sBYqftvJ94VoBJ4vuS97hQsQNoZuQ=
X-Received: by 2002:a17:90b:590f:b0:3b3:b36e:8c40 with SMTP id 98e67ed59e1d1-3b5e067e6bcmr6053185a91.62.1796523680792;
        Sat, 05 Dec 2026 18:21:20 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc7157dsm10435971a91.15.2026.12.05.18.21.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:21:20 -0800 (PST)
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
Subject: [PATCH net-next v5 5/7] net: dsa: motorcomm: Reject bridge changes that break redirect rules
Date: Sun,  6 Dec 2026 10:20:36 +0800
Message-ID: <20261206022040.4020726-6-mmyangfl@gmail.com>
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

Bridge join or flag changes rewrite the isolation masks, so a reachable
redirect rule may be blocked by port isolation.

Reject such changes based on bookkeeping counters:
.port_pre_bridge_flags() is atomic.

Fixes: 8eb9e7520b17 ("net: dsa: yt921x: Add ACL support")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 62 ++++++++++++++++++++++++++++++++
 drivers/net/dsa/motorcomm/chip.h |  1 +
 drivers/net/dsa/motorcomm/tc.c   | 36 ++++++++++++++-----
 3 files changed, 91 insertions(+), 8 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 0fdef7d2c11d..0bc03ead8d36 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1533,9 +1533,55 @@ yt921x_dsa_port_pre_bridge_flags(struct dsa_switch *ds, int port,
 				 struct switchdev_brport_flags flags,
 				 struct netlink_ext_ack *extack)
 {
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	struct yt921x_port *pp = &priv->ports[port];
+	struct net_device *brport;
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
+	brport = dsa_port_to_bridge_port(dp);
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
+			if (other_brport != brport &&
+			    !br_port_flag_is_set(other_brport, BR_ISOLATED))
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
 
@@ -1583,13 +1629,29 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
 			    struct netlink_ext_ack *extack)
 {
 	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	u16 isolation_mask;
 	int res;
 
 	if (dsa_is_cpu_port(ds, port))
 		return 0;
 
 	mutex_lock(&priv->reg_lock);
+
+	isolation_mask = yt921x_isolation_calc_port(priv, port);
+	for (int i = 0; i < YT921X_PORT_NUM; i++) {
+		if (!priv->ports[port].acl_dst_cnts[i] ||
+		    !(isolation_mask & BIT(i)))
+			continue;
+
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Cannot join the bridge while there are redirect rules");
+		res = -EOPNOTSUPP;
+		goto end;
+	}
+
 	res = yt921x_bridge_join(priv, port);
+
+end:
 	mutex_unlock(&priv->reg_lock);
 
 	return res;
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
index 597a986026d5..b4c531ea9664 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -1404,7 +1404,8 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
 	unsigned int binid;
 	unsigned int blkid;
 	unsigned int entid;
-	unsigned long m;
+	unsigned long srcs;
+	unsigned long dsts;
 	unsigned int o;
 	u32 ctrl;
 	int res;
@@ -1423,9 +1424,17 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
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
@@ -1467,6 +1476,8 @@ yt921x_acl_add(struct yt921x_priv *priv,
 	unsigned int binid;
 	unsigned int blkid;
 	unsigned int entid;
+	unsigned long srcs;
+	unsigned long dsts;
 	unsigned long m;
 	unsigned int o;
 	u32 ctrl;
@@ -1540,8 +1551,8 @@ yt921x_acl_add(struct yt921x_priv *priv,
 
 	/* Activate ACL if needed */
 	ctrl = 0;
-	m = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, ruleext->r.entries[0].key[1]);
-	for_each_set_bit(o, &m, YT921X_PORT_NUM)
+	srcs = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, aclrule->entries[0].key[1]);
+	for_each_set_bit(o, &srcs, YT921X_PORT_NUM)
 		if (!priv->ports[o].acl_cnt)
 			ctrl |= YT921X_ACL_PORT_PORTn(o);
 	if (ctrl) {
@@ -1560,9 +1571,18 @@ yt921x_acl_add(struct yt921x_priv *priv,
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

