Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.137.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797316480;
	b=qd50dlujai26DV4YuZlV31bQEFEoQWk3vq/ijrkYitYRLHy6oVTVXRxWCJbTMVqAuuhE
	 U4k8U2sa72snxFYuPJvN3fF3LlaJpYhmce7baOa400Xbq7TeeQUVXmJr6BYFTnX80IfM8
	 J3gC9vtzf/d4QwFX0HcigW7G0cyIYbBupHUFQmPHsTZ1y3uo3jglO5imEgjEtdVFBCbGM
	 gz7HCdrWsWEkwVIYA8rKL1SM5jg1+vNzsKh2dEwpSD1TgilhHQag9Cub6TOBM/7q4c58s
	 jeEr/Y67AMluv0/vM9I0qrsaFPvelNfU1DLi1z1OV8BWAA7PdNTdvgIQ0vehipxj3CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316480;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:msip_labels:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details;
	bh=uR7FJqXamvgdCTUEKChci8h/KSkGLx3F3nHoGy1l45A=;
	b=5gN9HkgeUFMgRzY96auqJlWzvhmONWBoHSM4jF+vYFgZI7oXu6BBkqjbftkoMVlo2lAr
	 o2bsw28cZ7AdCMuskzX4tho6gSwagpXi2prPaVEY2x52dUCm3Fzz9bUgf2KSsxG5jkyMK
	 Y8ehgEaJCfXA82B0mLIcOv1xLMAnEdf9Q6+vGcOeK2l5Uq8OezNsNJEapcWlVj9uXxK+u
	 vgoE84phIWgb7QV43KadomGgRWj6vL0/fVK0rxbyg+7EbqudbF0SmgAVb+h7HU5iDeyIX
	 x+rk2sGafB5VVXAXozjb7JDypZqVXWZm/duKTkV2K1lAbxKgckcHBQJkIQwjHuEruqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dell.com;
	spf=pass smtp.mailfrom=dell.com;
	dkim=pass header.d=dell.com header.i=@dell.com header.a=rsa-sha256 header.s=smtpout1 header.b=Kljdy0KM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.137.20
Received: from mx0b-00154904.pphosted.com (mx0b-00154904.pphosted.com [148.163.137.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A589606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 06:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A589606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=dell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dell.com header.i=@dell.com header.a=rsa-sha256 header.s=smtpout1 header.b=Kljdy0KM
Received: from pps.filterd (m0170398.ppops.net [127.0.0.1])
	by mx0b-00154904.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3Fblu1020923;
	Tue, 15 Dec 2026 01:34:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dell.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=smtpout1; bh=uR7FJqXamvgdCTUEKChci8h
	/KSkGLx3F3nHoGy1l45A=; b=Kljdy0KMAqprW5tJa7T2wB903DQoLW7wMZiR+0Y
	ibMS63cj5rGMr9qCRoUXnlKxoWrWYdlyU4wKObH/uoLXzLjilpZoXFEl5EhHqcp2
	xa6rfTurNnWvHr63pnqE5Xev3P9UF/Rlvk3nHOq4MNlP6OBnGO1IuqJRbxkMC1oL
	WiqTGEgeYnqarTKg8yOxXHH0WBrahSmkZwQNsDTme7cJ+WB7HuFWWgp9ZZ8lXmGv
	R2Z3ln2mCyCTR/qW3LIv/oetQ9gSkwzQ6XyFvwccZTKZkDol4807yQA2nviOvCiV
	vzN3xQUiaMZuzvNNd/DhwgLlIkrygqlyWdvy8yRrD7EOsOw==
Received: from mx0b-00154901.pphosted.com (mx0b-00154901.pphosted.com [67.231.157.37])
	by mx0b-00154904.pphosted.com (PPS) with ESMTPS id 4jh2c6sg23-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 01:34:27 -0500 (EST)
Received: from pps.filterd (m0089483.ppops.net [127.0.0.1])
	by mx0b-00154901.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF56ZdA3971364;
	Tue, 15 Dec 2026 01:34:27 -0500
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011071.outbound.protection.outlook.com [40.93.194.71])
	by mx0b-00154901.pphosted.com (PPS) with ESMTPS id 4jjy43rtvt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 01:34:27 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qJz4kSNx5OCNpTWZf1fzGSGIX5v2iGuMtyQLU5RL51YO24eh/m18AhPyVwctV3Oiz181yht81qBYsfPzYLPM3u8oDQvMpIIuxVBNzYys3fV8gS2z3sQxbgGypKYCByTBsDqZE0o7evmHGWtkYQBNmgZCKePQhlY+6fm7HV4AjnmXJLLX62KjAhxvW22Z7yOLMf5R9ZdiFQp5QcuT0QZ6aDjnlG7F4Dr8Y09CQhvC2yEoMPilooVdnWcX4/ERGMzb3qD9DmrzupHRlp7jR1ju6M8py8WliYRVcsHVv7/5Kn2XUarCZ4bnrrpuuaI9aqcjLvY8CZtSVTzRbH5dcULvnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uR7FJqXamvgdCTUEKChci8h/KSkGLx3F3nHoGy1l45A=;
 b=VGDGUiluIVqFTUEzHihPeOkxgUIo1ri2nvfrfIRT7qJGPJLsFSXNx7C9p/P9Dpw4OVmcci5/iuKp9En3pWpMHMboDQMLQukRCl72LHl++h6nn7lyNITCUEGZh/39TboYMmsRx8j/1dnJlq1XFLUQO0K3kfyzbWwnpBWc0ULgsqFT3ysE0t+So/GQYnjk2RATu4zqOVetckkdH3ZT5yYoqzdSxt/QfnP6Lb/++5mtt8mr+GOQM7DyFCd6msFLevXvYQ1oliXS7T91TjX7BZBW76Lm52LEujJTjeJV6oHAG+8OGtLKKNaAmTg+EL6taoeSTZ9K5ue6Sszqw4t0dUI7hQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=dell.com; dmarc=pass action=none header.from=dell.com;
 dkim=pass header.d=dell.com; arc=none
Received: from DS0PR19MB464661.namprd19.prod.outlook.com (2603:10b6:8:3dd::18)
 by DS5PR19MB997193.namprd19.prod.outlook.com (2603:10b6:8:340::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 06:34:24 +0000
Received: from DS0PR19MB464661.namprd19.prod.outlook.com
 ([fe80::1f32:db4a:109a:fff0]) by DS0PR19MB464661.namprd19.prod.outlook.com
 ([fe80::1f32:db4a:109a:fff0%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 06:34:24 +0000
From: "Wang, Crag" <Crag.Wang@dell.com>
To: "dima.ruinskiy@intel.com" <dima.ruinskiy@intel.com>
CC: "acelan.kao@canonical.com" <acelan.kao@canonical.com>,
        "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
        "andrew@lunn.ch"
	<andrew@lunn.ch>,
        "anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>,
        "davem@davemloft.net" <davem@davemloft.net>,
        "edumazet@kernel.org"
	<edumazet@kernel.org>,
        "jtornosm@redhat.com" <jtornosm@redhat.com>,
        "kuba@kernel.org" <kuba@kernel.org>,
        "Mali, Narpat" <Narpat.Mali@dell.com>,
        "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "pabeni@redhat.com"
	<pabeni@redhat.com>,
        "pavankumaryalagada@gmail.com"
	<pavankumaryalagada@gmail.com>,
        "paweldembicki@gmail.com"
	<paweldembicki@gmail.com>,
        "sx.rinitha@intel.com" <sx.rinitha@intel.com>,
        "willemb@google.com" <willemb@google.com>,
        Dell Client Kernel
	<Dell.Client.Kernel@dell.com>
Subject: Re: [PATCH net-next 1/4] igc: Support ACPI-based MAC passthrough
Thread-Topic: Re: [PATCH net-next 1/4] igc: Support ACPI-based MAC passthrough
Thread-Index: Ad2MWcJAF2MHGMAKRz6JYce570eB9Q==
Date: Tue, 15 Dec 2026 06:34:23 +0000
Message-ID:
 <DS0PR19MB464661A78933773596359A935F925F2@DS0PR19MB464661.namprd19.prod.outlook.com>
Accept-Language: en-US, zh-TW
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_73dd1fcc-24d7-4f55-9dc2-c1518f171327_Enabled=True;MSIP_Label_73dd1fcc-24d7-4f55-9dc2-c1518f171327_SiteId=945c199a-83a2-4e80-9f8c-5a91be5752dd;MSIP_Label_73dd1fcc-24d7-4f55-9dc2-c1518f171327_SetDate=2026-12-15T06:01:42.0000000Z;MSIP_Label_73dd1fcc-24d7-4f55-9dc2-c1518f171327_Name=No
 Protection (Label Only) - Internal
 Use;MSIP_Label_73dd1fcc-24d7-4f55-9dc2-c1518f171327_ContentBits=3;MSIP_Label_73dd1fcc-24d7-4f55-9dc2-c1518f171327_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=dell.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS0PR19MB464661:EE_|DS5PR19MB997193:EE_
x-ms-office365-filtering-correlation-id: 964515ba-bc2c-4ee3-7e38-08df5a75758c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|786006|11063799006|6133799003|261021121427099003|38070700021|18002099003|56012099006|261102123227099003|261022113327099003|261022075727099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 R7qizLI6jZEm/FjFDW7P3RMlFyaxwalHOhufrsVf9bRKu22cNtFU4/ciRtUSe8ZuBP8gnDOwr8X4yGdog1j8CEYbmstKfgDgYPFrwxrgwe5s/Rhgiq1gyqfxxLXK+KDHGDk/m9rRa6FogRrawDXGLNipVg+F+KzNCA1n6RmwE7VzPl1EukdsWBLSfaHaM5+mmfZUu8s3vipIJIlVTmzcOzS0kNW2x7CX+f7RoTwIWT3pgF2AVSLIVY/mtZ+9XrCAJseekFzkT0y18MRj+Flt9kCqUFRL4eqiLMlpANaFsgCtZ5O3EsSRyMDbkBwZJyNBzM/m5lddf0eMdvliCc96IluxL48/HgYER9tWBA8rW3Ck6LdChnuGuucU27QEbTUXUDqOmo+aLk2Q+1zyRON3p2/ZD21lGGEDdNAvP+PhRZcW+W5I6Gr3Vda5x4ckE1wsvl9cHRFqQJ4woXc7FSiabBTUD0IQZJ7gxQXFWaRSGABlD6Xqt57RDbjo3M7AR6ChDrMI583cmKlnvNa1PUfDAWOgj4srZoJXtJteHOHbV14z+moL0MzSjp+KbS17FEOO6jxGZBo4pozm0SMHn/ejPOfX776PY33sTjFzIIoGvA3Lu2IF6lvkaO4XRhJ/uSnDXCyH+MpTcXzy7T6PyRlPI6Xdf56KGz5mz5vCLMYcS1NQaDSCoGWu9hgZk4Wxsr0Ag6B1I7XJch/R/1H9WAvBuTfmwsArioEbYYLsGXJ6G84=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR19MB464661.namprd19.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(786006)(11063799006)(6133799003)(261021121427099003)(38070700021)(18002099003)(56012099006)(261102123227099003)(261022113327099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?WHkyYCjR9TCpKkT1q8HXsSDz05oq5RnutsIsEvfGzLpJXqaBQ7U+RIS+eOfG?=
 =?us-ascii?Q?0V7SlfcNWOOnfSw8xecYuI5tGEuqSsMA+WQlLaTm351WHMCBB3Uwi3809tsW?=
 =?us-ascii?Q?olzCT5IU+znUvl+7xOEtClxZ1vC97lWaaZbQOGIiiAL7PFdB98i5t2nTdleM?=
 =?us-ascii?Q?cEKNODAXizgGOU1xx/LTwf54qXDvZB9g4xgrj63EP+9qF3RRWrnyG1SuDubF?=
 =?us-ascii?Q?tFm0j+efTT52ex9j1zx+EzlfkQRZcUkiD7dbIPAOZYSOTRyhkr+rdxu3yw5w?=
 =?us-ascii?Q?ivr3X8Z0NTrvXfgHusnHKBE4UsF3UYn+n3WqQH2+GTolPIH65cMGgnxZ15VQ?=
 =?us-ascii?Q?tXwsSALFNm0/xcUt1J2vU01DEqP8hlnoCXfeUvM32mITIewzeXi5BbF2LPh3?=
 =?us-ascii?Q?2pzwt9GIbQ3gUDy4rSg3UzxRc59YFwMBVKMfAqusZU6mMlfP29nODQFZMogK?=
 =?us-ascii?Q?BrICwFPu9dNFLrlnP/iL1Hk5X9PFf7OSJlKXbXuzEJwqBNO9iexknwVNl/35?=
 =?us-ascii?Q?8bETZMr2rN8PSNXX4xDGqik2uRChfAywHzFkuHYFFsXwxcod8JDMPsVGKetd?=
 =?us-ascii?Q?vwdQejzXdrRo0VsQ/XEQ1Jol7f9jbmnBBpaW1ocxRyHVghOhqkaow63Y/quD?=
 =?us-ascii?Q?p1Ld0HfY3wE3nhYsRjpgV6KrX9f0M3wmtWU55gHRBpU36C4C1uCWrd6VpChY?=
 =?us-ascii?Q?om7kFRLiXRgZqF3TL828KS26+vNiIlPp6lfn8+O58gKb+ZgdkjnwbbzlAcIo?=
 =?us-ascii?Q?AyZbJpPC61LbAI3wksutysdGXQ54NdhZpAD5UcKEkDq400KwhnNe3tyzzear?=
 =?us-ascii?Q?KoYqcdedrg90lsqwqUGWmUzCGJEC0DF8bakuYUCyAhzMsTVlDPExQDtLcixl?=
 =?us-ascii?Q?8HeJvTbJMmA5bQsu2MZI72ENrwi7MJ9XvXVv3iKoSEi+z0sTLGeAEcdR5Pxm?=
 =?us-ascii?Q?ejFPhLyxuAI/XACyF8wHWN6wZDPtHI6t4y/lHSvyeiK8WRKONAYep1BNOLSM?=
 =?us-ascii?Q?qjcfIJqaAcR9NrSwcjzk+FZRDoea+nUJ+STx8/4es+qJY46vJkZHaEPY5/T+?=
 =?us-ascii?Q?VSkMPGQtLXWbBaGhNG5uiUHNJzJfdX345FbJ1aqmBgR6P9wP6G9V7vA8kH+f?=
 =?us-ascii?Q?O8c4Tk3ahxQucxY1UilgyJvpRvCihioy+DqTNXwrufsb+Udf1zCoYfYBf9B+?=
 =?us-ascii?Q?9EXNhYUQtcLfCGLq4RyrRiYrhnhqFoFRiiSikxVPcjRi+AKeTlWPjt6dHwu6?=
 =?us-ascii?Q?g6WWnJ8h2uhAmaXyAVX7gqnR8zcJSJ/P7FawmiCTNpXV7DhmI4tXD22Kn5KN?=
 =?us-ascii?Q?2LVJJ1YS1VrTiFcyV3Jsh9/PQ+IDj1MddFu8Jx5Reno5AUGRng8DJCb8Omcq?=
 =?us-ascii?Q?LBe1CCdegfkhvrzJSY1CqZ124F7ahz9dw3zTQ5R3SSllzV9fRt4+M3kX/uAw?=
 =?us-ascii?Q?PUwCFrSnC+sqvt5yHgP3EF4lyvBfIADP4VDQltvAQmhHdRpOAUTqX9tFKsX8?=
 =?us-ascii?Q?VOmhGGlx1duqJv/bxxssUfn1VlGSV/T4oXe+02cQQ1QeT110yicLGyVW1IRT?=
 =?us-ascii?Q?14TRW84tRzeMTKwb0cSvjv0kjMBdKwLT5mTqo0L7rMTs1gWnDibPrqM8Swn8?=
 =?us-ascii?Q?X6GlVy8TfqVR+Oqu28aqWXVG0bHh8rNPDd0Vm0FHPUKpUlRDO5nyjbCnJtD9?=
 =?us-ascii?Q?7jelU04aJWbnOLuE1IfHk2UHZrzs/YK/hoVY2Te0UsO/2c8F?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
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
	CDpiyC4feiMX7z31f/dlUcSoRpE8QSGhz0ptDPgwesyDSCO9ayHDaA6skL429SJKK9+beBvRa1hLZvvUd8BvTtoMOfvEbKR0E9semPToGCtSbCaY2tlUtnEtMoFMqq7dPHObYqhrsncWSVbp9h0f9I8hRn2+zxrVRUUURMGkjX2LwZm2Jj9wTnDWtnCbTBKkPr8SiOiwKUrvnlGu9SdFlTuQBKiDuDSdjJSZ8d0Mn9ogrikokf6QrsQJkq++CnM+2t2WCnXE7RL3fj8aW5azxD4VCvpN5Q3vYAItSttSIfkpvJpi8iSwW1Cq8svgL/iEuWlmy/oNdn/EEObQRClgtg==
X-OriginatorOrg: Dell.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS0PR19MB464661.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 964515ba-bc2c-4ee3-7e38-08df5a75758c
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 06:34:23.9245
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 945c199a-83a2-4e80-9f8c-5a91be5752dd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JC6bdORLcyPot8BdeQb+vvpSJnsB4vGj+jiQkR2vb6Y5CGdcSWefbAVPnLFYal54nmj7v/CC3+QyjwQWZHXm5g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PR19MB997193
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 spamscore=0 lowpriorityscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150025
X-Authority-Analysis: v=2.4 cv=QLn91QLL c=1 sm=1 tr=0 ts=6b20df73 cx=c_pps
 a=Z2e5DKjA+8LiMDv5v6mwwA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=6gNNCFAoQcIphELLPWWu:22
 a=vUAfKriDyi6VqHAKCLgX:22 a=uJ56cNhxHPM0mwbhpz0A:9 a=CjuIK1q_8ugA:10
 a=hlJyneSgMmFPbskH-t2w:22
X-Proofpoint-GUID: jSzVp0JimXcZh0VwYuIpYKMPCrl7Ughz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX26OVuuQ+VEYO
 etT0NeT/ZfL/H6/4gL61mXOhCT4DQob8Z3kARnKFemFegxpki3nnFxPWhnib5pjImhfarIj0am0
 wtYGE9m17XvEsOu0bxnAOP80ObsW3a/nR2FfgKB4xpmPuvnR7t+Tz59G8PDrlQJetOVpf2WNuF8
 ytrxuK/kkXRod4PICFxpbYibOIPR5FkM/Ju/Xck0acyYoJxQQdXXe5NV6HjImu/8sZVFnyE9GNg
 NfrIoJleWKI7ZIWG6Tq750Uk5/+5zTzQ6lO5hkimkBierZfR8KhH+EiRECO+NIHl21z1R4KaW5G
 7TH0At0NeuwYNKjMSZgRppSB8z9bUc31JiDw96ovztotk7/RPbymEQuOtTdRBB+ETLZH6Hun5Rn
 gLliBpbPKeTgWlNUT1KzsHXYnXGsatUPT9Y3A+hhb1QWaBAsmsyiiTvxgmmAdZBcps1sU6EWgDm
 nRrUI8ICRI5+3xTx7zQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfXzTC2n5bTsLoh
 tcMV/Z4gxFr55le1ff7laU8bkGvGUErwrDRlhEURwwBYOVmlHt3qlQAUh+t2huqxgD5qc99ElC/
 5/ULp/fNXG8O8xMlJKCmUMeKNrdWA7s=
X-Proofpoint-ORIG-GUID: jSzVp0JimXcZh0VwYuIpYKMPCrl7Ughz
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0 clxscore=1011 bulkscore=0 phishscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150025

The use case is to have MAC address preconfigured at the system level by th=
e machine owner or corporate administrator to enforce a managed MAC address=
 within the corporate network. We do not expect users to easily opt-out of =
this configuration, which is why the implementation is at the kernel level.

Crag


Internal Use - Confidential
