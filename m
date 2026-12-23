Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.66.84
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044119;
	b=LBNzCXBd+U32lPrgem7eyh8iJ1h+/tIz4E+7xRrwlADOfyElE+r9DTV/vNBRWv1bQCbJ
	 7vrvFX1Uf29n0OKGVriopXenKBhVtbBmpfRrkjYLM7ZNEzt86o6M9wDDh18hSFgxAcEi3
	 sZCjI1SnMklXzQCRP3KAz5RHzYJ75VebzVa74tOAuWg1oo5qkt6XIs5XyFkT59tmp/7tj
	 pynJNXuz7KANx2gM/OjD7/KE2qcCYbE0yvtrENwjladXjWv+Ei2+WKofeQyXY0UlrCBNj
	 o9YUxhKqTlguBUkxzpHgeG+K4OKcZUX95x4HtqLo3xk/j+K2d/JmIbsD1zspJL1bjLg==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044119;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:From:
	 Subject:Date:Message-Id:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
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
	bh=ky0FbwQgn1HIqlzwzf6Fk8NiIhga2OF2VQu3abuokvw=;
	b=cc2wSycnNe/c21u574a3VRDozXrGzuKK7o/wRo1kAe5szqiUdehAg6YrVnNxBWd9edTM
	 ANjLamheSdIqb4TtAk6frhqKO+VuDSNjHwq+wiRJfP8GoSVLo46nyYIMaTAruD6BXvSxO
	 WhsFioyjxA6v1pG+vzGUyf2tHaowCp7YMZ7uLlWeAIAVY4QIGF+HjWKPWmBSzH2W/bh6n
	 1W4jj2IFuFByb8Fyyngeul0lgStV0QROmEE4b9QINItBMeuOx/3ibV7U0//m8jNjdbo3T
	 OC971StCBcUFBMjsz/EGEcdTgTkooulw9Qq2sZ1pKfnpytOClB+jsUz1av+lDGDslZQ==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=t3wu3jZp;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=t3wu3jZp;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.66.84
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11022084.outbound.protection.outlook.com [52.101.66.84])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F20A6606A31F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F20A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=t3wu3jZp;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=t3wu3jZp
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=zSZ2Y3LHEWWhKYBFFD9BQt98CC97aVPxA7+z8wMjKYJ7n2Z3Vy9y4AwILpmXnU16ViVpn7cNekXsb4IuwYbl10lwoLXijXika8I0VwHHimc10mYQlVajc+OecfnFBkzm527KWHhwsOUT9yCm2D3w0WA4cbaVJ91QcP3Vty5Ez4gfsdzN3oawijdSrbv4EseEgNsj6tQseHPzuXzkZAiwyyKvhd7yPGAUGg5QGXMriZ+elF7R5OztVpdDm7gMFDv2W4ybbv0k2e3pcFxdRRDhdSv+5AiKX+OknGM8QcI6SZYm5EFOQlX7xfRJtXL7CgitDjCYMLHlOZxsVoTfiMVaVQ==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ky0FbwQgn1HIqlzwzf6Fk8NiIhga2OF2VQu3abuokvw=;
 b=t7V12pTpJ+GEnyEqV4yfbAx0UDYP7Vs9SkF3W404tAIMq0hiafOzmrtG/N8ttISEYbmgh9CXSp/mIMHdbaM5WITLSW1QgADbjhyDHdyyqKFse/tHkrZdnlX/KUHCgpP1ulJ5q40nCo0dIzbnZnUyIL0oNa8UxTy1gwrg7BHYWSaeyTFx6vq1fLmR0pz/TFWQTThKhU0ogcsBKM9vFjHVhtaTwuzQZdNJFfP8eaY1ZVBb+a7i9WRkVWkGTRuWAzbU+T92Bg2xdZhwq5YerUqrRNfdL/uKXYTGFwDCAj6SO+yIoz4ML14/8JRB6LT2w9X+QaZSZZQKoaCLIiXJ8qs8LA==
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
 bh=ky0FbwQgn1HIqlzwzf6Fk8NiIhga2OF2VQu3abuokvw=;
 b=t3wu3jZpGVG7xCOxBxoUqK7Mf4wJXVUUPTPPkLDm+BmnznfvdH+s1jgF69tJVoPZS/acpKdv49/PxSGr90q3720fHordyBMR6qcVIqjdMLtEbVlz7Da+yb6OJ8O2s50feV6XjEJi5hVa/l/8Nm1lkjW0lNH1IfIH6fUcO5dcv6ry6ltUGjrXh61Az5spXdQFyjmB2zvuS1lEFKK4PynmH/ECB+u2hDSJqrzHcs84mTPd+ipeJSc6Qb2hVVsZTkFajNaa8AUIYaT1NE/0Nco/Q0GCfzQyW+mM4duLlLQa78rwUAoaE0k6IZiQ+8dh6uCrvJWSX9cUSGBHKO/Dzv7Y8Q==
Received: from PA7P264CA0201.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:36d::18)
 by GV1PR04MB975646.eurprd04.prod.outlook.com (2603:10a6:150:809::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 16:41:53 +0000
Received: from MI3PEPF00008485.eurprd02.prod.outlook.com
 (2603:10a6:102:36d:cafe::3e) by PA7P264CA0201.outlook.office365.com
 (2603:10a6:102:36d::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 16:41:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 MI3PEPF00008485.mail.protection.outlook.com (10.167.240.132) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Wed, 23 Dec 2026 16:41:52 +0000
Received: from emails-3493409-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-197.eu-west-1.compute.internal [10.20.6.197])
	by mta-outgoing-dlp-911-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 298D480691;
	Wed, 23 Dec 2026 16:41:52 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798044112;
 b=EZrX1nJhyfmjWsQK0bJjtxy+ZIVD9YzZVC+AiR38A92l8IH344iyJmdIUHgNKLV5UFesL
 AuKsA6IugeHFvo3o8I9LFohPTRgYJatokzrpvLnUMczraHW4PCAn1jvR+w6qTrEZzfKzLOY
 r3FS9dqve/HiiMFhSS9cJbtFwU6vops=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798044112; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=ky0FbwQgn1HIqlzwzf6Fk8NiIhga2OF2VQu3abuokvw=;
 b=JEPeSSyFdq3tXNIbGY7V+UOvI09mT+YV/WH1boa+CR7RZvpzMGsc0NBWeyoF09n5nolxn
 sQerivvR+XINjra3eyb7WLAmG3xpxR8yFJEaZs3pFzmlwuDvTgK27aGbUUQlyoTQV8vK79/
 T6QEQ+zPMxu3AEuFmGJIWcKty/MWJfA=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ky0FbwQgn1HIqlzwzf6Fk8NiIhga2OF2VQu3abuokvw=;
 b=t3wu3jZpGVG7xCOxBxoUqK7Mf4wJXVUUPTPPkLDm+BmnznfvdH+s1jgF69tJVoPZS/acpKdv49/PxSGr90q3720fHordyBMR6qcVIqjdMLtEbVlz7Da+yb6OJ8O2s50feV6XjEJi5hVa/l/8Nm1lkjW0lNH1IfIH6fUcO5dcv6ry6ltUGjrXh61Az5spXdQFyjmB2zvuS1lEFKK4PynmH/ECB+u2hDSJqrzHcs84mTPd+ipeJSc6Qb2hVVsZTkFajNaa8AUIYaT1NE/0Nco/Q0GCfzQyW+mM4duLlLQa78rwUAoaE0k6IZiQ+8dh6uCrvJWSX9cUSGBHKO/Dzv7Y8Q==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by MIYPR04MB12575.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 16:41:43 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 16:41:43 +0000
From: Josua Mayer <josua@solid-run.com>
Subject: [PATCH net v2 00/12] dpaa2: fix IRQ teardown and MAC handling on
 endpoint change
Date: Wed, 23 Dec 2026 17:41:40 +0100
Message-Id: <20261223-dpaa2-crashes-v2-0-cd1db8dbac5e@solid-run.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMT5K2sC/3WNzQrCMBCEX6Xs2ZVmDSV68j1KD/nZ2gVNSlKLU
 vruht49fjPMNxsUzsIFbs0GmVcpkmIFOjXgJxsfjBIqA7XUKVIaw2wtoc+2TFxQBT2GjtzVGwN
 1M2ce5XP4eoi8wFDDScqS8vf4WNVR/dGtClvsWBs2ji7O6XtJTwmY3/Hs0wuGfd9/xfxRvLMAA
 AA=
X-Change-ID: 20261214-dpaa2-crashes-1d4fd62b9c88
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
 Josua Mayer <josua@solid-run.com>, Sashiko <sashiko-bot@kernel.org>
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
	MMZPR04MB400504:EE_|MIYPR04MB12575:EE_|MI3PEPF00008485:EE_|GV1PR04MB975646:EE_
client-request-id: 951a17d8-45e3-45a3-8f2e-e6ac24b80f1b
request-id: cdd5b630-ccb3-4e70-3119-08df6113a09f
X-MS-Office365-Filtering-Correlation-Id: 16795a86-b386-4327-db12-08df6113a5f2
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|10070799003|52116014|7416014|376014|1800799024|56012099006|18002099003|6133799003|10067099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info-Original:
 WPa1xgmj8zmp27lhjw6Z8weD0INjLmw6CzycwLFLf9UrzEB0GMoknWaGDCiFtTRutoW9Mi+clZOWUvb9FO024ppad365alnRZPmo6tRNnhviwdFXFwWwLGE1hP4F6Hnxnu4dthsRhzX/52UPJCM6wsPL2zrGhj+FivHtV4YNNdoCM6SAj6jq1ImRAxwAuuCJxePiYEVhWf5OMzf9765YhyeT1go8WkYN+zslUAl8IUJFPC1qbcZH5dhtouHy26UO0NjM4VN5gfz4g5lj5L9pvTkXQpL/ojDHzcn4NoEAJ7pbWAl0DP0ld6zMy3SibO6NksHcb6XRZ3AGuhuiTfXT3O0Qm+1jNcM6fsL68Sw887Uq1xekNAq1SC+t2dTU5aiT7ZB2a0wnQSu3t2TbMgw0vDdw2wpWmtapYyojrF3GtK1CdLunhLZMadPT67v9sSsOJ+ux3e6VKGOS1wlGBx2GjXSbzvmp2tlZN4+cXsjRa0sNIASbiXifHWDng06tUmOmX0Ag3AsoBoYsbAmsjtlAkZ4guT2LimjkzDn3gT819QjYjwSdMGHhHx7zQp4QtOJ/m0/HWQA3X0LYVLTz/bHM/Ngvh7+5WySbwPFWOoYVljzT7TEjy0LBLBAtKPPp8hLH
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(10070799003)(52116014)(7416014)(376014)(1800799024)(56012099006)(18002099003)(6133799003)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 HFH3nJtQCx4pD7gyuMPf5bRrgPq0j2rrUG3GK0clovNp+wY2DleeSR9nPwvjIT+ZxXQsv23tuShi/CFw2/c+TMdyCpicznyfNIumDG7PVMaRSkNYJRGOF9AiLarUQevWdeoQ4iVyBvjanlPfCpEVSAvqFY6jixt/vBIthU+J/CLZiS03ntQmttOIkRpWxNo4zvkiorMwmt6lHYMHd5XBqQiBXu5kRG+0JTxE+RuqBeHr9sgxhg44B9q9fJLFKlOTg/7ZUqwePKfnHuBa/+qxyohAPWrJyLXhJ7cRKV5F1gwmGziTcR3Exf+Y1MQQrKGqhepCYi43QckyXOiYThO9NA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MIYPR04MB12575
X-CLOUD-SEC-AV-UUID: d2a0a27c761f4638a3cf889c9fbc19ae:solidrun,office365_emails,sent,inline:cf74465efc8008815a8eabe94f015d72
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VM2CyiJk3mULaM1auwC/2PbG2lYhxfBDQ8DbyJM+3EgQHBwtKgPNf+y3u7b6hJ5BQrJmuXeylSuV5wZ3cS2uFJnzE+FcKPIAeYtRV/csl466URzRr23wcwkN3MXMWdINWs4QctU9Jqs0oprsjFLr1Sw9lfGwCOb0vavw6/26xM2fhXfHxnRjGHUJk09YveX3k1PTUvvrF8dpKSUcwcSpNjacQi/Tcc1TL+UdyHRy1myzE4g6jVbX+qbrpdrkKu1xR6M6LuBJhPYWt46R1ygC6d0yd13uwMZEQILDgaE5mkiS+lpjxqGix3RhiPgG7aJ/gXrss3XrDMQk3xhNNFKlzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ky0FbwQgn1HIqlzwzf6Fk8NiIhga2OF2VQu3abuokvw=;
 b=o9nsjPMk5JAIZUDbWcfZkiP2Ni+XT1L2oO2phjWAU87R5VICrr7sVhi80tOPz0y07IcmZIaSUgrRNZCtdpKWPTifGpwp8jLtMKNiFS+RzAPZSe8Lg2nJXEps65dj/aKJIJqzFl10xHtH6fLfltq62WAl/mcN11n2M/ZwUUEFshzsFvEfzrLheTc+fhDQVbDwvXRZ1oHyYoawApPwTx6juLVuSPBxqjuzD4A5eNAVNx6z7qY0BQEgMcWX4YRepftjcXXKJs0wW09eFbodzsCeVFaTIWDX5bqucj6ZVGWtZ+1IgngF8YSzHg6MOUg7fZTRsRJZ/xnWgTiJAGDzQhS+bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF00008485.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	cdd5b630-ccb3-4e70-3119-08df6113a09f
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|14060799003|82310400026|35042699022|36860700016|376014|7416014|23010399003|18002099003|10067099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|261102123227099003|261009223027099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	6Int/e6LcCgg5jIwk6FtCq/7e0y/i7syjKXKPTTacDA/Il0nXewPDL0/XeMXxDO8aIwv1/Ku8mleMH1glyJv9NANls7I1mcFiK9j3Y0QCpQMGJXrdSZPPTaualFj7A5M6rWICrtAokreOqgLD8KK+sHh4g+rIOGs5zvHKSfkHDFfrGHcB9uJ3+3N5YDGAXd8ayteZQrebUTfGdiX67lzX+hPFaOctmgNBvoOfmcGMHIVkhMEj55q2jvCR19ivaacUvP8ZkHpc4JULwj2mi6vHQk1gltJASL087AvjMVls6SKKdDbipcDEP2Bm3mPkzKTLmzO0IIp5SIwmJPMG0M+s3VUfptHgnF7qbWTK5CSumW3+ZYmJoOXfI2K+BmFuDgyMa8lU/bCh0fnTuzIdI8fqwWwThgkC2W5xgsQ+lykm/SYGMW50tkOfxseIdwYrpcNhH5bcE6Zuy1q7S9QEANNfc+jwzoWbOrV4Bm3FFu44IiE0E64M9ACGrMOwBqi5jkJbsak4KoWF+tSJxcU3t0ovebT1UKUvEKy7pVfUIpfBV+hfjbtvo0qSLQddU8JQx8P+7uGNgERmJjmSVZ6UVWkCqMp8wmXE3LrZmh0+Tks6ziG4vIeTLGAVnwFrDirOg3DyE91rCiRQlaqGBW73fSfzA==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(1800799024)(14060799003)(82310400026)(35042699022)(36860700016)(376014)(7416014)(23010399003)(18002099003)(10067099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	t5EZyknince6GNKqXVMFkx4AM2UMVWpaVDLDJAsX8RrzgCyUupEslOglbinN9Uszc8VuUCTEoUvr1LX1q6JMsvMDAI6IcLsMx9M+/IzN4Bs9khnH3dWxlPCvDCf1rpd4/C5CVc1rUElhG/sVkCId8g/ydDuLFVQF1uuonDdzO1B7Ug6QqNOZpK/OkinO0zyceP/JBXvT6JyA8VKe0NYr4ywlX2axxZrTpRSAGeCl1lhnjmgW4VkgeO4+u7/RnkqESjUEcuvJeApGp2+fD+hFKsjTtaGaVvLvMcWsChgKmOvHeC+i5ATqqYQ6VZQUA82IUgDp+D+MAikQZBBNVTEUf3fukGRDBG0+Kw4W8heS/ADvUTwpmsr91vCsIkzl5uOVMCBzT3NKkqbKCRTzgBp3Ik36JKdN1p0ucCMfY20HAb55cVop3e3vEjizjCv6UtwU
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:41:52.5017
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 16795a86-b386-4327-db12-08df6113a5f2
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008485.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB975646

This series fixes use-after-free, resource leak and link state issues
in dpaa2-eth, dpaa2-switch and dpaa2-mac. They were found on LX2160A
while repeatedly connecting and disconnecting DPNI and DPSW objects to
and from DPMACs with restool, and while unbinding the drivers, with the
netdevs up.

Patch 1 releases the SerDes phy when dpaa2_mac_connect() fails, and
calls the missing phy_exit() on disconnect.

Patches 2 and 3 free the devm-managed IRQ before its resources are
returned to the MC resource pool. The handler could otherwise still run
on remove and on probe failure, after the netdev was freed.

Patches 4 and 5 stop the MAC before it is disconnected by an "endpoint
changed" event while the netdev is up, and start a MAC connected in that
state. Previously a phylink instance was destroyed without being
stopped, and a newly connected MAC was never started. They also start
the TX queues when a MAC managed by phylink is started, and stop them
and clear the cached link state when it is disconnected.

Patch 6 clears the cached link state of a switch port when it is
stopped. A port connected to a DPNI otherwise has no carrier after it
was set down and up.

Patch 7 fixes the port cleanup of the dpaa2-switch probe error path,
which leaked ports and with a single port wrote past the end of the
ports array.

Patches 8 and 9 connect to the current endpoint instead of toggling
between connect and disconnect. Two quick endpoint changes could leave
a netdev without a MAC while firmware had it connected to a DPMAC.

Patch 10 fixes a NULL pointer dereference on unloading the dpaa2-eth
module.

Patches 11 and 12 disconnect the MAC before the netdev is unregistered
on remove. A PHY attached by the "endpoint changed" IRQ handler has
sysfs links to the netdev, and detaching it after the netdev was
unregistered triggers a kernfs warning. Patch 12 also fixes the same
order in the dpaa2-switch probe error path. They rely on patches 4 and 5
to stop phylink before it is destroyed, which was previously done by the
stop callback during unregistration.

Tested on LX2160A and LX2162A on top of v7.4-rc7.

An LLM coding assistant helped review the code and draft the commit
messages.

Signed-off-by: Josua Mayer <josua@solid-run.com>
---
Changes in v2:
- Fixes tags -> original staging driver commits (Sashiko)
- disable IRQ at DPNI before freeing it (Sashiko)
- add helper dpaa2_eth_teardown_irqs() (Ioana)
- note in commit message that phy_init() failure fails connect (Sashiko)
- update TX queue and link state handling for corner cases (Sashiko)
- explain RTNL locking in commit messages
- simpler, more precise commit messages
- add patch: clear cached link state of stopped switch port (Sashiko)
- add patch: fix switch port cleanup on probe failure (Sashiko)
- add patches: connect to current endpoint on endpoint change
- add patch: fix NULL dereference on dpaa2-eth module unload
- add patches: disconnect MAC before unregistering netdev, on remove and
  on dpaa2-switch probe failure
- Link to v1: https://lore.kernel.org/r/20261214-dpaa2-crashes-v1-0-6e48e8b23bb4@solid-run.com

---
Josua Mayer (12):
      net: dpaa2-mac: fix serdes phy leak on connect failure and disconnect
      dpaa2-eth: Free the IRQ before releasing the MC IRQ resources
      dpaa2-switch: Free the IRQ before releasing the MC IRQ resources
      dpaa2-eth: Stop the MAC before disconnecting it at runtime
      dpaa2-switch: Stop the MAC before disconnecting it at runtime
      dpaa2-switch: Clear the cached link state when a port is stopped
      dpaa2-switch: Fix the port cleanup on probe failure
      dpaa2-eth: Connect to the current endpoint on an endpoint change
      dpaa2-switch: Connect to the current endpoint on an endpoint change
      dpaa2-eth: Remove the debugfs root after unregistering the driver
      dpaa2-eth: Disconnect the MAC before unregistering the netdev
      dpaa2-switch: Disconnect the MACs before unregistering the netdevs

 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c   | 62 +++++++++++++++++-----
 drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c   | 18 +++++--
 .../net/ethernet/freescale/dpaa2/dpaa2-switch.c    | 45 +++++++++++++---
 3 files changed, 99 insertions(+), 26 deletions(-)
---
base-commit: 3caa9b7e43fc622e8edefb207a69941472b46570
change-id: 20261214-dpaa2-crashes-1d4fd62b9c88

Best regards,
-- 
Josua Mayer <josua@solid-run.com>

