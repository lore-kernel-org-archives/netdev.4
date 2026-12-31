Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717743;
	b=cxyb6OAyY76YUx2bpPo73OMp7U3ifVafLiaBO3TScRE9X0+K447mSwj9qzEdelqDMaxh
	 aovrSnjn11mBnSl2ohdXPl4eS5yY1XM1JdG+dwZB9ubQE148TeMr0hYssWioTRGy+FoLO
	 HvAvuovFWf4ISsYHE2yg5GXUcT6tYMH+GhYiVe1FG6pC6pUttZJty/gaOHl1TinZ6/LLI
	 xbhTg5TZtVuRtmjnK7MQ/yJ3hdlL0ZZBrA1x/GA0NLM6XEMX41xwbnrJKBX1eIljOeNEW
	 NYkjLBaGEGKuxXRfX0KQNts/yNOSyUIs0kwXhKyquLCpqTXpqH53b9a3V1EgF/AgWTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717743;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=uZFXeoLgU3ip+idxaHiDlWP1H6nWDR3PRFx1LIhJ+2o=;
	b=xEVLOnGAIiYahFRabwKYrrJ0Wz9vFFCH6pqeKNRItOSauq5ZS0HTnAkXKQ7lBGjArJMJ
	 3Q8vTgAx2F4qtYAiWT+5yWhDrSeqjF0K+qGxev2IwJjzxzFlblxeoZTcI+OafwWdl5dus
	 /RsZ8ASPa5xXMfMGmtj03oTR6yhbH5es00tv2lKzowKyx4gihf4C+VMd5TBZqjxluB9ul
	 AAMtlgqOePaY5MRY0ujhi/00lJ7mHR0TRJQTcDcsVT2XdKZkwYaa5KjEvXZ7ekHDv68Js
	 uOTCKKXiN0AxEoaiknEl6W3zOGrfAn8lpG0gv4uO/Yt3n2V7+pzfPQ6pgRW9ce5wCjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=eq5WXNto;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C404606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C404606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=eq5WXNto
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798717743; x=1830253743;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=uZFXeoLgU3ip+idxaHiDlWP1H6nWDR3PRFx1LIhJ+2o=;
  b=eq5WXNtowPo4Iiej8JjdT2kVqKMdUCD8Gn31o/pzKSS4uWCYLKTGPxov
   T41sa1141expWje4RrhJea2YofDdxruD4CPYDWzwXFPNvOQxBPL4THYFJ
   u6jbiAmpWyqPX4N+Sf3ozMJ+nkFWa7FsHC1Q0Fy8Y2foO5COqfncofqJD
   97UzxVrBEbfq6Y4O9bU1vg8FWYuFGTBK5PevBHhpQRnhlJxSDIWh3VkYH
   5DR4LmrhassCxBYoYXvx2IJENaI2vlAbCVi07CnwgDGuz2u5rq/IS53AH
   aBM1NgJY4MSApN7ioQCZH2tErLZidSo43gCwdI8W2NMVtt39DCiuJ8cfX
   w==;
X-CSE-ConnectionGUID: mazYULfSTKu7zIFWaJxC1Q==
X-CSE-MsgGUID: 3Rw1FzunTdORTM1damafmw==
X-IronPort-AV: E=Sophos;i="6.29,138,1794873600"; 
   d="scan'208";a="38509736"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 11:49:00 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:13242]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.50.38:2525] with esmtp (Farcaster)
 id f70c0677-03c2-48d4-b882-2a3b5afe3bf8; Thu, 31 Dec 2026 11:49:00 +0000 (UTC)
X-Farcaster-Flow-ID: f70c0677-03c2-48d4-b882-2a3b5afe3bf8
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 11:49:00 +0000
Received: from dev-dsk-saeedb-1c-bc53dcee.eu-west-1.amazon.com (10.15.15.233)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 11:48:57 +0000
From: Saeed Bshara <saeedb@amazon.com>
To: Richard Cochran <richardcochran@gmail.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, <netdev@vger.kernel.org>
CC: Miroslav Lichvar <mlichvar@redhat.com>, Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>, Andrei Botila <andrei.botila@oss.nxp.com>,
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>,
	Arthur Kiyanovski <akiyano@amazon.com>, Amit Bernstein <amitbern@amazon.com>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>, Saeed Bshara <saeedb@amazon.com>
Subject: [PATCH net v2 3/3] net: phy: nxp-c45-tja11xx: fill system timestamps in gettimex64()
Date: Thu, 31 Dec 2026 11:48:26 +0000
Message-ID: <20261231114826.3252519-4-saeedb@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231114826.3252519-1-saeedb@amazon.com>
References: <20261231114826.3252519-1-saeedb@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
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

