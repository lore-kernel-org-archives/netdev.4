Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.142.93
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153184;
	b=yMlrhzP0aKsNcC8yjIc11oeMEghuDUVQVjzizuCOxHPK153R02YlROOh8ON3sW8hSNk1
	 GabKu8tOhr2Vg0d05lI0+lGOi/d/HL2j0rRsdRcnhvEInINzvbseZjmt5XCWhPNl+C2c5
	 TgKox0Z1hWrO+FOGWt62YZvwKqqiftt/uMW3qOuBS8nLvtdP1krglSWQldp971/XkOPtg
	 sGTKIH7ft6IKXrFPxAgnG7P512AYhgST1tcR2VOpvR+07FKZ9q8699a75SKuhjx4exGbs
	 3UoWMy1z1ct/2tcakdRtQhiChvnWFpZDCA1Ix3YfrE4aybjpSU8V0DNi1wBVOguN7jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153184;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-PHdr:IronPort-Data:IronPort-HdrOrdr:
	 X-Talos-CUID:X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:Received:
	 Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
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
	 X-Outbound-Client-TLS:X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=s1+BXHDWlWNQF0zJEkaeuSdIR05NnE5gQVzV5aEDGV4=;
	b=wb7qVMKboLzj4lD9LyhizUGv14PvaupXsa5egSJz1Dmgz8M3QaKBTZsbNsOXMTIHH9pN
	 BAWUd2QQES3Koc9IENFEjXlmGY0xJ1efntlvGhMhQOdgQFSjOcsDpPMDtB2ea49rKLXLY
	 h/yPR9b4XOQJv+LACM1dPHutCCDeB7TP3VmEY2+EVZgi1IH0mVA7McBrKznPOjAux1GDy
	 GXK7PuzRe71mYf5FssOu47A2vzfBVV/VaQC4NTLkOn8+hQ7d2Jxn4YJH47XTq6pRfPDnW
	 Zzjdql+IbDScMnDLZYpd3o8nnE+m907+077cbL+7/dG/vQtPQdRkPJbx5HmcV7AV6Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=eQvrWh2I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.142.93
Received: from alln-iport-6.cisco.com (alln-iport-6.cisco.com [173.37.142.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017A8606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 19:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 017A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=eQvrWh2I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=862; q=dns/txt;
  s=iport01; t=1796153184; x=1797362784;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=s1+BXHDWlWNQF0zJEkaeuSdIR05NnE5gQVzV5aEDGV4=;
  b=eQvrWh2ImE8JD4CUQl/07yH2/EUqTr+LDFTkQxUSZpCPCXRuH8pvOLAI
   FX3l6iW+YLPGmiRppG1l92qghQB+HwHp9x1HC2XF6zrl8PDGf8hywOyW+
   EzZmCTDOnGHAxtQPdt6+Tzhg885KtYaokFrDD3xInERRzwUJ7qiPHL4q7
   aZJdUupb39RrbwzrME5X057pJEpY5IUJf96q1Ll8Jh2SY26r78Um2h5bJ
   jt49ooNLm4p618V1pv98m+pk/yopzHdwyr4GdrYSxI3lGyl7v56FL7s2k
   IeYCaLJf+2/X6i3o/MqMne3TarcDxvOTBU4nS4wOc1fM4G5NIqV24MMUl
   A==;
X-CSE-ConnectionGUID: iQaGpu1sR6mB8s+NwW30UA==
X-CSE-MsgGUID: Q+nziN8tQVqWaOUru83ZVQ==
X-IPAS-Result: =?us-ascii?q?A0CeAwAlHg9r/5EQJK1aHgEBCxIMZYEgC4FuU4IcEohuA?=
 =?us-ascii?q?4UriHqRVIsRgUiBfg8BAQEPUQQBAYUFAo4jAiY0CQ4BAgQDAgMBAQEBAQEBA?=
 =?us-ascii?q?QEBAQEKAQEFAQEBAgEHBYEOE4ZQDJAVFig/EgE+QScEDg0ahVUDAQKvKXMCi?=
 =?us-ascii?q?h14gTSBAeA9FYE4iGIBhjKERicbgUlEgVeCOW+ERYQUgjAEgy6ZPYFKeCwBV?=
 =?us-ascii?q?RMXCwcFgWgDKi8tMjwyHYEjOxcvWBsGBYEcgR6BEoEDW4ErJl0BIYEGgXYCg?=
 =?us-ascii?q?lGCAAIBRkEOB0VTCSU+BRJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVhCAIND?=
 =?us-ascii?q?HI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQptPTcVGQMEgTUFlmpzPC2BI?=
 =?us-ascii?q?ASBMDsPApZAsCIKhCKiFReEBKZvLphaI4I2oRwLDQGFDgIEAgQFAhEBAQaBa?=
 =?us-ascii?q?DyBWXAVgyNSGQ+OYNF+gTcCBwIHDgMLkWotgVEBAQ?=
IronPort-PHdr: A9a23:ry7vvRxpMc2cN1XXCzPsngc9DxPP8539OgoTr50/hK0LKOKo/o/pO
 wrU4vA+xFPKXICO8/tfkKKWqKHvX2Uc/IyM+G4Pap1CVhIJyI0WkgUsDdTDCBjTJ//xZCt8F
 8NHPGI=
IronPort-Data: A9a23:2+HMaKjnoScA3A4khvh8XOciX161LxEKZh0ujC45NGQN5FlHY01je
 htvW22FOfiJY2b0fo8gPYSy9xhQ7JOAytUwHgJlpStjQihjpJueD7x1DKtf0wB+jyHnZBg6h
 ynLQoCYdKjYdleF+FHwdOCn/SMhvU2xbuKUIPbePSxsThNTRi4kiBZy88Y0mYcAbeKRW2thg
 vus5ZeAULOZ82QsaDxNsfra8EkHUMna4Vv0gHRvPZing3eG/5UlJMp3Db28KXL+Xr5VEoaSL
 87fzKu093/u5BwkDNWoiN7TKiXmlZaLYGBiIlIPM0STqkAqSh4ai87XB9JAAatjsAhlqvgqo
 Dl7WTNcfi9yVkHEsLx1vxC1iEiSN4UekFPMCSDXXcB+UyQqflO0q8iCAn3aMqUZw+9YGXwX7
 sZGLRpddVOlmN3tmI+SH7wEasQLdKEHPasWvnVmiDWcBvE8TNWbE+PB5MRT23E7gcUm8fT2P
 pVCL2ExKk2eJUQTZz/7C7pm9AusrmLifz1Rski9rqss6G+Vxwt0uFToGIuMIYDWGpkLwy50o
 Er/vGLrAzdKKOWh0AWM1U+2m7+Urx3CDdd6+LqQs6QCbEeo7moeFBEbS3OlrvSjzE2zQdRSL
 woT4CVGkEQp3EWvSt+4W1izp2SJ+0ZMHdFRCOY9rgqKz8I4/jqkO4TNdRYYAPQOv84tTjts3
 ViM9+4FzxQ12FFJYRpxLoupkA4=
IronPort-HdrOrdr: A9a23:Zqp9E6gRMaP+aDXHmEjMCZuJw3BQX8l23DAbv31ZSRFFG/FwyP
 re/8jzhCWVtN9OYhAdcIi7SdW9qBPnmaKc4eEqTNGftXrdyRSVxeZZnMbfKlzbamfDH4FmpN
 1dmsRFebnN5DtB/IrHCWuDYqsdKbC8mcjC65a9vhJQpGpRGthdBnJCe32m+zpNNXF77PQCZf
 2hz/sCjQCNPV4QacO2DGQEWe/sm/3n/aiNXTc2QzQcxE2rlz2H1J7WeiL04j4uFx9fy7Yr9m
 bI1zf++riitP+DzBrd3X/47phdmtfto+EzS/BkjPJ7FhzcziKTIKhxUbyLuz445Mu17kwxrd
 XKqxA8e+xu9nL4ZAiO0FrQ8jil9Axrx27pyFeej3emi9f+XigGB81Igp8cWgfF6nAnoMp33M
 twriKkXttsfFD9dRbGlp31viJR5w6JSL0Z4KkuZklkIMkjgXlq3MoiFQ1uYc499WnBmf4a+a
 FVfbDhDbBtAB2nRkGcmHVzy9qxWXl2NBKHTk8e/vGx6VFt7ShEJ49y/r1Eop/Gn6hNEKVs9q
 DKNL9lm6pJSdJTZaVhBP0ZSc/yEWDVRwnQWVjiaGgPOZt3TE4lkaSHlokd9aWvYtgF3ZEykJ
 POXBdRsnMzYVvnDYmL0IdQ+h7ATW2hVXC1o/surKRRq/n5Xv7mICeDQFchn4+ppOgeGNTSX7
 K2NIhNC/HuIGPyEcJC3hH4WZNVNX4COfdl8uoTShaLuIbGO4fqvuvUfLLaI6fsCy8tXiflDn
 4KTFHIVbF9B4CQKwrFaTTqKgHQkxbEjOJN+YDhjpsu9LQ=
X-Talos-CUID: 9a23:2hCFEG4+e1xY99aArtss9XcdNdg4K2bnknL6c1T7L3lWE+WoYArF
X-Talos-MUID: =?us-ascii?q?9a23=3AOK7rnw0w8QXbJeGfJdLXaRGbeDUj2ueoGkErwYk?=
 =?us-ascii?q?/hdC7PAtNISrN1waJe9py?=
X-IronPort-Anti-Spam-Filtered: true
Received: from alln-l-core-08.cisco.com ([173.36.16.145])
  by alln-iport-6.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 19:26:17 +0000
Received: from alln-opgw-2.cisco.com (alln-opgw-2.cisco.com [173.37.147.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-08.cisco.com (Postfix) with ESMTPS id 69CB41800020F
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 19:26:17 +0000 (GMT)
X-CSE-ConnectionGUID: WzGi6UkhRGqlx3EyXZRG9A==
X-CSE-MsgGUID: HfoXWF5UT7mJ5t8MadaRqw==
Authentication-Results: alln-opgw-2.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.27,245,1787011200"; 
   d="scan'208";a="69135321"
Received: from mail-westcentralusazon11013035.outbound.protection.outlook.com (HELO CY3PR05CU001.outbound.protection.outlook.com) ([40.93.201.35])
  by alln-opgw-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 19:26:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oYpoRar3qAf3WTXYP8MjdBq0Io+nfFjspyFnLPK12v5BrEoIYHD9MCvRdWD5qQFEsrNAR156834pFOtTynwVlvxs71fpoaZtsBje+pbURFFpQR5W8SSSwGWX6juGwf/O7nkOIgCI/Wtc5Fp9leYrGiq6+IZ9Z+1taOZmwEKsX3horfjE52vYiXGWd4QdZ2MpQVq47g7k15OW8GlXqFBg9poQLGrIkP2vMJuDUDRlMcxFPzDfbhiwhzrnOY5J6Xj4tRZrcMUBfccylhasAAJkOCQTkdNJMXCk2b0b+442HiJN5DT7PkzHCmGDCSEMcyzDebDrKD+kFTrh7lDDuLXcCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s1+BXHDWlWNQF0zJEkaeuSdIR05NnE5gQVzV5aEDGV4=;
 b=WgHGRbFY9B5aCJzmKy6IsoBy1NYSnWQhUxl1OAKofz/Jl/jQwH84jguC2JGnELQihC9B1Z7PMAEm8uTF4Xs0/6aFDVnka2TLxy+aYcxKmOOhsidFEJhNSe+75Zww8nRvkiBQcNHbYmoRAjUO73VV8Bgbju+uewTCQrmU3hF8NPT6Fuo4J7QQFf29C/zEdsmYkVb5c2d9Z0Rep6599zEgWNgSgBtygjuK0M+/t+2+OxiwkgrzkhQ2eLZDTRI1aE/EWNyFjyGpneNHHuf0BFSyjVA8k9jayJ1PomUE0MiI942c5reIh12LF1yHHcW2l14yUGe6BA8Apf8Wf2So+cmc/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from DM3PPFF28037229.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f5f) by DS6PR11MB180335.namprd11.prod.outlook.com
 (2603:10b6:8:521::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 19:26:15 +0000
Received: from DM3PPFF28037229.namprd11.prod.outlook.com
 ([fe80::7349:8793:9820:2837]) by DM3PPFF28037229.namprd11.prod.outlook.com
 ([fe80::7349:8793:9820:2837%3]) with mapi id 15.21.0662.004; Tue, 1 Dec 2026
 19:26:15 +0000
From: "Sudharsan Rajagopalan (sudharr)" <sudharr@cisco.com>
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>
CC: "davem@davemloft.net" <davem@davemloft.net>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "willemb@google.com"
	<willemb@google.com>, "horms@kernel.org" <horms@kernel.org>,
	"idosch@nvidia.com" <idosch@nvidia.com>
Subject: [PATCH net] neighbour: Validate neighbor state and address before
 setting extern_valid
Thread-Topic: [PATCH net] neighbour: Validate neighbor state and address
 before setting extern_valid
Thread-Index: AQHdgcnUnbOQ7eXqmEKJ0viXHXwvVw==
Date: Tue, 1 Dec 2026 19:26:15 +0000
Message-ID:
 <DM3PPFF2803722944305D6F6A85C5D790A6AB4D2@DM3PPFF28037229.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPFF28037229:EE_|DS6PR11MB180335:EE_
x-ms-office365-filtering-correlation-id: 3f52fda4-47ff-4ab1-d0e3-08df4fe0f77c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|11063799006|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info:
 8vR1iS1m35MQGV+x2sNj1AM7iWoGZNHk5RC+ZrE2t3o27TEt3RWUGQKdv3S2GCHXTU8b8xGs4oO2bNlYf37HKyx5npH4+sQQEjVu5ZD/2/7sAkMBG3kVOK+JRFB7b326pWauncxWjbJb9wB/oRjZRBluvBAAAw9oKmk8V6N7fwwQJ/uEP/WL4lz/VB3opGJkNtee0gNgTdhawYCiZH4usvTDGGxaJKyBEJOHDiKxVC1ZdvaEnqtQzWCbqx45odmiW79+uiyszZa8mcPxer313+iwNaqRKS7Zaa3rXSvXuQXyK67xK3HwATlR6/L6aqOVjk22zlL0dRLnQ8EIYO6wUJr6+HeWKdGL6Yq2JdvHKWPEyXbDMBH1tiX4YervMRVlO1i89SAnZsf2nz6uJ6jbMSlN1zzOEbscVvQUtSD9wnQlhkZps2ER1NkO8h+DI1c+IbQHlw2V8EQu4cSKNBeAwS4guJPrvT8bluUvC6i/zh2o/WJWRsMs/EujL2texbSIhbD2ezio57ioV7vY7sGZL2kJCnHj6cjWmkt+u4Vr7rcXj62ea93YQrCDZxsXtTi7aVwdzbNtD9bim8f5TU0D+FgRxR1O8BSMp1Bs382gO1XKx42yv8QVjJ22BfcRd3SDasjvca+X16RA/wzezezMTgoVVaxhgzbGtqIr5Lug06gR9cRHCzUv9uoU8GshaiEXfW1L8ckctdofOqpvXrejB3gx3ibp8/YG4EdcdfyXyAU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPFF28037229.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(11063799006)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?AfEVSpizUI0s4jrc4eNY6jRmJCOaVk9Ho7RGO79RlE25Jx6M1tKQsx2UC+lO?=
 =?us-ascii?Q?2guzc5luloVjwFlNqOMSog/Ad3ghYzugKVLvsm/yXpFy148IzMiF43mbOps1?=
 =?us-ascii?Q?LcKWGbAVh6IpqSMuz2s6PYNQrSwmcDngbZYWGqivGd4eCrjujqLHBJt3nkl2?=
 =?us-ascii?Q?oYkvae6JzCwAWuDf/Dhv9kjdd//D//Mtpm3jk4h7q00dzYnLYk1W7l4Ix4s6?=
 =?us-ascii?Q?bro4B9USMkG9wb58mISNLqKRKMbss6B1fWood+gFOzL/anqCNNYVdYrlKnrv?=
 =?us-ascii?Q?6ifEnha8E+ubELXGedhoCdq6xuWrmDAIKPXYGvDQ9UC3p/YyiZpYwOchoa9m?=
 =?us-ascii?Q?5v6CbgqDfNPb/rm3BI/5FjA3uO90kTf6oeUNtxEH4MQUkZrp2FeYjNu/vxuy?=
 =?us-ascii?Q?HiuEef07oQcI0p1/hEry7yPnyPy7kf1ohfJfQ9Klh4bwAsQhYVNJ//MDjr0K?=
 =?us-ascii?Q?5QBfAyDsgcOEAwg0IaIWPDIfJk1M9aGbVovxmtwRW891Sal7ASAsJYcxQK2H?=
 =?us-ascii?Q?ds3EvsRXNGvy0DeRG34kSf6mvKhr5+58DxxwfEhCZ5DaqqFhm1y2IvMpNpxK?=
 =?us-ascii?Q?xQm43cekUiK46XBOfjabdvs7/q0zpQ+gO20D3eRprxK0RGSBpnE6r3W7BwL7?=
 =?us-ascii?Q?EyT6LbtEy9hZBVKkEcdAEUWfOBDiVYNeTiKPRlSewHOO/JUplIUQLcg+LC42?=
 =?us-ascii?Q?he1UnOu6BCFnsYjiioSI2+qmDUz1bK3P6UWiJqbthpgYilWMklEFvWvbfmu7?=
 =?us-ascii?Q?Ippz+DGo+q8lqZmBwz/vdO0ZkG5okPqCkqjCoIk3BrHlrY9uG105kvjo31ff?=
 =?us-ascii?Q?2WzlAVb+ln5LMhNjsCogSsajkGRHSQKJjWyOeS5e+DZ0VRz6qS79JmckQhVn?=
 =?us-ascii?Q?Pzkc36/Q9L2j4GVd7xPFw6SeHz9JAJv08PYDw714ovMjsXbE/r/lxDdONluq?=
 =?us-ascii?Q?ixrACEAZPIGyPBVLBbcO2YPxmhq2v7WhsgijQFlmWhMjc46pAbe/HxBgLnY+?=
 =?us-ascii?Q?Q7ad0yO67N8s0cQmVYPkdn9vezQDQQ41sNuLsFvlFnV2w2Mpv2wmILQLW/pL?=
 =?us-ascii?Q?LeKe6TU25vQ9F4fbZQQZQruxjKuKglHDUQRCZPZMzYjfsb3fOC2Gwv5GOTeQ?=
 =?us-ascii?Q?0CwCCk+407WxyCBYJfLDrJEoqp/GN2W4DDsSAn4613ZW0uQYjVp6HfPLgOr0?=
 =?us-ascii?Q?Sl5ZWF2hnzJjNYiG8Dy7Zfc8XqqdQ/sFllJATc3/bO0TVZNmpt6kzFqfieuU?=
 =?us-ascii?Q?eXnoiTl3Jygqsmb6+i2D3v5xnswTmBmbiFJu6wBhairTEGsaCud6Ey/1Utdh?=
 =?us-ascii?Q?jfi7H9YTvVryuukcuLZVA+7dxvBBm9ZAjjIjalBQlkVyTvHEMHrnNaWHJAIb?=
 =?us-ascii?Q?g6QEarcF5CZlVGHjakQqpBlqXKWMgXD8gFJF3kF3yv47xD6bOmb0w1d3WTmf?=
 =?us-ascii?Q?GDvPF+iWfsbxnSwrW+IO4tyVuTSUuS/uujxboLKyfSj5KXH4rbY8Bx2HwNCZ?=
 =?us-ascii?Q?sb3Yz2TjgN1BlCrIDXj+i+lzGaYptybB51Dxc0zUmsHyoHc3ET+jPeVJykjR?=
 =?us-ascii?Q?w1qjh9tCCHsOsRjBsu39+7IJYoSlT6b8biGMgHt5o2Ok2GKeo3tpZiIxtTeT?=
 =?us-ascii?Q?2qApTBQGx1Sv5q/q3ChzTO+/YV0J3xvO1GIlCxHdmKQN/4Jp9gU9LYN0x54i?=
 =?us-ascii?Q?YQqpmW+4jTF2/RlRfUXgC7N1O0yFbavZgGJ4XD51D39NjOv2yGtakIkLtvzJ?=
 =?us-ascii?Q?W6/B1Fn2Ag=3D=3D?=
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
	ksRR7iz6HT3wldpTCR3xvr7HtXvWAmgxnPrpUaHyVbdc2aXsUULFbKfWkSsJVERIhJSfbhOMDgUq/Zg22DgSQtx2BXGUj+sykzDEtj5AYC+MHD/vpbEUK9rE0fSl82ENELPi87K7lsC/+c3SCodDHQgLJ3NuLn7mym20yU4csEf6o2DZzsl5Lz4iaf3QPPjIgESrLnYXgDDFQIKYqORNbmQ+2KKMQbl4KrxzBpO1ijiRABQtpbySfKwSzZ0QXM32PPBWnlqIknx4D6vUW2SbOcKgzKRLsKYOxFoqPLuFwt4q1RUMQ0Efx+6JfN0MRZxY+dAMRzmVPB5P7kAMZaRjBA==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPFF28037229.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f52fda4-47ff-4ab1-d0e3-08df4fe0f77c
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 19:26:15.2974
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Rwdlf7r/5CMvOoKfVHPClK+H1w9FHwWGXpVWkpyURSPGAVLWUXo8XE1hapOVhFS/wsn0d8gELqvjgv5ZTtdfog==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB180335
X-Outbound-Client-TLS: ANONYMOUS;alln-opgw-2.cisco.com [173.37.147.250];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 173.37.147.250, alln-opgw-2.cisco.com
X-Outbound-Node: alln-l-core-08.cisco.com

neigh_add() checks the requested state before creating an extern_valid entr=
y. The link-layer address check comes later. If the address is missing, the=
 request can fail and still leave an unresolved entry that garbage collecti=
on skips.=0A=
=0A=
There is also a race when updating an existing entry. NTF_USE and NTF_MANAG=
ED keep the current neighbor state. If a probe times out before the update =
takes the neighbor lock, the update can set extern_valid on an entry that h=
as already moved to NUD_FAILED.=0A=
=0A=
Check for a required link-layer address before creating the entry. For an u=
pdate, check the effective state and the address under the neighbor lock be=
fore changing the flags. A valid cached address still suffices.=0A=
=0A=
Fixes: 03dc03fa0432 ("neighbor: Add NTF_EXT_VALIDATED flag for externally v=
alidated entries")=
