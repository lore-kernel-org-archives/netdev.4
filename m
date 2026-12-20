Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.125
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778581;
	b=GJzHkTPI6Iq83yUL3r85Ub52ru2D6UC0t6jWuovF9A2eK6PP0IlISvFtLi8EnehDdJ2c
	 8x+ogr1A9KtTQextCm9blDWP8dNqZa0bBrJ8dcUKrjyc0nQdsWDZm1nvGMUIpeILaQx2b
	 oKSz7KiBFCn6JA0PJAvr9Atpal++UqVnUPcMLedn8kK93dsqSuSRvHBLioRd/PgayKerO
	 04H1LfGbTF5TaHGOyljA1FkXpkg7UR+n16EFFffAZGz50EJg7zuKTtLaUW/9OZhewbOI5
	 JtIY0sluF6jcCQwz8lIdIbJ7lk9P/OJ0Pc9lXASTrf47M+CN+MJpBbT4W4k+5c5fChA==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778581;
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
	bh=XRPJSV9/uARWB+dXABMp4IR6GjkHNLt6YsMcch0UEfc=;
	b=yA204Mi/XsYAM6HNezomNLlGcOY+s5L+S9z5FkhRLkSCs0WVpS2qiOo56Ir4DA7gS1Q4
	 3BaLzeFVpDRoGCr4BCa4wwcOUut8jxzswpIH9HR+8ABFz+tMFcNRyXTBhSK8G0Pn4uNfC
	 oox5ol1NENc9IAhdF7ul+H2xzVoEUZ+nyDjCgCHgBkNL29ceGaU3LIVaA0Jc5O4tYU/b4
	 ySxUXt80uTgYdyIOdGe7idgohC/SPv/pB7gSX2dZrOSlHDbB58LtEjbGj0LalKZggAQpD
	 k5qHhEQTs8LzXTKHUR6/JtQ3P+GR0sisuH4Ad2113vhmiHEUYINQfRLXg++CfXE8+Tw==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=e1pHXyrW;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=e1pHXyrW;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.125
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021125.outbound.protection.outlook.com [52.101.65.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125AE606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 14:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 125AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=e1pHXyrW;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=e1pHXyrW
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=b/Ns+35raG0in8v9bzdCwShnF5awDT/RvaOMKBOWbXvh+VjKYtVieXze9Ve9UrQWfyRvwl8ZUM4cp7oYcRo3QhGwnqHQL0jXL/CkkPpDyYld0g9ARvQ/eYmLxtpwR6AfHIAVTTwoJ7k6lRQYOz/7foE5GQZK5gbRVKqeBy02SOJuBtvOoQb4mFIkqSrbAAT9iLqaJOfDymaXBoo2fuoLOndtSrsjPlGEYr427OeXEOxwhdwgbsL4GlqEp4/GWyCxjWgorv/9oQPhB6fZ0meXpYtT2UymmHJtybHt0t8KWntLz1lrllsxmDnoYpYgo7hRstZxY8ulZreWLOzxRIonlQ==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XRPJSV9/uARWB+dXABMp4IR6GjkHNLt6YsMcch0UEfc=;
 b=fUk86T+PU7GBBuI3Ni/6IpoOBLLOJC/orP8nF6RNQH+RnjjpMU51NrAxmqCvAj86or0ExZyd06wisiOyOgM6MlMPf9TLQ8cfoiuTEKroo+ir8+Jj87IqBp3ZgIv7jmKvPxrkAVIw/KktKNtuN2u6lX70r7O1pFjXo04yUEmCpC3zKQMIwmeCnWXADlAPegE9nLzFqkAZedLPfUbxL+wBusLDB5mFSxAGB2FSdU6pcQNA8VcHWlX0raozm2OpGU2+MCyqcCRQa1bG87+eAPT6PsGB51QhzJVRviAwt0V1DPPH1qO0upHCuL9pA5VPT/xArI+30kKNNE0SWPcF9FIIZA==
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
 bh=XRPJSV9/uARWB+dXABMp4IR6GjkHNLt6YsMcch0UEfc=;
 b=e1pHXyrWia0KG4q5t2DnBU6dOktlIVui6DaeIrOUqCELwwaZFL3NL8ujkB0k2dSnM9Do6rJVWVc4qe1ZBPvpfkXTxlYi6ooI8tkxcYVhuo+C+sNjpt3Sv11hxJQlZcwWuvd+acI7vsDYWChGeybIcoFE+4WMDiPTrBJ7tFo7Ed0Wu/6HsIiucv+MeAqQvGw3m0h+Ai3FnoY2lRf1y5KTZ9wn+3y9rBajP6IU2v41NwsbacIez7wLszPpl1tFPUiONP7/QsDsvWkOLWmd/2sf2EF/Vd4c7EQDpbjhydEzyM5zJ/gEe0+9ZKiUCOHAWHvw8MjJ8PnV/D/K8CqZFZQhqQ==
Received: from OL1P279CA0061.NORP279.PROD.OUTLOOK.COM (2603:10a6:e10:15::12)
 by GVXPR04MB12014.eurprd04.prod.outlook.com (2603:10a6:150:2be::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 20 Dec
 2026 14:56:15 +0000
Received: from CPH1EPF0000051C.eurprd04.prod.outlook.com
 (2603:10a6:e10:15:cafe::78) by OL1P279CA0061.outlook.office365.com
 (2603:10a6:e10:15::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sun,
 20 Dec 2026 14:56:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 CPH1EPF0000051C.mail.protection.outlook.com (10.167.241.231) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Sun, 20 Dec 2026 14:56:15 +0000
Received: from emails-7475319-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-95.eu-west-1.compute.internal [10.20.6.95])
	by mta-outgoing-dlp-526-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 256627EF9A;
	Sun, 20 Dec 2026 14:56:15 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797778575;
 b=pCZJfpvPEoU6C0kwLByaoFSd0BgxejEfLk/smX5nPmGXHO3oNk82itkNGPWuLENv9s/B9
 Sa7wD5HjkNMMU0KobnRZm/YSCD9NFmUN7ednUsNTFa/CWB+Na7yN5mknR1mBE1bm5nz+Mj4
 8p0aDbfZ72rJ9TN+V38wi+XQEQ6TAgM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797778575; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=XRPJSV9/uARWB+dXABMp4IR6GjkHNLt6YsMcch0UEfc=;
 b=GB3LXRf0Q2IxDPZPOUzJqAMnLoGuGd1XVfr/IOWsyMprrWK3LuVkbozI0MOidxWDGfEcV
 w4EzjxRd3dLcflYtvCJyT6EsSd2iSVe1+1ZxsAoUUO66KAkkOOhZHA6TuWq/qWQjix1w2S/
 F+6fr75SV2B2qtrPAQV9zlC+SjTjrAk=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XRPJSV9/uARWB+dXABMp4IR6GjkHNLt6YsMcch0UEfc=;
 b=e1pHXyrWia0KG4q5t2DnBU6dOktlIVui6DaeIrOUqCELwwaZFL3NL8ujkB0k2dSnM9Do6rJVWVc4qe1ZBPvpfkXTxlYi6ooI8tkxcYVhuo+C+sNjpt3Sv11hxJQlZcwWuvd+acI7vsDYWChGeybIcoFE+4WMDiPTrBJ7tFo7Ed0Wu/6HsIiucv+MeAqQvGw3m0h+Ai3FnoY2lRf1y5KTZ9wn+3y9rBajP6IU2v41NwsbacIez7wLszPpl1tFPUiONP7/QsDsvWkOLWmd/2sf2EF/Vd4c7EQDpbjhydEzyM5zJ/gEe0+9ZKiUCOHAWHvw8MjJ8PnV/D/K8CqZFZQhqQ==
Received: from BR0PR04MB686055.eurprd04.prod.outlook.com (2603:10a6:2c8:45::7)
 by DB8PR04MB7003.eurprd04.prod.outlook.com with HTTP via P2P; Sun, 20 Dec
 2026 14:56:05 +0000
Received: from BR0PR04MB686055.eurprd04.prod.outlook.com
 ([fe80::2a90:2c88:134:2086]) by BR0PR04MB686055.eurprd04.prod.outlook.com
 ([fe80::2a90:2c88:134:2086%3]) with mapi id 15.21.0731.010; Sun, 20 Dec 2026
 14:56:05 +0000
From: Josua Mayer <josua@solid-run.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "ioana.ciornei@nxp.com" <ioana.ciornei@nxp.com>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"linux@armlinux.org.uk" <linux@armlinux.org.uk>, "ruxandra.radulescu@nxp.com"
	<ruxandra.radulescu@nxp.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "andrew@lunn.ch" <andrew@lunn.ch>
Subject: Re: [PATCH net 3/5] dpaa2-switch: Free the IRQ before releasing the
 MC IRQ resources
Thread-Topic: [PATCH net 3/5] dpaa2-switch: Free the IRQ before releasing the
 MC IRQ resources
Thread-Index: AQHdi70ux7gQzwNvfkWSpMWvwH1DcLdhGmqAgATylYA=
Date: Sun, 20 Dec 2026 14:56:05 +0000
Message-ID: <a59966ed-2995-44d7-b540-1a3352a3a4af@solid-run.com>
References: <20261214-dpaa2-crashes-v1-3-6e48e8b23bb4@solid-run.com>
 <179750656996.3147.170882132932276188@kernel.org>
In-Reply-To: <179750656996.3147.170882132932276188@kernel.org>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=solid-run.com;
x-ms-traffictypediagnostic:
	BR0PR04MB686055:EE_|DB8PR04MB7003:EE_|CPH1EPF0000051C:EE_|GVXPR04MB12014:EE_
client-request-id: e8061f47-28fe-4331-b221-5b37146d5e38
request-id: c4cf694c-f472-49d7-ce28-08df5ea95fb1
X-MS-Office365-Filtering-Correlation-Id: c2056213-6586-460c-c799-08df5ea9658f
x-cloud-sec-av-info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|376014|7416014|1800799024|23010399003|38070700021|4143699003|56012099006|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info-Original:
 2i4hQmXS2sc5afXOIm7Fldor8bLeYqbdmEkaPPCXqRpvGNp92jUB/FhnMjl6W5fRyqTRmDVrK5gUmsw5ZRAv/3YFXpKNJe5ixFsnW+gN713Yxb8RgI9kvAI7SBpPvPtUUl3ZRpX0ulhCIB4HmIMbhV9ssxiS78yvF0Ouc1Y2zzh+bm1TaffYDHpTF0ajWRJP33CkKsCGMNXlFDKcBrQ+wYVewlxBzmF4svZ8sRWxHdiJITNbOkiA6I2w9DI+zS9iAOjf0C4UQ8glBKK8Hk4J3TPPLJqHZ7bUdCGTYgA+IJljdA9D9VXNTn1N7EKO3TFsw98nKbCzOKy69w+Oy27ZxMu5ZHrevtXEZepi16d7gfd9Q0D44fcpRNUO50RLFXrv382rmmrRffMpge+OH3R2HAQLnjpVAfJEugzbOXzwSd+6DId8E7qvC2wlAliyfotENANQu0qSys8K5hjM5ntbz29EmxbfYbpgfbHMplOloEVQ+YI9WJwu2v3cgS60Sac6BES9FYYhg8zz+H3BeOPU9tzoXIIjcg6m8yk7gWNL1godV8Y+7n/gAmkQGA+8Ge2XXZvG6IC+jBi4XXsxDbJO1EzbHdxCD59tNfVlYJbA0rdPI1XRA3caIW+PYZuLGTCoFc26Lv0otlS9mPHDOUiFAljLH6sW4PNGG5fK0gNmU9U4oFdVTlEQwQTG7WsXVZLf8KnGqZIiSjNJCxhk/KMFQQze+o+Om5gB0MIr87SuCxk=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(38070700021)(4143699003)(56012099006)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1102;
Content-Type: text/plain; charset="utf-8"
Content-ID: <951B214E0224CD4BA2D741A70F4E38F8@eurprd04.prod.outlook.com>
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
 IU6Kia7DquwEAG2p5bYM9ARHDWdKbzL9H9O8LWLQHMeFXMvyrtPBkiBS0/1wt1jF2ukUDaGkHd5GMx5g8wKaAVu21GMOm+JLC/9nAd6T001PHPSGh9gET4fLKcAH6kIvrx3nAjNCnkMwVG0juG1m1mQIBDFVPR9D5ZOHwUNsLoCoO4NGrV2W5oke+zumbLY/Jz6CadSLFYHfg94ohkKARykNKvuWJVfgyQMivx2fxWOJXMToU1LXFEMV18n6tQwl1Cj5WimNeM3oo8lpxUFe5xFj7wT836JroHlbB7JQZMNzQtBir0ITcWbSE+KXli+/6kX7Ktd2xKLM1VB9tr5MCw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB7003
X-CLOUD-SEC-AV-UUID: f1cd4008a3b24ba0a13f62b78626c92e:solidrun,office365_emails,sent,inline:95c0ea016ef2b11b9805b5dfc8f4ab9e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E1c7hPRchtf2wtl2WKxHQPSUEP4EI8nq/+nViIUkTdHJj53ApnIuuxcEtzDuKwTyhwMWQk3N6bVU6yiN+FwJ1bGBQlrtdTou7J1nC27/CWZn9vG5NYqniKOFiaWQX7kCrlupi1mXtVL5Tj+Zgvy0QI425brY0DHuwHb3fCAor2zAIGNXVBY2wi2WB4iLoCTZhgVPVbNu1EzshXG4WQ5Jsf90Dvdx/0gQcEVLy30+5gy/G+sSnHa5MhJUNtcndi8LCfsQbgyGoRPpbxtNWvtZ3meyFuUp9jxr0bwQuRzTZz5aYZqWO6oM3kvjOpXE4cYoOyPSiFia/66hdByM57VSjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XRPJSV9/uARWB+dXABMp4IR6GjkHNLt6YsMcch0UEfc=;
 b=AXtbWAye75J7Up7W713x1yHp++Hq7tnXfgPnpxShoN/Bv1LJZW+mGouQ9V2tkx5Ty4m4IG9PTduHVfde6lCxoypdfRTMFoNrm8rAOZUMORVqzraYRAgjzL5JdIbVr17dg37re0weCsfXaVEnFvyLg8Ho8PxZ6Qt70oeXEP3apQ6mvQEV1h7iw0YVPTWBp2i5VvNKdalC7Pfl8OKA+qYD7/9jsZTRCqTylKN1GzwN31YWX8Kg5j3tRdIW2X1Ve6EujUtHfwbKiwX/1uSDyqpYmmJFvo2zd3/K+pvmjUrYI3xUJlw/kHvOkDU8dwH/3orYy/5nDbNaDFkw76uH8qSd5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 CPH1EPF0000051C.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	c4cf694c-f472-49d7-ce28-08df5ea95fb1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|35042699022|1800799024|36860700016|14060799003|23010399003|82310400026|22082099003|18002099003|10067099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	pHCUSHvyFAnugOk798QAYOAWxwM2nspSkiefMEYT49vo2ehcqVnOMTB6xJSBFtbI5bTKvTgHJV4eslRPF1C6s8loSfjcU5fy+OcRrOCzCRAoLNsNOAuTBZ0mEsAPnJjY5p+yRqaqqTmC70pcdB6S0jl3c1uQ7fgK3i6YP338EAtJ/+b0KZaAqfqPCRu4yM4zaxTO4CDz2o0ycT67D5Mua6wtKxPSUAMOK0zl4dwlI0Ta99sSl3euQ2a4NwRtu2t+77Czyg2bvXduU+Zo+56tospGWGs7ELRjVjxP7kGfzMt5Ej9YTeFx5kZFhItHIUgDIgxtm5s4eSNxDNMEqpf2abHWJwK94ZGAq4U2eBVzpB04Az1cJxdXehLNS77TUN3zyWaQcvG3C/e1epDtx9b/HC7s5gngmMAI+1/lOeNvpmI6pginHohq9V+vRXDfRT492n0uEltxGR8+dlXAW/Gko1awZwcFMyVLk4SKDnIeZKQj/dg7DvyLj294d8uRiYopGoOWrQPoqr+muPlFSD0Jki2Gjtz0hcSfkOL9lLDo+sr4BEiKWD/iXaikk/k+sn6ubsqzGpkhx/PLSi7xKOf1tUOlrjglBt+KypiXSPGQ2VpaZ4sKdPc2QT7RUdoa3rHBcwqEvtZlAB957RnHX/YaFWGDF54CVGNyjVSuuOmnNcT63TIPQExcpGIAdIQxR+60JwSl99Bn1WWaT7ccgQQFag==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(35042699022)(1800799024)(36860700016)(14060799003)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	89yqa5fKau4VZw5rBLM3f7Y7cICVzyQaARfGf7naP7OGZTA2UNzl/Wo19MQNw7w5n6lQnvR42q1LfOe1ixssLTmbEyUsK74sB0Z+3AX+3oE6KI4JIh9fDAwc9IRS/9gmJ8mzn/mD5IwqfUuaz6F7CPwaaFpdtPEFeZYfOI0aVKRdNBPw+lLr7YPIk596QwQ4fGstgnw0lGGVrNyGCQqBB/1XCWezAqNEMX5UvdnxiZbrh5dZ5GR56XweiXesPNcbatBtX1jta0SOMWRobQzxf26Kfce7TwXkqFqaobXS4KbFg24vFbNYOLbwUg6HF2OASsAEbtJxadhgTeDrryTyHI8geF+b87vygGHmZNT1ay67BQdCjbalVMLTHDsuuJ/zQX4RtxzlUoMyBJJVzL1irH8/7jpuPV/uWC44mkxmMQ1JCkBOeb5/LR/ic7CZMrkJ
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 14:56:15.4973
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c2056213-6586-460c-c799-08df5ea9658f
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000051C.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB12014

DQpBbSAxNy4xMi4yNiB1bSAxMjoyMiBzY2hyaWViIG5ldGRldi1ib3Qrc2FzaGlrb0BrZXJuZWwu
b3JnOg0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmll
dyBmb3VuZCBtb3JlIHNldmVyZQ0KPiBpc3N1ZShzKSBpbiBvdGhlciBwYXRjaGVzIG9mIHRoaXMg
c2VyaWVzLiBUaGlzIG1haWwgaXMgb25seSBhbiBGWUksIGluIGNhc2UNCj4geW91IHdhbnQgdG8g
YWRkcmVzcyB0aGUgbml0IHBpY2tzIGJlbG93IHdoZW4geW91IHJlc3Bpbi4NCj4NCj4gTG93IHBy
aW9yaXR5IC8gbml0IHBpY2tzIGZvciB5b3VyIGNvbnNpZGVyYXRpb246DQo+DQo+IC0gW0xvd10g
ZHBhYTItc3dpdGNoOiBGaXhlcyB0cmFpbGVyIGNpdGVzIHN0YWdpbmcgbW92ZSBpbnN0ZWFkIG9m
DQo+ICAgIGludHJvZHVjaW5nIGNvbW1pdA0KPg0KPiBQcmUtZXhpc3RpbmcgaXNzdWVzOg0KPiAt
IFtIaWdoXSBUaGlzIGJ1ZyB3YXMgbm90IGludHJvZHVjZWQgYnkgdGhpcyBwYXRjaC4NCj4NCj4g
LS0NCj4NCj4gZHBhYTItc3dpdGNoOiBGcmVlIHRoZSBJUlEgYmVmb3JlIHJlbGVhc2luZyB0aGUg
TUMgSVJRIHJlc291cmNlcw0KPg0KPiBUaGlzIHBhdGNoIGNhbGxzIGRldm1fZnJlZV9pcnEoKSBp
biBkcGFhMl9zd2l0Y2hfdGVhcmRvd25faXJxcygpIGJlZm9yZQ0KPiBmc2xfbWNfZnJlZV9pcnFz
KCkgZ2l2ZXMgdGhlIElSUSByZXNvdXJjZXMgYmFjayB0byB0aGUgTUMgcG9vbC4gV2l0aG91dA0K
PiBpdCwgdGhlIHRocmVhZGVkIGhhbmRsZXIgY2FuIHJ1biBhZ2FpbnN0IGZyZWVkIHBvcnQgbmV0
ZGV2cyBiZWZvcmUgZGV2cmVzDQo+IHJlbGVhc2VzIHRoZSBJUlEuDQo+DQo+PiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvZnJlZXNjYWxlL2RwYWEyL2RwYWEyLXN3aXRjaC5jIGIv
ZHJpdmVycy9uZXQvZXRoZXJuZXQvZnJlZXNjYWxlL2RwYWEyL2RwYWEyLXN3aXRjaC5jDQo+PiBp
bmRleCBmZThhYzVlODUyNTk4Li44ZTc2ZTU5YTU0ZGI3IDEwMDY0NA0KPj4gLS0tIGEvZHJpdmVy
cy9uZXQvZXRoZXJuZXQvZnJlZXNjYWxlL2RwYWEyL2RwYWEyLXN3aXRjaC5jDQo+PiArKysgYi9k
cml2ZXJzL25ldC9ldGhlcm5ldC9mcmVlc2NhbGUvZHBhYTIvZHBhYTItc3dpdGNoLmMNCj4gWyAu
Li4gXQ0KPg0KPj4gQEAgLTE4MzcsNiArMTgzOCw3IEBAIHN0YXRpYyB2b2lkIGRwYWEyX3N3aXRj
aF90ZWFyZG93bl9pcnFzKHN0cnVjdCBmc2xfbWNfZGV2aWNlICpzd19kZXYpDQo+PiAgIAlpZiAo
ZXJyKQ0KPj4gICAJCWRldl9lcnIoZGV2LCAiZHBzd19zZXRfaXJxX2VuYWJsZSBlcnIgJWRcbiIs
IGVycik7DQo+PiAgIA0KPj4gKwlkZXZtX2ZyZWVfaXJxKGRldiwgaXJxLT52aXJxLCBkZXYpOw0K
Pj4gICAJZnNsX21jX2ZyZWVfaXJxcyhzd19kZXYpOw0KPj4gICB9DQo+IFtTZXZlcml0eTogTG93
XQ0KPiBJcyB0aGUgRml4ZXMgdGFnIHBvaW50aW5nIGF0IHRoZSByaWdodCBjb21taXQ/IGY0ODI5
OGQzZmJmYSBvbmx5IG1vdmVkDQo+IHRoZSBkcml2ZXIgb3V0IG9mIGRyaXZlcnMvc3RhZ2luZy9m
c2wtZHBhYTIvZXRoc3cvIGFuZCBkaWQgbm90IGNoYW5nZQ0KPiBkcGFhMl9zd2l0Y2hfc2V0dXBf
aXJxcygpIG9yIGRwYWEyX3N3aXRjaF90ZWFyZG93bl9pcnFzKCkuDQo+DQo+IFRoZSBtaXNzaW5n
IGRldm1fZnJlZV9pcnEoKSBsb29rcyBvbGRlciB0aGFuIHRoYXQuIFRoZSBvcmlnaW5hbCBzdGFn
aW5nDQo+IGRyaXZlciBhbHJlYWR5IHJlcXVlc3RlZCB0aGUgSVJRIHdpdGggZGV2bV9yZXF1ZXN0
X3RocmVhZGVkX2lycSgpIGluDQo+IGV0aHN3X3NldHVwX2lycXMoKSwgYW5kIGV0aHN3X3RlYXJk
b3duX2lycXMoKSBjYWxsZWQgZnNsX21jX2ZyZWVfaXJxcygpDQo+IHdpdGhvdXQgZnJlZWluZyB0
aGUgaGFuZGxlciwgd2hpbGUgZXRoc3dfcmVtb3ZlKCkgd2VudCBvbiB0byBmcmVlIHRoZQ0KPiBw
b3J0IG5ldGRldnMuDQo+DQo+IFNvIHNob3VsZG4ndCB0aGlzIGJlOg0KPg0KPiBGaXhlczogNDRi
YWFhNDNkN2NjICgic3RhZ2luZzogZnNsLWRwYWEyL2V0aHN3OiBBZGQgRnJlZXNjYWxlIERQQUEy
IEV0aGVybmV0IFN3aXRjaCBkcml2ZXIiKQ0KPg0KPiBFYXJsaWVyIGRwYWEyLXN3aXRjaCBmaXhl
cyBmb3IgYnVncyB0aGF0IHByZWRhdGUgdGhlIG1vdmUgb3V0IG9mDQo+IHN0YWdpbmcgY2l0ZSB0
aGUgb3JpZ2luYWwgc3RhZ2luZyBjb21taXQuIFdpdGggdGhlIGN1cnJlbnQgdGFnLA0KPiBzdGFi
bGUga2VybmVscyB0aGF0IHN0aWxsIGNhcnJ5IHRoZSBkcml2ZXIgdW5kZXIgZHJpdmVycy9zdGFn
aW5nLw0KPiB3b3VsZCBub3QgcGljayB0aGlzIGZpeCB1cC4NCkNvcnJlY3QsIEkgd2lsbCBjaGFu
Z2UgdGhlIEZpeGVzIHRhZyBpbiB2Mi4NCj4NCj4gW1NldmVyaXR5OiBIaWdoXQ0KPiBUaGlzIHBh
dGNoIGRvZXNuJ3QgaW50cm9kdWNlIHRoZSBwcm9ibGVtLCBidXQgdGhlIHByb2JlIGVycm9yIHVu
d2luZA0KPiBuZXh0IHRvIHRoaXMgdGVhcmRvd24gcGF0aCBoYXMgYW4gb2xkZXIgYnVnLiBJdCBy
ZXVzZXMgdGhlIGxvb3AgY291bnRlcg0KPiBpIGFmdGVyIG90aGVyIGxvb3BzIGhhdmUgYWxyZWFk
eSBvdmVyd3JpdHRlbiBpdC4NCj4NCj4gSW4gZHBhYTJfc3dpdGNoX3Byb2JlKCksIHRoZSBlcnJf
ZnJlZV9uZXRkZXYgbGFiZWwgZXhwZWN0cyBpIHRvIHN0aWxsDQo+IGhvbGQgdGhlIG51bWJlciBv
ZiBwb3J0cyB0aGF0IHdlcmUgcHJvYmVkOg0KPg0KPiBlcnJfdW5yZWdpc3Rlcl9wb3J0czoNCj4g
CWZvciAoaS0tOyBpID49IDA7IGktLSkNCj4gCQl1bnJlZ2lzdGVyX25ldGRldihldGhzdy0+cG9y
dHNbaV0tPm5ldGRldik7DQo+IAlkcGFhMl9zd2l0Y2hfdGVhcmRvd25faXJxcyhzd19kZXYpOw0K
PiBlcnJfc3RvcDoNCj4gCWRwc3dfZGlzYWJsZShldGhzdy0+bWNfaW8sIDAsIGV0aHN3LT5kcHN3
X2hhbmRsZSk7DQo+IGVycl9mcmVlX25ldGRldjoNCj4gCWZvciAoaS0tOyBpID49IDA7IGktLSkN
Cj4gCQlkcGFhMl9zd2l0Y2hfcmVtb3ZlX3BvcnQoZXRoc3csIGkpOw0KPg0KPiBPbiB0aGUgZXJy
X3VucmVnaXN0ZXJfcG9ydHMgcGF0aCAocmVnaXN0ZXJfbmV0ZGV2KCkgZmFpbHMpLCB0aGUNCj4g
dW5yZWdpc3RlciBsb29wIGV4aXRzIHdpdGggaSA9PSAtMS4gVGhlIGVycl9mcmVlX25ldGRldiBs
b29wIHRoZW4gcnVucw0KPiB6ZXJvIHRpbWVzLCBzbyBkcGFhMl9zd2l0Y2hfcmVtb3ZlX3BvcnQo
KSBpcyBuZXZlciBjYWxsZWQuDQo+DQo+IERvZXNuJ3QgdGhhdCBsZWFrIGV2ZXJ5IHBvcnQgbmV0
X2RldmljZSwgcGx1cyB0aGUgZHBhYTJfbWFjIHNldCB1cCBieQ0KPiBkcGFhMl9zd2l0Y2hfcG9y
dF9jb25uZWN0X21hYygpLCB3aGlsZSBldGhzdyBpdHNlbGYgaXMgc3RpbGwgZnJlZWQ/DQo+DQo+
IE9uIHRoZSBlcnJfc3RvcCBwYXRoIChkcGFhMl9zd2l0Y2hfc2V0dXBfaXJxcygpIGZhaWxzKSwg
aSBoYXMgYWxyZWFkeQ0KPiBiZWVuIG92ZXJ3cml0dGVuIGJ5IHRoZSBOQVBJIGxvb3A6DQo+DQo+
IAlmb3IgKGkgPSAwOyBpIDwgRFBBQTJfU1dJVENIX1JYX05VTV9GUVM7IGkrKykNCj4gCQluZXRp
Zl9uYXBpX2FkZChldGhzdy0+cG9ydHNbMF0tPm5ldGRldiwgJmV0aHN3LT5mcVtpXS5uYXBpLA0K
PiAJCQkgICAgICAgZHBhYTJfc3dpdGNoX3BvbGwpOw0KPg0KPiBEUEFBMl9TV0lUQ0hfUlhfTlVN
X0ZRUyBpcyAyLCBzbyBlcnJfZnJlZV9uZXRkZXYgcmVtb3ZlcyBvbmx5IHBvcnRzIDENCj4gYW5k
IDAuIFBvcnRzIDIgYW5kIHVwLCBhbmQgdGhlaXIgTUFDcywgbGVhay4NCj4NCj4gZHBhYTJfc3dp
dGNoX2luaXQoKSByZWplY3RzIG9ubHkgbnVtX2lmcyA9PSAwLCBzbyBhIDEtcG9ydCBEUFNXIGdl
dHMNCj4gdGhyb3VnaCBwcm9iZS4gSW4gdGhhdCBjYXNlLCBkcGFhMl9zd2l0Y2hfcmVtb3ZlX3Bv
cnQoZXRoc3csIDEpIHJlYWRzDQo+IHBhc3QgdGhlIGVuZCBvZiB0aGUgMS1lbGVtZW50IGV0aHN3
LT5wb3J0cyBhcnJheToNCj4NCj4gCXN0cnVjdCBldGhzd19wb3J0X3ByaXYgKnBvcnRfcHJpdiA9
IGV0aHN3LT5wb3J0c1twb3J0X2lkeF07DQo+DQo+IAlkcGFhMl9zd2l0Y2hfcG9ydF9kaXNjb25u
ZWN0X21hYyhwb3J0X3ByaXYpOw0KPiAJZnJlZV9uZXRkZXYocG9ydF9wcml2LT5uZXRkZXYpOw0K
PiAJZXRoc3ctPnBvcnRzW3BvcnRfaWR4XSA9IE5VTEw7DQo+DQo+IENhbiB0aGlzIG9vcHMgb3Ig
Y29ycnVwdCBzbGFiIG1lbW9yeT8gSXQgZGVyZWZlcmVuY2VzIHRoZSBvdXQtb2YtYm91bmRzDQo+
IHBvaW50ZXIsIHRoZW4gd3JpdGVzIE5VTEwgcGFzdCB0aGUgZW5kIG9mIHRoZSBhbGxvY2F0aW9u
Lg0KPg0KPiBObyBsYXRlciBwYXRjaCBpbiB0aGUgc2VyaWVzIGNoYW5nZXMgZHBhYTJfc3dpdGNo
X3Byb2JlKCkuIE9uZSBwb3NzaWJsZQ0KPiBmaXggaXMgdG8gdXNlIGEgc2VwYXJhdGUgY291bnRl
ciBmb3IgdGhlIE5BUEkgbG9vcCwgYW5kIHRvIHJlc2V0IGkgdG8NCj4gbnVtX2lmcyBiZWZvcmUg
ZmFsbGluZyBpbnRvIGVycl9mcmVlX25ldGRldiBmcm9tIGVycl91bnJlZ2lzdGVyX3BvcnRzDQo+
IGFuZCBlcnJfc3RvcC4NCkkgd2lsbCB3b3JrIG91dCBhIHNlcGFyYXRlIGZpeCBmb3IgdGhpcyBw
cmUtZXhpc3RpbmcgaXNzdWUgZm9yIHYyLg==
