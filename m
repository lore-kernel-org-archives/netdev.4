Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953748;
	b=XUtidRr89K3AJQydKvpeeApef6J+LT3WBWv5X1APcSYAGryp813tfYt6CZZkNMF0MMh6
	 raTqUCsW4dcxSxORBVJ0u09ieByAb9bYRWEIXc0QLXBCXoFIfAqDTRMVKPLYj+lJ/2d7j
	 m4/f0gZ0s6qfqqMZ50SKepRGAbgBnSnhDQ/Nv4byUpE8UzoBl8LHcR0M6Pux/hTeh/j6P
	 SjPWXXvc78X2ImytFVvd/zhBnJYf72550S2NzQG8qUz4VtyJdDe1Nt/9CEEL4Eabo5M29
	 Mj9NBtB4dFCqewgVLJUOzltIxWJtFJUZFRkpd6hx6rbKgdIvaKtl3S/SYd5PCZ8OH3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uisGa/0u2oS7CiyDdj+WfgJSWTCViSqKrWNnlOis3R8=;
	b=kmG6y9LTB61ULVZDt4dMp9hzYnvRh8CRhMie4gm6ApaYK701dTcpk9aWy+puCNOx2BbF
	 lb2H6561GiBwzOgA74kDVMrw3GmgCGoWTto4Ujk60dNWVk5mqxaCY5eoQiATgP9rWW/Si
	 B1lXQjA84nfgBi3rQ2h9sY/1zB0elABEkFsVKxWD2JK0m2y4G0maaEAcAd2rA2SiBzHy+
	 YII8940xRTsS8FVZKr/1tv5Eg4/SPWdjlAOBBDcpd/sRo6Vc9pE1vIGhPjtmN8E1xaReP
	 RG4wrYIG4L56amgxtrPk6tOinlVkBVu4u7mXVnaixOOZYO+vRQmQSZOgzsMufPM6vPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlJae680;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58080606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58080606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlJae680
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d60183f9so897727c88.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953746; x=1797558546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uisGa/0u2oS7CiyDdj+WfgJSWTCViSqKrWNnlOis3R8=;
        b=zlJae680vK0Gc2rzJyfqVMmtFaxs+aGXI2F9eIrMhcTFIBKhqCuqMzETFHaSXXj/fY
         n5aDiiwzvF18HMqEKOkAt2DZxRDvM+nVxoObiFCAy+vLkQTnD/3nDv+WO0C29RXy8Kgl
         Hy2GKUPhbcXfRczYT1LQvoFqsHphz86GWpwyGkue4RqhTwQC6PPlkzJuJ+N+QBgQnVmA
         CDIw4UstRF6Lfot7JGenprdbqdYtTlEzrMvCOvRJH8LhcA5Eo6mgO5Lq1ec8sjs3MTai
         bZZOP4a6QL2UhijMkcGt0UxEDesUuQ7+Hi42A7pu96tv817dZJQh9R1O5vF8MpbjI/yX
         JbtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953746; x=1797558546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uisGa/0u2oS7CiyDdj+WfgJSWTCViSqKrWNnlOis3R8=;
        b=chtaJpjwjU1K0TkZFakvbULikhQuOb+Xi2nFf3/RDpOYDh9IeT96lBmX8fD17bIm1W
         3UNac2Ug0pEma/XiyzKHDldznGDSnzyyMX0qNFZEsxiA39x/XFxIkwx/ro07f8FEKk6d
         8+oIN+xHYb5A8cjtG836fcYkRbPjkLBdI9unVMWnIGyAqYhEKC9c+MPXmnfG85pRatHF
         3JAKErYkrsId35VvuG1yD1LEuORmld5NUlrIquUEOMxiOLhHl9FyXdzXtPWOLj0+bJ8r
         lkg1YVlSC6gZD3HZ/+a4Zxpk2IaymOaiAV4V1m1ZpgE+ZZss1dz+wQN9a4y0mFLa9++P
         ayyQ==
X-Forwarded-Encrypted: i=1; AL+hErGvzzxJjjz3kd3tQ5MV3/9G2qdbAoscNxmZfRS2HtTdRdN+7ezOxE9MklgozE8BDOYoEwOK4Ds=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Oo6KTHmoUvMK6jM8yZFz+jPJu++6HhC8lLSVqbCyPA7d7xhKU
	HATzCY6deap7TA1h6NYSuPq94yXEehxB8Qk5s0iTwUUyR0sswi7XWwyZ
X-Gm-Gg: AZFdTZcsjVK0WjuSB4NWDqg8nd0BK09EJg/mVss3Fry6r3U2ZVZGj8Td9RYDkN9RGnZ
	v9sBVDPJFceeLL+vB557/Lb8lm4Ai7udmYxkbbuRdv77VlZ6jBWNdAUEW2zxBpNjGEUuh7chg3n
	EilAxvik0wHFy5NxjgJPoJCOiju8qyMx/khOzM/tAAKVf7FIgz80VE6mHiL8jTBEip8GRoBVG4B
	HXlYpOShk3TcatLUy/ReBbSYxxcCXwXuFtcSemNWpUE5jzqaUu9Z9VDYNjMtHUib+yrlLYVczKq
	fduHGKB6baH6xKu1btUzUT5gWOO51aStR7ZxkyjDehp2t3gn77E/CmckjYuwnz2s7sGV/hEVj3s
	72gDErZ41Kcd5QxruigU2oSZskKG04/UDH47x3MGHQP5TynxK7LpHN6J+Wz/gIZ3Lcq6X1B8SGh
	UiZNIUOnOebiPtpI70dCLQSjp804Ubx3ZPjT4kxaQlrL/Nfmpaq7UbhPN2oOubxU8H7XoU3bwAV
	kSLkXphqRkgtsRk2sNwaHvIywYHHzrB1HawE6BvKvzJqGrUp9uAfoaAMgTxfrkt7nPj8tmjl9Pg
	T6uBc/yw1aZg5zqH5JS8fRAd3Ne8xrCicByQ
X-Received: by 2002:a05:701b:420e:20b0:1b5:3819:f8a with SMTP id a92af1059eb24-1b614e2738dmr1142785c88.38.1796953746353;
        Thu, 10 Dec 2026 17:49:06 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c27e80sm393283c88.10.2026.12.10.17.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:06 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org
Subject: [PATCH net 3/3] net: airoha: npu: release PPE statistics mapping on deinit
Date: Thu, 10 Dec 2026 17:48:52 -0800
Message-ID: <20261211014852.2956651-4-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014852.2956651-1-yyh94306@gmail.com>
References: <20261211014852.2956651-1-yyh94306@gmail.com>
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

airoha_npu_ppe_stats_setup() maps the NPU PPE flow-statistics region
with devm_ioremap() on npu->dev and stores the pointer in npu->stats,
but airoha_npu_ppe_deinit() never unmaps it. Because the mapping is
tied to npu->dev, tearing down and reprobing Ethernet while the NPU
supplier stays bound leaves the old mapping behind.

In airoha_ppe_deinit(), callers already clear eth->npu and wait for RCU
readers before invoking airoha_npu_ppe_deinit(). Release npu->stats
with devm_iounmap() and clear the pointer at the start of
airoha_npu_ppe_deinit() before mailbox allocation can fail.

Fixes: b81e0f2b58be ("net: airoha: Add FLOW_CLS_STATS callback support")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index 2aea420bc..c3dd252b8 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -357,6 +357,11 @@ static int airoha_npu_ppe_deinit(struct airoha_npu *npu)
 	struct ppe_mbox_data *ppe_data;
 	int err;
 
+	if (npu->stats) {
+		devm_iounmap(npu->dev, npu->stats);
+		npu->stats = NULL;
+	}
+
 	ppe_data = kzalloc_obj(*ppe_data);
 	if (!ppe_data)
 		return -ENOMEM;
-- 
2.43.0

