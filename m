Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.90
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044119;
	b=QWlS7r/Pb28NiJR0HKWMe88ZxJC91e9Gi5qnnPqqyqTLmOK4J7yTQ8ywB34WRP96ZZaI
	 zBNYnVM3g/1vkyVrs0I+rklYNhSW4liFvO23fugJo1Pyr/Z+sTLNq6qLzznIbZDhjkDU8
	 WIyZUXvzhAPCSv5ANpkDNjVuSCoPuQthgBLyRddFMP3vgoxmj5eOOESTggGNaZqRIm9Fp
	 BER4+PBcxUXEvedQcu0gIXJja8I5qZARUl8umVIARuPSJyl4nVoyNMwZFMTlK+ppUAuZm
	 MmQ0wSU7cKSLANMun/utuPm0jABFQWCY62e76aZaq14KkaqstzxL6IjctWKsoGTr87A==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044119;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:From:
	 Date:Subject:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-CLOUD-SEC-AV-Info:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-CLOUD-SEC-AV-UUID:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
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
	bh=mtY+ny3HLEOzZWCw9c+5yXN5IO8MbPIOeJtj8z5SpF8=;
	b=3GBc8sbXg7SvZd4dH9GIhieCxapKvbLqe4rrnxvJ4IoXD2/VWvrw0nAVw66+up7ZW/dx
	 xJ1A3U0HydEhs75gDoExFUOHYDM+HbefUIcN5eyyZXCdIp0rHILGsBwOakN+Ofz/BkS89
	 fhRRK3NiIEtPbhQN4Bzwc7cbE+egKQ7/0v5C/53BSm9BUWGfAluTx3675i97i2IfB7QsK
	 1M4jkxxay4vwHBgHFPkKH6+/ymSL/Wh45vextE6uCJiKvSuzZ4fG/BzBUXnlo1bjXwKQk
	 vXv5CElN8OwBxMyUO/K+3CTO5t0GFCbsAe1knO6qbepA5dos/O1qdiYYxdaj6KQbllw==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b="pB4KeT/S";
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b="pB4KeT/S";
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.90
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021090.outbound.protection.outlook.com [52.101.65.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9969606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9969606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=pB4KeT/S;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=pB4KeT/S
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=t5rOXjKiMKLCRt9SPB5FK1aDO69r4wIxj1uELWJCKfVkkNH4BooP5IoNQ8zoQdiEbJUnDqGq0IRtpvHqan/FqiE9x1AjFyDaokdusDEPy0UUxIpQmLqed7uDCUG0jvJOqW/hSlLASGFANj2i7XawF8ZsrMKuaGRMiDGhmcymFCHwMdcoevVD0/fxZd0Bk2kSZXdoEn/baWvW/i3+QBMhIovHveSresJ8beQfDrPKCP2SzwcRUIoZ6w2rcM9fH+oqnliwCwGXMZCQAtIVDfe+e3UuZ8OMvSWrp6QtziFwX/yCrhMy1XThwKP314MgBvUo3JYYl8DSHHj2XmJTmRsaqQ==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mtY+ny3HLEOzZWCw9c+5yXN5IO8MbPIOeJtj8z5SpF8=;
 b=YAyR7+KuhQfzY62OG4z4OW4RF6/Wonjo7X1AMCVVYNCMqPBZWfvZZwTDFQ05tbwnomc6HEdp2b/PY8qNcGOH1urrn0srwOVVJY7dmV+HEJAZdzGPECS80T71/sVS79sEYJrzWaebJxEek8YtonJNd4G7pWVpEZN3cLJHl8R0NTh0Oihyw2jJHonS5XZRxX1fh1GB21ciE75fWLSo+xCbc3nAY4HGnpdE80mduPYxzuCm4ykUW6AWhy4MJg2q7aZb/PF0mjPth2g0mkEKlWwCp0texPi4R9UBFa1Sxp5DtOeMkpzGAFJLjbAX03NNKAj5ENf8UETMsW+PoU2okujGGA==
ARC-Authentication-Results: i=3; mx.microsoft.com 1; spf=fail (sender ip is
 52.17.62.50) smtp.rcpttodomain=armlinux.org.uk smtp.mailfrom=solid-run.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=solid-run.com; dkim=pass (signature was verified)
 header.d=solid-run.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=solid-run.com] dkim=[1,1,header.d=solid-run.com]
 dmarc=[1,1,header.from=solid-run.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mtY+ny3HLEOzZWCw9c+5yXN5IO8MbPIOeJtj8z5SpF8=;
 b=pB4KeT/SXRdAyncofSMFgwVfwuksfIL7XgYx30uKiM5nL2qEie9yqMSZaQhiw5A3V7iKMbx5NDTjM4fts5IGjkkpDu6PmRIg4+UOwNSd6NBhN1ZOU555YaTMUIPfgEETAakbK9Er0f7dnvujIu7tEU2KqaFw+AKE6g8hA3KZAO6q6zkof5w2S+SMg75gl5WM4Ad5hR7NdkwpVd2ER9TV5qV+HBeRZKmxz/n/ho3Y6JtBN4XPIWe5DQSlj3PGn/7gQ4H+oEes5Ka+bcakuZtrxCVAaaGYTQq2H7adBOjsXn5Yzq0FGO9/26VkFluRWFxr1VqHeAyYQEDBMc12XnPy4g==
Received: from DU6P191CA0055.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:53e::26)
 by AS5PR04MB9969.eurprd04.prod.outlook.com (2603:10a6:20b:67c::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 23 Dec
 2026 16:41:55 +0000
Received: from MAD0EPF000008B0.eurprd04.prod.outlook.com
 (2603:10a6:10:53e:cafe::92) by DU6P191CA0055.outlook.office365.com
 (2603:10a6:10:53e::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 16:41:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 MAD0EPF000008B0.mail.protection.outlook.com (10.167.241.132) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Wed, 23 Dec 2026 16:41:54 +0000
Received: from emails-237061-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-189.eu-west-1.compute.internal [10.20.5.189])
	by mta-outgoing-dlp-526-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id E13148069A;
	Wed, 23 Dec 2026 16:41:53 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798044113;
 b=ocMyiVlYO6sn1l915ulHGzO1PKcIq5RzGhPge59BEnCe3cL03YDFyxN87DX0FFdeQ9IeA
 iFdDV6Nei9UIsSKNJvq76Q9aVdlNeuSmKvMIn+gYZtA89o2JBKY0RvxX2p+8nXNCL7pI8TJ
 I4LYceuIgcSWfAiUtH7omusAWUhePxQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798044113; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=mtY+ny3HLEOzZWCw9c+5yXN5IO8MbPIOeJtj8z5SpF8=;
 b=EUUdXFO9RnOC7umKSDDEvZIlz59Qvx8Etek83ZF+LHzctbPxKgy1heZsSq456mBTTglD2
 QkwWEC4Me7wdEHfPnfUKXyE4yxWkn2en8xDZB2lXTB94jru2farwlxPQbsqMfwZvSR2uo+l
 2KkNQNy0FlB6nrX7QQ8cCyzQS/Q010I=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mtY+ny3HLEOzZWCw9c+5yXN5IO8MbPIOeJtj8z5SpF8=;
 b=pB4KeT/SXRdAyncofSMFgwVfwuksfIL7XgYx30uKiM5nL2qEie9yqMSZaQhiw5A3V7iKMbx5NDTjM4fts5IGjkkpDu6PmRIg4+UOwNSd6NBhN1ZOU555YaTMUIPfgEETAakbK9Er0f7dnvujIu7tEU2KqaFw+AKE6g8hA3KZAO6q6zkof5w2S+SMg75gl5WM4Ad5hR7NdkwpVd2ER9TV5qV+HBeRZKmxz/n/ho3Y6JtBN4XPIWe5DQSlj3PGn/7gQ4H+oEes5Ka+bcakuZtrxCVAaaGYTQq2H7adBOjsXn5Yzq0FGO9/26VkFluRWFxr1VqHeAyYQEDBMc12XnPy4g==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by GV4PR04MB316150.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 16:41:45 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 16:41:45 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 23 Dec 2026 17:41:43 +0100
Subject: [PATCH net v2 03/12] dpaa2-switch: Free the IRQ before releasing
 the MC IRQ resources
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-dpaa2-crashes-v2-3-cd1db8dbac5e@solid-run.com>
References: <20261223-dpaa2-crashes-v2-0-cd1db8dbac5e@solid-run.com>
In-Reply-To: <20261223-dpaa2-crashes-v2-0-cd1db8dbac5e@solid-run.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Ioana Radulescu <ruxandra.radulescu@nxp.com>, 
 Robert-Ionut Alexa <robert-ionut.alexa@nxp.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
 Razvan Stefanescu <razvan.stefanescu@nxp.com>, 
 Bogdan Hamciuc <bogdan.hamciuc@nxp.com>, 
 Vladimir Oltean <vladimir.oltean@nxp.com>, 
 Josua Mayer <josua@solid-run.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: FR4P281CA0327.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:eb::11) To MMZPR04MB400504.eurprd04.prod.outlook.com
 (2603:10a6:190:28::8)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	MMZPR04MB400504:EE_|GV4PR04MB316150:EE_|MAD0EPF000008B0:EE_|AS5PR04MB9969:EE_
client-request-id: b01b1e93-4a30-463f-950c-5ebe7a3523f2
request-id: bfbd49c7-f120-4b00-ec76-08df6113a17d
X-MS-Office365-Filtering-Correlation-Id: 35e3ba37-758a-432d-0c1d-08df6113a709
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|10070799003|1800799024|23010399003|376014|7416014|52116014|366016|18002099003|22082099003|10067099003|261009223027099003|261028144727099003|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261021121427099003|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 6kjQ5jdE848FwvEMshWtOROPa5ZmVrAmLLLFLtIko+NXKXf4zrOqGiWYWRweWOpbIgXiqk1dFm0lYbjcM5qWG7gSwx77380x6BoddRqBjM6fe1dbqgq5tLQYDqfrYRoROwsaZXGBbJupgDXDZ6LvYA2aPY12eyxPinVbru8rJ89MLrN1X7TGQ8eHzz+F09Z783ZzNRe8zoHpVxgkx+h38+qLe135adJiBSUW89bvtrgK2QgfjzNSqw4wQaTPL5k9fiEBkHb/vLNIEJ09fjak0Xj/8jlrNofW87eGH1SJPaSR6qI++bxEmnTExRw4jghkwEvczv1+hqM7O2UTTLBfri7enzKRe3n7osgNRPI/QCuCt0rNCyWmAaooI/yQOx5FTDO3Aba8YP7pqCKcKr1wRZSRESauAfCt24SMAzy7lgX3gHUKNHzijlcftOlFWqJ53QhbRM7zO7l9q0FGZOZk108Nqd98yBIN8InmRPwgEpz+UD62289eNnab2kfHhEHrQkixxrApSw325mM/5dYVUwHB/dyGyGS1kBmmFrXF1IxCPKwjKZdMI2d4XkbyqziMxv2pHCWEhmexz/uVXlhFJBhxoXZGWma7dgtUXm+PGbR5cgQquxPky+g4OAkRxyro+anT+U/KqzYdL2Yx8lwjgV1acipG1xWuEtl/wMMNPIg=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(23010399003)(376014)(7416014)(52116014)(366016)(18002099003)(22082099003)(10067099003)(261009223027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021121427099003)(56012099006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 eQCme57VzBQN2zwo+foTRo/0uiAg6BUyhe19NtezF7UZfokkizgUSyMVY4YbQV1UqPsVvjnbphJvPO0CzG47MQe5wXrJ9z+9wMKar5zqMB7iMd2tUfQ1H1N7g1FfmaTrqy2+iazN0Jw1uOAM2nijQl2yFTL3PV2X7J2JfQfe4sZU6DpU/bC0e6d88W86hwV9ep/eY9LGxgj0MWhHyLauOXguXiZgRnJVdFUdoq2TnIVb4TfTZuzBfVCpHJfzevBaF5NgtWG+6treNd+YPbyd6cT3fQ/2PqUGS+a+GUWPDWB3U8psgIgzCHocT1Go46NrkI79A1zGQ1FD5HEelWgdxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB316150
X-CLOUD-SEC-AV-UUID: d38e9314f1314c8699b06b3f305ff62d:solidrun,office365_emails,sent,inline:59c1a250efdf79ad31da26debe23b10e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dgserlZpE2yjIolRhTqO648/Pa5VlS9dUJlW6e+1JFCFD8HRoHzHADjzaZ6qI1sN1IngEVO9x9WxBkvR5DaqpZQi1vC2mUoZmbdpzN76R0N8BTzp0VDT2jMiy7Rb7+F43kGQOpfscLY5CY61G5tPenVSNmr2IdDdsZHCuXiD7W4XI5zQM8IwHL0KLwYqc/KNbDkz0P9C3w5xrZAQMifdhFGdq/+9XHyU1QNYOdtyaq3N/vVwRX9UmS5hqXE2io0YJvuZofFK8mtAKPWpoBk0R3eTltyDnHqOnYQEo4hgEH9pe7W/iKG4xipdH/iSs15wdCk96/BxFWsDLePqzlKZFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mtY+ny3HLEOzZWCw9c+5yXN5IO8MbPIOeJtj8z5SpF8=;
 b=WDj5PvErdVngejZ1DK/bGOjZ+xpZUar/YZ9VAma7pbnazf5oEigq2GudZBziVCxhQ8bEzx7Qly/ZK5+3wsLeJExH1MPaqMSXj3m1OfQnDINmsYP+yIkZ7HsPqjikyinE1T2GvXvJ4uz5rNl/J5UTKgCMqJe6bqPXN7n0jUTTQHnNfdTfyL9RnG6X4lydVZcmQvq5xmn/V2eAg+UoKU07c/8XbC2S8cK9C1Qmn9gBCV6f25hwxzQSe2fqLFTHSgO60xtJCZpzXCU+m772rR+wXff7x//0fqphN1Gxk8jJ2xrc35WPn80qy4c2uX257wAPXHcmtFm5XqSJIxARZI7miA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MAD0EPF000008B0.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	bfbd49c7-f120-4b00-ec76-08df6113a17d
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|14060799003|23010399003|82310400026|36860700016|35042699022|22082099003|18002099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	OCmzwDPjE6MSCvj/wDf5N6bn567vy82eXLvj8Vr33Dijx+pZK3CkSm0OR6h+Tb8RgmbmMKcbnilOMJdaeC6QFXnJ34vJSLJaaxvEjYlARBIYURfMldfbBIwcRqvr9j0adNBZK1tlOGqvqjZoyKz/qHQ/MbF+OzlBlciQk6jVXl3gq5XvSsCqCANkrw+iY0tw8jLCad+rpJlkpmkceZiUPXAytraabBAsnP7JXCM1hAlD4wjYb/iK4fuLDtHNnIhWgP+uXNT62pOQRtc0coPBmSt3ShRhkI+O2t63yFWcEICOnft0omXaIRE/gBN1qFkbSFaayMSqlLeNkmESqeKuhPLo3CWj0/RMiBx5zP/3sRNOviHqSdE+AmHpOmuRhUO3DUjkliBWiXi8m9EgnfM0XeYO91eK9GHp3IbP7Bv/iyzIfdG+pOS2qXA/l3QkYjyGkDPhkfNkGiapF0Xlfo9uGd2oiglHgGCc7Zp/og5ORtRRAXzJqC2wIAPHASjwSvJNXNfbHRab68VSUoeetm3pMmgqN5qw42SMnSgY9F9Hel+evBVr1RNIkHTaUbWR6bKicJZ9AeNkiwKSJaQhxtK5r/F3vw11kxmcNfDkd9hDxROjFpBviovqzHZpLS8AiGwFWkRbQPrySvtnjrgLLU8gfGwRXY7jQfcfsPfEyqGBAu6Jv4umm+mrH0ARe0+cy1z1vmgb4s2r1NxeH4xBtmVY/A==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(14060799003)(23010399003)(82310400026)(36860700016)(35042699022)(22082099003)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Y5aHrwr3Ked4nt8+ZoTSyuqD6AckqHxuk2ZwlZOou6l1Dvl0DmRPfo/NlUa5cBhyWErfEtnDneASsNj71pwCpSTq/2W8PCF9eAXHrQFAqXmsF03VzgL2Cyyu5jvFAY56BTg1IkSyEBk3jqmJW6EtTh8QwVyLJJAnae1Dnx5oMwnPMpTV+rPcMiP8rqyXqDVeo7vsH3ZXAU7BGICwO1kOYK33lOvu7fe/cJDZA0RXWnezmoZP4Z8yfdzFY17MOpraqh5V+Atk9dH53MBkshucP2cWTzMAfVTPNLO2pL5vHt7KMa4LKAvrtN5ZbygksbqkkhpMUr0U1JndidGp3lqaY2N7DXfxNmzCWLKsR9AxoF6f3bYRraHNnthDPwf3ZRQTJqArC83ma3td/8aFdbXsjY/2KRRDxnIapiSL0fLqXK2a8zp+mXHW3LLWd/XjpE8w
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:41:54.3214
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 35e3ba37-758a-432d-0c1d-08df6113a709
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008B0.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR04MB9969

The IRQ was requested with devm_request_threaded_irq().
fsl_mc_free_irqs() returns IRQ resources to the MC resource pool without
freeing the handler. An interrupt can therefore access the freed port
netdevs before devres releases the IRQ.

Explicitly free the managed IRQ before returning its resource to the
pool. This also waits for a running handler to finish.

Fixes: 44baaa43d7cc ("staging: fsl-dpaa2/ethsw: Add Freescale DPAA2 Ethernet Switch driver")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
index fe8ac5e852598..8e76e59a54db7 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
@@ -1830,6 +1830,7 @@ static void dpaa2_switch_teardown_irqs(struct fsl_mc_device *sw_dev)
 {
 	struct device *dev = &sw_dev->dev;
 	struct ethsw_core *ethsw = dev_get_drvdata(dev);
+	struct fsl_mc_device_irq *irq = sw_dev->irqs[DPSW_IRQ_INDEX_IF];
 	int err;
 
 	err = dpsw_set_irq_enable(ethsw->mc_io, 0, ethsw->dpsw_handle,
@@ -1837,6 +1838,7 @@ static void dpaa2_switch_teardown_irqs(struct fsl_mc_device *sw_dev)
 	if (err)
 		dev_err(dev, "dpsw_set_irq_enable err %d\n", err);
 
+	devm_free_irq(dev, irq->virq, dev);
 	fsl_mc_free_irqs(sw_dev);
 }
 

-- 
2.53.1

