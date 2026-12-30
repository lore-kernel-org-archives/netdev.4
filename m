Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798630750;
	b=t/ACmsv4ObQKKJYl+yNStoOdhFT2Dl4RO3IK5GGP8rK5bUjQTBfXoY5uQiYkjiIzIr+1
	 rXqPg8h2p3CDOicJogDZe9/Aqo94+MY+ek4locr/WGwbVBkcUESBojflUngLIRaf0sK66
	 6kkSFo1ojEsoEFtuM6SK0TsP0ytIOmjM5BCztb53pRrhgzveLQoLeKlT8XsyqqeFUfppG
	 f39C7uUh+MC+sLKNxeLLc/EoWtqID/vWLT+am+RnsPIANpk1TJDAVya5UBGyq5Jp5oBIV
	 j66hGkZd4WHyHiVHHNxCBRTFRbjW3j1SAQ4oNICCWF3Ys/fymJfuwRYD+eQi3Nzhb+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630750;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v1O0ifZdGEOzWza9FKS1hFy3LT5dnzg963KN05uQg3k=;
	b=I2X0hGxQJv842cqrHeXi2S/whlD70D1Fh9x7PMSDNspSmowR6+C7Zci+En07JbF15jqZ
	 9AEjpsyUQsoLglEa5AdqFG/My2OzxTbK+UVTsSRMP4IjC/iQcCJ2Q6GzL4I5uDzX8dLcB
	 HtScFtGWaeGgYpSLcj1BMHRgAV7lrbPeFT4/PeVUJus5jhIViStZrXt6rKW8rNaQskJcS
	 FY/27quq93KYeUrG6No+ZM3zV2FnsBx19vXl0KzJTnMhJ5+tCJAM6qgC7je+bTA4legw9
	 9SDuIhZW+oAt04qbCsAopEUKPxeKH/+Rx65yb6FHz7ize0v3vRRybfcBddb8BvW9FNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="pT3M/P0D";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lFJM+OC3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98DB606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 11:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C98DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=pT3M/P0D;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lFJM+OC3
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUBDrgM3473547;
	Wed, 30 Dec 2026 05:38:53 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=v1O0ifZdGEOzW
	za9FKS1hFy3LT5dnzg963KN05uQg3k=; b=pT3M/P0D5DjeMCiEpcPngJ88K9iij
	I+wGa3ktAzomIhHlOFXmVz/XWao4vq6zyHROyIAlq2PVRyfxBCGndjYHBDZ5HUfR
	XIZ4I3DF99J7U05A5HbhA2xNtgpwvPaGqPBCpJzJBOvYpXtqdnw+TMH5gsL3WBy/
	x0QgyGP231bnJb851t5s7Z98wcxx3z00oG/Ecxq644OBg3asPRS0sdxf/GDldhA2
	+7fM0DnIfYcy3Bi+VWFIAUELXA/UmfsRkcnvMaq1BAOax6ECZxxnLZlf1XoW8UCp
	39WJuaWuP0w0SwWrUtTzSdib+PcSk9VUIT+wdL1r9fjrBLDWCNom/m6yw==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012034.outbound.protection.outlook.com [52.101.48.34])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jvy4xgfj1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 05:38:52 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wHL+UF7z4vOOOsN1S7eR0BuJcPaQ3yXUyGp9Vt7791XIOwoqxndCWhgej5TDdjz1wjHOES0F9ivyC0KYoY58dwGoaEnm6X9JKfmRfPqcsazHMTm+YwXqL8dZPJUTFKfbCMBHd+ckgOfwl6R9/qdcC20QokmUS37T2px0AdvA6ajdJ6VU2egUfcz9DsvVKiUFDQLPUo6ew4CJYyRDX0rVkUEBWF/qNtsh22okdUrdpiFxt/uwOgFd9ophIrholDGBvhnTuCpLiimqGK3RwmwFzO5ha6cYn7zqGiDx21R2HCuMtiVUmsvM+LGoU0c6KR207JofJubJOQfsmRiJUF4YKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v1O0ifZdGEOzWza9FKS1hFy3LT5dnzg963KN05uQg3k=;
 b=VPCfcUxYRqTUYsMZt8MOYDLlVPfnheya0VOjoq+C/4ldzuh9jcn7Mw20ugtgZ9/UPm91LU6esFlNHYpHyke2T9pScn/ZnN3H61oE8mb7AXJjXMrptLyWyVCVHOFGzo5VHQgHeF3G/V33BfkJ3bdXPrwIU4wvcPwyeXh1O+Iy6if8aEBz3Bh1/hlSEMNOBSuhYIWzkjMlz93Q8Esx77iL5sBMu2r3czC/dty77MRvNYkSR69339Xr4fJwYA1cW5ZY9/TL0WHeOxDTEFyyECpn82fBKJld7KDP4Pg3+lkYSOYpJlsUcpdL7gL88OcSVukBLzj65aA7aM7wKyYAxg6iAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lunn.ch smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v1O0ifZdGEOzWza9FKS1hFy3LT5dnzg963KN05uQg3k=;
 b=lFJM+OC3GO4KQiHi7JmJxGSC3i5yyLcdUjdFlIjW6xILDWuowpMdwbeICUeKYIb68BbNcHAcc2ojSZN3fiRfojpYZlg//C9WeA/XJcP9ctWiFTn+oljUP7BoX2Yo2sHSWv9OZnc585wqO3SSgDqjW+jqF3AGL596QlGK0RNLIPA=
Received: from BL0PR01CA0046.prod.exchangelabs.com (2603:10b6:207:18::45) by
 CH2PR10MB4360.namprd10.prod.outlook.com (2603:10b6:610:ac::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7; Wed, 30 Dec 2026 11:38:43 +0000
Received: from IA0PEPF00000039.namprd03.prod.outlook.com
 (2603:10b6:207:18:cafe::af) by BL0PR01CA0046.outlook.office365.com
 (2603:10b6:207:18::45) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 11:38:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 IA0PEPF00000039.mail.protection.outlook.com (10.167.249.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 11:38:42 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 05:38:27 -0600
Received: from abinash.dhcp.ti.com (172.24.231.189) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 05:38:24 -0600
From: Abinash Ray <a-ray2@ti.com>
To: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <kuba@kernel.org>, <pabeni@redhat.com>, <rogerq@kernel.org>
CC: <netdev@vger.kernel.org>, <s-vadapalli@ti.com>, <srk@ti.com>,
        <danishanwar@ti.com>, Abinash Ray <a-ray2@ti.com>
Subject: [PATCH net v2] net: ethernet: ti: am65-cpsw: fix double free in RX channel cleanup
Date: Wed, 30 Dec 2026 17:08:00 +0530
Message-ID: <20261230113800.553918-1-a-ray2@ti.com>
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
X-ClientProxiedBy: DLEE202.ent.ti.com (157.170.170.77) To DLEE201.ent.ti.com
 (157.170.170.76)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000039:EE_|CH2PR10MB4360:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ac0b406-f829-44c8-76d4-08df666974ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|261223233116899003|18002099003|10067099003|261021123027099003|261021121427099003|261026121527099003|261022075727099003|261026140227099003|261009223027099003|261022105027099003|261028144727099003|261102123227099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	84WjeDjEC8STHcq5kUkc++9Mvvq2mL7DG1aDpFLV673op0JDT0CblNwTFnOJNWixWqgjiXVh+EXol0hpUf2TDUWsyBI7oD9cZQp5ZzhWrOZpZPFCRzwZMiYRnV0NBjEDDKtDMXcqKF70/1jlSdVjry7EeFdsXD1vQe5HsjfZ2P8GUu7Cefbf8PO8xNzOundSCsXexmSYblcdM2/7/D+S6rY2Rga9xuPvX9teGNNjwIernwcwFs/N92gVYixOCcXLfAlGYNAt8hKenEwooRozSYPMQgghbvr5ixo0vqS6wMvNNF3mpdvaqXA9ezyMKMXr+okck2dWJIGe7+BMK1BZWo1hTzDsfrfFxTMKkSt255DphSWQU2x3aIhP+W+KJDCBaGCG5YzVlim+yEavd2i8PpZOT/sUko8EbPLfzj40dlD57ImgaZH4GxfqYzmEqJekMQ0HazDVeIbId+SDnLzd/H1x3Z8yPpB0SP/+JZC4Q3PYrvXQVZ4/hxjNskiIsPz1IAejmivkLa7v1xk4iThX7lnCuP54MVwqHskx4J6XW3C52fEejpvlfoxwE21QFh7f0u1Tm1IvSPv6a7QgCY3c7FPsMXLzcs4SEXIXVCUzKkCphThP0/ebvdxJcBNGb0sEPXrRW0ezwHKASjPHGcnqhBNKso0T7CP/4YHUa9PC3S4=
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(261223233116899003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	d5WboO41Dl181MraDq9LpZ03AH4spKaMD2pzcFBfxEhPreSeZ1EJZCWxnObcOCe5rTJLVgkrmrEQgZwVEbngKUGt/sNCH4s6lWdS8/pV4hCjnCGYniUOO+N83XBcGyix3vvZRQa8ghPvIRJPLqGQ1yWobL8NKig7HZskVPmiGQ4kfMn9n7fmiwmF9SzLUUklQV9AFpkc3AIybtXgdPvbmeOiWJVwiygr3kFzqPrm5ElpT8lmnB1c33/cTVFnCg/UmF975IUp1hvKpwposwkI44iPqBLUVbmx2se/Flal/85Yh2//cICJWcSZVaXqaUM6M/iq5ckY8BAXLgJpnmv4+2qmynGZ+lwT4v5Fhfeob5UAUr623Jh2aca7LJaM7Ku8efUbFpiGvLboYn2F3B/7psKmuTE0zAhqfbzO/vRitXvhdrArHIJlZ7im2aedSe9G
X-Exchange-RoutingPolicyChecked:
	R/66n5qW7Ir/s0WAZ0IjimFNWb8vyi9EkaAz/ANBRXFeKdsUWkSRWul0iL8PIiy3vLcFjWr3BtvhY/ZHYLZfl9SKUMiUO0YlG+xDGNA9w6ijOhhBaZZu0mFkuRy7FXyaQsdmFw0/X0i5Xy6vNrUnj8J4Nn+G3nFrAxqh1cfL68cDM9DGClQWuA0cNwee9Jn2jdl/pWHq3THmpFaCclv50A8UYHVNQ/rZQRJ3Ou8r8nkhLJFwykL+yIbKqC8VvQ9nupvbyE0X4Alnphy4q/d/PfLFmVgrr719QCpi+ALIp41U8jl+W9PWO7vIbFa/apW+e0Zq5zQvW4cTzE0i96T9wQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 11:38:42.9146
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ac0b406-f829-44c8-76d4-08df666974ff
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000039.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR10MB4360
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0NCBTYWx0ZWRfX2s6a+OVZKgcP
 j/ud0Vo8m8JpPpkMp+3eLE9gnVJvJD+vl7jSlrU+pjV9USK2gXBqbpboYORwcNaGwhoLvjxKWSn
 V0fWDJ/gLVKmvk+YbotQPESwgvtr+g4i8VsD5SuMLieij4YoMMQlmuirRHJglQ4MHZOXPmrppK6
 aErlesueenZLKjWBsAJ44r/wNWq9Q7wiHO04uB635kQ7fIONedlnad70pSfpzLBESVzfpPnGAkw
 LyvQpL7Y/Rt2QmHr4opO18jeUKtlfY7E18gFTeZid3ZIuEBi4eFtXaeDjGuyp92rdR88sGspjIg
 78prsADqygEP3/cSHcUq98cQXe2iJ12UO3qw1aLFLVBi5kXwwXFsYm3glqmJ28pK6scF6HV5Uwq
 vTxr2Dux+tuMVqo0mFqCKLG2cJS5enGWlMGfNLmFUTfpF4GD4/DGsLm1HKc+F/OUJkdxGOT5Gzm
 tSm0Z9rRMwsTLSd3SHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0NCBTYWx0ZWRfX5I4/kLuC6aNE
 vp0WBksyVLAK3ejLoykmnhg9m3/Bz7T+xLsUjKfyoC/URBTdYD6eUTJkqUuN+voCJoj99XSlOXS
 GIRMaYkusgJWmZs4VCWK8hlaAzhwomg=
X-Proofpoint-ORIG-GUID: XOBJz0v54TT3kMesruz24tlFUreSu_Tm
X-Authority-Analysis: v=2.4 cv=Y81tIReN c=1 sm=1 tr=0 ts=6b34ed4d cx=c_pps
 a=Vk4XJBOTeTkE7YKYzYQsKA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=fjz55Y-I6JgA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=IqlNpIPXsmhvkr-gp00A:9
X-Proofpoint-GUID: XOBJz0v54TT3kMesruz24tlFUreSu_Tm
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12010
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 impostorscore=0
 adultscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300044

The RX channel is torn down and set up again on suspend/resume and by
"ethtool -L". The teardown does not reset the state of what it releases,
so if the following setup fails, the same resources are released again.

desc_pool still points to the old pool. If k3_udma_glue_request_rx_chn()
fails, the error path frees that pool a second time:

  BUG: KASAN: slab-use-after-free in k3_cppi_desc_pool_destroy+0x1ac/0x210
  Call trace:
   k3_cppi_desc_pool_destroy+0x1ac/0x210
   am65_cpsw_nuss_free_rx_chns+0xf4/0x174
   am65_cpsw_nuss_init_rx_chns+0x268/0xbf8
   am65_cpsw_nuss_update_tx_rx_chns+0xb4/0xf0
   am65_cpsw_set_channels+0xd8/0x17c

flows[i].irq also keeps the old number after the IRQ is freed. If
k3_udma_glue_rx_flow_init() fails, the next suspend frees the IRQ again
and triggers the WARN_ON() in devm_free_irq(). It then calls
netif_napi_del() for flows that were never set up, which dereferences a
NULL napi->dev.

The pool and the IRQ double free were both reproduced on an AM625 SK, by
forcing the respective call to fail during "ethtool -L".

Clear the pointers and set the IRQs to -EINVAL once they are released.
Free the IRQ and delete the NAPI instance only if irq is positive, which
is the case only for flows that are fully set up. The old check also let
irq 0 through, which is the initial value of flows that the setup never
reached.

Fixes: 24bc19b05f1f ("net: ethernet: ti: am65-cpsw: Add suspend/resume support")
Signed-off-by: Abinash Ray <a-ray2@ti.com>
---
Changes in v2:
- Mark the RX flow IRQs as invalid after freeing them, as reported by
  Sashiko (Jakub)
- Delete the NAPI instance only for flows that were set up
- Add the KASAN report to the commit message
v1: https://lore.kernel.org/netdev/20261221123929.2656673-1-a-ray2@ti.com/

 drivers/net/ethernet/ti/am65-cpsw-nuss.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
index f6e7f0d5ad27..f30e68dc2500 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
@@ -2407,6 +2407,9 @@ static void am65_cpsw_nuss_free_rx_chns(void *data)
 
 	if (!IS_ERR_OR_NULL(rx_chn->rx_chn))
 		k3_udma_glue_release_rx_chn(rx_chn->rx_chn);
+
+	rx_chn->desc_pool = NULL;
+	rx_chn->rx_chn = NULL;
 }
 
 static void am65_cpsw_nuss_remove_rx_chns(struct am65_cpsw_common *common)
@@ -2420,9 +2423,11 @@ static void am65_cpsw_nuss_remove_rx_chns(struct am65_cpsw_common *common)
 	flows = rx_chn->flows;
 
 	for (i = 0; i < common->rx_ch_num_flows; i++) {
-		if (!(flows[i].irq < 0))
+		if (flows[i].irq > 0) {
 			devm_free_irq(dev, flows[i].irq, &flows[i]);
-		netif_napi_del(&flows[i].napi_rx);
+			netif_napi_del(&flows[i].napi_rx);
+			flows[i].irq = -EINVAL;
+		}
 	}
 
 	am65_cpsw_nuss_free_rx_chns(common);
@@ -2564,6 +2569,7 @@ static int am65_cpsw_nuss_init_rx_chns(struct am65_cpsw_common *common)
 	for (--i; i >= 0; i--) {
 		flow = &rx_chn->flows[i];
 		devm_free_irq(dev, flow->irq, flow);
+		flow->irq = -EINVAL;
 		netif_napi_del(&flow->napi_rx);
 	}
 
-- 
2.56.1

