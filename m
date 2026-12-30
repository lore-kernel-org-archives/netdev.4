Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798625023;
	b=iZX8behnIa5zJA6ER+LXNCOW20c3dvhH0qYG+/bs5UhyYg/H/GAItToywG6MqzvhSqDY
	 F5lLS4pRvPeVvEXZoBSQ0MaAhUEB6FhL7roh4KM1IyFSvRgjN8F7KJFuUt5O/0apNh5C2
	 QbjLMnI9ctOe/lSphpNe+iwrTH55qv2l6+XBXw6aUXROaHR3a2gOG4i+lqbGEOkCnU8uG
	 v+1eh1Sln5X1WEI37h1CreETQcjfg8mCLfSn9tjrlmUf5F70GiCmFeo4pdfKuio9BH38/
	 EN/6Ly2T26rc54QqZXPN3jxzdTnNhgsRT0JHCZRbWvJxidDycoeX8KIp5Sh/5YFHTjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625023;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VAi0za3Xid7xD+2cyZbhrhVjPp9XVRSnqPW5XkIgTuQ=;
	b=s+nDSxZ6oafxoM3QaVwxKrdTnOMrTJCJOkHBqafvQELklsLLRJvQ7BBBg75z07nCTDqz
	 dWequkRPQRGdUF5Q9vQW+YKW8UGa75CyhGHyLH65vNOp0sH4MFQBncDFgcDxNbUZ0Z4hW
	 AYHXj4Xv+8R65KPh+qdpXumjXWFiPWm+E7Ag6ThtWDUnxxP67ETNVqMMneamNkUQi+Vgo
	 QnMtAerppKJCLfk61iOCi8rHbThYuXerx0hlWYNerF2pqVNnXZGCpkdbRLuCKFVl8ULNe
	 mpqXm+MS7Sv2od1ul/cFuymZHC+bH4257RFhoThqj0o1HBWw76Oao7FyUb+sd2WxoKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=mdUYrGFd;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=B7URyPKR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC38606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 10:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC38606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=mdUYrGFd;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=B7URyPKR
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU1eMD32378453;
	Wed, 30 Dec 2026 04:03:34 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=VAi0za3Xid7xD+2cyZbhrhVjPp9XVRSnqPW5XkIgT
	uQ=; b=mdUYrGFdKSlbwWb3VdA670drXu2GRQhYmSBfjz434TTy884Cepz+jDf8F
	t78Jnij0rYaGr7q8l+i0ToS7gmF3r7+2s9lygxDMwqrhdFGeR4MF1v1WAmhAMaBv
	csD64PQH85+leipt+xOxS2LJhFPIbqAEAb7kJYrJuhqH5zJuuTnwwTfP72GVGB4N
	GR0jHiCoUDUNcstZDoLWLbrJmJqJuiQDK3JQl3DZz3nEf7lgVqY+iqboXzMfe2J9
	cE931SHgJwfUzDl3TUSo2MiQxzl5DxYPrYIA11RdQQQg0deCwGE3yn4Qs7EKFcc1
	JqXF+x6wfr+F7fytNald0GqPi7rXg==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013045.outbound.protection.outlook.com [40.93.201.45])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jvqtut209-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 04:03:34 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SpEJpewjB6TGIkaeSi0EIBSZVGHIXzG2/lf043cyKe/hnrkFSLmoqYVrJRUShqCAcmx/wPZKoy5NVJ2H/I8Tg8QsN8hrHaYhvlNC16SbwjnCLXosRa03yM7gAaqOvza18FlqST6bReCwxgU+FllMf7LmQcVwFLlo5leZKK11O1Vm1yOj+gVA3opdOeIBQLNQMtp6T67EQ5rNXD4Ylbx0E9VZP0TUYgQhQSkShm9EfQBBp3t0zLozr1AVh6lFSASKRwpmSYim6Uwpb0+esGlSKD4AMCobglvyZHtrtx5Ha42q6L9hYhKzvyRLGRnJEVbGAq9MidojWyv8dU2ue1fhHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VAi0za3Xid7xD+2cyZbhrhVjPp9XVRSnqPW5XkIgTuQ=;
 b=C03b+joJDnqu036GQEbc3rVNAwpzK0vfvboZVpQnRAKjAJchyCO5a1JvTp2oWvMshffCTlhuIRfaM/88P4NfheAEwYsJQ4SBsNUGiiV7aSN2Oh+bHbo5RQN6ZkWN1fJkDjiL8+PFDj2FFUIPuTpjBhumYUfPh457Uc7Y/Kui04KyrX9bpgzNYBfSaAO2poPt+5quX3hlNkUkMca6/nvWQwQg9Byx1ugxqz2gH6mrIkpOybfSHQb8G/fuhvZ+sMIKmv+ay7kFRlJHCeQIpaBn80BxeluWq5u+HVU41+sw73v2q+B2mLOAp9BeiI91C6q/DOPulCWbbxnb6ab3zLoZ6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VAi0za3Xid7xD+2cyZbhrhVjPp9XVRSnqPW5XkIgTuQ=;
 b=B7URyPKR7u0Ga9zy6se8rzqzMBiqvZgs3vxPNMws9ivAjDZJGOcztE92BFIu7VWLWm6preJp9Wy5cYTJUbtE9YTFQfimkwSjTyntbKNIJbZh7nWc88sXvk/ciUyRIAxrGkaoRUFBeTG7d73fw1a/4v6afenSqma+RCbvFa21pSw=
Received: from BN9PR03CA0546.namprd03.prod.outlook.com (2603:10b6:408:138::11)
 by IA4PR10MB8423.namprd10.prod.outlook.com (2603:10b6:208:55c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 10:03:27 +0000
Received: from BN2PEPF0000A890.namprd04.prod.outlook.com
 (2603:10b6:408:138:cafe::37) by BN9PR03CA0546.outlook.office365.com
 (2603:10b6:408:138::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 10:03:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN2PEPF0000A890.mail.protection.outlook.com (10.167.248.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 10:03:27 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 04:03:16 -0600
Received: from DLEE207.ent.ti.com (157.170.170.95) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 04:03:16 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 04:03:16 -0600
Received: from [172.24.231.189] (abinash.dhcp.ti.com [172.24.231.189])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BUA3CXw2461336;
	Wed, 30 Dec 2026 04:03:13 -0600
Message-ID: <5dfd4872-1684-4979-9a24-14703749a4d8@ti.com>
Date: Wed, 30 Dec 2026 15:33:12 +0530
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
To: Jakub Kicinski <kuba@kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
	<davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>,
        Roger Quadros <rogerq@kernel.org>, <netdev@vger.kernel.org>,
        <s-vadapalli@ti.com>, <srk@ti.com>, <danishanwar@ti.com>,
        <a-ray2@ti.com>
References: <20261221123929.2656673-1-a-ray2@ti.com>
 <20261229172839.29df1e3b@kernel.org>
Content-Language: en-US
From: Abinash Ray <a-ray2@ti.com>
In-Reply-To: <20261229172839.29df1e3b@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A890:EE_|IA4PR10MB8423:EE_
X-MS-Office365-Filtering-Correlation-Id: 76c75627-0b29-4ba3-7ba7-08df665c262d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|261223233116899003|1800799024|23010399003|82310400026|376014|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	gox9VeUhbPJ65TKKbm85ewlqr5dNxsBkQwwtLYUDy8zKGyQlZpc4fuuf+Z6xwpRvYvNtxG09eufJeC92wWzUNZ4YR4pLFWfMGIySmcR5wt7HJp4PJQ4gcxIQ9bvb6LIJoVTgwMoa2b/UpXQo5pm2pbZrItnlR59sBDCfjKofosknU3ApIW6uiwoTVCYuLL4VJ7Hj9TFjJ30gXyYMsJ5ALptwBX9khNzu0QVC0dNoST65vhLJUIXGvMOm4jRssYDJu5+mHyQucC6pUfxgmKC4NhMgPnHc626hS3EHX6P/pEG98LfHI5rrTEhO/uN7R2X79b6GKFkJpS3QgBk0/38P/3d3Qbzod1Dvy4F2WZJZmCgA/vWDlsnO7I+E5pdfy/RMrOqMI1CLlAZtP7ImZ7cX+xT5YsPcKUk+45+64exAqYMYyJuQDrnschv3B25MOyyCjwPAjjkOKTmmA3EnfJA/pwoiCAKJWnB11W8RKMNyaDMclFf4fWWIektf27N6b89pbF6gYwxTW0bYxm/IMqSsjFEHEtoAK1PaosQVp9BNjA5+HXyLqftMSzrQBqtUudY2yBf2AmOdi9ZWreH0MFGLMpBOTOhmQLOyS3WFCMZOvofxonIuK/otfocaZ7jlGJlXXVXD7AGYWlPPNEl5PV/IRuABSB58osTyZaw5Z2Z61valHrba9XFcfzYY/Ea5MUJDWDh4DSdBFvoI3y0S6ZZKEw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(261223233116899003)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pyzws4jBBaBFJ0wdvmPobLHYLsCwvhJzlmTfM/SHmxaqBLbeU8EKYZfQIuEENnOBhavrZ7tJ9VUnrTgktKZl2AU5mextxHGfY5LxkOMY0V5zjofPN0UT2sD8slejOzeDTL7TMDZJ7vnESs+BH45WVsSyuk0mszxddFYjy8Jw3zQxSNdXtvyiFRLUnfPlV3O/u4MIoRU6pWNQ1Az+UAtA9nnBIAN/Itq/qgKYpJgJLCZzad8jiWEQAjxj5iNi8te6guF3R5qnd95G6aK31In/yLq209yKgIPVgCZM0nyRdReERwjYPajE8uBDI4TBxepxonCkM1NZ7kYRyCAclXYANkKBukR/xZScgPeNPOe+euHltpOpO7hVhPsygUIdLZi/zspTiHMMOPcDBORmqUbiKrO1Jr7LmDE3o5wT50O5o0mfFyUDkL/juPBbhFSXn2Mk
X-Exchange-RoutingPolicyChecked:
	YO6z7NJRIFcXCA7a5aMtUrcn/Q4B0naUFCjRIJ7Al9md7RMlsOekoy6UwZ+hOCJIvefDY2jG/5smXDBxlfJuZ8cFvLa+DkwDk8Q/YpSK6omLCO1LiCS65dY4UqeBo0PX5vwSCFtxl2ECkF/3o1oM3C2MriEHm1Sk3fEYaOuSck0QNPiAKsw7WmimcMOgZ8NAwVkxzJ+76MkAxFAmbRAgpyI4JGElFhFfZLhqIep1YXk2XEWY4CXnq+Mp4Gj6nze62fj9p2KV1GPYWD0BOPY51qpPxaQz/iJcGKeh0uD0dbjrta8mWdH493oYvA+PvMxSyVB4nz/EfvwH+/NPBEHZgQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 10:03:27.2221
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 76c75627-0b29-4ba3-7ba7-08df665c262d
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A890.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR10MB8423
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNyBTYWx0ZWRfX0laDZkHwD4Cp
 1Qn2DKrvLmyTSvQnw5ujYJ2yDcCckhnhoffNnlactBojyX8Sfn8dRO9GH3OTjs2MQxuHDI19VuO
 N3/DOHn+TcoBJlIGNNZrahlkUtc63qFX57mNjMgYtqmrVrEWuKDT/XvFsIDZo9zo9gstijrqhv5
 A+JZdUKiwW0fDM+3XpUz2lsIhzsYJLfNtlkBlAtNw5Ezr0jjt98xA2JwVzbDQbUn3W+A5JvK9eJ
 mw9oi6A4165A/UIyS6OePcrko/9mx5sCQVa+ABJGQdlgJHixPllQAVMW27INrBjfGcEb6b1kwtZ
 e9ew1WbFx7DvxhHwqxtkgt4ScUYC28WB/F22+HbVE27rZ15wHZCYVcFEDZm7KK8ZSUXk8Qyiq7Z
 VNT+YZ9Cy5wd1PRrftiMSA4I54yv7xEWtPTdDjXgY0YsmH3PDFeASaWgkvsuVH1jpTXFBL2qP5y
 wuVu3WdXfZ7XjRKYj5g==
X-Proofpoint-ORIG-GUID: GIpJ2K7vP3lq0gzdF9-h1LkowW0MgJD6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNyBTYWx0ZWRfX0CwnQMwbVynU
 XAJz5+MZ4PX8EAl+nUEpzw6a3peLzHIjluTMPx35d8aOG1aBLdZeIUGo/d30J+mzOl6GgJDb3iD
 ZQwI3xDzUmKeTRf61RLTbdLrloYyECM=
X-Authority-Analysis: v=2.4 cv=Jb4pPkKV c=1 sm=1 tr=0 ts=6b34d6f6 cx=c_pps
 a=vt7ZpyDplQGd1SQmd2LaWQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=vykrG-JgY9OuEDW26HAA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: GIpJ2K7vP3lq0gzdF9-h1LkowW0MgJD6
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12010
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300037



On 30/12/26 06:58, Jakub Kicinski wrote:

> First issue from Sashiko report (Medium) looks legit, please address

Agreed, thanks. flows[i].irq keeps the old number after the IRQ is
freed, so a later teardown frees it again.

In v2 I will set it to -EINVAL wherever the RX IRQs are freed, in
am65_cpsw_nuss_remove_rx_chns() and in the error path of
am65_cpsw_nuss_init_rx_chns().

I will also free the IRQ and delete the NAPI instance only if irq is
positive. An irq of 0 means that the setup never reached the flow, and a
negative irq means that its setup failed or that it is already torn
down.


