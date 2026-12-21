Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797846461;
	b=xiLzprjox517lc3KwMQt2kvAWyQBkdvP0h7e7gIytNWwV24LwiVsZIIHNyMiFxn0l4xK
	 UDJ+TgJ/lgzQXrSIa9CwXtsDT2ABLTHk9D3X+u+XxhQr24EcpOJJlwCz4us6pPPIbDK2w
	 pyUjmHo++fVjXdjEknHhxxss7p4iHJAW1Pn4AB3/wI+pcLOkMRW0bK/LDp8/rPRydCwZ+
	 Gv2Id3U9s0kWkMGk4ws8s/6r2Rd+2CAzzgONviga/Z4GLCbmZ/AUB9YouOM730tc5I5K+
	 e6bvnv5FLanYC3h5Oi/RsF23jYpPw9pPRewmdC/0k4aUEXj25LiVEorrTGhrTu7Yc4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846461;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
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
	bh=t4z0gUSe5rbXKZ6+dd/y1w92Of8SRW96ahh+6LUZaQs=;
	b=ESoLO5f/HUw7VdrshdqTMovL7aZQviFXr1aiozod0e653Hs4TASni5cUJpDhL/FIS5cP
	 xEGWucyaJCpmuc1h8Yt4aiiVMImn9tXJFmgzPOs8xYDDt4UHH7ZqVhk5Uyhqv8d+8OLcr
	 A9G7XN70TH/1Rkk4PgzOL5vc9xl7sZ95lmc4cgKfabkAjmx1kSEJkD52xBbTKpadRS8a0
	 BATVPp6wV7FZHbZ0RsPFkYaMBtupv07ibEzlM0/KMP5QLDD7WQds1hdZLa5HFfZlwSBGm
	 W7nM9UAULrAsPtOexySdhdOsuNIeFJHcT4BAVhGuV/vwX6enK97473RSkUnxX2jQCxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jZuQNueg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AB3606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AB3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jZuQNueg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797846461; x=1829382461;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=t4z0gUSe5rbXKZ6+dd/y1w92Of8SRW96ahh+6LUZaQs=;
  b=jZuQNuegbTQkksF5PoYU/L1GM9yK3JFNNspl4oy31z5w5qDn++JxK91z
   2Y3gq1jIGJjo/gP8saL4lvH8kauZzCq6q936ulksiMZi8mUthqUFil4Pf
   7M37T4Z1MNjN/klMhXZgot/VyQZOs4EHFWgDOQhX/fDYABINPbr7FndAP
   l8469Uy8NHdp1bDkJeGEs8ovTjY+E5LInrs019NGtlLu2K5DimQWXNzyH
   z6FA5usjCSwxGSu5An/our6JeNF+8KE0YlxXHooEa+rrbAQ3jxeMFkTJ9
   MWVabkOQJCxiND5roiVdNe8vJ26FMobaBAeQtnA4hitWAnu8w1IHOV3ID
   Q==;
X-CSE-ConnectionGUID: yEK8GUkMQwOOpJflPgsYIA==
X-CSE-MsgGUID: d0pHHf8lTTSRJTllwaTOlA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6850189"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6850189"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 01:47:40 -0800
X-CSE-ConnectionGUID: 6ft6k8sIRaebTxEbpgXWxw==
X-CSE-MsgGUID: i91zw/TMQhOEBMLI7Kf16w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18827053"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 01:47:40 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:47:39 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 01:47:39 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.44) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:47:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S4+b0mHfaCYeIZiOc8SqZWXpdu68YBqpjalkQvvanQC/ctHKlDAWz0iaE/PC7quyeJr9xVMlsN6rpfYzWpGNEUbScPfPuDJf3qzPcIQpW4lprK9b6XQkGKXlZIK+jqkVcXyQY5EzkUZOW4rIOuPUGoYooEt6RFQQm06OZhxgBzkM0gd8ofdhgBIKdnZLplsOQgvnhbErjZjP2hsZ/KyjkMqCyP8c7KsVau8O9HRNm/XfdcFKUwVb1N56DAJWFfDt3ImaXl0Id15WwE4zO5w9p2d6sujl56kS8SdRvvFPyx8LadjzS4wPljZfllWBvuJu3OCKYRiOrt3Z+YjqwWuVzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t4z0gUSe5rbXKZ6+dd/y1w92Of8SRW96ahh+6LUZaQs=;
 b=jx9fRmZ/PgpqZzm45A7ygd+UbBZoDZbc7QLdzuyywdDs6RH21BEEr+cIJvzzB2L+FZg0WM/H/Bh/lcmoFL9X4zJg8Mbl1drGgb67F0D2wtvCyWWu7tjkWn6KetDUVLg0HAUNLohKzrKb2bT0JE5b6hYldWUNP2OjIW+AiH80yTdGLMYl8vQzFzU4lKKdWBaIOsqB1xSI7uM1F2vI/w/VLToHG1og1G/tY6fPgKL5SicDHFUNwHZQr1bnaMFB3otvvOMlUA2b+NzdkHt6L1TDsVX0kPJ/qysCOT9kc6PVimndkZ5IJ+XmICQ0/Ze9KczihxNxNmX2B/6z+VS6izMNHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by DS4PPFCECA32305.namprd11.prod.outlook.com (2603:10b6:f:fc02::51) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:47:31 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0731.005; Mon, 21 Dec 2026
 09:47:31 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: James Widner <jameswidner2@gmail.com>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, "Keller, Jacob E" <jacob.e.keller@intel.com>
CC: "Lobakin, Aleksander" <aleksander.lobakin@intel.com>, "Fijalkowski,
 Maciej" <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Loktionov, Aleksandr"
	<aleksandr.loktionov@intel.com>, "Kubalewski, Arkadiusz"
	<arkadiusz.kubalewski@intel.com>, Harshitha Ramamurthy
	<harshitha.ramamurthy@intel.com>, Przemyslaw Patynowski
	<przemyslawx.patynowski@intel.com>, Avinash Dayanand
	<avinash.dayanand@intel.com>, Jesse Brandeburg <jbrandeb@kernel.org>, "Mitch
 Williams" <mitch.a.williams@intel.com>
Subject: RE: [PATCH iwl-net 5/5] i40e: update the cached VF spoofchk setting
 only on success
Thread-Topic: [PATCH iwl-net 5/5] i40e: update the cached VF spoofchk setting
 only on success
Thread-Index: AQHdkPjIJUdSOPZ9N06A0ic+1zU4TbdnPkkg
Date: Mon, 21 Dec 2026 09:47:30 +0000
Message-ID: <PH0PR11MB590290974B92C0B2F02B01E5F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
 <20261221030835.2626358-6-jameswidner2@gmail.com>
In-Reply-To: <20261221030835.2626358-6-jameswidner2@gmail.com>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|DS4PPFCECA32305:EE_
x-ms-office365-filtering-correlation-id: bcbda67c-b396-4ff8-69cd-08df5f476e70
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|38070700021|261102123227099003|10067099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|6133799003|56012099006|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info: Z+hN401NxlTFGQNnHBGO/tt0qQQUSxjrOEVlEMTQS8WX1CYOq6WTXOp5qCmMcYrco0HxNyi0PHmgwcCEmXWI21Jh4c4/6NULzV2BZWT39hcaUCk+LBsFRqjivC801g3XN0QyTF+W7nUQ2Rxn7cFuDZ68GesaVVba0kuvnFWjlXdZXNWLgCBNvi9ueQlWZEKoUOxudGhZxqwkX2SmUqYtwvAl5bbxrp5j+1bb1PpCWU/+ig4h7SdTYTquEbPzDJhkIRvF0gb6eTCLXy91Wc4wLWcLWS/26glDuKIsiF3MeaxcLBZfZ8HRvbjv0pJRpcGyJF8md5IqRG4+mXG66POFgaxoh9TM8CkrDCNDtvtV9rxfB8NOWGMS4Ug9x+GNZhRl6cAsu4L/NDZD+1NZxFVGLqtAI1PIZjP1pKPD2wo5tK9UDE759T6LAPK+iLx8MJpk63f1sBGzAquNF7Y4kVCKQGvOaekKoz8T/CMC5hph9bShDMchXvthrK4gYNC33WI058FR2QDv16ofU4Bb5H45RijXpovzDXspkykmAV/krCqWRdx0L/hBq19qh4/2LW0So1zhrVG/7JXgCXM/W1kjOdnYcIBBGb6g4kMMMLZgNtfefPI1BZQyl8qHq8UPoko/Hv/x1t+XzJdq9eqTDPw1eRV+fFwwNQ+J7itbY3bjzrgLdoBYO2GnS9QnCv1NjAbYEwAklYFv/KpL8RNZfPNzRRsAenEGigRXM9v2/lZENWk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5902.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(261102123227099003)(10067099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?5qb94fAVLDVaiaGysCyPSUjOQe7+bZzreMGFWqJJhfeN+zBg2YEpAhqZNjNq?=
 =?us-ascii?Q?pCrafjUxp+lVSGtgveLwgtZRjxqDQpQxcG5bcTO34eHuH237pC6iWU0zB1Yg?=
 =?us-ascii?Q?14v2cbP76jHS9pT11qWUiuc5864YSogQbReM51D00+OP8PQ363PrBpePIPXC?=
 =?us-ascii?Q?/xpKmhCAOxFCX02rLuSN5MUEcLG1EBh1gCQRw4ouA5CLLMOJZxgB9n/hoMWS?=
 =?us-ascii?Q?wmjUEbZuTuaj7hvFPjhPO7c7DQBTMN7w+rwIImtj4oJYA4ONpP2SOSwO/mhU?=
 =?us-ascii?Q?5XpbnfcBEPzMBqCy+UjlEunISHfm70qfl9r1MO0SsvpISz74nZn0CYQmniR/?=
 =?us-ascii?Q?lj2MjuRDb6peo8B0TbXM3CWbD8+US0z/Tp0aJg93V7SKpBoPrSyi3EUW/q4M?=
 =?us-ascii?Q?tki8wjmziPxAptPYxNoEIcyZ3AFYX8nXt2lP/e8OpHbImeJ0MWDObcmrVxwY?=
 =?us-ascii?Q?NUf235SFiNg9xMNMx6m96O29wQao4WNVIBYslORQ3UqtBM6ym3Y9hYcdx1Bf?=
 =?us-ascii?Q?g/D4ePG/yaijhJVBiH7k7YbMPykT7ANf+oFGcPxxJGzCdN3zQQDQT844/qTy?=
 =?us-ascii?Q?1bDeU/qUxzBWtm0dMrB1/H48YVAiTivAUiFETkg29SLd30XWB9edUmz0Oiq6?=
 =?us-ascii?Q?/YImQxmkDf7EE+/4Y1NrgEkb8BmoqCrQ9MaXn+wa+RZ4oQKSX7TE7Ua3LXEK?=
 =?us-ascii?Q?j6bKww4KWmhJAsw2mQz8GEqJL7kcTsL58pypC1F1Obm21BLPOqLULV2bGBSi?=
 =?us-ascii?Q?arlEfAfhYESypPthBwEKpTaQnI89y++HMY1jQEZxzV62OiikKQ9k52Ve+c3+?=
 =?us-ascii?Q?vZx1zIhxq+3vu0tEeolD5dgMVq4VM+TKthAitzs+Zv7TJ5qRy6jbLbxAK8+t?=
 =?us-ascii?Q?yCcXENHDGhHmeHrOxomb6SgW101GOLQ3kcOU8TZv7OIFTi9kAbVNS3lRGPc5?=
 =?us-ascii?Q?y3FZMwn6aXbCsGBD2k9lWm7rE3uo++jpDUF5qN2Fko/9zWba3gfMXc8sYZdD?=
 =?us-ascii?Q?u2po4OJa6MXivjI4oYC9jLUNaHLk2dNkQ2yTwwk+WCOHgsGUtNnaK8Oz9sSi?=
 =?us-ascii?Q?CpjOd0NGV1YHYrUshzaoGH2xaI+/KTC+Y1n/Iiy1s6xtTE9b/J4RStN9Rkte?=
 =?us-ascii?Q?a6bTg/BSvrYXKi4CApJcNY8sFKfD3vmYRE2p6fpYLulA1plBJYE9L6rrZhsf?=
 =?us-ascii?Q?wcAoLXCNO8egX8RUPurpKY8jZkv8PFoszGnC2YZxlbqbduQ2oUBq4w5npimt?=
 =?us-ascii?Q?NgnABkmobx0kCCQ6/udnNYTBlS4duZH/hEFosFIr8pElvZzojAt0BbzLi9MK?=
 =?us-ascii?Q?Zj1RJLZOn5XMFEoBbWuDoW2YqvCd9Nr/0Iui9kyWOnKX+4ev8LIXWY0HpIcJ?=
 =?us-ascii?Q?d6h4tGRRBS6a0H7Btzm9qwelahoFbgcwXxEot5liFNjmJLEopQ1DT65S/B9U?=
 =?us-ascii?Q?Um04iJEdYHKY1FY1BmsDmKr/JcxWd4FtSj2mSaM+4wa+Kk7Xxl8KTW74drJ4?=
 =?us-ascii?Q?t7OmX9mFx+usuBDE3k5jxVyuo3ewFwhtBxrJqJVu1HblP869jSSx3le/XDZu?=
 =?us-ascii?Q?DpPliBI6MNXHfbidj3NwxRDDhaW0ch6r17afwhtWWqIpD5DaIKrAK+64uKVR?=
 =?us-ascii?Q?Gto7NSxXieiTzL3whljzojsQUy7kOvCywFuZrf8K4X1YZb0/75K5lANQnECk?=
 =?us-ascii?Q?16ckzE5zRYQX9cJBbpAWPKnyhaiUymPU76EiKwrYaQFO2phSCjzDGRu3lYvj?=
 =?us-ascii?Q?d1bAIFjFxg=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: TY+hudcOMK3WDGiXqjbYxK0L7GaxSeplGiOr0n27qIQi9dB1TKH3TkZNUXdIDb2gdHAgLL7cw85EBAFSbEjl1Y2cLhkPsUwzu+6+aF2lQa1X6UFfE74ztv0YO0Um9uDw4cCS7gc48tlAT5z4x/TUKtTgs/SL8L+b4enWZ4qtE0DHBhDnB/SxtnWl69JkDbyVDmSpSk7qNrIWJYULOMUBTtOT/aGR0pG7xaz6WazcbxaMXTh0u+Nx+SeY4A8jEeKKKqIOU5yy7UDldgdNSHfzO1IyJWb2SYnilTcmbe/y2jCG618KNyIPymrpu9MfTBMzZz/UuhFTUBwHhVlC2s7cPg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bcbda67c-b396-4ff8-69cd-08df5f476e70
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 09:47:30.9691
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2irEgfK4Zz+2rmRkWT4zDkTOOhaTz/sCH1btCM2Oi5EfT9kly0Z0b5+uOE0Y7dHbIJemb/EubFsccqgFp3Mhr4jn69nY5lxnjsiipldmhBQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFCECA32305
X-OriginatorOrg: intel.com

From: James Widner <jameswidner2@gmail.com>=20
Sent: Monday, December 21, 2026 4:09 AM

>i40e_ndo_set_vf_spoofchk() writes the requested value to vf->spoofchk
>before it asks the firmware to change the security flags of the VF's
>VSI. When that AdminQ command fails, the function returns -EIO, but the
>cached value already holds the requested setting.
>
>After a failed attempt to turn spoof checking on, "ip link show" reports
>it as on, and repeating the request returns 0 without sending the
>command again; the same holds for "off". The check in
>i40e_vc_add_qch_msg() that refuses ADq while spoof checking is on reads
>the same value. This lasts until the VF's VSI is set up again, for
>example on a VF reset.
>
>Update vf->spoofchk only after the firmware reported success.
>
>Tested on net with a KUnit run of i40e_ndo_set_vf_spoofchk() in a QEMU
>guest, the firmware replaced by a stub that fails the update: without
>this patch the cached value changes and a repeated request sends no
>command; with it neither happens. Not tested on hardware or with a VF.
>
>This finding was researched and validated with substantial assistance
>from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
>Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
>and take responsibility for it.
>
>Fixes: c674d1250bfc ("i40e: implement anti-spoofing for VFs")
>Signed-off-by: James Widner <jameswidner2@gmail.com>
>---
>What the hardware applied after a failed command is not known; an AdminQ
>timeout also returns an error. The ndo was called directly in the test,
>not through ip link.
>
>The test code and the logs are available on request.
>
> drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 3 ++-
> 1 file changed, 2 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/=
net/ethernet/intel/i40e/i40e_virtchnl_pf.c
>index a5b8cb9b4..3591e642e 100644
>--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
>+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
>@@ -4921,7 +4921,6 @@ int i40e_ndo_set_vf_spoofchk(struct net_device *netd=
ev, int vf_id, bool enable)
> 	if (enable =3D=3D vf->spoofchk)
> 		goto out;
>=20
>-	vf->spoofchk =3D enable;
> 	memset(&ctxt, 0, sizeof(ctxt));
> 	ctxt.seid =3D pf->vsi[vf->lan_vsi_idx]->seid;
> 	ctxt.pf_num =3D pf->hw.pf_id;
>@@ -4934,7 +4933,9 @@ int i40e_ndo_set_vf_spoofchk(struct net_device *netd=
ev, int vf_id, bool enable)
> 		dev_err(&pf->pdev->dev, "Error %d updating VSI parameters\n",
> 			ret);
> 		ret =3D -EIO;
>+		goto out;
> 	}
>+	vf->spoofchk =3D enable;
> out:
> 	clear_bit(__I40E_VIRTCHNL_OP_PENDING, pf->state);
> 	return ret;
>--=20
>2.43.0

Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
