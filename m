Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797856831;
	b=pUmxN7YI1r6Tk19MUGy1PBl0OrooyvHlpFoJO+gzQ7HqGFWZMaRuhtHkjb/N1/1SAGWD
	 TtT+n7Ycru8Q2SpBunkfIgwfC+7ZIlrbUpBekb58bxoNoVOCNuUdnSzDuDFTmbWIlEQN8
	 dMEI2qTt7ATHLJqv8N43nb6Fbl1EvCiRlnA4iE/iRvc8FQlfKOiHvnwkAx+/z9vIsRvBh
	 hkS8Rwy8jq7OvzCQpT82OVC5fC9+LNpWz9QLkaEAnXnDApiMFXFvw+TKYVWds619jAcci
	 WS8fwUzPuIA2VxIO3kgb1W0X021FXjyOMhLWPcZsWtYkc3EY00psH2u2yjyEn1f8stg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6RzmxHwPP2fHGqhY6tdxs6vToUAKmP1OozQqJsb0Nik=;
	b=vPkFQrD5XD79J9XP/pZp/I2JpWJD3MgXRpHDHjtY9Dh+ZZRqwS+Bfv+SJQj8TyJsx1nN
	 Ymlgf8JR23vDJApRlk3AwlO+XiE8pQ4UzvvkzyVxon2t/ccVY63Yc7o45p0B8d+AAKRbx
	 LLuRaFQ5JC+4pgYvYuasETxAnWUgbRG/Qx+G54v/I/TPsJKpkXoTxPOWjUWlug32CFbQC
	 EPZN5/X+F8xv5sF+xcL+XnlulM6SzoY1pItZIw4V9qv3BDbnBqyddGDYaKXQRgcmFXe7x
	 CkbhiQeVTEPsNHDHHgxluRxC3Wso0p2BsXkpIo+ZJVXXbfVoiuaJfKBscnflYQpWZ7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=TcSu+sIx;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=nHq7QhE4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DD2606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77DD2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=TcSu+sIx;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=nHq7QhE4
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUTwW2907111;
	Mon, 21 Dec 2026 06:40:21 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=6RzmxHwPP2fHG
	qhY6tdxs6vToUAKmP1OozQqJsb0Nik=; b=TcSu+sIxD8QCXf62z7arL7CBZ94s7
	8hwMVRpZBzr25jhNQMsUnEcofKTui0qoJJ2FjiNjT7+rJT+eqxFS719ubCjqkKtb
	jTCXT5jwQOPPKN03LDB/5VJW0zKnQRItaYqHFk7xZiPb8+aU5dSLJtOsOkVCEBgH
	E+Pba4jXv4dKd/T5JrlX2q+mylrhoNF7pq4zJHV5hcUdZg/i3p0Hs9bS4IMGsQ2c
	SfWcl3GHKRKDWZ9s6+wey8A5S7c+L0CU3sJHKf6hc+mO+CpKG/Ju+sCc3oB/3wEP
	l3Kn2STJ5Cwxxl5CBcp+J8Yp+uHbf9XPYeChH5DE6zJzuDrmsNbla1R7A==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010038.outbound.protection.outlook.com [40.93.198.38])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jpcrs522a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 06:40:20 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ybVOuujX1gorAZNbm17+fjLI4k592E3vgLcWzj4e8UroQLlZRm5RBuwMURZ4vVHMuq/kWfBtpiaEG4F56vGKOFfHOdz3X4KuBSt2D2a+fYH7yLZkxhVUBduc505lcOT45TdVqUHy6bh7Uxcknu6GioLyrM0pq7SPKtuh4X3Av7SjikqRbT9uzBMHoGY8UOWEs2FfhkFO86xpV48aRtWy5BsQ8zraH2Eg3nj53YnXRdg9oKce3Pj5TI8h/dl2WwUccGq3cqS0qUJiIAy3oxrNTY8TzsoMUskRAut1LbZXSBClp3jyGPCIFjI/HSgO/QbRqUj94dOshkhKgYq2gD7l+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6RzmxHwPP2fHGqhY6tdxs6vToUAKmP1OozQqJsb0Nik=;
 b=TEfNCeMhxc08EJ2HJo5dLS6SMM4DT9yBqAmC5+4ijedZPs0SSdaIl1jFNn9AUIm2iwT8y6leqoqYRGTdRawFhTvlhIXqpA6hohZ2InP+aDsTjtag6C11vho3yoXCV38zEtvXbvonbrilAssiFfGPjNDkufz5BSrxueFJC91ALwkPawEvLA7NyCxr7ijmf2zR3jPMZLdHx+oce0PK3fJnedK86gIJTFiB5sNQzJVkknRVbKcDAF1Dt8bhQCNstqcBOVI9IjOBemUjXxgWjtI6R6YeUprmYbBUwTfypZ2QdXkQ2BcKlXbJhZ2Fre9kSYla6qVr3gm42ZV+Fr445eVdqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lunn.ch smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6RzmxHwPP2fHGqhY6tdxs6vToUAKmP1OozQqJsb0Nik=;
 b=nHq7QhE4/ZiUXHJhKyU4kbTqYl2eI9VWwWBeWoYja8jfXaKze3/PsWd0KtGlWLa21jiSF1otgJ8d24X1lpJySePpb4TUxCm6nsvHRZ/c8kNPBUMqzBKk0ixN/sI8SFQ9xaeoORBLHfuCID/aRtvOJIuQ1EZ1+7NsKWYVXDrypKY=
Received: from BN0PR07CA0013.namprd07.prod.outlook.com (2603:10b6:408:141::19)
 by SA1PR10MB6592.namprd10.prod.outlook.com (2603:10b6:806:2be::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 12:40:18 +0000
Received: from BN3PEPF00022BD5.namprd03.prod.outlook.com
 (2603:10b6:408:141:cafe::2d) by BN0PR07CA0013.outlook.office365.com
 (2603:10b6:408:141::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 12:40:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN3PEPF00022BD5.mail.protection.outlook.com (10.167.248.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 12:40:17 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 21 Dec
 2026 06:40:02 -0600
Received: from abinash.dhcp.ti.com (172.24.231.189) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 21 Dec
 2026 06:39:59 -0600
From: Abinash Ray <a-ray2@ti.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
	<davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Roger Quadros
	<rogerq@kernel.org>
CC: <netdev@vger.kernel.org>, <s-vadapalli@ti.com>, <srk@ti.com>,
        <danishanwar@ti.com>, Abinash Ray <a-ray2@ti.com>
Subject: [PATCH net] net: ethernet: ti: am65-cpsw: fix double free in RX channel cleanup
Date: Mon, 21 Dec 2026 18:09:28 +0530
Message-ID: <20261221123929.2656673-1-a-ray2@ti.com>
X-Mailer: git-send-email 2.56.1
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
X-ClientProxiedBy: DLEE204.ent.ti.com (157.170.170.84) To DLEE201.ent.ti.com
 (157.170.170.76)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD5:EE_|SA1PR10MB6592:EE_
X-MS-Office365-Filtering-Correlation-Id: eccb28e8-ed34-4ff7-eb58-08df5f5f91b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|56012099006|18002099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022075727099003|261009223027099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	leRVwOxB2ca84Ckq4PORexEqw/sW9R288enAIdTvnbvF2fJL3w9gXfeQt5L0Yi+WCMw2TChXVb+m/TCYLgM9iGRENvoXl6tWuzP5DcLHSRns5aLsmqg5zza4IczdhRj3clnoJGRyYN6OwcH4uoi0I8Opudnxg4nEW82Vg8LAyGml8SHzllZXJJtfG6EyNiARgb3AOxAqXlfVuK1Hrld6b7ISD5UIIr2uBV9oqnnfJuhC3enH+r6N09hGshtJG78n4WQXY1UkAwnP2gK19enbl/dXefCE62MdA4eXfFhDDRnqBcxbeEbX9VYPuiTWlV2IytBvUNcO8187KQpo7bized3YFvOcJf53k5c6ZxapMua8veMSAZgSiuJe2AHwXUvVh907O0WO+z0rLDolC/6BqdB2wyZiuRhQkj3wRITDC+qnYOP5orJ2r2PILYy634xPkUVppV0XrVCdrcPxUM5gJIm61/fXi8WZyHPDQpZpgJZZSVRp8xcJEblskVyfD2tL/goRLdsbjANfnH5e4YN+3BGK1v2f5GML/iqKkxTp04DvPRuKrbS+RbHIySzGBA4Zunyc8HvrvaDTW0J+5AQa3vFWUAXvAGOzu6czykd48HW/t89aWF6yNXeOo+hTzcfwE0P+nSpyt35sDu1fexTZakRI1OY7tQq8CphNoe0Wb7B9RiIHrC5UpEWD3TLZmmu5UjHbcHFmZw44zKKUCj89Gg==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(56012099006)(18002099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261009223027099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NPL6GOJST/WJv/9iq9xDFLAAfP8Ed6zSbbtgs6ajpT957LRYrl/qLpCDn39l6H8WTblYLsedwgX2Pq6qdn18OInT7rGbqbhE280CmmCQpTusgke7im3w2te4o8sjCH2AiR8HiCCIq3GZgX7TpxgkhWiyZSEO7lFKslOIPjFq16pLTmznT/f8jeQW3PIy8DGbIHsIcP76YW9g6TDBwpPOlmgHJrAApZtsRLyx/m9zX41NtFO8eL4hCpRKxNyO6WDQTRIcRfLVZghvkObCf7XXtlREPvUkNkSQigL1pi+S/MHlRoZNVkNc2LSD4tSNWq91kyl3M6wH5fmT/PmF88vgJ8HQX+jIezCcbtr6ZnJgV8/3SV723TdFPS1DHaoASsWyX4BkqhugUYR3szi8OKTpN6MGlYAiF4JyFt7hJ94wTKSEyogSDntQRqQ9vdTiV6Rg
X-Exchange-RoutingPolicyChecked:
	Fi9F/W1efSzD8TcH9yTi48ihmSXsAXA97iinvfJhRTlRJj58fyUIMH0iHgXRM7BoPWwPEEfqudLWi6hkrqtpOqUPC5swuroah8n02yz/5z6EEx0DrF9RXb5NawxAYI8n85qhSZi1elRJ1IBF14yVYC8cqEO1zyXsZz1BLvwjLxKBNwmLxLFr2AA50jkrfd9+pK9Q5OPlgGohC1zm43JeRn4CUL0DNVGGkOTUNahOcQz/FXQNFXWR2yHTBxH5O2aecfSHaq6A4YO3SM9BvKETuTIHLLZk5pg98SDsd5vEcOgHPmv2hUDdLYZJ+TMLXA0Cpqh1JbQc3Bqzl2Q+jO9ImQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:40:17.9792
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eccb28e8-ed34-4ff7-eb58-08df5f5f91b4
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD5.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB6592
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXyardApDO8/LU
 lOf4YMufMzS6Dif7VLDBxG7eW6Ujj+CmmKqkPcW6+G9NGU1dhS+yQwxLYUL6pZGXbxWy4cmSEoA
 HnRHGmZ/Nvt4zdKxTHkip3az0qdd3h0=
X-Proofpoint-ORIG-GUID: br5K7sx8m1DK1wrRIgllqz6u__zG0aox
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX0Ft/xOq/8hB1
 HoHhfAGx5AXENZUJEtPx/vPbiGih8G4wyAo1r8LicunRdvhfd8TkMl8kP0JUhcq3cDn59z100me
 rBmMmePWaxgtT2mRxnfRjq8Om93af1wIZUVnEHG93BlUQRA2kz/OWINGVK/nn4EzA1zb8Ci+y9j
 PD4Z0TuqS1aV9Sy/WiFBtzwjD6oogB4tdLuY/P+wpxDcw1aQg8x3aakCiJmqN8A1xGgSF8Ema/Y
 RIMVCPPhMEsDplY7FNT8q7z9+D9/F4UmmfHIJCPDW8WhuIIzKH28iwCUTU2L41qYCH4miI5QXLf
 G/ZAm1WL+woeIgrg1VVbuIja5p2kR0II7ZgSQQ4qtQzU6GypbW4Y8+Xdu5sYP4gTqLGy+L3L2JQ
 o/j4Yy7JbMI4CzJ9SM4CcVCyKa2BhxDIaLuonfP0RqbaBOZwEesA4UcJpYSB/721LckiOpvsUzx
 GytHz5IloouCBkCgVrQ==
X-Authority-Analysis: v=2.4 cv=de0VTnXe c=1 sm=1 tr=0 ts=6b291e34 cx=c_pps
 a=04So32024hOmtaefayDOVw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=fjz55Y-I6JgA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8
 a=jHHqMdaCr9vbS28Xu9QA:9
X-Proofpoint-GUID: br5K7sx8m1DK1wrRIgllqz6u__zG0aox
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1011 impostorscore=0 phishscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

am65_cpsw_nuss_free_rx_chns() does not clear the desc_pool and rx_chn
pointers after freeing them.

The RX channel is freed and set up again on suspend/resume and by
"ethtool -L". If k3_udma_glue_request_rx_chn() fails during that setup,
the error path calls am65_cpsw_nuss_free_rx_chns() again. As desc_pool
still points to the old pool, the pool is freed twice.

Clear both pointers after freeing, so that calling the function again is
safe.

Fixes: 24bc19b05f1f ("net: ethernet: ti: am65-cpsw: Add suspend/resume support")
Signed-off-by: Abinash Ray <a-ray2@ti.com>
---
 drivers/net/ethernet/ti/am65-cpsw-nuss.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
index 0ad614582244..bb4abc8fa64f 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
@@ -2351,6 +2351,9 @@ static void am65_cpsw_nuss_free_rx_chns(void *data)
 
 	if (!IS_ERR_OR_NULL(rx_chn->rx_chn))
 		k3_udma_glue_release_rx_chn(rx_chn->rx_chn);
+
+	rx_chn->desc_pool = NULL;
+	rx_chn->rx_chn = NULL;
 }
 
 static void am65_cpsw_nuss_remove_rx_chns(struct am65_cpsw_common *common)
-- 
2.56.1

