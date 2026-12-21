Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.102
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845827;
	b=hkSGRzZ1u6ufWJsjLjQ95m1sRU2ez8ir0Y7aZN8tBaobPnG89SgVeh7153IglNThVt55
	 U0gYUpiHfuu2qoSNuKiOAK0+MLCjsbaaAnKa7HOxQRNNSVEY/XJi+luLBo7GAslfdcT5U
	 2FCpXOy2LImuUKfGd21oD2qvQVLovWcsQupONsk4Zz6TSCH5F7sP4yD5+0TUph1g9JaGJ
	 9tTIf7S2p1svoE1S+IcNRLpebGqALwrVIS4ES2Hl3qWkahOKII3yfou7DgTsCz2BEqQKX
	 pV0mRRKmVinM9vtyJGD/zLkJnmBNA0AvZQguyIJKnbl91Ced5g3bei01BlNxG/ktOwA==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845827;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 Authentication-Results-Original:x-ms-traffictypediagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 x-cloud-sec-av-info:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-CLOUD-SEC-AV-UUID:
	 Authentication-Results-Original:X-EOPAttributedMessage:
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
	bh=80LGvSNGoWFaf+djBCcyRBXR29s+cOdeVKLTUr6Be+Q=;
	b=azsIjG+PFWlQpzD7qpnKNrcJoxoLeuIKv7ZrF391Y03c4ncOmpXAdHMafLOaItxema8V
	 hAsenh1bjTv0Wq8DxYJriB0SyeYbjjha7K5q5Y8517EZ49oCtWTibRPmrGTLLVlrlsw+v
	 jsJLbWR0TawxjYqtjKc1Y/X2lBJlwfRDM7LRTUzoneOGIfC+zuTvh863nPnpYTsC2q1TU
	 LFe579m7X5alxJ7Aax+Foq1pGZ2s70NdIr1FuLToPDib9evN6C8aPYNjs8rypVunyaxfq
	 1QfBnxgjbt57CLSCmAQcBw3W/ct7DGjHEAL2hPdlIfA8TDGv0X6zaZ8aekT1Wj2543g==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=PMDE9lrA;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=PMDE9lrA;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.102
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020102.outbound.protection.outlook.com [52.101.84.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C7C606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=PMDE9lrA;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=PMDE9lrA
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=r9yS4KW74Z8sxQ9nQ+aFZVYc5ov7gUVkQUrk3BIMnMhLmnfHfyKx9LxmR+GiMwli9Ip7cislcfnI1rkZuK9F2hwdZy+BcC59fKWQmUWtaS1MY6beJBfPOkshfFHExvqKAzT90xPPnk0dhinJDOHxieqV4B2mBwGqNC4ExGtoWBn61wu+2327VZOKChZQX8FTCcCkqI64b8owDg2luPwjgpuWJu/pr4AtTtNc+mDKuDN1jMOJwlaX6YXAQ3bIxidZtrf4Wm6jQitB9FdItRR/4KRC3IM9bxYylZF2xxqjCazl6tkogTMdQ6sdIBwmpaa7c065GhYtQa6YerfzYRboyw==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=80LGvSNGoWFaf+djBCcyRBXR29s+cOdeVKLTUr6Be+Q=;
 b=Wz0WviLKGZW2LacR4wrXmZ0jPjlykF5iWTjKJiSEBdTlb+b9ZT8X9e+ICs6KR+qR+PeB2KSMYZJczj7OzmkMb+bOFl4lye7EYJIWUa5V3WxDH1ABs9aN/0VZ2fW6iGxAiGs3/9ctvDiGnnrSViBQpjlX4ooArxo01wnQFeZqQKVgi0IMgo0Ee+vewQc1tbRWQ6ZdTVJg0z7xsteROG4V7HUFHWRntv3VuQSlJzcl8uSQIqS3RMtL1chdnR2lt6wgIea2ZjJXcDldjPttW5LzB4I5J8dOh1lC6gkuZ2zU8xPxvnR+QfgPa+ipsMvZqe1X0VWC+JFk+DJfXWHhpCsVTA==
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
 bh=80LGvSNGoWFaf+djBCcyRBXR29s+cOdeVKLTUr6Be+Q=;
 b=PMDE9lrAGtf+s2Bbx9msKHMbbFHKW/5m3KzUCLg2S2Fas3blYd+t5/wRUCJc9OsmSYGSQ2J5q2O7uo8pgynDEHb5Jj2qK86S291Bk4A1PQY3r26TkpU88Bd7a1wOx8QmE7P8YT9HiMQQdwX4r1FiM9ZOzHsHOyfRzEidoOga+YKUwnkiMp/so+NVkQzfeWOd02dIK0dbagVvKcrN5Lxttn1ceu1rhjaz6C3IaOobdGThWiqLo2COapYWC3QURyR3rkLkTTGBTkoBQz5A0FffWo7X8nTp53nwtdzdAJehNQ7B/NIb9w/KaNy0afUbE7MLluOrgUl8NWUrVY7NNYuhIQ==
Received: from PAYP264CA0012.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:11e::17)
 by GVXPR04MB11689.eurprd04.prod.outlook.com (2603:10a6:150:2e5::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 21 Dec
 2026 09:37:00 +0000
Received: from MI3PEPF00008494.eurprd03.prod.outlook.com
 (2603:10a6:102:11e:cafe::12) by PAYP264CA0012.outlook.office365.com
 (2603:10a6:102:11e::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 09:37:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 MI3PEPF00008494.mail.protection.outlook.com (10.167.240.155) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 21 Dec 2026 09:36:59 +0000
Received: from emails-3890054-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-230.eu-west-1.compute.internal [10.20.5.230])
	by mta-outgoing-dlp-795-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 2115D7F4DF;
	Mon, 21 Dec 2026 09:36:59 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797845819;
 b=iveVoLgmFGGoqSrt4RnEzMCUQI0nfJ6yvoyf/K47rDOPlJKwdZfgUKtT2co8/pdyTg0S+
 42ogat5RwG/dxXpXerbAu4B9cnBXNqjn0dOYn04fPd7YfwgJe3zOoiF9WvTfYjzMw3PWrxl
 0joPL8akOjX1po0xp9wmmfAzjGk6jlg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797845819; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=80LGvSNGoWFaf+djBCcyRBXR29s+cOdeVKLTUr6Be+Q=;
 b=nhi+GWU13zzWyXWFqYghMsqTSrGdi2pP32PtzUle/g/hnKfX2tqIF288wC+YSI1vrDWAZ
 pFqPnRSN70Pj+mJb7ikQToIx1b6zoCJS3o4PxDhx4w4Lvb+cN7h//5cxbnKk9qbTLvt+j9W
 OPNinUVsSQ4TbFMeVamCoEVIFbyMcb8=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=80LGvSNGoWFaf+djBCcyRBXR29s+cOdeVKLTUr6Be+Q=;
 b=PMDE9lrAGtf+s2Bbx9msKHMbbFHKW/5m3KzUCLg2S2Fas3blYd+t5/wRUCJc9OsmSYGSQ2J5q2O7uo8pgynDEHb5Jj2qK86S291Bk4A1PQY3r26TkpU88Bd7a1wOx8QmE7P8YT9HiMQQdwX4r1FiM9ZOzHsHOyfRzEidoOga+YKUwnkiMp/so+NVkQzfeWOd02dIK0dbagVvKcrN5Lxttn1ceu1rhjaz6C3IaOobdGThWiqLo2COapYWC3QURyR3rkLkTTGBTkoBQz5A0FffWo7X8nTp53nwtdzdAJehNQ7B/NIb9w/KaNy0afUbE7MLluOrgUl8NWUrVY7NNYuhIQ==
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by VI0PR04MB10832.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 09:36:47 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 09:36:47 +0000
From: Josua Mayer <josua@solid-run.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "ioana.ciornei@nxp.com" <ioana.ciornei@nxp.com>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"linux@armlinux.org.uk" <linux@armlinux.org.uk>, "ruxandra.radulescu@nxp.com"
	<ruxandra.radulescu@nxp.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "andrew@lunn.ch" <andrew@lunn.ch>
Subject: Re: [PATCH net 4/5] dpaa2-eth: Stop the MAC before disconnecting it
 at runtime
Thread-Topic: [PATCH net 4/5] dpaa2-eth: Stop the MAC before disconnecting it
 at runtime
Thread-Index: AQHdi70uzY3+FqXJj0SkBEslNhOiybdhGm2AgAYrrwA=
Date: Mon, 21 Dec 2026 09:36:47 +0000
Message-ID: <8993ca19-2a35-4ed9-b435-36345f9fcb96@solid-run.com>
References: <20261214-dpaa2-crashes-v1-4-6e48e8b23bb4@solid-run.com>
 <179750657118.3147.378567442215225727@kernel.org>
In-Reply-To: <179750657118.3147.378567442215225727@kernel.org>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=solid-run.com;
x-ms-traffictypediagnostic:
	MMZPR04MB400504:EE_|VI0PR04MB10832:EE_|MI3PEPF00008494:EE_|GVXPR04MB11689:EE_
client-request-id: 4e6814c9-efaa-4877-8440-7e202eaa646c
request-id: def33378-7544-41b2-cc4f-08df5f45eec4
X-MS-Office365-Filtering-Correlation-Id: 05626c75-df73-44f5-c648-08df5f45f61b
x-cloud-sec-av-info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|7416014|366016|376014|23010399003|1800799024|10067099003|6133799003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261026140227099003|261026121527099003|261102123227099003|38070700021|4143699003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info-Original:
 5AIQV5jnMbpsZdLezMZRMY05aSuL4SuNhp5tR2ON8C6gSqbp80lQBdgHRuOkq+ZzYwA+ERuqXuhhGyifA5RD9rByjlcWdp9Kvmg4I53+ka3MufK6PwngFfyD14OIF880NsDOXMasyDbWqwbDNRZecYx8QsHL479j1m1ZMeYu/i0s1wpN0C4jYM8K8wNEEnM+RZOJ3pmYXjHy0AYHLieKIuNuiFAFhX2ToRUCNUsNo5qtPisfytXYi1ArTk6pjRcQ30qVJ+OIkStRiRyVmY1ejA12AAwRW7CvTJglPcyhbxSemQYIQhWYFFqs4M+sNXpGq087pq+BQRWj8mrF4/UruuA9DURCFIAki+MYGT67XAwojBseRJ02BxO8gH4gJ6ZxcBxJfNRBNc66n4v+oJmMYy6kuOqWOpjmwjgLQMsNzhQCnNI8Q+7ms3QgVLVNOFk/BQcaYl+szf61zjaj0SS327xYYzS/0bZILFEAjKmB9jQy+INsaD26oSAHWvjvbW3lLD+3uyjzSD09fGdTYudlP5fZSvK9/i1D9GdVCJ+lw7VFHnh/CRaWQrB8wsqR34ptd6xPkig/n1urdav2vunRoBOtVKA/95AqpOs4yF57IZbI8nY2KqIbtvjaY5vbt1F0eFvX47s/zCyOHJtR8KDkGzbQ0Wyn1vKIGeqpymsF0MkET4omUO+sOsYuP7ZfHSa5v6PEydMtTlnnnNqwWSTUw0q4yP72hisrMjkZfZjznPA=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(376014)(23010399003)(1800799024)(10067099003)(6133799003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261026140227099003)(261026121527099003)(261102123227099003)(38070700021)(4143699003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
Content-Type: text/plain; charset="utf-8"
Content-ID: <B02207F6B4107348939FD9E0527F7918@eurprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
 eRvP+Yb5rJKlTw6623iIuDPR/EcSFGgxMgScMI3LA6YmMyRFfGYeXWhYTqxZYWIWeAWDqNJ4I4/JGzy/JMapWMc+hYhFB6eX1za3aGYeI4PPttD7P6zErBh/45xU7oVJsK9oeFOqN+GdbZB1V3rbWbH0mzs+T/C1tTq2nZqDc9vi6fzQUBYp/OUxs79JwuBnimlSxESSwce08Qp29QpYMKgdbZzf818j7y41NNU3vOz9tD9M9wpVBX3TsGDQsThJnrbVByWubIlFaSsk7f7OaHGUNjoh8jM3q77wRm/YNJlXb7d2RfBkiQkH5U8HjJuu95lFS/V2iDvkQuF5FE1PvQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10832
X-CLOUD-SEC-AV-UUID: 612605b21e4b4377b1ce9f466f1c432b:solidrun,office365_emails,sent,inline:95c0ea016ef2b11b9805b5dfc8f4ab9e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HAAfNQ14gDFWGxclzZZ8hUq/ShdmbI9Niq3F/aws0vmCgl5ARommzpo9Zy7WaRgeIaeunDge5p/4P/q8Nk4CM8Q01+JSfkhgedF+rICNGWbholFsPHNwcGnh5xMRE49nZao68Yzk2zIJOoxx9j1byy199PJ80Z3Rj2kO+q/erlHU7scumPSUbT05LnJ1r/cSw40oA6xH5YJdrnV5DEB26A3Zi09R/QnihvOI0nBGLGkwBkaWQX9SQe0Hsf4RIo0+J8M1BenpVjK7lfOywQ7R/xhZTaH8bx5glqofpXtONODUYxxXKy4KGK85tKROxeRZhhFKW6o4jxrG4kxO1yijUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=80LGvSNGoWFaf+djBCcyRBXR29s+cOdeVKLTUr6Be+Q=;
 b=UyLLiqHuO3f2lpxG6ksjF8JUdSaf2BoOn8Ha5rRSkFjxyuplHsCPyXf8cfEVmc48Q7jgEjWhfH1oK0XKGQ/yidDejcLfAO5R53i7AnqCziWTSYXpJtmUuaVGTtAFjPV3IUiEviTxy5dUubN3yB4WbJtGpo1xRNWVvvx0mCvVeMfecx3Cx24PtG/mAEoNpcC1UYUWPLZjR4DMvHrzSr2fm4Bbpv7DczDzK7sX9OYZzYeXnghRGL0s4Pg61v5cOCqSR7xmWLYTTnSrfCuYm7RJQFc9kQ84cU6EmVz8c92MF4cfSf6Kik/bfSKAYmjDJzq9SCgjIVvvKOM+oRyUD6CfFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF00008494.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	def33378-7544-41b2-cc4f-08df5f45eec4
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|35042699022|376014|7416014|36860700016|14060799003|1800799024|23010399003|4143699003|6133799003|261021121427099003|261009223027099003|261022105027099003|261022075727099003|18002099003|22082099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4c3zwKTYvURt1dxEl5vNEepT73oU+MjZjrxnII4qHdxU1IQGKk5X37zIhrAYDnrDeWD7w05CGdAP9buiFo89ZDCOb2ASV7zTF17pGX3CcF4M3OlahQgbmavJ0NLzkQV+cq/1bsWs3ruIbzuHIYzqwom8Iydsj2VGCbu+y6guPnTqKA2KV/AbOABsO7rINCaEmMAt25vDg2jeOkqnfeFXfpEKG89tQvcZYR9WxKDPjwqWffWNv5eB3KsrOKf3OKTEM5zsDyywHhz68fEZyJgMbgc+TAihzF+Z4vI48k4M4TNU9JGXgb8AIsi/lW5fYYt3mJaHSVn3LTGZkmv4grUDN2Mk0RdZs3OJMVXWNVZC80QOv0OeliRFq+EVv8N6zss5UidZshWmi57soms3dxN0IuTEiivpmPY75tlN7qhfVlYV4AgSn0Rl9OS+xQv+tAOLmLVb77S3QjdHQ1OCyRe5iky6sIEV46RMJ0513V/WJY9ALrwwnqA5yc3WegF8N9MWD9hSobqrdh2LP06l2yS9go7t7K4yFEF3UYUuGbGurPFwxplEXm7T7cG59m2NcwlX+UIbHItXaCGU84tKaSPSbWMU3z8i7ais/SYNKQS/fpwdQmoEg11d8rY/2snDCZaVV2wTnWwNwtdhak/L0uMZdbdruTXEF9hM+tPSCkg5SUzGQtW/TiHiC3TWir9zk4NtstGfFS/zqR17KmOQkh998w==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(82310400026)(35042699022)(376014)(7416014)(36860700016)(14060799003)(1800799024)(23010399003)(4143699003)(6133799003)(261021121427099003)(261009223027099003)(261022105027099003)(261022075727099003)(18002099003)(22082099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xoAgsgcEEdswvYrz2hIQ+O2bdh6ayNcrbjvTNU3A1eaCeTQIFn8GuCBf7BABmwsH0ot6039O5+oND3y9BZGUblkJSn1Uspwsbqg9ZTbGGz5cyDCVsAxyrLpFy1XHHfTn4EYylyimwXEA3O74mIDUGLkrkawLCSmUMF7PVt3LmZ+U7S3SnpMC31Vmr7hoVhs0dUqrZlqwS65lTzQ65yqI656PqxzT/lyCWDJdImZz1qfVubdwWUZf9QQ38wVdd3fsekDwsSNb9+zDnh6c3K9osZlnsm2saXYTNLIsE8RVVUHg0XuU6I2TcZ7RV39y2Jok+2EvzW9napeCZh8yxQAR9OxPkbKzCPyCYKc8FwRqR7mcMWoUJRGH8IkaSRtZ8ftZOp10stmNYf4OzsQWNHBNj2S+aIvKd6r3wqjRf0DG/3jVdaVH665lLRO0mcRabdrp
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:36:59.4955
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 05626c75-df73-44f5-c648-08df5f45f61b
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008494.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB11689

QW0gMTcuMTIuMjYgdW0gMTI6MjIgc2NocmllYiBuZXRkZXYtYm90K3Nhc2hpa29Aa2VybmVsLm9y
ZzoNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcg
Zm91bmQgMiBwb3RlbnRpYWwNCj4gaXNzdWUocykgdG8gY29uc2lkZXIuDQo+DQo+IENyaXRpY2Fs
OiAwIMK3IEhpZ2g6IDEgwrcgTWVkaXVtOiAxIMK3IExvdzogMA0KPg0KPiBJZiB5b3UgYmVsaWV2
ZSBub25lIG9mIHRoZSBpc3N1ZXMgYXJlIGxlZ2l0aW1hdGUsIHBsZWFzZSByZXBseSB0byBlYWNo
DQo+IGlzc3VlIG9mIE1lZGl1bSBzZXZlcml0eSBvciBoaWdoZXIgYW5kIGV4cGxhaW4gd2h5IHRo
ZSBBSSBpcyB3cm9uZy4NCj4gSWYgYW55IG9mIHRoZW0gYXJlIGxlZ2l0aW1hdGUgYW5kIHlvdSBw
bGFuIHRvIHJlc3BpbiwgcGxlYXNlIGxldCBwYXRjaHdvcmsNCj4ga25vdyBieSBpbmNsdWRpbmcg
InB3LWJvdDogY3IiIGFzIGEgc2VwYXJhdGUgbGluZSBhdCB0aGUgZW5kIG9mIHlvdXIgcmVwbHkN
Cj4gKG9uZSBzdWNoIHJlcGx5IHBlciBzZXJpZXMgaXMgZW5vdWdoKS4NCj4NCj4gLSBbSGlnaF0g
VGhpcyBwYXRjaCByZXN0YXJ0cyB0aGUgVFggcXVldWVzIGluIG9ubHkgb25lIG9mIHRoZSB0d28g
cGxhY2VzDQo+ICAgIHdoZXJlIHBoeWxpbmsgdGFrZXMgb3ZlciBsaW5rIG1hbmFnZW1lbnQuDQo+
IC0gW01lZGl1bV0gV2hlbiBhIFBIWS10eXBlIE1BQyBpcyBkaXNjb25uZWN0ZWQgd2hpbGUgdGhl
IG5ldGRldiBpcw0KPiAgICBydW5uaW5nLCBkcGFhMl9ldGhfZGlzY29ubmVjdF9tYWMoKSBub3cg
Y2FsbHMgZHBhYTJfbWFjX3N0b3AoKSAobGluZeKApg0KPg0KPiAtLQ0KPg0KPiBkcGFhMi1ldGg6
IFN0b3AgdGhlIE1BQyBiZWZvcmUgZGlzY29ubmVjdGluZyBpdCBhdCBydW50aW1lDQo+DQo+IFRo
ZSBwYXRjaCBjaGFuZ2VzIHRoZSBlbmRwb2ludCBjaGFuZ2VkIElSUSBwYXRoOiBpZiB0aGUgbmV0
ZGV2IGlzIHJ1bm5pbmcsDQo+IGl0IG5vdyBzdG9wcyB0aGUgTUFDIChwaHlsaW5rIGFuZCBTZXJE
ZXMgcGh5KSBiZWZvcmUgZGlzY29ubmVjdGluZyBpdCwgYW5kDQo+IHN0YXJ0cyBpdCBhZnRlciBj
b25uZWN0aW5nIGl0LiBJdCBhbHNvIHJlc3RhcnRzIHRoZSBUWCBxdWV1ZXMgYmVmb3JlDQo+IHN0
YXJ0aW5nIGEgbmV3bHkgY29ubmVjdGVkIE1BQywgc2luY2UgdGhleSBtYXkgaGF2ZSBiZWVuIHN0
b3BwZWQgd2hpbGUNCj4gZmlybXdhcmUgd2FzIG1hbmFnaW5nIHRoZSBsaW5rIHN0YXRlLg0KPg0K
Pj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ZyZWVzY2FsZS9kcGFhMi9kcGFh
Mi1ldGguYyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ZyZWVzY2FsZS9kcGFhMi9kcGFhMi1ldGgu
Yw0KPj4gaW5kZXggMTk0MjdlMTZkZjExNC4uMGVlMGI1NjZiZTY5MiAxMDA2NDQNCj4+IC0tLSBh
L2RyaXZlcnMvbmV0L2V0aGVybmV0L2ZyZWVzY2FsZS9kcGFhMi9kcGFhMi1ldGguYw0KPj4gKysr
IGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvZnJlZXNjYWxlL2RwYWEyL2RwYWEyLWV0aC5jDQo+PiBA
QCAtNDY5OCwxMCArNDY5OCwxNyBAQCBzdGF0aWMgaW50IGRwYWEyX2V0aF9jb25uZWN0X21hYyhz
dHJ1Y3QgZHBhYTJfZXRoX3ByaXYgKnByaXYpDQo+PiAgIAkJfQ0KPj4gICAJfQ0KPj4gICANCj4+
ICsJcnRubF9sb2NrKCk7DQo+PiAgIAltdXRleF9sb2NrKCZwcml2LT5tYWNfbG9jayk7DQo+PiAg
IAlwcml2LT5tYWMgPSBtYWM7DQo+PiAgIAltdXRleF91bmxvY2soJnByaXYtPm1hY19sb2NrKTsN
Cj4+ICAgDQo+PiArCWlmIChkcGFhMl9tYWNfaXNfdHlwZV9waHkobWFjKSAmJiBuZXRpZl9ydW5u
aW5nKHByaXYtPm5ldF9kZXYpKSB7DQo+PiArCQluZXRpZl90eF9zdGFydF9hbGxfcXVldWVzKHBy
aXYtPm5ldF9kZXYpOw0KPj4gKwkJZHBhYTJfbWFjX3N0YXJ0KG1hYyk7DQo+PiArCX0NCj4gW1Nl
dmVyaXR5OiBIaWdoXQ0KPiBUaGUgY29tbWl0IG1lc3NhZ2Ugc2F5cyB0aGUgVFggcXVldWVzIGFy
ZSByZXN0YXJ0ZWQgImFzIHRoZXkgbWF5IGhhdmUgYmVlbg0KPiBzdG9wcGVkIHdoaWxlIHRoZSBs
aW5rIHN0YXRlIHdhcyBub3QgbWFuYWdlZCBieSBwaHlsaW5rIi4gSGVyZSB0aGUgcmVzdGFydA0K
PiBvbmx5IGhhcHBlbnMgd2hlbiBuZXRpZl9ydW5uaW5nKCkgaXMgdHJ1ZS4gV2hhdCBoYXBwZW5z
IGlmIGEgUEhZLXR5cGUgRFBNQUMNCj4gaXMgY29ubmVjdGVkIHdoaWxlIHRoZSBuZXRkZXYgaXMg
ZG93bj8NCj4NCj4gQ29uc2lkZXIgdGhpcyBzZXF1ZW5jZS4NCj4NCj4gRmlyc3QsIHRoZSBuZXRk
ZXYgaXMgdXAgd2l0aCBubyBlbmRwb2ludCBvciB3aXRoIGEgbm9uLVBIWSBlbmRwb2ludCwgYW5k
DQo+IGlzIHRoZW4gYnJvdWdodCBkb3duLiBkcGFhMl9ldGhfc3RvcCgpIHRha2VzIHRoZSBub24t
UEhZIGJyYW5jaDoNCj4NCj4gCX0gZWxzZSB7DQo+IAkJbmV0aWZfdHhfc3RvcF9hbGxfcXVldWVz
KG5ldF9kZXYpOw0KPiAJCW5ldGlmX2NhcnJpZXJfb2ZmKG5ldF9kZXYpOw0KPiAJfQ0KPg0KPiBO
ZXh0LCBhbiBFTkRQT0lOVF9DSEFOR0VEIElSUSBjb25uZWN0cyBhIFBIWSBvciBCQUNLUExBTkUg
dHlwZSBEUE1BQy4NCj4gZHBhYTJfZXRoX2Nvbm5lY3RfbWFjKCkgc2VlcyB0aGF0IG5ldGlmX3J1
bm5pbmcoKSBpcyBmYWxzZSBhbmQgc2tpcHMgdGhlDQo+IG5ldyBibG9jayBhYm92ZS4NCj4NCj4g
RmluYWxseSwgdGhlIG5ldGRldiBpcyBicm91Z2h0IHVwLiBkcGFhMl9ldGhfb3BlbigpIG5vdyBz
ZWVzIHRoYXQNCj4gZHBhYTJfZXRoX2lzX3R5cGVfcGh5KCkgaXMgdHJ1ZSwgc28gaXQgb25seSBk
b2VzOg0KPg0KPiAJaWYgKGRwYWEyX2V0aF9pc190eXBlX3BoeShwcml2KSkNCj4gCQlkcGFhMl9t
YWNfc3RhcnQocHJpdi0+bWFjKTsNCj4NCj4gcGh5bGlua19saW5rX3VwKCkgb25seSBjYWxscyBt
YWNfbGlua191cCgpIGFuZCBuZXRpZl9jYXJyaWVyX29uKCksIGFuZA0KPiBuZWl0aGVyIG9uZSBj
bGVhcnMgdGhlIHN0b3BwZWQgc3RhdGUgb2YgdGhlIFRYIHF1ZXVlcy4gVGhlIG9ubHkgb3RoZXIN
Cj4gbmV0aWZfdHhfc3RhcnRfYWxsX3F1ZXVlcygpIGNhbGwgaW4gZHBhYTItZXRoLmMgaXMgaW4N
Cj4gZHBhYTJfZXRoX2xpbmtfc3RhdGVfdXBkYXRlKCksIHdoaWNoIHJldHVybnMgZWFybHkgaW4g
UEhZIG1vZGU6DQo+DQo+IAlpZiAoZHBhYTJfbWFjX2lzX3R5cGVfcGh5KHByaXYtPm1hYykpDQo+
IAkJZ290byBvdXQ7DQo+DQo+IFdvdWxkIHRoZSBpbnRlcmZhY2UgdGhlbiByZXBvcnQgY2Fycmll
ciB1cCBidXQgbmV2ZXIgdHJhbnNtaXQ/QW5vdGhlcg0KPiBkb3duL3VwIGN5Y2xlIHdvdWxkbid0
IGZpeCBpdCBlaXRoZXIsIGJlY2F1c2UgaW4gUEhZIG1vZGUgbmVpdGhlcg0KPiBkcGFhMl9ldGhf
b3BlbigpIG5vciBkcGFhMl9ldGhfc3RvcCgpIHRvdWNoZXMgdGhlIHF1ZXVlIHN0YXRlLg0KDQpJ
IHRlc3RlZCB0aGlzIGFuZCBpdCBkb2VzIGluZGVlZCBoYXBwZW4sIHN0ZXBzIHRvIHJlcHJvZHVj
ZToNCg0KIyBzdGFydDogZHBuaS4wIGNvbm5lY3RlZCB0byBkcG1hYy4zLCBuZXRkZXYgZG93bg0K
IyAodGhlIHRlc3QgYWxzbyByZWJpbmRzIHRoZSBkcml2ZXIgaGVyZSwgc28gbm8gZWFybGllciBj
YXNlIGxlYXZlcyANCnF1ZXVlcyBzdG9wcGVkKQ0KZWNobyBkcG5pLjAgPiAvc3lzL2J1cy9mc2wt
bWMvZHJpdmVycy9mc2xfZHBhYTJfZXRoL3VuYmluZA0KZWNobyBkcG5pLjAgPiAvc3lzL2J1cy9m
c2wtbWMvZHJpdmVycy9mc2xfZHBhYTJfZXRoL2JpbmQNCiMgMS4gdGFrZSB0aGUgRFBNQUMgYXdh
eSB3aGlsZSB0aGUgbmV0ZGV2IGlzIGRvd24NCnJlc3Rvb2wgZHByYyBkaXNjb25uZWN0IGRwcmMu
MSAtLWVuZHBvaW50PWRwbmkuMA0KIyAyLiB1cCB3aXRob3V0IGVuZHBvaW50OiBvcGVuKCkgc3Rv
cHMgdGhlIFRYIHF1ZXVlcywgc3RvcCgpIHN0b3BzIHRoZW0gDQphZ2Fpbg0KaXAgbGluayBzZXQg
ZXRoMCB1cA0Kc2xlZXAgMQ0KaXAgbGluayBzZXQgZXRoMCBkb3duDQojIDMuIGNvbm5lY3QgdGhl
IERQTUFDIHdoaWxlIHRoZSBuZXRkZXYgaXMgZG93bg0KcmVzdG9vbCBkcHJjIGNvbm5lY3QgZHBy
Yy4xIC0tZW5kcG9pbnQxPWRwbmkuMCAtLWVuZHBvaW50Mj1kcG1hYy4zDQojIDQuIHVwOiBQSFkg
YnJhbmNoIG9mIG9wZW4oKSwgcXVldWVzIGFyZSBub3QgcmVzdGFydGVkDQppcCBsaW5rIHNldCBl
dGgwIHVwDQoNCmNhdCAvc3lzL2NsYXNzL25ldC9ldGgwL2NhcnJpZXINCiMgMQ0KcmVzdG9vbCBk
cG5pIGluZm8gZHBuaS4wIHwgZ3JlcCAtaSBsaW5rDQojIGVuZHBvaW50OiBkcG1hYy4zLCBsaW5r
IGlzIHVwIC8gbGluayBzdGF0dXM6IDEgLSB1cA0KcGluZyAtYyAzIDxsb29wIHBhcnRuZXIgb3Ig
TEFOIHBlZXI+DQojIG5vIHJlcGx5DQp0YyAtcyBxZGlzYyBzaG93IGRldiBldGgwDQojIGJhY2ts
b2cgZ3Jvd3MsIGV2ZXJ5IHBhY2tldCByZXF1ZXVlZA0KDQo+DQo+IFRoZSBzYW1lIHNjZW5hcmlv
IGV4aXN0ZWQgYmVmb3JlIHRoaXMgcGF0Y2guIFNpbmNlIHRoaXMgcGF0Y2ggc2V0cyBvdXQgdG8N
Cj4gaGFuZGxlIHF1ZXVlcyBzdG9wcGVkIHdoaWxlIHBoeWxpbmsgd2Fzbid0IG1hbmFnaW5nIHRo
ZSBsaW5rLCBzaG91bGQgdGhlDQo+IHJlc3RhcnQgYWxzbyBiZSBkb25lIGluIHRoZSBQSFkgYnJh
bmNoIG9mIGRwYWEyX2V0aF9vcGVuKCksIG9yIGluIGEgY29tbW9uDQo+IHN0YXJ0IGhlbHBlcj8N
Cj4NCj4gWyAuLi4gXQ0KPg0KPj4gQEAgLTQ3MTcsMTEgKzQ3MjQsMTYgQEAgc3RhdGljIHZvaWQg
ZHBhYTJfZXRoX2Rpc2Nvbm5lY3RfbWFjKHN0cnVjdCBkcGFhMl9ldGhfcHJpdiAqcHJpdikNCj4+
ICAgew0KPj4gICAJc3RydWN0IGRwYWEyX21hYyAqbWFjOw0KPj4gICANCj4+ICsJcnRubF9sb2Nr
KCk7DQo+PiAgIAltdXRleF9sb2NrKCZwcml2LT5tYWNfbG9jayk7DQo+PiAgIAltYWMgPSBwcml2
LT5tYWM7DQo+PiAgIAlwcml2LT5tYWMgPSBOVUxMOw0KPj4gICAJbXV0ZXhfdW5sb2NrKCZwcml2
LT5tYWNfbG9jayk7DQo+PiAgIA0KPj4gKwlpZiAoZHBhYTJfbWFjX2lzX3R5cGVfcGh5KG1hYykg
JiYgbmV0aWZfcnVubmluZyhwcml2LT5uZXRfZGV2KSkNCj4+ICsJCWRwYWEyX21hY19zdG9wKG1h
Yyk7DQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBDYW4gdGhpcyBsZWF2ZSB0aGUgbmV0ZGV2IHdp
dGhvdXQgY2FycmllciBvbmNlIGxpbmsgaGFuZGxpbmcgcGFzc2VzIGJhY2sNCj4gdG8gZmlybXdh
cmU/DQo+DQo+IGRwYWEyX21hY19zdG9wKCkgY2FsbHMgcGh5bGlua19zdG9wKCksIHdoaWNoIHJl
YWNoZXMNCj4gcGh5bGlua19ydW5fcmVzb2x2ZV9hbmRfZGlzYWJsZSgpLiBUaGF0IGNhbGxzIG5l
dGlmX2NhcnJpZXJfb2ZmKCkgaWYgdGhlDQo+IGxpbmsgd2FzIHVwLiBBZnRlciB0aGlzLCBwcml2
LT5tYWMgaXMgTlVMTCwgc28gZHBhYTJfZXRoX2xpbmtfc3RhdGVfdXBkYXRlKCkNCj4gdGFrZXMg
b3ZlciB0aGUgY2Fycmllci4NCj4NCj4gV2hpbGUgcGh5bGluayBvd25lZCB0aGUgbGluaywgZHBh
YTJfZXRoX2xpbmtfc3RhdGVfdXBkYXRlKCkga2VwdCBzYXZpbmcgdGhlDQo+IGZpcm13YXJlIERQ
Tkkgc3RhdGUgaW50byB0aGUgY2FjaGU6DQo+DQo+IG91dDoNCj4gCXByaXYtPmxpbmtfc3RhdGUg
PSBzdGF0ZTsNCj4NCj4gU28gcHJpdi0+bGlua19zdGF0ZS51cCBjYW4gc3RpbGwgYmUgMSBhdCB0
aGlzIHBvaW50LiBUaGUgZGlzY29ubmVjdCBwYXRoDQo+IGRvZXNuJ3QgcmVzZXQgcHJpdi0+bGlu
a19zdGF0ZSwgZG9lc24ndCBzdG9wIHRoZSBUWCBxdWV1ZXMsIGFuZCBkb2Vzbid0DQo+IHJlLXJl
YWQgdGhlIERQTkkgbGluayBzdGF0ZS4NCj4NCj4gU3VwcG9zZSBmaXJtd2FyZSBuZXh0IHJlcG9y
dHMgdXAgd2l0aG91dCB0aGUgZHJpdmVyIGZpcnN0IHNlZWluZyBhIGRvd24uDQo+IFRoYXQgY291
bGQgaGFwcGVuIGlmIHRoZXJlIGlzIG5vIExJTktfQ0hBTkdFRCBldmVudCBmb3IgdGhlIGRldGFj
aCwgb3IgaWYgYQ0KPiBkb3duL3VwIHBhaXIgaXMgbWVyZ2VkIGJldHdlZW4gdHdvIGRwbmlfZ2V0
X2xpbmtfc3RhdGUoKSByZWFkcy4gVGhpcyBjaGVjaw0KPiB0aGVuIHRyZWF0cyB0aGUgcmVwb3J0
IGFzIG5vIGNoYW5nZToNCj4NCj4gCWlmIChwcml2LT5saW5rX3N0YXRlLnVwID09IHN0YXRlLnVw
KQ0KPiAJCWdvdG8gb3V0Ow0KPg0KPiBhbmQgbmV0aWZfY2Fycmllcl9vbigpIGlzIG5ldmVyIGNh
bGxlZC4gQmVmb3JlIHRoaXMgcGF0Y2gsIHBoeWxpbmsgd2FzDQo+IGRlc3Ryb3llZCB3aXRob3V0
IGJlaW5nIHN0b3BwZWQsIHNvIHRoZSBjYXJyaWVyIGFuZCB0aGUgY2FjaGVkIHN0YXRlIHN0YXll
ZA0KPiBjb25zaXN0ZW50IChib3RoIHVwKS4NCj4NCj4gV2hldGhlciB0aGlzIHRyaWdnZXJzIGRl
cGVuZHMgb24gdGhlIE1DIGZpcm13YXJlIGFsd2F5cyByYWlzaW5nIGFuDQo+IG9ic2VydmFibGUg
bGluayBkb3duIGV2ZW50IGZvciB0aGUgRFBOSSB3aGVuIHRoZSBEUE1BQyBpcyBkZXRhY2hlZC4g
SQ0KPiBjb3VsZG4ndCB2ZXJpZnkgdGhhdC4NCldoZW4gZGlzY29ubmVjdGluZyBNQUMgZnJvbSBE
UE5JIHdoaWxlIG5ldGRldiBpcyB1cCwNCmxpbmsgc3RhdHVzIGFuZCBlbmRwb2ludCBjaGFuZ2Ug
YXJyaXZlIGFzIG9uZSBpbnRlcnJ1cHQgYXQgbGVhc3QNCmluIG15IHRlc3RpbmcuDQoNClRoZSBs
aW5rIGNoYW5nZSBpcyBoYW5kbGVkIGZpcnN0LCB0aGUgZW5kcG9pbnQgY2hhbmdlIHNlY29uZCwN
CnNvIHRoaXMgaXMgbm90IGFuIGlzc3VlIGF0IHRoZSBtb21lbnQuDQoNCkJldHRlciBub3QgdG8g
cmVseSBvbiB0aGlzIG9yZGVyaW5nIHRob3VnaC4NCg0KDQo+DQo+IFdvdWxkIGl0IG1ha2Ugc2Vu
c2UgdG8gY2xlYXIgcHJpdi0+bGlua19zdGF0ZS51cCBhbmQgc3RvcCB0aGUgVFggcXVldWVzIG9u
DQo+IHRoaXMgcGF0aCwgb3IgdG8gcmVzeW5jIGZyb20gZHBuaV9nZXRfbGlua19zdGF0ZSgpIGFm
dGVyIHRoZSBkaXNjb25uZWN0Pw0KPg0KPiBbIC4uLiBdDQo+
