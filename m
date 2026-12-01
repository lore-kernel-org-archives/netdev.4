Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112961;
	b=Yhb9ua48ScazD2jzKUyZg55DBu+K4u050Db8LRZQ7C9ET83NO+Hmy6sOoYRonhYOU3Ve
	 Y6pGAHbgimTPcgRawRQLxws81EWIQ6ZAbOhjjb9ILzk/UWwqhRdvvDU0hP2/f724WRcNM
	 EcC6+oG0LfbRR6codyosKM/4fTCIKQdE2pFha2mIW3Tp3+CAd/XkctqAJiZfc6sPoovdJ
	 pifsNmmgcHf35AEfsbihRW/eludnWM1VdTHseqk+1lCKU97Wav//qkZyrVVm7USSlAdlf
	 qZyIlMI+KO0fHO8ngkl9saM3cbniHHLC8RhDi++tGC1jHxIto6DUyVGKfuXh9WzJn/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7azhlZXNW09mbi3Jseq3pcqNS8Qu17QnV1Sw40hYBe4=;
	b=Njafce2CfT9EK2+yQHOwfWpeALoAwWikrqarQbSResoXpkzjFtrJv5HmEWnIpLNPfsOu
	 N8mennas8204/PjKKsnMrG+gREs8vaFe2rTMAHQdi3sYR19veZf595aeSfXDyXBbAJ+8/
	 +hblShgjXwSmJ7L2wkQrYQ4Arnk/+Qfbagg/mnkWNvSmn/3tDDEFY1dUnAxowyDt2GTH7
	 aCszJ6XYj4tru6c7e818NRW7JPM32KpA2XOiPaepaqL9XN9G0hG9w8p9JJU8nWuL4Dz0u
	 Dz5WdZEgU+ci1WILmqmAYyH++CM4LNsjhIpkY0UaD3J9MtfHb2oShhsvgqwhpfy3DCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDXI0Ffr;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0BB606A338
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0BB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDXI0Ffr
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so3895339a91.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 00:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112960; x=1796717760; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7azhlZXNW09mbi3Jseq3pcqNS8Qu17QnV1Sw40hYBe4=;
        b=KDXI0Ffr+oUug55Oie2n2WPQqKr9vF5WADg679jjztSKRbttEcgVDSI6UwAtsMW2bE
         K6PZSmZs6NeJQHaJuD29FTHlf3SqglkuMfNp0UDpwLOsO6VcWEUtbgIkIRONMlDWWjn+
         0HA1XtB4kuuBAgLl5AezC1mKdFToP6xxMyhZJgMA9+EUP++1s2i4ohufFZaC5LPfCfSB
         jTuug/JGiv0ODL0BzSeqcPv4mqzW/oIaIfF8QSUQdzCSh3XoZhehdeAQNyWrFcWI+emD
         v7Qd+mnqypGJwSXOheGEa+Vfz7WxAGwlLqnyNpIW+a1fitHw4Aix6la0QQzWr5+MSZ79
         tHMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112960; x=1796717760;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7azhlZXNW09mbi3Jseq3pcqNS8Qu17QnV1Sw40hYBe4=;
        b=hNGYt8GtiRlPvamOYRQgygyOXsDNoaCvzQp2QSgLDWyakaWr46tkzWsUt80AVAnFuP
         2rXiKrCxbnvl3Vqo/lSY6mOUcr0s1aUNi3b6i7Hgw2egXuaQSzXlcessT40ubZ/gjDhH
         T25oOPK4TQXZ9X7pK6d3UQleqnmOPKj/3t8HyTXOtx1rFnyclNi1E3R+BScCTafr/Ji3
         HW9ZpaQjLiilWYuZH0TOwB8nsbeD1IgzV6jv3JUr/kuU+T8pS21nqwnMtK2/9geFwe9R
         AO22ZnJoiTGLm6KxHr72qEFjaBBT4GJBCUS9f6VH/spaoNAFQSE5+h2ymfIs3Cl1YT/L
         2GOQ==
X-Gm-Message-State: APuU4Z+JhMeJSnIeKu9SjkmiVJ6XvEoHbKUEfTlPNvtk3ulLVIXdF80i
	L74FAzECALSAiBfes1VeS5aJB0M6Bms3TDtqgmEi0OJqKixbsTUManXd20/JseTP
X-Gm-Gg: AZFdTZdZUtpRSx9a6Tit07L0UBYQ2dljz2iNJKLOJsA6ma5xVz7wSUgR8bWQqXSrYPF
	a8nhbv/AwjVBnaThr5J/H9n6FQKDTwDxnR9V6QbgbC0vYoErCoikZhsXcWZgNkAYDDPlZVXQADM
	GciVbAqdokl7ru5JZpmusNZj1tj037LeAgd5kolYRPuYoeh87/SEdqJ4p3feZRYW9JxyqkGLhIY
	r1U0rku70Z9JClPQryewFr9mFSxQ4PAgeMboglKCIMVQIuZqB6zyCUtsDx0MLOv0rQBByhoGJzt
	tchVAe/3Wvghwlt+GWCFTjl0RDUU+t79o3ZBxmpGXJCid3JKeDDd4GhZljwSUTsQ+uC4B6nGTzO
	xSejEyNpuZiBFz3ekrdq0kecgsuvljkT24sIQjkg/FfSiFCl0LImPxgqCkvSRssL1RHAmbNFR3H
	yWpMGJko/0QTHoKxrstc6KOGANXjN2Vlo5rfPHMZVfV59wLxvx59Pun83YWH4vC1YRE8nhIkWGJ
	sU+u2vbyuJZpFclalVndI/WlwRUnjX3mMXZ5EGUXPdoMNwGkH/VJiyZFdMlAIPNGgzxT7VGa3Hx
	B6VgAXVdgyRpaqZ9K7gfdsUF7Fr6lM99KraJu4t20/D+Tm//t9OzAUpItSOAJC/G1wnOTTWpmEv
	4
X-Received: by 2002:a17:90a:ec88:b0:3a4:6e84:e7f6 with SMTP id 98e67ed59e1d1-3b41c7b572bmr34948596a91.5.1796112960320;
        Tue, 01 Dec 2026 00:16:00 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:7680:d30::4d0:13])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58456434a91.3.2026.12.01.00.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:16:00 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v3 3/5] net: dsa: motorcomm: Reject isolated redirect targets
Date: Tue,  1 Dec 2026 16:14:54 +0800
Message-ID: <20261201081459.2104904-4-mmyangfl@gmail.com>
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

Port isolation takes after REDIR judgment, but software delivers such
frames. Either route such rules to the software, or reject offloading.

Fixes: 8eb9e7520b17 ("net: dsa: yt921x: Add ACL support")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/tc.c | 33 +++++++++++++++++++++++++++++++--
 drivers/net/dsa/motorcomm/tc.h |  6 +++++-
 2 files changed, 36 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
index e3f057ed580f..b7fe867da088 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -1030,6 +1030,7 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 	const struct flow_rule *rule = flow_cls_offload_flow_rule(cls);
 	const struct flow_action *flow_action = &rule->action;
 	struct netlink_ext_ack *extack = cls->common.extack;
+	struct yt921x_port *pp = &priv->ports[port];
 	const struct flow_action_entry *act;
 	u32 *action = ruleext->r.action;
 	bool seen_priority = false;
@@ -1041,6 +1042,8 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 	int res;
 
 	memset(action, 0, 3 * sizeof(*action));
+	ruleext->r.sw_assisting = false;
+
 	flow_action_for_each(i, act, flow_action) {
 		/* The flow action entry carries no mirred control, so there
 		 * is no way to tell whether software would continue past a
@@ -1072,6 +1075,20 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 				goto fallback;
 			}
 
+			/* Port isolation takes after REDIR judgment, but
+			 * software delivers such frames.
+			 */
+			if (pp->isolation_mask & BIT(to_dp->index)) {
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
@@ -1301,8 +1318,19 @@ yt921x_acl_commit(struct yt921x_priv *priv, unsigned int entid, u8 entsmask)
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
 
@@ -1502,6 +1530,7 @@ yt921x_acl_add(struct yt921x_priv *priv,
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

