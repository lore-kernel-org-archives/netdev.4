Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285649;
	b=tzeCu5b0njy9SHoaozjkix4Ezhh0jF1gCDpWO3FlsoJOkuphtSPlDRE+Z0AOYqE8CgVr
	 otYvtYAYTgTxjtDdc8zeEmCC1aZYE68lIf3jTYXbC3VWABBDmBSsanlAjjNdABwh4Ogye
	 h+ARpx1ZAVGHGOEQqK4z0sCbO6o5vSj8fyIrJJmrdqryE+gdUTmzgCj3PkloL5T1NAryg
	 6uC4rJkj0b4xrjFiP0BA73fc7C+qsN+iM6wcI96WRSuyNSzLikKWseyKzG3VPu5NiVnnj
	 AlIGfTQhFxQCucTHw/f0ennnn5zj9V5p+R5xjLusO2XBNV+Q1xEdGPh3ldZJfLSrOyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285649;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=uZFXeoLgU3ip+idxaHiDlWP1H6nWDR3PRFx1LIhJ+2o=;
	b=MgF1/f1F76HqIx0vfiFxJVzCx2+UgG0KDNOfj+d/kbF+xMNylorAmnWZQ9WyHb/P7/dW
	 cW+L2mJrHJC5cafoVaEl4Ftyjno9CBebIsZK1Fc3YbN65eCXU3JI/nY0s9/oMe3oVcUE1
	 7Bx6WtOtMXbKikoWf324HlMZzi5QvZSeLU3YNKttci9MlzqomQvbiel7uWXrGbzgNx25f
	 UrV93lmgoGSIUBeuvybAsS3O7yNo5dw9DVINC77ePD67wVoRcDz4wYnxaDoWJO6joI/OC
	 3NZXx0pK9vQe8OZMlJAHHTEGvYzXjuksNHubH1M2V8we+5Exb3NU0k5iumEkZdcaD5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=D2d7QUXa;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D047606A324
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 11:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D047606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=D2d7QUXa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798285649; x=1829821649;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=uZFXeoLgU3ip+idxaHiDlWP1H6nWDR3PRFx1LIhJ+2o=;
  b=D2d7QUXaIIMoubXjVvRzasv8TGUmyjCnv1LO7uRqAJV086SaC8g7X1Sv
   1f8JHIUbwZzIRAZHvLsDh4cQ40I5Wv9393YHDbAk963qkH2icCpx/p80P
   hoaIp2+EurxuncWTpHllNyvxSeScaX5oZ8BkwLBVSKeRhF0u2/VaGQjxS
   hem1QuRfM8PgJgsQYz0oExp9wlzciT5sVwrFAd1nN34OyjfvV1JRcAb7V
   AKOXcKm8Btdlo8fgSOAboXhBH3SNJ2kvz8X2mE8cRe3DRUVtUsDvFUw9g
   x+nCPlZ+BVNqgoWdzJdO1IwT5IalOVQC+/Ss7qSXf6sxUrMm9/gg0BrFM
   Q==;
X-CSE-ConnectionGUID: pjWkQrCjTWCLr6YKEMfd/Q==
X-CSE-MsgGUID: Q0VklFj3TNyOwvJeE94X/g==
X-IronPort-AV: E=Sophos;i="6.29,128,1794873600"; 
   d="scan'208";a="37923060"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 11:47:29 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:30802]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.17.185:2525] with esmtp (Farcaster)
 id a2777f28-2163-43e9-92d1-75f3387ba095; Sat, 26 Dec 2026 11:47:28 +0000 (UTC)
X-Farcaster-Flow-ID: a2777f28-2163-43e9-92d1-75f3387ba095
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Sat, 26 Dec 2026 11:47:28 +0000
Received: from dev-dsk-saeedb-1c-bc53dcee.eu-west-1.amazon.com (10.15.15.233)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Sat, 26 Dec 2026 11:47:25 +0000
From: Saeed Bshara <saeedb@amazon.com>
To: Richard Cochran <richardcochran@gmail.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, <netdev@vger.kernel.org>
CC: Miroslav Lichvar <mlichvar@redhat.com>, Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>, Huazhong Tan <tanhuazhong@huawei.com>,
	Yufeng Mo <moyufeng@huawei.com>, Guangbin Huang <huangguangbin2@huawei.com>,
	Andrei Botila <andrei.botila@oss.nxp.com>, Heiner Kallweit
	<hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, "Radu Pirea
 (NXP OSS)" <radu-nicolae.pirea@oss.nxp.com>, Arthur Kiyanovski
	<akiyano@amazon.com>, Amit Bernstein <amitbern@amazon.com>, Saeed Bshara
	<saeedb@amazon.com>
Subject: [PATCH net 3/3] net: phy: nxp-c45-tja11xx: fill system timestamps in gettimex64()
Date: Sat, 26 Dec 2026 11:46:52 +0000
Message-ID: <20261226114652.3854815-4-saeedb@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261226114652.3854815-1-saeedb@amazon.com>
References: <20261226114652.3854815-1-saeedb@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

nxp_c45_ptp_gettimex64() is the gettimex64() callback of the PTP clock,
but it never touches its sts argument. PTP_SYS_OFFSET_EXTENDED relies on
the driver to take the system time before and after it reads the device
clock, with ptp_read_system_prets() and ptp_read_system_postts().
Without them the ioctl has no valid system timestamps to return: it used
to copy uninitialized stack memory to user space and now fails with
-EINVAL.

The write to the ltc_read field latches the LTC; the register reads that
follow return the latched value. Take the timestamps around that write.
sts may be NULL, which the helpers handle, and which the other caller of
_nxp_c45_ptp_gettimex64() passes.

Compile tested only.

Fixes: 514def5dd339 ("phy: nxp-c45-tja11xx: add timestamping support")
Signed-off-by: Saeed Bshara <saeedb@amazon.com>
---
 drivers/net/phy/nxp-c45-tja11xx.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/phy/nxp-c45-tja11xx.c b/drivers/net/phy/nxp-c45-tja11xx.c
index a264616bb4e6..c1567e62cf4f 100644
--- a/drivers/net/phy/nxp-c45-tja11xx.c
+++ b/drivers/net/phy/nxp-c45-tja11xx.c
@@ -389,7 +389,13 @@ static int _nxp_c45_ptp_gettimex64(struct ptp_clock_info *ptp,
 	struct nxp_c45_phy *priv = container_of(ptp, struct nxp_c45_phy, caps);
 	const struct nxp_c45_regmap *regmap = nxp_c45_get_regmap(priv->phydev);
 
+	/* Setting ltc_read latches the LTC into the read registers, so this
+	 * write is where the device time is sampled. The reads below only
+	 * fetch the latched value and are outside the pre/post bracket.
+	 */
+	ptp_read_system_prets(sts);
 	nxp_c45_set_reg_field(priv->phydev, &regmap->ltc_read);
+	ptp_read_system_postts(sts);
 	ts->tv_nsec = phy_read_mmd(priv->phydev, MDIO_MMD_VEND1,
 				   regmap->vend1_ltc_rd_nsec_0);
 	ts->tv_nsec |= phy_read_mmd(priv->phydev, MDIO_MMD_VEND1,
-- 
2.50.1

