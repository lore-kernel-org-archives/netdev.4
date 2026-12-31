Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.42.203.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717730;
	b=BzT0XbhAQG3A1I8XyTJatwqoNbQVRlQzJ8L7MGxpw0xC1Qqps0mgZuI1F7uJg80QNWQK
	 Dl8CFY21QaA+bVty+7lLaU5muyJWJmN4NspXhcsJefXXc+XvSOHWSlb6/7tyIVRZFqRQX
	 u5KnGuqO+RelnldjgcvFjKCsNfKffWKT8JlBM713AfSHkmsoufiwtE9JSH/SFHA3K3XAV
	 G+04aI6DVcnxhVX6pD+tNIJnGM1Wiet5iApgj6WNBb+/sbLdFZVeNb+JSA1I/BUrrtvQ5
	 zw/wGJx1ozVcerOu85FiH1mbjWG1zWGNjGbnblnVaNk9JqdghGQm2PF2hFeF0H+LwPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717730;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=iGJVPp/Lo+MkymJx/UypLkLHTrOI6FVu2qmkTU9V00s=;
	b=x/PpCe9xZSh43xK9q0YGUYHmBTOVBxSxkgf06znKH9ONPPoK+qTWPn4aUdAKjm1px5vb
	 wk1V4FXBIUom9ZlW7yNKSElMgxQsdoqFRCSO2lJzO7Nqt2k+ME+rp0Z6LVh806Kv3lnEe
	 4Mte6BSwRi0jAmGRIy95Drar3Qf6x9ZA5c1GoNNCoEG/E9NpKBp5WrA43kFR/JG3NEqkH
	 +znL2wd406yfZZVzU9mIBYpw4EjwSmRIEgzYVNOjBz+Sr4T8PWwRmzzhsVimdcyjlbSwG
	 xXG/I/SBmFsS0r0+K4c8Gci8CW2/JsEEgqBNBntu+M6rM94JPtWa1b1Gq1jH9X20a0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nj6AhM46;
	arc=none smtp.remote-ip=52.42.203.116
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9FE606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D9FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nj6AhM46
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798717729; x=1830253729;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=iGJVPp/Lo+MkymJx/UypLkLHTrOI6FVu2qmkTU9V00s=;
  b=nj6AhM46CrCNqJiWWzlyjBvnYjdzehBGHd/c8V8QhEi90bWhBiYv2JIB
   0JIpAdIn8Ad57ZI2ojfiEw4MzPF9s0P7/OFtQiZxbXz/RdF375EkZzJmm
   cRYlMnkTUPBVSwxTBPlDLCSWwVAOQ5nVjeeT7T24oVXxYPSvMacatSHLM
   pqE5f9ncRo6R233FAtVoy6KM6OYSf5lW42todiMGDp5s32+EijxvNc8zQ
   iGbjmaS0yfu+lfYKWf56grnHlwq7RzAVynuhsWqdbRSypkc4ie7a4BvXT
   96FmIJf5vq6Cg3vCKTwW45IZ36f/CHxzOOXNwAVdRmYzE7ROkE/rX36vQ
   A==;
X-CSE-ConnectionGUID: wxdvj5wmQAmKC4ilW2CI6g==
X-CSE-MsgGUID: L3doLoWdSwag+GOHqe+Jtg==
X-IronPort-AV: E=Sophos;i="6.29,138,1794873600"; 
   d="scan'208";a="38564939"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 11:48:46 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:21739]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.5.24:2525] with esmtp (Farcaster)
 id b12e85fd-1516-449e-a047-6d1d1bdef4a2; Thu, 31 Dec 2026 11:48:46 +0000 (UTC)
X-Farcaster-Flow-ID: b12e85fd-1516-449e-a047-6d1d1bdef4a2
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 11:48:46 +0000
Received: from dev-dsk-saeedb-1c-bc53dcee.eu-west-1.amazon.com (10.15.15.233)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 11:48:43 +0000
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
Subject: [PATCH net v2 0/3] ptp: fix uninitialized sts in PTP_SYS_OFFSET_EXTENDED
Date: Thu, 31 Dec 2026 11:48:23 +0000
Message-ID: <20261231114826.3252519-1-saeedb@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

PTP_SYS_OFFSET_EXTENDED passes a struct ptp_system_timestamp that lives
on the stack to the driver's gettimex64() callback and copies the
resulting system times to user space. The structure was never
initialized, so a callback that returns success without filling it
makes the ioctl return uninitialized stack memory.

Patch 1 zero-initializes the structure. A callback that does not fill it
now makes the ioctl fail with -EINVAL, like clocks that are unavailable.
Patches 2 and 3 make the only two in-tree callbacks that ignore sts,
hclge_ptp_gettimex() in hns3 and nxp_c45_ptp_gettimex64(), take the
system timestamps with ptp_read_system_prets() and
ptp_read_system_postts().

The hns3 and nxp-c45 changes are compile tested only.

Changes in v2:
 - Patch 1: zero-initialize sts once at its declaration instead of for
   every sample, as suggested by Vadim Fedorenko.
 - Patch 2: take the second system timestamp right after the read of the
   nanoseconds register, which is the lowest part of the time, as
   documented for gettimex64().
 - Patch 3: no changes.

v1: https://lore.kernel.org/all/20261226114652.3854815-1-saeedb@amazon.com/

Saeed Bshara (3):
  ptp: Zero-initialize sts in ptp_sys_offset_extended()
  net: hns3: fill system timestamps in hclge_ptp_gettimex()
  net: phy: nxp-c45-tja11xx: fill system timestamps in gettimex64()

 drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c | 2 ++
 drivers/net/phy/nxp-c45-tja11xx.c                      | 6 ++++++
 drivers/ptp/ptp_chardev.c                              | 2 +-
 3 files changed, 9 insertions(+), 1 deletion(-)

-- 
2.50.1

