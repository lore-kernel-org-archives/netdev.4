Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285647;
	b=0/6BrQ6XEYZ4wsoK1qypRiQCWXeB3MCLrJ/d1uYfR8y6+E3fgl75XUezv9BRCyFvUIJt
	 j254kmAxiIFSLlKxUzuAqqg0BntYKhFPmd2sYNUXcQm6MqtO21yghdSE1383UP1F+2E7c
	 ogro83yntbcmNPzUoPkMQ1vSTgaNUyIa/L1Y8MkhhOJLSZx77xqhg26vDjvhdR0rr+Wtt
	 rQPY7bw3n/QnxK5XJhY/E3PKU82knqH0QPWnHOPZm0wIVlcpXNXm0zCjWgY133gdohPK7
	 P7JeMPtI4yww+xSPjhXmSJUYtCxsiXVm58n46l4JNR/rTuJxx2/4OUJmFpaxdpv1U0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285647;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Resn44GPxhgGbFLkm60Lhp93GVGJ/tB2ps2GK/PPvcQ=;
	b=a3mtb+15Rv4vRHHzR5KgLGg1ogQ/XtbjKWRN73zzY8wycCcrERW4ODzqEWsz5dNlT9zX
	 ooNmgwGF6N6dQMCpDd1UymwSya/lNwXoj5k9gS1EpyFQNYc1PZ39CkoBl4ijbx3maSmpB
	 gLmGB/DJQiZ+yEBtpvO619IvD7nlFvP1u7/QyWEliAGVYh+RC4wvhWdaoy2T/6v53NUm6
	 McaJXEdbBKdelw+uGCDSv3NAy4OFC7lFEHrge91/gwqEtABOLEwSnwfGi13V7Ke9ue3Z3
	 o5uJjg0PMqFCBEwe5VfgwNa5efg/8T3RJJ43TAIpfpH8Bk9/ti4IbRPHGbErIHZY9Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=FB1TqNnf;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843E5606A32C
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 11:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 843E5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=FB1TqNnf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798285647; x=1829821647;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Resn44GPxhgGbFLkm60Lhp93GVGJ/tB2ps2GK/PPvcQ=;
  b=FB1TqNnfso0DGeMLhXUIfc3XVOZtvXedA6M6fKTpsMijqfhLpEfBl8ZX
   wnSYs83qP6mMYL9e1OdTh2W1TtEx/htzXhFULaToFjVbbW51DAY4pvlv4
   izD1mqrdDNeL0DzZ7P60DLWntRGIcT+JswFluJqXVbG0LW0NM8mb69Hcx
   QPB4Xjn8hoGAxE8ORSsJOtF4ik3mBmwPS1JTjEZYRWTaM8g5iszouX5Zm
   rQ20PiuCvedL6cns7o424o5j9vF0SVsn6624NRBD22ZfrPbAunSawv9WN
   +Kd8LpayIfSttabcqMmSsGdJ0RsoTXpgHTcpYXeA7EDJiUXe4oTDsK6Iz
   g==;
X-CSE-ConnectionGUID: 1gtyZz2vQIaJVjISXzOrZw==
X-CSE-MsgGUID: Lu1yZ7PzRtG5maQIyXyo/A==
X-IronPort-AV: E=Sophos;i="6.29,128,1794873600"; 
   d="scan'208";a="37923057"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 11:47:25 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:20848]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.226:2525] with esmtp (Farcaster)
 id 17fb683d-a3cc-4cc3-a379-ff0578611887; Sat, 26 Dec 2026 11:47:25 +0000 (UTC)
X-Farcaster-Flow-ID: 17fb683d-a3cc-4cc3-a379-ff0578611887
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Sat, 26 Dec 2026 11:47:24 +0000
Received: from dev-dsk-saeedb-1c-bc53dcee.eu-west-1.amazon.com (10.15.15.233)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Sat, 26 Dec 2026 11:47:21 +0000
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
Subject: [PATCH net 2/3] net: hns3: fill system timestamps in hclge_ptp_gettimex()
Date: Sat, 26 Dec 2026 11:46:51 +0000
Message-ID: <20261226114652.3854815-3-saeedb@amazon.com>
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

hclge_ptp_gettimex() is the gettimex64() callback of the PTP clock, but
it ignores its sts argument. PTP_SYS_OFFSET_EXTENDED relies on the
driver to take the system time before and after it reads the device
clock, with ptp_read_system_prets() and ptp_read_system_postts().
Without them the ioctl has no valid system timestamps to return: it used
to copy uninitialized stack memory to user space and now fails with
-EINVAL.

Take the timestamps around the three reads of the time registers. The
reads are not known to be atomic in hardware, so the bracket covers all
of them. sts may be NULL, which the helpers handle.

Compile tested only.

Fixes: 0bf5eb788512 ("net: hns3: add support for PTP")
Signed-off-by: Saeed Bshara <saeedb@amazon.com>
---
 drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c
index d9b3641f55e6..953aa89e068c 100644
--- a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c
+++ b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c
@@ -138,9 +138,11 @@ static int hclge_ptp_gettimex(struct ptp_clock_info *ptp, struct timespec64 *ts,
 	u64 ns;
 
 	spin_lock_irqsave(&hdev->ptp->lock, flags);
+	ptp_read_system_prets(sts);
 	ns = readl(hdev->ptp->io_base + HCLGE_PTP_CUR_TIME_NSEC_REG);
 	hi = readl(hdev->ptp->io_base + HCLGE_PTP_CUR_TIME_SEC_H_REG);
 	lo = readl(hdev->ptp->io_base + HCLGE_PTP_CUR_TIME_SEC_L_REG);
+	ptp_read_system_postts(sts);
 	spin_unlock_irqrestore(&hdev->ptp->lock, flags);
 
 	ns += (((u64)hi) << HCLGE_PTP_SEC_H_OFFSET | lo) * NSEC_PER_SEC;
-- 
2.50.1

