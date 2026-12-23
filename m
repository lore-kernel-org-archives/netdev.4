Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.159.134
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044120;
	b=VSx1R4b6UWcx2xT7ENJCN8Fatbh5ihK0YJ6sKwJWw9Rx7MX7m/tuO+LcDgW8F0DFwpfm
	 0u2uGxB1LlOTftSM0/JxdOQrPCLndJVhAknXdm0wzCh/py1sfg9qzuapekl/LYc7eALnL
	 hFyLhF3BHHn0OkadBA3VvFXlgRNR+joZhlE49k/n2f9d5HAnu3sJ1bqj+MTPa2Fd2iBD0
	 fL1XaMVHn+FYOPCj8S9HRgBwzL/ZBGJyTL4SepTG5u7H/2+3pOJdXgVfG3iQVml7nVyXq
	 FSd4EW5nF83SxEStYt5hqQzGtV3Wr6os8++Jgc5XP8NhVL1pCSAIi8b3L8uXy9aXXUQ==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044120;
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
	bh=fxXRfi7S0wrPRZJWmi7ETAFmwCt67mVuAtQSPryFqks=;
	b=KZKQijmJp/70E0xcYLeQzYjpTta3+ZiPrTseu7uMuOo0Tekbiv6oNZhreoga0q6qiL91
	 YXLwiW4MY1dTVGCIwKwJ8Cx0OPtvcq3MvTBZaXBZGS1po49h8KAf80MH80hu6BNEJQva0
	 gL7VaQWWVoGUULPsJuLTJCeGTb5r48BbzTA/gAIEhJmf6VEXlMgSptg3xLZJVe4u+9Rvf
	 5OhR9x3rgOPjBH7BOm4pbEcHxynpDCLJf/PhyFybDP6RJ8khDQ9wzBt0NkZsQ69FzRx+p
	 C8uN/oKfcR2DbQnonWQNPEnJGznDMdFbBiRsHi//3rDRoNjEsvhBZ8vzJRUgXFDC54w==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=YusLc16k;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=YusLc16k;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.159.134
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023134.outbound.protection.outlook.com [40.107.159.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232D3606A33A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 232D3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=YusLc16k;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=YusLc16k
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=emvfPKRgmqE1l/wH5rlylbmmrfLaI0NHjavyX2yfSwZSjNBHpZH1st6WNOaLyIUG4d/NLR13GbqC7rtO/GhrCDsFkG476SzWTLBOVYvwFSaINlqkA2cOQKEQNq7uAFyp6/Wxxv7dLcBrjCszs5c5ViGcjtz6VBXyoepDdvKlalhP8XHj8rOtkMMpy5xrfSQLlE2uJoZPgUl1eRV7jy9KidHbcajY4dzSdHK9ye339y6x767sovd8Er0g7BucuFZRbS/zo8h51EBJ5e8XLvovuY5iwv/nhR1fbRGyLi+LsgukaCQQ5XUfKAShC+iNaOdIji4nd1nq0MOOX8ilCfeulw==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fxXRfi7S0wrPRZJWmi7ETAFmwCt67mVuAtQSPryFqks=;
 b=E8lAUU7y4na7Iy1VbkuA/4+g8l+1hpuhEHCuo5PoyL9/6gErXm7+dik61FyhCKroYiun92czOeIIhqr9+v8HjIYmDHOeC5gKZqA12K0qZO2y8joshjV/+5FZkmlIOrz/TaTK2D5LBoqxHi9eDYNKqsaac25TwSe/nfdhSl+Z/RPxLmaqAG3rZ8vYZw6d35o+JNjT2IeYPE0Ct88TcvjHyt+NHp0jbmuqxTGbty6qiSsU1WlVQ5M8Az2TsGCfxumAAMf+vMcUyUP77ldfvssxkgEAyo4gwrndbmbYzl802hs5yw5zYIrNo6tSMMNnmbEZUZZTn74zwGwOFxBrcXhxyg==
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
 bh=fxXRfi7S0wrPRZJWmi7ETAFmwCt67mVuAtQSPryFqks=;
 b=YusLc16kyAFecDfJnIEOlvBHiNRaaMSm5JDvgSAY9otIe2xxjw/1S/wlYJoVN/din88u8v7dkYFsflCS7fdGKu+Rhb8iZq12+sSyON/kcU6jH09/jZzfGa7fk/J7Al9eOPi7mBJIYOpFBU1VPJkPH/nVmF8KsIZYKXAvI+SxIG0yYKYvFzbbmfWliaO4+fxmeYhvOCtYbF6Rk3/eNI0+7J9au/WLf2vEPIbrX2gNpue+XQdffVMA38k8sMLdy6I4pZE3cZPItU4sHkfjXGmpptezcL68W7ioZtyI3wSe949ikkZrXTN54CMBzwsVCgMwGYFeWf3i3uCufzql6L0P4w==
Received: from DU2PR04CA0338.eurprd04.prod.outlook.com (2603:10a6:10:2b4::8)
 by GVXPR04MB10947.eurprd04.prod.outlook.com (2603:10a6:150:216::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 16:41:54 +0000
Received: from MA3PEPF00000403.eurprd04.prod.outlook.com
 (2603:10a6:10:2b4:cafe::a5) by DU2PR04CA0338.outlook.office365.com
 (2603:10a6:10:2b4::8) with Microsoft SMTP Server (version=TLS1_3,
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
 MA3PEPF00000403.mail.protection.outlook.com (10.167.241.148) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Wed, 23 Dec 2026 16:41:53 +0000
Received: from emails-3048995-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-189.eu-west-1.compute.internal [10.20.5.189])
	by mta-outgoing-dlp-862-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 7FC2980673;
	Wed, 23 Dec 2026 16:41:53 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798044113;
 b=QTYXF1winfoCsianeDfnF1xz/wTpB8sVEYvNE8EAVltShpFwfY9WzI7gzd/E4jeB4wcND
 eJX85jL69uOvzaoCHZNlZHdWZX0xhm8dUxxGPantIQdL5vvJyYjpZGML8pnqPWmWO32aFU3
 Nj2aU3VQLoi/z/dYT/M4EnW7Kcc82hc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798044113; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=fxXRfi7S0wrPRZJWmi7ETAFmwCt67mVuAtQSPryFqks=;
 b=SdW63j8zgegKS+rhM4ghtx4RwWUc+uQ1+ueDtpu5o0HlUisoNhPfPqHlCXi7VMLGFUmWV
 Y68kMot91lcicmO2Lj+8oMdRbfP8TgmuxNIHvKWB+qFdx02Ajv+HumQdSDWMxbcWr2Ff08k
 pxroPvVx/EAHZEQBKlQiadI0ACUbzA8=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fxXRfi7S0wrPRZJWmi7ETAFmwCt67mVuAtQSPryFqks=;
 b=YusLc16kyAFecDfJnIEOlvBHiNRaaMSm5JDvgSAY9otIe2xxjw/1S/wlYJoVN/din88u8v7dkYFsflCS7fdGKu+Rhb8iZq12+sSyON/kcU6jH09/jZzfGa7fk/J7Al9eOPi7mBJIYOpFBU1VPJkPH/nVmF8KsIZYKXAvI+SxIG0yYKYvFzbbmfWliaO4+fxmeYhvOCtYbF6Rk3/eNI0+7J9au/WLf2vEPIbrX2gNpue+XQdffVMA38k8sMLdy6I4pZE3cZPItU4sHkfjXGmpptezcL68W7ioZtyI3wSe949ikkZrXTN54CMBzwsVCgMwGYFeWf3i3uCufzql6L0P4w==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by AM9PR04MB8860.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 16:41:44 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 16:41:44 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 23 Dec 2026 17:41:41 +0100
Subject: [PATCH net v2 01/12] net: dpaa2-mac: fix serdes phy leak on
 connect failure and disconnect
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-dpaa2-crashes-v2-1-cd1db8dbac5e@solid-run.com>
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
	MMZPR04MB400504:EE_|AM9PR04MB8860:EE_|MA3PEPF00000403:EE_|GVXPR04MB10947:EE_
client-request-id: 9d589b96-c4b7-4df8-ae7b-b7c0977d6ea2
request-id: fe5c729d-a581-46fb-9f15-08df6113a0eb
X-MS-Office365-Filtering-Correlation-Id: d989acb1-e637-4a1f-7375-08df6113a6cb
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|52116014|10070799003|1800799024|23010399003|366016|376014|7416014|56012099006|3023799007|22082099003|18002099003|261028144727099003|261026140227099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 admBBXlc5wi/encsPMmJOVPaG34rLQ8jW9ZIpMYxy2cpeH1raps3UXU4jSJkyq3yF9GEh5hZx2R6c/aP+4Vu+mIY2MVZKT3vezaUMjh9gkSzIVSMcoCNx5cU0x5TpO+TXYPvhGSZYVTNPzmDaJQUn/Ut1sChkvSMhNLg+JLCsZK/i09Ah5LI1kI0s5aZvkoQpo31Do0QCeOVblq24x5MXqrl25wxD5fHjK52GIK6e/zgiridsEioU4pl/6wcAQifbmZJA1eBzCsR3O6v77M7m8l0uXgqw1tjiss3fuehZ5f1jjJfkq3/ujXw9CcWPnWw1wOTjWlDQ2pNjRG96oJBuvBJswcZ3h5/NN1OjKukke6Q6kdiO3wThI23H/u8OgpSfmn+hs4AAZq0NV8UqrCwDK7m2Jue1b2pvazrLIj12Vy84pZ1esl8k+zz/okyW1lz7wluK+SLcJ1vVcZe+XNAvhEZ/kHafWgXUprNsnZd8kEfk1HGEwWdSh+G6rDlBHXu2Cmi76NqepxGxtCXSmkKCEQuOszJXV60jK3vT1pyC+mxy5YRaPBQLSQaybCTNvq53g4I+Bcw0QpeRDWZpefBnAUOohWf1bRKpcOWhI7BcjEZVsSTVXeg54BfkErVro/MwsWvRZSbSU1FhZz06PyCi7OLT8e9KLCGyamWR6Y3Mms=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(52116014)(10070799003)(1800799024)(23010399003)(366016)(376014)(7416014)(56012099006)(3023799007)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 hyAythqO6elEBOAlZ6j9ONRJMvjZvGcJJrX3dEiIpxRLPx2q6cx8/xo3y70qGU40hBN+v8xOvb5IdHPdaL/XwZSzpnYVIxt2ltkLaT4tjFjVLwj1OfRIkU4skCzseL3EiH1faN68FVNc1jOu6Sz3hwKHmQsaNekQ7m7Y1M+p5/WNb0uh5v80XAGq97nJe9hMB5k8mVCIe1d7+OZJOdGlWh89upS4CT2bZAhUr7heCXD5d/ST+37EoKIGoHuIkZ2vmTY6+plt05Y4nX6pe/UCu0SDxtR6soRVe3qztjDGTv45Ty7pD4BE+yet6wRCW4DdH0JE26Bnc4YHxfWV850KYw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8860
X-CLOUD-SEC-AV-UUID: ccca4badca664c77a5740a765d26290b:solidrun,office365_emails,sent,inline:59c1a250efdf79ad31da26debe23b10e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ehQhSE9lNACmm7Juuvcx9sec+E4QJar12DrsPF9khLEwDIefxycTvq5fej+5+ojREGYJZYm0KcmycqBCYkena71/1BMmbz8czOu5jEejToF+6MilNXtaOmObvY3WWPzRlFrAKahbY/qftLl+QzmL43r33q6vICtpi8FWTSQprsS1IrUl5AAedaDGs7f3Gsc/uk9dXr+xwEEnJ8A/ELTPqBZ9tH4Wib8OVHC4moDWH5MpCvpdULE59ArK0KnU5bQO9e2tg056uDNEEZhk5+BSRLT6P7qpohiz4UIEIOqqWTIskHEcltTykfZDfGqSnfBxxxDjNIPwxBSm375yN7vzxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fxXRfi7S0wrPRZJWmi7ETAFmwCt67mVuAtQSPryFqks=;
 b=xx0sbGPMmh7O3c00OXExepES7JfnJruK50omzQz7pmyzzvzjqyRf/VghqNe2j/pkGRFBn6HCAAg3G3J8EZwYpKLy9h3Ox3e0EWgfDDUPGA+Ix+yBPZK1nIdSwWM/DsmPxg3t0EjXjhjRM4x2R0GhhjoAANP+KRZ+zSi33ZveQbyZoyXliQf+F5URXmMMjrcaVitaFUQ3F8kAMHImPEB8CR1IXkN2IbM/73MruL/iRJn2d9Qnbj/6T0B9SsDGespJ67BUYGo5E2PVj5DeuQgYTWF9JUMI361+dL2Mrh7xL1/Hel+xtaRlhZulardtPWoumgWMjBZhodOA/J+dAAn1sQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MA3PEPF00000403.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	fe5c729d-a581-46fb-9f15-08df6113a0eb
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|35042699022|1800799024|36860700016|14060799003|23010399003|82310400026|18002099003|22082099003|10067099003|261102123227099003|261009223027099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	qxj9xcKL0+zyvnOpFsuU3BCG0X27CpHV8LmoSxCpKCRVw43R1VuRz9qbZgWDKku0Yhpl1npx+PgbJT0+4esHMMB94G7tR1B9ATJC3wKCqeEI5NDiCFmSDyznQRq0/Flg9OrCgQWhgV4GN7dvJ0uKlCCDD0CY92QXgKliiQLgd3WVHRXfRCuVhTiJwRxeBX4P8R1QITDtmi/dkHaCCusGWMPaLVPLIk2Ms2dfx2zX6hF6OIJ59nZTeN/EfWw9ugnJD9QhAfBHso/oYRtDEl8+KKupqC53i6CPdQOHRH0BeQW081faqJ0NWjYYo/dCPKImkp/QX2Nb1CUE+5q61I+AX86xC3KKOWvZtEVlLkcp5XbjryIy/WNcYtXYOWG6xIRrPowZHYm8Ikrt0vntT8jfId0CiqcZl2fho3G68hWKAyMeafivEO9uZksffypMO9leMWpfH41XANxBGRotmgVb+Nogstd+e96667ynjqrcp0Ue/DuIn8y0OMiO58TtNApSUg6I0DrFNUn/dfwxzZOP3Z6w05G0L5rbvdd85baNkOdQEj6vcr58JHF+pMZ8dNTh9dJAa5v0Lc8jhDwEwvqJ8skSfd+1jQkTr4lNHUesr6mYclR2je0bzuNMcRQzynirmd9hxW18el1V611DpyE22ZVUuIFPmfETCDNLKgI/ILSUz5GulP7XmgjvHmXEI/wggTTgl9xREJMUoG8rH4sxaw==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(35042699022)(1800799024)(36860700016)(14060799003)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261102123227099003)(261009223027099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	n3SdjUz75YZzz6ef05bImdUrVNDQkdpih0XzBmwjSZl/titHVyujE0B6PsKwnxZr6PnGiGLRhJDYEb/N1qUUp0X2C+6GbChIr5IH9DeKFaCGnPpaZ57J+NUmYK8L8txN30J3jp3kl9OHCBsyLredRZuRTs9qeVVo1mm+GM6MWjTE0BumJOoCAjaCWF9BhYvmsANWux/ddX5jlLzVIEj3/4guRF4XXjTi+EHq/o5ZnwyNvgXB0HyzThNtkheQGoHk5+GMSDFTnHOqlTLlnOY3N/G3wQnrNBTowkzouJN4qRvb1p0d24XOPX2jtJSq5ePrbb18fiIVeJ27praPdpMis7OSU7iPmLhDGT2MTGgESPf6uPPrtjGHRS1Gjo0HFDDvE7auLxU62/DcjwWFTFJ4cIqjZOS4lteQoz6xHiVevveZVdlkZ4SxR+XqqU5+xsd8
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:41:53.9180
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d989acb1-e637-4a1f-7375-08df6113a6cb
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MA3PEPF00000403.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10947

dpaa2_mac_connect() gets and initializes the SerDes phy. It does not
release the phy when a later step fails. dpaa2_mac_disconnect() puts
the phy without calling phy_exit().

Exit and put the phy when dpaa2_mac_connect() fails after having
acquired it, and exit the phy in dpaa2_mac_disconnect().

Also check the return value of phy_init() and fail the connect on error,
instead of ignoring it.

Fixes: f978fe85b8d1 ("dpaa2-mac: configure the SerDes phy on a protocol change")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c
index 1f80a527264a4..c04f1fe53b2b9 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c
@@ -587,8 +587,12 @@ int dpaa2_mac_connect(struct dpaa2_mac *mac)
 			serdes_phy = NULL;
 		else if (IS_ERR(serdes_phy))
 			return PTR_ERR(serdes_phy);
-		else
-			phy_init(serdes_phy);
+
+		err = phy_init(serdes_phy);
+		if (err) {
+			of_phy_put(serdes_phy);
+			return err;
+		}
 	}
 	mac->serdes_phy = serdes_phy;
 
@@ -601,7 +605,8 @@ int dpaa2_mac_connect(struct dpaa2_mac *mac)
 	     mac->if_mode == PHY_INTERFACE_MODE_RGMII_RXID ||
 	     mac->if_mode == PHY_INTERFACE_MODE_RGMII_TXID)) {
 		netdev_err(net_dev, "RGMII delay not supported\n");
-		return -EINVAL;
+		err = -EINVAL;
+		goto err_exit_serdes_phy;
 	}
 
 	if ((mac->attr.link_type == DPMAC_LINK_TYPE_PHY &&
@@ -609,7 +614,7 @@ int dpaa2_mac_connect(struct dpaa2_mac *mac)
 	    mac->attr.link_type == DPMAC_LINK_TYPE_BACKPLANE) {
 		err = dpaa2_pcs_create(mac, dpmac_node, mac->attr.id);
 		if (err)
-			return err;
+			goto err_exit_serdes_phy;
 	}
 
 	memset(&mac->phylink_config, 0, sizeof(mac->phylink_config));
@@ -645,6 +650,10 @@ int dpaa2_mac_connect(struct dpaa2_mac *mac)
 	phylink_destroy(mac->phylink);
 err_pcs_destroy:
 	dpaa2_pcs_destroy(mac);
+err_exit_serdes_phy:
+	phy_exit(mac->serdes_phy);
+	of_phy_put(mac->serdes_phy);
+	mac->serdes_phy = NULL;
 
 	return err;
 }
@@ -658,6 +667,7 @@ void dpaa2_mac_disconnect(struct dpaa2_mac *mac)
 
 	phylink_destroy(mac->phylink);
 	dpaa2_pcs_destroy(mac);
+	phy_exit(mac->serdes_phy);
 	of_phy_put(mac->serdes_phy);
 	mac->serdes_phy = NULL;
 }

-- 
2.53.1

