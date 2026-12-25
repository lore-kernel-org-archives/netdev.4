Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191610;
	b=ui5IdBqfB5gSqj2CRieQJHjyLcuAKe+AiC38tSt9M6xxbKkPbLDtsPllns89SkXCdTg9
	 TDfLVSbUYX5J/FshmmRTDDi/4d1/zaEo/tMFf2ISmd6850mx7+EUkzhM/nDNoXTKJaxMI
	 e+u61r9z2z5hLlQ08PoAKR8Zbigu9Q7hGwjxntuDFJYuBybdr2TZZ7YzBdrGl5Cpvnf7I
	 qs8g8UVKw9dYVhGutgxqftjW8hsdZXYlrkRh1CKcjFfhTzRkUrnzmayg8bcHNoRCTqJ/J
	 pACkMptumMP5fmUrD3hgy4F9coXNwi9vzC0uO3IIfok1qhrNC4rH73HFdagjpWYZzeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fxPK0MXHhccytwkr4UnOcUXRnDoK+88QvgcEd77RiXQ=;
	b=QStTyHsiD2/g0YYixDM+qkubMRazzUajOeL053xHBWM/w3XTkUCaruNKz7ZsTim2ldVo
	 6y5UT4x7TuKe9hsCBy1ySHXD8X/RzplkxH6QxI4I3Daq8o/gqgzVCOO2ndIvjuE6c8Xbn
	 vrb8+Z9MeyU4MGIzxi5p29OCLjqJv0ZajIZVu7DtgwBxDcTHIbHDHroXTUp/BxxR32YRc
	 xFwZYce7ZxQnVhU5R1MH6DCd/ga+uUdOl0URKI5SnSY8JEFPR+Z9NO5D2Qd1KQaR2oc3x
	 pHPnMG5VH6yqpD3h0AGaZvjy5t7gB/UNtAoqncPw7uOTSyivgGWqXoabr3DyrLQIeQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wxq2Lvan;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7D3606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 09:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC7D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wxq2Lvan
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab8092b33so5483585eec.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 01:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798191609; x=1798796409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fxPK0MXHhccytwkr4UnOcUXRnDoK+88QvgcEd77RiXQ=;
        b=Wxq2LvanrX27D54wEW3mVTRiJMXxAWf4xW85EwPOuTEzjsXkskf7yPyT2YaUZyhpEs
         M6FDoHVYUWRbb/QCnmjBk1CIdCOprz5Q69AUOgPC597u3G6G9mtnQzfa8b8C2tVJaS9B
         YA9ZNToMAA+R1jZCzf6KxJ0gm5d04JHFaFMhKQmD2HbLvprjUJY3YAc2j3LoTTBcKtgE
         cDHDBGXqJZniaQdBT4TZL7AyVMJYTkPVsEuBrUL/m94qS0bfEqZrLtmeDnt8ttLbWsC2
         zfDuW887q4n1DT4XmqECfPdq5Vqh+W7lji8OewdCCEPwVEhm7Lp0/0mbKM+f/jvaslcg
         WmeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798191609; x=1798796409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fxPK0MXHhccytwkr4UnOcUXRnDoK+88QvgcEd77RiXQ=;
        b=rTqVipMS6Mv83Mir+3GIEHBLB+aYilUMmzpO/FQm1//IyMt7KHKr05pzhkC+l43H9M
         AjrEdJMZdmNRW1JNOOatZ5Ss/g0jF/3sU6x6jBHPNFElROizJzyYXRQbSYviUlVsJLzT
         T/whu6VuStVR7kXXzq9ltuHW+4UePve9KsujFUA9XNmiJTxAw9HnKlUsmd6K9IBdSmTv
         xRiTyQObsz+ZcpW65vcjTl6m1cK6ZkG3y3Zzj9ubTwZolkeh8V4D7XdOJ+FvL1XHIUWY
         RuajLvHL6knzUBNDk5fPIbIzKzK/R/0I7g+7MbosGFqqKntGzv1nloqQ8Rlgzu7NSSaR
         VJYQ==
X-Forwarded-Encrypted: i=1; AL+hErF5ukyvaxkkt0LQ1+hnlE+tK2zudbx1msU9mVEsuFDK77dqHJ3MzvpanEQ1mtyhN47Hq3Rg4gs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNgkkOx8fExQ5mrR4smx2ABgdzcj5HMlRAx8Do65BQMpN5j9on
	Ng0AKbuove8p7VUd3YIKSIrcwLjEvYzOjVv2+DX+OCG2Gzp78g52E+1W
X-Gm-Gg: AZFdTZeNwYcF6QvPnlZmZkHvBXwsT6Vc7BR6Sd9wXCo7NXrfGF2xk3ZfRwJPY5Js/Qg
	oRtYmuusbLDzLHJniBpN+KMMQiLLZFvW7dupt7BPG/tYJmAzGEndybQzE2Nu32LULStUEO40LEC
	rlQuQ/IzBRfGRNPWv4STniayv+aH7hTCvE979g8l6RSrpisFNqBwQHE6xhYsDYSE9InQtU4hdur
	Xbe8nXwqXRlDJm53JxKThMX//R8OsS1vehWjC69+jAzvz7KvTi/cFfH3+IU5gYzz4SV5kRKzzVb
	StAOwnb1+I2BBLZaXOnBm2mh0DDIjie+ppgRkbUuOzSk2tFT7SWWlpBK5j+nk9lchYLpdHynOLi
	XT5OQVtDKQP3VkljzOE11uE/LKUJ/sKFCMN/PSpTcbE7JqAHW22qTNQgSEH7fKKn1WrJHYi5JLq
	wAeFhFaXmdvse0WG3ZueFiPxwIhk/nVNIeF0RZVGmncRIyY8lwaziKapht2KpuzGj5eszvjROFx
	CtbhuKlCssHko+rMaHkm6KabU6oY329zzm5+B37OkQ/dljGZGO6Mo0IPkg44rsUijH0LMOrIScN
	l83SZE+qRlShQKiJ+ZZtSMp+frPgt4BU2kwCi76x3PTpv5z5sA==
X-Received: by 2002:a05:693c:8942:20b0:38d:176f:7bae with SMTP id 5a478bee46e88-38d176f7bcemr5654978eec.7.1798191608809;
        Fri, 25 Dec 2026 01:40:08 -0800 (PST)
Received: from ubuntu.. ([2405:201:a414:19d6:aa7b:7444:412a:d0e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm26308698eec.29.2026.12.25.01.40.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:40:08 -0800 (PST)
From: mdshahid03@gmail.com
To: Andrew Lunn <andrew+netdev@lunn.ch>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Mohammad Shahid <mdshahid03@gmail.com>,
	stable+noautosel@kernel.org
Subject: [PATCH net-next v2] net: cxgb: fix uninitialized read and MDIO error handling
Date: Fri, 25 Dec 2026 15:09:34 +0530
Message-ID: <20261225093934.37993-1-mdshahid03@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Mohammad Shahid <mdshahid03@gmail.com>

The MI1 MDIO accessors ignore errors from __t1_tpi_read() and
mi1_wait_until_ready(), which can result in reading an
uninitialized value.

Check and propagate errors from these functions in the direct
and extended MDIO accessors. Return -EIO on TPI read failure
and -ETIMEDOUT when an MDIO operation times out.

Discovery:
-The original missing error propagation was reported by
 Clang Static Analyzer.
-Follow-up Sashiko analysis identified
 additional error paths with the similar issue.

Testing:
-Ran Clang Static Analyzer on the cxgb driver. No warning
 directly identified the modified error-propagation sites.
-cxgb source compilation with LLVM succeeded.
-Hardware testing was not performed.

Fixes: 8199d3a79c22 ("[PATCH] A new 10GB Ethernet Driver by Chelsio Communications")
Cc: stable+noautosel@kernel.org # untested fix to unlikely driver error path

Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
---
 drivers/net/ethernet/chelsio/cxgb/subr.c | 62 ++++++++++++++++++------
 1 file changed, 48 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb/subr.c b/drivers/net/ethernet/chelsio/cxgb/subr.c
index d4488e400bc6..3a22537b6fb1 100644
--- a/drivers/net/ethernet/chelsio/cxgb/subr.c
+++ b/drivers/net/ethernet/chelsio/cxgb/subr.c
@@ -250,19 +250,24 @@ static irqreturn_t fpga_slow_intr(adapter_t *adapter)
  */
 static int mi1_wait_until_ready(adapter_t *adapter, int mi1_reg)
 {
-	int attempts = 100, busy;
+	int attempts = 100, busy, ret;
 
 	do {
 		u32 val;
 
-		__t1_tpi_read(adapter, mi1_reg, &val);
+		ret = __t1_tpi_read(adapter, mi1_reg, &val);
+		if (ret)
+			return -EIO;
+
 		busy = val & F_MI1_OP_BUSY;
 		if (busy)
 			udelay(10);
 	} while (busy && --attempts);
-	if (busy)
+	if (busy) {
 		pr_alert("%s: MDIO operation timed out\n", adapter->name);
-	return busy;
+		return -ETIMEDOUT;
+	}
+	return 0;
 }
 
 /*
@@ -289,15 +294,26 @@ static int mi1_mdio_read(struct net_device *dev, int phy_addr, int mmd_addr,
 	struct adapter *adapter = dev->ml_priv;
 	u32 addr = V_MI1_REG_ADDR(reg_addr) | V_MI1_PHY_ADDR(phy_addr);
 	unsigned int val;
+	int ret;
 
 	spin_lock(&adapter->tpi_lock);
 	__t1_tpi_write(adapter, A_ELMER0_PORT0_MI1_ADDR, addr);
 	__t1_tpi_write(adapter,
 			A_ELMER0_PORT0_MI1_OP, MI1_OP_DIRECT_READ);
-	mi1_wait_until_ready(adapter, A_ELMER0_PORT0_MI1_OP);
-	__t1_tpi_read(adapter, A_ELMER0_PORT0_MI1_DATA, &val);
+	ret = mi1_wait_until_ready(adapter, A_ELMER0_PORT0_MI1_OP);
+	if (ret)
+		goto out_unlock;
+
+	ret = __t1_tpi_read(adapter, A_ELMER0_PORT0_MI1_DATA, &val);
+	if (ret)
+		goto out_unlock;
+
 	spin_unlock(&adapter->tpi_lock);
 	return val;
+
+out_unlock:
+	spin_unlock(&adapter->tpi_lock);
+	return ret;
 }
 
 static int mi1_mdio_write(struct net_device *dev, int phy_addr, int mmd_addr,
@@ -305,15 +321,16 @@ static int mi1_mdio_write(struct net_device *dev, int phy_addr, int mmd_addr,
 {
 	struct adapter *adapter = dev->ml_priv;
 	u32 addr = V_MI1_REG_ADDR(reg_addr) | V_MI1_PHY_ADDR(phy_addr);
+	int ret;
 
 	spin_lock(&adapter->tpi_lock);
 	__t1_tpi_write(adapter, A_ELMER0_PORT0_MI1_ADDR, addr);
 	__t1_tpi_write(adapter, A_ELMER0_PORT0_MI1_DATA, val);
 	__t1_tpi_write(adapter,
 			A_ELMER0_PORT0_MI1_OP, MI1_OP_DIRECT_WRITE);
-	mi1_wait_until_ready(adapter, A_ELMER0_PORT0_MI1_OP);
+	ret = mi1_wait_until_ready(adapter, A_ELMER0_PORT0_MI1_OP);
 	spin_unlock(&adapter->tpi_lock);
-	return 0;
+	return ret;
 }
 
 static const struct mdio_ops mi1_mdio_ops = {
@@ -331,6 +348,7 @@ static int mi1_mdio_ext_read(struct net_device *dev, int phy_addr, int mmd_addr,
 	struct adapter *adapter = dev->ml_priv;
 	u32 addr = V_MI1_REG_ADDR(mmd_addr) | V_MI1_PHY_ADDR(phy_addr);
 	unsigned int val;
+	int ret;
 
 	spin_lock(&adapter->tpi_lock);
 
@@ -339,17 +357,28 @@ static int mi1_mdio_ext_read(struct net_device *dev, int phy_addr, int mmd_addr,
 	__t1_tpi_write(adapter, A_ELMER0_PORT0_MI1_DATA, reg_addr);
 	__t1_tpi_write(adapter, A_ELMER0_PORT0_MI1_OP,
 		       MI1_OP_INDIRECT_ADDRESS);
-	mi1_wait_until_ready(adapter, A_ELMER0_PORT0_MI1_OP);
+	ret = mi1_wait_until_ready(adapter, A_ELMER0_PORT0_MI1_OP);
+	if (ret)
+		goto out_unlock;
 
 	/* Write the operation we want. */
 	__t1_tpi_write(adapter,
 			A_ELMER0_PORT0_MI1_OP, MI1_OP_INDIRECT_READ);
-	mi1_wait_until_ready(adapter, A_ELMER0_PORT0_MI1_OP);
+	ret = mi1_wait_until_ready(adapter, A_ELMER0_PORT0_MI1_OP);
+	if (ret)
+		goto out_unlock;
 
 	/* Read the data. */
-	__t1_tpi_read(adapter, A_ELMER0_PORT0_MI1_DATA, &val);
+	ret = __t1_tpi_read(adapter, A_ELMER0_PORT0_MI1_DATA, &val);
+	if (ret)
+		goto out_unlock;
+
 	spin_unlock(&adapter->tpi_lock);
 	return val;
+
+out_unlock:
+	spin_unlock(&adapter->tpi_lock);
+	return ret;
 }
 
 static int mi1_mdio_ext_write(struct net_device *dev, int phy_addr,
@@ -357,6 +386,7 @@ static int mi1_mdio_ext_write(struct net_device *dev, int phy_addr,
 {
 	struct adapter *adapter = dev->ml_priv;
 	u32 addr = V_MI1_REG_ADDR(mmd_addr) | V_MI1_PHY_ADDR(phy_addr);
+	int ret;
 
 	spin_lock(&adapter->tpi_lock);
 
@@ -365,14 +395,18 @@ static int mi1_mdio_ext_write(struct net_device *dev, int phy_addr,
 	__t1_tpi_write(adapter, A_ELMER0_PORT0_MI1_DATA, reg_addr);
 	__t1_tpi_write(adapter, A_ELMER0_PORT0_MI1_OP,
 		       MI1_OP_INDIRECT_ADDRESS);
-	mi1_wait_until_ready(adapter, A_ELMER0_PORT0_MI1_OP);
+	ret = mi1_wait_until_ready(adapter, A_ELMER0_PORT0_MI1_OP);
+	if (ret)
+		goto out_unlock;
 
 	/* Write the data. */
 	__t1_tpi_write(adapter, A_ELMER0_PORT0_MI1_DATA, val);
 	__t1_tpi_write(adapter, A_ELMER0_PORT0_MI1_OP, MI1_OP_INDIRECT_WRITE);
-	mi1_wait_until_ready(adapter, A_ELMER0_PORT0_MI1_OP);
+	ret = mi1_wait_until_ready(adapter, A_ELMER0_PORT0_MI1_OP);
+
+out_unlock:
 	spin_unlock(&adapter->tpi_lock);
-	return 0;
+	return ret;
 }
 
 static const struct mdio_ops mi1_mdio_ext_ops = {
-- 
2.43.0

