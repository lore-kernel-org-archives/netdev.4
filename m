Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.86.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153432;
	b=x0IorEdFzo5EnH1ZKec5jwC38Ik3Va1iqvRhIKdyJdpGUFzNCTEPbRORFatOROIN/N8v
	 LOpkVCYK9B4sKucZHU/0O42j0ZhCW3sDRVSdKL2/+v6vG0FCkzNJ6CwDce4RCIomSYMWW
	 IY1q6vOuHDqB2LV+GYIX8V09/vdzQ0ZuhVYQYf6eiGb32MUXBytthbSVaqoksj/fgwP1q
	 G/fsSrwJdxED47Xtdxw0yiuzAev/X0cgx3ZtaTOVGA0hBvTsUO3Gk2S/nSYIK6WTOOHBW
	 kxWymvbwo/T8UpFUmHpeUEErAy7fwJEPhIzKgxtESWuyMJAH8sEhJGeCiSMWcO7jJPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153432;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-Files:X-IPAS-Result:IronPort-PHdr:IronPort-Data:IronPort-HdrOrdr:
	 X-Talos-CUID:X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:Received:
	 Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:msip_labels:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Outbound-Client-TLS:X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=ZvtNtY+IUYa60rieaoPjyIeGD2CmEc2knTeReTf2YIo=;
	b=clwaAfflvIGJECDKz5FGDCyrmnsPFMVTcnU00X9p1DVlOSmOwaXo6V2rMVS8vkVRVmVI
	 zK1ySU+Pa8CLEXYKGyMsalqo/TJZk7QpeDEiFbLvtKx7zbjDrDx9TTZKlLfOMT5RNroRu
	 K4wPtuaWVJkLir5YX6UzAzAKa1eOf52yMQH/VCsxy1j/s3TTiRjPIfQ+kSWxBMLf4pve8
	 q6ZVYTqmCDYRm+zwLGskywpkeYsSklfmnOPCkZk8dZBV/3BCJA3JZx9YwZraub+ZRPAn9
	 iBffkdTuiqWQja2t8Px4H+2u+pjhHNZ0nfBpsKKyEiQMWrME66twNm4QrHOV8ZaKL4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=VOY+ZzUs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.86.78
Received: from rcdn-iport-7.cisco.com (rcdn-iport-7.cisco.com [173.37.86.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1118606A32A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 19:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1118606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=VOY+ZzUs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5700; q=dns/txt;
  s=iport01; t=1796153431; x=1797363031;
  h=from:to:cc:subject:date:message-id:mime-version;
  bh=ZvtNtY+IUYa60rieaoPjyIeGD2CmEc2knTeReTf2YIo=;
  b=VOY+ZzUsM4tP3GE6hL2TKZOAVNteKKS4IpZa0x/DtTAbTOzweYFw7clZ
   dYI0PQD59qOnpvMf+f4lT3l3kS+x4eOiiTpy2E5dF1y8SeMAbh0cplrhB
   Y6GnqyH1h1uFSGs186gKF7pxxiWi/GQ3Z0XmN8eVCKGbPJ1bi30rVE1gt
   lMMtny4jdAz9Ixv8s/1LILt44KyfEjUeXl3SvU4m4vdb8KjxMViEm52uk
   QRwPdPJY7biiSKcNz53DuCmSsj0vG31MflYraEcFqOM8W73qyUffhrEFD
   vx+IAM7QZlPl2B6h+tcGNTCE53b1sqc/perJ7GzTj/e2gfs+HDRUgjL9m
   w==;
X-CSE-ConnectionGUID: B0r+7HEAT+uiz6C1IGX0ig==
X-CSE-MsgGUID: gLLS6jNYRxqXt4aaTFrfgw==
X-Files: 0001-net-neighbour-validate-link-address.patch : 2969
X-IPAS-Result: =?us-ascii?q?A0A+AACUHw9r/4z/Ja1aHQEBAQEJARIBBQUBZYEXCAELA?=
 =?us-ascii?q?YFtU4EJAoEREohuA4RMX4h6kVSLEYFIgX4IBwEBAQoFPRQEAQGFBQKOIwImN?=
 =?us-ascii?q?AkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBBwWBDhOGTwEMkBUWZxIBU?=
 =?us-ascii?q?C8nBA4NBhSCYYIbWQMBAg6vG3MCih14gTSBAeArDAYVgTgBgVdMhj4BgV6EV?=
 =?us-ascii?q?IMpgR0nG4FJRIFXgjlvgmECgWKEFIIwBIMumT2CQiwBVRMXCwcFgWgDKi8tM?=
 =?us-ascii?q?jwyHYEjOxcvWBsGBYEcgR6BEoEDW4ErJl0BIXoMgXYCglGCAAIBRkEOB0VTC?=
 =?us-ascii?q?SU+BRJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVhCAINDHI5EDAcJC8FFyY8G?=
 =?us-ascii?q?weBDCcdGxcOAigGFSELgQptPTcVGQMEgTUFkT0MBCENgkOCLHM8KgNQUASBM?=
 =?us-ascii?q?DsPApZAjCmBfAULAaFsCoQihmOFQZVxF4QEpghnLphaI4I2izKVagsNAYUOA?=
 =?us-ascii?q?gQCBAUCEQEBBoFoPIFZcBWDI1IZD45gg0TOOoE3AgcCBw4DC5FqLYFRAQE?=
IronPort-PHdr: A9a23:4IT0CRL+uPyWYHXh09mcuVQyDhhOgF28FhQe5pxijKpBbeH6uZ/jJ
 0fYo/5qiQyBUYba7qdcgvHN++D7WGMG6Iqcqn1KbpFWVhEEhMlX1wwtCcKIEwv6edbhbjcxG
 4JJU1oNwg==
IronPort-Data: A9a23:4qusyK7BG7dNf5tm6OMttgxRtOHGchMFZxGqfqrLsTDasI4TYwOz/
 BIfWWmHJ6HfJn+rLoAhMN/psAgb/8eJl4IyDFdx8XBrTDdDpcbfCM+CaF/5IyiSRiGoZExqs
 plPNISQJsltQyKCq02kY+W5oSBy2KiEG7PyV7DNZnh9HQU4F3kq0E5pxbBi24dj2dGwD1zW4
 Iz5r53TMwXNN1KYSo4xw/rrRERH5qWs6Vv0x2ADWM2nnGMytlEcV8NFffjgJCT0HddaEuKwT
 bfKlO3h8z3X80txUo6ozJ/2IxYAKlLw0adiqZb3t4yK2EUqSvkai/5jXBYkQR4JzWjPx5Yhk
 oglWaWYEW8BJrfLlPkWTy5WGiR/Obwu0LLcKBBTi+TLp6H9WyWqmaoG4H0eZ9VCpL8tWTgWr
 5T0FRhUBvy9r7PuqF6EYrEEavQLdKHDII4Zs3d8+jDVZd5OaYzDWajD+ehD1z42gM1Udd6GD
 ybOQWMyBPhoS0Qn1mY/UPrSrs/x7pXMW2EwRGaumEYCyzO7IDqdf1TaGIG9ltSiHa25l6sDz
 47M1zyR7hoybLRzxdcZm56hrrenoM/1ZG4dPJfg7L01oHC6+i8OCQ9IfgKajsnhi0HrDrqzK
 2RMksYvhbI5+EruSpz2WAe15Sbf+BUdQNFXVeY97WlhyIKNvF3fXTdCFGMcLoV67KfaRhRyv
 rONt8j0CTxmqqe9QnOG/bDSpjS3UcQQBTJfPHdbFVpeurEPpqk8qjb0ENRFIZSll+3pRTj5/
 x6Qoich0uB7Yckjkv/TEUr8qzShupTEUCYr6QjNGGGo9AV0YMiifYPA1LTAxexLIIDcShyKu
 2IJ3pDFqusPFpqK0ieKRY3hAY2U2hpMCxWF6XZHFJg6/DPr8HmmFb28KhkkTKu1Gq7ooQPUX
 XI=
IronPort-HdrOrdr: A9a23:9suTY60N8+9kBKC5itQpkAqjBaZxeYIsimQD101hICG9Lfbo9P
 xGzc566farslcssSkb6Ky90cm7LU819fZOkO8s1MSZLXbbUQqTXcxfBOTZskfd8kHFh4pgPM
 RbAuRD4b/LfCVHZK/BiWHSfadDsby6GcuT9J7jJgJWPHpXgtZbnn9E42igYypLbTgDL6AUUL
 Cb4c1KrSehf3M4UuSXb0NuY8Hz4/fwuNbDexApOz4LgTPisRqYrJLqGRmR2RkTFwhI3aoj9m
 b9lQn47LWIsv2wyBPQvlWjoKi+nuGP9vJzQOi3zuQFIDTljQilIK57XaeZgTwzqOazrH43jd
 jluX4bToVOwkKUWlvwjQrm2gHm3jprwWTl00WkjXzqptG8bC4mCvBGmZlSfnLimgodVZBHoe
 F2NlCixt9q5CD77WDADh/zJlZXf3+P0DgfeCgo/jpiuMUlGeZsRMckjT1o+d87bVPHAcYcYa
 dTJfCZwupKelWHaH2clGxuzNuwGkkXJH69MxA/Ugj/6UkNoJi/pHFon/D2kho7heIAYogB6O
 LePqtykrZSCscQcKJmHe8EBdC6E2rXXHv3QSqvyHncZdc60kj22tfKyaRw4PvvdI0DzZM0lp
 iEWFREtXQqc0arDcGVxpVE/h3EXW34BF3Wu4tjzok8vqe5SKvgMCWFRlxrm8y8o+8HCsmeX/
 qoIppZD/LqMGOrE4dU2A/1XYVUNBAlIYYok8d+X0jLrtPAK4XsuOCeePHPJKD1GTJhQW/7Cm
 trZkmFGCyB1DHeZpbVummlZ5q2QD2NwXtZKtmpw9Qu
X-Talos-CUID: =?us-ascii?q?9a23=3Ag536vmk77IDT54Bqa22V2F5a0bTXOVeF1jSPA2K?=
 =?us-ascii?q?RNSV0Sa/LYgax15M8ksU7zg=3D=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3AygXOlAyhLLWmo5aONgEgfR4SaD+aqKuKLHtTk7M?=
 =?us-ascii?q?3gdmdBTAsMj6hoi65TZByfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
Received: from rcdn-l-core-03.cisco.com ([173.37.255.140])
  by rcdn-iport-7.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 19:30:25 +0000
Received: from rcdn-opgw-1.cisco.com (rcdn-opgw-1.cisco.com [72.163.7.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-03.cisco.com (Postfix) with ESMTPS id 6BE7E180001C8
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 19:30:25 +0000 (GMT)
X-CSE-ConnectionGUID: xR+Ef0dwTSqyF/zUPhYhlg==
X-CSE-MsgGUID: ncpltKtiTXyJgqmwZ5zs7w==
Authentication-Results: rcdn-opgw-1.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.27,245,1787011200"; 
   d="scan'208,223";a="77387543"
Received: from mail-eastus2azon11010069.outbound.protection.outlook.com (HELO BN1PR04CU002.outbound.protection.outlook.com) ([52.101.56.69])
  by rcdn-opgw-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 19:30:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vXOFvtAJrE+0pH3l0aIt5/3J2M7Gau3RHyC2CCQI7soyoZIb1LJu0tyyOdoO6vP/zUYYTaZfgruCFY0wlNunXKH0qXVUHdY6sd+ZBxKWg51zw8Lvri4zBy4NBGrRxX31kcx2qHIBNxVZHliEmcGZOIAvf+sz/pc9iug6wsrrDFQ21bqSRsVjORCx3jt79WajHX7hcgDNW3SlZY8LYMr06RitHCaRv3TQPch8DxxLQ5xwnZiqP1vZ21NJbvWuN6PHGUBcaLDQ6dOkvvkkqsvf8Gn6y4WDUwXTIRovxKk+0DcZ5MLves+WH0mQXQUQZQpuLnZG35MRjJMa7tIs0xq48A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZvtNtY+IUYa60rieaoPjyIeGD2CmEc2knTeReTf2YIo=;
 b=uoP1yI9fbfEZYg41GwIjjCGQ6X4VnQQJmvQ7xaAYgIxHl2Pk1hSOs45Y8+xzyZrLXCVKgtvUsvGQbRzw/PPA0nPXJbWeE7+tZHJpyh1D8/LHyE/YWzwg+KXbXO8KCfsWvLCiuiGazaGuJfU6S2OnvEPOOWir4jDSU+QZbUyS0+vajp2t1hMdtyVT6Adh3V9f8cw48lTf3gtd/6A5+cPsc1uIxf6dFHPH48Toe/GbTQu9afzEIO1nQR43ozm3qJw93ZoH23rMCuHcBlyHY6g1a2HuPVmJd2roaVE+nxf6OB9+JvclmVI9YLPIv1R0zhWd05hjKvgx8muMKpj3ui0HYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from DM3PPFF28037229.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f5f) by IA3PR11MB9013.namprd11.prod.outlook.com
 (2603:10b6:208:57c::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 19:30:22 +0000
Received: from DM3PPFF28037229.namprd11.prod.outlook.com
 ([fe80::7349:8793:9820:2837]) by DM3PPFF28037229.namprd11.prod.outlook.com
 ([fe80::7349:8793:9820:2837%3]) with mapi id 15.21.0662.004; Tue, 1 Dec 2026
 19:30:22 +0000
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
Thread-Index: AQHdgcooMLdMNLxTaEanRlvgOD3NFw==
Date: Tue, 1 Dec 2026 19:30:22 +0000
Message-ID:
 <DM3PPFF280372297E7B9965DE955748AD11AB4D2@DM3PPFF28037229.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPFF28037229:EE_|IA3PR11MB9013:EE_
x-ms-office365-filtering-correlation-id: eb9e9966-327f-42f3-e82a-08df4fe18af8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|6049299003|23010399003|366016|18002099003|4053099003|10067099003|11063799006|56012099006|261028144727099003|261022105027099003|261026140227099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info:
 4/GxqfvzdzvL0MqkPwBIjCtGgSP8XRSu52934VdApY4g56PSZBqRzYOMHWUsHJJIFmRSWf85WqgpjRKDzklGpyoOkdwRMoAw8Ie6HoBZxKesSt4ZKrxIJK/+6WFV37lCeragPH33PLk5RdQFDN5qOf2h0kQ3SwnnD5xq5tukwOpAOgPZdYe6Suc1FcbiUHfzRF6KMxjOZYn0TbgNG/lbntvUpo8JfwnhRiZdaoHkqe/be0xKWZPpfMu+W4XcQeZWJeM0btqP8cY88842ZdNZhnLtwW3zmIaNyBVDo0cC8Je602hW016dHCk3PirhkiUX/SWw3yNkh/yxkSe6g+vCR2pxxo78iJr4QTDepK0jJ3NMON+rglGZqUD0H4cBLuM01LFLux33jgYAT/ptR6js+J5wkmep3vHRUVPfBnikhvnv0lgOb0MjwKLNkN7K2NfYQcFnHxscvTM6TtOr7fIrkXT34Kk+Gre9nyz1x+AyHiqXMur/oNzfculuXvJFAAgTikIrnXqfz98scPJW+4wy3npQvHWOSVlvxJXgSEEPghCdZ29zdgEva10c+Z2iRcWTEFb1Q6QgciuUTue1oHCQcbt63tgzpfnzVPwNjAROoyj2QOk6R7+CwuFn1uZuPrtOrFPrFMFvew1NQWqHQkEO/oM71MKMaPzbQzfvq/wyxeDErtG0Ct+N632g+XWJevTbOe99rjYiQV9j9l3KstJnWEbZGGEfD2p6IvD/EGDrRzA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPFF28037229.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(6049299003)(23010399003)(366016)(18002099003)(4053099003)(10067099003)(11063799006)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?aDhJeTRZ/cdoP+mbf8n72YuKow+uc3Ld8pFmXWytxruzQvITbGNhExjjrR?=
 =?iso-8859-1?Q?YhkRjC0pn7yk/qt18msSiwTLaQuArRbhutqu0987tv5bJhKkKaNQKR/yEL?=
 =?iso-8859-1?Q?v9TYhpYq6918xrDtOLJRuB2QjyoXBxlGg3O4G1kBNfhyUUFvvYtpLdUZQb?=
 =?iso-8859-1?Q?9dG19X28xKZJlahOCESm4c7c/eXKQdx+lfRFEjN27Bzt3EVtXX1V6+ybGi?=
 =?iso-8859-1?Q?4HCxyW+xMCvHfZBYek6obRRCZMKvB/CPKOJ6Jt9XPwyu46szkPBZozK1aO?=
 =?iso-8859-1?Q?fsgmihHrKQYgtWaFl4SEOMa6k4QHeGqce3TkXdwms4KtHM+tFYSIAY5OqO?=
 =?iso-8859-1?Q?ijbhEFYcY+fPms6jZl0ChxvPmBSUmoO3c4k0iayWbKE21pNKjfcwg5Q5VP?=
 =?iso-8859-1?Q?r+YxkfP2sMxuS4E8L3X4x9Q9St1tPM5JZXSquAXG3MAuosc2ziLD4MzAXt?=
 =?iso-8859-1?Q?4fzU948WLB/K25LSHuu0r9k/UDLqQbEf3rpPPCL183cTzge/tfyP6fwUwY?=
 =?iso-8859-1?Q?t2Ezi1oj2gkcCSN/Psh/0Tdo6bN3X7C1NlUGGlCVmJdrGn2aIyVVStuBac?=
 =?iso-8859-1?Q?t7Lb1aV2BAPdPpH1otRhkfCb9RtdAfDU2k2x+UOJY35dwhGHdGn1+OWLFA?=
 =?iso-8859-1?Q?2y0QAdH4eFHACeAef8Ov/7R3QsxZUSUktum2U7WMhfR/FKzpeX2SemD9ju?=
 =?iso-8859-1?Q?zZyq7xLdsD6JDtPlDCuVarfg78ElXJPxBdszf1TEWtF+A5K7fjdPGSCbRA?=
 =?iso-8859-1?Q?NojXeiQtt8uuxfArQ/WmPHRzMe6PCIzfbU7AJgIlFLD5AAQ1diWahhIpx5?=
 =?iso-8859-1?Q?nC61r/6Nig4AqEK11CHw27tfGbW0C5G1CA3jUXng9A4r96HKTvWOHFfLWl?=
 =?iso-8859-1?Q?+lwEg61WHy5dTi+IeQUHMp6tTU1OKf3XFqe3Se8JR0dBgHtz8vP5Nkjc3a?=
 =?iso-8859-1?Q?WhLOCOOZR2w2k3oV28k+As2rKMt/bncH7HpYznPGStSYKI61p9PU4uKNCH?=
 =?iso-8859-1?Q?LM2UrykbYo3sYG026OqkyeP6fmE4Ek7wA7Ad8Jzd8gwC4uPX9U1dOQmUek?=
 =?iso-8859-1?Q?3MW0Qm59SEKibXvUHgydj7AWqF2/knJrkSeFehyRp2m0ItTqEdilCYa+/Z?=
 =?iso-8859-1?Q?Xazys/77P+4oyLbfI4gFKgW0dMxgzKoYGuMgiPvropoLp9aiiNpBj3j5Lp?=
 =?iso-8859-1?Q?uPKvCA442bMdNeBLCWpxbWaSyxAX1uhy3ybJSUbkrLP0dV0mwcHb4IOB67?=
 =?iso-8859-1?Q?kM9asc+GqzbcecpotIDmXjRSi8yTyvsstZGBky2HspY/QeJU/8cW4dh5Yb?=
 =?iso-8859-1?Q?XwybXEL8bCtNixTrcynHmVFUjuk6rW9UQ5rXcaJU74/WW48YnisjHwQAVx?=
 =?iso-8859-1?Q?cJKlZ7FgsNlt7GFu9GDnLtPAmwjl4sD5Bsw/CaxLyo3y2VVbcwwtSruWoq?=
 =?iso-8859-1?Q?kcCMCB/G4xC8VoQ+QnhZPKb13HIygc8Sxz4TVKKTmgNlfjIKCcjkgLeOrd?=
 =?iso-8859-1?Q?xrk1z1Uq4/ML5nbBvlkYGeTlwc/YKisX/XImsO4TeSHy07FHoLJT15t7Nz?=
 =?iso-8859-1?Q?QFv3BWJiRRJHm4rfg24LvV8D0WS1H67SBbOi3j6lEv52MV7xN0cAEMAKtf?=
 =?iso-8859-1?Q?Ka5KileFfxUpG0LvOY/fNHpEHc1id48iKPNT4iJmO12KZ1fkDI0AINy1zh?=
 =?iso-8859-1?Q?ji7sw+rcBEH2aQ7hW8yMZbZuXHKXWgnmJP3leJ0S2Wtf0RW8xTK3ALqEyg?=
 =?iso-8859-1?Q?K2KERLKhk4SzDB04Z/XziJ5/l2mqBJbT9LykVcpurPn38c?=
Content-Type: multipart/mixed;
	boundary="_002_DM3PPFF280372297E7B9965DE955748AD11AB4D2DM3PPFF28037229_"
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
	OIjcSv+cB8rkCVmlxEHerXgdGrzjDqgQ+TUfJb+fcvt+D87oBdJswBAFcCmCd7Oyjzix9JbVCESYdGJqGI6xxbRHAQvYNB/aQjTj2Z9u8slA5U+ZNLqemtqJBTZfvKRUPtW3ou4NRDGVTjPRKYVyGY7o7aQfrRXhxiAI5/ej8m6eloZ1yK/BVW2pCKFCjEJIAmMQ7nPOfYx/yILbn4p9JUsxLiQKhvCTppQGqiNnzsdeYZRhc297thMjzdtnX4jdGSwJJ2Kt3gWtgM4k/2p02zeOMmi1Z0EdLIDumgAskMwfrRtfbzkfYmwqRr0YqurPYAicDhFw1nR1SiXcSBF1Vw==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPFF28037229.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb9e9966-327f-42f3-e82a-08df4fe18af8
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 19:30:22.7452
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1mJBwsi+o6kfRdD0ZZ1+cwKnSTY9okIoo9v3Bh3ApeXM7LtuBQYCUalD2ju2i86Neo59d9AEdfwxPPrs/okXLw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9013
X-Outbound-Client-TLS: ANONYMOUS;rcdn-opgw-1.cisco.com [72.163.7.162];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 72.163.7.162, rcdn-opgw-1.cisco.com
X-Outbound-Node: rcdn-l-core-03.cisco.com

--_002_DM3PPFF280372297E7B9965DE955748AD11AB4D2DM3PPFF28037229_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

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
alidated entries")=0A=
=0A=
Draft PR: https://github.com/sudharr86/linux/pull/1=0A=

--_002_DM3PPFF280372297E7B9965DE955748AD11AB4D2DM3PPFF28037229_
Content-Type: application/octet-stream;
	name="0001-net-neighbour-validate-link-address.patch"
Content-Description: 0001-net-neighbour-validate-link-address.patch
Content-Disposition: attachment;
	filename="0001-net-neighbour-validate-link-address.patch"; size=2969;
	creation-date="Tue, 01 Dec 2026 19:28:35 GMT";
	modification-date="Tue, 01 Dec 2026 19:28:36 GMT"
Content-Transfer-Encoding: base64

RnJvbSAxOGRhMTVmOThlMjljYjRkMDdiZjQ4NDdhZDI2MWQ2ZTMwZjc3MWFiIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBTdWRoYXJzYW4gUmFqYWdvcGFsYW4gPDIwMzE1NDQxMStzdWRo
YXJyODZAdXNlcnMubm9yZXBseS5naXRodWIuY29tPgpEYXRlOiBUdWUsIDEgRGVjIDIwMjYgMTE6
MjQ6NDYgLTA4MDAKU3ViamVjdDogW1BBVENIIG5ldF0gbmVpZ2hib3VyOiBWYWxpZGF0ZSBuZWln
aGJvciBzdGF0ZSBhbmQgYWRkcmVzcyBiZWZvcmUKIHNldHRpbmcgZXh0ZXJuX3ZhbGlkClRvOiBu
ZXRkZXZAdmdlci5rZXJuZWwub3JnCkNjOiBkYXZlbUBkYXZlbWxvZnQubmV0LAogICAgZWR1bWF6
ZXRAa2VybmVsLm9yZywKICAgIGt1YmFAa2VybmVsLm9yZywKICAgIHBhYmVuaUByZWRoYXQuY29t
LAogICAgd2lsbGVtYkBnb29nbGUuY29tLAogICAgaG9ybXNAa2VybmVsLm9yZywKICAgIGlkb3Nj
aEBudmlkaWEuY29tCgpuZWlnaF9hZGQoKSBjaGVja3MgdGhlIHJlcXVlc3RlZCBzdGF0ZSBiZWZv
cmUgY3JlYXRpbmcgYW4gZXh0ZXJuX3ZhbGlkCmVudHJ5LiBUaGUgbGluay1sYXllciBhZGRyZXNz
IGNoZWNrIGNvbWVzIGxhdGVyLiBJZiB0aGUgYWRkcmVzcyBpcwptaXNzaW5nLCB0aGUgcmVxdWVz
dCBjYW4gZmFpbCBhbmQgc3RpbGwgbGVhdmUgYW4gdW5yZXNvbHZlZCBlbnRyeSB0aGF0CmdhcmJh
Z2UgY29sbGVjdGlvbiBza2lwcy4KClRoZXJlIGlzIGFsc28gYSByYWNlIHdoZW4gdXBkYXRpbmcg
YW4gZXhpc3RpbmcgZW50cnkuIE5URl9VU0UgYW5kCk5URl9NQU5BR0VEIGtlZXAgdGhlIGN1cnJl
bnQgbmVpZ2hib3Igc3RhdGUuIElmIGEgcHJvYmUgdGltZXMgb3V0IGJlZm9yZQp0aGUgdXBkYXRl
IHRha2VzIHRoZSBuZWlnaGJvciBsb2NrLCB0aGUgdXBkYXRlIGNhbiBzZXQgZXh0ZXJuX3ZhbGlk
IG9uCmFuIGVudHJ5IHRoYXQgaGFzIGFscmVhZHkgbW92ZWQgdG8gTlVEX0ZBSUxFRC4KCkNoZWNr
IGZvciBhIHJlcXVpcmVkIGxpbmstbGF5ZXIgYWRkcmVzcyBiZWZvcmUgY3JlYXRpbmcgdGhlIGVu
dHJ5LgpGb3IgYW4gdXBkYXRlLCBjaGVjayB0aGUgZWZmZWN0aXZlIHN0YXRlIGFuZCB0aGUgYWRk
cmVzcyB1bmRlciB0aGUKbmVpZ2hib3IgbG9jayBiZWZvcmUgY2hhbmdpbmcgdGhlIGZsYWdzLiBB
IHZhbGlkIGNhY2hlZCBhZGRyZXNzIHN0aWxsCnN1ZmZpY2VzLgoKQnVpbHQgbmV0L2NvcmUvbmVp
Z2hib3VyLm8gd2l0aCBXPTEgb24gQVJNNjQgYWdhaW5zdCBuZXRkZXYvbmV0IGF0CmM3MTJkZjYw
MGQwNS4gY2hlY2twYXRjaCBhbmQgMTUgdmFsaWRhdGlvbiBjaGVja3MgcGFzc2VkLiBLZXJuZWwg
cnVudGltZQp0ZXN0aW5nIGlzIHBlbmRpbmcuCgpDb2RleCBoZWxwZWQgdHJhY2UgdGhlIHVwZGF0
ZSBwYXRoIGFuZCBwcmVwYXJlIGFuZCBjaGVjayB0aGUgcGF0Y2guCgpGaXhlczogMDNkYzAzZmEw
NDMyICgibmVpZ2hib3I6IEFkZCBOVEZfRVhUX1ZBTElEQVRFRCBmbGFnIGZvciBleHRlcm5hbGx5
IHZhbGlkYXRlZCBlbnRyaWVzIikKLS0tCkRyYWZ0IFBSOiBodHRwczovL2dpdGh1Yi5jb20vc3Vk
aGFycjg2L2xpbnV4L3B1bGwvMQoKIG5ldC9jb3JlL25laWdoYm91ci5jIHwgMjUgKysrKysrKysr
KysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDI1IGluc2VydGlvbnMoKykKCmRpZmYg
LS1naXQgYS9uZXQvY29yZS9uZWlnaGJvdXIuYyBiL25ldC9jb3JlL25laWdoYm91ci5jCmluZGV4
IGFlMmRiMzkxMi4uMjdlNDg2YmJmIDEwMDY0NAotLS0gYS9uZXQvY29yZS9uZWlnaGJvdXIuYwor
KysgYi9uZXQvY29yZS9uZWlnaGJvdXIuYwpAQCAtMTQwMiw2ICsxNDAyLDI2IEBAIHN0YXRpYyBp
bnQgX19uZWlnaF91cGRhdGUoc3RydWN0IG5laWdoYm91ciAqbmVpZ2gsIGNvbnN0IHU4ICpsbGFk
ZHIsCiAJICAgIChvbGQgJiAoTlVEX05PQVJQIHwgTlVEX1BFUk1BTkVOVCkpKQogCQlnb3RvIG91
dDsKIAorCWlmIChmbGFncyAmIE5FSUdIX1VQREFURV9GX0VYVF9WQUxJREFURUQpIHsKKwkJdTgg
c3RhdGUgPSBuZXc7CisKKwkJaWYgKGZsYWdzICYgKE5FSUdIX1VQREFURV9GX1VTRSB8IE5FSUdI
X1VQREFURV9GX01BTkFHRUQpKQorCQkJc3RhdGUgPSBvbGQgJiB+TlVEX1BFUk1BTkVOVDsKKwkJ
aWYgKCEoc3RhdGUgJiBOVURfVkFMSUQpKSB7CisJCQlOTF9TRVRfRVJSX01TRyhleHRhY2ssCisJ
CQkJICAgICAgICJDYW5ub3QgbWFyayBuZWlnaGJvciBhcyBleHRlcm5hbGx5IHZhbGlkYXRlZCB3
aXRoIGFuIGludmFsaWQgc3RhdGUiKTsKKwkJCWVyciA9IC1FSU5WQUw7CisJCQluZXcgPSBvbGQ7
CisJCQlnb3RvIG91dDsKKwkJfQorCQlpZiAoZGV2LT5hZGRyX2xlbiAmJiAhbGxhZGRyICYmICEo
b2xkICYgTlVEX1ZBTElEKSkgeworCQkJTkxfU0VUX0VSUl9NU0coZXh0YWNrLCAiTm8gbGluayBs
YXllciBhZGRyZXNzIGdpdmVuIik7CisJCQllcnIgPSAtRUlOVkFMOworCQkJbmV3ID0gb2xkOwor
CQkJZ290byBvdXQ7CisJCX0KKwl9CisKIAluZWlnaF91cGRhdGVfZmxhZ3MobmVpZ2gsIGZsYWdz
LCAmbm90aWZ5LCAmZ2NfdXBkYXRlLCAmbWFuYWdlZF91cGRhdGUpOwogCWlmIChmbGFncyAmIChO
RUlHSF9VUERBVEVfRl9VU0UgfCBORUlHSF9VUERBVEVfRl9NQU5BR0VEKSkgewogCQluZXcgPSBv
bGQgJiB+TlVEX1BFUk1BTkVOVDsKQEAgLTIyMDMsNiArMjIyMywxMSBAQCBzdGF0aWMgaW50IG5l
aWdoX2FkZChzdHJ1Y3Qgc2tfYnVmZiAqc2tiLCBzdHJ1Y3Qgbmxtc2doZHIgKm5saCwKIAkJCQll
cnIgPSAtRUlOVkFMOwogCQkJCWdvdG8gb3V0OwogCQkJfQorCQkJaWYgKGRldi0+YWRkcl9sZW4g
JiYgIWxsYWRkcikgeworCQkJCU5MX1NFVF9FUlJfTVNHKGV4dGFjaywgIk5vIGxpbmsgbGF5ZXIg
YWRkcmVzcyBnaXZlbiIpOworCQkJCWVyciA9IC1FSU5WQUw7CisJCQkJZ290byBvdXQ7CisJCQl9
CiAJCX0KIAogCQluZWlnaCA9IF9fX25laWdoX2NyZWF0ZSh0YmwsIGRzdCwgZGV2LAotLSAKMi41
Mi4wCgo=

--_002_DM3PPFF280372297E7B9965DE955748AD11AB4D2DM3PPFF28037229_--
