Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731579;
	b=XgB7wAFRMSBgiXYyAqh1jTqfTf0Lou5iG1+ijPohwkZz4YGb2NngJyJ0pN2hYdjQjATN
	 HaAnIwz6L7nCr3jhFS6LI6U8ZECzXeR3TO8efttW0tXCvOUHM1rtCEzRFQc2MSUSvk+qt
	 0OoxJBTlvrxYEmQIObrAoGLzKWcM9gAtmhfcOaBvA3oI8L49H1eakNMsKjsX1mALJtYZ4
	 cYHshWWbcaTVQsxuOFA3hzVhcdxKFbVpVqHOnEe0JM+lcR878VSeGICp0DkKs6PzAp/hI
	 yOywVPoOWIlmi6ujYxGhufD24d/wivzyB1wZDBv8t6EAh8UD/s1rlfBA7iFkjo23fgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a6nKyrRdmVkcuE2/NqnWs0yCb2xg3ouPO3sWXmcgVIQ=;
	b=w73YSvauciERoXlndWuoUJPLhzFuP8piJoauTGjyYwG9plue2Kc0zftb8fINkdDEt9ew
	 6/JqpM8STKbMLMKWGbg9U+Eep1yj3d9zAeaAdT4izhYK8J/+mlm/J9n8pq5iHcMInHNUW
	 LE8rmM1VukVz+F+m8zzQZZb8o7l8DEcdxsbHw0XxqWrKmLJmZmq85wT1ol3dAC7Qt6oms
	 +KjSQqh254/xf6ixM19bl7eoK+WG96mcoXff2sSViuRdMpw9R2nFHfRypTV7SMqTTg/WG
	 AUG7hih+b9bXPY0OqGhR2OPBf154H7duELytAQ7ph7E2BcNGE3QZ1i0oZZZZsQhc0UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UvQiA/3m";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FDB606A333
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2FDB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UvQiA/3m
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso1076200b3a.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797731578; x=1798336378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6nKyrRdmVkcuE2/NqnWs0yCb2xg3ouPO3sWXmcgVIQ=;
        b=UvQiA/3mRl8vt/iYHNhWL0bDvnTIo7T0R7us6TZr2BpNLpp1aWCaLKgBwd6xDPWIbT
         77hbXZ/TzmNy+KQ5r0++6DHbg1afGPw7JRzw3FlbjgLMYK21UP1Wi0eIQiHpYMeqJzrW
         zuOwUGHPapT+u63YJe3Rme7JUWnFwxiXBQ0TI+mqmlmPM/tPyG+UEgw+a7q7UCDHWo03
         1w2BkzmzXQrieyor0jlsyjvOOtIHJ8HWNx7Q3PIFp6/WGYjioasprgZFow1oGM1AzQJ1
         PAzYOiBBxWxJ22k1cIEYSOj9R92m9bbWpiLd1OtsAVId0xG+6ii+4qSdmSVP9iBll5EA
         8OAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797731578; x=1798336378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6nKyrRdmVkcuE2/NqnWs0yCb2xg3ouPO3sWXmcgVIQ=;
        b=odzzArGPzUFPF4G5suD8vWSitBWrejepLG3qMB1qitYiOIn/rBQRtLuPWOLVy8+Mx6
         BrtRtAPu4fyzx5lQGLf3hLAguGupTLsh5I72j9NAiavLeaj9ePen6v28BjQfpH/oQpaM
         D1wSBafqEY3k90mfl0ek+ooLVWR3VMO04ahsRxYxHl/lk8f3SoTNzPQrw91RCIrfK8ls
         4LWjetBKh7p60dmdi39r7ZoBNi29XQZ/5ZtNLi4zaemInIDVRp+DSJOCRtbm730C2Hvg
         wtVk6kU9Pet3/5iWT2gLuhf/Ms3aOy4+ZYcWnVhmEr86GJ7xVh9PyXzcmdCtyObfvWer
         ZIjg==
X-Gm-Message-State: AB4q+uE3yPUt7vhJPVWNw9Vd2dATlt1OIE6/zBXHqXK7frCS2PVm7E6C
	G/lrQf0E2ARckjlNlDnXuRNFb4NQwKmkZo95+o36fyQLJVz9juWs7jj5od4gsQ==
X-Gm-Gg: AZFdTZfa4OCn5L8fLI+B4mQJOl1ncuK8nLagioFXJGr34Tam/lrspp1kOSNI6nvfsEu
	J3eaHVruTVHVha4Dhh8efOEI63JDMZhe6MLDbw4L0i3dvBIzOqXrdPw726CxyE6V3QK/heEwFMb
	nlq2FE+SGmnNseCr39s/Y6MYGq9w5VZOZI5Seqxtxk2nCJS7WrD7MPoex48ZmsckXTgh9gUj3yg
	sBamHDhL0BVilJX655Xw/V/Ry5krFZd4uLXW64ZYspOzuglSamTIg2m6N/CyOcl/wte/oAFH/55
	QyAs9wZ8NMTSqjSC9aajEaQbAnltlf4kQJOkxD1fKDIA7hIyUA0h5kFsZlifj8fkS7RQcc73tbb
	pFde189hfEmf5v6EDPzskT6JHli0yD7kwb/JeOl+Mb5nHGFWI5pgkTw9FSJdwq8DSfVwYU/UVNg
	9+ON+mW0TTRrspW+uWkNPr29x9N0LcwfHwhObWSXnTC6nAoZiwiD1UFrDM4cjqVEVvn4WQy4YkY
	JsbPMTLXwYfl2Q++tZItb4hW021Jlcd6xpbiQD5SrbyJPLhQSUybl+yn3UFrtldw9QVuSWzp43k
	E3Zrh/djI0xO97wuLUOMa2pY25aJZ7UVzRFvtvsUBYB1yCjpuQbAY3S0ooCFZ2m91Z4EGInBjUj
	yZS5MLb8CTn3vDqOkXs2Gkd4=
X-Received: by 2002:aa7:8893:0:b0:8b6:5a07:7761 with SMTP id d2e1a72fcca58-8f240bb8ce2mr2615238b3a.38.1797731578157;
        Sat, 19 Dec 2026 17:52:58 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm2187698b3a.38.2026.12.19.17.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:52:57 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v11 1/2] net: dsa: motorcomm: Refactor yt921x_acl_find
Date: Sun, 20 Dec 2026 09:52:44 +0800
Message-ID: <20261220015248.537811-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220015248.537811-1-mmyangfl@gmail.com>
References: <20261220015248.537811-1-mmyangfl@gmail.com>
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

Improve the function for future use. No functional changes on existing
code.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/tc.c | 38 +++++++++++++++++++++++-----------
 1 file changed, 26 insertions(+), 12 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
index e3f057ed580f..db1ef005937d 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -1224,26 +1224,41 @@ static u16 yt921x_acl_activated_ports(const struct yt921x_priv *priv)
 	return mask;
 }
 
-static unsigned int
+static struct yt921x_acl_rule *
 yt921x_acl_find(const struct yt921x_priv *priv, enum tc_setup_type type,
-		unsigned long tag, u16 ports_mask)
+		unsigned long tag, u16 ports_mask, unsigned int *entidp,
+		bool *is_clonep)
 {
+	int shared_cnt = 0;
+
 	for (unsigned int blkid = 0; blkid < YT921X_ACL_BLK_NUM; blkid++) {
 		const struct yt921x_acl_blk *aclblk = priv->acl_blks[blkid];
 
 		if (!aclblk)
 			continue;
 
-		for (unsigned int i = 0; i < YT921X_ACL_ENT_PER_BLK; i++)
-			if (aclblk->rules[i] && aclblk->rules[i]->tag == tag &&
-			    aclblk->rules[i]->type == type &&
+		for (unsigned int i = 0; i < YT921X_ACL_ENT_PER_BLK; i++) {
+			struct yt921x_acl_rule *aclrule = aclblk->rules[i];
+
+			if (!aclrule)
+				continue;
+			if (aclrule->tag != tag || aclrule->type != type)
+				continue;
+			shared_cnt++;
+			if (ports_mask &&
 			    FIELD_GET(YT921X_ACL_KEYb_SPORTS_M,
-				      aclblk->rules[i]->entries[0].key[1]) ==
-			    ports_mask)
-				return YT921X_ACL_ENT_PER_BLK * blkid + i;
+				      aclrule->entries[0].key[1]) != ports_mask)
+				continue;
+
+			if (entidp)
+				*entidp = YT921X_ACL_ENT_PER_BLK * blkid + i;
+			if (is_clonep)
+				*is_clonep = shared_cnt > 1;
+			return aclrule;
+		}
 	}
 
-	return UINT_MAX;
+	return NULL;
 }
 
 static unsigned int
@@ -1381,14 +1396,13 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
 	int res;
 	int ret;
 
-	entid = yt921x_acl_find(priv, type, tag, ports_mask);
-	if (entid == UINT_MAX)
+	aclrule = yt921x_acl_find(priv, type, tag, ports_mask, &entid, NULL);
+	if (!aclrule)
 		return -ENOENT;
 
 	blkid = entid / YT921X_ACL_ENT_PER_BLK;
 	binid = entid % YT921X_ACL_ENT_PER_BLK;
 	aclblk = priv->acl_blks[blkid];
-	aclrule = aclblk->rules[binid];
 
 	aclblk->rules[binid] = NULL;
 	ret = yt921x_acl_commit(priv, entid, aclrule->mask);
-- 
2.53.0

