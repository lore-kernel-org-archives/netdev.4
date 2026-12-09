Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796798458;
	b=qvKQludAgFqqbrGNJbyRsqqGc+rCzyxLYr3GTQgJ7APm/KrCI1OZYGdjtv0MlGTWq87I
	 TWDxfjs3DGmTriWs83pXLi+SUpvgh22wz+21Z8QPLfgSVpawL4o25RG/0ha8jeQcU4s6v
	 JrLj7fGnGA5clEHS5sL22WGg7ISlYk9ek/4CZwiqBssJgetrnoYfEBwdsx/m3V1XliQlU
	 Ih5pG79g/C+/FovhLL5Zdd/DF+SyM55MI65TyelZ4zpiyA75XjRruqusW2s1pxczhwV2E
	 qfXhPj0t47bXxMnkC2rW6pgHP9XLvYAWaRBdwz/wyTDDLnCAI1BPz7V3qtZTtlKkzUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798458;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=sG5CrFe+9Sok3h61sZp/euiMdlYv4n7ZUz6m7Gn9YHU=;
	b=HoKfkowXVG8QVOnGS5RenycPdv455sf72sVhffdZu7lRNVLX58sLGkhpRFCfqunS0An9
	 cht/o5+VfOZDUiZ1NpXZFuPwOUHeU7z5AToRzUFtgYcthy4H0GEl4600F7uPpUGo/zVEP
	 an5al58oYuROYqRgviTZjNQ4xGCUNczud+QRbMBkrZQ1HW91RaKiDUyw/VQ5D7N0CwT8P
	 2Xhth9C8XghrCVCAQbGL/2dWTf93x7Shdktg5K2F1SW38bHD6vtezCQ5Py6LsREw3oNBP
	 bCMcQyFziYkzaASMDiMjXns/VnFxmmtBJ435AnGwwkw0H/eE7KifQ8AKDrbtz9ZQFMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NzfWl9MQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.69
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012069.outbound.protection.outlook.com [52.101.43.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BD8606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71BD8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NzfWl9MQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y4AKevFL1FbWr7NLS2YZexxC/rDsnwWx7Bdjmm6fE/9qIIJ4JCDC0+gz5v4qSqufyuOjpk9WiGsyhlRUVQAe+z4y8u6APX/LfMWzVIhd8BZpJy/38XC8EMAubiQBCNkasHWdvUgqdmGZgHODKb/p7PQiTB+wbLQergtQ6iMX/likZ2rLTJVGALZB3sXWR9+n4Pu1jr0Rj6jLukxsKjX+tRxVg7V5uR0Lm0OZWUviG7EMJ4q8RKi7OfGAoTrtqDdCLGcIIW13hh4E43Nr4va7ZQ5nrkASRNYHoEKitC8l2qPJtYnd88IqUvXSfIBYRmhoASORN+5pF+VerHXawKOm9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sG5CrFe+9Sok3h61sZp/euiMdlYv4n7ZUz6m7Gn9YHU=;
 b=s+qswVAdyQA9jzV6GDAJnTsIV3eq0lkQc72G69rmmSMXFEClQjnyOr/lyFWvZnYz34QKsNAK3RJuo+Q4wAx+dnkc/+GN6/15RnQX3qV1SCoU64MaWgQe0IQPIJtJHRMQ+u2MTGVfGMtxWBFQmsb8xokD0gFr1aMFqw3KYBD0Gp4BlJlZ+iRsW2n3BRD9A5STV0JIi3IUe5NaF6lL8zJHmodpXioW2vdPOVMVmX4YAWIvDnBreLQOQhtXFEume3rqpERRsls2lRV+cdkunOCyTFBZfk10HGQmTgtzoyCeDcnblwXsvX+9/qyIF8ZMVuO+uK1ycJwA2l1ri3dFWfnI1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sG5CrFe+9Sok3h61sZp/euiMdlYv4n7ZUz6m7Gn9YHU=;
 b=NzfWl9MQaatuLp9bQ1nqveUL5FjNCn42LUJzpBk81ZUWz7KsZNNtqgShmo4gv54nC0qeytIk/Al7I6LFkYJyr3595RxFKX79qSY9mg1azn7HBNx5O3SiHbG0b9/ZZvSaR7VCEW64LUYo/OjqZbpapEjWIyysZ0Sw/1P2dRmKswc=
Received: from BY3PR10CA0006.namprd10.prod.outlook.com (2603:10b6:a03:255::11)
 by BY5PR12MB4114.namprd12.prod.outlook.com (2603:10b6:a03:20c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 9 Dec
 2026 06:40:55 +0000
Received: from SJ1PEPF000037AF.namprd03.prod.outlook.com
 (2603:10b6:a03:255:cafe::6b) by BY3PR10CA0006.outlook.office365.com
 (2603:10b6:a03:255::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 06:40:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000037AF.mail.protection.outlook.com (10.167.244.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 06:40:55 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 00:40:51 -0600
From: Sanath S <Sanath.S@amd.com>
To: <mika.westerberg@linux.intel.com>
CC: <westeri@kernel.org>, <YehezkelShB@gmail.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <netdev@vger.kernel.org>, <Basavaraj.Natikar@amd.com>
Subject: Re: [PATCH v3 1/4] net: thunderbolt: Fix race condition when the link is torn down
Date: Wed, 9 Dec 2026 12:10:38 +0530
Message-ID: <20261209064038.1771630-1-Sanath.S@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179612746262.3146.10789958014998165383@kernel.org>
References: <179612746262.3146.10789958014998165383@kernel.org>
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
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AF:EE_|BY5PR12MB4114:EE_
X-MS-Office365-Filtering-Correlation-Id: 500d8f0a-4af2-4568-9b82-08df55bf6052
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|1800799024|23010399003|82310400026|261026140227099003|261022075727099003|261009223027099003|56012099006|261022105027099003|10067099003|261026121527099003|11063799006|18002099003|22082099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	ZBggPXIX5LeLcYH6ewlyx9e8kHS8GVsHsklgcTHLjq3mmeg8Zh1bo1G3PgeFxqESqElac56oXN6gj54aNIbPs9bCU5EVVRm4M52jQIvROO7Gkjn4oSE3L8qXf0bDnMNOTeFpybNQ7fhhoEexIyE7/L7pU7bOZToMbmSneX4ukzmGJoj2E76oErmQFAN+AnBca9HnlCJesWlut4RtEVr/y45yCv7i3vHQkKOwn9fx3U1b5IIIi3Fku+7eZbzB2EnCtrlA9B5wQN3NFYpF1AA96ZVv83zVHnQo/3Ip1fti8s+qM6w0PvY2iYSQq4a9ZSxx33TAHnNpxS0Bb0dO/UBvk5OwsTCo/h54xsreSBuHHS3k2qDaGZCd7J7Trn5Z+y/ucaZrdYugIjpMMoyB/aT6otTJSy6vrywZBtqmUlQ1WPHR7BM6WGJH0hyFlE0ixqacqWqyXVseFKQRBETXQCEEaran85KyGkNbifF7ltsfm1t1+AnPFAZ8BrdPQ8Cs8axPwbK0dutLmXZgCHeiGXHt8gX6kgB9Y9Yv3Zyf/5tzPu3p+aiWUmCl4uU48Z4FparYR8OPtPT3+xjOeZS6F+p4htBg6htPUE/a66VBDXJm4gLLdMsf6RVnNemoCP8CfKO4qibtWWueLBtJHkiqMZs/Pf080luOoyw+3SgwkfkbQH8a77GPK2+YgE2cYg72dhp3Icv6npzchJChUpalR2csJg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(1800799024)(23010399003)(82310400026)(261026140227099003)(261022075727099003)(261009223027099003)(56012099006)(261022105027099003)(10067099003)(261026121527099003)(11063799006)(18002099003)(22082099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ozkoz3H5C4aFAElGNMUsggWhmUyTNbghTXsx52PdqzzLeBbYNJTMR7Rb6TjgU5m+VDZuA7XRZ3jB/vggn6FzI7YTS7Qh1K5jYwIBKfL9iWz9TW6Uf1J8XLUVj1r82GYmUl6/1DB7h872GA9dtXdyCUnGvXRePwsWShBlsSe1aRNzn4HqbQ9hCRsl+QRPHhm5WPDeirsWBZUYXICX57t5vSr+nB8UgpYtEi+1nmO/fMC5DypI++hwII5qlLUZb+dO2m8Y9N4zxYvSYmdsnsOxbUALZlXsYfwNInTQbNuSYe7UwUru/fSeshr7bxhwaeCrOyXssMa6GCI5Jxt4fAUlPd4v68O4SlfOR9Kb0fKN7+NjxPlA4IQcB+8NLOR2GBzvZkU9w2JMyZRl2aCnCURlPBISGv8RCR0mMXmUEXvfw3x0nRGBhdKQE2nUBO53nV+/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 06:40:55.1688
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 500d8f0a-4af2-4568-9b82-08df55bf6052
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037AF.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4114

> [Severity: High]
> This isn't a bug introduced by this patch, but does this release block
> still assume that net->remote_transmit_path is the HopID that was
> actually allocated?

This one is real. Seen on two AMD USB4 hosts, next-20261204 + this
series: a test build on one host sent a second login request naming
HopID 13 while the connection was up. ifdown on the other host:

  ida_free called for id=13 which is not allocated.
  WARNING: lib/idr.c:594 at ida_free+0x183/0x220

and the next ifup:

  thunderbolt-net 1-2.0 thunderbolt0: failed to allocate Rx HopID

Only reloading thunderbolt brought the link back.

How about remembering the HopID that was allocated and using that one
at teardown? Something like:

	/* tbnet_connected_work() */
	mutex_lock(&net->connection_lock);
	...
	hopid = net->remote_transmit_path;
	mutex_unlock(&net->connection_lock);
	...
	ret = tb_xdomain_alloc_in_hopid(net->xd, hopid);
	if (ret != hopid) {
		...
	}
	net->rx_hopid = hopid;

	/* enable/error paths there, and tbnet_tear_down() */
	tb_xdomain_enable_paths(..., net->rx_hopid, ...);
	tb_xdomain_disable_paths(..., net->rx_hopid, ...);
	tb_xdomain_release_in_hopid(net->xd, net->rx_hopid);

With that the same test is clean here and the link comes back every
time. I have it as a tested patch on top of this series. Happy to send
it, or feel free to fold it into v4.

