Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025078;
	b=INUUnq2DFlk7hgBvLUEn2wCaozVXxK/9O0gPS0WINul6Yl9Rl680heVXQriI+sdioMTc
	 SVxePriuuq5WC+Lzw6fYxJSkGXyGVYg0CKfsI/yqfZTA1e4uVDC0ZylUkvj45I4/t0Op5
	 NBvbMugNrWwFgBAHjvLK1Pm/0r+wAmRLw4kt+HsO29vksJHUjwKxklVEv4ADLcZRMFH1f
	 JucIcdOqs9HkYiaueGYgv20TKfNlr+PK2XBFFjPyVyXgRUfgv44hYDf3IngfKr0mRJ3lz
	 LA2K4sUeNhZE6Qnat/c5ChW1QVELz8sp1/SFOHizSfeIXNuUs3voFixEI33sp377x2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oXmf2qAzsQfKR1jTc+hWHL+ju+nZObcrIBFWiFjBAC4=;
	b=bmzYs3cufJtxzLfxba/lf2pz2atSgtQUYi3VSbLF6vwcR0cLBufS3m8xVIfsVPPIBHis
	 L5cYJU1QK3W50fr5vYcpuRoq6gZDwCySrrdDnF5LNxEM8k8QfPn7VlFCF5NGZS9piVPsJ
	 2Y8ws5Fh9PkyzURO3QJqbM4xfRio4T4NJpDQWEtAxSwVRdPShuKDZYADFz3L+pSDokSb4
	 yyUjanrL7AjJZU9/oS/CenBSCFJp0Wky/M5N7tqPjKfCF0WbgJDfPztBaMHnLXoR3AGjX
	 hKJrxOqaYdQBQxEnnOn471PTFi6HGgQTjpO0nXzfxqTQOKW+VqYpybGvZOF9OiEdXSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FI4EBocR;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994CC606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 994CC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FI4EBocR
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1042321a12.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025077; x=1797629877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXmf2qAzsQfKR1jTc+hWHL+ju+nZObcrIBFWiFjBAC4=;
        b=FI4EBocR6bfrmyVC2utNArGzI+wHg2Ukq4laFkSCsvtlV02hzYFZng54qZiMUCjRFH
         aJ+ZCYuxeB2cPPZvGubFMAo8fB3h4Agqo4NqfurUFvRdoTBpCOtdLCSVVXfEEeZi6qdK
         /2MjAP+ltreDLhlGoAdEY0920K3OfrIK45VzJa7q7OGlFrlT9Mgvu8Z3k/zjFW1k3xW8
         Ea5PEMUzzMgis+5xD8i2zJGCkcS23a0pK/aJhCYzgQdiJVltD1TOHqfxBDsPJtei45Y0
         if6WjKP4m446zH7GnG8FF9QkBDU9k+CKMjm6zLerH/lH8XbMY8MDPqec60c5jVd54eyB
         KC6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025077; x=1797629877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oXmf2qAzsQfKR1jTc+hWHL+ju+nZObcrIBFWiFjBAC4=;
        b=ViIlxm0r8wHKvF9zi3phcLT5lQwWSgu9Ecx3K4PCTnya64eCPevfAMh2npuJCaZU/z
         asd3ZKomyDyBnt+q+hS/81KSiJS6ifc4kGczCAV20Pi/mBDj4/O5DSJBFks4lki5CgFe
         fM4u4CtBU5TlbgRE01mP6gP3+fbQ1HDA8MRLpDZXP+hsaTNd4xIVkbhPiFJUYzNg2aWG
         wdt2zKXyuOPUojSiBybrR3SDZVFgPsZC2q3+tGvKGCR4iCtg38lFziDmyo5RscgPdtan
         bLVan0y9Urr+mMQEEPADV3GIrHTB3e/ut3oO9k75ScieGRzKFROllXVCHr0LQG5Bfqkr
         eZkw==
X-Gm-Message-State: AB4q+uGQhmtlsi5fNpUa5VDrpTaOjATndJKj9DFFcQMw1q9w/v5C/Ltj
	22/NN94CvYdUaNSy/Zap8//bV5WRCh4N0fJHxAxzoB7yJjRQlWg74Up3VvkTKA==
X-Gm-Gg: AZFdTZdKBVJZWLm6IpolMwN+bKZV+l7J0BCIBsu9PpbVpopsxZ/6Om23sUg4WqFIDsJ
	voCMGFNQyeN+XQNk1+fgZtgdwY0nEtSCUVkCjmyWOAnLnFCIlzg8mxmsKjoiY+qmPFih8vDUOfc
	gIHbZrCwc0ttBGVdZSxkKGoD2Rrmjg8PVMkDOT1u1uUIp2y6dZiHZMQ1egJyb8BzxqHEmovOvu3
	0FqsWo+F+F4AK73WXuAxRzkwfwFCN/F4rRIwaOR2nYK9zm2ZgblRYvY1nhuxPGI6oeILLhgi093
	eJFUXAty6DX5oRmMZ28EJw9xtTqFgiWULWk+Xp/xcQ7dRgi0xExV8NL7Nd0XzVOCBihfw37WUHK
	JeBXUmvO0inl3bebY85eEzcTQ7+Ha4halSYzs+tsxNzYuhYEHK/cHVjLHq1D8EvyLt/ll0oRLA9
	SDZ2zoxCRbOpVKICtPVA07LyPKOPSEt6fLHf/0u/DvlQErT6O3+Ym2f5MAZq4FqOpr1i020r38e
	GjIqffhYGeonpJfkxYYx+HVsZ2C3uydRD2G/ChLxGMBamdZH1G+JO2qoJa21AkhdgsSOFromDzQ
	jkcmYrs4GHTs2DTKqbC42Qh8OlVYO9WRmb03uEBFLbEoJzVu0c/i7yXI
X-Received: by 2002:a17:90b:2d4d:b0:3b1:3598:f881 with SMTP id 98e67ed59e1d1-3b8ba862442mr3530077a91.53.1797025076936;
        Fri, 11 Dec 2026 13:37:56 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c5c0bsm5346969a91.16.2026.12.11.13.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:37:56 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v7 4/6] net: dsa: motorcomm: Reject isolated redirect targets
Date: Sat, 12 Dec 2026 05:37:22 +0800
Message-ID: <20261211213729.1433287-5-mmyangfl@gmail.com>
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

Port isolation takes after REDIR judgment, but software delivers such
frames. Either route such rules to the software, or reject offloading.

Fixes: 8eb9e7520b17 ("net: dsa: yt921x: Add ACL support")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c |  9 +++++++++
 drivers/net/dsa/motorcomm/chip.h |  2 ++
 drivers/net/dsa/motorcomm/tc.c   | 34 ++++++++++++++++++++++++++++++--
 drivers/net/dsa/motorcomm/tc.h   |  6 +++++-
 4 files changed, 48 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index f2de7ef85729..ed4dd55ef74c 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1420,6 +1420,15 @@ yt921x_isolation_calc(struct yt921x_priv *priv, u16 *ports_maskp,
 		*ports_maskp = ports_mask;
 }
 
+u16 yt921x_isolation_calc_port(struct yt921x_priv *priv, int port)
+{
+	u16 isolation_masks[YT921X_PORT_NUM];
+	u16 ports_mask = BIT(port);
+
+	yt921x_isolation_calc(priv, &ports_mask, isolation_masks);
+	return isolation_masks[port];
+}
+
 static int
 yt921x_isolation_commit(struct yt921x_priv *priv, u16 ports_mask,
 			const u16 *isolation_masks)
diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
index 22381009db51..749fe12fa852 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -559,4 +559,6 @@ static inline u32 ethaddr_lo2_to_u32(const unsigned char *addr)
 	return (addr[4] << 8) | addr[5];
 }
 
+u16 yt921x_isolation_calc_port(struct yt921x_priv *priv, int port);
+
 #endif
diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
index e3f057ed580f..597a986026d5 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -1041,6 +1041,8 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 	int res;
 
 	memset(action, 0, 3 * sizeof(*action));
+	ruleext->r.sw_assisting = false;
+
 	flow_action_for_each(i, act, flow_action) {
 		/* The flow action entry carries no mirred control, so there
 		 * is no way to tell whether software would continue past a
@@ -1072,6 +1074,21 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 				goto fallback;
 			}
 
+			/* Port isolation takes after REDIR judgment, but
+			 * software delivers such frames.
+			 */
+			if (yt921x_isolation_calc_port(priv, port) &
+			    BIT(to_dp->index)) {
+				if (cls->common.skip_sw) {
+					if (to_dp->index == port)
+						reason = "Redirect to self, which is not hairpinning";
+					else
+						reason = "Redirect target isolated, or not in the same bridge";
+					goto fallback;
+				}
+				ruleext->r.sw_assisting = true;
+			}
+
 			action[2] |= YT921X_ACL_ACTc_FWD_EN |
 				     YT921X_ACL_ACTc_FWD_REDIR |
 				     YT921X_ACL_ACTc_FWD_REDIR_DPORTn(to_dp->index);
@@ -1135,6 +1152,7 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 				     ~YT921X_ACL_ACTc_FWD_M;
 			action[2] |= YT921X_ACL_ACTc_FWD_EN |
 				     YT921X_ACL_ACTc_FWD_TRAP;
+			ruleext->r.sw_assisting = false;
 			terminal = true;
 			break;
 		}
@@ -1301,8 +1319,19 @@ yt921x_acl_commit(struct yt921x_priv *priv, unsigned int entid, u8 entsmask)
 	aclrule = aclblk->rules[binid];
 
 	/* Write actions */
-	res = yt921x_reg96_write(priv, YT921X_ACLn_ACT(entid),
-				 aclrule ? aclrule->action : zeros);
+	if (!aclrule || !aclrule->sw_assisting) {
+		res = yt921x_reg96_write(priv, YT921X_ACLn_ACT(entid),
+					 aclrule ? aclrule->action : zeros);
+	} else {
+		u32 action[3];
+
+		memcpy(action, aclrule->action, sizeof(action));
+		action[2] &= ~YT921X_ACL_ACTc_FWD_REDIR_DPORTS_M &
+			     ~YT921X_ACL_ACTc_FWD_M;
+		action[2] |= YT921X_ACL_ACTc_FWD_EN | YT921X_ACL_ACTc_FWD_TRAP;
+
+		res = yt921x_reg96_write(priv, YT921X_ACLn_ACT(entid), action);
+	}
 	if (res)
 		return res;
 
@@ -1502,6 +1531,7 @@ yt921x_acl_add(struct yt921x_priv *priv,
 				      ~YT921X_ACL_ACTc_FWD_M;
 		aclrule->action[2] |= YT921X_ACL_ACTc_FWD_EN |
 				      YT921X_ACL_ACTc_FWD_TRAP;
+		aclrule->sw_assisting = false;
 	}
 	if (meterid < YT921X_METER_NUM)
 		aclrule->action[0] |= YT921X_ACL_ACTa_METER_ID(meterid);
diff --git a/drivers/net/dsa/motorcomm/tc.h b/drivers/net/dsa/motorcomm/tc.h
index cc53f148d690..81c29a8eec5a 100644
--- a/drivers/net/dsa/motorcomm/tc.h
+++ b/drivers/net/dsa/motorcomm/tc.h
@@ -349,7 +349,11 @@ struct yt921x_acl_rule {
 	enum tc_setup_type type;
 
 	u32 action[3];
-	bool sw_assisted;
+	bool sw_assisted:1;
+	/* not a TRAP rule, but installed as trapped as some conditions are not
+	 * met
+	 */
+	bool sw_assisting:1;
 
 	u8 mask;
 	struct yt921x_acl_entry entries[YT921X_ACL_ENT_PER_BLK];
-- 
2.53.0

