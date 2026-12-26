Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249886;
	b=HufvDpu6GEgyjQSAKeonF2fx2vMTOOnnAb93q4bD4efl1foiyUtYfkw1w7N/GE2d+OXa
	 Fw3Umw0QeVmTaUOWBF1WE65Alx1oRa7W6LPyuZ6gBirrU0YP+M4ubG2uXnZQomGakUSP+
	 9TNc0D33yGCGxcy6uF6SCM0Aql2evWmGERtDcIqm+C0WC32NDnh5UJo9MM6qpRN/exyse
	 mDXHcHd9lX5I9ETBlBSWgg5K4EmeMk9CQeNn65IRjuqkzlQS2OGIgZ1LlBGweQrCGE+79
	 lAyvt3wiZxnDCS2yeXgH1NOCXzWakFP0boNn1ZneMosWPjZEPJzfiJEdA3Bh7Rt51VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TmDEHkvqE1PSzHFZe5CcndrX3y0opmYCCKs9ZgsXXEo=;
	b=13bexm2AjjC6nXAFABQDRIcXVMDOTD5s/ccsWfAXTZReL+8MiAl029Rb6LVkBpGA0yHr
	 jVsYsT3ZOAO9tp2MKgy2XlCsJgTxvULtLgYbtziAxizj5cwV9crdX00Opf4jongmKZbWB
	 81tgQkNU1oawB2yGrJnA6SNgrakMmBBkoT5YMFUX9Z6YR/R0ramjTiIxFdafdYqMOBG5M
	 uWP9dyfhM3ERBrBXrBJ3o+U0sg0yCI5q66KYbyJ/uTrYV799M+CCVVGMNAaFZ+XYn8oaE
	 0izHZR2APO3fS2SCqhwnLJY+WdFPttjK8VFDiLoNY0QUDGzAntWvmXQ//0L+m+jvL/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Pw6/zTvd";
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C432606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 01:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C432606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pw6/zTvd
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ac0bf9bbfso2211699eec.0
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 17:51:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798249885; x=1798854685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmDEHkvqE1PSzHFZe5CcndrX3y0opmYCCKs9ZgsXXEo=;
        b=Pw6/zTvdboMSdtH2E1mCR+se8qZFvnNba3I1Ek64dLgoR51t9M58AD3434LSrqZ4TF
         AazlKzNiUfs66xErLkMRSihTvvSi3qps0yvXiyjr1gCBKytFDIYgFf4NUDEhRLLXu5Cm
         AVsj8GXG3u2BQNCmpORKCPEdBXezCUOYq0TWhU6yvYekg/+tEbDYNjgbl76HRwVIrudX
         06ZVN+2+MVzaoNMOZkdtqZURqDR3bZ/1ElcFWgw4Ajg8ulab4X4C1/yLfa9tQc1CtAjc
         EqRrro9sJ1ZHVpqTJVPwaKw3PDa7iPyIuMTWLtd4ezcsgs44LpDHijYT+uKwxrqhk7kv
         uUMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798249885; x=1798854685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmDEHkvqE1PSzHFZe5CcndrX3y0opmYCCKs9ZgsXXEo=;
        b=oSJwZJxtin7odxeHlQOVHpiRniL9CqRqdMyscc+L4UycbXz2KUA0ML4NO945HXDcuD
         cX+satY8hjklOb8ExINiHAINdghACyqDtkCZp4PZ0Sbw5fg/1+OKerWqaCU+yfZ4p4Ot
         FgAOj6dAh1Yto6aXhkjWBmdv8f8t9cbwJFt2sBAVWISDJUR18u4mIhd6TR5bkl3SrZjn
         zu1vsHVSZByGwVXP/QRxU0gDd+JyUxySeED1/SW2GW8u+x3Rupl6CZ/0hhkefW0bd9tP
         L2/lv5hyjDUepu2mJ3wlQlIz0iJ/5DfvrbKNbVT7nTj3cSUy40tXI6a4EDA9g5GVFKjj
         JJJg==
X-Gm-Message-State: AB4q+uHxWm98jA6cCcRNABm6K52I0k3sIg6Ql95JyfSTb2Nvuinxz0Dj
	h0aSeKqZEAupq6oSgp22v1TeegmsK8ePV185s/m+QkI863EOHSQaEvXQL8JBj1jA5l4=
X-Gm-Gg: AZFdTZc9ClPle7M18nkRrPkMADf+pcYk6YMCzsGT+jl0f+nk3eNnqBmq9oLRnTEa8NP
	JqwMDVWQBNPlsRixsDRjQ8plRp42+85s1Lkl+4dqskrbTE/rq5W1sq96N/nfQYzw0aeifqDNx+4
	+/Iy1RjeksW8Qa9xj+j5j8jeC8dVmyr4Bxy+Ypv798We+s09EUQ5Uxp8Zy1sVch2WOAoXWERAID
	M7Y+7YqDNvE8zIteTVCoIBov53MCvo6L3qU4JFTjlteAhqf+ZrMkmXWHZ6kATekbTzo8vakWYTk
	WxYJiNive//NyRo3sH1COc3CSMqRRLR758KbvT6hFiP3aQJnu1jWdbpPVhWJ+V+e+gwJi9tVTM2
	+8pyBsTFKKV3qYi1UoQU2nKU+HTFBzk29/4BzP29/bVhttKw3IDVdYq+CDisKuojb+ZG+h+A7Cf
	fYqK0ak8MzEY3tM3A99Fs7X+8kIUgyG0tDDZlqw9npMM5Kr0FnnXxk0wqmvhejBOApLka46rI0z
	eFHrhY26wgMGLHRNPJlGiusZS9s4VL2Sz6SqUVUaStYVMHfqmuhArWLG9dochBZ0sBK18A71qoG
	XeRGprLwfblYW86VWeV3VnOsJ3YUpKwG3MLI9yNCxBH/Z/MTHVw70PuYpe4N6YgNvc6UNXGaBSj
	5
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr21192994eec.2.1798249885076;
        Fri, 25 Dec 2026 17:51:25 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm24112674eec.12.2026.12.25.17.51.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:51:24 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	heiko@sntech.de,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	florian.bezdeka@siemens.com,
	Coia Prant <coiaprant@gmail.com>
Subject: [PATCH net 2/3] net: pcs: xpcs: fall back to VSMMD 1 for PMA ID
Date: Sat, 26 Dec 2026 09:51:09 +0800
Message-ID: <20261226015110.3693417-2-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226015110.3693417-1-coiaprant@gmail.com>
References: <20261226015110.3693417-1-coiaprant@gmail.com>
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

The PMA/PMD ID is read from MMD 1 device ID registers (MDIO_DEVID1/2).
Some integrations do not implement the standard PMA/PMD MMD at all, and
instead expose the same ID in the Vendor-Specific MMD 1 (MDIO_MMD_VEND1)
at DW_SR_VSMMD_PMA_ID1/2.  This is the standard DWC XPCS layout: Intel's
DWC XPCS documentation, Rockchip's RK3568 TRM and NXP's SJA1105/SJA1110
XPCS register maps all put the PMA ID in VSMMD 1 reg 0/1, with the OUI
in bits 31:16 and 15:10 -- identical to the standard PMAPMD DEVID1/2
layout.

The Rockchip RK3568 glue driver models its vendor register bank as
MDIO_MMD_PMAPMD and remaps standard PMAPMD accesses onto it.  When
xpcs_read_ids() reads MDIO_DEVID1/2 (reg 2/3) from that remapped bank,
it lands on VSMMD_DEV_ID1/2 rather than the PMA ID registers at reg
0/1 -- the wrong registers, off by two.  The standard PMAPMD on RK3568
is not wired up, so there is nothing valid at reg 2/3 in the first
place.

Fix this properly: keep the standard PMAPMD path as-is, and add the
same fallback the PCS ID read already has.  If the standard PMAPMD
reads back 0x00000000 or 0xffffffff, retry from MDIO_MMD_VEND1 at
DW_SR_VSMMD_PMA_ID1/2.  The fallback condition uses the assembled
32-bit ID, matching the PCS path: it triggers when both DEVID1 and
DEVID2 read as 0x0000 or both as 0xffff.  A single register reading
0xffff with the other returning a valid value is left alone.

Existing XPCS users are unaffected, because none of them enter the
fallback:

 - Intel mGbE (dwmac-intel) reads a valid PMA ID from the standard
   PMAPMD.
 - Wangxun TXGBE reads its OUI from the standard PMAPMD and matches it
   against DW_OUI_WX; it never reaches the fallback.
 - Meta FBNIC reads its PMA ID (MP_FBNIC_XPCS_PMA_100G_ID) from the
   standard PMAPMD.
 - NXP SJA1105/SJA1110 pre-initializes info.pma via platform data, so
   the final assignment is skipped regardless.

Only RK3568, whose standard PMAPMD is not wired up, enters the
fallback.  Its VSMMD_PMA_ID registers reset to 0x0000, so the resulting
xpcs->info.pma is 0 -- no quirk in pcs-xpcs.c matches it, so behavior
on RK3568 is unchanged.  The wrong-register read introduced by the
glue driver's fake PMAPMD mapping is gone, and the core now follows the
DWC XPCS spec for PMA ID fallback.

Even if some future integration has garbage in the VSMMD_PMA_ID
registers and enters the fallback, the chance of that garbage colliding
with one of the two PMA ID quirks in pcs-xpcs.c (WX_TXGBE_XPCS_PMA_10G_ID
or MP_FBNIC_XPCS_PMA_100G_ID) is negligible.

Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue driver")
Signed-off-by: Coia Prant <coiaprant@gmail.com>
---
 drivers/net/pcs/pcs-xpcs-rk.c | 10 +++++-----
 drivers/net/pcs/pcs-xpcs.c    | 22 +++++++++++++++++++++-
 drivers/net/pcs/pcs-xpcs.h    |  7 +++++++
 3 files changed, 33 insertions(+), 6 deletions(-)

diff --git a/drivers/net/pcs/pcs-xpcs-rk.c b/drivers/net/pcs/pcs-xpcs-rk.c
index e0057545329a..fe6aee5b6382 100644
--- a/drivers/net/pcs/pcs-xpcs-rk.c
+++ b/drivers/net/pcs/pcs-xpcs-rk.c
@@ -84,7 +84,7 @@ static int xpcs_rk_write_reg(struct dw_xpcs_rk *pxpcs, int dev, int reg, u16 val
 #define ROCKCHIP_MMD_MII1	2
 #define ROCKCHIP_MMD_MII2	3
 #define ROCKCHIP_MMD_MII3	4
-#define ROCKCHIP_MMD_PMAPMD	6
+#define ROCKCHIP_MMD_VEND1	6
 #define ROCKCHIP_MMD_MII	7
 
 static bool xpcs_rk_mdio_addr_validate(int addr)
@@ -95,8 +95,8 @@ static bool xpcs_rk_mdio_addr_validate(int addr)
 static int xpcs_rk_mdio_read_remapping(int addr, int dev)
 {
 	switch (dev) {
-	case MDIO_MMD_PMAPMD:
-		return ROCKCHIP_MMD_PMAPMD;
+	case MDIO_MMD_VEND1:
+		return ROCKCHIP_MMD_VEND1;
 	case MDIO_MMD_VEND2:
 		break;
 	default:
@@ -124,8 +124,8 @@ static int xpcs_rk_mdio_read_remapping(int addr, int dev)
 static int xpcs_rk_mdio_write_remapping(int addr, int dev, int reg)
 {
 	switch (dev) {
-	case MDIO_MMD_PMAPMD:
-		return ROCKCHIP_MMD_PMAPMD;
+	case MDIO_MMD_VEND1:
+		return ROCKCHIP_MMD_VEND1;
 	case MDIO_MMD_VEND2:
 		break;
 	default:
diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index a1f7817b571a..2e40d0fb3fe0 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -1376,10 +1376,30 @@ static int xpcs_read_ids(struct dw_xpcs *xpcs)
 	if (ret < 0)
 		return ret;
 
+	id |= ret;
+
+	/* If Device IDs are all zeros or ones, then PMA/PMD is not
+	 * implemented in the standard MMD.  Fall back to Vendor MMD 1,
+	 * which has the same PMA ID register layout.
+	 */
+	if (!id || id == 0xffffffff) {
+		ret = xpcs_read(xpcs, MDIO_MMD_VEND1, DW_SR_VSMMD_PMA_ID1);
+		if (ret < 0)
+			return ret;
+
+		id = ret << 16;
+
+		ret = xpcs_read(xpcs, MDIO_MMD_VEND1, DW_SR_VSMMD_PMA_ID2);
+		if (ret < 0)
+			return ret;
+
+		id |= ret;
+	}
+
 	/* For now we only record the OUI for the PMAPMD, we may want to
 	 * add the model number at some point in the future.
 	 */
-	id |= ret & MDIO_DEVID2_OUI;
+	id &= DW_PMA_ID_OUI;
 
 	/* Set the PMA ID if it hasn't been pre-initialized */
 	if (xpcs->info.pma == DW_XPCS_PMA_ID_NATIVE)
diff --git a/drivers/net/pcs/pcs-xpcs.h b/drivers/net/pcs/pcs-xpcs.h
index 929fa238445e..36351c0ea9c6 100644
--- a/drivers/net/pcs/pcs-xpcs.h
+++ b/drivers/net/pcs/pcs-xpcs.h
@@ -24,6 +24,13 @@
 #define DW_PSEQ_ST			GENMASK(4, 2)
 #define DW_PSEQ_ST_GOOD			FIELD_PREP(GENMASK(4, 2), 0x4)
 
+/* SR_VSMMD */
+#define DW_SR_VSMMD_PMA_ID1		MDIO_CTRL1
+#define DW_SR_VSMMD_PMA_ID2		MDIO_STAT1
+
+/* PMA Identifier */
+#define DW_PMA_ID_OUI			0xfffffc00	/* OUI Portion of PMA ID */
+
 /* SR_MII */
 #define DW_USXGMII_FULL			BIT(8)
 #define DW_USXGMII_SS_MASK		(BIT(13) | BIT(6) | BIT(5))
-- 
2.47.3

