Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717738;
	b=osxFvjVPvEdApeNZNM+dgRz3fqDgm74yRaOHg6Vb9Hev7WwOeR58PuSV9yZHOiWpYM7+
	 bHsYUoFWBayF2ngAlsiHXIQUiJU/XtiQjQjVyXln8ctHfaolgURrfjXsg8vzO7XRbqSru
	 oPIaCTNg0VlX6RRN56+c15jTGieCYJ9E/7LoZH2MVE5CpqiinEdDgrOQ7KcUCJYVMWu4n
	 flEN1/aK8kufrtVf/P4mJI089cRTeBEfFJl3ugQvbVn+GQcuOU46PWntiRhv9v/9XM70q
	 m4Oie1hr03c0opwhkC5JK0qbv2cX/3UO0wlvJ+m8h58bux175LW/Lm8DSVdnGBVVN4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717738;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=MwC0PplT8Ys/QbWkhKFXv1GcoCiQGw1aXJsXViGIVdw=;
	b=xiSrPfcDw/JY1jfHv9oOqCOCbIDpF5LhGK6BFc98nH0odX8d5HkEBUM+75fS9+eDox85
	 CPJ4G2yPuXbYCwq1RQUZm96tSD8M7vIv/tzf0XZSVVdgOLiQr9zQ2Y3TpejN1b0brY2wu
	 SB1U1ai2ecOi1Jz6nDrs5AAf8Za1JZDJpCZggFcxlMoFltJ/g9YuF2//uxKXAb09KcDK5
	 a1/GGSBbSzRE4wk4RXwbXQSShtFBMYLmTTcJmoSe9q+E+CnRN9yeCp1wVvvqMz0VxOPKu
	 76zxlTtIwEVvaKbGOH9/5MadgNcRjQ5YwFhVQj9mZVDvgz4dy9lqwFeSXMwSB8jxnGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=XJdkZ1ts;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E73606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14E73606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=XJdkZ1ts
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798717738; x=1830253738;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MwC0PplT8Ys/QbWkhKFXv1GcoCiQGw1aXJsXViGIVdw=;
  b=XJdkZ1ts6pFEGsF/V6RtyuYpP7BAh5IYtagJtK1EqDFBOUL88pqLvSDg
   CJhvzas1xiJzrQcjAXpEXPnn0xWfZsrqVHk1kTryf+CAx9ZxLhzSY39s+
   wolbNX7SO7BFEKIOJasrPY+jbeMy5rz3aswRTLHUXyHcbCONw+Ni4fVp2
   QI+sSLi+eJ44CZ4H3FdTSU0zR9cNaZO0uN0o0+yGK09lU1+80wQcFPnWu
   QJ9KWlHWEkSBZHBWfnE/NNeooxE/Ta9DPAZs9AtK1kyaFF5PbqrXjGja0
   T6vwVgkrYSPnLyX4t08AZL95jH/dfE2KNhmK84879Nwyr4ia+QROB8B3K
   Q==;
X-CSE-ConnectionGUID: Gfw4GJKxSEyYxgwG9Fkk/w==
X-CSE-MsgGUID: ZEqWQ34NSoiCJAgOBnXleA==
X-IronPort-AV: E=Sophos;i="6.29,138,1794873600"; 
   d="scan'208";a="38479246"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 11:48:55 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:14851]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.24:2525] with esmtp (Farcaster)
 id a4590f14-7b59-4aa4-9340-d1c6c227b4ce; Thu, 31 Dec 2026 11:48:55 +0000 (UTC)
X-Farcaster-Flow-ID: a4590f14-7b59-4aa4-9340-d1c6c227b4ce
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 11:48:55 +0000
Received: from dev-dsk-saeedb-1c-bc53dcee.eu-west-1.amazon.com (10.15.15.233)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 11:48:52 +0000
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
Subject: [PATCH net v2 2/3] net: hns3: fill system timestamps in hclge_ptp_gettimex()
Date: Thu, 31 Dec 2026 11:48:25 +0000
Message-ID: <20261231114826.3252519-3-saeedb@amazon.com>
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

hclge_ptp_gettimex() is the gettimex64() callback of the PTP clock, but
it ignores its sts argument. PTP_SYS_OFFSET_EXTENDED relies on the
driver to take the system time before and after it reads the device
clock, with ptp_read_system_prets() and ptp_read_system_postts().
Without them the ioctl has no valid system timestamps to return: it used
to copy uninitialized stack memory to user space and now fails with
-EINVAL.

Take the timestamps around the read of the nanoseconds register, which
is the first and lowest part of the time, as documented for
gettimex64(). The seconds registers are read after the second
timestamp. sts may be NULL, which the helpers handle.

Compile tested only.

Fixes: 0bf5eb788512 ("net: hns3: add support for PTP")
Signed-off-by: Saeed Bshara <saeedb@amazon.com>
---
 drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c
index d9b3641f55e6..d590cc9e58dd 100644
--- a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c
+++ b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c
@@ -138,7 +138,9 @@ static int hclge_ptp_gettimex(struct ptp_clock_info *ptp, struct timespec64 *ts,
 	u64 ns;
 
 	spin_lock_irqsave(&hdev->ptp->lock, flags);
+	ptp_read_system_prets(sts);
 	ns = readl(hdev->ptp->io_base + HCLGE_PTP_CUR_TIME_NSEC_REG);
+	ptp_read_system_postts(sts);
 	hi = readl(hdev->ptp->io_base + HCLGE_PTP_CUR_TIME_SEC_H_REG);
 	lo = readl(hdev->ptp->io_base + HCLGE_PTP_CUR_TIME_SEC_L_REG);
 	spin_unlock_irqrestore(&hdev->ptp->lock, flags);
-- 
2.50.1

