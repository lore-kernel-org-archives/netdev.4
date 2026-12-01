Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112967;
	b=N0wkLiQ2Ed29xj6a2OAvdGFp1iTVull1gduM5pcqe4ruyAqI28RYWZiWMOufUBdnhKj0
	 YV1W8ru5mkAuKKKlCWvkrLY/MCgRPFWFrxcBLMWAoddxBJGyBt6DxnzopvGP8ZUmzNVrW
	 EtIIPa06Woij209u/x1FEP/HABZbWA2DT6yx/Y6methmvFf/uTqympYmJcKQPiwD87zUi
	 coc7/ZdtcwfnjwCmd026BGPjNf9NNvyxD4ZzBmBPi/XV4woIDhFPwtIQCZsRnFeKhUJJe
	 CsM1jwD/TOWJVWrrbKGYd6tCGz9+5F0IUuAhDrHKQsADJRKv2/S5Y10YTMfSh/Zk9jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zwNU/pjGJ9ORUJMuON3IaEttazkipIFKhaPjeYkrGD0=;
	b=k8ouQ552XD025znUXLOY5aw28V9hqLxZPh3C2FNQZyEV6CWk8Oyjgv0OgrJ1OIT+AQaE
	 mkenlUHdDk2IgRpVI3HvBl9QmGHNNjDRwYsTjJ1qtIktim9kKN43azoxOem363vfkTlFv
	 NU/BThbfSY+wwTmZsng0a7bvnAEe1rxcvLfKl11YSn8Vi7f7gqOpE+UlAEpVQYyCZv+AF
	 zmsrQ+VBJug4H8w5WLBWRgPoV95VFcgxKuDR/mDj/tFRueIf1lIzDl3+0ViTHHllbayS5
	 RXvjmPT4h5rZdDOPaZ+wzci0ez4MIyEDP40wky6gPdep/MYm3Z8YQOXbp3oTfHuvP8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZV9sSGda;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8CF606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E8CF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZV9sSGda
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so474555a91.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 00:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112965; x=1796717765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zwNU/pjGJ9ORUJMuON3IaEttazkipIFKhaPjeYkrGD0=;
        b=ZV9sSGdauRYnOZjd1reAJCwy7ws1GdlMKXQ13EaFzmikg+/4MZMSS5AO1exUketqV1
         R2M6ANcsYL6v4w7A8d9gRZJr8TnAZmrvZVk7eLDvXnr/DYYsF8bfCCUICwZ2Asa1ap7c
         pfsZqnjfPx1ZzaU0JXo2NNUrlfnzY2AXm41hOsX+DB2ApJkM1CIcItPKfH24FTYREXMn
         DErj/xdQzY8kGlysXAZ/7mZcVnrVRtfql9atzrjDQmnwIOjjwELajAdKjN6eD1K7cNCS
         UM+tQxKTe1RtFuaj0AsufeS6srIQrmd7v9XuFZZFu/NsB9UDhlYst5YvXAOWtDM6kiXI
         3YOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112965; x=1796717765;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zwNU/pjGJ9ORUJMuON3IaEttazkipIFKhaPjeYkrGD0=;
        b=lYm83cL2GSbxwVcrZLZv17dLcdb3DpMSIqlElUmladEnIwSascuU1c+e0bZpNMK7ll
         nOtYxkinCqaKPp50G6PpjaRAhX+WIUOzqllIocTFkSop7PpilIY/JyWexpLGx2Mw44Qj
         /dQFZMyIjfCIDQnkssmNNt8Q/fStJnY3OIf2jT57MUDvfcEMo837h5z4HQYHXV8G8cjL
         ZpbewtbhNzwYo6B2moZbekX7Wd0kknHjBP4i94pVMJkgWkEdYmXchNSB1G+JvA3FoPD4
         4it6IJHhscpqy8yavtmUgiT9Vt/jjB9T9206522L/gqmgm+46m/tpDuJYRAdpxsPJKnV
         nwcQ==
X-Gm-Message-State: APuU4Z9ifo6CEphnbu2QLPOjf7gBruBOSf34LpvVAJXEL+HpBKvskPz7
	htB5YHWdN1RhFblMBUsBVigy5tsBkuqkMcw4jcdfPMaXz4nmBc3QCH+ATpJx0t50
X-Gm-Gg: AZFdTZe+S7c8yEczocSas8oq540kG2BnBoTy6/okgufjgcsYPHqxHROrXB6nI6mFmQh
	qmqI+M2TeEtPIZdEhHLcCJSHILhcscAwejAcxPqR9mMiiaPfGzIfS6tGD+24AysLkEcHuC/jzrK
	vRT+kle3YN6rysPfylyhONBXkErTIom/obO64bbcSt6iIACXavUtIYpfhNAUNzKHy2NPIS3ZFe1
	irebJjbybfOLjXYTzWwVglBBCIuhevgjxuoM9YvVdiU2e72y/9mCmlXSeqjWHzcbcxMcTD3KZdF
	/BcGaKia4d9ABPI6/srGSxeozmAMoiMTBbQ39f6zQ4f5Dms0g8xM5izZpPYcUPJiGKY4yhn0nie
	J/hXi4tKKO52ZIBiPbgOHh7A0zV31nLAbEQNTPW6CoXC3F75PhVooam07z8Ikpxkyu4UB3DKCaO
	IsDbLdmGypL8aJ08LIzSmmw1DQR0ij976c94AWNhEHy1OcqfYwnVf5e8RIfTuZlBfwajIyn4QZp
	+RajbIq7Lt13cFOQnBL/EH08YAyXxzl+//kAIH0g+vQU6TqbeIhIcCjymaYEwNaLn4xIxuNZwMn
	akXnm4t4/wzs1iPgvRbkAz8kJu+7zXb5EVPjdBHRclr7IZcsLOCf30c=
X-Received: by 2002:a17:90b:5887:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b41c93c24emr23559930a91.26.1796112965262;
        Tue, 01 Dec 2026 00:16:05 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:7680:d30::4d0:13])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58456434a91.3.2026.12.01.00.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:16:05 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v3 5/5] net: dsa: motorcomm: Recompute redirect rules on bridge changes
Date: Tue,  1 Dec 2026 16:14:56 +0800
Message-ID: <20261201081459.2104904-6-mmyangfl@gmail.com>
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

Bridge join, leave and flag changes rewrite the isolation masks, so a
redirect rule that was trapped because of isolation may become
reachable again, and a reachable one may become trapped.

Reload such non-skip_sw redirect rules accordingly. skip_sw rules are
not touched at all: they cannot be degraded, port_bridge_leave() cannot
be rejected (return value is void), nor can tc be told which rule got
invalidated.

Fixes: 8eb9e7520b17 ("net: dsa: yt921x: Add ACL support")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 33 +++++++++++++
 drivers/net/dsa/motorcomm/tc.c   | 79 ++++++++++++++++++++++++++++++++
 drivers/net/dsa/motorcomm/tc.h   |  2 +
 3 files changed, 114 insertions(+)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 0bc5da2b80d7..a5e673a69355 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1398,6 +1398,7 @@ static int
 yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 		    struct switchdev_brport_flags flags)
 {
+	struct device *dev = yt921x_priv_to_device(priv);
 	u32 mask;
 	int res;
 
@@ -1431,6 +1432,14 @@ yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 			if (res)
 				return res;
 		}
+
+		res = yt921x_acl_recompute(priv, port);
+		if (res) {
+			dev_err(dev,
+				"Failed to refresh ACL rules for port %d: %i\n",
+				port, res);
+			res = 0;
+		}
 	}
 
 	return 0;
@@ -1531,7 +1540,19 @@ yt921x_dsa_port_bridge_leave(struct dsa_switch *ds, int port,
 		return;
 
 	mutex_lock(&priv->reg_lock);
+
 	res = yt921x_bridge_leave(priv, port);
+	if (res)
+		goto end;
+
+	res = yt921x_acl_recompute(priv, port);
+	if (res) {
+		dev_err(dev, "Failed to refresh ACL rules for port %d: %i\n",
+			port, res);
+		res = 0;
+	}
+
+end:
 	mutex_unlock(&priv->reg_lock);
 
 	if (res)
@@ -1545,6 +1566,7 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
 			    struct netlink_ext_ack *extack)
 {
 	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	struct device *dev = yt921x_priv_to_device(priv);
 	struct yt921x_port *pp = &priv->ports[port];
 	struct net_device *brport_dev;
 	struct dsa_port *dp;
@@ -1564,6 +1586,17 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
 	pp->isolated = br_port_flag_is_set(brport_dev, BR_ISOLATED);
 	pp->hairpin = br_port_flag_is_set(brport_dev, BR_HAIRPIN_MODE);
 	res = yt921x_bridge_join(priv, port, ports_mask);
+	if (res)
+		goto end;
+
+	res = yt921x_acl_recompute(priv, port);
+	if (res) {
+		dev_err(dev, "Failed to refresh ACL rules for port %d: %i\n",
+			port, res);
+		res = 0;
+	}
+
+end:
 	mutex_unlock(&priv->reg_lock);
 
 	return res;
diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
index 9a19ee7d4358..210f7af3a206 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -1393,6 +1393,85 @@ yt921x_acl_commit(struct yt921x_priv *priv, unsigned int entid, u8 entsmask)
 	return 0;
 }
 
+static int
+yt921x_acl_recompute_rule(struct yt921x_priv *priv, int port,
+			  unsigned int entid)
+{
+	const struct yt921x_acl_blk *aclblk;
+	struct yt921x_acl_rule *aclrule;
+	unsigned int blkid;
+	unsigned int binid;
+	unsigned long dsts;
+	unsigned long srcs;
+	unsigned int o;
+	bool assisting;
+	int res;
+
+	blkid = entid / YT921X_ACL_ENT_PER_BLK;
+	binid = entid % YT921X_ACL_ENT_PER_BLK;
+	aclblk = priv->acl_blks[blkid];
+	aclrule = aclblk->rules[binid];
+
+	if (!(aclrule->action[2] & YT921X_ACL_ACTc_FWD_EN) ||
+	    (aclrule->action[2] & YT921X_ACL_ACTc_FWD_M) !=
+	    YT921X_ACL_ACTc_FWD_REDIR)
+		return 0;
+
+	srcs = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, aclrule->entries[0].key[1]);
+	dsts = FIELD_GET(YT921X_ACL_ACTc_FWD_REDIR_DPORTS_M,
+			 aclrule->action[2]);
+	if (!((srcs | dsts) & BIT(port)))
+		return 0;
+
+	assisting = false;
+	for_each_set_bit(o, &srcs, YT921X_PORT_NUM)
+		if (dsts & priv->ports[o].isolation_mask) {
+			assisting = true;
+			break;
+		}
+
+	if (aclrule->sw_assisting != assisting) {
+		aclrule->sw_assisting = assisting;
+		res = yt921x_acl_commit(priv, entid, aclrule->mask);
+		if (res)
+			return res;
+	}
+
+	return 0;
+}
+
+/* Only non-skip_sw rules are refreshes; skip_sw rules cannot be degraded,
+ * port_bridge_leave() cannot be rejected (return value is void), nor can tc be
+ * told which rule got invalidated.
+ */
+int yt921x_acl_recompute(struct yt921x_priv *priv, int port)
+{
+	int res;
+
+	for (unsigned int blkid = 0; blkid < YT921X_ACL_BLK_NUM; blkid++) {
+		const struct yt921x_acl_blk *aclblk = priv->acl_blks[blkid];
+
+		if (!aclblk)
+			continue;
+
+		for (unsigned int i = 0; i < YT921X_ACL_ENT_PER_BLK; i++) {
+			struct yt921x_acl_rule *aclrule;
+			unsigned int entid;
+
+			aclrule = aclblk->rules[i];
+			if (!aclrule || !aclrule->sw_assisted)
+				continue;
+
+			entid = YT921X_ACL_ENT_PER_BLK * blkid + i;
+			res = yt921x_acl_recompute_rule(priv, port, entid);
+			if (res)
+				return res;
+		}
+	}
+
+	return 0;
+}
+
 static int
 yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
 	       unsigned long tag, u16 ports_mask)
diff --git a/drivers/net/dsa/motorcomm/tc.h b/drivers/net/dsa/motorcomm/tc.h
index 81c29a8eec5a..be4c258873b8 100644
--- a/drivers/net/dsa/motorcomm/tc.h
+++ b/drivers/net/dsa/motorcomm/tc.h
@@ -371,6 +371,8 @@ yt921x_dsa_port_policer_add(struct dsa_switch *ds, int port,
 int
 yt921x_dsa_port_setup_tc(struct dsa_switch *ds, int port,
 			 enum tc_setup_type type, void *type_data);
+
+int yt921x_acl_recompute(struct yt921x_priv *priv, int port);
 int
 yt921x_dsa_cls_flower_del(struct dsa_switch *ds, int port,
 			  struct flow_cls_offload *cls, bool ingress);
-- 
2.53.0

