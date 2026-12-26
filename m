Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285639;
	b=XCos/LL0iBYdrDgX/QgSoPwidvgZVq9/Z7GrJhxpaLORRK0qyW8VCU/obekzwHlhR39c
	 8cPLZmpqbBneSAGN6QLZ7DoRhbQJfo8lptbTjyPMzaKhND1ztbkAZ+7dkj1vO/FaczZdR
	 u5gzIl26kKFjJmiDsehyB5aFH7r4D9rTbZuopzgdidxp3rD5IMJQUNnfXE3E17lHmO+aH
	 O996XQrDuSbiC6TqR4BkDVnX8xKKxMXPh94iBL40Usz8JmSwm4NsEZiKOUStOFUTzTMOs
	 jICQZmAMOnAAf3plivzJbgw8uf4DFSIm0MnDKoB/etzdMP1Eoe2w6iaTy73EYQg3FEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285639;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=58mI5uMlEknyPqzK1WKkKGE3CNrzroGsrIqxqgWBf1Y=;
	b=RfPjXog4vcnJd8CBMkVStElkP9xxfcKOnENBhPbNcxomKvQMIoOB+ouVPniPs1UqzL/A
	 MekQT4i/q2euQYIdK+Mid7M6dggBAfXvPVOuB3djiPglY/dDnDUgfmzl5f5t0mhGqIj8W
	 kPxR+QjmygEFjuZOrh7qh5njuPvTBGp1tFsj/e46YxE2ZnLB4SqAftTZaFqzJkhJjG3NX
	 ccWIB57ExPuwBggbJeJmz4nYzYyKXMTJJ+/1KnXu0CRi3EyZS0ar+qdbKcNRkfGcXAhCZ
	 LRAj0IE4O18xjEVstmsjUedUkj7jRCmnjoVL+1eHQnCUkRRkjSAYbpsKL4g8jlFQu1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=EMLOPIzm;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2E2606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 11:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E2E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=EMLOPIzm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798285639; x=1829821639;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=58mI5uMlEknyPqzK1WKkKGE3CNrzroGsrIqxqgWBf1Y=;
  b=EMLOPIzmzJnTEDMxrtL7laxg8g51Vt+/jHRtU84a9GLPzi1DW7GV8nD5
   mMbFOC7UD2qK+NzYKTtDoA4uZVtuRlo3aE/tQ7pImNIT28UMYQFryAntQ
   n9CClmvp/7TDidHJEfJ6gY3e7UteJG5UcDDeqi62BgDiZcrMaC5DF849J
   Rx+cItiAyhawjSU3PykWtK2Xr4N8VVnQo3zzf0Bu5aaYb/MrRE82sAJCE
   WUxA7kxmSvgAEfAW0M2Xd88VTES7P7iYFO+F5ZWJ6l4rO6H5S9NKfy2BT
   UmWhACAngqIHwrMRr7G53U7HmlmDO3pmRetgba+DPagTEK5l0nWRnNWZs
   A==;
X-CSE-ConnectionGUID: qfVUF1fnTcuNWQxENWmhBw==
X-CSE-MsgGUID: 7L1C31RVSwGRMY/HAlzm0A==
X-IronPort-AV: E=Sophos;i="6.29,128,1794873600"; 
   d="scan'208";a="38099727"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 11:47:16 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:6899]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.2.79:2525] with esmtp (Farcaster)
 id 68e2ae0b-2a87-4881-b3cb-b929c5ece21e; Sat, 26 Dec 2026 11:47:16 +0000 (UTC)
X-Farcaster-Flow-ID: 68e2ae0b-2a87-4881-b3cb-b929c5ece21e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Sat, 26 Dec 2026 11:47:16 +0000
Received: from dev-dsk-saeedb-1c-bc53dcee.eu-west-1.amazon.com (10.15.15.233)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Sat, 26 Dec 2026 11:47:13 +0000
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
Subject: [PATCH net 0/3] ptp: fix uninitialized sts in PTP_SYS_OFFSET_EXTENDED
Date: Sat, 26 Dec 2026 11:46:49 +0000
Message-ID: <20261226114652.3854815-1-saeedb@amazon.com>
X-Mailer: git-send-email 2.50.1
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

PTP_SYS_OFFSET_EXTENDED passes a struct ptp_system_timestamp that lives
on the stack to the driver's gettimex64() callback and copies the
resulting system times to user space. The structure was never
initialized, so a callback that returns success without filling it
makes the ioctl return uninitialized stack memory.

Patch 1 initializes the structure for every sample. A callback that does
not fill it now makes the ioctl fail with -EINVAL, like clocks that are
unavailable. Patches 2 and 3 make the only two in-tree callbacks that
ignore sts, hclge_ptp_gettimex() in hns3 and nxp_c45_ptp_gettimex64(),
take the system timestamps with ptp_read_system_prets() and
ptp_read_system_postts().

The hns3 and nxp-c45 changes are compile tested only.

Saeed Bshara (3):
  ptp: Initialize sts for each sample in ptp_sys_offset_extended()
  net: hns3: fill system timestamps in hclge_ptp_gettimex()
  net: phy: nxp-c45-tja11xx: fill system timestamps in gettimex64()

 drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c | 2 ++
 drivers/net/phy/nxp-c45-tja11xx.c                      | 6 ++++++
 drivers/ptp/ptp_chardev.c                              | 5 +++--
 3 files changed, 11 insertions(+), 2 deletions(-)

-- 
2.50.1

