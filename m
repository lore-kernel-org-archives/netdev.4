Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155127;
	b=KOOjxE6AA1H+165PSAhOubd89NmBwDDiOi3XpX/rjPYGHhqObTFb8ROHHpju6ApSv+E3
	 8SIldSY3w0FFg5lrwFzH/y3z1C3b54DZymrJd+a+X5LGEySxdcNLX+ZKKFggNu0Kcjbrx
	 7+S9JGofl6T8XUaoo1NtMCFe0R08xKA5jUpgOR7S0DQ3GHO53WLr3AqaGpxHPvYbxOqfv
	 bymHtK1juTredhlxXdBnwPiK/cUCCjmxFjc/DGXEZUL2MeTCs1DnofM6FHKD4q5GcJ3Cb
	 HdbvgUgPG7aZbozjkAGBSKVKlWe6PZPm67xN2hQS6xTnvwDYKhjO5VguOOaGiY5GXxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z1N3ulZEwCD6F4rGuFpMNTC0NSP8k1q1smsFOTUxHGs=;
	b=t4sttFjLVhwzP8/X0PflEXWDkWLJHsUKkkbw99lbKy2ymiwB7+2j45XV6GRBoGFhjfxZ
	 JPU4eeQ+/Liwxc5yHXE9jxnA0eigoST0C2SF9qsyk5QGvguBS5LhK15f/w+uPS2cbyg5E
	 O2GzPC3UI/+j4Qg+yWoosZ2pzUC2ugTb4FwofTJHMViXYHlki80uZnK9FboAH+pdPa3rg
	 kk9HEQh69CDjsPrOZMJr9JEM5fJyzzQNGrZXemsivpDpMkMKjko2eWwJEKyRUFetzB49a
	 CBbUqWYFpcl+UaeLX73a0YmGGPFAwkO3DrDI0DYhM0EU1RfbyROP5GSJOQNukZy8v7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rf8rzQVT;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9FE606A32C
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 09:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B9FE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rf8rzQVT
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso1336474a91.2
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797155127; x=1797759927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z1N3ulZEwCD6F4rGuFpMNTC0NSP8k1q1smsFOTUxHGs=;
        b=Rf8rzQVT1zAbrMa5vTEyWRFcjT5VICCkVMmIrQWYgEZ/Xx0jsoQohg7JSkOepyBjsl
         +c7joC8xe5qQTEqpR5xTqZGQojscZqd5uvKEwTQNHnmOJSG0l703mRB6wUozq+VWYHnF
         e5RuBYuz9rvuC1yL1o08aU4VbFrEvO04fb/xNvDl60Y66a/MZDQ6zdsTqqn1JDo3FmBP
         53pYwSTfVG2MgfOivVJ2YgL32fvRFng9L4q81D/1B9nWBJPl2CUGrn7+HApD8O+1vMvR
         EyAqa5ofiDrFiO3Tg7SgBH+2/lc0buEOpokDOX3c/vwVAas956EJ/aBsmQGUU/BVA3W9
         G0OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155127; x=1797759927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z1N3ulZEwCD6F4rGuFpMNTC0NSP8k1q1smsFOTUxHGs=;
        b=uLsjX8zZZhRmSykgLAmEK52ZFYd0k3lq8lBa6FuXhD4sto86VECYCV8AwKm6joztl5
         zInFdovbOjUdTH8WHCaOKEKN+OuWyqyRWy84mSVSc7xSe3DfVpjABxlMB3Zdt5nKmen0
         Dkl7ZQgbBu9xaiVW5s+E9f4X+oXgEg2OKq4j/8zwu4LaMR1mlFa+b5EXnTo7IbCzW53J
         dEsvzFSyCn5N2zGHbyqx1Pgz8009+MmB7AnHXrH+aQ49nKet6PK2jmPZTjYGt2V4tP5q
         8beNDrFvcGuakjyWZ7tFZqlyiBHCjY9UBepI3P1Fbrgw1aS03RGt+zPXMKzqX8qbgXAM
         /ZLg==
X-Gm-Message-State: AB4q+uGbyq3fT8GpyVMHJg0ewRFaDEL3ELJBfWsiUh1m5nEGHSxKwABt
	pT995rcOwlMWTzunlD7y5vSzLas7zk0dw1/hn5Pn7ihUBWDOhTsiucbkBrJPJA==
X-Gm-Gg: AZFdTZfjddYYpCO3JkyUBojNujJeQwYqKGoq1ziD+0z0XBUy8zDQs1RAoVMZ9If6OyV
	9o1UqC9XLRXWbIDo1J0a2Vkpdi2dzU8yQwPjQldpM2Hvwy3fd4Oem1j/LInDUTreKktPhF/cCMB
	ZYmORntI+UWIiV2wWDZye2dzshRyu4NAQcQCHg2JvLRtrAMetFjWtguLdlw7zKKA1XU/zBVP+Fl
	N/dZpCBEqbj4FdTwU/IfTuUGSdy+kG67+/Pju3K25i8gHz5t51piPU2gpbDBxtdsaYHqTenKikr
	BMg/QH6OspJAakmtCXGEbLNbRsTIrZLoInemYhCOWh9SnekhfdZrHaJXMRWcgdmEN/unBwic/+W
	fyNl3yBUvbWPes0aLCxgwAxqiAkRnAgE8FMKCHElYEY2XQHoWOUK9zv6bfszAhjNNNtvvJR4oCi
	dckMNJurTQc+DWPzD5c03dTqrTo0azVYgIJvrncsJLI9l+7B+WyFQLciIRcUJfOqa7zOmv29Cwi
	/Nl0wspfEQykWJka45lgFSP5R99VIzM73CWU0euOJZq+5v/8jLejaWw3F8dP1J6LYXZv2Hv/oe9
	YWLIhksW3MCaMyF4a6qlDTUEGPsRjIQSWIX0VE3/RLs1BA8xuskuWmjj
X-Received: by 2002:a17:90b:3f0d:b0:3b8:b73b:732d with SMTP id 98e67ed59e1d1-3b8ea0274admr2325731a91.55.1797155126592;
        Sun, 13 Dec 2026 01:45:26 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm11482150a91.6.2026.12.13.01.45.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:45:26 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v8 5/6] net: dsa: motorcomm: Reject isolated redirect targets
Date: Sun, 13 Dec 2026 17:44:38 +0800
Message-ID: <20261213094446.1963274-6-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213094446.1963274-1-mmyangfl@gmail.com>
References: <20261213094446.1963274-1-mmyangfl@gmail.com>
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
index ccd364f4f883..cbfdf57fd768 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1431,6 +1431,15 @@ yt921x_isolation_calc(struct yt921x_priv *priv, u16 *ports_maskp,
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

