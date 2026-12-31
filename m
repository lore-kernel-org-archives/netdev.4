Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.83.148.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717735;
	b=Xoy7fMkigSL4lv72UIWsTL/BVHzJQx7U/B0BqUEvfhhkUPiHfdBDNTq5BzRDgRRR68MW
	 R2SETiieEf6e7NLzGwhGWvyuqIxIpb9HcK+MeGI7ifGXSTS5UunEDwAv8xazHUivjko1h
	 0OJnY25WRk9bYEkjQSy8op6TcyFu/yXPaGY53nzojwd820wgENrAW7s/Turqoj7N33DoH
	 NGdkYSr8Io1UbGe3HiRk667koIOiqZfYSSwuYEA/RMccnGSNv2FMsQDc9h+iE75kslZc/
	 ku1wrK06Gg5vRr+YkVlMXo31ynrO5TP/qIrPvb7CPh9LY+alfhHX4ohmMkjLmMYs8gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717735;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=2P3Gt/ZBc4p4fHm47efsqzdss3yEwXHfLlG+1pUngO4=;
	b=hggxOWDsG1AfRPzB4za6YW/i/PMvd0q93JnEPBL0kpT1mewR306hQXkrRXmmyZE+72q4
	 XzIdzzA1MSRdytvMScE3ECae6x3t+ShmYuCkafR9STyaF7dFL+c4NvJAdn5q1GTbtio8q
	 ik2RgkmhLG6YwzvLVba8pdy6DgbWX+R3sk28jv2N/oIp7F6FKEInOUb9V/Hp5bFnU+1LI
	 c3vtb2pLrpgV+R80DJZ4Rixyrr/DKKnB+JxoPqiWWFckXCNbeWs7HHJ/82TSF62tRzWEm
	 RhcYlr5lgum+D0HXw7t2ivbiKWIBvx/mJqDLAXKruDbyYB74VsezIaJ2dOxKifkr/cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=SF7h0Cb1;
	arc=none smtp.remote-ip=35.83.148.184
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A5D606A684
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A5D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=SF7h0Cb1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798717735; x=1830253735;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2P3Gt/ZBc4p4fHm47efsqzdss3yEwXHfLlG+1pUngO4=;
  b=SF7h0Cb1FewLN/vTZqClNrgnCb6fdTs8BUrcz6db2CtRE99MsFvJE0Jy
   48Ul85NPlyc42lQftN+vPA1+3vkRjopfNHEqxESpz1ZArfU/iw7Upgp7m
   61viBd/4wC0zX2YeYnaVFf4ydTeyeW0xV3s5SiWqw84nYg1yBKh+KDlO7
   jgO5cQJWUK6+yo2VE2wsYV095Usf22BSw9T6NRRAlIGI4cHFUaZaH6dF6
   qwwDxbVg+SRY33jDqEK2jWVqWJ5AKY2u/bp0ZTAmLGAZY2XZ1fcKzgkoP
   n5q+wmBSDCAq1ZySIcCdkqJD9ATO7tXvmGzYSIId5jH5vrYipSeilJOkD
   A==;
X-CSE-ConnectionGUID: ccNsvlMAQaGQtvcc6wQZ6A==
X-CSE-MsgGUID: sYG3Q543RCirDrrxFdWxuw==
X-IronPort-AV: E=Sophos;i="6.29,138,1794873600"; 
   d="scan'208";a="38304824"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 11:48:52 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:16946]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.171:2525] with esmtp (Farcaster)
 id 8a559ac3-981c-4f61-96cc-f598c3be2120; Thu, 31 Dec 2026 11:48:52 +0000 (UTC)
X-Farcaster-Flow-ID: 8a559ac3-981c-4f61-96cc-f598c3be2120
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 11:48:51 +0000
Received: from dev-dsk-saeedb-1c-bc53dcee.eu-west-1.amazon.com (10.15.15.233)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 11:48:49 +0000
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
Subject: [PATCH net v2 1/3] ptp: Zero-initialize sts in ptp_sys_offset_extended()
Date: Thu, 31 Dec 2026 11:48:24 +0000
Message-ID: <20261231114826.3252519-2-saeedb@amazon.com>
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

Zero-initialize sts at declaration, so that gettimex64() callbacks that
do not fill it leave it in a known state. The two drivers above now fail
PTP_SYS_OFFSET_EXTENDED with -EINVAL, like clocks that are disabled or
unavailable, instead of returning stack contents. The following patches
make them fill sts.

Fixes: 361800876f80 ("ptp: add PTP_SYS_OFFSET_EXTENDED ioctl")
Signed-off-by: Saeed Bshara <saeedb@amazon.com>
---
 drivers/ptp/ptp_chardev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_chardev.c b/drivers/ptp/ptp_chardev.c
index ce344d9e058c..6b3600926d40 100644
--- a/drivers/ptp/ptp_chardev.c
+++ b/drivers/ptp/ptp_chardev.c
@@ -384,7 +384,7 @@ static long ptp_sys_offset_extended(struct ptp_clock *ptp, void __user *arg,
 				    ptp_gettimex_fn gettimex_fn)
 {
 	struct ptp_sys_offset_extended *extoff __free(kfree) = NULL;
-	struct ptp_system_timestamp sts;
+	struct ptp_system_timestamp sts = {};
 
 	if (!gettimex_fn)
 		return -EOPNOTSUPP;
-- 
2.50.1

