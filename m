Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117472;
	b=fHS/EilmwR+NX0pcK608sMF5YVu/xu1abYMZRgntLMPThcT0N94FTJAco2miDNb5sAF2
	 YRtu/eJTSUARVgYcFSt804HoG85aJtE5M9J4nGwANHZ1lDcpArA7fDCwU+C/HBsCKr7w+
	 kdQznznMoMcJB/2wd44g87to773wTsnlalt5RIZ9MtNgRys4mc2RQBt4Zry8PgCRi3/Bm
	 4LMpiY61JFzlB+14T7B3S30cgZt6eybNw3JvNSah80tvV7cNwdBZhconNIY3s5IBMvx3Q
	 +L4FBEGI/i26V078S+mxPfiX5X89I7w07r8H6EtSjWbH0QMp2h6LSOAO9YutFJWgh5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TWdJnbudVFEXvdzCOE/PtMc0MH/jIVIj6o1FU7vKtZE=;
	b=aENsLZ9O0KOmFxrM5v/pmf/Cpd+AqJMbQy0rF3OsOrDzlkj+qMU57ZmHaWMBM+Mdz773
	 Zd0QHQi5BUo2HMfln1SChlVYcR3ySHs0nxhXx5sP77aw5uV0JatYG5pd51JsEOMLbYgGg
	 0YbBsA3Y3f6FjS7VhnzGeOjAMoUsA3SYtnt+kkRGTXVB7Vv2wkFyJI+aaQwJJ16jl5dFD
	 6bs+AzyAvVcnErLeg6C1gTxyz/E782Pi7NppNYA7FLeBWxjeQEzqoqR9Ur9F2Lbj9IR/F
	 RHYNAteMvOQai0pNzLmOXssgBuARWHvu0NXdF/RzpN9Mwtew5U6IoUTjd/QDti48aqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGduDGxA;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5E4606A32C
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 23:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5E4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGduDGxA
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so209258b3a.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797117472; x=1797722272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWdJnbudVFEXvdzCOE/PtMc0MH/jIVIj6o1FU7vKtZE=;
        b=RGduDGxAgwDnJh4+o9GKbONpfKZyxphI7dI2V4ZsT0epptuiRvIiw0qZrI1VmeFdWg
         bCyIx5RNSms96ccEAgo0SK/2drMCUGUVhMjXQmEHM9pFFSlJ99IUMxsZZoPieBbAArwT
         Xyts6sVLuLqmCdu1Z3uyZs6wzMXr792mmapM9ffa7YWf/fyXwiDIzMjS9lGpOTh0aw6u
         XGgHHOORIvjo8YqrFNXAwWZNyEqTH/pEAzXD7+eF44s+eGQQNbomwgC/CiTNS8/tnE8h
         x0BD1MdnjzoYMpvOu2/cKEex76F5Y4TFLT/oh870oOufRlaDjOrFYaRHJqbk050cymNI
         YldA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117472; x=1797722272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TWdJnbudVFEXvdzCOE/PtMc0MH/jIVIj6o1FU7vKtZE=;
        b=YBJZE9t5F5Lzq5v+EPIuL8taT5s24LlTnnF93y/OmQp1RJ90MuR2k5yZSVfiQbwG7s
         5rHrK5gcb8XpQAyzTJJcxwVZ2FlKznRU7YyKYoB4ej4vu6dFTOpLDNxBtvemuFO0K/NF
         OWQEi4knWuWivWRNNKBaWWZFOzt+/5GdxO5j0K30tNjgUksPwWWfjj9ziQx090D4oeCt
         0gy7+guUUegj9qEMDzQixwRuO2dROijL48GFQQQx14B+Yeend2fCN6yQB3x0OOgik3pL
         BSm3llEvMf6vpVJ2Q2nVEO4dd+N7SVRyl8NtKjSE9LSVJzBW5PT9n/KMIBe8orzgix6t
         vGRg==
X-Gm-Message-State: AB4q+uGFRgbpsDw8TN+LeY58xowe60Jgyl/kkkeTx+ZI3BhLEtcM6EC8
	eFglxc+39vMuykLgy+za4lA9qhuN4raRO1SWJtg3HxBuBmi7MrV/nMk8Ae7ybA==
X-Gm-Gg: AZFdTZcoobeqlKTtsyGg39tT3PwY82yXtVFyMR91UqBCG+2oCAQvxLL67WJ9u+XXtcC
	dOe39X1spSHWj51IlMwKQ8hMw3f6LecTDpjdbEfdhqnrUW8h1PG9e5XhK1WlYRsPXSywsJiEuTE
	LtEsLqLvHKAOGAln9DmxCXSKg9n0e3GZ36QBI/Qo7n44yHuQDz8aLYB3T/RY5AEHO0xBXdnrhrt
	Tlxq0z7uiOse74raOWmjUqbh+ddzS7WHv/ocSbUKe89wA5Dk+f4B58FvlC3SeDI1bGVf84siiwM
	p1W454EkUI0XNQ5ScWvGhr6yaVaG0o/H0G9On7y3vIUVU8aKuJ2uZd73jV0OGQsW7BxhmruOE5I
	E3s90/+R7ZUrxpvhKsIr9Z/9PztwrYk6VRB04QPVrqQA2ZjSuGQX59eoGxiVangGWyQ4wBD2X34
	IMbjk3VxhvwuZYPNGobFfsme4w+KL2S6XdZgNc2sqgImYUvooWKgCm3IHOCbUB5rJVl7ttbucrQ
	vJdFGfDtz7gkBFgJXcYMc35rGwrhnhB03pCo5H+6dUjS3GcqJl99P1mgVh4ilILvGZmDZqzNR7O
	iETI5op7iVzJBw2VVH8Guv+bK0P9xXStw2VCJ+yPa84BGqHEFjxyZifSCqqejWSBpvc9X0fYkKI
	CIA==
X-Received: by 2002:a17:90b:448e:b0:3b4:fd89:5f57 with SMTP id 98e67ed59e1d1-3b8e9fecf56mr1382867a91.35.1797117471660;
        Sat, 12 Dec 2026 15:17:51 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm9833385a91.0.2026.12.12.15.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:51 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v9 1/2] net: dsa: motorcomm: Refactor yt921x_acl_find
Date: Sun, 13 Dec 2026 07:17:37 +0800
Message-ID: <20261212231742.1908001-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212231742.1908001-1-mmyangfl@gmail.com>
References: <20261212231742.1908001-1-mmyangfl@gmail.com>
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
 drivers/net/dsa/motorcomm/tc.c | 31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
index e3f057ed580f..d3c24679d86a 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -1224,9 +1224,9 @@ static u16 yt921x_acl_activated_ports(const struct yt921x_priv *priv)
 	return mask;
 }
 
-static unsigned int
+static struct yt921x_acl_rule *
 yt921x_acl_find(const struct yt921x_priv *priv, enum tc_setup_type type,
-		unsigned long tag, u16 ports_mask)
+		unsigned long tag, u16 ports_mask, unsigned int *entidp)
 {
 	for (unsigned int blkid = 0; blkid < YT921X_ACL_BLK_NUM; blkid++) {
 		const struct yt921x_acl_blk *aclblk = priv->acl_blks[blkid];
@@ -1234,16 +1234,26 @@ yt921x_acl_find(const struct yt921x_priv *priv, enum tc_setup_type type,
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
+			if (ports_mask &&
 			    FIELD_GET(YT921X_ACL_KEYb_SPORTS_M,
-				      aclblk->rules[i]->entries[0].key[1]) ==
+				      aclrule->entries[0].key[1]) !=
 			    ports_mask)
-				return YT921X_ACL_ENT_PER_BLK * blkid + i;
+				continue;
+
+			if (entidp)
+				*entidp = YT921X_ACL_ENT_PER_BLK * blkid + i;
+			return aclrule;
+		}
 	}
 
-	return UINT_MAX;
+	return NULL;
 }
 
 static unsigned int
@@ -1381,14 +1391,13 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
 	int res;
 	int ret;
 
-	entid = yt921x_acl_find(priv, type, tag, ports_mask);
-	if (entid == UINT_MAX)
+	aclrule = yt921x_acl_find(priv, type, tag, ports_mask, &entid);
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

