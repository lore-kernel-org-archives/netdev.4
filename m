Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649965;
	b=0leQR4KrYNzsOoWmFT7xMuYuGVxyDPQYg0t9oGOl92s23qVFmabIYR4nRDwcRgqCl4/J
	 qkrvIoIkTeBETXl/U+uKocWI+4bEAoAVSJ703WLs9CtacBOJrmbLUMVw8uNQdUJfvkYjs
	 HC5mxqPOVlQ7lbzym3iOLjcNFm1JleF78kzhZBuFJZiXyYuE6TKu8QGRf15JijSSGg5AD
	 Jef3acf68DtyF/Gk6u2tyIT7XwMs5F7e1DuGNSfX8VfIy5MO1F8ofDg3RmdaoStA1V+Mh
	 nFplU1uiKsvvKW3p9R8JAl/aRsCP1jMq0Uj3nbWT/+8pvWoZ+mJUMC+9xXSAjyWDR6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649965;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Lg3ruAj/qtbzkSLKFZFq9CsKEiTOyHPqw2Xc6iq+iPk=;
	b=BWxd3mh9KROa26SULlhZIYFOI8bi9nmPgFxxZg13JBH+HtY7TwI8goOcBnK28VcEI5T4
	 Y3E2MDnhDT/V/qD/tHkfUGlXPXQUt2WXlIA8NdaBtD1TiGk1vxaCK3yeoDeQgy+7JSPL9
	 pVsbAEp9mfYNJA3B08QtyX5QgZW+FPKWfo5k/XR0yNWu/RYE+hnAWZGdbbpnPukE/5bp/
	 iiXITEIB10kbICHyAGWOhZ3Sgzp0N07H5z8+0I/eH8te+1xVjlm/9J2nahkXYXH6jxt9w
	 8TzBCbs4bErZVk9tebnaGe9fdPAs0o+j1nuv2AoSOSCEgd5vCH8fpSFvixXZ8xHvKfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=WyHVFWPe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.7
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010007.outbound.protection.outlook.com [52.103.43.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37182606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 13:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37182606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=WyHVFWPe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HUiO7K1PKXF3uoiD/kWUSld0mhOVVR1o5cb4VDQmur/ax9wIH1n4Rbyw+xUvoPzH5JOYutC+zb46DANYcGy/tG8+1eWph5S+F7yS8qnsMtMKWjHZDGH7fwEyRaYE/M5a53Ry3GeFjPBsn1yU94k60xyeRj5YFo5HC+dRvatD29boZW0G5nQ5HRtxOCM5q7ydYhdMdQsWKRnsQtb1BC0ERT3y76EQ6cgJJ6O/kWDnlGP0mfch/+H76NuAn99tIRpQH6EvsYCC0KWZYB700bEUNEy/mDLHinuEPPor7cXz8q4eZJhgkLSAIT7j/iV5HRCoJB6m9keJFknbLzhDdS9Jmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lg3ruAj/qtbzkSLKFZFq9CsKEiTOyHPqw2Xc6iq+iPk=;
 b=BzgU9CmUBklFpGq0+XzFMyf0dLBc/0IIz8hgmcIfaddCZDzGUbpa9eGFKbQWxTlc4Ubkw/yG5CRwTY29QYi31AJf3lmLz6Wu4/xHAYPNFyAq8fAjA+VHjWvPOLhvj8nL0662kIgyQamNSVs74LbxUzp0NwDDTyEcG88UO+AKaqDBi6k2yxLBAeG5PFWzscomr0Nyt129KCez5TNHG4TOW0/dvtST2+YVMOBW+ASf+Po51NpRfRSDxzha9HzaKYAd/6GnhOzcgwxfbygpmfRuMa3kidsrVLtgTLKFgjDioNmwQIwXMaIXiBHqCNCvmWG1awNpFo/iQslpLX8v4+M9qQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lg3ruAj/qtbzkSLKFZFq9CsKEiTOyHPqw2Xc6iq+iPk=;
 b=WyHVFWPeAp9K9Md/vWNDoZ5THP8iCGvOV88ZBOTmUSW7Mj6PeX/xxrnunbTOLmaVmGuWO+dmI5WTyQhyw6olNJhwSDuDrWPVB7f7q+AH3dDV3ufe+zhbkh5kOLH7b10sp97i1pvd+EzOENE1eIaA6G5rMg0+CW88Jc8v/2g+Diy9EdKlttMhOehAxFIjh12rE83wCfV72RvmSjq3tUJXjS5hW73OxvgWtevvBJtUkE1vYk3orcYj2OoD81Wlgw+HEfHgZrSwJVWgnnS68xq45ehfHjI+MPlczdS8mD3aTpj58GdyN8zDvIOmleJEAPe9uRrL7LSOyWf3g2Y7L5Mtew==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by OSOPR01MB775387.jpnprd01.prod.outlook.com (2603:1096:604:4b6::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:26:00 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:26:00 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_net_0/2]_vhost=5Fnet:_do_not_spin_on_TX?=
	=?us-ascii?Q?_errors_that_a_retry_cannot_fix?=
Message-ID:
 <OS3PR01MB102515FE1417EEB5B4E13DFB3E7572@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowangio@gmail.com>, <netdev@vger.kernel.org>, 
	<virtualization@lists.linux.dev>, "Yunjian Wang" <wangyunjian@huawei.com>
In-Reply-To: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
References: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
Date: Mon, 7 Dec 2026 13:25:53 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TP0P295CA0057.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:3::16) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <290c0cb6-c74d-43b3-ba5f-21eb3519750b@milk.local>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|OSOPR01MB775387:EE_
X-MS-Office365-Filtering-Correlation-Id: b04c7938-85b9-4cc1-07cc-08df5465a21d
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|8022599003|6090799003|24121999003|23021999003|22091999003|25031999004|55001999006|15080799012|24021099003|19110799012|8060799015|25010399006|440099028|3412199025|4302099013|10035399007|3071699003|1602099012;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?OFc1Qlkza0VLQkpUUHFBNWJRSkV4VkFDZjk3eFlOYnRZZllKaXZmakRGTFVU?=
 =?utf-8?B?V3ZMSCtVcUcwbUNodG1BYTIxcm5RVExmSEo2aG81dzB5U2lvWDk5cGJCYnN2?=
 =?utf-8?B?M3ZzT3RqN2t0cDE4WjhueEE2SHZoTm5SZnQ4cVVLcmVlMGREc0xsZ3Q0T0Rs?=
 =?utf-8?B?TytLZVVQdXh4ZVl3ZVZ6dkhicjhiNDR1UkErK0NuRlIxbWZrZmhFYTVzMDZ1?=
 =?utf-8?B?Vk5tTHpQQW5wY2NGbUZ4NzlMWTNNYTlrT1BYYW40Y2tkMGUrRXI5K25hSjha?=
 =?utf-8?B?bWhKWUpaS1gxNURMcjduVlhrb3BHcXJSS1FLclNxVWpvQmVXNzI0UmlVSkZw?=
 =?utf-8?B?WjJkYXNTRG5kTHRHNy9hZ1pIcXo4dUVNTWtWbndTaWcxOW5jMDBiTDdINEZn?=
 =?utf-8?B?UmFjbVlac21HM3hETVl2TVdnVXFwcWxZbTFYaWFsT3ZLaGdSY2ZtKy92UkJm?=
 =?utf-8?B?RGdjYW9vakZ1ZTFLTG1yeU00WGVjd3VXOW5aTDNCWnFHaVkyVExRRkp3dXBF?=
 =?utf-8?B?WkdSVXNZVnZrR0lnQmhocVVKUzRMZDRhQnpzMGdRS1dBTmNLN00rY3JnNWhw?=
 =?utf-8?B?N1EweWVGUHlLc0hSVUJGVGZ4dUtuQU1jVGgvb1hkdGM5RjgzdmVTS0lUT2R1?=
 =?utf-8?B?ZmRaaERzdGtqZFJuUVdlVXhYVVJkeEh1dHliVWhoVXY3NGVLbVpTazg0N2o1?=
 =?utf-8?B?NDF4RmZSV2M5dndvc2trV1YzV29uckFReWUxakJDMzIrRkc0blRQVXJXVzhG?=
 =?utf-8?B?N2lJa0hvbms1UWRHaG8wTFlaY0o1Tmg5OHc2bWFrYzVyaEE2eE90eXBPa2Yr?=
 =?utf-8?B?ZitrdU5pZk1CdjMxWE5FRzhmdUx4UGt5M1JQSmw2VExyU1p6a3BtRTVpRmls?=
 =?utf-8?B?WWVub2RYNTZqZUtzVjVBdDVUQnNGNHZWV1I4MjFkdEhKdWxkbmcvSzNLVlNi?=
 =?utf-8?B?WDIzUGpSTVp2RzNONi9yYTJ3NWF4VTAxMlBOWC9hOFRDQzBlWGVFM2I0Z2Z0?=
 =?utf-8?B?ZFZsR0tZMldNY29WVkxrN0FKK2RiWDdSTkl1MWtLZ2NJWHRTQ3pWUDUvb2x4?=
 =?utf-8?B?S0FLYW1HRVcvV2ZzaGZORTdBSFpNTG8rbXlqc1FjQWtFc0Y0R29QaDRMdkdx?=
 =?utf-8?B?RnZHemRPYlc0MzlZcTNsQ2ZQZlRUeDZ1TzQrdHgvZjEwcU50YUU5SmtwUm9k?=
 =?utf-8?B?RXM2ck1hL1JEcU1RS3RDSDhvZy9jTmlmR1hpQStDK3krUERvL1FvdlhUd3pq?=
 =?utf-8?B?UlIwd0orakxZRE16N3F2MWRUUnZDRWFWOUhzQ21kbDRsdzBXdDJ6bGxXakUx?=
 =?utf-8?B?cmNYd01LbVVVQ3o3QU5vRjBVVVAxMTB0a21sU21SZm9ZakhKOEhTUFJoQjhX?=
 =?utf-8?B?UnpnZEhDdHB1RnErOFRLMnplSk9TMG8rYWhGVkJwN2hCTklLbCtUdzZVQVR3?=
 =?utf-8?B?R2NyMVJGUm9FaTV4R3FwODVaeFBwLzZOeldXcmRGNVloMVB1R0ZESVAvUXp2?=
 =?utf-8?Q?M+cm/gafithHCy0nbSjgsOz2of1?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RldQelRqTnpWcjBidVQzQUEyUzAwSkhMckJyNC9EKzJYejBHSkxQa1RuY1Va?=
 =?utf-8?B?bThwUXVyV2VPcXB2MitxVDhZYzFnSWZ1Z3N6YXZwUDdHbjdzbXJHWkRodFJI?=
 =?utf-8?B?RHo3UTlocTROMWIxTzg5anJEUHJXM0Y0VnR5Sm5LQkJISGdveUlLQ0tNcHZu?=
 =?utf-8?B?bnZmU01NZEIxeVdmaVdPYTFhTEE0ekhCSytWSlRPMHJxSERJYWRIbi9pblVi?=
 =?utf-8?B?anJ6bjNlcFN5Z1drd1MvRWFGREVwdjZxRjJvS3hvQ1JxT0grdlJRRko1VGxB?=
 =?utf-8?B?Rlg2Q0IwbkVBMzBrRWhBakNwRnRTQVA3Y0UvdGYzUVMxOEJzUmRZYnJQRVZW?=
 =?utf-8?B?WVBzeVQyT1FhdGZhdC8wYmRsdFFKb1VwTDRldkNUWGtuc2RGOWNrYXI0dXBK?=
 =?utf-8?B?TUNGMDB3LytwUnNtQVFmeDRYSGVWeGRYOXc1ZDVLc2ZXK1V0VGRlUEl3UjRk?=
 =?utf-8?B?ODJqaEZpK0g4ZGVmdTl4V1p1eHBJYnlVNXQ3cFUzcFFLOTZiOFo4QVk5bTIr?=
 =?utf-8?B?bFBtYzVacG5BNW5QMDdUdUZLT0NUT1RBd0hLTlI2S2EzK0JuVUNma2pwOGRF?=
 =?utf-8?B?VExpY2tFMTdUQk9NODJ5dUsvTVIxNmw1c1ExZkJiblV6MG04WWF5aW1rdzVT?=
 =?utf-8?B?YjF4QXJDck5iY1dDUnpGQ1ZkYktXT3VNNFpIcWl4ZU5aYnlKTjVuNFowa0VV?=
 =?utf-8?B?QVh2elFsYU43Z0FRY3Axc2tQdFR5VjZ3MmpWcmViSWpTTmVzQW5sRk5lSEFC?=
 =?utf-8?B?M2ZhOUF1NVFKQTdqakxpS3JiK0ZUejdxWGQ3NzhwWXNyWHFjZnlxMzdDRzN4?=
 =?utf-8?B?eVMzbCtLVzd5K3d6TzZZYmh5MVFUd1JaRCtEc0xhOUM1RzFJd0pMOXpCUEQr?=
 =?utf-8?B?VlpzZElxRVBJVlAwYXhYRDJSakVLbXVEdTVrbG44ZTZqT2Yvc2hwVmo0MW9G?=
 =?utf-8?B?WFpYYVowZE00UG9KNUZ6cVdzUzluZzdLVXRJUTZZOXlFa0JoaUdkcXJTdDNa?=
 =?utf-8?B?WVlRZnloc0M5UHpqWFREV3BnNEsxcmhaMVRLQWx2am9RalZCYXQ2dWNZdHRs?=
 =?utf-8?B?c2dkdzgwZ0JZVHFNcG5iMGFDajk3NGdkcGt1V3lnRWtxeHhKbUpRb3k3azdH?=
 =?utf-8?B?K3U5aGZmWGZaMGM1OS93WjUxWWN5Q3pnc1ZSSVd5dE5Qc093M0VQaEt6bWxZ?=
 =?utf-8?B?Z013K3FWampPWlRPZVlYZ25sbWlBMWloWFRyQlBlTk9RcWhnUHdFMURhYk9B?=
 =?utf-8?B?T1BKYnBSVUFuL09sVHZKZklxY0VsajZjVHEvUW9ybXo5SDBtUnROdGNhcGls?=
 =?utf-8?B?dlZSNkJtYi9MOC9FcnlxU0xBNWV0QjA3dUUvUVdObFlKNEZpU1ViRUNHNytr?=
 =?utf-8?B?WXBxMkpXOXBmSDd3TXVETnhZNnBpeXQxZUU0aVVmUkg0OEdBUGpBaDU5UXBn?=
 =?utf-8?B?VTJIL3NuT1FqcDhzZ3pnRCs4Y1FzYVJWRnhWSTdHLzJaaFFCVmZlTzZkcSs1?=
 =?utf-8?B?R0t3QlowdStyZXUzMzJRWWhjRnY2U2RKM3ZGOHovT2c5dEpEWTJxcVpYcjdt?=
 =?utf-8?B?ZlVERlNmZTVVSkhTYWRKdUhFWXJma3ZKcG9BTis2a3BGRGo4K01GZFhTcXJP?=
 =?utf-8?B?d2NMZGZoVWR0M1Q1elRoVnhnMTVCditsZDdlU2krV0F4ckJodk53QUpXM05t?=
 =?utf-8?B?Q01HUlJzVDhDWGk3R2VLUWY4Uk5PVXVUY3AveFczVXNhMXIrUkduSEVvbUZL?=
 =?utf-8?B?U0F3MFdVU0g1Wkh6SWsrWTN3eThBaXh4QWp2V1ByQVJwZDhrVHBHdmFpMi92?=
 =?utf-8?B?ZTZWWnRuQjRsMzAyV094eEtGS1ZmOWhkZVRNelhmQ2VqK3BiUW96ZW1VUnpE?=
 =?utf-8?Q?hRhXP52VTRWAP?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: b04c7938-85b9-4cc1-07cc-08df5465a21d
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:26:00.5267
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB775387

104 -> 42 Gbit/s? That's crazy.

If all we want to do here is reject the 8 MB frame, wouldn't this patch be =
enough?

https://lore.kernel.org/netdev/20261129020508.70428-1-zhaogongyi@bytedance.=
com/

