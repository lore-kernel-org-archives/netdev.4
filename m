Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=13.216.54.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798714001;
	b=CwFvaS8BrCkw7fO2OQqvEZOh0Voz1wTRtOewmxYJwgrQELPGHc9qVu1EungNZDg0eSgd
	 CghonHvPjgkOXzTuFa7Pobco9EB619PWIzrENR7dEte1FdoGDTj9NhTLFqnpAHwV6/quu
	 mF+rQowfY1cWAhgzfY+t4hBkfEMEFkxlbooHuoj3GVkiIGPy1QnCZa7BqJpQ6PiymI9HA
	 fJY+UlVM1zoVEbFBfKKGpCEvpHWt5Jm/S1M+x+Z7SHEshiCnvnyPi84zKubf+EdEnznLg
	 riSXkfhWKjOT8czyzn1nRw/20DG7f8NmqnrTKu7FeTIQ9xR4kuQmfU3Glae9unKNFPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714001;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=O7/E3+wVr3V8Eg0P5WLdtAQH8TnRg5uavPuYj5nLNFU=;
	b=tQLy7JP41OJfC7MzjYzcQhzYc76fErLNtE+V4Gis95+ANcnJUcNOkDx7GzxVpK/HhYe1
	 fdIffC0Zqn1tO1kFtqZnMd9542UKfa7aByJj1iY1zQZrM4OpGVwq5O+SLv1n8E0PF6FKm
	 kVJ/uRbNMcBCYEO2Ci+SLhsPfBXXEvW3TOpbqe1oF9sQnzSbrsw3hg3DPOvNjUSrAO3AI
	 eldnicUXFrY4ryecLdMKdQIbroFwYgONPXWfYwPoxCPvGil8CLkz+m5qn+5T2by4yFrsk
	 EUzbyRTd4l7BzZDop3+lhVGBxLhvWyLrCahCfsRSGpYWsEPm4Au2WtutJjrkpib6uFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=LkV3m7y7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=13.216.54.180
Received: from iad-out-002.esa.us-east-1.outbound.mail-perimeter.amazon.com (iad-out-002.esa.us-east-1.outbound.mail-perimeter.amazon.com [13.216.54.180])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3688C606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 10:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3688C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=LkV3m7y7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798714001; x=1830250001;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=O7/E3+wVr3V8Eg0P5WLdtAQH8TnRg5uavPuYj5nLNFU=;
  b=LkV3m7y7vzCmxFaWCCjcHt2+Q12UC04qgiBx1dEGdi95KPLgrfz1t3rI
   5I09B3yeh/DINbd9t2ONRlfmgzldyPo4WSZnd4GQcwR7ji2QgiVgquTa9
   Q1bdei8IyBzRRpF9RH5DmUbkDxMQh5McZ1B4lni1xuqwniywLzB79lMju
   6r/2XSHCEaK84IfzKAeGGEDPvEHWN2jE2oTFKpEREKcl9hCaH78c2CjAI
   flbrjkv0jMrkWo/m/oViFgGSqB3xow1xm7oLOD0WB6fhAcOtR6CUVMJOd
   ZbLWrhLMX7m18Q3BW5YOh0gxaxglBnhwSGln4XXo71gswjYGnmqjGjUB2
   w==;
X-CSE-ConnectionGUID: NPgdTx/wTx6YrB56109QvA==
X-CSE-MsgGUID: nJViDkIqQJOVt8K+mDY7zw==
X-IronPort-AV: E=Sophos;i="6.29,138,1794873600"; 
   d="scan'208";a="35660185"
Received: from ip-10-4-22-235.ec2.internal (HELO smtpout.naws.us-east-1.prod.farcaster.email.amazon.dev) ([10.4.22.235])
  by internal-iad-out-002.esa.us-east-1.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 10:46:38 +0000
Received: from EX19MTAUEC001.ant.amazon.com [72.21.198.66:28177]
 by smtpin.naws.us-east-1.prod.farcaster.email.amazon.dev [10.0.32.180:2525] with esmtp (Farcaster)
 id c515114b-6c82-44a3-b6a7-a3f4f59ff09a; Thu, 31 Dec 2026 10:46:38 +0000 (UTC)
X-Farcaster-Flow-ID: c515114b-6c82-44a3-b6a7-a3f4f59ff09a
Received: from EX19EXOUEA001.ant.amazon.com (10.252.134.47) by
 EX19MTAUEC001.ant.amazon.com (10.252.135.222) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 10:46:38 +0000
Received: from EX19EXOUEC002.ant.amazon.com (10.252.135.179) by
 EX19EXOUEA001.ant.amazon.com (10.252.134.47) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 10:46:37 +0000
Received: from DS2PR08CU001.outbound.protection.outlook.com (10.252.135.199)
 by EX19EXOUEC002.ant.amazon.com (10.252.135.179) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58
 via Frontend Transport; Thu, 31 Dec 2026 10:46:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WUGWuo7IM2ZIlZgyZRDXnHN6vumbZaxBE2SYIWbWSRMwlB19K4bl3mewpQniNrZfhXx6mx7sN/o7VUGbv2vvKCcp+PsjUUG2zJY5FXrR/fEPSc49+Wa5NH2vt1ksueoydoO5Pghf5pfAJ9VHJk/gdHObnPwfBOFQZQ2FbfhuHh2IzQQbNILavQ4fIRRkke+MPn06wuFIuNfaGg4MDjKqY3iMVgRGrfnt5wYioGJIQ+60TDcqt3QJglk8QRqncb3hxOPiK/LRrQGKT6KeLSpZj4m+WDiRPZXBHg4RDn0kMviMqVF0k5YnX/NVFIlA0oVDS9MKdJpH8qUaNXznj+QKQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O7/E3+wVr3V8Eg0P5WLdtAQH8TnRg5uavPuYj5nLNFU=;
 b=gojs/LzeoIA1qRpS0Wnt6L6LQ+T7isBKXsufN6zZPPpLd8jPdXO28GAOcKbzOdcbbDCpDaYlZ3BmztLZ2Ks9WvqOWqZIib+0cMc7PwLwNvdierrx/JNvhjgn4ruMFxMoI1pBhcrK1D1no8MWwAtuyizAi7ZzMnav61cGDWryYJgnvdOH3l9ppxjtyMwg7sAMyvou7czoqZLId2GFkZCilMzr3dBl2M+AmGPks3Z3CAQL4E+W+gYL7hBndIQTpZINYewN2ZvOYSrkyaTTtXmwBD1qT6s82bJv18Q4+FelyoT+JWfbiP3qwnF0t6qlGY5BsFP4H1y22gu0sfK2RObcWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from DS4PR18MB988372.namprd18.prod.outlook.com (2603:10b6:8:34a::21)
 by LVUPR18MB988355.namprd18.prod.outlook.com (2603:10b6:408:3a2::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Thu, 31 Dec
 2026 10:46:35 +0000
Received: from DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316]) by DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316%5]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 10:46:35 +0000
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
Thread-Index: AQHdmRQ0RtrU2TRmV0+gns5WNnsPSg==
Date: Thu, 31 Dec 2026 10:46:35 +0000
Message-ID: <DS4PR18MB98837271945E21EAA9E3B6539AB72FA@DS4PR18MB988372.namprd18.prod.outlook.com>
References: <20261226114652.3854815-1-saeedb@amazon.com>
 <20261226114652.3854815-2-saeedb@amazon.com>
 <ef84493b-5449-4280-b693-0410c3293239@linux.dev>
 <DS4PR18MB988372A1214C17A6CD92354334B722A@DS4PR18MB988372.namprd18.prod.outlook.com>
 <0480afb2-7cdb-4cc4-8a24-e5890872c4a4@linux.dev>
 <DS4PR18MB988372C6627C614F64A5A386FCB721A@DS4PR18MB988372.namprd18.prod.outlook.com>
 <aaa55439-b7d4-425a-9b61-e599bdae5821@linux.dev>
In-Reply-To: <aaa55439-b7d4-425a-9b61-e599bdae5821@linux.dev>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR18MB988372:EE_|LVUPR18MB988355:EE_
x-ms-office365-filtering-correlation-id: f2c1e1d0-c956-44c3-3c00-08df672b5713
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|261223233116899003|376014|7416014|261026140227099003|10067099003|6133799003|261022105027099003|261009223027099003|261021121427099003|261026121527099003|261028144727099003|261022075727099003|261102123227099003|11063799006|38070700021|56012099006|4143699003|22082099003|18002099003;
x-microsoft-antispam-message-info: iMYrn4NXMSy46NwoWq+chn6irpC4s2devuOUzI5PE23mSvck2YyCKPLCg/uA45d5eFoRzF0bM5EAZDOXxzWBGYbLfzUtKRdG72BN16PhlzB471qHThVyRXrY/Pz6gAjAZyRwQolzre1C9Wz6btctgDbGCJX9v6hAiMwlNjfwPSjMYd2nxlM0zm8heJJf7ocEeV9g1gqGnXMCFTNjw11tPMfGABg+vVYz6Q2sKy+MqSiTDNzvLKMJbATVDB0AM0Apgq35x2y7giA9i/6nkZt/vC0KbknHB2g8AwaE7tUJNbV+7hP6vpxiltfOlgRENXlTrD0HlcES2Er16cJWBETsccOSf4w6lgcbyj0PIpfLE4ji4UTXBwA9c94MljIMEN7BVch2ot6h88iDIsIVeBX9bdacO+zZS/h+CcuXFTDBN4ORvCtmmI6G9D4lwoXYJZKTCAXhByUtfnJlv7ZuYDs4Rr8hrZyhZkZ6SoMSgsls1b1J58153QROldV37O45okbP+umawbsKwTQsStSs3Yyu8KNPgopDyFB4crzmRZDyRYkU/4Q8gseXjkjSOr14/68d/huyhaBktR2BuIf0eqpet4a5tJGJfN4x7aFcdnqL09n0uUF7YYF4cm3+n50k/V0E/xq1HXOvvCtD1Xov5c7+0WER79OcVcegAVipW/ecosycywOvFafsE8fFCuPFM5vW8JD3rtJZc30rqYIvuOhSqn5WIfqG8Ickfo/Y8k/79jY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR18MB988372.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(261223233116899003)(376014)(7416014)(261026140227099003)(10067099003)(6133799003)(261022105027099003)(261009223027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022075727099003)(261102123227099003)(11063799006)(38070700021)(56012099006)(4143699003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QnNLOUdFaU1BQmpaejZ0VU9wQkUrM2Z0c2U1N082MVh2YXFJWmU4QzJYSDUr?=
 =?utf-8?B?RWgwSkJGaW1uREVjRGllazRMR1VNSEtOb1hoWXRVdTc5WWtqTVArSWp0WlRt?=
 =?utf-8?B?RzlRL3F4dENNYWtlbUZkZXFWQlBWOXpwTHF2RjJzWTdsTmMxYUE2UVRGc1pM?=
 =?utf-8?B?dDMwcFNRL1dxMzI1V2FVV3owcXhuZGNINzlIbjRma1hsVWtmVTlWYmgzYldj?=
 =?utf-8?B?ZFFNeCsxeHMvSDVEQ1NMKzJBdkpaVjJFLzd2OUZNRHlNQkRvdFR2OXFuR0dB?=
 =?utf-8?B?NHphTmcvcXRpUWNvZnJWVFhyc3ZmWTlmUE9tNzQ0MHlCTk9nMHVwRnAwRjY4?=
 =?utf-8?B?NXUzdlFtaEVwakNpK2QvY1FSd1VOZGlnTUVLYXgxVzFrZnI3dGU3QmRFSDhL?=
 =?utf-8?B?cjQ3a3hTcHBxbVpFSHZkR3JtNjhsSkJtZSttNXo4QTc1cDBPQ21zUXZnN0Y3?=
 =?utf-8?B?b2l3eVZrWGhQdFZrcVkraXZ3VVhuclN1d1VoTXBrMjBMZW9YK1JSRGkvK0lo?=
 =?utf-8?B?a0lrcEpsdzVQQjQ5VlF6Uk01NkpLQnExVXNjTFpZQTYwNVVqbWRLcTNKMTNm?=
 =?utf-8?B?MithanBJM3dneVBueXNldTAzaDRUQ3E5eTNwcEFlZFlyaVUvVGJxbVZHS1Vq?=
 =?utf-8?B?amF5ZWlhYmlRakJ5bGlvdVRYMEVQZGx2TnBCK2IrR0xaYmZoM1hYeENKOEhH?=
 =?utf-8?B?ZUEwWjdORU9VR0tzUlVWVFgwTTBaY0tyU3h2RGlRSng1L2c4aWNiRGJjeWlh?=
 =?utf-8?B?VUxhTDdRaVNOMTdUSm5IUksvNGdJcjljZmV4K2pkeWZ1NEJyd2JsZmQxd2FL?=
 =?utf-8?B?OTNSY0EwbmxkYjNJRmc4V0RTdW9hOEIrUnNyOGdjVVI2SmpjR0xrRXRKK2I2?=
 =?utf-8?B?YkR0Ti9lTFpvSXU0RXo5SmZZLzBKN2JSdTNvbFQzQVhkd2tjdGlSa2NCUUxI?=
 =?utf-8?B?OHkwU2Z3cjFteHhyTFVhQmE2Nkp5UDZ1TUdsY25aSzlKUXQ1KzN1TDFDOHVH?=
 =?utf-8?B?SjV4RURWVVkyVjZOZjFSVlozcW0vVXR2VTRrK2FjelA4N3lBZUFTM3kyS29h?=
 =?utf-8?B?UjRsSlM3VG9GK3NKUDdXVGtqWUhtTnB6WVVkeFFCUURhQm92bGVPQ0QwRlV6?=
 =?utf-8?B?QTE2TXg5Yy80REIxOFI5QTBRczNaZHUzQnFCblp4ZDNmOFNMbklGNUdqUU9H?=
 =?utf-8?B?cmRaU1RCdGlhOUNwT0MxdHBDMjRCakZWYVRYczZJTU1tUis2SU1TK1l2STg1?=
 =?utf-8?B?Y3g5ME16emQ5YVIrWldyQm5mTXhjZ1BTdGtnRFJvQnJaa0xxRGRmZ29NU1dK?=
 =?utf-8?B?RFRBRnMxRm4rSlRaS0s1a1o1L1pFekcyRm5RSkMwNTkrUERETldMRWE1Qnlu?=
 =?utf-8?B?Ym9MdkJ4ajNPM0xJMzU2aHZDNXl5Z2VCMk8zSnJsSTJ1Y0hXZHBkcFBYdGJM?=
 =?utf-8?B?d25nc20vbG9kMzJXSzh3VjVwZDRmQXhJVFA4NFh1UUNibzVQY0hScWREVlNT?=
 =?utf-8?B?cHJSaGNITzZKc2hmZ1hOTC8wQXhkRFR5aCsvVlNvZ1p0aGZXblJWVytid3hF?=
 =?utf-8?B?cGNPVnhSUVNDeXd5U09HQUkrV3dTcXFvS0pjUExHL3pqd0Z5MjA0ZWlWWURO?=
 =?utf-8?B?UXd6dEFWNTNlOFJNOFQ5eitDWllTVDZLV3YzN28xbUw2d0FlQ0xVS2xmQVFY?=
 =?utf-8?B?dUoyWldKQnFiTS8xQUdOZ2VmMHBNMS9LeFlJek1qaXBrTXlma2ovY0lZK0ta?=
 =?utf-8?B?TFQ3eU4zcjN1dVRjcnpoREJacm95QVVKelhMVFpIZGVpQ09TOWQ1bldYOFJr?=
 =?utf-8?B?RWY2Qk9Sc0FQRXpPaXVXZW1XVFo1SlJDWnhONGRtSHNBT2M3ejFaaGJJY0Z5?=
 =?utf-8?B?SURjanhxRjlCTWJyYlI4UjBGbVVCUW4yNlBSZTJrOVRhaVNpQXprcFpldWp6?=
 =?utf-8?B?aHpDZzI1UFRUam9qZXFTYUVOOGJKTXlSMVVtUzBmRXNKckdlUnQzUFF0L0V0?=
 =?utf-8?B?K1Q5OC80Q3I4M1BuN2dpTGJRZlBsaEYrMkpBaklqZnhUVDd3NnRBaUdEZjdL?=
 =?utf-8?B?TExCSi9xMDRYT3lsakdXSi9kdVpTdGFMMTlKaXhRUENXcWZFa2JtNlhLY2F6?=
 =?utf-8?B?VEd3b0JNOGkxd0pqZVplUUVrbFh4V2tGVmxTK2doKzRUTmoxeWFSd1pJclJz?=
 =?utf-8?B?d3huQ0JFVjRnRExvT3RSRXN1NTVUclZGSEJreE9henpvR0xkMjhlQUE4akVa?=
 =?utf-8?B?MUpSVzNQYndJaFZRSlpQT0N2L2M3Qi9JMWswV01xbjN1b0M0SlozOThrNVNX?=
 =?utf-8?B?d2RvdHdxaTFzWGNBQlZSc09wNWNxSUJpT3gvZWR0cit1aFN0ZnQ1QnVQdzdz?=
 =?utf-8?Q?Z0dS58oEBcK9z34F3tCsWSnPEEla+dtGlPBNH?=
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
X-Exchange-RoutingPolicyChecked: KsRoF0kWv4jNf/aRhW5ugR7rScVIoi89wMRURWtFfYKHrzj8h5CLpVQJHXdSpSrc7bHv62vUDfPGiVNb/vqa7/owHxXwFxZC0o7klC8ApjTOquww9GDrwY2tElehBP/uCQ5m534L6EYGrM0RUu63OHAd0ksoQyZCKVPlKQLRWnOfXxjMyEqi7FR41rlcJYDB9yJy1ZSmaI2/rbUH7KsiLk4WBsW3PhNZaEzMWhY6GRh5/HhdqlVphI3JtsC7ZY3Q0f2TiNB3D0mVQvK2c23+HcrLoKHpgbhoSrgqxVV9YygehKohHvmUssEIPRri4jHcAP3x/ybMQnwvo4NICrw5Sg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR18MB988372.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2c1e1d0-c956-44c3-3c00-08df672b5713
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 10:46:35.1830
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 942lj74lKudK7dzx8xzfbOygw0yVA60H50RK/J6zZ5bMkJhvCw5jwIyVwErrBZgp6RUfB+pSjsbGIm8P8FDuLg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR18MB988355
X-OriginatorOrg: amazon.com

PiBUaGF0J3Mgbm90IGZ1bGx5IHRydWUuIEFzIHlvdSBzYWlkLCB0aGVyZSBpcyBhIHBvc3NpYmls
aXR5IHRvIGV4cG9zZSBrZXJuZWwgc3RhY2sNCj4gZGF0YSB0byB1c2VyLXNwYWNlIHdpdGhvdXQg
aGF2aW5nIGFueXRoaW5nIHNwZWNpYWwgaW4gdGhlIGRyaXZlci4gTGV0J3Mga2VlcCAwLQ0KPiBp
bml0IHRvIGxldCBkcml2ZXJzIGtub3cgdGhhdCB0aGV5IGFyZSBub3QgY29ycmVjdCBpZiBubw0K
PiBwdHBfcmVhZF9zeXN0ZW1fcHJldHMvcG9zdHMgY2FsbHMgYXJlIGltcGxlbWVudGVkLCByZWR1
Y2luZyB0aGUgcG9zc2liaWxpdHkNCj4gdG8gZXhwb3NlIGRhdGEsIGJ1dCBkb24ndCBhZGQgbW9y
ZSBkZWZlbnNpdmUgY29kZSBoZXJlDQo+IA0KQWNrLCBpbiBuZXh0IHZlcnNpb24gd2lsbCBkbyBz
aW5nbGUgaW5pdC4NCg0KDQpzYWVlZGINCg==
