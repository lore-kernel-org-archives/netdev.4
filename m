Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795953457;
	b=b2h8Mq1bJ36phLWVldqs62TYrL8y2JzQLUzOEsolMCbKAWqqPoYrqOqR3D2dxh2TlK4B
	 F+HtdvooeefkHgf1beXowHlEtmtLqQx8/4ZCCMQ8ldhhhchEyyK7IneUTg0NUztsOYG0v
	 EQ3owvVRbiFfeTQcjzV6zrOhVTBUXshQcsLBzIrS+9li/rjCAlamwVE4bcOrl2ESvJzi0
	 xWKRqkTwad1DOJpqy/x9RfmWBW6SrxTdldNdMmsaz1PwtKcsNrXxbh5+VdLbVNr4Gq2EI
	 rC/J7299v/kQQ3jLMTyQeXOt6FLXQ/BjiTOpVixLMGjqtrsVu0nnSOGKjfrh8eHk53A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fZYcfq9q3Qxr6WGPC4NZEMpKOBOuqEbo9iWsXLvFbvI=;
	b=F7gJAUFcTj8c+1yKJNkXzZPIpxNf3EcqVjF3+96RLjjRzJBqL17ZZKO+3f8LICJK5UN3
	 M+hKXBBB0pwGZpBKs8mZbhWaWxexwcY0vSu1sbebbEAUaKAQdX5jMlRj10mO+DeJ9xT4L
	 IqNMYXLj4Qq9/k54yOIwiZyYc85FxXlJr3qHWj9nl30qsSX0Bfj2bpZcYfcfpk5lgfblj
	 QdyGAnvKPh1IJJcMxVpNxurLQ0q1sK6kN0bISL1ydZ0x7+8enMULiTG7H7YlOI1uVCBNt
	 dKhwJ8rSO6EDZgDp9RrXKlcsGQAROoLtLEOf/eQklOaXNQyOD5prBLDOH0DmJsfC4XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iAnkUJP5;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19339606A325
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 11:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19339606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iAnkUJP5
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1203072a91.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 03:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795953455; x=1796558255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fZYcfq9q3Qxr6WGPC4NZEMpKOBOuqEbo9iWsXLvFbvI=;
        b=iAnkUJP5CWnm4n/x9WviwmjNYwQKBW7CayxFz3NmYwNmvd6Cs57Hspz+llyYWi7e4j
         hK9zzbEk4E7Jj0XHJ6f5tM06eZFH83LgaDqu4pRG/ZdiuMPSg17gQypZeDxtKe1FRDry
         GQVYmkhd1JvjtQR/P9EhD4OL7FLkKxDQxu0Q4dO/z/H+WbvHc6hMiXyglolr9fVwjhK8
         5QfLdu5nXM35oH8e52Wd/ojuZ05ipkq0N/3ssMjR0nSDu8WtlAqfNdSIhuDwMNYCzHK8
         3G+H5BqeNySeQ+uRTmONtPsOyFqZHyvOEc3ISzPEwRfExxuf0JIb7CAcEXx1JKsPrFyt
         pW0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953455; x=1796558255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fZYcfq9q3Qxr6WGPC4NZEMpKOBOuqEbo9iWsXLvFbvI=;
        b=s2onGDfEWCv60C20gM6hRagSOrCidQaIrFXuYMILaudF8OHFO1EWjlU33wPGZcm6U/
         n3Yg5SsjFDvtq+Rexo4mzzXoIK/2/UudEcUx/aq2zoaqR3BQOp1jYNkFBIkNLKARo+Kq
         A7EDhpYwYJq/chO5ORiL+BLxC28dh+T6Mjg+N2DjLZ9iE+F08v1ndHxEv15Zpba4D5oC
         LrjxyN8WTLTD4BnuIJfNbaDWyn6u2hIBAoVb2BTRn1HVNDvuGDyeEHQ2Iye8pQcMjwaC
         tVUsR1HzDBD4zNh0Wlmw2CZ0zeqHDqrF+oUC4hSHcLDTgnPw+UsBZog3vn2IQyfwPY1A
         5pYA==
X-Gm-Message-State: APuU4Z/aaM1PWl0YnsZHlmcox80SHMF1fy67Ad+rC2t9VNPNKjvC/fM1
	Y6yOVX4iEvvZAfyF/YQfa2m0lsHfcQL2UWhigepsb32tEhJg+DBVVDj3r6H4Fg==
X-Gm-Gg: AZFdTZdTlw0q2ekCg6brvaOgRAlh3hq59dZ8LbR7eApS4rRl3utF5jpkXX+Z4lKfJeh
	6Fsfjr7Jtz5hap0XPYRjobCT097TBxwl+wEf2lA16akA8eu2M9H5fGizq7xWBIcxN3o4WfGpM+Y
	/2u09ACyoO1NTKZHcygkJrnZbjlq+LeLgJozXvbMTW8voZ+GrbV6UdHsUDfoshf+cLCSoNFs5/G
	91JjYJK3q9LwDiEXDetjio4bdqMqxFQIzmeEq1ZzZRoUgVl89YkRkYeoRdHSDp6Jg2EMhHAe4hY
	/vKB0T6HegHN1oh2mzX5MbiFOlHZMRTfDwTeKQ42M+mqELe0z24e9uEs9874a8ewYIKteqJP/oK
	XjHORGRrew0d3T7zCUVo3DYmaQwZzl3MaXNuv+iURueeVnZ/GgdYu2kg6LIWfFLUdppBTev5OsP
	y4QvTSdjXOkEaQSHemJDAbpjZkDFLKcC3EGKV6rFZlJoUi9m6+ToORQ8HOTOYd+dVWrB4LPr61y
	CEBjeqtt+W7je3m2kwYvU78DH5l71t8U94yP7vzP7b/QwbV+owYI9ilaGbFkLERI53caF0MR+m4
	2nziTFdJ344GCW5YQ5zEzYqMU2tvOm1FH6cEzDzlt/QYs5lq85sv2H56
X-Received: by 2002:a17:90b:4a48:b0:3b3:c675:d923 with SMTP id 98e67ed59e1d1-3b41c908109mr27672581a91.28.1795953455342;
        Sun, 29 Nov 2026 03:57:35 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:7680:d30::4d0:13])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm49233040a91.13.2026.11.29.03.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:57:35 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v2 3/5] net: dsa: motorcomm: Reject isolated redirect targets
Date: Sun, 29 Nov 2026 19:55:50 +0800
Message-ID: <20261129115556.1669188-4-mmyangfl@gmail.com>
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

Port isolation takes after REDIR judgment, but software delivers such
frames. Either route such rules to the software, or reject offloading.

Fixes: 8eb9e7520b17 ("net: dsa: yt921x: Add ACL support")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/tc.c | 34 ++++++++++++++++++++++++++++++++--
 drivers/net/dsa/motorcomm/tc.h |  6 +++++-
 2 files changed, 37 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
index e3f057ed580f..20edfd53b230 100644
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
@@ -1301,8 +1318,20 @@ yt921x_acl_commit(struct yt921x_priv *priv, unsigned int entid, u8 entsmask)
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
+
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

