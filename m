Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682646;
	b=WlqfbTKfFFwLw/p7zheMn2f42rWoSULH4+z+RidaWfQPT4ZwbgHwogSYGf3Y/qqLS0+Z
	 UbCq5jyMgQRol+6edBFjsdte5u68qd+QkSdK/MpoRBi8fmw0UxYW4If0Z1Cad2zNy4k2O
	 GEhyu+IFXZopnyo2Yzphvv0WE7hLFGsdnzrv45UWEk4/wGHuwNJFkLvpDIvHWR6c2W/n0
	 q35y77x7KaTHDnBgtwiW08nFA9zLe7UOZoEAyfWVEi8I5ItiOxh3TQtPI53I6gCpKB+EZ
	 4PrFhrS/pZkGe5BnyqFDf7ArZdD3uTWFR+Og0jcm6yjJ8q7hAsvM+HCA7edmLzgeOFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682646;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=F4bfguHJTrMNU55TWiANLWsbwMF1SQ/7yIH7CJAhnUU=;
	b=0KCA4rHRIlqm/01zByVFB8HSJI4A6Yd3XdQQfkEt2sQu3fV6TvP+bJP6FYF7IwY5+Swq
	 OHhriE3KGS1qF8X3y8GHQmEbdGCBA+3HvVCfNZUzld1luz+AH35gswkDV3BMRxMMJZVsP
	 WimXToCrYvH+51jXsyE29+ip1pJPOF5NUOiBahSEdjPecLFHlDJ+CdstSc1OMNrLB08u9
	 FeQlAqyTZ/2aIpjN+TLTRUgEogX5yiu5idluMY3nJmq2X6D6q6B+TxT1g0YMox+HqOWXw
	 OuR6hAUBU3zKaJXOK98EXksQxoN0LI81YrNF87An5jc/8m485L+2sL61oonqA0LVA/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="ihpm4L/R";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.29
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011029.outbound.protection.outlook.com [40.93.194.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D92606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 22:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9D92606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ihpm4L/R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zKgBtQxQp2L69jRfoqBfO3gH/sBuh+J1KLuhWM666bDAKRpW331WsFU3jndoxO7dt8MlN5FYV0x2tQralz6t6ZdVRco6sw0cDIZnqK4UTuMD7C/g8AJ+e29YTtozwHp4GspzWphf+OlAsp7aIkg3JHTpz30km3vxVEbLJSDVidCb5Jzg8pIWNIiT6bxaKEwPNfT5g8p1D2h5UhwSH2K1+38crn9VX3OdLR2Au+QLVdpUC3SXnSvJ83FJ6BDwM7HoIvJ9p0leLuZQiqdjjQKuAEIao4FI9zM/ZPV+yEeZdVJgvuMtGrkU5LjB316OVkzbIxvxSaQ4j0KPMQ/Aj5kRQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F4bfguHJTrMNU55TWiANLWsbwMF1SQ/7yIH7CJAhnUU=;
 b=IXcbQp4WvqYLqGEH+X95CTkNLF+FdqLgMaB9R1P7fZMzPaSf/dpS4xm6G+67vEtpSFwUPiEDd0iTTeobTGG0pFiShRTZLATRterQPmKarpNzWHbKLke7q/BIUkPnNEeF2+PPScFGmpivTC0c1j23nnKiIOZoBRBJBoL77pSOxtNdsKe4V1dUUJz1ywA15T58CQ5F4Q008Cki/4gcVO1TZJ8k4nMvpZiYW62AJGVC8XmeGa3aNkGkACTPQX4lS7WZEdXnabDbC3YJyHfamaXl0CDILYRD32uyqVvRcYQFXnAl/KdYxBxzhgWgzjeFUm7VMcOuAx7DpXBvAJR6W4I7gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F4bfguHJTrMNU55TWiANLWsbwMF1SQ/7yIH7CJAhnUU=;
 b=ihpm4L/RAEQyzkvVtEV5cNRLYOVdNyDTqyhE3ctJyhpZjmGF+MChc+IPOUWkmkrgCO4lutV3+0mdEet5F1r5gXFiig2rUO1FcqOcc+6M/PQcRcOEiK8H0nivxgGriI3xedN8WY7elxG3hcfhVV/PgzkVGl4pkE8aaSGIRgLgl+cyA9VKARYtIythKynZ88vAEc0kcMBoeHPjG19CL2PebycoyRCLM+QAyz+ufAn7zwc1aOwcVFOFtF0oEOezhfwS66qad5PnzYsGfnc5zfThmP6cGZAC85/fQRXsPyuQc1wekdg4xQRuB7nY3G/26CI7CalIbrcsWaMux3CYJpcx6A==
Received: from SJ0PR12MB8113.namprd12.prod.outlook.com (2603:10b6:a03:4e0::20)
 by DM6PR12MB4122.namprd12.prod.outlook.com (2603:10b6:5:214::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 22:30:42 +0000
Received: from SJ0PR12MB8113.namprd12.prod.outlook.com
 ([fe80::fe5b:a71d:fca1:fadb]) by SJ0PR12MB8113.namprd12.prod.outlook.com
 ([fe80::fe5b:a71d:fca1:fadb%4]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 22:30:41 +0000
From: David Thompson <davthompson@nvidia.com>
To: yusuhao <ryusoohow@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Liming Sun <limings@nvidia.com>, Asmaa Mnebhi
	<asmaa@nvidia.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	yusuhao <2025461029@korea.edu>
Subject: RE: [PATCH net] mlxbf_gige: propagate IRQ lookup errors
Thread-Topic: [PATCH net] mlxbf_gige: propagate IRQ lookup errors
Thread-Index: AQHdhKrtZQiAmtSzUkyB3odKHb2l07dSK7ng
Date: Mon, 7 Dec 2026 22:30:41 +0000
Message-ID:
 <SJ0PR12MB81133EC3EDE4222FD7BAD1F1C7572@SJ0PR12MB8113.namprd12.prod.outlook.com>
References: <179646975038.118578.13289418743188183076@gmail.com>
In-Reply-To: <179646975038.118578.13289418743188183076@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR12MB8113:EE_|DM6PR12MB4122:EE_
x-ms-office365-filtering-correlation-id: 44680007-7db2-4ed3-2bb8-08df54b1ba18
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|5023799004|11063799006|261009223027099003|38070700021|18002099003|22082099003|261028144727099003|260925021911599003|260925021311599003|260925022911599003|10067099003|56012099006|261021121427099003|261026140227099003|261102123227099003|261022075727099003|261022105027099003;
x-microsoft-antispam-message-info:
 LaQmTvgHxfrnVuHXcy3ymWvQFb5yYITO2Gf9fAiJYFSiEU3vDOldZKxSBgMPsaSrYcuNBg0mRUNzUHR8xlSxIUdnNREr5eCp8tYuFTXC/gEejr8QwsH8jRjKb8SyVjJXpxw/Kz6l2mMpUVU6ecka0GfxJ3SgNGzhyMjBxMaEc4bozzKmAY1xv2mvb57Mp6lGUHcrfxUb7wsUN7xdnP3hhST03LkQbspQ0kXi9573R4BJxeHWUPpPbr9Zdf1F3Gh3q/85W2qSiymkyCau42MOx+2AHae/XyJfQJ0Y0dpGa3yECQbO29cxaEK8p5/dJ4Tw7XGyVG/zUHVpNFTfV9rkM9Liy56k30nLdcBqO1F2X1OHujk64iEFnbUCmlmeKtk7Qrl8Gm1+xIsu7S5FYez9mLnQ8B45M7jG8tOTAJJMVeY9Jm7eIpyIqDfwMi2LMC2cYMtZR9ruFw1hAtxTSdvUa8S5CIdShXMiJ8dtt30w6rH914Rojd6aH/YDu34SR4SUPGQEhphH5dQiceQBga3eHTzGAXjIeMUAykBL9/sIdXR+W450y3nznvqORMcSlgh//pF642VP95URtdO4GC4V8yOAcKEgI2liDUXOSkmQwDhGMZZxYZz3MgEOYEv1DMcPLJhY0JfX656ReYNKNodhnTC6Gwns0pT9yk0AVe12jt7LOFMuEoPHZQ1Xifm3WMgPZUimJZeqOfFjrNv9TYX84KnCVFd0h2tMUjkoBqcd+3w=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR12MB8113.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(5023799004)(11063799006)(261009223027099003)(38070700021)(18002099003)(22082099003)(261028144727099003)(260925021911599003)(260925021311599003)(260925022911599003)(10067099003)(56012099006)(261021121427099003)(261026140227099003)(261102123227099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?M2pOUjRqei8yeEdGM1hHM3YyWFpxRE1jTTNMQ2hvY1pxc0tJWk04K0UwOTdD?=
 =?utf-8?B?cWN0SzlLRmxOdUVJRm11cllmWWxyZkd5YnBjc2EvZHF2YlA1YkVXRmRWQUgy?=
 =?utf-8?B?RnNhWW1IUXl2OU96SVg5MHB2ckd4M1c0S0RGMi85aWUyZndZWnhvSENvNXA2?=
 =?utf-8?B?UFpQdjdzRzcrWjZaRm5iaWZyczFlU2FaRWxHOHVKL2VENjNoYTJPQ0ZlS2ww?=
 =?utf-8?B?QkFaQ2RxM1FaSnNYSE9lanIrRFVyRnlHbW9PalVmL0VKU1VjOEJtSmxRM2ls?=
 =?utf-8?B?cTk4NzJUNzQ5ZUVSNVB3U0ZWOU5YaDFnWERHTVRSdkt6REs0cENQNVp2RjRo?=
 =?utf-8?B?bnFvWkNzRWowSXE2RzB3ellrUXJCeDFINmJaWGkvVW92eGdZVTdzKzBDeUlB?=
 =?utf-8?B?V0FrTTRZQ3VYUGVNNmRHaTRZcFNiakpWRVoyUWVrNWI1Lzh1Zzk1eE1Demhh?=
 =?utf-8?B?amdFbmRvYkNXMlhKUS91Uk9rczZsV3pQemoxanpJVER5bndjR2lWTGsxK0No?=
 =?utf-8?B?Z2tSeFBZYlNHOG0wdFhEOUhsTnBJVkFaandZdksreXRXUDVKaS95TGFUVmdL?=
 =?utf-8?B?eHptNnBobmZHUlpVZ1JRUk8wQUJFKzZucld0U0NFRU9TQ2U2TmdFZzFteTJL?=
 =?utf-8?B?N0VCUXBPdzY2TDFkcG9WNkZHVXJSS0h2dVBvV1QzK2t6UWNVYkJta2NUclJH?=
 =?utf-8?B?NHJ5Wk5wOEdDNkFMdWV3WSsyL1lOWHFuakp4TFBEUTdpS2lzMmxSZU1ZNG5M?=
 =?utf-8?B?cVFZajQ0NE83L1RDQXU5enJtLzdaZlZIVi91TDJCVE84SUFEZDV3SDlOcWhY?=
 =?utf-8?B?czRoU1VETFZsNmo3NG5RQm8vNVNJRHZuV0JjTzFZUzZLQW41SlBudG5rTVcz?=
 =?utf-8?B?RHZzczJzdUpKV0MycldCN1RTdEJMWnZZYVVsdlBJUzNYNWdyRU5tZ0hUQUtD?=
 =?utf-8?B?ek1HNkVMaXJDYTgzY3VxMEhvTlU4cExINXBDT3FiaDF2M0ZkdDVRUW50YmNO?=
 =?utf-8?B?eTRZNGxMTDJObzJiSkpQaEk4dVVKd2ZXekZ5MllzMFdCU3RWVmxCcjhkRDJk?=
 =?utf-8?B?YzRNdTBxRlc0ZFdVSndwcjBJSGl2VklBSGl2VDhLZTV5RTZBRUVTakZrdWNH?=
 =?utf-8?B?RlQ5NTRFQ0xVOE4ramxrTG8yVFByZ0J1MU9oTEZIenFnOTdIRU91VGloU01K?=
 =?utf-8?B?UVVIKzZ3N3Q1TmgwSVoxa1ljVFFlT1V0QXdMTkp3SkJPTEFVL3lwRDF6UGMx?=
 =?utf-8?B?UUdLSktKdTlWZVdjMFZVMFlWUXF2cEdnaWpJNDNYUTBsb3YvYkpITmN2L29V?=
 =?utf-8?B?c0dWNnFoSlJpQTZsNXhoQUpncWltVXFpRXZhNmQvY05Jc05EN3FDTXhPS0xw?=
 =?utf-8?B?S1Fyc2FHVE4zdEFPRld6N2l2a1NLK0RKbW5HK1F5bExjNldLbUJDUzZWTWpq?=
 =?utf-8?B?ODUzc2l4VkM3NW9MZTZZZDlFU3hNVWVDQ2FQU3VLai9JSW1xM1B3R25aUXVJ?=
 =?utf-8?B?TFJOcko0WXdmQ2paQ2Z5ZmVuSGtyWkZzMi81RCtXaGhoSnZVMEV2NEg1Zjc3?=
 =?utf-8?B?TUp5ZDdRNndLajQvM25JQUl6MXBUUHpyakRDR2s1Q1FJMDRjTFFzeGJWeUpq?=
 =?utf-8?B?WmtPSExlNHJWWUFNKzJienA1S0xQZTNxcW9QSlAzM3lZYzc3V1pwaVk1dEcr?=
 =?utf-8?B?by9LQVlCU0xFem9pVkhhRURyNXA3dHFCakpwelY0TjU2c3YzVzRqR2FMYWVV?=
 =?utf-8?B?d1ZtV1dwZkFTTmlpaXRpdXorWUZSRmdpMXVuRVFLK014cVhXZDFiZmM1anhB?=
 =?utf-8?B?Zm1MTGFFeG1YWW5kZWE0L3ZSYXZraXlQMnhCQlk5L2UxSFdGb3NmRytuYncy?=
 =?utf-8?B?WkJ3SkxobHJ3QUlsS3dhUEovYUg0YThHV2xBc0htbVd6MWk1ZHNFTEMrdWJr?=
 =?utf-8?B?QXpHUkFZaEhlVW0zeHoxQ3ArZUtuYkpXREZKbGM3cC84dXFTaDhVQ25HM0c2?=
 =?utf-8?B?VFJ0TWdwdlhTZE5ZaDhocWRrUXlTL0w5anQrMWEzTDkxaDd0UmN1N3hFQi9Y?=
 =?utf-8?B?UndlTVNhaTdkd1NBelBraFFSZStpR1dtUlJEVSt2MG5ROE9haHhKL2Z1TmdQ?=
 =?utf-8?B?OVNkVlA0RkIwNXlSNkk4NzVITHRGYmxvb3plNndTYU5RTzVUWU85UlR0dkhT?=
 =?utf-8?B?alFOOXRrczM3RDJ1SE85ZGIydmRXY1JUdEQ4RVFvVGp0RFRpR3UwUDBEOWo1?=
 =?utf-8?B?cTQ5TWhpOVVWVDJudXRhYXdQRjhMNVBkeFZxWkZNUFU4a2F3bUs1UVcwV0ZT?=
 =?utf-8?B?R1NhT1lPaWF0WjhKUk44Q2Z4amVlTTdyL1IwaE9LRXpqR1daTEdkdz09?=
Content-Type: text/plain; charset="utf-8"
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
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB8113.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44680007-7db2-4ed3-2bb8-08df54b1ba18
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 22:30:41.7131
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ynlvjdK7jVv1m4uUKXxgXWWzGU/yNrr9/F47MHu7uyBO17JNa1EYQruw2HvV7xn8Kz/QT10DGyBhbRROhckX2w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4122

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiB5dXN1aGFvIDxyeXVzb29ob3dA
Z21haWwuY29tPg0KPiBTZW50OiBTYXR1cmRheSwgRGVjZW1iZXIgNSwgMjAyNiA2OjIzIEFNDQo+
IFRvOiBBbmRyZXcgTHVubiA8YW5kcmV3K25ldGRldkBsdW5uLmNoPg0KPiBDYzogRGF2aWQgUy4g
TWlsbGVyIDxkYXZlbUBkYXZlbWxvZnQubmV0PjsgRXJpYyBEdW1hemV0DQo+IDxlZHVtYXpldEBr
ZXJuZWwub3JnPjsgSmFrdWIgS2ljaW5za2kgPGt1YmFAa2VybmVsLm9yZz47IFBhb2xvIEFiZW5p
DQo+IDxwYWJlbmlAcmVkaGF0LmNvbT47IERhdmlkIFRob21wc29uIDxkYXZ0aG9tcHNvbkBudmlk
aWEuY29tPjsgTGltaW5nDQo+IFN1biA8bGltaW5nc0BudmlkaWEuY29tPjsgQXNtYWEgTW5lYmhp
IDxhc21hYUBudmlkaWEuY29tPjsNCj4gbmV0ZGV2QHZnZXIua2VybmVsLm9yZzsgeXVzdWhhbyA8
MjAyNTQ2MTAyOUBrb3JlYS5lZHU+DQo+IFN1YmplY3Q6IFtQQVRDSCBuZXRdIG1seGJmX2dpZ2U6
IHByb3BhZ2F0ZSBJUlEgbG9va3VwIGVycm9ycw0KPiANCj4gRnJvbTogeXVzdWhhbyA8MjAyNTQ2
MTAyOUBrb3JlYS5lZHU+DQo+IA0KPiBwbGF0Zm9ybV9nZXRfaXJxKCkgY2FuIHJldHVybiBhbiBl
cnJvciB3aGVuIGFuIGludGVycnVwdCBwcm92aWRlciBpcyBub3QgcmVhZHkuDQo+IFRoZSBwcm9i
ZSBzdG9yZXMgYWxsIHRocmVlIGludGVycnVwdCBsb29rdXAgcmVzdWx0cyBhbmQgbGF0ZXIgcGFz
c2VzIHRoZW0gdG8NCj4gcmVxdWVzdF9pcnEoKSwgd2hpY2ggaGlkZXMgYSBuZWdhdGl2ZSBsb29r
dXAgZXJyb3IgYXMgYW4gaW52YWxpZCBJUlEgbnVtYmVyLg0KPiANCj4gQ2hlY2sgZWFjaCBJUlEg
bG9va3VwIGFuZCByZXR1cm4gaXRzIGVycm9yIGJlZm9yZSBjb250aW51aW5nIHRoZSBwcm9iZS4N
Cj4gDQo+IEFuIEFJIGNvZGluZyBhc3Npc3RhbnQgaWRlbnRpZmllZCB0aGUgdW5jaGVja2VkIHJl
dHVybnMgZHVyaW5nIHNvdXJjZSByZXZpZXcNCj4gYW5kIGRyYWZ0ZWQgdGhlIGZpeCBhbmQgY2hh
bmdlbG9nLg0KPiANCj4gRml4ZXM6IGY5MmUxODY5ZDc0ZSAoIkFkZCBNZWxsYW5veCBCbHVlRmll
bGQgR2lnYWJpdCBFdGhlcm5ldCBkcml2ZXIiKQ0KPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9y
Zw0KPiBTaWduZWQtb2ZmLWJ5OiB5dXN1aGFvIDwyMDI1NDYxMDI5QGtvcmVhLmVkdT4NCj4gLS0t
DQo+ICAuLi4vZXRoZXJuZXQvbWVsbGFub3gvbWx4YmZfZ2lnZS9tbHhiZl9naWdlX21haW4uYyB8
IDE0ICsrKysrKysrKysrKysrDQo+ICAxIGZpbGUgY2hhbmdlZCwgMTQgaW5zZXJ0aW9ucygrKQ0K
PiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L21lbGxhbm94L21seGJmX2dp
Z2UvbWx4YmZfZ2lnZV9tYWluLmMNCj4gYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9t
bHhiZl9naWdlL21seGJmX2dpZ2VfbWFpbi5jDQo+IGluZGV4IGQxZjhhNzJjYWU1My4uZmUyMjVi
N2IzYzZkIDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9tbHhi
Zl9naWdlL21seGJmX2dpZ2VfbWFpbi5jDQo+ICsrKyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L21l
bGxhbm94L21seGJmX2dpZ2UvbWx4YmZfZ2lnZV9tYWluLmMNCj4gQEAgLTQ1Myw4ICs0NTMsMjIg
QEAgc3RhdGljIGludCBtbHhiZl9naWdlX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UNCj4g
KnBkZXYpDQo+ICAJfQ0KPiANCj4gIAlwcml2LT5lcnJvcl9pcnEgPSBwbGF0Zm9ybV9nZXRfaXJx
KHBkZXYsDQo+IE1MWEJGX0dJR0VfRVJST1JfSU5UUl9JRFgpOw0KPiArCWlmIChwcml2LT5lcnJv
cl9pcnEgPCAwKSB7DQo+ICsJCWVyciA9IHByaXYtPmVycm9yX2lycTsNCj4gKwkJZ290byBvdXQ7
DQo+ICsJfQ0KPiArDQo+ICAJcHJpdi0+cnhfaXJxID0gcGxhdGZvcm1fZ2V0X2lycShwZGV2LA0K
PiBNTFhCRl9HSUdFX1JFQ0VJVkVfUEtUX0lOVFJfSURYKTsNCj4gKwlpZiAocHJpdi0+cnhfaXJx
IDwgMCkgew0KPiArCQllcnIgPSBwcml2LT5yeF9pcnE7DQo+ICsJCWdvdG8gb3V0Ow0KPiArCX0N
Cj4gKw0KPiAgCXByaXYtPmxsdV9wbHVfaXJxID0gcGxhdGZvcm1fZ2V0X2lycShwZGV2LA0KPiBN
TFhCRl9HSUdFX0xMVV9QTFVfSU5UUl9JRFgpOw0KPiArCWlmIChwcml2LT5sbHVfcGx1X2lycSA8
IDApIHsNCj4gKwkJZXJyID0gcHJpdi0+bGx1X3BsdV9pcnE7DQo+ICsJCWdvdG8gb3V0Ow0KPiAr
CX0NCj4gDQo+ICAJcGh5X2lycSA9IGFjcGlfZGV2X2dwaW9faXJxX2dldF9ieShBQ1BJX0NPTVBB
TklPTigmcGRldi0+ZGV2KSwNCj4gInBoeSIsIDApOw0KPiAgCWlmIChwaHlfaXJxID09IC1FUFJP
QkVfREVGRVIpIHsNCj4gLS0NCj4gMi41Ni4wDQoNClRoYW5rcyBmb3IgdGhlIHBhdGNoLiBMb29r
cyBnb29kIHRvIG1lLg0KDQpSZXZpZXdlZC1ieTogRGF2aWQgVGhvbXBzb24gPGRhdnRob21wc29u
QG52aWRpYS5jb20+DQoNCg==
