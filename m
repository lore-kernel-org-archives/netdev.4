Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795953464;
	b=aNkMsgR7zzJdCcz+PcRq8N/Vav792ApRhRs/tpg0qEWHxzgvyxJWIgByeApb/S7qFq7s
	 L6C9luh/nh0RXH/iVqtDsY3HaOoyVeMmDcacO7S2+7+rce6+Zk6t1ED7spNeYkPrZDtuo
	 0nCeaWXqqWfd13/WRlf4R0ju7dfsD2347sJ2lu4W8IPbm4zHum3+2St5dWj8yTKNKYWnw
	 K3DnCZuF3ZCeM/xxQGAnIfzBQrNGsffavr81pp6PSwURmfEEAPLfloNyys5LFaoRMzhPJ
	 f1a3+S2Iv2i/WiqGo5EaxSaCCBL/ocxzTMoMBjlDl/maCA0KiUU6we6iRBlBQXUwtYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GwAVyx5vhvlBFukIkBGnVx0xS+QUdPzDiqfehUuPr8Q=;
	b=FFD6uQXoPW+yTKi7ihf8eJHbP7zhL1PuNzev2GgX+0Gce+SjG4qj7Zgt/P+UIeufKpvj
	 Lv2twD5NPsqtVVu6hI4ROOlO6DfRvoeNlfmiFFLzlGA9s+aqpEkwI7HRPr4rC6oSiG8Vp
	 +WoWcj/bC+NgafsOpj1fAJclYIWFB/aIg3OwBLDKSbuCFjes1ouzCGr3iIthCgRp2Q7CZ
	 jU/EDUf2V8KA6dhLxsRWScLXou6qLdHjsiwWfiWSYWc292clSE+ZWmm0rJINaEsE+ZaMP
	 OMAYUWo/rwuZWeeoSCZJwUHH9FxD9YOratgl6dhPlphnaa+4FkrzAihzbg7Jz0CDnKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1uejea2;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB52B606A333
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 11:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB52B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1uejea2
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b439e37813so4892913a91.3
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 03:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795953460; x=1796558260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GwAVyx5vhvlBFukIkBGnVx0xS+QUdPzDiqfehUuPr8Q=;
        b=Q1uejea2lwgiP8nCPUrzBbhaiegACgLFe0hBWdO/GB+gRFnv8DxzvWR9UX004EtM/7
         BhJ5Uhr3LrwEp5QGQYiv81paGa4M2v12ag2uJU1blhq0CwmbeJPFWtw8aqiwmc7Zn8UM
         o9V3ZdcHqAUp68bvpSUXEnPVOslBYb0HsaB5hzMQHhwKXfle9Jh34uZol5znE1ZvAhwk
         lbbd0HnC/VFahNeRAtirxRgHpD5iMOO4U9oEMIN2glgY1+saB4bz07rXqJEPRCo/4Hce
         5F37pb+pJULq5BTQhKuKXKSBZeEHbjsSOf1jcXLoU8WpKuhOnZKNmUqOBLLULm1fo6vh
         EaqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953460; x=1796558260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GwAVyx5vhvlBFukIkBGnVx0xS+QUdPzDiqfehUuPr8Q=;
        b=iyfts2/c+qncnqhHpgXFTCtUD8UvSSAnUaaPHxEpLMvHvgnH21doMre3BzVdOlshC4
         TDDh/Q4QR40XDtR1q+26Ig4/0+e9Tkz6vPPO6IlrKds8kN970FGs7lp8zg5yUbpZJYE0
         /IzmtEY+zDKd4vqeKZMCsxSXkcS+nZwSY3olS0B0zjznrxLsjJHNE4LWZme6BHGq+Jm5
         lwJ51BQxoUEeooh8BSPTe+KPftw4QhAb666HV9Tv8+XkGrY7h1b9Rp4frJt0/uv4M/A5
         W75n2yDTm7zCrEaeBMQRedpuJ9DoCQMGQZWyQmnEJavbD/yqY6agrRyAm/Cce9MibDwT
         XdAw==
X-Gm-Message-State: APuU4Z9EdMEYlUd8CWRTE0o60w2d8B4WHWDVoD4+eEUQGZ3D2xTMpSgZ
	am9dEE0fp8L99FcRZGToHVDxB9qcPthL7smBcWwjroBD3GYNKUbesprtBGuvFA==
X-Gm-Gg: AZFdTZduMGk8taPU6bBQ0uRBgesR5LwdnfHJ4fS5t/2LgzToOQu54FV5cTIm+cv1Up8
	cHjyVhAnHBw+TSOAyx9ZbMAViM/LMwm5umX9ymRB4ZhobePiludGD5iFm8p53s7Mrax9hq97CUS
	ZvGEAzAWgkY/zYVttPXG+IsY2E1Zurwnhq4y04vGJBAOsiHyCFIu1RVPmW5HuLUNOQSJFErRIKJ
	i7DoxxU9TXyE59WA961la1SfBhce8afLVpfhun0P3EqwhZ8ce0Ef0gwxOZ21i2xIkrOpZ1Gv/LZ
	b7QhVb2m75iKLA5JFYNEGGWqQ/juBsFdeNpBLrPrRb6blKxArJOEPiWZPxyyd0SOrFKbyeTEYaX
	XLeUV5/XmI/OHMr++FkJwMPjZszjIIB2ZdubbXbo1bCQWXqblzBmYfbhAMbyAgflqcRvmBbZNwT
	vxTJPmd4P3HN5aRdGWfks2jlWMxFkfggmm6hcIciQivsNj5/3vSgA5jjwz+F4Zow7MXyMk9qzcY
	3gZijthRNq8CL2dP7KyGMjsjGHlcVTO8xjgm30FQZcaTI1xm1BJ6U/44vqUXByyV1R5JjEYupd2
	pCKjpwvh9mWRszgzvPh/sjpNQd2BbrDCcyeW1pkieydbsOfGrgQDM4tN31/wQh4VfJIAFqSHVd7
	A
X-Received: by 2002:a17:90b:4b:b0:3b4:1265:740b with SMTP id 98e67ed59e1d1-3b41c9cf6efmr26381221a91.28.1795953460101;
        Sun, 29 Nov 2026 03:57:40 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:7680:d30::4d0:13])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm49233040a91.13.2026.11.29.03.57.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:57:39 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v2 4/5] net: dsa: motorcomm: Recompute redirect rules on bridge changes
Date: Sun, 29 Nov 2026 19:55:51 +0800
Message-ID: <20261129115556.1669188-5-mmyangfl@gmail.com>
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
 drivers/net/dsa/motorcomm/chip.c | 34 ++++++++++++++++++++++
 drivers/net/dsa/motorcomm/tc.c   | 50 ++++++++++++++++++++++++++++++++
 drivers/net/dsa/motorcomm/tc.h   |  2 ++
 3 files changed, 86 insertions(+)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index bd89823aac55..7282bc0693eb 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1401,6 +1401,7 @@ static int
 yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 		    struct switchdev_brport_flags flags)
 {
+	struct device *dev = yt921x_priv_to_device(priv);
 	struct yt921x_port *pp = &priv->ports[port];
 	bool do_flush;
 	u32 mask;
@@ -1446,6 +1447,14 @@ yt921x_bridge_flags(struct yt921x_priv *priv, int port,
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
@@ -1492,7 +1501,19 @@ yt921x_dsa_port_bridge_leave(struct dsa_switch *ds, int port,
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
@@ -1506,6 +1527,7 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
 			    struct netlink_ext_ack *extack)
 {
 	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	struct device *dev = yt921x_priv_to_device(priv);
 	struct yt921x_port *pp = &priv->ports[port];
 	struct net_device *brport_dev;
 	struct dsa_port *dp;
@@ -1522,9 +1544,21 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
 	brport_dev = dsa_port_to_bridge_port(dp);
 
 	mutex_lock(&priv->reg_lock);
+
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
index 20edfd53b230..146db2a37c26 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -1394,6 +1394,56 @@ yt921x_acl_commit(struct yt921x_priv *priv, unsigned int entid, u8 entsmask)
 	return 0;
 }
 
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
+			u32 *action;
+			u32 dsts;
+			int src;
+
+			aclrule = aclblk->rules[i];
+			if (!aclrule || !aclrule->sw_assisted)
+				continue;
+
+			action = aclrule->action;
+			if (!(action[2] & YT921X_ACL_ACTc_FWD_EN) ||
+			    (action[2] & YT921X_ACL_ACTc_FWD_M) !=
+			    YT921X_ACL_ACTc_FWD_REDIR)
+				continue;
+
+			src = ffs(aclrule->entries[0].key[1] &
+				  YT921X_ACL_KEYb_SPORTS_M) - 1;
+			dsts = FIELD_GET(YT921X_ACL_ACTc_FWD_REDIR_DPORTS_M,
+					 action[2]);
+			if (src != port && !(dsts & BIT(port)))
+				continue;
+
+			aclrule->sw_assisting =
+				!!(dsts & priv->ports[src].isolation_mask);
+			entid = YT921X_ACL_ENT_PER_BLK * blkid + i;
+			res = yt921x_acl_commit(priv, entid, aclrule->mask);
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

