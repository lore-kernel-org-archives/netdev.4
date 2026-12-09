Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838400;
	b=kBPCCAqhYDm2tr9j71TCjeboLYZRfaU7xryr8gaHfOLtMcDTu9BDUX/o1FqkRORm26ry
	 SH7RU7I3eOVZSiwa1IYBK5S+dYG22M3hQ4BTiHPFGiJF3XeFLuQImxVCjJR9OFAY+Xus3
	 o7LLDwFRI0uj4VuRnNU3yVMKfA1q24Xu86XdSNjfkli9b0ZX6zyzUHiCylyO0JLjfoyGy
	 kMBPE0DYwLY7+estqVZNOfd89MrGACIrEjQqts/AqR61nPJ1ORG7HYCmQqyP3a+VTZv20
	 8/knbHnONgQlQHxN5+mg+dPvzni6WZzmyhjwdadNElm5I3EX1Ncyhw50SJQI3Xb/snQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838400;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=kwlVJ4HeGMB29ngyHz2oVYn+2A2LxCChyPBIEbrdDLg=;
	b=CGhbYjgQ6tqa95SGFJkoYq+Ds28QPreoTjR8wz/yVosR+fsV7PAXHbUOfbPbraW4Si6o
	 jG/zNaWXP0t8qnAdVKkRca69G19xez9CVaDv5OSsLeO9lxTW/49UHZxWGyySWpNIUpVS7
	 3m2cLWcFV+goCQvc1l6kJFAbl5GhxTb05u3V6zBFPuzexnMOvRw0bRVF+Eua7pUCMAcqi
	 lF4LlK2JcQdtV2z+uOJptm0GDWn1yWhUK+YjLK9wzuckiYZX3fDLJ34feYsgwDgZzDVY/
	 hMxysaqTVu8GM3WHn46Y34L1N6tXFJcODGuF1cWn7KyeCyNPnaN0lJ0m3MklelnceyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wKwsZnuj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.15
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011015.outbound.protection.outlook.com [52.101.52.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493D2606A339
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 17:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 493D2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wKwsZnuj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=adMAHsrtS3sibZ9n4YkWApVWzDI89+3gktnkaGpxqhTHE6uqnHpEUAmstcrmzAshrFqOEa+nOOv2wL2rlUo51+3f2fmkMegjzZABQzDy6h2T3jdHdt1jam0NXzJK56y6BoSHLlV7CGXiBvft4erHeMmStablSLBcQsq+Zwp226sIMkB/aIA3A+Ti1W1zt872hIaW37iF9nS4cH4BQF3MEi/M/t5L3p2u++5BOxeUU1TvgHOYee4NZLGSVZ86iebF7WwWYug4Wybch9xVh4Wt0b5ilBWoXK+JZHA6V01HKJpj19pWDDojkgNuvN84A2rm/v0Ftv9s0kC4XFbA/4/5uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kwlVJ4HeGMB29ngyHz2oVYn+2A2LxCChyPBIEbrdDLg=;
 b=JsQl+2psWjTg1LP+3GARkXGzLrcUoatFvBJN42fHh1NO57ijcCNBTy7jGTsjS7kL4kVChgKwmuhfz1aN8Aqeu0MR1pV49ugkDEdggthNoZyI/SzLG7WSXuKCEFBp4tGbhTjgouMdrsJBtNYKGgi4qdbCOe4l+9cjiGJXq1wGDLQV6h/3fG/i5KOGV127rR6e2BXpRmHBTmlzIIQt6H4JN3YrBXjsFi9G21ObPSkhjL/gJzI6QcVIcEdCVVoi6ASF72acDQX3S/9fEzkPtTJUTjvoOnl2wzGzH17dKIRer3BaKFUSS1NORlRAHeKtUQk1G/lvrfSqxqUo6CrjucAJnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kwlVJ4HeGMB29ngyHz2oVYn+2A2LxCChyPBIEbrdDLg=;
 b=wKwsZnujenWCu+RPdCdDB30jR/bTiDGbA1W3PIay5vAKhUmCkRx/HKN5XmUTLybfpS5K7izu1nZrr6miRIUFXnZkS81nXOMutXZ1hlKtqNv+bZ814u+OfGW+Fpz1myYooaCkPJK88zCxVFz+Dt9KG2zDc+0aBjmLBSsI3EQqa4o=
Received: from MW4PR03CA0193.namprd03.prod.outlook.com (2603:10b6:303:b8::18)
 by SJ0PR12MB6965.namprd12.prod.outlook.com (2603:10b6:a03:448::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 17:46:34 +0000
Received: from SJ5PEPF000001D0.namprd05.prod.outlook.com
 (2603:10b6:303:b8:cafe::60) by MW4PR03CA0193.outlook.office365.com
 (2603:10b6:303:b8::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 17:46:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001D0.mail.protection.outlook.com (10.167.242.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 17:46:31 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:46:02 -0600
Received: from xhdsuragupt40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 11:45:59 -0600
From: Suraj Gupta <suraj.gupta2@amd.com>
To: <netdev@vger.kernel.org>, <kuba@kernel.org>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <pabeni@redhat.com>, <andrew+netdev@lunn.ch>,
	<radhey.shyam.pandey@amd.com>
CC: <michal.simek@amd.com>, <linux@armlinux.org.uk>,
	<linux-arm-kernel@lists.infradead.org>, <shubhrajyoti.datta@amd.com>,
	<daniel@iogearbox.net>, <andybnac@gmail.com>, <git@amd.com>
Subject: [PATCH net 1/4] net: xilinx: axienet: Fix NULL deref on remove after MDIO setup failure
Date: Wed, 9 Dec 2026 23:15:51 +0530
Message-ID: <20261209174554.547951-2-suraj.gupta2@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209174554.547951-1-suraj.gupta2@amd.com>
References: <20261209174554.547951-1-suraj.gupta2@amd.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D0:EE_|SJ0PR12MB6965:EE_
X-MS-Office365-Filtering-Correlation-Id: 486b9e6b-78cd-4153-de8b-08df561c5c52
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021123027099003|261028144727099003|261026121527099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	CkAUnE9vbGkMrsVG7fcupHwMeO2mtiXaRppVcBWQvkqM7BmfVI2A55VIhJvLYCxf3MAMoRIbgMI6qGAjaQEkIdRkJGndNPp5eZlakgwBzBl7QS8ZxcjxakMFIV7gKyGk4/jt/NtQ8TEHyf5/+SiMk+HigOivwPh/CSMIWJh12LwoROHde4XA9q736KLKFYgxgMtTQcojs/XfwbCDMGseh4A1NE+P3yW1M8k6bTpDYtooKqky3USpbyKuR+B+n9xD0wW0xGCVstLwePuDvtqMQby60PaF60zRFv601Pde8IvrHYSAzhZ29QyDASlz1KeSE1K3gsMt+jfvcYHxuaPyTEtydwGcZJ9W7WDSTJ+yxfZfxGwrlaNSxtkUKAPg3LrVMhfjbM52nrwDypG8wv0bC0gAlwCaEfe0s7iscF8hwv+BRWy3LrdbybFGVLZ1IdOvN5HG+5rpz93ol7i0wrwo8l3MgST33sThDsdT+W1FU1Z3zVH6apQaytTbB3GSyhxmqTzfcfP6C4jodh8MQOs4xAAqkzSGKU57Hi3nursxUloRqqpZNXm1mm8Rt2LljWRivPoor5XZL39OWa+lF422ic1F5WnSnwVH3LZBa0V81VDkaPbq3fOpEpiCo1AuBkjoEiPFpTjHEOEGe7H8tIA8TWveFOB9icpryzQ8QmqQs6Y8Y3GeNjhqeM/tPYBe9BW6TMamWgYDvrSE4zuibwKKrg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021123027099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	esEgSFGCOwcEXftGqDmMNnot4VpMGvMEWmSS9/sILUcNwUG2tF9/Ob2eSHlGX1l2ViLm5EDpQzWXim/azhDbslzH+spqlmS1xdwaLHu1dc9msQMs/hiBSJT+WM5exSF1kZwNmOu/e1ine1mv81pnv8BpyBAP8KoZI53WxotwSjQl+w0I0aK8mpbHE94ieQPxcmUByU1iZonD7mai4rVMPPOmo5ydfcyB0bQ5xQECv1jU2gc9wzyxmtyacrYcZk95Gny8X8UldescuMKXo1Nj1Jwm90JlGaO4ZQPUUDo3wyk4GGSsIWB0hsxedKy2PZIQuk08s1yFPENxZcRH58uUcYkeLs0QesfM2QzuQK04dDEiE6icusvc3Gs5IfG0Wlooo6n6G5PJvvV2zyRruHO6Qg+QM/L9QKmn5sOWagiznhU+uNJNxAOyPhNnMxZwh7B2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:46:31.6831
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 486b9e6b-78cd-4153-de8b-08df561c5c52
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001D0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6965

axienet_probe() only warns when axienet_mdio_setup() fails and carries on
binding the device. Every failure path in axienet_mdio_setup() frees the
bus and sets lp->mii_bus to NULL: an MDIO clock divisor overflow, a
timeout waiting for the MDIO interface to become ready, and a failed
of_mdiobus_register().

axienet_remove() then calls axienet_mdio_teardown() unconditionally, which
passes the NULL bus to mdiobus_unregister(), and that dereferences it on
unbind or module removal.

Commit 03bc7cab7d72 ("net: axienet: Fix double deregister of mdio") made
the failure path clear lp->mii_bus to avoid unregistering the bus twice,
but left the teardown in the remove path unguarded. Only tear the bus
down in axienet_remove() when it was registered, as the probe error path
already does.

Fixes: 03bc7cab7d72 ("net: axienet: Fix double deregister of mdio")
Cc: stable@vger.kernel.org
Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
---
 drivers/net/ethernet/xilinx/xilinx_axienet_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index 8a50cad1c104..9b0897954dca 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -3237,7 +3237,8 @@ static void axienet_remove(struct platform_device *pdev)
 	if (lp->pcs_phy)
 		put_device(&lp->pcs_phy->dev);
 
-	axienet_mdio_teardown(lp);
+	if (lp->mii_bus)
+		axienet_mdio_teardown(lp);
 }
 
 static void axienet_shutdown(struct platform_device *pdev)
-- 
2.25.1

