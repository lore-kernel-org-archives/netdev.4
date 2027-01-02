Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.162.127
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798915493;
	b=M80I3JU/R0sQ6wG544qZvUfqGWNjRFo3kBLuKC+RQFDdlsHNcvk7vdZEZ8OHTLOa2tO8
	 lYpVLfsPCWDddaFEJ8RK6+eNJXB99K4z3rtJ6gMvCCYGji/heLPQS/qW/s05TZIWUeasR
	 DpBwG7XT9XQy6OwWKmKCM9ps6CN59LZOeZ4/u0HSxDOxi3i/Glo+hPFpHdoy0qwgYgmvF
	 uPfYMxk6rmw90CWaRIaYkftDhuVweuVsLbW1wAXcZb1ut7KzjDDz3N0jsdBvdY2uhO/uK
	 9qrFAmnUS8+gExTOpdWPR/MP58YAgYqnXLU7oyAM/Y2yrsLjYHGa85eZ1l+jM3S5UIA==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798915493;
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
	bh=GXiYt0xLfqqKO1r1iK8WObbjNvxKq22o0HEoi9BvfY8=;
	b=xB5/7WC62DS3fM6m1IH3fyEWf8qtn4IJ5f4umCwBFlpuOnx/4QB2DJD9/7gekxJnc8xO
	 EqdFS6LwoczG3P/tLvCRJTCa40BLJoSPISQMrcevdg+U+vKlWx6+WMSz0b8gNcJ6VDv0W
	 LYQ/Zi99QuMxrbFba1TSBNqtb2zkO/ptV5I0/MPNvoObjapkL6spTH77dlK06/rdI24P6
	 II9ZvHhxkcU/Gyd0IMmo+ewoXlEeHytxkCxLyQochmO02kvI/0J2PEziNGeNuk/7MzYLO
	 Y+jttGO3y9ryTESjnFRDOua9ftWd9NY16YLIBYE5a+Aj6ZV+VAjDBgz0Sf5V4INytRQ==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=ZxLvao7F;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=ZxLvao7F;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.162.127
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11023127.outbound.protection.outlook.com [40.107.162.127])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5482606A31F;
	Sat,  2 Jan 2027 18:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5482606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=ZxLvao7F;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=ZxLvao7F
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=zIegUl8eXeu34rtepG64dttDCSqxbGdlvR3/y1rShw0zEjqmMgpN1xTD/RHeFyZfA+b9OS7khxs1XKUfLQ4TI1toUZ7b4My3alYWJbp4i1jWd/hu7b6J3Sv7+iNzjARTu0JfX0W9eHrUK//LeRxEfT1fnvk/Ph7AiFW+Ud/MfURp9T/W2qH3cFomdNmqF/tD4xYTpJkL9w+fkOKPQzwMpr0h2bgSARkKb0PDRxmAQktqEXp52OaHlEVXEMHmw/OiRAL2D6899BiyWStsAm2Mqm3loIS+ZTOreksjnZrLQrEbe5cpQ0KaBUq86SF7MVtXqx2HNnhpTjFrKqapJhCK+w==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GXiYt0xLfqqKO1r1iK8WObbjNvxKq22o0HEoi9BvfY8=;
 b=wFw7AIdj0KFco1wpCRu7msl5tznPIq/5vy7Wpdn2A8iGF9vFIONszM2z60CGRMODZqs/DbcKMUbIk8mU2yfYORZgoL+NKag0zWzDlZNcRtQxpCRo6RLjf5uaX7wo4/mho5eX+Or4OoCzeolez3/s1tMsfoOeSiLRMx0EHhIfw6yECEGZOHn4VhnGcrNMZAY5jIT4EEa/zSwSgfrtCbpDgthnU2zAIfB6lF6NzVgIWxsYz/Qhx5DfkkpOzZwePlZyh4dVY0AvIpNhDcax6U1qXp+rdH+lrmcvTbAUK4FnqlM/ZrGnGfdasntQHq2l+ZKe7kGNq+IaIhUBASOuLfoMRQ==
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
 bh=GXiYt0xLfqqKO1r1iK8WObbjNvxKq22o0HEoi9BvfY8=;
 b=ZxLvao7FI569os4U1E9/rQ5MrdVUMZm43HAPp8ElQ+3Kx/3p5PZ9A+Bywl3S351J5xPdnIOtuKaQqbi5xiyIK/j3Jly9WLoJZJFyrrzWQMvoowpAAVK2vKyhUfr16JDjLJp6JMNbUboqIEmP+Lu6NSOQq+xHYg8Kr/A9Gdw2rOusV/5d7YnfC4x/5Ue5hcuP+2wJq1ilW9RRJZktWtHt+z9D2rmYYxM8FvKJj6D/5hhVtIIOK+l3kSqkt+PrS0jDoWqTitLuLZnzV4uezXGio4UJOw83w3VICi6zKDvRJsuiP1xEP0vgKLU7g6/om5JDC3xMtnWkFStEsJa4vWcpQw==
Received: from DU2PR04CA0306.eurprd04.prod.outlook.com (2603:10a6:10:2b5::11)
 by CPH1PF95694F931.eurprd04.prod.outlook.com (2603:10a6:388::3ce) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.12; Sat, 2 Jan
 2027 18:44:47 +0000
Received: from DU2PEPF00028D0C.eurprd03.prod.outlook.com
 (2603:10a6:10:2b5:cafe::26) by DU2PR04CA0306.outlook.office365.com
 (2603:10a6:10:2b5::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.12 via Frontend Transport; Sat, 2
 Jan 2027 18:44:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 DU2PEPF00028D0C.mail.protection.outlook.com (10.167.242.20) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9
 via Frontend Transport; Sat, 2 Jan 2027 18:44:46 +0000
Received: from emails-6569361-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-178.eu-west-1.compute.internal [10.20.5.178])
	by mta-outgoing-dlp-662-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 2A5367F0F2;
	Sat,  2 Jan 2027 18:44:46 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798915486;
 b=hj5DGzaK7xGwuu8NhcNqK1YMmTz9EEsUhMoYxH5v9x/edftre6PUMBwUhcUWuZxjRSO81
 L+tNVp9tCmqm/axOJwINUbLMJ1WTEHorTUDn+dKdw+vdKWrQzNrRElIJufRzEsKoGF1l58A
 zIVrYgENsdwm57u14buhhQRc28tymPg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798915486; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=GXiYt0xLfqqKO1r1iK8WObbjNvxKq22o0HEoi9BvfY8=;
 b=JUBqwLK2Yu2svnLghwffqImACOW0o6SZx6qN1ub0VnNIXTBEEWStO5J1zIKwXoU4re1L8
 56BV5ni1C61eigthrdr+IVbSYilumUG3G/eb04521QubhOicOplF3IU69+iLONeyoY8alzE
 hgGDTRt0PtxvBFCY9vmHC5nF+9G/RZU=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GXiYt0xLfqqKO1r1iK8WObbjNvxKq22o0HEoi9BvfY8=;
 b=ZxLvao7FI569os4U1E9/rQ5MrdVUMZm43HAPp8ElQ+3Kx/3p5PZ9A+Bywl3S351J5xPdnIOtuKaQqbi5xiyIK/j3Jly9WLoJZJFyrrzWQMvoowpAAVK2vKyhUfr16JDjLJp6JMNbUboqIEmP+Lu6NSOQq+xHYg8Kr/A9Gdw2rOusV/5d7YnfC4x/5Ue5hcuP+2wJq1ilW9RRJZktWtHt+z9D2rmYYxM8FvKJj6D/5hhVtIIOK+l3kSqkt+PrS0jDoWqTitLuLZnzV4uezXGio4UJOw83w3VICi6zKDvRJsuiP1xEP0vgKLU7g6/om5JDC3xMtnWkFStEsJa4vWcpQw==
Received: from MMZPR04MB828152.eurprd04.prod.outlook.com
 (2603:10a6:190:4f::12) by VI0PR04MB12349.eurprd04.prod.outlook.com with HTTP
 via P2P; Sat, 2 Jan 2027 18:44:35 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::9556:27b5:4637:2d74]) by MMZPR04MB828152.eurprd04.prod.outlook.com
 ([fe80::9556:27b5:4637:2d74%6]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 18:44:35 +0000
From: Josua Mayer <josua@solid-run.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Russell King <linux@armlinux.org.uk>, Ioana Radulescu
	<ruxandra.radulescu@nxp.com>, Robert-Ionut Alexa
	<robert-ionut.alexa@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, Andrew Lunn
	<andrew@lunn.ch>, Razvan Stefanescu <razvan.stefanescu@nxp.com>, Bogdan
 Hamciuc <bogdan.hamciuc@nxp.com>, Vladimir Oltean <vladimir.oltean@nxp.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net v3 04/11] dpaa2-eth: Stop the MAC before disconnecting
 it at runtime
Thread-Topic: [PATCH net v3 04/11] dpaa2-eth: Stop the MAC before
 disconnecting it at runtime
Thread-Index: AQHdmGhfKkIlyI7ue0ajC7mxIYq5trd6oYYA
Date: Sat, 2 Jan 2027 18:43:34 +0000
Message-ID: <6f166728-879c-48b9-b71b-b3d2e5dd6b52@solid-run.com>
References: <20261230-dpaa2-crashes-v3-0-fca80faac3cb@solid-run.com>
 <20261230-dpaa2-crashes-v3-4-fca80faac3cb@solid-run.com>
In-Reply-To: <20261230-dpaa2-crashes-v3-4-fca80faac3cb@solid-run.com>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=solid-run.com;
x-ms-traffictypediagnostic:
	MMZPR04MB828152:EE_|VI0PR04MB12349:EE_|DU2PEPF00028D0C:EE_|CPH1PF95694F931:EE_
client-request-id: 32621416-f18e-4d0b-b332-71cbf78d3544
request-id: babbe503-acfd-41fa-4d80-08df6900724a
X-MS-Office365-Filtering-Correlation-Id: beeba2b6-853a-46ff-b7f4-08df69007926
x-cloud-sec-av-info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|7416014|261223233116899003|22082099003|18002099003|921020|10067099003|261026121527099003|261021123027099003|38070700021|261021121427099003|261022075727099003|261026140227099003|261009223027099003|261022105027099003|261102123227099003|261028144727099003|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 lUnCctCkpQ0sBE/hMyYHSR1RtNjo8pvvpBhBp6Uwf9NPNqSBi6kP0Fdk3IP6KfsF/MwheMBZMvbFyp+F9+td9eBn+LcAqfoq3plaOaxyPzD9jF6xLuT9YI3ZVQi43lLUlpRcz7CuJFvEkSXNamnV59YdiudhAKWI/MQ9HizZzlwMgD0ObHLzSquZIJKsLnDSL43pfBK31WLbMWkgBgtGpXFhY2dqXVhXumg1I5W9dDoLPlsU8ySs4MzUHzvZdhnYzfX3u8tRyHKWBAj4cmsqHi8M4mNVBMl5DJ/q1FVZRMRvoFKScamFP9jtZ9LpUIAMInFEaMJRRC8SgtUqZHWtUJ2j0dhnoFYicS38KV9slYxdq1VHp2p41R8khmuLh3pPfQRiU7x1pzygNR+Cms2AHwra9TqqXAck135qWZSLwG2DcsyTWoPKN/OBxNvBvncLyU60H6MKFC0PMULMzkF22qkQFgpYtdS5x895gd9j9gjzeKJnQ8HqzvM/lVYSyCI0siy+4U2Aq+w0jqzeTS3bdFfPsnkJAlDOgNSEHHxV0blQptTB4ZjspvvDS2YoVztcVsOfACu8r+q4s7yRz6TOEjCwzauWCrvrmcrUpUjbR8lnVjDSOkbKd/wRlCmENad4g9QllJPAIr7HAvUpoy/b6/nlSutQF+l4Vvkzb6N7Df0F4qEB1rdKZ8R3K1Q9yGr6
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(7416014)(261223233116899003)(22082099003)(18002099003)(921020)(10067099003)(261026121527099003)(261021123027099003)(38070700021)(261021121427099003)(261022075727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261102123227099003)(261028144727099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
Content-Type: text/plain; charset="utf-8"
Content-ID: <6B2989E5C07B364AB8DE93AE97A64331@eurprd04.prod.outlook.com>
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
 BQnkMBrbglm/SNPkVqj3B2z3tvBJej4AHhtkGzK4/tT/NZc+eqWwfW1MC5StixveiYZE51iYlUbD+yAf9u4zILiHUQDLmjgxRNSBFVQo04QBLMLWVeFyIAWv/YGRv6pVUT+O9oH+Cmo/dXxxlH+k5hxL4n3fNl8SE++O0mYpv5fCOisRMBinPTGz57UmBP0QqWi8BWSqfZi6GR09XgDQItZ65FOfEZ6seatRsysB8X2UyQjHsgOnbR1xlc3QgQ7xNKYGt6no302/BUVSndJ5tDbu3a/ioytYkXFBBgbpyG2VbmRsQjo+6ZtB4zZwu9sgwsOjkBIt2mu8a6xjFl/0/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12349
X-CLOUD-SEC-AV-UUID: b9bf23a6471b4a428de3ce18597cedcc:solidrun,office365_emails,sent,inline:185d0cd997f705abab05bb0d1f518e2f
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CyJXhhzVyYoQHfTvfgK3NKNdVjff/euKs2senUu80qy2riAtUVg0GNqAGvT00w7FGhEq2FpwQNKGZU5MzWKVb6cboee3cEG1Tus1IekPMriZ3vRhDHDVZwPWYacwEv9jyvNMDaUB7T7rwm7Z5sFFSckBDqI2veH/LppY1lCj0OeRQ0dmEEo61PRrn26XJkbNZ+s3ZBW1+YWyIq7+7+fhKIY2G461VCYGVLzljZyEUF+CRdA+7pz8DiiIKNXx9R/5xTbUQUlV/WnAUbMUdfwDSsHO0dumToIzEWfLIEHWVwplUhHisYl4IGLGVAJtikzarJtdT8kV6Sbp2en5OqbDcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GXiYt0xLfqqKO1r1iK8WObbjNvxKq22o0HEoi9BvfY8=;
 b=gdnyc9wIkIDuk6/KXPWe9iTXZsIIJ1OOTFXOr2WyVjYsOdaVHpSIoPYmiQ+euUHPCOMW/noukmagyCj+CXUPicD8Q5CFSkQjsanYDGF+olSZ4QgkWa6ZPEC16cNjklnPKWwYP0kfYgpCrQROZLBudZPxupswJf8hTQicgiGKP+0r4Q5/uvq42dx9bTdB8ONeTjqmjJczJ77+iEXnzpYgYxvQAfyiQuoiNESTRBg7ADDpP5YnYbxQqeQAx5U5OL0oNyBSgxqVlsZOxCRvuPlXPSTX0ZgjtWw5Rif5PmZD660qpraLPzbqa7SB/2fjsBusCdP8kZS5Cc3KG4Ft81WdlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DU2PEPF00028D0C.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	babbe503-acfd-41fa-4d80-08df6900724a
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|14060799003|261223233116899003|82310400026|23010399003|7416014|35042699022|1800799024|376014|56012099006|4143699003|921020|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	F4G3WUIMO9j6Z7W4kaGNr250DmSJBsxpTOaKXalXSp+S9NyRXVVYfjMJtZWXcDstpO5iaNXJDf7idXzWM4IDUiWyfH1tjsLT3U//d4jfbsNeSoh6pybUhLnxFBwLG/7Q/m+Gt3+gb/25R3AylS+tW3r5HZI8IT+ySrJeyqvnLOSOJuAudIiDP+Eqjl0UT6k9dcy5IzomLaXo9YdHmtkPhuKA4mJ/FgG7U2OtaiNI/vubvRKnDNkPnr+rmIn+RUTyNv8Zz1K5gOtraSZFX5bDgkg60mgLWMolB49RsJh0umKa9TsG+we83n5RNQDkV6etr7Hb/YtNIfHfeYuv4EtHjeONjwQRgXbjN6cx2SPixab9ujbwBwdRJZWYqGj03aHDiNJNGeRIXKFGOxkQJxYLHM+XA4FqbN/9EUkAnbQKbE2koyEk6YSolel0QXzmoU72aMrZ1Gq9n+hHUoKaUCRoPaA4gOCGaRBF8vO9XkHCVgVjWRJZQaYbTVJtXO+j77flrLCCMnLTCNK/3bYvA1ZiCmGj+lq7JAxqI5zIGmLlktXb5AERfEwp4Fw7+kpiaDVYrb6DfwF078IssK+qD4kknbUR3/LP/rHIMlcQAJ3iLHCbBbO5X7pvcoz9b7JclG907HFqg0UBkfqmV/EkXJH2+k5Edrw2TedzookjSBnHk38nhCN+USln465Ky9huA3W7
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(36860700016)(14060799003)(261223233116899003)(82310400026)(23010399003)(7416014)(35042699022)(1800799024)(376014)(56012099006)(4143699003)(921020)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ALWSpXJ3cHaKnvXOdUZfRztlfK9h8XMzRj0VFrsROBX61ocR0vTrsp16/DvEXJHXmQw40gVmOWo8Xg5u1vYltjWsb9sNzZAosuOulAexngiqnl0X3ufm2K1i9WttpM+Rank59LnK95SOvvHWMcJNWH4eXjMNzyKIkBGhq71qHalpMsVN+VIIkAaZu7rZSkG/ldQnNT+0k1W2Oh3OE7FiOhnjDMisYILaRkRyo9qldqJ268xVnrtjrp3ANBv/8NWXREpIGqhzffAzEih6+3+UYTd6CCGIzXeQaRGVV+guMA+KT2P+1f24A6KDdlgf2CHsyPPogxOTduBW2nOBJ5OOVPda+dpwvbnW6RlWd23/siL1SkUDUenVmZGndJUfh58aeP2GVQ4T/4wq3ch8LPm/E+4lz/VhmJHOg9+oC1/e/upxg8AxnCS0HYYLpfy47LId
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 18:44:46.2970
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: beeba2b6-853a-46ff-b7f4-08df69007926
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D0C.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPH1PF95694F931

QW0gMzAuMTIuMjYgdW0gMTU6MTYgc2NocmllYiBKb3N1YSBNYXllcjoNCj4gVGhlICJlbmRwb2lu
dCBjaGFuZ2VkIiBJUlEgaGFuZGxlciBjb25uZWN0cyBhbmQgZGlzY29ubmVjdHMgdGhlIE1BQw0K
PiB3aXRob3V0IHJlZ2FyZCB0byB0aGUgc3RhdGUgb2YgdGhlIG5ldGRldi4gZHBhYTJfbWFjX3N0
YXJ0KCkgYW5kDQo+IGRwYWEyX21hY19zdG9wKCkgYXJlIG9ubHkgY2FsbGVkIGZyb20gdGhlIG9w
ZW4gYW5kIHN0b3AgY2FsbGJhY2tzLg0KPg0KPiBXaGVuIHRoZSBNQUMgaXMgZGlzY29ubmVjdGVk
IHdoaWxlIHRoZSBuZXRkZXYgaXMgdXAsIHBoeWxpbmtfZGVzdHJveSgpDQo+IGZyZWVzIGEgcGh5
bGluayB0aGF0IHdhcyBuZXZlciBzdG9wcGVkLCB3aXRoIGl0cyBsaW5rIHBvbGwgdGltZXIgc3Rp
bGwNCj4gYXJtZWQsIGFuZCB0aGUgU2VyRGVzIHBoeSBpcyBuZXZlciBwb3dlcmVkIG9mZi4gQSBN
QUMgY29ubmVjdGVkIHdoaWxlDQo+IHRoZSBuZXRkZXYgaXMgdXAgaXMgbmV2ZXIgc3RhcnRlZC4N
Cj4NCj4gU3RvcCB0aGUgTUFDIGJlZm9yZSBkaXNjb25uZWN0aW5nIGl0LCBhbmQgc3RhcnQgaXQg
YWZ0ZXIgY29ubmVjdGluZyBpdCwNCj4gaWYgdGhlIG5ldGRldiBpcyBydW5uaW5nLg0KPg0KPiBI
b2xkIHRoZSBSVE5MIGxvY2sgd2hpbGUgc2V0dGluZyBvciBjbGVhcmluZyBwcml2LT5tYWMgYW5k
IHN0YXJ0aW5nIG9yDQo+IHN0b3BwaW5nIHRoZSBNQUMuIFRoaXMgc2VyaWFsaXplcyBhZ2FpbnN0
IG5kb19vcGVuKCkgYW5kIG5kb19zdG9wKCksDQo+IHdoaWNoIHJ1biB1bmRlciBSVE5MLiBkcGFh
Ml9tYWNfc3RhcnQoKSBhbmQgZHBhYTJfbWFjX3N0b3AoKSBtdXN0IGFsc28NCj4gYmUgY2FsbGVk
IHVuZGVyIFJUTkwuDQo+DQo+IHBoeWxpbmsgb25seSBtYW5hZ2VzIHRoZSBjYXJyaWVyLCB3aGls
ZSB0aGUgVFggcXVldWVzIGFyZSBzdGFydGVkIGFuZA0KPiBzdG9wcGVkIGFsb25nIHdpdGggdGhl
IGxpbmsgc3RhdGUgcmVwb3J0ZWQgYnkgZmlybXdhcmUuIFJlc3RhcnQgdGhlIFRYDQo+IHF1ZXVl
cyBiZWZvcmUgc3RhcnRpbmcgdGhlIE1BQywgb24gY29ubmVjdCBhbmQgaW4gdGhlIG9wZW4gY2Fs
bGJhY2ssIGFzDQo+IHRoZXkgbWF5IGhhdmUgYmVlbiBzdG9wcGVkIHdoaWxlIHRoZSBsaW5rIHN0
YXRlIHdhcyBub3QgbWFuYWdlZCBieQ0KPiBwaHlsaW5rLiBXaXRob3V0IHRoaXMgYSBuZXRkZXYg
dGhhdCB3YXMgdXAgd2l0aG91dCBhIE1BQyBoYXMgY2Fycmllcg0KPiBidXQgZG9lcyBub3QgdHJh
bnNtaXQgb25jZSBhIE1BQyBpcyBjb25uZWN0ZWQuDQo+DQo+IGRwYWEyX21hY19zdG9wKCkgdHVy
bmVkIHRoZSBjYXJyaWVyIG9mZiwgc3RvcCBUWCBxdWV1ZXMgYW5kIGNsZWFyIHRoZQ0KPiBjYWNo
ZWQgbGluayBzdGF0ZSwgc28gdGhhdCB0aGUgbmV4dCBsaW5rIHVwIHJlcG9ydGVkIGJ5IGZpcm13
YXJlIGlzIG5vdA0KPiBpZ25vcmVkLiBUaGVuIHJlYWQgdGhlIGxpbmsgc3RhdGUgZnJvbSBmaXJt
d2FyZSwgc28gdGhhdCB0aGUgY2Fycmllcg0KPiBkb2VzIG5vdCBkZXBlbmQgb24gYSBsYXRlciBs
aW5rIGV2ZW50Lg0KPg0KPiBGaXhlczogNzE5NDc5MjMwODkzICgiZHBhYTItZXRoOiBhZGQgTUFD
L1BIWSBzdXBwb3J0IHRocm91Z2ggcGh5bGluayIpDQo+IFNpZ25lZC1vZmYtYnk6IEpvc3VhIE1h
eWVyIDxqb3N1YUBzb2xpZC1ydW4uY29tPg0KDQpTYXNoaWtvIHJlcG9ydGVkIHR3byByYWNlcyBp
biB0aGlzIHBhdGNoIFsxXToNCg0KLSBUaGUgY2FjaGVkIGxpbmsgc3RhdGUgaXMgbm90IGNsZWFy
ZWQgd2hlbiB0aGUgbmV0ZGV2IGlzIHN0b3BwZWQNCiDCoCB3aGlsZSB0aGUgZGlzY29ubmVjdCB3
YWl0cyBmb3IgUlROTC4gVGhlIG5leHQgbGluayB1cCByZXBvcnRlZCBieQ0KIMKgIGZpcm13YXJl
IGlzIHRoZW4gaWdub3JlZCBhbmQgdGhlIGNhcnJpZXIgc3RheXMgb2ZmLg0KLSBUaGUgSVJRIGhh
bmRsZXIgdXBkYXRlcyB0aGUgbGluayBzdGF0ZSBhZnRlciByZWxlYXNpbmcgUlROTCBhbmQgY2Fu
DQogwqAgdHVybiB0aGUgY2FycmllciBvbiB3aGlsZSBkcGFhMl9ldGhfc3RvcCgpIHJ1bnMuDQoN
CkkgcmVwcm9kdWNlZCBib3RoIG9uIExYMjE2MEEgd2l0aCBkZWxheXMgYWRkZWQgYXQgdGhlIHJh
Y2UgcG9pbnRzLg0KSSB3aWxsIGZpeCB0aGVtIGluIHY0LCBpbmNsdWRpbmcgdGhlIHNhbWUgcGF0
dGVybiBpbiBkcGFhMi1zd2l0Y2guDQoNClsxXSANCmh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRj
aHNldC8yMDI2MTIzMC1kcGFhMi1jcmFzaGVzLXYzLTAtZmNhODBmYWFjM2NiJTQwc29saWQtcnVu
LmNvbQ0KDQpwdy1ib3Q6IGNyDQo=
