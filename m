Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.112
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797769012;
	b=m4XgeaIT1XReXlBHV4KUxlg+/5zSMoZYnn5R1lO+HCUIHnb1H2AEcYSsXpaOtNEdsMTc
	 4WhnVXVnPZbcFEmdHYAGgHsB2Hugx1I+wXxLRsPmgGoEa+aYSF11bv/sY6i0F9xOO8W5W
	 UgT8VOmlli3vG2hw8PocgVaExMlPr5w3Xt61Mh5MkGavNM65FkZzS5tRAMm4mbEVJxf8U
	 6yz4th+6E6PMyGworg3wxXSaA9COVYYjnZGOW8FDa+yg+u9URK7AIZgjZxjHsWH1uv7Xk
	 WOhkwtVl7nrmeFFUYFKS2DqabXVo/AF7pcY6xuCSDP7RIEQWEjsW8yviIMSZXkPkP1w==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769012;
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
	bh=IrhHaikuHxlbkMe7ixh53FH13dCtZjcI+7p64XLu6JE=;
	b=WQpbhqYmXBpPh+6L6tuxAdSbBZxk0eYyE3uz0K7J9nUnCLjcCXg0z6hHNaXGS73JfNE5
	 Jl9VTEYZd9RPj6Nw6ekRcPWolWVjWCkWEUbd4USJG/UyA+ciLVbYzgqo+Tn+LH35mwJJ6
	 TFAqO+PnDsbp/MlK5Rv/KRbpU6gfqvAo6m15H45ph32qJmg2R5F4sb2uATZfXV0N3rlnK
	 YEIrA5EbK+OWqVpv2ruBAmo0L0Zxj/pit6VI5N4r4TQ1OZoE2qSQlI64NfifLSjM3bJSB
	 WMQQUevBpDz2qmdvJglqIa8r55BGST6xNvtCaNfAq/q5wcm15SF4mwZGGnZPZ5ciZQQ==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=MCCOcsE3;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=MCCOcsE3;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.112
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11021112.outbound.protection.outlook.com [52.101.70.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097F4606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 12:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 097F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=MCCOcsE3;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=MCCOcsE3
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=tBJzddhiv8F594kyhsjlMB5oFEczePc0uT1mhXQvSH/VXzyPHzX3avuSdSCtqPElcUQV8P3oHVp5ilVKS3SIUZ3nNHxB1jDCvJ1xvd9Y4/egOyYb4DAr5HUyFpQFz04E57+NPAzlFWZ2qiSjFOUxCbj8+U0TuLcugG8SB9Nuewha2CkoEekdJr5hpFJV3L3FOS7fbPPUpDDxvAHcm6jo650lW6iaQANWSZJgibSWdTbn7p5hOCPFy3xkvM05vGrIkC+n7eC46nLhr85zVFM0y8LiE7UMBF7yUb2U3erRm0QsOIbAZf1cX1LzmaVRI5RXNKDqbw4TnIV8XhoM3kaeJA==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IrhHaikuHxlbkMe7ixh53FH13dCtZjcI+7p64XLu6JE=;
 b=F9wp8uJLSaPe001JvOQS5FKiTdTvZAo6aKzp33uJ//hd1ubdhpURYF53J1Eu6oT9k8DVp1lYM49QxrByqXziVflnF5wX3XNbZstyEwZMVGQH3zcQm8SNI+seOpXMihTfhdEWsPj5263RPZgdZ1zok3+cVhd5QAn/SLaCuYbkB+1HvFja12CNFe05kZn8q536qJaF7aP0WEHvPSyqZXMJV09eA0lzvzdGf89NgwR2P0Kc0K3Kwc2aC18rh9Sg7QKlFLtAGmi1aYwDo1vN/Qkm3rSl4h0A90n1xdRo4RDnwVGFpKZl5+jDwCQ0JeNxnLdAjngNskQQWd0onKKL8C65og==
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
 bh=IrhHaikuHxlbkMe7ixh53FH13dCtZjcI+7p64XLu6JE=;
 b=MCCOcsE3l3PBVIdtWpiu/W38UKVRLnWYJD5IqSukRgLLbEmpB/KWSPRpK/LeKueH1bdkOeRze5rF/hSPlecZTrPAYbxSObpLTSizRjoMpj3QkjMJpvFyJ8x8gFw/gMYK6wbbMa0S8LUJUemAj1oG7xPti/Q11XvRoJoodSuMPnqhGYk2nkYBlqw+bRuNWXqNCqJzskGOjevV7bN7cGNjhY9kdWLbo7OWHNlhxoElPv+/NAU/6TmFXj+6zfPlnbj/3CVb2N1mKL8emtcssHQSWEnnPVz0gSDdJ7ugZt1UUJhWyPKOfkPGycisz6ZP6Se5x+qJEY0nH4HoT1INfdjXCw==
Received: from AS9PR06CA0174.eurprd06.prod.outlook.com (2603:10a6:20b:45c::6)
 by AS8PR04MB7848.eurprd04.prod.outlook.com (2603:10a6:20b:288::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Sun, 20 Dec
 2026 12:16:47 +0000
Received: from AMS1EPF0000009E.eurprd02.prod.outlook.com
 (2603:10a6:20b:45c:cafe::a8) by AS9PR06CA0174.outlook.office365.com
 (2603:10a6:20b:45c::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sun,
 20 Dec 2026 12:16:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 AMS1EPF0000009E.mail.protection.outlook.com (10.167.242.75) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Sun, 20 Dec 2026 12:16:41 +0000
Received: from emails-2697703-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-244.eu-west-1.compute.internal [10.20.5.244])
	by mta-outgoing-dlp-596-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 971577F067;
	Sun, 20 Dec 2026 12:16:41 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797769001;
 b=mOtIkWN0rx/2u5u+yqRXyI3qh1XOxgoJLsRTT8xLd7tjxGR5aeF4GUzbtprJHzmvRN42M
 Jzr8pFk6McBX3aY9kJiVbT7tdg7B7eyHCr7qxsBRNAuidUtUIBu+lmBv/GCK6c+f7b6S08T
 tzV/oSvhukcp1UOkJCxi8nk2YqhxwtQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797769001; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=IrhHaikuHxlbkMe7ixh53FH13dCtZjcI+7p64XLu6JE=;
 b=L26Rpo17kxvF/jrmTaBYLHSQnOO+cCAD+m5fb6zk5FO88flBA1FYCPW59NRVETcyGrtDq
 zLlomokUJB5kpb7jvElCz2f/ZyN8ZvcBR2lccZJ+uoZumkr9pDSKycqJbhTYGrESUqKwAcQ
 OTH15x9c4T1itIl0XMZYPvOBZi2tPkU=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IrhHaikuHxlbkMe7ixh53FH13dCtZjcI+7p64XLu6JE=;
 b=MCCOcsE3l3PBVIdtWpiu/W38UKVRLnWYJD5IqSukRgLLbEmpB/KWSPRpK/LeKueH1bdkOeRze5rF/hSPlecZTrPAYbxSObpLTSizRjoMpj3QkjMJpvFyJ8x8gFw/gMYK6wbbMa0S8LUJUemAj1oG7xPti/Q11XvRoJoodSuMPnqhGYk2nkYBlqw+bRuNWXqNCqJzskGOjevV7bN7cGNjhY9kdWLbo7OWHNlhxoElPv+/NAU/6TmFXj+6zfPlnbj/3CVb2N1mKL8emtcssHQSWEnnPVz0gSDdJ7ugZt1UUJhWyPKOfkPGycisz6ZP6Se5x+qJEY0nH4HoT1INfdjXCw==
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by AS8PR04MB7942.eurprd04.prod.outlook.com with HTTP via P2P; Sun, 20 Dec
 2026 12:16:32 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%6]) with mapi id 15.21.0709.015; Sun, 20 Dec 2026
 12:16:32 +0000
From: Josua Mayer <josua@solid-run.com>
To: Willem de Bruijn <willemb@google.com>, "netdev-bot+sashiko@kernel.org"
	<netdev-bot+sashiko@kernel.org>
CC: "andrew@lunn.ch" <andrew@lunn.ch>, "hkallweit1@gmail.com"
	<hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>,
	"davem@davemloft.net" <davem@davemloft.net>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "paweldembicki@gmail.com" <paweldembicki@gmail.com>
Subject: Re: [PATCH net-next 1/2] net: phy: mscc: don't disable polarity
 correction in forced mdi modes
Thread-Topic: [PATCH net-next 1/2] net: phy: mscc: don't disable polarity
 correction in forced mdi modes
Thread-Index: AQHdi79SMriA5lH3bU+fIaehPje2qLdgVUaAgASRvICAAPljgA==
Date: Sun, 20 Dec 2026 12:16:32 +0000
Message-ID: <d4f7ac22-6f26-4326-838c-8125238d1a1a@solid-run.com>
References: <20261214-phy-mscc-mdix-v1-1-244db579f20c@solid-run.com>
 <179746423748.3147.12737221103205365881@kernel.org>
 <willemb.129a6e3851f01@google.com>
In-Reply-To: <willemb.129a6e3851f01@google.com>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=solid-run.com;
x-ms-traffictypediagnostic:
	MMZPR04MB400504:EE_|AS8PR04MB7942:EE_|AMS1EPF0000009E:EE_|AS8PR04MB7848:EE_
client-request-id: f38f0212-58bd-4a52-b785-ef8f5a4c047f
request-id: 60169ddc-148c-4292-2270-08df5e931565
X-MS-Office365-Filtering-Correlation-Id: 3b5face9-bf0f-4e16-ca26-08df5e931b2d
x-cloud-sec-av-info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|261102123227099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|10067099003|261028144727099003|261022105027099003|56012099006|4143699003|18002099003|22082099003|38070700021;
X-Microsoft-Antispam-Message-Info-Original:
 nL2HrOWoT72I55TTXMfCwV7ixvRmoj2f8743zV99TiVYWlRT91HgXYJ2zsb7lBkQXlnaj3hK+B8DfXQdUTvAPIgihVe08QNmKFNNklSi02q4RgO2HuAK9yTe42zVHUIZ9h+ADjM3xNk5v9YTaARgJ6h34Xsybg5+kZ+V90+lpoOb2EYrdORMK5IEXWmVaYeliguGHGwelm7UDhhqUiwFBmCWo58AxSlFA595czI+sa/F4wGiBEWP7IzkADhuIEm2Q7pcl87yfwaXah/+9QfoJ0FIvAdCJB3fLvsZexlcaUmN6Qk2VgF7riM7znu65fskLk7dVn0MMdMxmK/ttXJmep0Lz9TfY02Hph8eay79j2YiMSPscX4QTB3+KDQlX5RKnUQTQkxt5XpYJgURzyzO4SXgyFb+InAuvZaTEPjU5csD703rGjaAp/yiJAZsLLID/+wpo+bujGZ6rXAbcaR5D1XX92aAn1jGIKJizNbv45DM0Du50Lyl5+qnhd7ZZYjc7z8ikg10CYunmyYX3krFTkSgf5RGhJrrOw7IAMQDNMm7aRyHYMmOi+bfJDWPSduwbuJa7Nrky3n6B5AkobJ+dC4cP97OXTJpM366ezVxl9a+phDzDejdIljIXTxW6F5W7ZiqUlzQA2/Gcb8+h1/kq1XHL89HOeJ2Uk+VaCFh2lGHGkShQ0M3br75K5C9UPhJQBGbBts/l7OS42sSd4nAbUqhu5VHTegg6dn3iLFJUIY=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(10067099003)(261028144727099003)(261022105027099003)(56012099006)(4143699003)(18002099003)(22082099003)(38070700021);DIR:OUT;SFP:1102;
Content-Type: text/plain; charset="utf-8"
Content-ID: <AF270F59073BB4479049A0561D301FA9@eurprd04.prod.outlook.com>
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
 oF8c2hLNlhDyptFz+hQUO7rt0qh35pCoQTWjwJDQzk6dhTgX+308ZxabqEy3e8M9n1mXJeXY1Qmc+4UeX6LiFHiagutrGXGeuVu86IIkpprQGJaCHubPY6Cvr/8Qb08dzSFh6kTxMMoo693iZzSU1MHADVcGbSSx0tQA7aeenu6PFPEK+5PtnZ14CT+SfVqCMTOVp9FeTEJfMNbI6D0DJQFl5d8P7ioPmXUuJRDrnuSdHlSqLOVpzMnLgQYB7Ydyi2kRxV4uiQJZYrMi+S0HlBrDJVc3IYtI1YlvKL5tv6Wjgt7BQppncxwoLzllcVca9fTd3ndebKbA/noiYHN+SA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7942
X-CLOUD-SEC-AV-UUID: 98d4709b36cd43b0bfa4fd14a652ce60:solidrun,office365_emails,sent,inline:195640763b4f2bd8b9775e99ea15da34
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dxxmxxp/sDNUTdPtJT/rAP2igLZegD2HFUeVsbpyM3pNN7g2peeCUvtj+tYZkoGElYyraM1EM+EghLDVHfKPibuVBRu5+gdWmrAM+HMN2N46AjqFq16Lcyi4SUr6djToXyFGg1cLcDa+5UDnyil/dvSgLC9p+e7krjTDozcXVYUgMWY0OcFkDm7QYdKrVdGCrU8kT/mj5Q9SQgQ9ImDpy1Qwf/TYe1ltUfviMUoeH0yMUJj/mWMwRflVb9dM+E8+Mr/vWQnDbyqhwZuzwe14wI7AW4fjMLOj5K/9W+LZGcixn3sBIWUMH4qxb18IzU+Id0nxXJnbZe/U1bS2lYTp/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IrhHaikuHxlbkMe7ixh53FH13dCtZjcI+7p64XLu6JE=;
 b=jkjTapEXTvA+YFIWc2obW+k1TJ1a7yheSIM8BzybWXv3r0aoEsVA27ukiPIFn8KJVwP0YmNARKp1aWfS2pbFLoQ7jLJaJNr6W4rKHeIbC6i5BTS2oXSEdl/RIPdZ4JqSxaYGhUkw5wypWtO43ykOSD8XBBSuQhRTRJJ7Ra9Vuxb2ocTEZ95E7tHc6RMEfJ0ZrOqbwlva5/M76bf+Z2qyWkfQPkZiPkWGafTf4otjY9MyWAaHMK4K+9sY/w3eAEwPxKuWdj4Y669WfiSxi5cxys35VvEAg7OGgY6JQMjVZPOLbdari+bFSf3BOEY45bHde79soo+jvTWUvk/ZL9syig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AMS1EPF0000009E.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	60169ddc-148c-4292-2270-08df5e931565
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|14060799003|82310400026|35042699022|7416014|23010399003|36860700016|56012099006|4143699003|261009223027099003|22082099003|18002099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	8qa/onZZpKntGrUNycXbPt3YYCGwReDJ4B1LeGlGrK94hLcj5L18ahJtL0CMkUe6K/psvMI47TZ0ifbxi3/X+HScW6mqUcBMtJ/aobewfXdTDSojqH1/eMTTEmWHD3fOiwOxt+s2CiZGphB824obcEcCce7ci83IYjrmzh0Bg4Yi3QHB3rVSG7J3NUDME5ivrYA0CGtgNyPVkZVCN1B0a/1SoP8PrMOw07Heti7eswuLONNN/Ovtuu5CEhkkU49M/QtOOXiKITE5q6MniQQ5my7OpTXEEhPMojF0Zbzg79gTiWskc67EbMXacUm0S+4S7EglcPDne81USbMLG2AaxII+UVXCAuPObB5+KhPvlhm434YRUENpnxPV9z9blJRV/HHnk25TunG//in7LXQ+OID5c1P/W2RB+khfPSy1mfDqFrFPYr+nfdISUKAb/WRUuNS8bBZtqq7u5ZdfXxr8LLGOP7UPMmgXsbTeLn3ygkLIhKwbuKBAYPRG7VNYfLgzOOdTesH7YCdTpqnCLZsBgfm29LYSAg0lhpX9vAEjwaBjzDb4TlCyq6KyQvTq8dbhTJv75N34U5sJTU0nGN4o9A/qjJCfkpL3rtVLovFCf6uD8sG52Mmaym2YmAw9e1/kiJWAscx/jtoQvW/E5Epg3O9XvT58W0FVKr7vIezufvP0tXnhZ+4GaffqgVXDywT+pvfDHtWB2z1dIuG3Zg145g==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(1800799024)(376014)(14060799003)(82310400026)(35042699022)(7416014)(23010399003)(36860700016)(56012099006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Yv1yRWceJwu85KrASQOgaoQiG/hxPhpXGMRSVKUM2CzcQpLjR8g3AUcRu+60d+L8vIjkz8Z266azWpnHGax/w0WVyMZG3cgJzpu2NyA7tNat9Eec07DywJhRwqKDZSo3FCjK++cFAgLIEqi0L/K5SV1x/mybt297K73ZNm8margWpB4Kk8ohEgUirIVN9du4imDdQeft63Uct8zJZpnWCFHWVxUr6tXTWN9qGWDNaUsoikdry/YUBituvtTG7abM5yBWDVLORijfm5wCZdfBZfRttyp0QGS79Bgh10qDTtbzk4wHJIg075+zfXtBesGItovr8j2gep6kg8uKUt92MAVqZzb+CzwNVaWwCM0XnS9Gchic1bUdBEO5CYHdYJgYVm6lHmWl1AGR7CrtPlTRCMPQzihSbtJiOoBJAKgBjdyHMA7f8nBgEIs53+i+yF4j
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 12:16:41.8225
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b5face9-bf0f-4e16-ca26-08df5e931b2d
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF0000009E.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7848

SGkgV2lsbGVtLA0KDQpBbSAxOS4xMi4yNiB1bSAyMjoyMyBzY2hyaWViIFdpbGxlbSBkZSBCcnVp
am46DQo+IG5ldGRldi1ib3Qrc2FzaGlrb0Agd3JvdGU6DQo+PiBUaGFuayB5b3UgZm9yIHlvdXIg
Y29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAyIHBvdGVudGlhbA0KPj4gaXNz
dWUocykgdG8gY29uc2lkZXIuDQo+Pg0KPj4gQ3JpdGljYWw6IDAgwrcgSGlnaDogMCDCtyBNZWRp
dW06IDEgwrcgTG93OiAxDQo+Pg0KPj4gSWYgeW91IGJlbGlldmUgbm9uZSBvZiB0aGUgaXNzdWVz
IGFyZSBsZWdpdGltYXRlLCBwbGVhc2UgcmVwbHkgdG8gZWFjaA0KPj4gaXNzdWUgb2YgTWVkaXVt
IHNldmVyaXR5IG9yIGhpZ2hlciBhbmQgZXhwbGFpbiB3aHkgdGhlIEFJIGlzIHdyb25nLg0KPj4g
SWYgYW55IG9mIHRoZW0gYXJlIGxlZ2l0aW1hdGUgYW5kIHlvdSBwbGFuIHRvIHJlc3BpbiwgcGxl
YXNlIGxldCBwYXRjaHdvcmsNCj4+IGtub3cgYnkgaW5jbHVkaW5nICJwdy1ib3Q6IGNyIiBhcyBh
IHNlcGFyYXRlIGxpbmUgYXQgdGhlIGVuZCBvZiB5b3VyIHJlcGx5DQo+PiAob25lIHN1Y2ggcmVw
bHkgcGVyIHNlcmllcyBpcyBlbm91Z2gpLg0KPj4NCj4+IC0gW01lZGl1bV0gVGhlIHBhdGNoIGFs
c28gcmVtb3ZlcyBESVNBQkxFX1BPTEFSSVRZX0NPUlJfTUFTSyBmcm9tIHRoZQ0KPj4gICAgYXV0
by1NRElYIChlbHNlKSBicmFuY2ggb2YgdnNjODV4eF9tZGl4X3NldCgpLg0KPj4gLSBbTG93XSBU
aGUgY29tbWl0IGZpeGVzIGEgdXNlci12aXNpYmxlIGJ1ZyBidXQgaGFzIG5vIEZpeGVzOiB0YWcg
KGFuZCBubw0KPj4gICAgc3RhYmxlIENjKS4NCj4+DQo+PiAtLQ0KPj4NCj4+IG5ldDogcGh5OiBt
c2NjOiBkb24ndCBkaXNhYmxlIHBvbGFyaXR5IGNvcnJlY3Rpb24gaW4gZm9yY2VkIG1kaSBtb2Rl
cw0KPj4NCj4+IFRoaXMgcGF0Y2ggcmVtb3ZlcyBESVNBQkxFX1BPTEFSSVRZX0NPUlJfTUFTSyBm
cm9tIGJvdGggYnJhbmNoZXMgb2YNCj4+IHZzYzg1eHhfbWRpeF9zZXQoKS4gUG9sYXJpdHkgY29y
cmVjdGlvbiB0aGVuIG5vIGxvbmdlciBkZXBlbmRzIG9uIHRoZQ0KPj4gTURJLVggc2V0dGluZy4g
VGhlIGdvYWwgaXMgdG8ga2VlcCB0aGUgbGluayB3b3JraW5nIGluIGZvcmNlZCBNREkgb3INCj4+
IE1ESS1YIG1vZGUgd2hlbiB0aGUgbGluayBwYXJ0bmVyIGhhcyBpbnZlcnRlZCBwb2xhcml0eSB3
aXRoaW4gYSBwYWlyLg0KPj4NCj4+PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvcGh5L21zY2Mv
bXNjY19tYWluLmMgYi9kcml2ZXJzL25ldC9waHkvbXNjYy9tc2NjX21haW4uYw0KPj4+IGluZGV4
IGU4YjBmNjQzNzc5NTUuLjk1ZmY1M2I1MzE1MjYgMTAwNjQ0DQo+Pj4gLS0tIGEvZHJpdmVycy9u
ZXQvcGh5L21zY2MvbXNjY19tYWluLmMNCj4+PiArKysgYi9kcml2ZXJzL25ldC9waHkvbXNjYy9t
c2NjX21haW4uYw0KPj4+IEBAIC0yMzEsMTEgKzIzMSw5IEBAIHN0YXRpYyBpbnQgdnNjODV4eF9t
ZGl4X3NldChzdHJ1Y3QgcGh5X2RldmljZSAqcGh5ZGV2LCB1OCBtZGl4KQ0KPj4+ICAgCXJlZ192
YWwgPSBwaHlfcmVhZChwaHlkZXYsIE1TQ0NfUEhZX0JZUEFTU19DT05UUk9MKTsNCj4+PiAgIAlp
ZiAobWRpeCA9PSBFVEhfVFBfTURJIHx8IG1kaXggPT0gRVRIX1RQX01ESV9YKSB7DQo+Pj4gICAJ
CXJlZ192YWwgfD0gKERJU0FCTEVfUEFJUl9TV0FQX0NPUlJfTUFTSyB8DQo+Pj4gLQkJCSAgICBE
SVNBQkxFX1BPTEFSSVRZX0NPUlJfTUFTSyAgfA0KPj4+ICAgCQkJICAgIERJU0FCTEVfSFBfQVVU
T19NRElYX01BU0spOw0KPj4gW1NldmVyaXR5OiBMb3ddDQo+PiBUaGUgY29tbWl0IG1lc3NhZ2Ug
ZGVzY3JpYmVzIGEgYnJva2VuIGxpbmsgaW4gZm9yY2VkIE1ESSBvciBNREktWCBtb2RlLA0KPj4g
YnV0IHRoZXJlIGlzIG5vIEZpeGVzOiB0YWcuDQo+Pg0KPj4gQm90aCBESVNBQkxFX1BPTEFSSVRZ
X0NPUlJfTUFTSyBsaW5lcyBpbiB2c2M4NXh4X21kaXhfc2V0KCkgY2FtZSBmcm9tIHRoZQ0KPj4g
Y29tbWl0IHRoYXQgYWRkZWQgdGhpcyBmdW5jdGlvbi4gdnNjODV4eF9jb25maWdfYW5lZygpIHJl
YWNoZXMgaXQgd2l0aA0KPj4gcGh5ZGV2LT5tZGl4X2N0cmwsIHNvIGFueW9uZSB3aG8gZm9yY2Vz
IE1ESSBvciBNREktWCB0aHJvdWdoIGV0aHRvb2wgaGl0cw0KPj4gdGhpcyBwYXRoLg0KPj4NCj4+
IFNob3VsZCB0aGlzIGNhcnJ5IHRoZSBmb2xsb3dpbmcgdGFnIHNvIHN0YWJsZSB0cmVlcyBjYW4g
cGljayBpdCB1cD8NCj4+DQo+PiBGaXhlczogMjMzMjc1ZWNmM2MxICgibmV0OiBwaHk6IEFkZCBt
ZGkoeCkgc3VwcG9ydCBpbiBNaWNyb3NlbWkgUEhZcyBkcml2ZXIiKQ0KUGVyaGFwcywgbm8gc3Ry
b25nIG9waW5pb24uIEkgZGlkIG5vdCBpbnRlbmQgaXQgdG8gYmUgYmFja3BvcnRlZCwNCmJlY2F1
c2UgY3VycmVudCBiZWhhdmlvdXIgZXhpc3RlZCBmb3IgbXVsdGlwbGUgeWVhcnMgLi4uDQpzbyB0
aGVyZSBpcyBubyBwcmVzc3VyZS4NCj4+PiAgIAl9IGVsc2Ugew0KPj4+ICAgCQlyZWdfdmFsICY9
IH4oRElTQUJMRV9QQUlSX1NXQVBfQ09SUl9NQVNLIHwNCj4+PiAtCQkJICAgICBESVNBQkxFX1BP
TEFSSVRZX0NPUlJfTUFTSyAgfA0KPj4+ICAgCQkJICAgICBESVNBQkxFX0hQX0FVVE9fTURJWF9N
QVNLKTsNCj4+PiAgIAl9DQo+PiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4+IFRoaXMgaHVuayBhbHNv
IGNoYW5nZXMgdGhlIGF1dG8tTURJWCBwYXRoLiBCZWZvcmUgdGhlIHBhdGNoLCBhdXRvIG1vZGUN
Cj4+IGNsZWFyZWQgYml0IDQgb2YgTVNDQ19QSFlfQllQQVNTX0NPTlRST0wsIHdoaWNoIG1hZGUg
c3VyZSBwb2xhcml0eQ0KPj4gY29ycmVjdGlvbiB3YXMgb24uIFdpdGggdGhpcyBjaGFuZ2UsIGRv
ZXMgYW55IGNvZGUgaW4gdGhlIGRyaXZlciBzdGlsbA0KPj4gY2xlYXIgdGhhdCBiaXQ/DQpBdCBs
ZWFzdCBpbiBWU0M4NTQxLCB0aGUgRElTQUJMRV9QT0xBUklUWV9DT1JSIGJpdCBpcyBkZWZhdWx0
IHplcm8sDQppLmUuIGtlZXAgcG9sYXJpdHkgY29ycmVjdGlvbiBlbmFibGVkLg0KPj4gQWZ0ZXIg
dGhpcyBwYXRjaCBESVNBQkxFX1BPTEFSSVRZX0NPUlJfTUFTSyBpbiBtc2NjLmggaGFzIG5vIHVz
ZXJzLiBUaGUNCj4+IG9ubHkgb3RoZXIgd3JpdGVyIG9mIHRoaXMgcmVnaXN0ZXIgaXMgYSByZWFk
LW1vZGlmeS13cml0ZSB0aGF0IGp1c3Qgc2V0cw0KPj4gUEFSQUxMRUxfREVUX0lHTk9SRV9BRFZF
UlRJU0VEOg0KPj4NCj4+IGRyaXZlcnMvbmV0L3BoeS9tc2NjL21zY2NfbWFpbi5jOnZzYzg1ODRf
Y29uZmlnX3ByZV9pbml0KCkgew0KPj4gICAgICAuLi4NCj4+IAlyZWcgPSBwaHlfYmFzZV9yZWFk
KHBoeWRldiwgIE1TQ0NfUEhZX0JZUEFTU19DT05UUk9MKTsNCj4+IAlyZWcgfD0gUEFSQUxMRUxf
REVUX0lHTk9SRV9BRFZFUlRJU0VEOw0KPj4gCXBoeV9iYXNlX3dyaXRlKHBoeWRldiwgTVNDQ19Q
SFlfQllQQVNTX0NPTlRST0wsIHJlZyk7DQo+PiAgICAgIC4uLg0KPj4gfQ0KPj4NCj4+IFRoZSBh
Y2Nlc3NlcyBpbiBtc2NjX3B0cC5jIHJlYWQgdGhlIHJlZ2lzdGVyIGFuZCB3cml0ZSB0aGUgc2Ft
ZSB2YWx1ZQ0KPj4gYmFjay4NCj4+DQo+PiBUaGUgYml0IGNvdWxkIGFscmVhZHkgYmUgc2V0IHdo
ZW4gdGhlIGRyaXZlciBiaW5kcy4gQSBib290bG9hZGVyIG9yDQo+PiBmaXJtd2FyZSBjb3VsZCBo
YXZlIHNldCBpdC4gU28gY291bGQgYW4gb2xkZXIga2VybmVsIHRoYXQgZm9yY2VkIE1ESSBvcg0K
Pj4gTURJLVggYmVmb3JlIGEga2V4ZWMgb3Igd2FybSByZWJvb3QuDQpJZiB0aGUgYml0IGlzIHNl
dCwgdGhlbiBwb2xhcml0eSBjb3JyZWN0aW9uIGlzIGRpc2FibGVkIGFuZCBsaW5rIG1heSBmYWls
Lg0KDQpJZiBzb21lYm9keSBpbnRlbnRpb25hbGx5IHNldCBpdCBpbiBib290bG9hZGVyLCBJIHNl
ZSBubyByZWFzb24gdG8gdW5kbyBpdA0KaW4gdGhlIGRyaXZlciwganVzdCBsZWF2ZSBpdCBhdCBy
ZXNldCBkZWZhdWx0Lg0KDQpGb3IgVlNDODU0MSBhdCBsZWFzdCwgdGhlIGJpdCBzdXJ2aXZlcyBz
b2Z0IHJlc2V0IGJ1dCBub3QgaGFyZCByZXNldC4NCklmIExpbnV4IGNvbnRyb2xzIHRoZSByZXNl
dCBwaW4sIGJvb3Rsb2FkZXIgZGVmYXVsdHMgd2lsbCBnbyBhd2F5Lg0KDQo+PiBJZiB0aGUgYml0
IGFsc28gc3Vydml2ZXMgZ2VucGh5X3NvZnRfcmVzZXQoKSwgcG9sYXJpdHkgY29ycmVjdGlvbiBz
dGF5cw0KPj4gZGlzYWJsZWQgaW4gZXZlcnkgbW9kZSwgaW5jbHVkaW5nIGF1dG8uIFRoZSBsaW5r
IHdvdWxkIHRoZW4gZmFpbCBhZ2FpbnN0DQo+PiBhIHBhcnRuZXIgd2l0aCBpbnZlcnRlZCBwb2xh
cml0eS4gQmVmb3JlIHRoaXMgcGF0Y2gsIGF1dG8gbW9kZSByZWNvdmVyZWQNCj4+IGZyb20gdGhh
dCBzdGF0ZS4NCkZvciBWU0M4NTQxIGF0IGxlYXN0LCB0aGUgYml0IHN1cnZpdmVzIHNvZnQgcmVz
ZXQgYnV0IG5vdCBoYXJkIHJlc2V0Lg0KPj4gVGhlIGNvbW1pdCBtZXNzYWdlIG9ubHkgbWVudGlv
bnMgZm9yY2VkIG1vZGVzLiBXb3VsZCBpdCBiZSBtb3JlIHJvYnVzdA0KPj4gdG8gYWx3YXlzIGNs
ZWFyIERJU0FCTEVfUE9MQVJJVFlfQ09SUl9NQVNLIGluIHZzYzg1eHhfbWRpeF9zZXQoKSwgd2hp
Y2gNCj4+IHR1cm5zIHBvbGFyaXR5IGNvcnJlY3Rpb24gb24gcmVnYXJkbGVzcyBvZiB0aGUgTURJ
LVggc2V0dGluZywgcmF0aGVyDQo+PiB0aGFuIG5ldmVyIHRvdWNoaW5nIHRoZSBiaXQ/DQo+Pg0K
Pj4+ICAgCXJjID0gcGh5X3dyaXRlKHBoeWRldiwgTVNDQ19QSFlfQllQQVNTX0NPTlRST0wsIHJl
Z192YWwpOw0KPiBQVEFMIGF0IHRoaXMgU2FzaGlrbyBjb21tZW50DQo+DQo+IHB3LWJvdDogY3I=
