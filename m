Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.136
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044128;
	b=h3DxoK3BKKK8CfGrfAD3HsEptrGv7gfW/y/kUHAsPRts9MNdU8bs0/zkwpgPoD9Oe9rP
	 j4oHe3NtrkdwourEotPO8zkaFc8K0gcw+yW7ic7LtcPKOD2QPsRaUsJI/dq111qyMpcfc
	 9qOn9Qsvbt4SD6lDKOcV3sKGXA1g35/iSjNRC30lhUL9e8rVTci1u83tIdAbq0dqrlt3L
	 +DGevjY8Nup9/+wVOC5kg1N1OQwE1y+ds2wN15uE0v8DhhvVrLibGB5+1QjuN8eCVV4//
	 QM2L+V3RouDgFrTourkPSkQjUoKlxMJ7/szyCjqn3MbMJHjbV0rrO9N3xWCX16E9JkA==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044128;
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
	bh=k9Iss/LP1rf97dHanIClJrxCGr/qgHnOT/63B53wEFY=;
	b=FFWkNtGTcQAT/nmo7ZSZg2M4fzh7CAZXgQ12MzN8sGqLYWJ4ncBTWT0K1HzCMHTTAshW
	 a8WR3kViBtbIkqKAf6B595eV047VhMY8XzasLQlXRJ6fYph55J7NlSkTbB7EA3u9aZKLK
	 gmgQEr7bZ/KBmTVeRAqCBbPoxIvxcc7JiZblRBAAqviIAtslwEVHEb1Skr+oeihG8aJUg
	 +UMvXhJKARMg1JIXM6VgQgNrqPcLYCJ+tgy9XTZYLJLl5TpT+JBusrBWjk4Kjw/DSdP7+
	 nweXmP6cQJK5UPz24O17GNXKRZbbvMGxPtGZLnMwPQwRlaE+PlcMnojG4fy51iggzng==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=wbfqrfes;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=wbfqrfes;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.136
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11021136.outbound.protection.outlook.com [40.107.130.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59134606A685
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59134606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=wbfqrfes;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=wbfqrfes
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=d/yNRfCGD/rGyfR4O368baghnfWBb0frNRdPAcP6I+Pbc0V6xnWtTS7t9FMvXWD6PNC+6Qqm/alHwdmOLyLnNKm/RQEG+VVRBGpVlawrfAWcenpPpr0ktWGRQTN8LjX8n7wLQ3Dlu9qebHmqayTfC43LQL+vWZrrygQBvTbgR+rIiXUuWB37z/ewKCjLF6qg5aiHw5yEiZjxEXXUx4MQ4EB7mMl6+mdgpQFna3J2uv/LVdbe0CBRM4lllDVQW/gfWHaJ/RmkGuH1FCGdCKl3q5pv/FIc7vauQHw1eg81GbgW2KCxgS3YagU55eRVIH+v/UYaAvmJPKkaIVzdcRi8PQ==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k9Iss/LP1rf97dHanIClJrxCGr/qgHnOT/63B53wEFY=;
 b=kiKqwVXM/P13zK5rvQSgqtHhVJ6v5iqrRa+aSKHOmowz6EZxgACcovWjNPFL9PA7CezPp4LZ0DRED7p50hTyZfGueiUoqsvEybUC2PTzZdytDsjXQvmaUkLraRzm/yoIcHOmohG5CSV4jGMTxI8mwlzVuc7m9iTgydQ6UkGeA6oMWvDy5b+4zDRMIVX7t1TFS5mvaByGKPNxLRgOxmipo7vqbW3fdRb72EmHZXwb0m3MRy7x3kS0sgC5AKiae7IYKbLzUcPTivY6O7Z/bP+RhhQ3tMJtAL0fJzIsuusLEhlBok9EzWNsdmDwqHaGCzjyNgYtvPd0G6Cmx8KYFUSSXQ==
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
 bh=k9Iss/LP1rf97dHanIClJrxCGr/qgHnOT/63B53wEFY=;
 b=wbfqrfesrjYmKij8P+zQU5SnzRcTtNDpk5XataS4YhKXVXi6Du+F7mk+H/MnXvGrlxX3Ni1pAkEQattnSFzMXbR5cPBQNVgUVBKgyl8yRCXWifk7CImZe3tV4N1TujznFds71/7FUMuvCgOENCBW2xiF7HOBn/U+iK1LTzeoBMBh7Gd/VBsgH5GaMLv+SQl9GtxbTBRrN8KzZJpopkFo4p20qx22yJWjPhsQUqYavuvmqiexXkoj9X2Pt4ddPT82Uzx2SgkCUTGLPj9mFhl0iwWNZhFznJbJf6yXBLiIampHhz/rxKfm5ap86YXfSk+vBLcKzOtTdPzFEO/DH4r6Bg==
Received: from DUZPR01CA0090.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:46a::8) by AM8PR04MB7426.eurprd04.prod.outlook.com
 (2603:10a6:20b:1d7::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 16:42:03 +0000
Received: from DU2PEPF00028CFE.eurprd03.prod.outlook.com
 (2603:10a6:10:46a:cafe::99) by DUZPR01CA0090.outlook.office365.com
 (2603:10a6:10:46a::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 16:42:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 DU2PEPF00028CFE.mail.protection.outlook.com (10.167.242.182) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Wed, 23 Dec 2026 16:42:02 +0000
Received: from emails-8749469-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-197.eu-west-1.compute.internal [10.20.6.197])
	by mta-outgoing-dlp-594-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 3C11F806BD;
	Wed, 23 Dec 2026 16:42:02 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798044122;
 b=qUKz/bK5j1+9v5Kg8P8XljGkNDcMi7iwWHPCp1YvIBF8ja15DSbQbQsbPc5NefdIRNrwr
 O3Oogub051FYPeIQqbbNeJ3XnUnIZewFgoo99r+9fi7ZOux2Kr333Q7Q4rJuoKfEZY4OSru
 8VxX8rKUzJIw7WuCRYHje2FEzuF/WM0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798044122; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=k9Iss/LP1rf97dHanIClJrxCGr/qgHnOT/63B53wEFY=;
 b=V1Yv2W1M3oXmDlPSFKJQwuphf0xkNIptWqVxVNv4LUlS9bT3bsw6BHz+15zb5kME2ovTg
 /WN6gz4u3HOKh9U5S5EEHVzdEdh5ea7XGN9nNzKg8jYPgCCP2tEiPFihD/saehZS9lDyQaR
 f9gL4IvLlQktoc2s8cug/tGcYUQNpkk=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k9Iss/LP1rf97dHanIClJrxCGr/qgHnOT/63B53wEFY=;
 b=wbfqrfesrjYmKij8P+zQU5SnzRcTtNDpk5XataS4YhKXVXi6Du+F7mk+H/MnXvGrlxX3Ni1pAkEQattnSFzMXbR5cPBQNVgUVBKgyl8yRCXWifk7CImZe3tV4N1TujznFds71/7FUMuvCgOENCBW2xiF7HOBn/U+iK1LTzeoBMBh7Gd/VBsgH5GaMLv+SQl9GtxbTBRrN8KzZJpopkFo4p20qx22yJWjPhsQUqYavuvmqiexXkoj9X2Pt4ddPT82Uzx2SgkCUTGLPj9mFhl0iwWNZhFznJbJf6yXBLiIampHhz/rxKfm5ap86YXfSk+vBLcKzOtTdPzFEO/DH4r6Bg==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by PAXPR04MB8457.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 16:41:49 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 16:41:49 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 23 Dec 2026 17:41:51 +0100
Subject: [PATCH net v2 11/12] dpaa2-eth: Disconnect the MAC before
 unregistering the netdev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-dpaa2-crashes-v2-11-cd1db8dbac5e@solid-run.com>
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
	MMZPR04MB400504:EE_|PAXPR04MB8457:EE_|DU2PEPF00028CFE:EE_|AM8PR04MB7426:EE_
client-request-id: 76567d09-1fd4-4985-91bc-2bc19064f132
request-id: a7098d5b-2e63-4376-94e1-08df6113a3ce
X-MS-Office365-Filtering-Correlation-Id: 8f5ce59f-6516-4cbc-4f3e-08df6113abc3
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|7416014|376014|10070799003|18002099003|22082099003|261026121527099003|10067099003|261009223027099003|261021123027099003|261102123227099003|261021121427099003|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info-Original:
 s7rXQZEloX4084BmrWleV69f4b8jd9U0/KZR7qU5HO9w610BpJG7MKGa/1yERJTOEqOHW8rro8yv5DtHzb3z28gB+gYr2nVRglcC10oDoNn+3drTkLMRC91K8uJvvpca1NCbs0LdyoHoY5JGDzkUjfu86O1GK2tQ7cJkT65Kl3CrRRWh5iutDDu+VdaTvkia9sieeN32lkQJ11MnSm24kbl3n7t/N9S5VRnNHEX7xdJZtmW4vQSff3p5hpo4rWOChVhi5j1viYx4SYT9PPKtDCmuKAf+sLXM8/lyH8fJ96sEeA1od89M1dPOSnMiFrxhduMyP62cDBJP7cPW4064If5UOShgpNHbXgNtx5dE/na5T3uBWrqnNpbJ8eNnD6pZ4JKotQ1zs5taFua4Otqoxg3gfdxop2k+JmK8T7XSG0dBcL1lzj9+VjxOAleIX0oAx36u1TOkRtrbFIxuznF9d6dTuIY0/F36N9LGAZqMcAp+Y1FMokoWNz393eq5iMFy4IswAjmYnOVtqiyNdKcKpwUsVnyXECGTIl9sfcVIMNmv4R3HsAI15qaQ0MGYWWrxsrlpDEaYK/56s0MGVCdDkREvNTtsUvNW3kxweslUy9qLpbYoOfbZxDh1zaWbquRwFrI7uaRIXNnd7O60jZe69sUmX7eOwEiRylr3H5yj6OY=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(7416014)(376014)(10070799003)(18002099003)(22082099003)(261026121527099003)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261021121427099003)(56012099006)(6133799003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 cveDo0ISi728cxgszOKX0F6iJDq4MPU/EA8Y53vfffVkxCH5swBs8ZdTKgt4B0B9ioS4Hb1WDDAYfg/fJ8tvF5PgroTBwGBDXBppwMZKGccG0h3RYR3HDbGSIyhCT20cumxJ4vZj2y9v2eXsXvkwJAZjhktMeTUKBL3KPXTtI7nbqu+qnKX3lhHSo3698vsoAl+3jUt7TZXztF3jhJTC1A4UOj/O90Tut7jStsX3+vUPVUWtSPXmfs2JI5RXG/ZO/klIT53XcbSEjKILs2u0lhfk18jb031421ndbW5ZIOVzT+8kGXJdyERbl64mIDT/pK686ExaWU9cHeb8n95N/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8457
X-CLOUD-SEC-AV-UUID: cfd5bf1ee088481cb803d01c5eb9a7c1:solidrun,office365_emails,sent,inline:59c1a250efdf79ad31da26debe23b10e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KQCoVFaKN8CCTy/jhSs+FWUJMloGmiWO+zkbZg2k+2EAMdDBjoQDp+Vdloq1N+jQBaOsYlgbeE+f6j3VCd5v11FFEZMzLdSu8wTaqhkBM4FsmIuh0RqFG//1pz46qOiMC5JOLhKmPOfFnweunBTJ/JtVNHZBjg64TVr1TQqKI52uXomFdfJMb9Td3Z/JCChKVDxnaDA8N1cSrKecxNOAkM2hfTG4hf2p4OzRmtLcIGbFqnPiUvRE5jAgYwxQW7Ny++XXTq5/eRDosA9XN2Yvh5b6951nBq+5L/NvhNAD6XazBQ/mN/YrSzMSlAldIIGLA1GUydlNWjTLqes/Kakl+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k9Iss/LP1rf97dHanIClJrxCGr/qgHnOT/63B53wEFY=;
 b=KLmR9KMWIo43tb0cS0vEby5eKx68qIRFxe6hkD2XD9orTKipdPaHBPeQccPRZ4OFbAlpRur9sbfVGcaRlorhMH7rTov208xacm7YDR+R2mff44Mf82w2a3JfUH4qD1iJcTk7388LTbjD3hG+AqFK4AiiGy08hEPMqb6nSjvQfXjf7IWiUvJL3HcLpFAFU6UOT+k9n7UEo4fMnvuqo7mln0CyicwXyq6pi8GAc4g0CYoK2wJILVdOzwqF4ZZoh9DeCb5h2S2NkjBlxiOlN516yoWzkByJYAKLPM111H633/kuNi/P8jpOp8Ah20/rbmOjqCX3wDMCYhLSPKyt0KKP+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DU2PEPF00028CFE.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	a7098d5b-2e63-4376-94e1-08df6113a3ce
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|82310400026|14060799003|376014|7416014|35042699022|23010399003|6133799003|10067099003|18002099003|22082099003|261009223027099003|261026121527099003|261021123027099003|261021121427099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	vq5PXQt+ou+x7S+0QWH02eoZj9B6Wk4EcTW3S/aK7x/Ii88EKRi9JdA08P870wJe9SRrT39COB6q/eMuGgFZ+aIHve3AuekFugJ7dT9lsHdEsw7UJQZiZsOJ1IS6LtFUbbiWfjb6Tfm3i9VvexeJ4ru9NxY3ZBoFo9WFaNshSvLjaUuFnvnsAofbuJT130BPwkVEkcYVaae7rjxnN/R4Q2idxYoDsOmjdLXd+33B1UuMMTkT0dkN7nVgl9sETWR0bq9m1LiK4eZ8tR5PohULaWoW7Ce6S3kMoLt5z3Zx0e2TqjDKgjdnpGM1tYi8lCI/4RW8F2SE2lBURV5fu8GjDlpGxYgiQD1o6uktJf/QGdGPmtPis+35qMcJ3I4h0dMLnuVshh7Xgl06sVFciEwro0mca8S9kcd+QvfBd4awEz4VxNMJjXTxJGLWe2sJMs9bYQigHvbx/+uWrmvUwuO3F2C7P+z1J5uFVAkr+qQNPGykGUee81kx8qqmtBLQL1Yo5oyGOcq8fs+hv64gkFwHez6WEo9FcAogqcOj8zr51xfpejgFmXUuc6FaLnLvWtjAXTqIu+q4EXhE4zcBk+eU0qr35u1aiu24NJCOK1LWkdPeQ6FFy8z+gu7bMeNAlTtmPOpbTB4B1rx8SzU0iqXOf1zX0cWpNoR5p2RVbKjYgIqQf42ux13+4A4PCAD0KT0kpE+1KRTTxSciQci7CiixPg==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(14060799003)(376014)(7416014)(35042699022)(23010399003)(6133799003)(10067099003)(18002099003)(22082099003)(261009223027099003)(261026121527099003)(261021123027099003)(261021121427099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JH9NQV9jSKDF6u8aEMffiVT1LicNKFQr6k6qre+eSUw3oAorrUId2iwqF+z8CZp5SOKl06CVY5Of8CcUZ7BzKPgyK0HH4tdhKL7JDKl7ejnYk2ZjRodHvgbcKML6TEqNpkzQ6yGZWXjNH6D2qWNo0O0aSJEML8SkMthULAG6YeXmqlMXHR7thjMp1dxsgVxcY/EvgeuAt4K42e8jOisx++fWe6IPAaEcUKv31cN/PfpKF4JKCW4n4fagiFwGcWpiylJx3d8SRBQ28hl71KGuVCP55rbRgFqeYBeHB2vLIMB3fa+rMOTqxLGBgKlYs2XnoIxY9Dfyz+JG/mqPG9A9pht7otCXB+AGT9ATqmYQZMbtwuNE5lqwyvpGqqAZ2vjh38hqtA3gJ9t9OZau++VeGPas31S3SLi5nfaIUmtQWpim+3oyu8nNfVvqJEYZMwMF
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:42:02.3452
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f5ce59f-6516-4cbc-4f3e-08df6113abc3
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028CFE.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7426

Commit 9ccc6e0c8959 ("dpaa2-eth: unregister the netdev before
disconnecting from the PHY") made the remove path unregister the netdev
first, so that the stop callback stops phylink before it is destroyed.

This is no longer needed, as dpaa2_eth_disconnect_mac() now stops a
running MAC itself.

This order also causes a warning on remove. phylib creates the "phydev"
and "attached_dev" sysfs links when a PHY is attached to a registered
netdev, and removes them on detach. A MAC connected by the "endpoint
changed" IRQ handler has these links. On remove the PHY is detached
after unregister_netdev() removed the sysfs directory of the netdev,
which triggers a warning:

  kernfs: can not remove 'phydev', no directory

Return to the original order: disconnect the MAC, then unregister the
netdev.

Fixes: 9ccc6e0c8959 ("dpaa2-eth: unregister the netdev before disconnecting from the PHY")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index 5da0137b7d4a5..fea5c81fda241 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -5124,18 +5124,18 @@ static void dpaa2_eth_remove(struct fsl_mc_device *ls_dev)
 	dpaa2_dbg_remove(priv);
 #endif
 
-	unregister_netdev(net_dev);
-
-	dpaa2_eth_dl_port_del(priv);
-	dpaa2_eth_dl_traps_unregister(priv);
-	dpaa2_eth_dl_free(priv);
-
 	if (priv->do_link_poll)
 		kthread_stop(priv->poll_thread);
 	else
 		dpaa2_eth_teardown_irqs(ls_dev);
 
 	dpaa2_eth_disconnect_mac(priv);
+	unregister_netdev(net_dev);
+
+	dpaa2_eth_dl_port_del(priv);
+	dpaa2_eth_dl_traps_unregister(priv);
+	dpaa2_eth_dl_free(priv);
+
 	dpaa2_eth_free_rings(priv);
 	free_percpu(priv->fd);
 	free_percpu(priv->sgt_cache);

-- 
2.53.1

