Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.126
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778295;
	b=la7tVFbMuv1VoBg/T5IcaDHB5HPvmmeUluHZgtOco0CdFms/24pxcd/g3JLIMdj/tWdF
	 yaXKBM7qCCuw417uhy+0AJgzuT0FLJgcbGdXwOb423Dvqn2Z1eDbw1yJhVA3lERpqisjr
	 9pYCRt+KjvPcuO+nG7GjgF5LSZjV/kKC0WGuav4L7qk0KqliW8dDHaVTpjuWEDvAOLj3l
	 FYD1eyo/qSTQNTEexFfLcSBe7UInU4u8WsuzAsoUpSRepxYCwHOqulcjVV9tqwNiY5x/X
	 Z983c7NZTBjUtNVame8D/F2TqXtmP4AXuKCwJpB3nBKLPySbeOy3b6GuNvr9wALzvVQ==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778295;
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
	bh=KZr/TGtY3U0aw8CY3kgOkKB47XhcK02X+gqZeYqKA0A=;
	b=PjvuEQAdyO4u3eFcfvVbL6s5hWaCi7tS5Dx1DC/2XhHx8SZ+pI3JcErGFugdRok9Kp/Y
	 4q/ghRYVYc+62IVVeTdahH48Ea43Tiiun9eho3mCUL02LmYfSRZQgq6/t9B0A0O8Z3ist
	 9WWhkW03QC8TIpAm3Zkl3/VNvL95wbN+N5739d5lvp8b9x22BrN7QqlO3vXMkhOsZGkjO
	 J1n+KW4DcyZkEOBa4D/q4jBT4vByYu22p+h/RAcsZRFd0iEwWCDvxoNOUniMP5GLB7zOC
	 4gm2NQW+1Xgwh7g4sWwTEAfXoAJ4HF6AFMrSnmZuwgUzByVNH6Xo9E04NvEB9wYRlsQ==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=EKN+VdTc;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=EKN+VdTc;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.126
Received: from AS8PR04CU009.outbound.protection.outlook.com (unknown [52.101.70.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A61606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 14:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=EKN+VdTc;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=EKN+VdTc
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=iekPsT7Tb6flUWU1UQk4BnTzB12O1poLtaZ9bbqAunPLXszjOTbgz2Byg+YpajW9zdMh5N4Ous5MzybjqOx4SrXb7F/di5txg41VndkW3cBe5CEdcJycYeGYCmshJpVZjUiNqsIYtrImbCxwUymdlwYS56fICC49Y6v3otn0w5n10/azWJ0W9gXNHKRxKJ4QP/UOsrA5fMcuRQh7Rq+LzBsUK6MN0FEfp5OzmbqpYMS42UmcTeR1TpAT9l8NY5weyei8bNq/4G36cuCG3DNBnGTujYbKiED897cUSHXL5Jhnj3AR4WHykYykUcDt04S54q7ppzYegRiB2ktDvTnlFg==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KZr/TGtY3U0aw8CY3kgOkKB47XhcK02X+gqZeYqKA0A=;
 b=XQUVd65S7gbcNTFNu8SDEwMreW1A97rqfpsPor9b9CPHtXQ1WJgFps3+QkK3YMoZwlabjCqnBBQmiW2En6ZwXJ2WGlT8hMGoeMa+1jCIsFetzaf52v0MiYi3kXuKd6qe0dDy6s/PsJOW+lZ8DOGZqMvu/7s9ItCbgsUOqC2ZHTD90UI9tri6tWiM3Ff4t7zDEhD9Ok2ANib2LKlV1r43h7MLVDj8LV3pied+CXagkpIyT6zRfc8f2bI3Gic0OvPQFYTbz5IlI5IM68T+wG2bf02pMiXHDwWZ4sL9yz5kUPn7uHowwUFgCuxrRVaogG/jM+04+AqDNcXqsU96eoOOQA==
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
 bh=KZr/TGtY3U0aw8CY3kgOkKB47XhcK02X+gqZeYqKA0A=;
 b=EKN+VdTcx2rdZ3UusQ1UdscnkMACJZUiZmbefJInXIW6Ud3h/Jcwp8c0qx0xVIZC0098CN904dWnAAxIol5Y33/8WJCbfUF6SLWSmQqDHHLHIXAxoEkcx/DC2Hgeg2/Vqss1lWX7Y7kwGE5oJac0PfRrSra98LzPJ+QSXgkdHesOETUqUbx9n5DCb4cJUlAK6HTvFrhn4EMspk9LxCW42pGMQYPqHN6wW9R9eF3vSfu66LI3qtYkTbneq4QrvILZKTfKTRU7BTyuEEGc63SVdQidE7kM1SNiH+2wW/hfZyp7ymEV2/s200ONmpSeVXQ/XlB8qeD7AEnmK6gZQ2wfcg==
Received: from DU2PR04CA0172.eurprd04.prod.outlook.com (2603:10a6:10:2b0::27)
 by PAWPR04MB9864.eurprd04.prod.outlook.com (2603:10a6:102:390::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Sun, 20 Dec
 2026 14:51:27 +0000
Received: from DU2PEPF00028D0F.eurprd03.prod.outlook.com
 (2603:10a6:10:2b0:cafe::84) by DU2PR04CA0172.outlook.office365.com
 (2603:10a6:10:2b0::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sun,
 20 Dec 2026 14:51:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 DU2PEPF00028D0F.mail.protection.outlook.com (10.167.242.23) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Sun, 20 Dec 2026 14:51:26 +0000
Received: from emails-1909956-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-244.eu-west-1.compute.internal [10.20.5.244])
	by mta-outgoing-dlp-911-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 6989A7EF91;
	Sun, 20 Dec 2026 14:51:26 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797778286;
 b=KMNW+jThc3Y5tSka+ho/zTaB55ftIEASXkjYPul3FCCQaUU4JMcmGiZWIaaz6Ub7Xclwk
 E1Qp4qkbvwjoxWasgBhzmdk/Xh76PeXfrKl6rjxOZj/6G7yz9cq9L3VtKcZr5SzqUJWi8Ua
 guVQP0iTNzk9+pFqhdvkXq5UsY1JmTw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797778286; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=KZr/TGtY3U0aw8CY3kgOkKB47XhcK02X+gqZeYqKA0A=;
 b=GBii5aUqIk1Qh/eSDB00vlW7nsBcoDc9rI/sEacz/aUonxalkegm9apemApGzXIRJqFmo
 cegfYhrghJtn4feT20iIIe+j96qSemwFbvIMysQ07z7m42do4qAWeIt+6o9HE1XP3VTUdnZ
 PARZIA4XpNV+2KNPscwUwoPZqRj/LG8=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KZr/TGtY3U0aw8CY3kgOkKB47XhcK02X+gqZeYqKA0A=;
 b=EKN+VdTcx2rdZ3UusQ1UdscnkMACJZUiZmbefJInXIW6Ud3h/Jcwp8c0qx0xVIZC0098CN904dWnAAxIol5Y33/8WJCbfUF6SLWSmQqDHHLHIXAxoEkcx/DC2Hgeg2/Vqss1lWX7Y7kwGE5oJac0PfRrSra98LzPJ+QSXgkdHesOETUqUbx9n5DCb4cJUlAK6HTvFrhn4EMspk9LxCW42pGMQYPqHN6wW9R9eF3vSfu66LI3qtYkTbneq4QrvILZKTfKTRU7BTyuEEGc63SVdQidE7kM1SNiH+2wW/hfZyp7ymEV2/s200ONmpSeVXQ/XlB8qeD7AEnmK6gZQ2wfcg==
Received: from BR0PR04MB686055.eurprd04.prod.outlook.com (2603:10a6:2c8:45::7)
 by DU0PR04MB9300.eurprd04.prod.outlook.com with HTTP via P2P; Sun, 20 Dec
 2026 14:51:17 +0000
Received: from BR0PR04MB686055.eurprd04.prod.outlook.com
 ([fe80::2a90:2c88:134:2086]) by BR0PR04MB686055.eurprd04.prod.outlook.com
 ([fe80::2a90:2c88:134:2086%3]) with mapi id 15.21.0731.010; Sun, 20 Dec 2026
 14:51:17 +0000
From: Josua Mayer <josua@solid-run.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "ioana.ciornei@nxp.com" <ioana.ciornei@nxp.com>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"linux@armlinux.org.uk" <linux@armlinux.org.uk>, "ruxandra.radulescu@nxp.com"
	<ruxandra.radulescu@nxp.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "andrew@lunn.ch" <andrew@lunn.ch>
Subject: Re: [PATCH net 1/5] net: dpaa2-mac: fix serdes phy leak on connect
 failure and disconnect
Thread-Topic: [PATCH net 1/5] net: dpaa2-mac: fix serdes phy leak on connect
 failure and disconnect
Thread-Index: AQHdi70tbmmmyXf+t0aBF3HrV2VcX7dhGmkAgATxPoA=
Date: Sun, 20 Dec 2026 14:51:17 +0000
Message-ID: <5a17ee14-31af-440c-82f4-b3c8828295c9@solid-run.com>
References: <20261214-dpaa2-crashes-v1-1-6e48e8b23bb4@solid-run.com>
 <179750656881.3147.9474636558744142754@kernel.org>
In-Reply-To: <179750656881.3147.9474636558744142754@kernel.org>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=solid-run.com;
x-ms-traffictypediagnostic:
	BR0PR04MB686055:EE_|DU0PR04MB9300:EE_|DU2PEPF00028D0F:EE_|PAWPR04MB9864:EE_
client-request-id: 40890aa9-0312-44e6-9bd3-6136c82c0083
request-id: fe095b72-3d55-49ff-fb5a-08df5ea8b40a
X-MS-Office365-Filtering-Correlation-Id: 585d3d9f-d274-473d-da2e-08df5ea8b943
x-cloud-sec-av-info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|38070700021|4143699003|56012099006|22082099003|18002099003|10067099003|261022105027099003|261009223027099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info-Original:
 2RmL80AjLpCMsakj9n7SDzwAqxvMCHO8gf1Gyn0BqpV9Ln8N4qIgvPuJNZS3GMzPUe/za8rM/CqyrKtLHTkS2daiuFypctpOYGKbG3GCx7FkI08SQDJ94ix9d3vlYYt8OIe7NHiL0yThmBIDhTBa2TecxX/k96Yos01SMKt0izb4hCaUP9unDnZyeBxUxTRlY5mR/Slb/HcMs8NfcyZ/KJlGjEdhhsGRm+EFOqOxlpsDZ+us88DfwIR4T3qBpOcdf2v7glYfGnM9K7KDabO+eQYICvVxMMMbBBe8IRpT3kajpOmIqh7pCjWXjCNcvljRPfOqRBVeBQkSbYdQpi8altU/JQNDly+q55TqBEEYob/Z1/gkaaUA88m453OOZNFxP+e04l9qZtBnwsoMh4VnExPhA3mmkJEXF1BOvHX34y4LQPdt8qmj15hUBzkWwBqBzr9Hjkjrq7iaV6w+Sk4nuSwu9t+TzpMCObAsnKSFHK8BsmJb7wczVJWy7hGmWB/EaedeW8KsvVNyadVV0lea1F3pkIjFpUb2KMbq9+Q7+gQfKGHIfW+WNXc0oSMCpcbjJcvA4nubeWFi0ywcETmab5QWiWsBjTUD/R9eqx5lq3Tc5BNm6J4gHUaXccqfJ6WB3C3dAD7aGHmcaLGgzPNLlLN7N52X4uCn+g5E31M5PHA8MeI3W/mdBadpql8sErRQqvRH/qXHEuZ6ar1yvZVCcA==
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(38070700021)(4143699003)(56012099006)(22082099003)(18002099003)(10067099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1102;
Content-Type: text/plain; charset="utf-8"
Content-ID: <8378D6FDE76AA2449066138734F2F2A2@eurprd04.prod.outlook.com>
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
 EFMHRP7fhRgvNzbW2RfSELJk9UAWZOClCpjjWvmjtc7SblagbP573ed2OQTJoIeIDZ87Cw/5IxttbedsZaIaEn0IV+tjCH9yVryUlvhdVK3ldzcIM3IhwEjLtWvV33B2/3/rn4Hj8Ywdy1pJKC8JnYl+Xia5/OTk/7z6DyO1xhGUqWXnlfknqRA16PaTB5pBZGDXGKmxX5YDycchQLdsUOQlTky902BY7LNw9Eo+6MWboovWDl1p2Fp1lc6gYaH4BTlvkQ4xLHFn87OlGEarC8N+KT2XWTFEoKomdA637Gx8jiX70MKZQnivH9pPTGUykFgS1sHfviAk+wBJ23DnHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR04MB9300
X-CLOUD-SEC-AV-UUID: 74f92d88c4be45abafcaf58cf0025e9d:solidrun,office365_emails,sent,inline:95c0ea016ef2b11b9805b5dfc8f4ab9e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SzFs+5TzM+aKEgk4oK8QluGLESRVkmWtlYUMrwK/dRzJQoYpmVRjJ6jTS76OmI6+KsZ15zq0svS0b3BjLCm/Qwteljdm/1NYZbN8tdJJO2p85YRRsJkOgiorGWiZaZEPBCZdK8iuXpKw9CkW6WUVLLkT+61NcYE2fftgoktO+hsPVgBizEsk3x6S8wLHgsmihSkofkd8MEexgT0KljrdlNOgN7si2lPwhMQYC3HatDQbC3ANrF6DvspLdmSKil1nKysraERd0tsF43junnB06zeOIY0dX1W30q3efgMFeqRr64nFHtdL7kS16V6H2+6o2JWjvqadwablVymWPorqSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KZr/TGtY3U0aw8CY3kgOkKB47XhcK02X+gqZeYqKA0A=;
 b=PyCFm7+v526J3B5DKSd8adJXu9tNjY0fd2u1MOSIYTsZtOcRjP15rYuoW4t7Gt4D5n2UFyJzhwUYdl8eCLlrx+qvGEo9gq+5+e1qbnRnQk1Z2IHBEF2aL18V38WqYOq1rs4qC0XNozSgU/LiqfzjQYTGLi0eo7IjA1TDEQjF/B0WAxOq7+ry67xkG9rwyaLZW/XQfwOr87HNkG04SdB4+TLfIZhbOgDw22iukFNm90A7iupcLeMci1PSsFXAk405g5u/rd/cJVica3k1okyOp4gqg41/f3hyq9HIMzwFai6b7acPA/nBy4Yv2v5TfyA1ns7tvdYsc1UCKe+7qNqdyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DU2PEPF00028D0F.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	fe095b72-3d55-49ff-fb5a-08df5ea8b40a
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|14060799003|35042699022|82310400026|1800799024|36860700016|376014|7416014|261022105027099003|261026140227099003|261028144727099003|4143699003|56012099006|10067099003|18002099003|22082099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	bU/M8qohmfAnWM9Cw1jJwPQKsIVdU5nkYm9DSqxKVCuMtqQNSeCOSs1rcwONgrD/7wcnSpDqWfJPrYtTQ77ixASpSEM4R9Sjfgp9xJAPhPKbHsh94JJeRFaAqGrHGY3ZrwjSgYGA7clGXpAE6TFxRJNxRICxZwI68F9Dlcyrb9Fi9iqMHh/P1Au2BobRcWLLX6wIATQBBrPtmihgjgSQebxkwE/TJ7JCMOz5F222f9VVwt89RfRU07fZjsXuGSkC0xRkVqZ1IlyD82f85P9RWtjqyMpdTZPaBUC/pQ9ZO4LGnUwqRBF0DpmrAZOnwevh85lBkMqKxB2SfQdFeqgkSl9Lq3p3s1VIvwBqAqZoORklCIh8by7jEz4T7V1Zcf9dJEm2PaYwKY3udb3457KPfNdvIxFBCJQxXy55he/3uo7whmUMIE15ZH9hnBR/LAtR7GQyq2fKT/cPZA2aNHlqRxtzMWrQKQAXT2e0QPR5CmaLXA7Gl4eKxYMfCAz2rrRA4QFthNyzDRFgABEDG3kKf/ahHqcCdmKGk0nuZIDU8KOjSTEtUzneLxtXnxtsvTtwcikNGEjBqVizjEMC7dbZMNR6t5rvOFF+rhWOZjH5/d9/xB+lJjkd1RYOf1NOLDkyvhb36dR6xOCPRt71pi4X709NlLDDuHJkYLO2JnIlKqeR107It9Ve8Op2v8vrX4h4+Ve1TArUNCAKrsgpzdin7Q==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(23010399003)(14060799003)(35042699022)(82310400026)(1800799024)(36860700016)(376014)(7416014)(261022105027099003)(261026140227099003)(261028144727099003)(4143699003)(56012099006)(10067099003)(18002099003)(22082099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vTREECiJWsalrLesAK+kehZKT/dVtTdumirrvCG6K/pkKr/Mw1SU/w06v5GSWOO1eMw7t2FVkAQWiE8tQ7U56ONZ9+n4VphsKq4ghgZuzqWw+Si4rxNSm7jO1ZAkSLv9e6jx2APDsrTC99Pp2KeiOyHB8vSpMzSDB54qDpFK++B1gpnkCWh4hEDzhMUByyQ4YbsKWFLp0aLUqaxTDLiptDdAge40ah413PK3aHXhiyUwnv5Rxsp4ckaDEwL+Hz5Bf47DNXxCke3dV7yijcUVthqDhyOtrmL5buWpHTEcb0scKjO3MyebGMa5wT3qA7zrD+R3JEMuLpNqD/kqPzQji5OftrQE+5pOUNY0ykVWjQ3QvL0qv9HL2vm2jQzX5N4Y5ko0U3H1eRz4tGhtywLDRzwNtJuYFIiBodwrRX/rROjJhNQ805Z8X8IFBa5uPQI0
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 14:51:26.5224
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 585d3d9f-d274-473d-da2e-08df5ea8b943
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D0F.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9864

QW0gMTcuMTIuMjYgdW0gMTI6MjIgc2NocmllYiBuZXRkZXYtYm90K3Nhc2hpa29Aa2VybmVsLm9y
ZzoNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcg
Zm91bmQgbW9yZSBzZXZlcmUNCj4gaXNzdWUocykgaW4gb3RoZXIgcGF0Y2hlcyBvZiB0aGlzIHNl
cmllcy4gVGhpcyBtYWlsIGlzIG9ubHkgYW4gRllJLCBpbiBjYXNlDQo+IHlvdSB3YW50IHRvIGFk
ZHJlc3MgdGhlIG5pdCBwaWNrcyBiZWxvdyB3aGVuIHlvdSByZXNwaW4uDQo+DQo+IExvdyBwcmlv
cml0eSAvIG5pdCBwaWNrcyBmb3IgeW91ciBjb25zaWRlcmF0aW9uOg0KPg0KPiAtIFtMb3ddIGRw
YWEyX21hY19jb25uZWN0KCkgaW4NCj4gICAgZHJpdmVycy9uZXQvZXRoZXJuZXQvZnJlZXNjYWxl
L2RwYWEyL2RwYWEyLW1hYy5jIG5vdyB0cmVhdHMgYeKApg0KPg0KPiAtLQ0KPg0KPiBuZXQ6IGRw
YWEyLW1hYzogZml4IHNlcmRlcyBwaHkgbGVhayBvbiBjb25uZWN0IGZhaWx1cmUgYW5kIGRpc2Nv
bm5lY3QNCj4NCj4gVGhpcyBjb21taXQgYWRkcyB0aGUgbWlzc2luZyBwaHlfZXhpdCgpIGFuZCBv
Zl9waHlfcHV0KCkgY2FsbHMgZm9yIHRoZQ0KPiBTZXJEZXMgcGh5IG9uIHRoZSBkcGFhMl9tYWNf
Y29ubmVjdCgpIGVycm9yIHBhdGhzLiBJdCBhbHNvIGFkZHMgdGhlDQo+IG1pc3NpbmcgcGh5X2V4
aXQoKSBpbiBkcGFhMl9tYWNfZGlzY29ubmVjdCgpLiBUaGUgcmV0dXJuIHZhbHVlIG9mDQo+IHBo
eV9pbml0KCkgaXMgbm93IGNoZWNrZWQgYXMgd2VsbC4NCj4NCj4+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL25ldC9ldGhlcm5ldC9mcmVlc2NhbGUvZHBhYTIvZHBhYTItbWFjLmMgYi9kcml2ZXJzL25l
dC9ldGhlcm5ldC9mcmVlc2NhbGUvZHBhYTIvZHBhYTItbWFjLmMNCj4+IGluZGV4IDFmODBhNTI3
MjY0YTQuLmMwNGYxZmU1M2IyYjkgMTAwNjQ0DQo+PiAtLS0gYS9kcml2ZXJzL25ldC9ldGhlcm5l
dC9mcmVlc2NhbGUvZHBhYTIvZHBhYTItbWFjLmMNCj4+ICsrKyBiL2RyaXZlcnMvbmV0L2V0aGVy
bmV0L2ZyZWVzY2FsZS9kcGFhMi9kcGFhMi1tYWMuYw0KPj4gQEAgLTU4Nyw4ICs1ODcsMTIgQEAg
aW50IGRwYWEyX21hY19jb25uZWN0KHN0cnVjdCBkcGFhMl9tYWMgKm1hYykNCj4+ICAgCQkJc2Vy
ZGVzX3BoeSA9IE5VTEw7DQo+PiAgIAkJZWxzZSBpZiAoSVNfRVJSKHNlcmRlc19waHkpKQ0KPj4g
ICAJCQlyZXR1cm4gUFRSX0VSUihzZXJkZXNfcGh5KTsNCj4+IC0JCWVsc2UNCj4+IC0JCQlwaHlf
aW5pdChzZXJkZXNfcGh5KTsNCj4+ICsNCj4+ICsJCWVyciA9IHBoeV9pbml0KHNlcmRlc19waHkp
Ow0KPj4gKwkJaWYgKGVycikgew0KPj4gKwkJCW9mX3BoeV9wdXQoc2VyZGVzX3BoeSk7DQo+PiAr
CQkJcmV0dXJuIGVycjsNCj4+ICsJCX0NCj4gW1NldmVyaXR5OiBMb3ddDQo+IFRoaXMgaXNuJ3Qg
YSBidWcsIGJ1dCBzaG91bGQgdGhlIGNvbW1pdCBtZXNzYWdlIG1lbnRpb24gdGhhdCBhDQo+IHBo
eV9pbml0KCkgZmFpbHVyZSBpcyBub3cgZmF0YWwgaW4gZHBhYTJfbWFjX2Nvbm5lY3QoKT8NCj4N
Cj4gQmVmb3JlIHRoaXMgcGF0Y2ggdGhlIHJldHVybiB2YWx1ZSBvZiBwaHlfaW5pdCgpIHdhcyBp
Z25vcmVkIGFuZCB0aGUNCj4gY29ubmVjdCB3ZW50IGFoZWFkLiBXaXRoIHRoaXMgcGF0Y2gsIGFu
IGVycm9yIGZyb20gcGh5X2luaXQoKSBtYWtlcw0KPiBkcGFhMl9tYWNfY29ubmVjdCgpIGZhaWwu
IHBoeV9pbml0KCkgY2FuIGZhaWwgaWYNCj4gcGh5X3BtX3J1bnRpbWVfZ2V0X3N5bmMoKSBvciBv
cHMtPmluaXQoKSByZXR1cm5zIGFuIGVycm9yLiBJbiB0aGF0IGNhc2UNCj4gZHBhYTJfZXRoX2Nv
bm5lY3RfbWFjKCkgYW5kIGRwYWEyX3N3aXRjaF9wb3J0X2Nvbm5lY3RfbWFjKCkgZmFpbCB0b28u
DQo+DQo+IFRoZSBjaGVjayBsb29rcyBjb3JyZWN0LCBhbmQgaXQgYWxzbyBrZWVwcyB0aGUgbmV3
IHBoeV9leGl0KCkgZnJvbSBiZWluZw0KPiBjYWxsZWQgb24gYSBwaHkgdGhhdCBuZXZlciBmaW5p
c2hlZCBpbml0LiBUaGUgY2hhbmdlbG9nIG9ubHkgc2F5czoNCj4NCj4gICAgICBFeGl0IGFuZCBw
dXQgdGhlIHBoeSB3aGVuIGRwYWEyX21hY19jb25uZWN0KCkgZmFpbHMgYWZ0ZXIgaGF2aW5nDQo+
ICAgICAgYWNxdWlyZWQgaXQsIGFuZCBleGl0IHRoZSBwaHkgaW4gZHBhYTJfbWFjX2Rpc2Nvbm5l
Y3QoKS4NCj4NCj4gQ291bGQgYSBzZW50ZW5jZSBiZSBhZGRlZCBzYXlpbmcgdGhhdCBjb25uZWN0
IG5vdyBmYWlscyB3aGVyZSBpdCB1c2VkDQo+IHRvIHN1Y2NlZWQgd2hlbiBwaHlfaW5pdCgpIHJl
dHVybnMgYW4gZXJyb3I/IFRoYXQgd291bGQgaGVscCBzdGFibGUNCj4gYmFja3BvcnRlcnMgYW5k
IHJldmlld2Vycy4NCkNvcnJlY3QsIEkgd2lsbCBhZGQgYSBzZW50ZW5jZSBpbiB2Mi4NCj4NCj4+
ICAgCX0NCj4+ICAgCW1hYy0+c2VyZGVzX3BoeSA9IHNlcmRlc19waHk7DQo+IFsgLi4uIF0NCj4=
