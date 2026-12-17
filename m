Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530983;
	b=Ln3TcSBgBnb2mVsbakdiJyXK67zHPIeRQdvkDkZgc8KcNux9kYkeDw5I3QJHDOYq+7J6
	 JQn3kwU+imDbCV5nN2mJeNCguVtz5WJEs+9TGPNrQw42VmTIKXar64PfQet6IRE4CdnH4
	 GKZJyQfUZ95Uelr6nRXVqk2e3g8ES8LXfCn7OYJSqyaxDAuze0ayAqPoZE7QrDZuE+KAk
	 aMe2QIj3mbTdXjY8GfYXXsmytYu8T9PC4zDYufQQC2uXXU6rc5Ih9D2iPtdqFWgo/uT0v
	 Efxt2/SmM3hMisXCZb5RHOmKUzDZWlpXYZWiVwDhE3As7IyFzYyFCQpkgZ/mYVfIWUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DaWHz+7clWfTanZY0pKvNt4uTxrET7/yW/L7Py2pWeA=;
	b=SDXFMBzhREMNO1jk/5sb/orWtum2I8GnOodGW05AGx34wyTKNwhC8u5CgSnmthukhlag
	 PXROwC/jBQds4fH7bjraGijcE0M3/1HW6IiaN5J8I3sw3jLqUGvhpy3PcZdjtx+2lMtrf
	 BM0NrikRAPsrTw+WiF+OBlOv4wQOFIoY2yn6/Hf7Y3xNn/+1Oua4g5fn4nHzjqcIPeaEN
	 5iA4DebcgvQS7t7JKH/qmfFbSgy8yhVxK7ZPVlw6B5BmRBW3a8Ap2JfgURjw3cLAYVZW1
	 fjESnIAVBQXKd2D509Po6uEdDHNM8v1P8x8IVI5sjPklCFBCTuXZL/n6sEKpZY2SmIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tSz3Rsnk;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513D2606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 513D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tSz3Rsnk
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b95ca1837dso436880a91.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530983; x=1798135783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DaWHz+7clWfTanZY0pKvNt4uTxrET7/yW/L7Py2pWeA=;
        b=tSz3RsnkM5KL9cOkpwsR2ox95Z4ibsuu6LFbQ7AQmZIxbRyimIBpSAXtrsBgwaGptx
         rFnoBXhVQxu7H60gBMTVBUOjDQA/j91ogO/DjdI1eErbWtF0Cggq1dGvc2kisN2ey/rv
         x/OhvxLqWQPUBwiD3Xbks5jwjl67LUnORXUy1fYRNn0TS9IQGjss0bUyHj9cqZ9MxiOD
         ld/lGM1+vaqWjgXmjq6u1FeEIb5B9QrQtaQ2ei0Q1KDPwhBUuCqZZ9NAGySSZRNJOBz2
         VX/A+iiljmjZqV7YdlpzAaJAPXr6lo01aYsveouLIfD9m1ckyJqHYnOasSKxnIZMApbv
         4g+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530983; x=1798135783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DaWHz+7clWfTanZY0pKvNt4uTxrET7/yW/L7Py2pWeA=;
        b=KqUP0IDga1AWOksu6maE+5yoC7BXSRq6SN7fNZHWdWzcoImKkHNyDAGmdrUsofug7l
         hrL9iCwNNH/FGxjAqSQDhH/fx3Jf5MR/5EayFt3KqGgDgjla3XjNjCK6PSHKgYBT06c5
         kA0jLSt3ELqzvWMVmkwy82GnNmciGsJqeUHKX+7GechO95QsksyOqDKie+0ICYT5ZI/N
         mJpojzX5NIBugL2RtMkXGPDpvrOEtCTx+qbJx6weJE/ldOP3Me/+WEr9BsyrUcBuTww+
         y1Bx1oiVHqnPFdN+E2D4TqfEYEWRkKqoWv8+gzJo+Gj1h1FUXZI6HDMIy4eTRvBFXGjq
         0zsQ==
X-Gm-Message-State: AB4q+uE4URHBQbpXrQL7PlUBpyG8dgmAE6tkMLtfyBD/pQOPNoOkkZoK
	u4vhEsuFDUXan9SjkVAPGC0PWAC4WGS3oo6m59M60iqpE99Na0GCDEdMI6vLDg==
X-Gm-Gg: AZFdTZdz2uk1w7bVYjdzaHtM+5sSan9VI+OSptGEM+81hzd0WN3DGP+kW49zivEdT+E
	93u0V+5mrcd2KphNhFUs+gWbh28/MZw3WwqOZwKUJtXp5GrgDczKP38pZyT1ZDuNPeZSAAdO1f0
	LPIS1HlbAfK0HtBEb86t1klzXO4dedRlLnoaOf9hT7p5wwLqwjFguFRLMYIZIrXeY0NwLeqU6oc
	SAAo8dsqidWa+DyJGnnCmhaniUnS2LtU2lURmFy0DV0pnYPGdrxrovXKyx8NsZbqdBsS7v/aygl
	f4p4WOyMbFYHdzlTEhn0yJDGKP7XAlQ1DVlCxTmZ1o82TlkAtEsckXuJ7CDUUHkCXNk5sPb0UjF
	+sRQgnY2pXl3VY8y0hrC7GIedIlWN9u0jWCSZFiKTM97xJGWFhyCGJgb7twWXolhXEeEIN1zxvM
	0MPafzbRS9alYTM1LhQ870PaY9DLFDE91w4N8Qiq3LI0uL+iMzkFnPgk24k+JPpLE2w5e0M62s4
	qnyj8IVu0eVj/eY2uOTk8raLT0svqmRGVTKGuyEokpG9RCSpSn7c3zbcMr2z/GiV+oLFd7bfGYA
	w0OnX4iDMCIk7TWD38ubsL0uGWMdnbxwM+4xjbXaljUdJJpIUSPMakbKZE6yeI0KBAnO9Q3+/Oo
	y8A==
X-Received: by 2002:a17:90b:4490:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b9701cd593mr1962940a91.8.1797530982368;
        Thu, 17 Dec 2026 10:09:42 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm16872041a91.0.2026.12.17.10.09.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:09:42 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v9 5/6] net: dsa: motorcomm: Reject isolated redirect targets
Date: Fri, 18 Dec 2026 02:09:12 +0800
Message-ID: <20261217180916.3472398-6-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217180916.3472398-1-mmyangfl@gmail.com>
References: <20261217180916.3472398-1-mmyangfl@gmail.com>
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
 drivers/net/dsa/motorcomm/chip.c |  9 ++++++++
 drivers/net/dsa/motorcomm/chip.h |  2 ++
 drivers/net/dsa/motorcomm/tc.c   | 38 ++++++++++++++++++++++++++++++--
 drivers/net/dsa/motorcomm/tc.h   |  6 ++++-
 4 files changed, 52 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 1d592137fd34..ad65c877c39d 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1434,6 +1434,15 @@ yt921x_isolation_calc(struct yt921x_priv *priv, u16 *ports_maskp,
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
index e3f057ed580f..90fc5c513f81 100644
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
@@ -1072,6 +1074,25 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 				goto fallback;
 			}
 
+			/* Port isolation takes after REDIR judgment, but
+			 * software delivers such frames.
+			 */
+			if (yt921x_isolation_calc_port(priv, port) &
+			    BIT(to_dp->index)) {
+				if (cls->common.skip_sw) {
+					struct dsa_port *dp = dsa_to_port(&priv->ds, port);
+
+					if (to_dp->index == port)
+						reason = "Redirect to self, which is not hairpinning";
+					else if (dp->lag && dp->lag == to_dp->lag)
+						reason = "Redirect to LAG member, not hairpinning";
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
@@ -1135,6 +1156,7 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 				     ~YT921X_ACL_ACTc_FWD_M;
 			action[2] |= YT921X_ACL_ACTc_FWD_EN |
 				     YT921X_ACL_ACTc_FWD_TRAP;
+			ruleext->r.sw_assisting = false;
 			terminal = true;
 			break;
 		}
@@ -1301,8 +1323,19 @@ yt921x_acl_commit(struct yt921x_priv *priv, unsigned int entid, u8 entsmask)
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
 
@@ -1502,6 +1535,7 @@ yt921x_acl_add(struct yt921x_priv *priv,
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

