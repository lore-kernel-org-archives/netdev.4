Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112964;
	b=pWGjIRezdmfH/VSl9Me+3ye046QxTPBK8P7Z2DsQQSNGiODvRfyPZ6XmgQ2uVi9M0w9h
	 vdiOXbKd5L419OqOBdP3a+IuZSIver+EzyVwtjpow2Hr3Z0As2iJbDLaPz498oe9eVR42
	 rWI2WoLsxjL0fDRiYwqqwl1+qOy7i5Y0k03Y1gYBZzQZ/cX92Xrx+wGnWN5bIeUCibIn/
	 kwjQACSVsVugiXkTx02yn9KFP26csiOVZtJ1Ep7NWB+gxn9OxFQZYBBNB3K5PEzJtmai6
	 AGAIG6SCdxPlyjgH6hWW8CDAlXOaaZvvVCV1NRA57ZMN7AWga7zFkj5jfW30gQ8fheg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W2jCSbIesb4q9ewFejxyl6xnY2b1ujGenR+CLazSf3U=;
	b=j4GWgiLVulnbh30sAXo3d2xH7xk4SU5srlswHd/j+vbGh2PNXQiqHY7t5V9YmKJSuLYG
	 zzxAZjtOzF7fY7HIa/iO8XSyqetAVmfC6mEiFFG5p9rUdHcLAd0jY92IxMouTYJhDq8E7
	 ZG8QZ8M0n7rAMNgFxJnfZWa8kn9f9zilibQCm+YXgUEQ//fyffGpePL6vn4Fw16RuDKJq
	 UjcgP5zf4u6Om9Kkithxk9EEL6xn5cuHMsB+JaLSp1wl4s2Kwnmh3IoH6Q++f8LcwGsnm
	 UA/YoKXvBBs6uu3/cIZF/ayoXZprnSujlFghXHrpiGDMVqvXKVhZAOyKBSbwzg5sgEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnmZIEWQ;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA18D606A68A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA18D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnmZIEWQ
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1354051a91.3
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 00:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112963; x=1796717763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2jCSbIesb4q9ewFejxyl6xnY2b1ujGenR+CLazSf3U=;
        b=RnmZIEWQ+L/vYLg0BIrpUGMh1AaXdGFIiGv4mcR+kzCQAyepP6zqY6VHQTai32blH6
         Morbn5aIwKP+pHONaRmImzx5blZTwrFQMqUro4aBl1jE9fDu/KuKQhGZ6gYM2NM7asEk
         wTfCbekX2GJLvfQauOCAl9sRMZAuak8wgYco4YOB6KGC9iWlR1bKoGu1ER7FsHVv4Wlv
         lLeEUXDYuzch9dKQrx7C0ACupO0me6eG0eoL1ISnHwj7AlLIA6mGNnHLkPzeIoUTv8Wj
         9vIWb3tB72ylCq4AcKmRLeFM4k5ryeh+GQbYbs66vKqDqDBmxH+zDGmad84+gBQIm5hT
         rEoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112963; x=1796717763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W2jCSbIesb4q9ewFejxyl6xnY2b1ujGenR+CLazSf3U=;
        b=Ppz2oxfV6jQH3UnFjiMP0kj+bcrIKB1MAyv1jS0KG7zwWeu/9fgAIRjW3qhYVXyMa9
         ecHZJcxBwh2IcOuvnY+hEywdSRhDCeXEdWvrKMSs1jBs4k2Li/0aAC4jgzi64K0O4e44
         MkGlP9HGPaD6pEPe56JK5etKbNk3x0hml8prGlSiuqL7689vFH6MvtNv4Wz+EUVHA+Ip
         wcG8JsNygGc0dC4vikx9Vfi+BOBFbRuBlIlGAPkiJ/p9NqwZeZeznoILT/qE8s7YwadJ
         iWMpm3Qcyy6TR6ePgGjbemr4YRP+JcrkQB4wPwJu64OyMCGDAgoNUABg7i2ckJvSKgeG
         GBSQ==
X-Gm-Message-State: APuU4Z+F9xmUPUX/A1NGofDGXcvd/4jY3feeMVYSWkNPTPLJ5JjCQeWr
	IVIg/tRAjId4DepTq+ZKUEB9Zu4Nc/Uesg3KvXLPWQXlBUKfGY9/fivSCuWR85Ev
X-Gm-Gg: AZFdTZfyVnl53IPYjyofiXC3KxlU+SCmYr6DU6uFoj+72Sg2n/2IxCpnIR4ZQzDYykn
	pp/wXQvAn3XZaaGVjkWad7ggCNQtb1i0j/wYyi8h1s86UTfABpOWM0Nl856c5l4fmHcp0b1QnD6
	s1TfaOdBCXapwF3cdae1/31Pmej5SMb0xnifZqhTzexcuMP1pTZeuMiACQQkfmdUWh33XOqZ3ij
	np77JNCurwv5piwS/F17bKWz58Ca96o9g4FAV73JCnAMQXs8nTzn7xnvSeqPQbSVFvRPQHVb7gO
	KrZY5Z0fk4UIspUbkT2aPwKDhKs81se+XazcuR2+YsRYDLGJd81KmJP984B+pY8/5s5j3UwKv0v
	iPMEdZBIUPRtbkhH9Q8nucq/eDS+hXVaWNZR23acTsr0MPnzuEwSaNFGojiKAoT7rgzy/fZCTxH
	6aL8El0DVqgkXWhhhT2T10KbcEw9iOyy6sWkkB++V/p1436TTsYtFv/R41+t8sWO3jYPukYOHpL
	goB5ZaQTtZd1hKf0xX2jasFcyok9855MReJ281FL3g5HRL36f/mASx+lJvBVFSlDFTUqgqrcixz
	P6rt02z3Refv994oPwUXcrjidkSQMcX0BrDuUKZmbTCSQcsSqPzujTSqz2hgCzkArbvoZeETDzV
	a
X-Received: by 2002:a17:90b:5350:b0:3b0:a3eb:75a0 with SMTP id 98e67ed59e1d1-3b41c8fe153mr34054820a91.23.1796112962794;
        Tue, 01 Dec 2026 00:16:02 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:7680:d30::4d0:13])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58456434a91.3.2026.12.01.00.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:16:02 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v3 4/5] net: dsa: motorcomm: Reject bridge flags that break redirect rules
Date: Tue,  1 Dec 2026 16:14:55 +0800
Message-ID: <20261201081459.2104904-5-mmyangfl@gmail.com>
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

Bridge flag changes rewrite the isolation masks, so a reachable redirect
rule may be blocked by port isolation. The masks are rewritten only from
the deferred handler, so judge a rule and a flag change against the flags
as configured, not against what the switch was last programmed with.

Reject such changes based on bookkeeping counters:
.port_pre_bridge_flags() is atomic.

Fixes: 8eb9e7520b17 ("net: dsa: yt921x: Add ACL support")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 31 +++++++++++++++++++++++++++
 drivers/net/dsa/motorcomm/chip.h |  1 +
 drivers/net/dsa/motorcomm/tc.c   | 36 +++++++++++++++++++++++++-------
 3 files changed, 60 insertions(+), 8 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 6c6a87207bd5..0bc5da2b80d7 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1448,6 +1448,37 @@ yt921x_dsa_port_pre_bridge_flags(struct dsa_switch *ds, int port,
 			   BR_MCAST_FLOOD | BR_ISOLATED))
 		return -EINVAL;
 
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
 	if ((flags.mask & BR_HAIRPIN_MODE) || (flags.mask & BR_ISOLATED)) {
 		struct dsa_port *dp = dsa_to_port(ds, port);
 		struct net_device *bdev;
diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
index 203371888c45..b87329dac609 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -467,6 +467,7 @@ struct yt921x_port {
 	u16 isolation_mask;
 
 	unsigned short acl_cnt;
+	unsigned short acl_dst_cnts[YT921X_PORT_NUM];
 
 #if IS_ENABLED(CONFIG_NET_DSA_YT921X_LEDS)
 	unsigned char led_duty;
diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
index b7fe867da088..9a19ee7d4358 100644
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

