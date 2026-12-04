Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379203;
	b=KUhsJXESbCZVf1d24oP++taGXgxJTdhLPQSayHPorN/9lRe7j+Vq1PPylaVVcI7TG929
	 SV214RqmABLVYB92GXwFeJIFut9YXZvg3bKzaUU0uVyaHw6z+5yfg+s8dgX1BF8YiXG2p
	 MuRDDSvkAkPoYduz0zDSLpzcI3wco2/dqGoisggPYUtFWXvLOdk2V2XIypfM+kwh4D8qu
	 QEjuLSffGIG8BDuwtVP+PDiuGLGACNMM9AqbHa6q/UWygP0VGWFVLalzEOhtEc8Pfd/tc
	 CJ/e3oQuaYywWWZIaK7TXPBPCiDLvPPN1sazLVwe2Xo/BNIXSvGZOv0cpCyLFs1ya7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NCAkW7G8wUUtHbMAMR1k/zDSuOg0ETG98UUhuK3lSUk=;
	b=Sp+aYHDstDMaBpEYMxtFPICLnqeBu7YQxX13V/fqCcn61mp2O859hBYLf3lvAKYryXxz
	 3j10VdKAIedclEEFIGYDORFqoiLWtRGV9GYVm9v9+IWUDMweWI3jE9DbF7CY4hrrBpLMC
	 ObVeP+dKpzkZ8HPkxMbauCQ0A3F+gJqty/O11LBzOF12Njwkz1cGkXO/jj/yEwEi4INY9
	 hVQCoIYleEw6fsr4SWeMcWbK82ewlbL78pgDNppeKPScRncGfkK+aA/knndf7hk+txoLh
	 V2vcVYIrpm4GvCOecJF3WxJJ82onz8IYaEufKEbs6YItC72UEb+Z5EWX2+NS93UduNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYz6i+Rp;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59542606A33B
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 10:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59542606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYz6i+Rp
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so403030a91.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 02:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796379202; x=1796984002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCAkW7G8wUUtHbMAMR1k/zDSuOg0ETG98UUhuK3lSUk=;
        b=hYz6i+RpKqzHI6XQamCHwdfFLs1nTlnktb+pejnG1DvvtPbAd2bSiToJbzSx6if1oD
         RxJLMgewNdEhy8kFKhKiJ2fGwyCy6Ve0GN2zgQqzECouEoAPwr/fhs2rpulNMmSi3qQk
         +ZuKwa5ldWduLZvjXN5RZjUBWoQ47y93n/y2irvVnevCR5Reg9WcWy6m7PPT4PfVXPQU
         PLiVIXEq7Id7YYJ8ok5C2g95djIyYrR+QDEajrFxUP0S+Ig9Ms2K8/MdOoi9f6/lDePs
         mapIj2cqJH+P21Xs0zvDFC0mvIrVEC2Q6KaCYEL6xoxmjVt4eLbpij2GN5/cLSMIZPI3
         Bcfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379202; x=1796984002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCAkW7G8wUUtHbMAMR1k/zDSuOg0ETG98UUhuK3lSUk=;
        b=DPrCsgOsxSIz2AmirmjEL8pcmKMFp6Pskt41YnHQiUU0aQgbMpw1JyNvGWCO/Uc5Ax
         uHOX493Xzn4WJ8RKFochcQjCBvIMZzbOoK4k5/JM7niTIx6hjDqHWBefRDimSZKPP18X
         2be1CRMFGrtBcxVyb1A6Wx2VtllUCFhl2WSWT5wQeMKJQXIiKxh6bC3yWjw4GIGdUboz
         9OMwNwLBUOdU7IqpTPCTWgDXQHYTWjZax41PORtjbZyHq6IkCdE06kgZ6/NcsUuXa7rx
         dj4ldgBkMgQHwvBKan9XuGmz2hBOIZaqwI9L4NMRliTdG1E7da5CJq84lcNVAXli8N4f
         aqcg==
X-Gm-Message-State: APuU4Z8IhksSN4ylotsNVmcsgn5XxZfgsrJ8hBtlqr9L5uMxYTPqV39x
	L3xki4APb7jglRRqpdWfmGuEDlEoJ/tmGWjNHnkpFrG5yN6Srv1jBA4MPJKiCA==
X-Gm-Gg: AZFdTZcfoxAdO6DdiC7kf3hLq9yKAqXqm9BjPoCe5jdvQ6cgMVDsoGOm117qeNwNsZw
	ayFLYReyVIqBIxq7d1xFIcaJJRfGo1AQ3E9mJjr+XPT0mM1J5JZaE5M/AwSWhS2ddHtOEppA60J
	WgsG1PssIJwGZWc1mXaEfOZZWk5kybLyqUilrk2QiOJ08AmImefAVbHyxS3f7hwhsmVMahgRb7M
	h5nyg1b5pUzP54I2+LBDNxsorqp6IxwdiIIKQdIqeOn2JIYI3RJH6T0RkaM2hYZoaQuRjIu5ppR
	cmZtljzFyLGWdimKWxoI0i/d8okbhY23RbMq79Q9cG9RO6fw8maAUskl0UQoBOEjDwdGtI0dXKe
	C/K5fVDn2kMRse0uuEKXQFXCJMLltyOMnxfknrfW6IPxsw8k/AzVXayI3XhO+CzsPGlxiVcu22Z
	YQzOUgcoj2xriXTZ1CYtbAOxW50wriFrFxbYBTjCclMOauro6eW2XRl0T2mgNne7AL9hh8aDOT2
	o5B3YAESqHXOdmYoKyPwmg019c8DLAi4WFXUCt5oJXZBulQ8Z58RiZv56N9pxD2ijKLmCx682DG
	AwZlx+XdoQaWvmX5szEK+A/hirg+WfBlM0wQKtIoQt+aahl6NIWkGQ4+pq5/2oz83tVcR3AXunI
	h
X-Received: by 2002:a17:90b:3909:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b5e063ee26mr1188472a91.24.1796379202546;
        Fri, 04 Dec 2026 02:13:22 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76c0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm3155195a91.14.2026.12.04.02.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:13:22 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v4 4/6] net: dsa: motorcomm: Reject isolated redirect targets
Date: Fri,  4 Dec 2026 18:12:55 +0800
Message-ID: <20261204101300.3680838-5-mmyangfl@gmail.com>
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

Port isolation takes after REDIR judgment, but software delivers such
frames. Either route such rules to the software, or reject offloading.

Fixes: 8eb9e7520b17 ("net: dsa: yt921x: Add ACL support")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c |  9 +++++++++
 drivers/net/dsa/motorcomm/chip.h |  2 ++
 drivers/net/dsa/motorcomm/tc.c   | 33 ++++++++++++++++++++++++++++++--
 drivers/net/dsa/motorcomm/tc.h   |  6 +++++-
 4 files changed, 47 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 567ce8716acd..a71a8dd5dc63 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1412,6 +1412,15 @@ yt921x_isolation_calc_ports(struct yt921x_priv *priv, u16 *ports_maskp,
 	}
 }
 
+u16 yt921x_isolation_calc_port(struct yt921x_priv *priv, int port)
+{
+	u16 isolation_masks[YT921X_PORT_NUM];
+	u16 ports_mask = BIT(port);
+
+	yt921x_isolation_calc_ports(priv, &ports_mask, isolation_masks);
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
index e3f057ed580f..e65baccda99e 100644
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

