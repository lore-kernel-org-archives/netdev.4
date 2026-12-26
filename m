Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.162.73.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285644;
	b=tOJG5sVCM1sHZ/Kja6eeohzyHW45GMjH+ktM8D0haHBzD4UgKiMuLBSEuMlFZKHuFt5b
	 ybTu78L8cTMnS9RvapVVyGvrI5Nu13v5/UrdS3KPntRQgcv4yZTcRSrYbI10Fxx+CpiOm
	 L5aYevnzFDzMWzTk9CnJ9N63OwdsQ2hH172rz8h499VFOUfTV0koO0VjdCQ026hN7H1c8
	 ScbcCKMEIXR4C2MCHiV3kBLIA9dXamSDUgmCM0TnADMaJzPdXTfxX20dR4/1OTHSqhaec
	 TbwDgHmvqoSHQSFbHsPslB1voubqCk1niuhXKRmn7MhAsG9e5zO68o+ToVTgjb/mxMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285644;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=9LEsVj0nR6eEfgKsNQnvNsbozatIozSUaPD1qhYq07k=;
	b=D5lvSm2qto1JVRBuZ9xZk0Q2lXNZmVuHprFqs5FxkbpjPlkfLAAYRYX6InSByUDFz0rZ
	 SI0ZGJCvoMJAE9R4mSdBtieg3yTGDoSCM/I9RB/kNTCcxRnDRfWALbKpT0Q/+FUaQEy3l
	 DGwoAN3bjSf9KZNCQ8NMokSsDrB2l/aqiZbBgve9tEm2E9DXoSOP+uFSwaTaDGSdu7zG7
	 dr6auEFwkugjdjRmkY/jWvU4JDf4kFjF4gBaRC/nh9ohnsyn30pV7A3E+hY4cZ+AHNGdl
	 g/C8mUB/VQLv/R5n4aNlwcpeeGubEW+sfIXVJ2TrcJOOcn14NNo3PoU9Zz8+UujqPxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=fu0xksaj;
	arc=none smtp.remote-ip=35.162.73.231
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE27C606A322
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 11:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE27C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=fu0xksaj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798285643; x=1829821643;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=9LEsVj0nR6eEfgKsNQnvNsbozatIozSUaPD1qhYq07k=;
  b=fu0xksajqlvzOivYgYcDpJMvEjTZPTmC2va5fmZEbDewMbkf52WXm33J
   J1bVYlVewqZVPd2cjNRFdSMHt6Pc63fZvsAzJqr1n16psPPoq1xh/b+QS
   D+PGnrD12XLJKOCKlsb7LH2c9ccgIdoufsGkc+7e9LeD2x1K563trf52H
   uf491B+JvArHlEEnItvoVgjJw1wU8iNTl4yVgVPF3C4UmLKtKT/yWjteb
   NRbDa/dspdaC4LoZFvKKqKJH6Uu7LP1L1fnAIrDGNcp7+Rt28G6jMF2jF
   OZFBydMJeRObAHUlWAg3whQoNFoMliKjqZyikr0RhE7WdRELFsjk7ra3x
   Q==;
X-CSE-ConnectionGUID: RhHtctZzTnCFNnfQkwawJg==
X-CSE-MsgGUID: ZSDJU+rbS/qiZB87cDO3uw==
X-IronPort-AV: E=Sophos;i="6.29,128,1794873600"; 
   d="scan'208";a="38006576"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 11:47:21 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:21392]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.54.169:2525] with esmtp (Farcaster)
 id 7a8e891b-7b0d-4cce-9b60-92027f517d8a; Sat, 26 Dec 2026 11:47:21 +0000 (UTC)
X-Farcaster-Flow-ID: 7a8e891b-7b0d-4cce-9b60-92027f517d8a
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Sat, 26 Dec 2026 11:47:21 +0000
Received: from dev-dsk-saeedb-1c-bc53dcee.eu-west-1.amazon.com (10.15.15.233)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Sat, 26 Dec 2026 11:47:18 +0000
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
Subject: [PATCH net 1/3] ptp: Initialize sts for each sample in ptp_sys_offset_extended()
Date: Sat, 26 Dec 2026 11:46:50 +0000
Message-ID: <20261226114652.3854815-2-saeedb@amazon.com>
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

ptp_sys_offset_extended() declares a struct ptp_system_timestamp on the
stack, sets only its clockid and passes it to the driver's gettimex64()
callback. The core then evaluates sts.pre_sts.valid and
sts.post_sts.valid and copies the snapshot times to user space.

Drivers are expected to fill the structure with ptp_read_system_prets()
and ptp_read_system_postts(). The only in-tree gettimex64() callbacks
that do not are hclge_ptp_gettimex() in hns3 and
nxp_c45_ptp_gettimex64(); they return 0 without touching sts. For those,
the validity checks and the copied times are read from uninitialized
stack. If the leftover valid bytes happen to be non-zero, the check
passes and uninitialized data is copied to user space.

The structure was already uninitialized before the valid flag existed,
in which case the leftover pre_ts and post_ts values were returned.

Initialize sts at the start of every sample, so that each gettimex64()
call starts from a known state. The two drivers above now fail
PTP_SYS_OFFSET_EXTENDED with -EINVAL, like clocks that are disabled or
unavailable, instead of returning stack contents. The following patches
make them fill sts.

Fixes: 361800876f80 ("ptp: add PTP_SYS_OFFSET_EXTENDED ioctl")
Signed-off-by: Saeed Bshara <saeedb@amazon.com>
---
 drivers/ptp/ptp_chardev.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/ptp/ptp_chardev.c b/drivers/ptp/ptp_chardev.c
index dc5865e95f77..5b95b982dd28 100644
--- a/drivers/ptp/ptp_chardev.c
+++ b/drivers/ptp/ptp_chardev.c
@@ -351,7 +351,6 @@ static long ptp_sys_offset_extended(struct ptp_clock *ptp, void __user *arg,
 				    ptp_gettimex_fn gettimex_fn)
 {
 	struct ptp_sys_offset_extended *extoff __free(kfree) = NULL;
-	struct ptp_system_timestamp sts;
 
 	if (!gettimex_fn)
 		return -EOPNOTSUPP;
@@ -376,8 +375,10 @@ static long ptp_sys_offset_extended(struct ptp_clock *ptp, void __user *arg,
 		return -EINVAL;
 	}
 
-	sts.clockid = extoff->clockid;
 	for (unsigned int i = 0; i < extoff->n_samples; i++) {
+		struct ptp_system_timestamp sts = {
+			.clockid = extoff->clockid,
+		};
 		struct timespec64 ts;
 		int err;
 
-- 
2.50.1

