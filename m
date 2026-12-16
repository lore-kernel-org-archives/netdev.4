Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456921;
	b=TwRQ4LC+kCP9ryA5mBjwdLEdwpZpwCts8hCc0he0bbv1sVG/zmcTy6NVVYOvjbkKeFnw
	 drH2/jeNIpcYhX4KKYpgCm6KJeUmJt504DYsUVE5CmJyxMs34WNA4kMWEvKrt2dK18XBZ
	 H8vcrG44u4aa5Y6nELkc7bKPys4Bf2cCaSqgGzMHsQsHC/mjArQSiyRwb29Ae0f77IgnH
	 yJfa+a/A0jU5P+o3wT+wblIPTfGN8yG2py5kWGQTjmWH+3m/Druy/VuU0UVbXKxmeVonl
	 DYuQJ1abtjvlhIHGEIDO4r9RA+YbxYZ104EhTPbV2cy41Mde7eY8QqAjAh7vKCXw6pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TWdJnbudVFEXvdzCOE/PtMc0MH/jIVIj6o1FU7vKtZE=;
	b=ubRfmAJcjByqbAz6soQcEsVP6dgP9AtZXELd+EU/V/+uEoMS24b7EXPGHT77bIkhUzpF
	 0hXADBPXkQOrX2mKSqGAWqOFyQuzDYQt3BrpH0RP08Ci54HE1WEg10+QO515wy3id3WEi
	 tq3wsPbVicEHW0M3F1x/hzihBQU56PyIzR6nfPBt/cSNz8B6aMFoScvILhUChMDx4YCDl
	 T2jb6XOdC9w6OyQGGQMX2aptXTM32I5CqCIw+lVuz8XOHpiv9h5gg18+5q4dtepluHrfI
	 JhqsN9ymKhhwYJMAnnSouXwmZfXa677+8ctWTcRIep/hD/cGTS0kW+EV3elk3g+ekIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7Y0D9DV;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A86606A32A
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 21:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A86606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7Y0D9DV
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dfd7870927so31045b3a.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797456919; x=1798061719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWdJnbudVFEXvdzCOE/PtMc0MH/jIVIj6o1FU7vKtZE=;
        b=i7Y0D9DVOcOqaQo4inxUU1XNliJ+xJrzMHrgUiHZ4FrtCFxBjwuIS61e1PMbNhhV3p
         tj13guQbmUnmpAxM8Id1BaJ0Bv9gQbR7W5eUwrJImvhGKE8YC98/61Chy60nUfLkbLJz
         xq607P7SZwsZqFkSzBXgzGzICauIk06309Z62EUkvVUsuY2PH9fbKFG4jTBzcA4FPv9Z
         9qKudJr18KPYNM2DHZfFejziqtayktD3nB0dcLwn5GZZNKZtrvVnwuTVHJ/u5cIs5ebW
         iD/sDiPIeB/nefE+WdH4z3+x6lWaL3cXd7EmoJbztGcuT7l4qom5qnr2mnP+M6RwQ2pV
         7Jcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797456919; x=1798061719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TWdJnbudVFEXvdzCOE/PtMc0MH/jIVIj6o1FU7vKtZE=;
        b=ANdNOZy1v7AR+ofyoX4hkm9x/YAa/VU4HRft8irOUPqkpHFKA0R/phRrtuQ6H+ygZa
         1oMonsJOma45vzsyMB8DuIJuQ+LeUx5uQxkDfj7dqYfc0H398LzUKq0zJRvhVYKWqjRj
         QMeTzcDcV8XSsfb7h709GaafEJiUdFratHYAXm6jT6gaNWL/LlYFtpVLf7/FACqvEf6j
         pfuJvF7vqYg4rFSHufT8XsY5YvMYUp1LQSHaxO8c5Kz/bqd3a8JVS3BroJTr8RXx2b4m
         eDoU4euybqlEJmiIiYFWSh9Uh0L5v/jT4vCEG1ZNz54mZ5OM8rqR+5+IOHBt9Yw4xEln
         /ZuQ==
X-Gm-Message-State: AB4q+uFbuzOmTqkYuLEdgEFfaPgCMbKvi25wuAMqgBy0S5yxHflcVgmV
	wfJgILBu1/67qGZeRcGzmGIqS5GXOmgLjXCdvF/efSI49VaQ9t17lc0pXbq5lg==
X-Gm-Gg: AZFdTZdqmtTcpPLbj5V+qRj1R9NpGR3SYJGFjQRUdG381C/w0KEiN8NM5ZMgqa8dJu9
	KoDimATnjRH9oF/wWRUZ7VAeI9BWIQ2Tmi77K434kTza0/qQfNMl4x+UIcRDwqXPnGy/mRw3O07
	dp4uL/QFfYw/4XuETW0pJglnhAIzya4EW/hgzc9TryxnNbndOkNcE7XVHwjERWUgI5YwqaSoaNY
	nbpsToOIQoCHc2b5vmF7NRDSzNeKFq7UfmWaIxFazClvaDpsJ606EF7BHy5YBmdZJGhvyM+PYj8
	ZUjyXkZztoEmBaamwF/4vul4JCM57Ksd1rcweDbHxDPuTp+WxCSMpH0OdDp9bIhaV1m57wrD+li
	sqttu4+mZpDreiYvIVOvlrVdydm+cCMUt1RHHjmekQBz44a8Q2YEsxojN10xK2zQBfe69XFApgl
	ux/O8j91zXGc+VhyB76QbmKuQlsi2dVxzQv9RxWOLlpLhYlC1hI2F/MrDTyOFKkA/42eMDiQqCP
	2giuFW4YDkF840kHDZIzlQu909LAzBUpi6GMP659igUONGavvTrW1abAUNU7E+pxR2AxAPvSe+R
	PCQgO2cpYAe56GFGNttz/Pkl2/XMq7rupgwCxCaCZm0qLCAVYt7E1j0TUZGd4WrfVDzE35sBQ9A
	t/Q==
X-Received: by 2002:a05:6a00:2995:b0:8ef:2a3a:cfaf with SMTP id d2e1a72fcca58-8f08dc92074mr3392880b3a.44.1797456918967;
        Wed, 16 Dec 2026 13:35:18 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6276299b3a.38.2026.12.16.13.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:35:18 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v10 1/2] net: dsa: motorcomm: Refactor yt921x_acl_find
Date: Thu, 17 Dec 2026 05:35:01 +0800
Message-ID: <20261216213505.3217962-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216213505.3217962-1-mmyangfl@gmail.com>
References: <20261216213505.3217962-1-mmyangfl@gmail.com>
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

