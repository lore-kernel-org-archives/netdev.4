Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801739;
	b=olV7d7Pr4Qsqqk+AakyAxjaZ84MV0LlFVKuw+b+wXqNIEgHz7E1lvxgITSX9HjUFdUW/
	 1OhOB+HtVHWtxYsEJcB8euIGSLzshDTPFJTp7uO/s54CfXLTYYdbsu7bKwneQ/peJlqbH
	 gPpZIS/GvVKmOulbiZ79UmTfUnC88w5MDlzxpqFJPX81bnECS6lVgfUyoYmafJLQgGE35
	 1rk3kS3rAWSNCLnOTcYVLtI5/RGqT9qDGBLlw8LKRJvkVHY1uxrKEw7jhZjist0B+Qpx0
	 aXoPn7t4Bv9rOgOEnFBybv4vcog3yKJfBXWn9yFt/da/wwZ9TjF7oEEZSALDfVcl17Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801739;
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
	bh=g7hOwFjSywFzvZdvEYK0EyJggXRg7q9H25F0V1wWsq0=;
	b=D0Sz290+3zFi5N7AtE9VGdB7QF+oVRaxCAs+WG4v0uiOhL285kynmWjrRrIPpsZpRhWL
	 rPaYdeXe4gQ9hnXnAVN9QWsaPakX2Mv7NvaiW0ku2b3BEDw4UoIxxgZG8cg4WzopuE44Z
	 pXDZcQ+fjbeGKbWd7Puxn4Bn5dW6pY90MwSj4IXiCBqDQJshRGrtGz2w2YjeAkpXAO08K
	 Di1nj34rEjc4s6OoLLlypKg/jqhL1nZdXTCEzhIHMAHGR4tUDEZKyAn+jjR+4D6CUfLik
	 y/oi/XsYJ277W0aTq3k71DL1RsxO7PtpaxDVaj0kLYvfiR+1WEQEeAvqvVZogn6ld2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uoClF6rZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.28
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010028.outbound.protection.outlook.com [40.93.198.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115E7606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 07:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 115E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uoClF6rZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u7p8p2b/JtDXo8d4+SSJKYGS2dAiAWlw70CC3RTlccSSusq1BqGNQhVOSLjN/4yCeIKTOX03SG8DOUKUPAkoH36A+GYqxBKHApdHj1pWBC6aBllHtmJAKZVCGbeyzeSBU2kRcugMWUB80okr8gVuVsMyJR2UosY/mJh/z7YgG9fhXeNbR/tJR9oZEejpaFizSFYLTsTs/2oxsbNPYyv67HLjav54Dc8pHTsmwaJYovcOO8RPpV3ZoQQpDLBxcVYJxV4HS6tdx4QbaA0wa7hdq5+A0VA4BGMdrhaiQvtxW+b+3xtZAXcAY4lHjDr1MGvirDZxzsf/5iG347+/ybyV+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g7hOwFjSywFzvZdvEYK0EyJggXRg7q9H25F0V1wWsq0=;
 b=gYenpb9jplQJy9O9DZI2xKvTFlI5qmNXLBgfbu3oB+dRNol7j9bUwbllcOhKjp0HQjqXxdUsz/ZqDmvFiZrZ73b9Ow7WMopVrkUQjEw1uqXnyhozwXTlXls9bI0/50D3jo3cat7oA/IUfF/mERavQ31WWhpJfl1ZS33XWpbZ817194uv2FnHrTVI+g/cHd78bCIhjJ83KAGNtY2qXaIbUGWC/GDQ6o5iSSELAGzlrSMs2b2AXR+blMzoO7lRQJLf6X58Om6TzrBz8lkGpcPPyMqg7N5w3SxGyaoAWlkNwlmSc6rGlsO3Ft9oHkDGCc8LLFf6unM/dw1DTwwmgvvEhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g7hOwFjSywFzvZdvEYK0EyJggXRg7q9H25F0V1wWsq0=;
 b=uoClF6rZxpZ0JT6hBqO1nCdmVmLKwOw2GD4J2uyOCBpQb8Nh9Dnbn4bDfaGDJd8LlaEyt6BgdBnmoWuYQzh3tJVYuPw74Iw5X3H6Yc4eYPNplulT/STUbgnxlpPCTQUokZ2AxiqbEhLiAS2jfZJY0mGVMn/joP7cR7tyTtDXt+w=
Received: from BN0PR03CA0008.namprd03.prod.outlook.com (2603:10b6:408:e6::13)
 by DSWPR12MB999154.namprd12.prod.outlook.com (2603:10b6:8:36e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 07:35:35 +0000
Received: from BN7PEPF00000092.namprd03.prod.outlook.com
 (2603:10b6:408:e6:cafe::42) by BN0PR03CA0008.outlook.office365.com
 (2603:10b6:408:e6::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed, 9
 Dec 2026 07:35:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN7PEPF00000092.mail.protection.outlook.com (10.167.245.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 07:35:34 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 01:35:31 -0600
From: Sanath S <Sanath.S@amd.com>
To: <mika.westerberg@linux.intel.com>
CC: <westeri@kernel.org>, <YehezkelShB@gmail.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <netdev@vger.kernel.org>, <Basavaraj.Natikar@amd.com>
Subject: Re: [PATCH v3 1/4] net: thunderbolt: Fix race condition when the link is torn down
Date: Wed, 9 Dec 2026 13:05:07 +0530
Message-ID: <20261209073507.2049176-1-Sanath.S@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209065936.GH210128@black.igk.intel.com>
References: <20261209065936.GH210128@black.igk.intel.com>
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000092:EE_|DSWPR12MB999154:EE_
X-MS-Office365-Filtering-Correlation-Id: 2dbc0756-caf6-4b0c-8352-08df55c702c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|82310400026|1800799024|36860700016|11063799006|261009223027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	L00azK5IqqNS+zuyx/7Md/a/ZCPCEELcv8SQLHTPYJ97PqRHN0YHVmZ/GG0wiuCcaEKuRWod6xvwLsNXyJu94bR9q9qo9wlSI1XzoOZHXpzM/wC/KeXnH1z3yWMmmJXU74sy5Ts6fTfn7+HUwIvia0iyS1wfjB5kk+u6g50183maq5kA490qdl+c2y3a1C4a1J/QqVcqA/bDWsxKdbiVvtL1/iBl8OyWpr71RUYTr840PGK+VGuHXyvIM0dEj3wax94eMQ3Ia+X0SApvTKWJHSF6paP7gHt3d9WBUZt1cOwbQx8QEsBzopDngODZ4vFdMjcvi2k28ShgeRSyBeBRtMknF0AJdGAZcDW4ZrJyYU74/lnMc7IwUlmIvlB2b3rr8mnKMtM6WjtKHbLvU5Mn4ibqRFPVKSghckgEtLxfcN2IS1yKuOpLKhh4CgxyoJh/Rivgsk5Gyvkw6wYemYhzC1GMkb8ADGGdkJNkyvYXWYA67WBkJI4IX6qR0EeBo67DVQW9GQi1mMxUDxKV9Mqbt2XAxomy2ysm1FS1nJh6EdybExRFZMe5948uHDNIQ67o/rIC4L0y6bTLXr0sL04zuirnW6PHtR/jMJ7W5rTwD1UMMDq5PuHcmc095wYwvy/YGwIcKObGkE5dv62ApT8Pkt2sWSFj4PYqqJhuZyHANRp/blYxBl8s32FAHoHcMDjoDr+aDNtCRyWtu4VtVMy6Jg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(82310400026)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GesMSH2LtF2DimJYC/hoPfSXscf46szwirG2dFqWe8oIKFdfZOMWGpiTtOSHvu4il9EgWSaEfxc/VSHhfl56MJ2v3Jqn0seCvZnmcnKuMgx8vVhZWsXqi/5dd+bGpZhSIZ9sBgCaJ+lsnaeY2A7U895cJU4YaWKMmj+8IbARJ+ke8ps8BNQz1T9N8aQcqyNHu20gGefa7WWvZMlUzlUPOwogZWYV7iOmAE4qRLoY16qEhhK4jProhaEzKuwSm5co9JSEApvg53IJ2kBZlNrWQm4qytaIy+IRSLKfkSh4M9v7je6W6ZgWoEYD08csnkrJL699EJxfbBJOmZx+Z9BjfKliZPA1X3MlQTRMtJjjrvHtIcCO+QJoT9luSd1ZWyo7avx5tNvAfn5GNtGt7pEwXp7VqpzhEguyf0LgK0KtM+eqUA3a32oVDFmoIcWoDSSY
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:35:34.2495
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2dbc0756-caf6-4b0c-8352-08df55c702c0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF00000092.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR12MB999154

On Wed, Dec 09, 2026 at 07:59:36AM +0100, Mika Westerberg wrote:
> Hi,
>
> On Wed, Dec 09, 2026 at 12:10:38PM +0530, Sanath S wrote:
>> > [Severity: High]
>> > This isn't a bug introduced by this patch, but does this release block
>> > still assume that net->remote_transmit_path is the HopID that was
>> > actually allocated?
>> 
>> This one is real. Seen on two AMD USB4 hosts, next-20261204 + this
>> series: a test build on one host sent a second login request naming
>> HopID 13 while the connection was up. ifdown on the other host:
>> 
>>   ida_free called for id=13 which is not allocated.
>>   WARNING: lib/idr.c:594 at ida_free+0x183/0x220
>> 
>> and the next ifup:
>> 
>>   thunderbolt-net 1-2.0 thunderbolt0: failed to allocate Rx HopID
>> 
>> Only reloading thunderbolt brought the link back.
>> 
>> How about remembering the HopID that was allocated and using that one
>> at teardown? Something like:
>> 
>> 	/* tbnet_connected_work() */
>> 	mutex_lock(&net->connection_lock);
>> 	...
>> 	hopid = net->remote_transmit_path;
>> 	mutex_unlock(&net->connection_lock);
>> 	...
>> 	ret = tb_xdomain_alloc_in_hopid(net->xd, hopid);
>> 	if (ret != hopid) {
>> 		...
>> 	}
>> 	net->rx_hopid = hopid;
>> 
>> 	/* enable/error paths there, and tbnet_tear_down() */
>> 	tb_xdomain_enable_paths(..., net->rx_hopid, ...);
>> 	tb_xdomain_disable_paths(..., net->rx_hopid, ...);
>> 	tb_xdomain_release_in_hopid(net->xd, net->rx_hopid);
>> 
>> With that the same test is clean here and the link comes back every
>> time. I have it as a tested patch on top of this series. Happy to send
>> it, or feel free to fold it into v4.
>
> I think it can be a separate fix.

Sure.

I also have a small series for a few other issues we hit between two
AMD USB4 hosts: the use-after-free when thunderbolt-net is removed
while a request from the peer is being handled, the Tx path not being
quiesced on teardown, and too short login requests.

Since you are working on v4, would you prefer that I post it now
against net, or wait and rebase on top of v4 once it is merged?

