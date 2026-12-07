Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610273;
	b=M9ul/81rnM3LUSSIBxfSWDLIrPQELyifA8H5eX7xsANxomC1GRK+lzTdzvqrEPzdZ5xs
	 7oFhFx+IjseiZyXHavXJgwuOLjxFfzaitJB4JEiOQoLH60cnvuOzsLOmp250G2PkEoC1K
	 HP7CSHxt6UZ+bYBGnhpysZcoEObHMRJbQvMt8jE5EMRqeSTFdyLfC18CV4w0SJrtrLhrN
	 Zzu7rcX0YsboiDL9KQ1qnEmgZs4lEcVYv66aC1kKzx6eFp9OmniF/XBbhF9bhhpPCgczs
	 vu6qIv/VP6HCSgUykQ5MEoI1InJn1d0Ppfx8HPn8Q7G2lfuhQGeDWmj7Oj38K70iqtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qnfMhKA4hUiYZmUbJ1zBGEcFlatnUXoOPAhH1cDX3NU=;
	b=Y4go6MbSHMTR3GyvtYJFM/MaXaTnKXQZe7dNeJAi6N5ZVcAJXHpBYehu1xM14h1yazIH
	 OkavbMC7n+CQTVcNlpgiP3XaBRj4WAH/j11g7AUVi9UodhMmK9MCCa7dfb8jyxExEJvbL
	 1gbyN9jjaMUg3lZ+pdnzD0stQ9IgZ8tILOrU36ctrqbfqf1L/CIT8G1C4cuzbQ1I5OgER
	 3dWRGKtcHcxVuOA+fJugm4IKMgEYViZsQ5ABoqHpGoOne/mcKHIinBQ4NlILAl6gyUyRo
	 Xqdtw12l0/BHMfAaXS2MXkHdQ2ZjX+hA3gJ9UgDrfGcLKj1jaN6VRE0Yf4bIm0DMCNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIeVjwFa;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1DE606A338
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A1DE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIeVjwFa
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0621eec70so22390975ad.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 18:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610272; x=1797215072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qnfMhKA4hUiYZmUbJ1zBGEcFlatnUXoOPAhH1cDX3NU=;
        b=dIeVjwFa2plL8D9DC6Q26jjVzX45xET58+TfSYBeD8ResrR2db8lpzMBYxDwsv2Qme
         4EdWm0UElVDB+A7kkk10WerWgTg15a6Hvzc+MtnsO6535Ms1DemWWoA7OjZE6WtdXh9D
         4xDPzExJD6YCczmAJJAFCFg+6HmBa40cCiLEv4/lz8afSu0ENGUWTxX27Z0crQgH1Iio
         gr5FXbIoG1AB7ikx/SLUIEzg0kyLzUW2RtTj+eMv/NROO22xq2OqSrsleB+P6UQ/8lC0
         ZJZH3bDue7MV8CDHZqARSsXspH1ibX+ckjAnTH+9bJ0j6kdHlSvstD1U1xYjEv5IDr3V
         pNJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610272; x=1797215072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qnfMhKA4hUiYZmUbJ1zBGEcFlatnUXoOPAhH1cDX3NU=;
        b=Yg+9FOPjf8JS3eqFNYewSS4wU02lOljY/u+b6C8tnVqnTXxnzvW66LhdIw0xUAeMqJ
         KrV/TSjf13/qF12ZSShjU9PHTp/91+WoCatXZXYFI/qBDqSU1Ld20W8qWvuHAglmDIqf
         XNeRMOd18wGo/V376VkDW3wfHs+raEfuyh2/WarnLTgJP+Mm8Ob0X+TG5hHyJ0TvjDyb
         w6Nwj/AL014CwSb49aetnHN8h3kdoQuGWFY9maTtCB8zJUaklf/swRf0dUD2Xga361oA
         tUjo0Fk4S7X/gx1fNAOhleiR8pd65qV3tqXYjBElP0CJujkMVBNIDsBVCW7aJ3M4jAae
         dnYg==
X-Gm-Message-State: AB4q+uEuIRiQtJTJeqR/gH3LFd8TJbkx6y8q7gJSfM7RE1lJ3guBrwAa
	Mfc1/rQZPU3NVAWLDk3YwbijP+DoT5UoFPn0sjWzXLyGSRAQEMUksw/TxaMUAw0L
X-Gm-Gg: AZFdTZf+3Y1zoQuOTAqoQdoEGRYmic54YvbAGtrME9MAqw6Q0W5hi741amOb/Fkaho0
	mIf0G07qvKzjy2WHqiqpyNjeh+VtSVDyS/jIXPfpkzl3JB9SQtJEPYakLczVA/pVN1Xuiq6HeRF
	5smCCZ2Ygw6gacexUXvfOcsv+iFm9YhpIehDxJ6+5BbKrrR9ESrQ5q5L6OTBXplWQEbm3TqS0/5
	cVw1Z0jRgy30PP3WibFL5IilzKAyIt5ojh/E9W0SgP7mQqwG+p+TC3eDqUShc12ycMS/PIQoe+z
	yuDBM2k9gbGgD5dqUthJwDH+qRoT332mO2OYMfyb5ALCp39yupgKDqsxsNWhT34le74PbKkIYBA
	MsghlFx1W7Y3RiWCGW9u6a7BYwDN4zmJ+0MgExErZMKfiRbQUI6/15S/9j640UMvkkc7PRUMIKF
	QDYRLhFuLdQMNvtskXt46grLRXOV+oY30EKpGEzNziIJ8Ss1Q4AzINLtZZicZs7V2EUCjrm4IxH
	WpjhBYK2qiTaw40jh7OYVTBHbNhdMoXYsSldRcPUpXnlI8gqI+/ca3T6UWe36zOywONkHlxmRGs
	MmzL/PLpnfPxw4T3LJ63gsBrnjMIkOteKes9pxkMrW1f3bCFfqToUfc=
X-Received: by 2002:a17:902:e889:b0:2f0:a113:4e46 with SMTP id d9443c01a7336-2f1ba1f11e3mr92713845ad.48.1796610272154;
        Sun, 06 Dec 2026 18:24:32 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0e3sm40003505ad.33.2026.12.06.18.24.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:24:31 -0800 (PST)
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
Subject: [PATCH net-next v6 7/7] net: dsa: motorcomm: Recompute redirect rules on bridge changes
Date: Mon,  7 Dec 2026 10:23:56 +0800
Message-ID: <20261207022358.37700-8-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207022358.37700-1-mmyangfl@gmail.com>
References: <20261207022358.37700-1-mmyangfl@gmail.com>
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
reachable again, and a reachable one may need software assistant.

Reload such non-skip_sw redirect rules accordingly. skip_sw rules are
not touched at all: they cannot be degraded, port_bridge_leave() cannot
be rejected (return value is void), nor can tc be told which rule got
invalidated. Warn if any skip_sw rules are invalidated.

Fixes: 8eb9e7520b17 ("net: dsa: yt921x: Add ACL support")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 76 +++++++++++++++++++++++++++---
 drivers/net/dsa/motorcomm/chip.h |  2 +
 drivers/net/dsa/motorcomm/tc.c   | 80 ++++++++++++++++++++++++++++++++
 drivers/net/dsa/motorcomm/tc.h   |  2 +
 4 files changed, 154 insertions(+), 6 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 0bc03ead8d36..d7165de93059 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1371,7 +1371,7 @@ yt921x_isolation_calc_bridge(struct yt921x_priv *priv, u16 ports_mask,
 	}
 }
 
-static void
+void
 yt921x_isolation_calc(struct yt921x_priv *priv, u16 *ports_maskp,
 		      u16 *isolation_masks)
 {
@@ -1496,12 +1496,41 @@ yt921x_bridge_join(struct yt921x_priv *priv, int port)
 	return 0;
 }
 
+static void
+yt921x_acl_refresh_extack(struct yt921x_priv *priv, int port, int res, int res2,
+			  struct netlink_ext_ack *extack)
+{
+	struct device *dev = yt921x_priv_to_device(priv);
+
+	if (!res || (res > 0 && res2 < 0))
+		res = res2;
+
+	if (res < 0) {
+		if (extack)
+			NL_SET_ERR_MSG_FMT_MOD(extack,
+					       "Failed to refresh ACL rules: %i",
+					       res);
+		else
+			dev_err(dev, "Failed to refresh ACL rules for port %d: %i\n",
+				port, res);
+	} else if (res > 0) {
+		if (extack)
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Could not reload some redirect rules due to skip_sw, they no longer work as expected");
+		else
+			dev_warn(dev, "Could not reload some redirect rules for port %d due to skip_sw, they no longer work as expected\n",
+				 port);
+	}
+}
+
 static int
 yt921x_bridge_flags(struct yt921x_priv *priv, int port,
-		    struct switchdev_brport_flags flags)
+		    struct switchdev_brport_flags flags,
+		    struct netlink_ext_ack *extack)
 {
 	u32 mask;
 	int res;
+	int ret;
 
 	if (flags.mask & BR_LEARNING) {
 		bool learning = flags.val & BR_LEARNING;
@@ -1520,9 +1549,23 @@ yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 	/* BR_BCAST_FLOOD: we can filter bcast, but cannot trap them */
 
 	if ((flags.mask & BR_HAIRPIN_MODE) || (flags.mask & BR_ISOLATED)) {
-		res = yt921x_isolation_refresh(priv, BIT(port), true);
-		if (res)
-			return res;
+		int res1;
+		int res2;
+
+		res1 = yt921x_acl_refresh(priv, port, false);
+
+		ret = yt921x_isolation_refresh(priv, BIT(port), true);
+		if (!ret) {
+			int res2 = yt921x_acl_refresh(priv, port, true);
+
+			if (!res)
+				res = res2;
+		}
+		if (ret)
+			return ret;
+
+		res2 = yt921x_acl_refresh(priv, port, true);
+		yt921x_acl_refresh_extack(priv, port, res1, res2, extack);
 	}
 
 	return 0;
@@ -1597,7 +1640,7 @@ yt921x_dsa_port_bridge_flags(struct dsa_switch *ds, int port,
 		return 0;
 
 	mutex_lock(&priv->reg_lock);
-	res = yt921x_bridge_flags(priv, port, flags);
+	res = yt921x_bridge_flags(priv, port, flags, extack);
 	mutex_unlock(&priv->reg_lock);
 
 	return res;
@@ -1609,13 +1652,25 @@ yt921x_dsa_port_bridge_leave(struct dsa_switch *ds, int port,
 {
 	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
 	struct device *dev = yt921x_priv_to_device(priv);
+	int res1;
+	int res2;
 	int res;
 
 	if (dsa_is_cpu_port(ds, port))
 		return;
 
 	mutex_lock(&priv->reg_lock);
+
+	res1 = yt921x_acl_refresh(priv, port, false);
+
 	res = yt921x_bridge_leave(priv, port);
+	if (res)
+		goto end;
+
+	res2 = yt921x_acl_refresh(priv, port, true);
+	yt921x_acl_refresh_extack(priv, port, res1, res2, NULL);
+
+end:
 	mutex_unlock(&priv->reg_lock);
 
 	if (res)
@@ -1630,6 +1685,8 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
 {
 	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
 	u16 isolation_mask;
+	int res1;
+	int res2;
 	int res;
 
 	if (dsa_is_cpu_port(ds, port))
@@ -1649,7 +1706,14 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
 		goto end;
 	}
 
+	res1 = yt921x_acl_refresh(priv, port, false);
+
 	res = yt921x_bridge_join(priv, port);
+	if (res)
+		goto end;
+
+	res2 = yt921x_acl_refresh(priv, port, true);
+	yt921x_acl_refresh_extack(priv, port, res1, res2, extack);
 
 end:
 	mutex_unlock(&priv->reg_lock);
diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
index 4085a3c52f20..55876707126e 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -560,6 +560,8 @@ static inline u32 ethaddr_lo2_to_u32(const unsigned char *addr)
 	return (addr[4] << 8) | addr[5];
 }
 
+void yt921x_isolation_calc(struct yt921x_priv *priv, u16 *ports_maskp,
+			   u16 *isolation_masks);
 u16 yt921x_isolation_calc_port(struct yt921x_priv *priv, int port);
 
 #endif
diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
index b4c531ea9664..00c6f5ab02b3 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -1394,6 +1394,86 @@ yt921x_acl_commit(struct yt921x_priv *priv, unsigned int entid, u8 entsmask)
 	return 0;
 }
 
+/* To ensure no frames are dropped during isolation update, two passes are
+ * required for refreshing: trap rules (redirect to software) which may be
+ * blocked by the new mask, then untrap fully offloadable ones after new mask
+ * is applied.
+ *
+ * Only non-skip_sw rules are refreshed: skip_sw rules cannot be degraded,
+ * port_bridge_leave() cannot be rejected (return value is void), nor can tc be
+ * told which rule got invalidated.
+ *
+ * Return 1 if any skip_sw rules are now invalidated.
+ */
+int yt921x_acl_refresh(struct yt921x_priv *priv, int port, bool untrap)
+{
+	u16 isolation_masks[YT921X_PORT_NUM];
+	bool inability = false;
+	int res;
+	int ret;
+
+	yt921x_isolation_calc(priv, NULL, isolation_masks);
+
+	ret = 0;
+
+	for (unsigned int blkid = 0; blkid < YT921X_ACL_BLK_NUM; blkid++) {
+		const struct yt921x_acl_blk *aclblk = priv->acl_blks[blkid];
+		unsigned long dsts;
+		unsigned long srcs;
+		unsigned int o;
+		bool assisting;
+
+		if (!aclblk)
+			continue;
+
+		for (unsigned int i = 0; i < YT921X_ACL_ENT_PER_BLK; i++) {
+			struct yt921x_acl_rule *aclrule;
+			unsigned int entid;
+
+			aclrule = aclblk->rules[i];
+			if (!aclrule)
+				continue;
+
+			if (!(aclrule->action[2] & YT921X_ACL_ACTc_FWD_EN) ||
+			    (aclrule->action[2] & YT921X_ACL_ACTc_FWD_M) !=
+			    YT921X_ACL_ACTc_FWD_REDIR)
+				continue;
+
+			srcs = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M,
+					 aclrule->entries[0].key[1]);
+			dsts = FIELD_GET(YT921X_ACL_ACTc_FWD_REDIR_DPORTS_M,
+					 aclrule->action[2]);
+			if (!((srcs | dsts) & BIT(port)))
+				continue;
+
+			assisting = false;
+			for_each_set_bit(o, &srcs, YT921X_PORT_NUM)
+				if (dsts & isolation_masks[o]) {
+					assisting = true;
+					break;
+				}
+
+			if (!aclrule->sw_assisted) {
+				if (assisting)
+					inability = true;
+				continue;
+			}
+
+			entid = YT921X_ACL_ENT_PER_BLK * blkid + i;
+
+			if (aclrule->sw_assisting != assisting &&
+			    assisting != untrap) {
+				aclrule->sw_assisting = assisting;
+				res = yt921x_acl_commit(priv, entid, 0);
+				if (res && !ret)
+					ret = res;
+			}
+		}
+	}
+
+	return ret ? ret : inability ? 1 : 0;
+}
+
 static int
 yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
 	       unsigned long tag, u16 ports_mask)
diff --git a/drivers/net/dsa/motorcomm/tc.h b/drivers/net/dsa/motorcomm/tc.h
index 81c29a8eec5a..fb58beec8e13 100644
--- a/drivers/net/dsa/motorcomm/tc.h
+++ b/drivers/net/dsa/motorcomm/tc.h
@@ -371,6 +371,8 @@ yt921x_dsa_port_policer_add(struct dsa_switch *ds, int port,
 int
 yt921x_dsa_port_setup_tc(struct dsa_switch *ds, int port,
 			 enum tc_setup_type type, void *type_data);
+
+int yt921x_acl_refresh(struct yt921x_priv *priv, int port, bool untrap);
 int
 yt921x_dsa_cls_flower_del(struct dsa_switch *ds, int port,
 			  struct flow_cls_offload *cls, bool ingress);
-- 
2.53.0

