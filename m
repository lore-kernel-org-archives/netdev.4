Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797544337;
	b=OUM7pTIUIC13OrkNt+O5y7eYDxSvh0C0LczYNzRU4CW1cnz33tQkcx8WqDotFRNRB0XL
	 Rqpfn4hFXNl/532sLT3T+gvsxIFZd95oK/jXWXp6PgD1BbnAjXImcmZJ5N/GkOexkrAGi
	 BaB6zr8sGEfxxa+ERRsbd9IQ9be5etq+xuua7LXFX4rdwy3oDy+cOuuLlBeiQ02KsiUgV
	 cIqfQlD4TCJzoqYujwD7R2M38Tw/lo3AK+hzATCPEgTNG292wyFrGaXaj9TbxXELV4GUf
	 cInMnohHT7f/kSlfUguDCMQnUOrY1JpOWDRybaXu61Nq96dWnUyTvdDG7V6SYJ7tgnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544337;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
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
	bh=rML9QDKs6IM4FTgntRbfiHIfsIa9daA8Rvcz2xFdZdM=;
	b=fEA49Wu+Wy8IYWj8c4goTW0lvEQCORiTKrF6FmzWc2tteiSMkPdIOOh7AJUNYtXUjZak
	 KheUzFB188M4DogOS3r4SS/2oULYLTu+bYCzZnhX2L/puqDKQN41zNXyz5QqWs/1LegVI
	 S+T/KVrqJaME+0k5sBYuNHHuhZGcHjhCphIFa7AJe/Ws3VLPiiL8f0XoUadlNqj+WUpMU
	 GpQMjGX6hNaUs+qm1G3jQTvEmTm/tvTW/IJTIlgiIkAlBC0+6EMlek4mmAm2W6R7tC32h
	 GBkCAIB566r9/5+SloIRuDByG8CsGQTom5nwn/gzpZ0xOiErc06046PhRiU4yB/z2qQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=J15pDk5X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.68
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011068.outbound.protection.outlook.com [40.93.194.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A8B606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29A8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=J15pDk5X
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FS2QqRzFDY2WQEUc9rVkdU9LkFa8M08I7WjiqnmZc7uMDvOwLmAnXSNByQ6T71YbiwHWVfs80GJRGGVkI4Ui6g9Y9sYwYMGzu2v7CXeVUVWilouqUDIdG2OAwafLXbCFoIw8swcX3ZbSYxDqPgpNgjXmukwKHNMWo2b4RbSwKxYB8rcrs8M8T4puf0Gg9b+aEv52rVplQ2d4NKJtYM6VwXnScvL+Cu6dyWJWdaWVFBDO57egO7IBHobyQ3Z9MDwEVrL9f7GUwvPDG91Cf0SqnCbKAHKhQ4QLlP15b/gZGJMDvQ+6dw7tW4GWUWWCPR6i0KfkggQxbb4b15Gqvztgow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rML9QDKs6IM4FTgntRbfiHIfsIa9daA8Rvcz2xFdZdM=;
 b=gOi1rTQkYVTXLhk0Jj29LFMciRU/XpP21hS86TXtHKkb69110q2ICNlBNvI8jcjAnQQtADAknxSuVBHZqk7wTs2bi6y1uYdOxFXNnzU+SF1QePXPuPkoYPMoIOSb2R5Sk0MUs9zZKRyyMx7q7Dl/Su9CNfQXadWcw6LqWk9RHS1X/QLE4i3ddhOxbFMTvuzAhEIK8mX18j8UvY4Zcod2XhEBYlMuKfFTj9BYg92am968hgaOAXfm+yh00WSprJ0X6vIIro1OB7etaZ8XhxhhYurwKB4R8ptCZCDKGQZgP5Qw2ZKf7ObInvQVQU6bE95/960fVrnWrJ21dLQB5Gxccw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rML9QDKs6IM4FTgntRbfiHIfsIa9daA8Rvcz2xFdZdM=;
 b=J15pDk5Xm/WlArJVmVlHejgtRjSZTGvReknOvnz64zZa3YfG0erw5Dgu6Lv3TqRxoKLT7E51tVYBMaBJ26JZq9JNeR1e7FPo/L057A+mSP/SJ0vpBf1z7xjz5M4k9LAwbaQJnK3hBJR98AQp7CSRUsTbJx2qSmyGIuEGrkYnM/w=
Received: from SJ0PR05CA0104.namprd05.prod.outlook.com (2603:10b6:a03:334::19)
 by MN2PR12MB4424.namprd12.prod.outlook.com (2603:10b6:208:26a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 21:52:11 +0000
Received: from MW2PEPF00014675.namprd04.prod.outlook.com
 (2603:10b6:a03:334:cafe::3) by SJ0PR05CA0104.outlook.office365.com
 (2603:10b6:a03:334::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 21:52:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MW2PEPF00014675.mail.protection.outlook.com (10.167.249.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 21:52:11 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 15:52:10 -0600
Received: from xcbalexaust42x.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 15:52:09 -0600
From: Alex Austin <alex.austin@amd.com>
Subject: [PATCH net-next 0/8] sfc: extend PHC support for EXTTS
Date: Thu, 17 Dec 2026 21:52:01 +0000
Message-ID: <20261217-sfc_extts_upstream-v1-0-ea14ecbedc61@amd.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIJZJGsC/yWMUQrCMBAFr1L220ASqlWvIlLa+NKuYCzZrRRK7
 260n8Mws5IgM4Su1UoZHxZ+pwLuUFEYuzTA8KMweetPzrvGSAwtFlVp50k0o3uZOl5sqHG0595
 TCaeMyMt/eqMENakEdN+NzP0TQX9P2rYv67IWS4AAAAA=
X-Change-ID: 20261217-sfc_extts_upstream-4f90c4e508b2
To: Andy Moreton <andy.moreton@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Richard
 Cochran" <richardcochran@gmail.com>
CC: <netdev@vger.kernel.org>, <linux-net-drivers@amd.com>, Alex Austin
	<alex.austin@amd.com>
X-Mailer: b4 0.15.2
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW2PEPF00014675:EE_|MN2PR12MB4424:EE_
X-MS-Office365-Filtering-Correlation-Id: d4dc388b-c232-4cc8-aed0-08df5c880119
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|56012099006|6133799003|11063799006|18002099003|261022075727099003|261021135927099003|261026121527099003|261102124527099003|261009223027099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	H3A19TwzNwpYgndRdCMa1ZQqZMjtN6ek7D1sXAsZTQ0+ariee71N1CkeLzHw8rsOps5eu9PUWcyO4pbDbN0lMy3BEsZNTqZpMFJCe43ry9kImaNZYHMAylelm0YnK0kCyThKhabyDMW/LVV8oVcf/OfMOxuafkHY8XwDBUV9JZhu4VN/aZnW4iZ7Zr4+FKEzwqtzpGOxMAr653krKvmrVsTSbEN+BgfyaDFz6w2n4sPONG3PdHRkphvVOqlsHQVUZlHTrOVC9esVQ1AkX1SAJy9FccrxlKmfjAHWZZ064+VjtkMZJ94vzewdWOi/SmRDP5f99zPsXwV7Q2+z3F3W5N2/Dep4pqiQVWi91+gSfLtGnURTup4BTqxBejfULB1szRlTQJ8hl0CnAPU4OSqK5rj3ec3GPvgC2/D2qJr/AsF1N+j/g2q3nyXaHmmk6SD1iG3KNid8HnXYX4eIHY0PjSTlnxPl3lVGum/VIwLPAOhgBAB2+EBnV53IDFP0TtohwtWdKhvkZ+N5e7VwWnOdagDqZZzleBUssmrROTx3iPPADtrjmWT0zjvYMOl1qQ+l8fYllrGpG3m4Hdc50Vlg2Vu2GnnFXnHRPBNubXu6kc8xHtpkIa6ZmtkAIwzBePQX6zsXiWiceP1gSshlwoe0LYn7c+MOuHvYl6rq7/np4TgiX3b7tyRxveAKlGLLgQufUTlXktQwHKWw6BiFIfanbg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(56012099006)(6133799003)(11063799006)(18002099003)(261022075727099003)(261021135927099003)(261026121527099003)(261102124527099003)(261009223027099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	eUStH+blPcv41LwHkXTKvORnigk8tFW/M9VBTH6UFu6lygjSHMiupJBd6LGonyPgZUGxKPuXG7ohwN3s4PoyLQHThwaau+xtbBCFWt22NdtYhKhUjLQiNwz8MqT3vcKjYqkpuH7e4LQ+DaXk75euiE2HszCjzNmirH3okG44yNfcBmuYpdrB+DWFnMyj6pflK6VHu9/M4JcrTTP7sWid9PhqIjjbWOzrbKEprZD53Av50CD1p2ixUZjR3gnOI+VHeGyuKfAuYyK73iALzuaj9omm1VBKQ4NEkd4zaKEbXNvtMb15M/RUrEp6IKBevY788AQ4tiBMse8nL+YqEVc11VR/V2NiU2yQyc/jSB02ikiHutO4BvAJtK/VKnrPTpmLSrqkaBU+xHGUzAKHx3ObyP0RsK6oA9XYXlDgQHiOmn2+XhMgBsVXq7f5SqJrTTkJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:52:11.2834
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d4dc388b-c232-4cc8-aed0-08df5c880119
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW2PEPF00014675.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4424

Extend PTP hardware clock support on sfc adapters. Add support for
external timestamping and convert the gettime64 callback to gettimex64.
Whilst working in the area, include several other improvements.

Signed-off-by: Alex Austin <alex.austin@amd.com>
---
Alex Austin (8):
      sfc: collect PHC registration and teardown in their own functions
      sfc: stop passing a queue ID in MC_CMD_PTP_OP_ENABLE
      sfc: drop redundant nic_ts_enabled initialisation
      sfc: annotate lockless accesses to nic_ts_enabled
      sfc: remove handling for PTP_FAULT events
      sfc: deliver PPS events regardless of packet timestamping state
      sfc: support external timestamping
      sfc: implement gettimex64

 drivers/net/ethernet/sfc/mcdi.c |   2 +-
 drivers/net/ethernet/sfc/ptp.c  | 267 +++++++++++++++++++++++++++-------------
 2 files changed, 183 insertions(+), 86 deletions(-)
---
base-commit: 69a014e502b42d2fcc3e5d2e2340b06bbf0f7ebc
change-id: 20261217-sfc_extts_upstream-4f90c4e508b2

Best regards,
--  
Alex Austin <alex.austin@amd.com>

