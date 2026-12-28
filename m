Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=3.216.221.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798448749;
	b=JJjwErIFp3e81q5WgjZeIswe3goU2UHjChcU665Lo4tlKuLX1ddgaqcYJNPqmJRyMvzg
	 +y4za3BxcS7bBRsBok00Xk/oLh9isE47geQ5Sy6M5AaHRwC0vkt1hFfAweTnWiy6b+bzt
	 RtmgsaaHPJoOColaB23LjHIlD8W9ZbkYJoXfqO/YPpH0b3OXredsxCF00PPLq4uI8wfiw
	 8nSSHqdpX94eA2JxbffmUGnButVJnPnY4fyM0kD9XDapeLRbrD55/fPIUi+dRk3lcBRk7
	 mjKY1n9VfUnI1yXG/zL1upYl+gPKBnwR9fLY9gv+wmptSlhwj0aycD+Dktkv1PWES3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448749;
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
	bh=/1Mq93Crma1x1qeFnPgINguXzJ0Qj8bBJmJhcANsHlE=;
	b=d9HRBvLC0JS+DKrxD1PbM29mlnm9MEdbKpcqpRSSlIvinj2eT3pMBZEshI6WCpFmm3gD
	 a7ftuDlcLcnVXI+JiVZQ4zZF9WmY4wNdaebM2gaZBiiM7XswkZQxO90Rp6KnzLXCgH6jv
	 DhRLSTboXc0N7x3NgMMm/Klm57IgR8fxb1aAvWdwsMI0Vzk0JSyw1guoT2QxeDQuQhHfE
	 AVe93gxbjbOqkGdt9dkpMHWOsVMrwSfxawMHiYmTq7ft2EFmyyLLv21SCmxlIiCqVBU+1
	 4oxDe2T2M1LJUqTzgHN1NdO6kA3GdzdY++OVHGpOlKDJ7p8pdFaQXPaeog8SW1Up7AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=cw4uH4iL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=3.216.221.67
Received: from iad-out-006.esa.us-east-1.outbound.mail-perimeter.amazon.com (iad-out-006.esa.us-east-1.outbound.mail-perimeter.amazon.com [3.216.221.67])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B681606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B681606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=cw4uH4iL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798448748; x=1829984748;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=/1Mq93Crma1x1qeFnPgINguXzJ0Qj8bBJmJhcANsHlE=;
  b=cw4uH4iLeO/kekck/PcDe08NiMIex08TnFM4nXGAAgTyfLA7hri5IkTv
   ix3KBcX1KolisSjB+aSwlxH6IK+p96QFEivSLi7ZBUl521ASPnnY+WjXf
   SWifyuzDfua3jc7NFWhfekfnneEsZBM9njVkjFtdPcbBOG41xp/zm5Z3g
   dZVU9WGTFXE54pps+7fwBaCoQObDILMzzloqq4wy8xhhMxg4BTgQVFUCQ
   WhkMQoaVpQUsB+rOOS3TLLO4Wm6ffAeSr2bZwOKsudD+Z13iiWXnDl6nt
   0teM3Fv1j1Y3SfwKWVBCcBIhdNFv00GZ3MNo18s+qCOxEijsN79+MSfnk
   w==;
X-CSE-ConnectionGUID: V4iE9fwSQLiOPijIXpb3XQ==
X-CSE-MsgGUID: FvDekwbBSBupUtetLMG3GA==
X-IronPort-AV: E=Sophos;i="6.29,131,1794873600"; 
   d="scan'208";a="35416014"
Received: from ip-10-4-7-229.ec2.internal (HELO smtpout.naws.us-east-1.prod.farcaster.email.amazon.dev) ([10.4.7.229])
  by internal-iad-out-006.esa.us-east-1.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 09:05:45 +0000
Received: from EX19MTAUEA001.ant.amazon.com [52.94.133.131:16612]
 by smtpin.naws.us-east-1.prod.farcaster.email.amazon.dev [10.0.26.23:2525] with esmtp (Farcaster)
 id 5bdc3e76-04f4-4277-bcbb-35afe1be0a91; Mon, 28 Dec 2026 09:05:45 +0000 (UTC)
X-Farcaster-Flow-ID: 5bdc3e76-04f4-4277-bcbb-35afe1be0a91
Received: from EX19EXOUEA001.ant.amazon.com (10.252.134.47) by
 EX19MTAUEA001.ant.amazon.com (10.252.134.203) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Mon, 28 Dec 2026 09:05:44 +0000
Received: from DM2PR0701CU001.outbound.protection.outlook.com (10.252.135.42)
 by EX19EXOUEA001.ant.amazon.com (10.252.134.47) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58
 via Frontend Transport; Mon, 28 Dec 2026 09:05:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EPRWKr+DuXsmZXc/ReDD1c5GV10QnX6xP5P/u+hpF3YRYxH38rXxUgqTsy4EkrDQjFiV14YMBk12Mi2utc2i92whRm+Ae1H3qMFQC7EaV9vAC1zgpJKM00R4awhOxklO1oEQcFzIMyNDU+I/EEclbSlj3f567LTZdjeGZscq3qEwCfzFDs1Wz1BUTEvZgNibDjzQ6QO5sRm6uvkfC9cb21fIlDkjdG+dOX/UomWBc/Obee55b5bvJ74mAPdKc0MlaeQehPuIJMJBtrzjv6j/P5qrea1vC2wYND7kLKH9yd9Hi9RlrfsgZb12UABCuoBN6Gy2g5+nBmxHXkXvg2S+xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/1Mq93Crma1x1qeFnPgINguXzJ0Qj8bBJmJhcANsHlE=;
 b=HCgmMu2rIse+J5GBpq2wdptX1hRNOfNk39abr2UasDoWewd4HO50yj638s5X4VwtkE2t0oxAf7IZ9rZo1tb52qBMcidEkvYTQbtIYo3LGWG7SGewk5AStvilzexO0vaEHAfnZfOVtl03+z8xClGWUgvTTpt2cCVt13LHS5Ot7INWJZIPtxMUHSDsQLEXVL1e87N1JRFvaz0lTJeowGtnJVKtUiD1Ywxbm6TMeJhiTK/CINW8591a3webF7wuvqpHhUZXF+0jfJ5O75Vue2f5UdbDfHOWi3j7tby7GXXCpo4/aVK+Ne6GOVXcfTVuLDnCPkI10Yd3jLWnVXKdmm7e3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from DS4PR18MB988372.namprd18.prod.outlook.com (2603:10b6:8:34a::21)
 by SJ4PPF67FC7C8F0.namprd18.prod.outlook.com (2603:10b6:a0f:fc02::f22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:05:42 +0000
Received: from DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316]) by DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 09:05:42 +0000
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
Subject: RE:  [PATCH net 1/3] ptp: Initialize sts for each sample in
 ptp_sys_offset_extended()
Thread-Topic: [PATCH net 1/3] ptp: Initialize sts for each sample in
 ptp_sys_offset_extended()
Thread-Index: AQHdlqqdyX3pfa456keOcY3bhERMcg==
Date: Mon, 28 Dec 2026 09:05:42 +0000
Message-ID: <DS4PR18MB988372A1214C17A6CD92354334B722A@DS4PR18MB988372.namprd18.prod.outlook.com>
References: <20261226114652.3854815-1-saeedb@amazon.com>
 <20261226114652.3854815-2-saeedb@amazon.com>
 <ef84493b-5449-4280-b693-0410c3293239@linux.dev>
In-Reply-To: <ef84493b-5449-4280-b693-0410c3293239@linux.dev>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR18MB988372:EE_|SJ4PPF67FC7C8F0:EE_
x-ms-office365-filtering-correlation-id: 7fca9684-4528-4c59-1d31-08df64c1bff5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|7416014|11063799006|4143699003|56012099006|38070700021|18002099003|22082099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|10067099003;
x-microsoft-antispam-message-info: qQAjZcfcr0oJaQOzMuHBUYOz99yU7AWr1WZBp9Qig8Xnex3odC3A5Ae47/7YqY9K450ZaCkw1NHFDrE6QgV5r/ahMxV8diKSi+u0k8aN1ObdpPm8PufNJB9CYFG20lx4samJthf1rZuhNJCOcDUmYtoFdApm2ov6zT3J1GWNteK55zhpytV/6/wn4EigCtstbfjwqLYGMWWqZSLMfVgly5PQ1iPkAR5lkxTIa0p9h7wujnMIueYSgqJonxcu7L2ZxEp1alTWrCHMOkpwZDPoWQPdHdwGuh6I8wteUS6N0uHZ5G3HomeyBE2/wSWpyDvYUTJxmRnbdGFd8DQyg2MjLVISuxZUarCB+Scxle1CAGdMJ5QpgERNn0qz6WAvVgjGs3ySG6SS0CZhy75qtXeD+ja+d9Jv0bKwnscXGcuWkt8cfhngK2iwNlP0hcqaJ0h9oAavesftn1meuBZtrm5PFakwott6cuw1z7qWafId2EE8q7vTzj7/Pjlzgz5TScmjoKsCoK/gvu/KOJhSlJHAyWIJBcBMoKU7FLrQPXBELYGNHxUJE+NzKDZLYmqsCrah6SnHSfxG9C3EDK7yVt0upVxfls6n0d+KPq9JkYZ4AsIrJ11Vf9J1ncWm8pHrlumztbekFKdntrfCG2FdzYy0+uxxe1ZtlAK4db9rW86NpYM0DcXqFKLk3/hXkr4gp/ju4XyH/M2aa9dp6qZgt9lh8Q==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR18MB988372.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(7416014)(11063799006)(4143699003)(56012099006)(38070700021)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZTdkMVk4THJKNlZWelUvZ1V2ZHRPQUVSSkdPQ0JGQUdrc0pvMkFBVXZMNjYr?=
 =?utf-8?B?VGwxRUxzMVI1RzdzK1duWkJwWEUveWkvc3NyQ0kyUzArK1BNb01pT3REV1JZ?=
 =?utf-8?B?Vm05WEtrd2RXTnBGWmtqTFpaN2dsT2hRZXJJUzZnK3l5d05NY0l3S3RxZ0Rk?=
 =?utf-8?B?UE54S0pQTTJEVHNoajhwbFNiWS9Vb012Uk5RWmVUZmpLUTU5dXhncHZlOWUx?=
 =?utf-8?B?bnBJOVRIY0x2SHNiZ0Y1cjVBWHQzejhUTEU4M1R6UW1hSC9FakhOUURVSDZS?=
 =?utf-8?B?R1BQRWs1cHdHVm9vQmZYSUhWZWJrOC84UmdhMDVLczhQUjhBWlN6eWJCblRK?=
 =?utf-8?B?SHpyQlIxUVlZOCs5bjhMYkVoMXpSZGFPd3RidUIyTUNCQ0JNRkdPSGo0WHds?=
 =?utf-8?B?TzQwNVU0MEo5c0k5Y01BeVY0M3VDS2FLR3BMT1hGT0d6eDFMaFU5VVByN1E4?=
 =?utf-8?B?dGI3WEhTanBlWnc3NzlhK3NvZ0pqSGZNY3BmNFRwdlE0RmVPT0dEMUtuTE9Y?=
 =?utf-8?B?RVJTbjczOU5FQ2d6V29tdWEycjJBejVvWnpuRHB2Tk8vbHd5VWtxd0hqYVEv?=
 =?utf-8?B?NkdMaTNlWFFhOTh2Q0o2Wk5mZXI4ck1lVmRKZ2svZHBDWG5GSXpJc1V3ald5?=
 =?utf-8?B?OXZqSVA1MmhWK0hNM3BTakJ1N0d5eDNiUzJqS2NCa0ZsdmFmaDJmQ1dWMjhS?=
 =?utf-8?B?MlVESUVjeWEyeFZIYk1GYkE4Tm9KWXA2NUFkckQyOXJSOHpZR2M0UjBLQVNO?=
 =?utf-8?B?TDVVb2xyMTA5bGtuUVliYjVXOVZjUnpMcGhVZ3RzeERqVjkvcTRQZDJlLzZX?=
 =?utf-8?B?bGlnQ20yN2lqL1BuMVV5STNCT25KVzRyejh0eTMwZHMrQ1Y2Tjd1V3hRS1hw?=
 =?utf-8?B?THV2M1hIbzhta1poeUxlRkpwcUlmci9jemFUNk4ydVpoSWdkV1RQK2t6V0I2?=
 =?utf-8?B?ZXdRWUVhaWpxcHVrN3FzUGdmN1d5eDVlSkFoV2dWN1RPRjk1YTBMdGg5T3oy?=
 =?utf-8?B?ZmN2TWxHdjVtVVp5V09UWncvUGVuVVl5RnlZZkJyODdJay9aZGdXOTZ0clk1?=
 =?utf-8?B?ejNQU2hCMkNabHlLYkRkVjQ4K1c2Rk9VcndPUU1VMGdmQk5nUjNDWWwvZ3ha?=
 =?utf-8?B?MjlUaHNhLzhqOUMzYWVZQndtTW9iTlJPVVJZKzlwa01ucTVaZk5XR2cyb3Iw?=
 =?utf-8?B?bmNnVTlzWlQwL3RvWUxKS3BvWFh0ZmlUdWlGZ1RIVmxROUZxYWVMcHA4WFNE?=
 =?utf-8?B?c3VLVzNpbHNPd1NlK2EvNklleWFzT3dPWWV6bzFzaytUbjRhQnRJZ2htZkNn?=
 =?utf-8?B?cHpsK3RaQzFJT2IvTkFoSDBSWElUNlpONEZXcXhVbW1Pb2E0SmduWE9uSnBV?=
 =?utf-8?B?VmlRWkNIYmhyeWk2VC9kSHkrSFhTYnpxeFBKVTRwVjBKZFdra0toUkpxR2lm?=
 =?utf-8?B?RkNVV29TZDR5dFRSSUd1Rmk3WnhFVjBRN0J2SXhJZFlYYVFXNGxUMHlBQSt0?=
 =?utf-8?B?RjA2Qndaa3R2RWsvKzFTNjYweGVxREYvMWF5NEo4ZHJIaGEvY0Z5OHF6Wms0?=
 =?utf-8?B?MC9iUkhKZW1HQ1IwenM2YU5XUkVINkRIaVowWmJuZ3lURDU0bXIvZksydCtG?=
 =?utf-8?B?YzVZZ1RIb3IyU3ZJSE1zb052KzBrT0VLS0NmVmpab1RUKzFuY0JMYXoxaVFz?=
 =?utf-8?B?dnFQU25SMG5JaHhVL29nUFVXNXd5a0pnMHR5RWttajVVWVJpbVY0b09UZjRw?=
 =?utf-8?B?YTI5bDk0a00yWmVJWnNDTHRpNnI2MFB0VG5xcWl0K29Iam9lcWE1TG1BY01E?=
 =?utf-8?B?UVplYVZEaE42Qlc2QXU1a0w2bUpRUTMvamNiSzhMcVdpbW1jVVZzWldsb1FQ?=
 =?utf-8?B?N2FveXNpTm8vdHAzR3hBelpUbWU3VXdpV0IyZ3dUdi9RT3FGK3lqWnA2UmRG?=
 =?utf-8?B?N1lyQUI5dGp3NWp1RFlYL0Q1U21VZ2E3VlJtcVdiSERINm9DLzNjRU9FK1ps?=
 =?utf-8?B?U2RRd1Robm5Zem4wdHZXallSY2NrS2wxNlhoUjJkdktWcDJxMy84U0tkTmt5?=
 =?utf-8?B?Y29kTmh1RS9DK1JXWCtnVER1bFY4YWZiRitPcXdwRDZHWUw1UjRMdTlVN2JN?=
 =?utf-8?B?cE5xa2VwSWRGY21LbUpGblhpMEluT0twZjR2VTU0ZTdaa01aZ3JES1FaaEpQ?=
 =?utf-8?B?ZVpTb3Jqd2h3TDM2TDZBZG5pajk3Ly9Hb2pMTUtzUzlKbmVNaEJRRHNUaG1F?=
 =?utf-8?B?bk1HeE9nN3RkaXp1SUwxZmc3bVdvNktBSnJIZW4wNExhNVVzVXh4QkhsS0w3?=
 =?utf-8?Q?kRvLoca/rjmypXkE6w?=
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
X-Exchange-RoutingPolicyChecked: kTegm7gTFWcuT+NCJQMf+IDesyigzvzJiAQ9JtUrAPFiFyIm5nSfTtjkT75MT4yJAlSJEduKImroBNIDEt5+poKDEqgYlNU4712JyhGJpNt79Ya0Bubpr9xKCBLG1NqnlWYnEt203GUF8XRHe86PKqNBlFZj7WUQ6Ekz9bU4s1FuDdFgXwrOK5A9zIg5UA9QEExjTXz+M9hMJ0v7vv8jBeefEjfThzKHaQHd3SxID5tsKyNUkHSasaI4BBS+ZXsrYmB+gkMzgchMBFHE+80sgc6RneKdTmgcOtvPL8tfjkASPHnF+arQCMMJSr6rahSX2OwmoBm66VPdlwBzhV2K4Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR18MB988372.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fca9684-4528-4c59-1d31-08df64c1bff5
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 09:05:42.1581
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: aI2MYGwWNeRUw0q/0IMDILjkNWdEeU0hZDkgvk1647JoJ34wengCB+MRXX6uK1m82VVBMF44TbAEylwYbcvnKw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ4PPF67FC7C8F0
X-OriginatorOrg: amazon.com

PiA+DQo+ID4gLSAgICAgc3RzLmNsb2NraWQgPSBleHRvZmYtPmNsb2NraWQ7DQo+ID4gICAgICAg
Zm9yICh1bnNpZ25lZCBpbnQgaSA9IDA7IGkgPCBleHRvZmYtPm5fc2FtcGxlczsgaSsrKSB7DQo+
ID4gKyAgICAgICAgICAgICBzdHJ1Y3QgcHRwX3N5c3RlbV90aW1lc3RhbXAgc3RzID0gew0KPiA+
ICsgICAgICAgICAgICAgICAgICAgICAuY2xvY2tpZCA9IGV4dG9mZi0+Y2xvY2tpZCwNCj4gPiAr
ICAgICAgICAgICAgIH07DQo+IA0KPiBubyBuZWVkIHJlLWluaXQgaXQgZXZlcnkgdGltZS4gc2lu
Z2xlIHplcm8taW5pdCBpbiB0aGUgYmVnaW5uaW5nIG9mIHRoZSBmdW5jdGlvbg0KPiB3aWxsIG1h
a2UgaXQgZ29vZCBlbm91Z2gNCg0KSW5kZWVkIHNob3VsZCBiZSBlbm91Z2ggYXMgbG9uZyBhcyBn
ZXR0aW1leCBjYWxscyBwdHBfcmVhZF9zeXN0ZW1fcHJldHMvcG9zdHMgdW5sZXNzIGl0IHJldHVy
bnMgYW4gZXJyb3IsIHRoYXQgd2lsbCBiZSB0aGUgY2FzZSBvbmNlIDIvMyBhbmQgMy8zIGFwcGxp
ZWQuDQpIb3dldmVyLCAgdGhpcyBwZXIgc2FtcGxlIHJlc2V0IHdpbGwgY2F0Y2ggZnV0dXJlIGNh
c2VzIHdoZXJlIHRoZSBhYm92ZSB3b24ndCBob2xkIGR1ZSB0byBzb21lIGJ1Zy4gRnJvbSB0aGUg
b3RoZXIgc2lkZSwgdGhlcmUgaXMgdGhlIG92ZXJoZWFkIHdpdGggdGhpcyByZS1pbml0ICh+MTA0
IGJ5dGVzIG1lbXNldCkuDQpPdGhlciBvcHRpb24gaXMgdG8gcmVzZXQgb25seSBzdHMucHJlX3N0
cy52YWxpZCBhbmQgc3RzLnBvc3Rfc3RzLnZhbGlkIHBlciBzYW1wbGUgLCBzaG91bGQgYmUgY2hl
YXAgYW5kIHJvYnVzdC4gDQpzYWVlZGINCg0K
