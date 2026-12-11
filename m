Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020652;
	b=0uEeS/xYSmiBkvzDYh2SDcRogpFwNWfEy26SqSsoffXc2mI9y+WrlT/4pWaR/h6cGTlQ
	 utAgB1Pgm+Z+fkkZaUoO/J9yzZmGivyhDJNg3ISp5gOinFg4NX9RiSi2oGocvY0Gx8aSV
	 H39T1cUdWYfkrv4WVMwG9bYlx5on5TzsGdY16iyV/CzAO4rNl1MPiC91aeYcHJZ9ViedF
	 x5NgDqrIrpQh5+aQ2j6WWgjuM1QdAjEl82IRzuUv6Z6Do0115thAcecUsA99f/5aAbavJ
	 UogPKFIJXPQ242pC7Ord4har+L5nDZQN+v6r69xGbIi3oKgOjmaZQzLu1MmdJk7rr0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mZ9vpi875EUFYwvCDwQ1Zi8pBgjtOW8z08/+5FqN3S0=;
	b=Hhg8i25baImbgdCc41kFdIFtfyblOvSF29RxjOEMGdvVv4vdX3O1bJ3BX2x14V9m/mHX
	 /7p9suHYaRjbE6Flw5wmhLKkBIh1KFrKa7eLmPJbsUcCa+zAXhPsPfERCJhwnRAYxWYhP
	 4oN6wZNnKRwHsB+SpawA7p2Vpfu+4f4G/Pqgu/iZe/SLett7CgDRf//tT5oUtXXm+RGQ5
	 v+UlazzmC7qk4Jd3eXzLNtmvJYrOasT6d0KrgCX+I4j0GVXRe9GXfngTn9wiFcaZDmyb3
	 x3HEH1Mx5nywZdV4TcvPBTUiXx6WzlLjjjMrpm2iblLtSp8bfFQD+mEIhi66nziVD6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QN/Q5+F7";
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A0C606A331
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 20:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A0C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QN/Q5+F7
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b413997581so736125a91.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:24:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020652; x=1797625452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mZ9vpi875EUFYwvCDwQ1Zi8pBgjtOW8z08/+5FqN3S0=;
        b=QN/Q5+F7g7t5D4b+Io8NyEEV9rQ2XThvQtY75KdmdqqTDa/Jo9nuIAS05aUS70bftF
         m/2vA6LbA1UP9tHXckSR5JAS2cFnRy5IGcEXPXld/SeS4s7uE7QM71PfqK9tP+h8xIlm
         8IdA2dV6I3S1t2EqspViLV+2MtCoQyn952QHEGoC51mBYcHq25aAKlbRFvKBjbNp3clj
         MUDcBtQfR61DDwbQdR/+pojTzn0SX5b61A12FiIK/Hab3yRHXlsvQMeRqbnKNd4mhuFh
         FuPMDLYWF2QD37H/KRRNG57QFpAB5+Wr5WyWC4YpSaQV7X9lkkJVFvKpeCVVkkIm84PL
         uq5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020652; x=1797625452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mZ9vpi875EUFYwvCDwQ1Zi8pBgjtOW8z08/+5FqN3S0=;
        b=0vZd2pT6fwZEjKS+5fKAsYcQi1CQ9pKhUSAP11hSzoLJCGgx59mKcutiIlW5eJjS0W
         TUFJUUTqrzjg2/CoYRCD91fe9S4K+DjPNUO8fDTgAbPOtZZVkM0JW+4SAodN0ShZUTFH
         CLfGG7SY2vyFDzDmxhzfxckg8COcksc6zaXy00B4G/3xbbgD4Mcvm0RbFhTCE0f2QBBH
         AV7tbIb6Vrv+4WO3NtDarsa1KOrdsHnPmg8w7EgoiaDHPjO1dvQNGupse3iQy4JHCg5D
         KMGauXCvugyP//3PsKtrf6O6nBD6RLHGSj+ICSUvJWGXulwr0hufS9dDB89fs6/4Nq8M
         Cwpw==
X-Gm-Message-State: AB4q+uHuliN+PGJu0S3QqMY6VS8Ohz5vwU9I8hIWYMMIp+wMBZ+v2iKh
	Zs35jxfeMJQExAEaQcacfh2xmewQA8qLpW5E7wdEhsKgXskP2384lkJOUnLieg==
X-Gm-Gg: AZFdTZcE1CHEgSv0cHvu+V3T+fURPnzIAXcCtKH2j0pr5hvd1BO3me4B8McOSG3Tjir
	EqiP72b86PdE+BSIqCodPOwmcX+eAl/19WUD9eJ9TmhIw1dUODRaVkegOUc5emLkg84tNEMnFMc
	FADgs0rVzW90Ig8pbYx1Fk5JdoTb5MpGSz3u7CegyQ5gawbk1TL10DGfeBzSh7u7LjejGAMTYZu
	o9j9eqT2csT3DRb63IDwTO0SfMZhLU6xKwwTHhefcxdG3wTG4xTaXo384i39mR7yIIpfrSN9ZPl
	YeJrp/UT14MUzFs0M+5jF4ip1rBo2VU9QDePU1dR/DchPquxV0hkkvf4dAhBGbCp2fbQFhgf4hF
	4WbIC2ZAhNxawCqMXVrxIb2b3dFRMl1DPLUCOH7FSE3ybF8vobaMjuPur1zm111m64BXOY7SZJn
	1C+MPxVU9oDQegeJ+0g/pB8WW4NKbCs0RUA6YuZHhdgOqDFm5GudUzE1SSsM4LOGDZ+k6jwcAzQ
	GXjC3zdto9r5UBzI+FMrs2ySAXcMo4Rx2jWCaUn+UmfCv/i7ZoJPxfWdXALBnzFxsgfkNW5o2HF
	CjFRM8G/aZaQk7YWeNuTE6pUhuwHjCVk6siRxeosFNnfMaH09M+ysEf3
X-Received: by 2002:a17:90b:134e:b0:3b4:e3e:647 with SMTP id 98e67ed59e1d1-3b8ba032563mr2917226a91.0.1797020651572;
        Fri, 11 Dec 2026 12:24:11 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf500fccsm5059287a91.12.2026.12.11.12.24.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:24:11 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v8 1/2] net: dsa: motorcomm: Refactor yt921x_acl_find
Date: Sat, 12 Dec 2026 04:23:59 +0800
Message-ID: <20261211202402.1381466-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211202402.1381466-1-mmyangfl@gmail.com>
References: <20261211202402.1381466-1-mmyangfl@gmail.com>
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

Improve the function signature for future use.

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

