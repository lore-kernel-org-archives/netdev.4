Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=35.155.198.111
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798540260;
	b=mK4D7PmgQcaQkxAK4YRwM9ry2PuJsvWgsUeDkngZiU5U6e5twjPawW39+H6ZTqKn3p8v
	 KQbZdQIPc+YWlQ3un+TmZ72SOBNuqM6JQChIegpCaqT+DiHFfyizzBJnRCkaxnE1Htq4A
	 9UBdkp1gpfxAkWyKWpwD49Z9c4i6T6juggKWAwtY38PBBb5fB543Ku2izLu6fQUi7K5Mz
	 m8zmxsB5XvKrYh2bPgGuDs0cpj6Cs4mzpWa5WHpEepzUd2DAkAhd/T4wcue1pZWUhf44O
	 jWO130Ci+JnviPY5iML0erP0emFiKMpAcIl2+QsJ4YLsEnmhnvRU+iAcaI5e5Zi0UPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540260;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=tuoCdlOsxUQ1XPRp4MNZpDerU35Ssd9QMa66gFi93Q8=;
	b=eLJJ0If5Hk3oFZstOTHlM2zj+XDWRQm6a8eolE4pmzVcsXvD4NPoI0Qu6otDhaVYQUpf
	 96ARFJQYlDy/DQBXuJTwYB6gX3lXQBs9JQNCx5bERLC4knEnuOzNIaVrXCNNv9Gxv4343
	 ECm+tgDd71hYMKuJlKj6skwsLHXeP0AEgbooMRFE8W34lQ0F/rgn0NwhMW/eTbYPN9vLJ
	 1wq5cfsu8R5QtqNHw30QINRfNRV+YlM1lXc+XW1J1LK3jdtiWXOQvL/tOuhCziO58lbOV
	 HSX9YoFmup6ZURNdwXju0y/GPffhja6TqE2kNtRy4qK2C2oij75Flu9PfH6asokEc4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=mesTB9wZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD601606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 10:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD601606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=mesTB9wZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798540259; x=1830076259;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=tuoCdlOsxUQ1XPRp4MNZpDerU35Ssd9QMa66gFi93Q8=;
  b=mesTB9wZCXilhfrgqF0Y0262szewOnHmRW5HQ249pXV7t2EcppwGIBm4
   XjVzKJzOSlnIish7jBq+qoraVcKqRAWCIfqC5D55BtXBH4QrXqoE3JpaB
   grTESAs5jFd3/ayeB5y66V8cW0JDW/YFT8bxFY/hznAdeAknG+hXOeeY2
   6RETmAsMRHqbASi5bmXeKfqECyUB9/gz/yL248L7rMoVUE31IbQWohWeP
   JjScCLBh0T3Gj7txYtBfFBlQVuxdcHWTANf8eerjoocas+5J0HCodPxdD
   2caizwjWBTmgzVRFGDKhW/fqvNuvfACXNoxtBDvY9u8p5DZAmKCzmsFeU
   A==;
X-CSE-ConnectionGUID: kcGMmuIASKOXoqyeJSt7pQ==
X-CSE-MsgGUID: yiY5Sk7mTfupxItaBBhFfw==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38278832"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 10:30:57 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:26404]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.54.169:2525] with esmtp (Farcaster)
 id 43d55151-d5c7-4d6a-ac02-c951595573b0; Tue, 29 Dec 2026 10:30:57 +0000 (UTC)
X-Farcaster-Flow-ID: 43d55151-d5c7-4d6a-ac02-c951595573b0
Received: from EX19EXOUWC002.ant.amazon.com (10.250.64.172) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 10:30:56 +0000
Received: from PH0PR07CU006.outbound.protection.outlook.com (10.250.64.206) by
 EX19EXOUWC002.ant.amazon.com (10.250.64.172) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58
 via Frontend Transport; Tue, 29 Dec 2026 10:30:56 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FNx7TwOk/AhqzTKSmyMnFT+fMPhEgMNc+E4o7gt7WfnLVwZr9eywBDsjhhLreUR8ABuRexK2ncsxVXshNk7MRy6aVVW5MTfcGSP95cYia8jt8KFDZZYTq3Z1hiJpnmmbb+gKMnB1zzQT0Fdmy3GF0NWxa9zXO5Z0+oFw4tB+7GCVID93BdM3il0soW+hL9pVGj0PlK9L0bfhz8eT8eJJc+mFPdgU6OWZ980EJjMqGdhDFNVqLgQy7sZ4sSnZEV6IPNX+48LcVA61Uatzq35fCyhAgxoF91VRBcx3wCCJ7Y948Je9w2nKcmgbRu6wfn9CiEfgiyS6PW7WKHO2FAX1sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tuoCdlOsxUQ1XPRp4MNZpDerU35Ssd9QMa66gFi93Q8=;
 b=jM4Sp/kjMxNdAjGxMpJ12B/+cLX41GsYeuDhUTjd+PZhm1Zz1TKor1hr63mrSh2pk+gw++Q/2Yn95TMzMiXppo3oj1WY1YNlSjKfV+qrjTqhxO3p5rSBhOf9yPWkgZP1Omwpskgy9foPbYd+3lTR5s/t9yZipw7bjhTC3ZMGDKz3X/pytGFmM5r2xWb26UH2+WWZhhRtChsCkFNyCctlUsSFU605fwufDu7t776603DvZART+/kYV7fecuBoE9U828vV9au0uiJT3ApR+bOe5YR6abVhlTxEslgFQGh7xunSbDkIkS3ZQUMErcDupwmDh8ryqyv8CmovNHY2589Zig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from DS4PR18MB988372.namprd18.prod.outlook.com (2603:10b6:8:34a::21)
 by PH9PR18MB963051.namprd18.prod.outlook.com (2603:10b6:510:42d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 10:30:47 +0000
Received: from DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316]) by DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316%5]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 10:30:47 +0000
From: "Bshara, Saeed [C]" <saeedb@amazon.com>
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>, Richard Cochran
	<richardcochran@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>
CC: Miroslav Lichvar <mlichvar@redhat.com>, Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>, Huazhong Tan <tanhuazhong@huawei.com>,
	Yufeng Mo <moyufeng@huawei.com>, Guangbin Huang <huangguangbin2@huawei.com>,
	Andrei Botila <andrei.botila@oss.nxp.com>, Heiner Kallweit
	<hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, "Radu Pirea
 (NXP OSS)" <radu-nicolae.pirea@oss.nxp.com>, "Kiyanovski, Arthur"
	<akiyano@amazon.com>, "Bernstein, Amit" <amitbern@amazon.com>
Subject: RE: [PATCH net 1/3] ptp: Initialize sts for each sample in
 ptp_sys_offset_extended()
Thread-Topic: [PATCH net 1/3] ptp: Initialize sts for each sample in
 ptp_sys_offset_extended()
Thread-Index: AQHdl3+qFQLvJCrLqkO7gxvYuvu7vA==
Date: Tue, 29 Dec 2026 10:30:46 +0000
Message-ID: <DS4PR18MB988372C6627C614F64A5A386FCB721A@DS4PR18MB988372.namprd18.prod.outlook.com>
References: <20261226114652.3854815-1-saeedb@amazon.com>
 <20261226114652.3854815-2-saeedb@amazon.com>
 <ef84493b-5449-4280-b693-0410c3293239@linux.dev>
 <DS4PR18MB988372A1214C17A6CD92354334B722A@DS4PR18MB988372.namprd18.prod.outlook.com>
 <0480afb2-7cdb-4cc4-8a24-e5890872c4a4@linux.dev>
In-Reply-To: <0480afb2-7cdb-4cc4-8a24-e5890872c4a4@linux.dev>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR18MB988372:EE_|PH9PR18MB963051:EE_
x-ms-office365-filtering-correlation-id: 618b33d3-3a52-466e-85cb-08df6596cd0b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|261223233116899003|376014|7416014|366016|23010399003|1800799024|56012099006|11063799006|4143699003|261009223027099003|38070700021|18002099003|22082099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: fqjlJBPgX/fWggXkeirnWcWe7uaWvpmf8nySgDwicq6LTtazfa9Y/L8h9rkn2DbOcfLFLdsibjVDa/0opoxuY/dGAiOzE6Eh/JHvDAzTQxa7LUhi4TuTj20SUEjxtxluRSMiyeZcMKMbiiD7DU3lDYmfRr3eNL0FJgbsqY4Sh1JC/O7u9YABNft+/Az6zENs4PuxXTdXelHoMf/2+IU2Gw5GSH5+RJfEHy5XyPDM3ccWUuiRIKRJFE7greitk5yNnwInTPzyhwCtgDcZOV9RUWftdTu9i0xtrec06UDhTwfUVRvUEfeVmpMXXfvXRZYkg5GjGT/wMqDUW5KRg4zNqKDQC8F51r1X97e1v56sZ+qQzevycgd+6ZAVpPA3UAz5FcGKvGsDmL6pNLirepUZ2WZLZo+mBkG4iO3Ez7sRVutsDKyrgC9rrY250tQewaUZ3woxSZ3qc6+POpJvV43FaEmXlRt5RScm4LYP3boaUtAXz9v/kNUcfmfhFiXdmI2ujqyhxzoZVHLRwi87/qpsXQqqlu12QDqzvESYKeNybflGjj51HCJIA4D6YK/UOn9kaF2XO7/YnrCl594VOVY+fKDfxnMRp2FB/y9jJ1+o0mdeEJ69Ts2InPKIjz4PQS66GiJ6evw7+H17StzmXPawb4n7ML+pYd2GtgYojjMih83WPEvilnqr+H7UP7tXSnHFqL3IHuGqgGyKrMpYJh/nGq6ZggkNyM/KdSb2wkQO0bk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR18MB988372.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(7416014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(38070700021)(18002099003)(22082099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?V3IrQjE2UGRTWlQ3bUw5Vm02TDVuZ2JGVzdublpTZTlEYlI2cFQ1UlNDMWRs?=
 =?utf-8?B?WmtpL3UwMTdydjRZbmlKQmFjbWtKZHlENzc0ODVOSmhjeHRKY1BBRXl2a3VB?=
 =?utf-8?B?azNFNnpxeHBEcU9RZ3Y3UHNlTUo0cy9DM2sxTzE1bStvQVlDQlVyb0N0ZGht?=
 =?utf-8?B?eVZvSWVhLzNLTWxVR2FDLzdaMlYydnl2MUxCeW5tQkNraUFLRi9ySnlFelhH?=
 =?utf-8?B?cHZRb2w4a0ZCQitXQjlyeGJmQlFXL0d0cXphc2huNjZLRmlnUGtOdjdVbVhV?=
 =?utf-8?B?ZWNmMDJFU3dqeHhWaXNDb2JNWmJ2Sy85ZWl0SU10NE41M1lBUlpRcUhUUTZB?=
 =?utf-8?B?QlNtTytvWFFwN2FDc1VtTmdSMzlSN1dVT2E3QkR0dWFvV3JDT0JCQ3UrNVNN?=
 =?utf-8?B?SHlXWmtLZXdYTVJjRURWVWJsMTZXbXFZOXlxT3VWQ1NxQTFmdUpTdmd6S2Q0?=
 =?utf-8?B?TmFxNG1WUWdoQVdJMnM0NGhRSE8yQ3ZxSVR2UUNOL09DeVc2QVRCTGFheDNG?=
 =?utf-8?B?NTNoU1dIMUJoMzhsRkJqbGRrRnVvOVBnS1hNRHRZN01pWEFkTFlWQjlWSFdl?=
 =?utf-8?B?SGpnb0x1bUFyQlFMdkxwbHNIVlZTdnI0Ni9ReWdkb1M2dW9CWG5aMHFpWmt2?=
 =?utf-8?B?ZlBuOGdKTmxja3JzeGZYVDhnTXpGbUloSEZ3WHcvN1BoNkl2R3I4K2JQeXBS?=
 =?utf-8?B?SHBjTTh3bGdEMk14R2gwV1RRVEFJZHAzMEZmcit5N3k3UGhlZVdqOVpYRGtn?=
 =?utf-8?B?aExZbXNSTXVGcHRkTFZKbmlsNlNrcCtpeDk3UGJnV0tXL2J1a1NBT0RnQzBR?=
 =?utf-8?B?RzlwcTJQdWx2bnRUd3h6V2ZySHp1aWJOVDFBMDR2bGFMZitlSVBiN3JaUjlO?=
 =?utf-8?B?RjFrcUcxVzBIRVpzV1RlREg1d3k2dXZ4djJ2R2VOcENsVGFUKzRtUlRKMVVF?=
 =?utf-8?B?dzNha0dQa2crTU14UVp2bG02Z0p4VFZhSFpEcExpV1ZSeEsrMTVOQkpEaC9J?=
 =?utf-8?B?RHYyeTM4ZVU5ZERRK1hiRnBhbXlIRXRKSWU1Q0piTFRkNXozeDBBYmQ3UUc3?=
 =?utf-8?B?N05OMVNZYThyZDhPRjZ3akphQmUwZ0ZGT2JmVENUeUh2c1hYcW1YQnpvTTE5?=
 =?utf-8?B?Ym1iclh6aVhiMUU3MjJHTllIM3BxSElLdWtscUpaSGRQQmxOUzhjUENDcWlU?=
 =?utf-8?B?dXN5Qjl6NEN5em40d1lRL1hQMVg2anpEWXk2N0h1Wm1GbzdteTRZWU1HOGVG?=
 =?utf-8?B?K2JWOVNGYjBhMi8zZk4zK3dzZkVHMTBna3pPWjB4OWlGakJka210dVljY29v?=
 =?utf-8?B?RkdiRnFXbmpmL1VZZ0lCcmxhcEhkWGhhYW5jOGI2dy9WMnhRcEJtQzFsRTVl?=
 =?utf-8?B?cHBRem5udk56Z3RYM3hlVTAwc1dHWHN0TUZQRFJYMEFMT2tCSEVPNXBoTXN1?=
 =?utf-8?B?dHQ5UkZ0MnBtOEN4RS9FdHo3dkMzZ3pMeCtCUHV0d1pxc3lWbHRuSm44R0xK?=
 =?utf-8?B?aU1VSEQ2Y0pidlE2cm5KaWs3ODZVVGdKVEYyTDk3NnBON0ZJcjF4dlgvTDNQ?=
 =?utf-8?B?RTl1S0VGY3F0UllhV3ZLWXg2RXh5Y3orRWpQNmJzdmh1UDlxeFhNL3psR01a?=
 =?utf-8?B?UWJHaEduWmN4V3QydnhtenFuaFlTRk5ZMlNNNEhvZE9ZeGs3S1U1Qkw4T3Bx?=
 =?utf-8?B?Q1dxUEQ2T1E5bkI4dThZMjVqOWpnYWY3eThXaStnR3VTa0MyTTNpU2t0dDQ5?=
 =?utf-8?B?cHdZT2NiV1AwMWpyNzBvdnh0MFpGbEdjR05RdkEwejl5WW1lVmVub2hrRzVn?=
 =?utf-8?B?Y3hTd1MycXE3YjZXNnEwZk5vNFlBWDlZSXFnUkRVZUt0cjB5OVRCZ2ZMMzNL?=
 =?utf-8?B?TkxSSTMyenpwWjQ3d1VUTVEzOUtib0tIZHdqTVE1UWVsWlR6Um5yRDZhWmFV?=
 =?utf-8?B?VThwcWI1N01NakJPOGlnTGFaTTFrT3B5dnVUYlp5WGp1QitzRU9EYllMS3J6?=
 =?utf-8?B?dlZlZTFOeENGTFFOWVRxZ2VvRklWOU9vRnNTakRDcUZKbFJvV0ZPeXZHVHJJ?=
 =?utf-8?B?bmhvS2xQdWFaVk56Mm4vRVVEcCsvR25pbkdVeVZhdENSeGpTdStWUERFcWZs?=
 =?utf-8?B?blFzYjgrSG1oaGp5V3ZnMHdyTHQ2d3FieUtoWWRCTnl0Wi9ENjNFSEx4YUVs?=
 =?utf-8?B?TmpseUdhQmMxRytIYXR3SWVpQmwrUDYreE1xQ3FUdHJwd3c0NGtwcDl1L0Zi?=
 =?utf-8?B?WEJaQVpoVC9xSFdlbTVPbTQ3aWtrY0RGcUxPWSs3dUZhRm5YVWEvQUNEb0RH?=
 =?utf-8?Q?HJYI9tsVZ3ewZ+AkCt?=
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
X-Exchange-RoutingPolicyChecked: pJASwr/NbHoXKgfbbIuy24cCm26zUEBGTf8HinsU+l7h2SK7UtziPS+LMoNk5Fc5OBPTjEN7Zj/peKzRVT1zstegtibv4/VCpim3Dn4W1mFukidwmSC3WShUKJ7UP5Tucx1tiwFbHtSgWC0X/NVlPlfrErLSg10WFoxq/fllOGio28GozRZvRphwsVmJh3nzFXHMRz4J84eou6rycz1uXA43hsPCNPwxXd0EroatJCHgCmCs3kT2aap9a8gvJmKpHQKpam3/A3gQbjRL5atSxspxtlUHGljoBRRWRyUD/nKqwbkIvzg3Y2TaUVLvnTwyCP1xW387xbW4cit3/vBVYw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR18MB988372.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 618b33d3-3a52-466e-85cb-08df6596cd0b
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 10:30:46.9189
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: e3rXjIWVsssdQVBR2Ew92aURc3L7TPYvMKiehxiVYFDVdFTW2+nUqgOvvcxGCOEqEvO2ZVlrciYoGMMNnu1OmA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR18MB963051
X-OriginatorOrg: amazon.com

DQo+IA0KPiANCj4gT24gMjguMTIuMjAyNiAwOTowNSwgQnNoYXJhLCBTYWVlZCBbQ10gd3JvdGU6
DQo+ID4+Pg0KPiA+Pj4gLSAgICAgc3RzLmNsb2NraWQgPSBleHRvZmYtPmNsb2NraWQ7DQo+ID4+
PiAgICAgICAgZm9yICh1bnNpZ25lZCBpbnQgaSA9IDA7IGkgPCBleHRvZmYtPm5fc2FtcGxlczsg
aSsrKSB7DQo+ID4+PiArICAgICAgICAgICAgIHN0cnVjdCBwdHBfc3lzdGVtX3RpbWVzdGFtcCBz
dHMgPSB7DQo+ID4+PiArICAgICAgICAgICAgICAgICAgICAgLmNsb2NraWQgPSBleHRvZmYtPmNs
b2NraWQsDQo+ID4+PiArICAgICAgICAgICAgIH07DQo+ID4+DQo+ID4+IG5vIG5lZWQgcmUtaW5p
dCBpdCBldmVyeSB0aW1lLiBzaW5nbGUgemVyby1pbml0IGluIHRoZSBiZWdpbm5pbmcgb2YNCj4g
Pj4gdGhlIGZ1bmN0aW9uIHdpbGwgbWFrZSBpdCBnb29kIGVub3VnaA0KPiA+DQo+ID4gSW5kZWVk
IHNob3VsZCBiZSBlbm91Z2ggYXMgbG9uZyBhcyBnZXR0aW1leCBjYWxscw0KPiBwdHBfcmVhZF9z
eXN0ZW1fcHJldHMvcG9zdHMgdW5sZXNzIGl0IHJldHVybnMgYW4gZXJyb3IsIHRoYXQgd2lsbCBi
ZSB0aGUgY2FzZQ0KPiBvbmNlIDIvMyBhbmQgMy8zIGFwcGxpZWQuDQo+IA0KPiBJIGRvbid0IHNl
ZSBhbnkgZGVwZW5kZW5jeSBvbiAyLzMgYW5kIDMvMy4gVGhlc2UgZHJpdmVycyB3ZXJlIGJyb2tl
biBzaW5jZQ0KPiBhNmQ3OTk2MDhlNmEgInB0cDogU3dpdGNoIHRvIGt0aW1lX2dldF9zbmFwc2hv
dF9pZCgpIGZvciBwcmUvcG9zdA0KPiB0aW1lc3RhbXBzIg0KPiBoYXZlIHRvIGJlIGZpeGVkLiBO
byByZWFzb24gdG8gd3JpdGUgZGVmZW5zaXZlIGNvZGUgZm9yIHBvc3NpYmxlIGZ1dHVyZSBidWdz
Lg0KPiBUaGVyZSBpcyBzdGFibGUgQUJJLCBkcml2ZXJzIGhhdmUgdG8gZm9sbG93IGl0Lg0KPiAN
Ck5vIGNoYW5nZXMgbmVlZGVkIGluIHRoaXMgZnVuY3Rpb24gaWYgd2UgZGVjaWRlIG5vdCB0byBh
ZGQgYW55IGRlZmVuc2l2ZSBjb2RlLCBldmVuIHRoZSBzaW5nbGUgaW5pdCwgIGRyaXZlcnMgd2ls
bCBjYWxsIHB0cF9yZWFkX3N5c3RlbV9wcmV0cy9wb3N0cyBhbmQgdGhlICBzdHMucHJlX3N0cy52
YWxpZC9zdHMucG9zdF9zdHMudmFsaWQgd2VsbCBiZSBzZXQgcHJvcGVybHkuIA0KTWF5YmUgYWRk
aW5nIGNvbW1lbnQgd2lsbCBoZWxwIExMTXMgYW5kIGNvZGUgcmVhZGVyIHRvIGZpZ3VyZSB3aHkg
cmUtaW5pdCBpc24ndCBuZWVkZWQuDQoNCnNhZWVkIA0KDQo=
