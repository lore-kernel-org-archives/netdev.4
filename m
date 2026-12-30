Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798624415;
	b=V4YFJkcsSHu1pvTjMyDvJXodFopGctLdud3y2bbZj5OtIgG8qwK4vwAHtmao7Kz0Yhf1
	 S3d/VDDS7AP2ENScsJPYmq6CzHk60dk03AMGz90T3T94lAa3s3KXECPiCqUnak0iE43BR
	 pS/CD++93M26UOBLT1uI1Mxj4gDPlIJs86iGqZif19ATL4YxQuOiZ1DzFrlb1TZ/jfMEJ
	 S2u+8JpzcrERAMvbuBSsjmnI9e8YsJc8YUUGsAgE/7CRv8Ni9ZVzHiYpTFxB6wg6wUb4m
	 Darhz6aumF4HJA8nHNx0XDIyoqYJGEWSO6ByqizrxdgLc6uhAWg0xty2347cCy4lPqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624415;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=twRZGu8l7grj0P0fGD2ML9lTiRRFrasAFhbhVDYhCgI=;
	b=VkYJVIc++qGQ5sQVV5sHaMpt4JXKC3Fdu82v7wkgslmgcWF3pj6qcTdo6VZ000mKKtfi
	 GK0VAY2es2R5guKBuQR2bRiu6eFis7Ikj6QOF9n1lPJh79bJBjsEuymYa7nu38LHa+jpx
	 oBdTEFguPGuKchNsedYKld4YPU0UsrmGNfV1SzGTB7QEzybrzt0jrMFQeNLytgKmmw4q2
	 +mLQO0c1g31mgj5RjlNQlyky94Bf7v8mIwjNAnGlpfXZOn2FVMgBlBl/LhZQqGj58kA2a
	 1PAabicq6U+ul9h8uzwxSkBSYd7WbovwW3g6aXWKXHpYeo2Q22lXwSNOUMyud2heSnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=jfjcOg59;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=hjwUTNCg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C94606A685
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C94606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=jfjcOg59;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=hjwUTNCg
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU9DYAa3245901;
	Wed, 30 Dec 2026 03:53:18 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=twRZGu8l7grj0P0fGD2ML9lTiRRFrasAFhbhVDYhC
	gI=; b=jfjcOg59+3V6uhLogPfW02o/LZ2POJukjV/dMaeGGLyuUAFQwcRoirkN1
	YUc3Qipifplwl/VjEnElNy6psyQLt6VRWZ61woMz0fwbMg7Tx4xhOc2bOU/10wnV
	tZIG11WxOAJmmS93XuKj0/P9qwUl94nMEViaAp3P768KQ0MwVktNV9OQh5pHWL+z
	QP3GRXZuaGSEe6eXzLLGSdF9qYoiWucf4cQ49JuSGxRo25RXSvBnlsxFdBsqT20c
	r445OMG//HJEvL9MuTOJFq5/oIxgupFWLOkmXq7RriTofShhusf1kpk5DvounQAz
	2LkAp1q9uCzqcy+XKkDoyzyrYUa/Q==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011070.outbound.protection.outlook.com [52.101.52.70])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jvy4xg4fv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 03:53:17 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J6hIRaB/r4GBbPGepgH6qFjyLlPrmD6TKWdq50lGJoB6kCjwkMgEwIOod+foTYMs92zqnwegx6cX9dWUyPkpnAmP67jK9dA0dycrwCgmAEncjXaj1W/7dG2XF2dvIy46Fzr8hjqYHtxisNv9VC3mcE9GD1E2YSxmZ/dtFNqMttEHtc2zc414siHHjN54Iz8kSMMcvwQUzyyVCaGCnZa5oaEpxB+Pjqw3Sh/7ODKsVa2riz2IGO5i61LCbA9cDXER8c4gcuUpBo6a3TfOTOIXNeUkj7LHV0b7nbR7wDq6SlPri05WANgFCMIH2VlWFPbPdHOEL9jVdFQPAisV0VDGbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=twRZGu8l7grj0P0fGD2ML9lTiRRFrasAFhbhVDYhCgI=;
 b=ZmUXUmQqarftfbAAU81scjXg5TcTo98LvGjujQCQQhb921YH02VLaAEePkYxT19v0Ga1Lj87WWF1PYQiNiTBOJjegezMldbuvtxSZUIks70PGpsgiyBooyLc+P5dPyGuKcLcIbSMKUMpqMu0hPf6Bm76cDZPqHymcpJBEN3xWdZUnSI6gkfVeyVbB0NbmFts0p5tf3Aj99TCcpzvliDLhDgIHktnv5VlZPKclzxMBzFr3mc21JM6lnZxs6X5ZGdMlE045N2Av+zO96C/3tsV1pezb+any5stMT7Kk4Vgb7GKxEmOZXHNLAaxh/QW3cwqwjRSSsbs5F/z+/+TDe3E+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=twRZGu8l7grj0P0fGD2ML9lTiRRFrasAFhbhVDYhCgI=;
 b=hjwUTNCgSTT4xBnAFOLrEizv8BL34jIOpbBemT0vgnL9Qgl1Vwd0AXgvNQ34StyKT9zQ+xAMgs7Dv9RzvKupVsduXhT3xsifu5ZkwSv6uv7MY2AQUsaBJHLqPZBYyEl4O+pSEnkQJOdDlXJQGR0k30w4987I8tK9cdr2jqEjNfo=
Received: from BN9PR03CA0450.namprd03.prod.outlook.com (2603:10b6:408:113::35)
 by MN0PR10MB5936.namprd10.prod.outlook.com (2603:10b6:208:3cc::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 09:53:14 +0000
Received: from BN3PEPF00022BD0.namprd03.prod.outlook.com
 (2603:10b6:408:113:cafe::40) by BN9PR03CA0450.outlook.office365.com
 (2603:10b6:408:113::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 09:53:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN3PEPF00022BD0.mail.protection.outlook.com (10.167.248.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 09:53:14 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 03:53:05 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 03:53:05 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 03:53:05 -0600
Received: from [172.24.231.189] (abinash.dhcp.ti.com [172.24.231.189])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BU9r1fb1405369;
	Wed, 30 Dec 2026 03:53:02 -0600
Message-ID: <3e09e1cc-8620-436e-bc3f-4747aee3b7aa@ti.com>
Date: Wed, 30 Dec 2026 15:23:01 +0530
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: ethernet: ti: am65-cpsw: fix double free in RX
 channel cleanup
To: <netdev-bot+sashiko@kernel.org>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <kuba@kernel.org>, <pabeni@redhat.com>, <rogerq@kernel.org>,
        <netdev@vger.kernel.org>, <s-vadapalli@ti.com>, <srk@ti.com>,
        <danishanwar@ti.com>, <a-ray2@ti.com>
References: <20261221123929.2656673-1-a-ray2@ti.com>
 <179817001321.179043.7586446834350064567@kernel.org>
Content-Language: en-US
From: Abinash Ray <a-ray2@ti.com>
In-Reply-To: <179817001321.179043.7586446834350064567@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD0:EE_|MN0PR10MB5936:EE_
X-MS-Office365-Filtering-Correlation-Id: 00626256-afba-484e-8266-08df665ab8dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|82310400026|36860700016|23010399003|1800799024|4143699003|56012099006|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nIgKUkrAVHouTXwgEjJy0pNU5+FxpWd8fBxzbs4v0/vFfeQ6hKfJD+Ug8r1AqfPpaMNzRfTU5OTRTKvhQmeoZSM6iQ5aCrcAjI7I6fods3HeQRWWUc7rDi8IKE5BXKcG2PQ1Zm5RlUbtJmrj/Jzc/rPHevnuek1g3U6Ne/gW0HCZ6oIrLDa5KIJO+gobquzpGxIwwRD+p71dqI76Mq7x+D4F3wqDne9y+6HfXqwyu5hRHOZBtSgU19dYozz/t1/zkUnlDXATi8PvIlhs0PJ+7xJp476UAPEbZGg4KWP2h0FWsD3oQnZ1FLCw2pFuRdGbEUC3LcE8yf8lXCQHU6oNEDv+w3kIdf6mdBOtF0q6WPgU1gLKoFUi2mUlzY7r/hKo/HG7N1Zdx0Zp/C2/ID4dtHgF0oj6N6SE3mMB3FhA4tHTqVs8ryDnWsAlKQWZOUBuUz8F9no41XdwncCwOCW0v3F6qzIWruD9/yrUt9TM0cX6VLKTLlSf3nzYMLnMGRjDbIUlwS4Vvx1PJ80juq36j5hQYKbr8ttBmk4ifKMoLCZHJh9fAKOIRZuBBs95CrggRJVEsOWbDWUIVLw3YMzTrJdiGdSxX6TS9Zb7LWDrxUM8ovmCaMzlXNXtFyDgDhr8Kb82rMseRftBpd+sy+w4aCXhk8JHQPcg5MNyla0u0+142k4afTiiOCHP1fPTVkf6RSxlhDjkzOM5myNf2A4RVQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(4143699003)(56012099006)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	dyPiv1fV6F3sX8BFg+Dco/qBgA6RmvYzQ6q18ElCKkNoZ9BpSgaKHaR8L+k4qjnqNNhfRVsfBtuBTdp3KZhLDnMZeK2KLqgAYBlfzVjyhDg5L2BQLUBOv5oWcsWMyynxpdJucQzesHAssaynkcX125ZJZWh2w/FLG/3Zm1/MKB4pLdZ0ZR0dUChlfWIEM5aE1XrK8tDRS75UEXd2gglXja3NIqXxunKrZyqiWRBLD1kIP7XjBiHgBAUlybwbIcIRrxpdGo49g1sgRhofzXbJ9Yh6Evc1U6XN4i/wfhTCbE4hUhdiLr+Z6JS/ktcKhlFIC6YIa4FxSjBWJUyyS1ehDlE0rNeYTmfyqPJ8md3vYDTnTPVCf3xL2qQ9FhwtLkXyX93Wmh2EioJfUfN+ad/xL99VASPYEWeM2fsM06rXvntiQ9ykPs9qWC3BBNhk1t0F
X-Exchange-RoutingPolicyChecked:
	j/uR7kSwekXH8OfIN4qPbILqhG3PLUycpIHF1uN4KAh9LtLLc3s3eTjIuo3cqoQChpNpUdNHtYKNz3zkpgjS31eiX15nnz8a76QQXCLEzMTz0aGEgdysaHtRWAoEUGpQikbR0/iU1DwDRKVTbiRHydfcqZEtndIqPREkCzMyehZ+dKbtDm9L9eP3mdZ5hWPYWh0BylX8zJXFExjtMYAzXzd5JU1MG1rom+d3AHCAfj/Y0/VZja6yrx4OZQGO+GD9u7VdF16uIBtasCYijD+BM5H8MR9K0ASILYCEHOjHFlM/65xQbn+ZXAbUNSc1qLkUpRFhWnEBE2PDO7FlNjrLvQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:53:14.3292
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 00626256-afba-484e-8266-08df665ab8dd
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD0.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR10MB5936
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNyBTYWx0ZWRfX/p+/iUP1iS5N
 QZMN0y1UKljoLb8uKC26iIufw8jcFfUTo6kxwnjA8JrtX8Riwne+mQSV1/qn0H4MIvele0fv8mw
 Y3ceduYNusuUUyiVjnVXibtwXTn/cCIetzWB1wYC6LY+MaFuI2XL2Z5JIK1uvBuBFF702wWUbEX
 zklz8AjbBQjkQuAxpRrXueCtHDqGUid7+k7cYNbXZP5NKvAmwDCUxih+kwyoF/J5Nxmtx+Cu/+s
 INFrss+TYJyrivppqv4uiwICbppwjHTPfflufkXxdmEmbmXhek5c+hGeEtvBMnUI9Owe4EAMMI5
 9aX2qhrZUOH6GsRrQ4NovawrtU0GnX0c+FN4UQ9lhyWSzj+czNic12OgYtac4Vjgd4N5HdGpCHw
 InySKmPkabfxf2/HrmHk5j6lXzAU99X5OLmvEZzxiVFuL013IW7BFfQKzL00gCZ/ZFTKeiyohOX
 pLMF/oWG83uktpOyU2A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNyBTYWx0ZWRfXwULk6TY5U1V1
 TSS1ZcgN7feOFdoqzcN+UBAxr8sa/XJoYlIWSJSLS8E0eNzUH8MW7MYKG5o1vprLs6ecOmdTirf
 Q4PUzZiVYK7Q0NcWUEgZeMyBP9jjgI4=
X-Proofpoint-ORIG-GUID: 7xwmm-7VEzfwJSL5207mONpN78xZy-wK
X-Authority-Analysis: v=2.4 cv=Y81tIReN c=1 sm=1 tr=0 ts=6b34d48d cx=c_pps
 a=6Zlfg0iwFc/B+5Yb0ubQ1w==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8
 a=TQxFUy4k3eVPiZPT13kA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 7xwmm-7VEzfwJSL5207mONpN78xZy-wK
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12010
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1011 spamscore=0 impostorscore=0
 adultscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300037



On 25/12/26 09:10, netdev-bot+sashiko@kernel.org wrote:


> [Severity: Medium]
> This makes the two pointers safe to release twice. Are the per-flow IRQs
> also safe to release twice?
> 
No, they are not. flows[i].irq keeps the old number after the IRQ is
freed, so the next teardown frees it again.

> 
> Could the RX side set flows[i].irq = -EINVAL? That could go right after
> devm_free_irq() in am65_cpsw_nuss_remove_rx_chns(), or apply to all flows
> at the start of am65_cpsw_nuss_init_rx_chns().
> 

Yes. In v2 I will do this right after devm_free_irq(), both in
am65_cpsw_nuss_remove_rx_chns() and in the err_flow unwind.

For the flows that still have irq 0, v2 will check for irq > 0. It will
also call netif_napi_del() only for flows that were set up, as the
others have no NAPI instance.

> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch. What
> happens if the interface is brought up after a failed reconfiguration?
> 
This is a separate, pre-existing issue and out of scope for this patch.

The open path does not check that the channels exist, with or without
this change. This patch only fixes the double free in the RX channel
cleanup.



