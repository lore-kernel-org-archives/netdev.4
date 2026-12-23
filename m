Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798042706;
	b=XE5XFf5YWq+pz9QvUHGfnQ7XzuBfd0ktC/fMFNf0UQUf/plcdxPEX4zl5QpNb6SB1BrJ
	 9sDOKDQ/MXM0WKlDYgfm13Sz7AK6s1hUss1tBcKWsWRmYLEey1dNXoVPbne47TQlP1eko
	 a8t/HX3zO1UmPhdBVWKluV2PyXHJAvjFINk/UsfkI9RQsrSgJoNFzY5A1LzGGvwDl5c2J
	 9sQ/PMTe2IfiSKB42OvK+zmc+wMLm3z5aVGPoqh3NoGSlGJVAqz8eZFW2ZkhOvApde1zg
	 bEmbnpTphAn1dbZC4KychrTVevppdFkVEN2jGIPtMmtKbbLWdIOlF0iw2RLr7cCOkAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042706;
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
	bh=P+/kh8/ww2TRGNuM6pmrqK1eCPSPfTjxdsxvvy9NFvk=;
	b=hRGQ9l+BsISuMgSGr2TyGlWxEg8WV/HZ2ww06MYDS/HS46YglWHpIbcFRAPqf/D3QHJb
	 fEBa/fOZwibGzYgxc8gVyYK6TvEpty+XMt82igvDT1KMhMenSKKSNOrFtzUli4efGh+qb
	 4jLd3KpUp4vr8m1dIoVPSfCOoyg772E2/gCUKkU6eriBSXsJ/ZGGbWrEO0wm/YDRZeJal
	 F7iX7O8D+x2jM2ib5YwUrKMUgvaMFouDxcL9wcHZMlEirjOhBmzQTlCs7SKpX+2HBV6cc
	 SzSkUjQk7vjQcIOK6ZAIW1z3x+j48nFzhVD355wQBYOec3eHYr4cNxtObDIMGe/tcYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VQ85hi35;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED93606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VQ85hi35
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798042706; x=1829578706;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=P+/kh8/ww2TRGNuM6pmrqK1eCPSPfTjxdsxvvy9NFvk=;
  b=VQ85hi35swJJtTVQAAC5M5h6PbKHjLHVmdj67CWQDcoWmCNy9mfGMJfO
   anE9E5Rm/NWUBTWDQ9kYFMHdquGDxY6CK61q4yaaHy0ZuEoBmA+JW9Lkp
   GyeAE7YbF406qwjC53XKf9IxfDMUqpYLwnZglC02gEORw85qbtSV9IUDJ
   VW374IT9HN3YCQPLL1adpbYfa+BD58hxNhceDA8rFn54vQ7mPG5CtNEHi
   GJSM+x90hvHfmnqi3HzyJrtWUXDXzgWzLG/2+Nq983iA0lr2GX9FGL18B
   ul5eR8d042UPF4fZc+trq0aoPOyHwhcGIwvOGbd1VOgzJzl/gotihRAlQ
   A==;
X-CSE-ConnectionGUID: HdFKJ8pPShec/kNBSjy5Xw==
X-CSE-MsgGUID: hU21pLIRS1ezv9kl55Axsw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7023086"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7023086"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 08:18:25 -0800
X-CSE-ConnectionGUID: jzxCnaKxT060b68oUKqeWQ==
X-CSE-MsgGUID: kDmu18j0QlWFoU6x2CYKOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19432343"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 08:18:24 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 08:18:23 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 08:18:23 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.9) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 08:18:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bA195qT3OO7QO/fIwTZvAXKkMUYvHL626nrpRDFf/7drSDFVgKhGYyufoleshO1himK9flSOAFV3V1KJmZA9TQZy5sabvPopPJ3qYPZo0ER2PQ3gUkEhZejXGmPuaNlYTVaq7wZxlq1YMMs9O7TSnTRjULskEDx2b9j9p56u2uTRxs0wbDya549AP4urrrev3unOu55hHyFakEkqPWupux+wGZ1Y3DoI2tKaDQJ4ur7RawVMSMkTMkbTKPy94s3m5OQkThkAe1pJIMsfkJ2RS0pow7HbK1fAV6TD43syrmWYay2fhPtpWWvVxOp3WDVr0VxBWj8qBgahTRgblsC/Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P+/kh8/ww2TRGNuM6pmrqK1eCPSPfTjxdsxvvy9NFvk=;
 b=SkNPKAUH/FDju/+hBkvmAQUCu8o1Iqf2iHYrcEBEks1OtIglZm/Qk5B5j2NP6FUZXsEK8IP+kxtg5Hct6fgr0RigOrb+qJnA642VouB0bphHmLzuTrMdmfZKbZqgglQuHreK0exphs1PfyqwKqJ7s57xHlZLkNirZOs9j/5t6SxNtvz3jLcvZs4sAu7gbs4itBKMZoBz4iEQ5/wNILtmuxF4ksGwOe/EleYMVxGJIqHRVY8e67eWoltDP0nVJTJynegI7EzPJnrq9nQoslYdnKdtzJbvqpIQFJqBdJePjk6FuEahz8Ct5kzeSxwGgdNGuZIEEacIWaEKAWdrgCg2nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6984.namprd11.prod.outlook.com (2603:10b6:303:22e::22)
 by SJ5PPF64191BB3C.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::82f) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Wed, 23 Dec
 2026 16:18:19 +0000
Received: from MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2]) by MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 16:18:19 +0000
From: "Kubalewski, Arkadiusz" <arkadiusz.kubalewski@intel.com>
To: James Widner <jameswidner2@gmail.com>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>
CC: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>, "Keller, Jacob E"
	<jacob.e.keller@intel.com>, "Loktionov, Aleksandr"
	<aleksandr.loktionov@intel.com>, "Lobakin, Aleksander"
	<aleksander.lobakin@intel.com>, "Fijalkowski, Maciej"
	<maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Jesse
 Brandeburg" <jbrandeb@kernel.org>, "intel-wired-lan@lists.osuosl.org"
	<intel-wired-lan@lists.osuosl.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
Subject: RE: [PATCH iwl-net v3 2/2] i40e: return the error when a DCB change
 fails after port Tx suspend
Thread-Topic: [PATCH iwl-net v3 2/2] i40e: return the error when a DCB change
 fails after port Tx suspend
Thread-Index: AQHdkmECMtQ+xuhQy0KmdiZsFPBp07dqzEvg
Date: Wed, 23 Dec 2026 16:18:19 +0000
Message-ID: <MW4PR11MB6984DB67E6F18639E13857219B27A@MW4PR11MB6984.namprd11.prod.outlook.com>
References: <20261222220820.1792330-1-jameswidner2@gmail.com>
 <20261222220820.1792330-3-jameswidner2@gmail.com>
In-Reply-To: <20261222220820.1792330-3-jameswidner2@gmail.com>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6984:EE_|SJ5PPF64191BB3C:EE_
x-ms-office365-filtering-correlation-id: 07842521-258d-4d21-ca5b-08df61105bbe
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|10067099003|6133799003|261026140227099003|261021123027099003|261026121527099003|261022075727099003|261021121427099003|261009223027099003|261022105027099003|261102123227099003|261028144727099003|38070700021|56012099006|11063799006|4143699003|22082099003|18002099003;
x-microsoft-antispam-message-info: In6KWZl+lKdLC+l1w3m6iSSxvZzzVZIZOSWLTarM6DV6tgqm/sFs/TFUxB36EaxCk5vTqi6Gpbdy4M6CfJ9JbW01Q3eUJcYJ1VhsQKFZIWgmDuIL767BE6EjMW1S5j5j1QREmoOpWbD8hIvwZN/DXIayO8Z30nEMm0o6gLixEPPNzSLSoWhpkz8LzxlQF+z1n7kU0Ze03YUu8tZIbPYbUB8AgaNwdBan0RJf7sJFpQqQik44XUwb+RVl2LTIZad8ZNovAf9o6aUxXdNw4kfqYzzSDzMcDmpE30FgwRduinGX0c4sDrihHcTTz11FFdeF1AbU9+asRIPyrMi+ckxJslL96yXP09v6AHcudbMZ4V96K9ZXPunRT0CRqQQ0IAhaEkG9w00hDECuNy+CmWfx19ixOw4WZMqXonBNao6I7XkxWKUkE9ZUp4GbpIWjYMauiwDagYLaHPhtGma5bl/MLynowfzvIKD2Y8St/E5PUf71lwHTTUtRofWnakBRc+yHzpxkn+C/8fYTt7gM3XgJt6Bv44w+3jjQSJgIk7ag2Eyp91SmAViYpqf4A0dbl1RsHOc8Gt7MJ31YbLtpMI270tY6wD0iJ9SNjOP4CxC40RR5Df4KXIiF4ufOeCiEgn2uL81BYPZaDS1F/22wxkbm/HXJDrwyZXu36UQTulnnAH4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR11MB6984.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(10067099003)(6133799003)(261026140227099003)(261021123027099003)(261026121527099003)(261022075727099003)(261021121427099003)(261009223027099003)(261022105027099003)(261102123227099003)(261028144727099003)(38070700021)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?g7beKpTov4R+tLmVyEg1HTorq9/E+Mwu82ZF0TQHjftrGlYnGv8TpEjkVpT+?=
 =?us-ascii?Q?1uzEg9IAs55eCOvQBh/yCPh7z8loS2ezVc14qoU/Q359UgGhn7UbKw47dSFS?=
 =?us-ascii?Q?AEnZVq+q49UCSRDg0aS8lrq7jbCgr0u/1vT18RP39IuEQD2t9/1B3dqcwbtb?=
 =?us-ascii?Q?FIcQrqHbd2wF1E4z0l3Pl3Og+0D9lPBs0nwx5dnw8kk+WvnMhjtDZQKOeeHr?=
 =?us-ascii?Q?9ceP1nEdhrK0hZjGevZhonPdg6oSQygQqgTcICLGnBjSoEYgFofk0Jyqv40v?=
 =?us-ascii?Q?/XNCI13FadsYFI5jl6GCBFARJFkEqg1YwG+9jNYHhW+ytc9qyi5Fi+jKq6dN?=
 =?us-ascii?Q?FM0ZDw8q4r8W/I+OySY6s/Ai8I9f/hEYh0x788q5IWTfi95AP7ROgGyvmyPz?=
 =?us-ascii?Q?T40b52R6/Saff2ieistk6kDplwKyj4LbOJBRfn8x540H+VqGgwzVEEQSm3AW?=
 =?us-ascii?Q?G3kdehmCf+ksdfw5qy01CA0skIyrpWkCwhoZIaKoAfe/CluqU9b9CbKGnE08?=
 =?us-ascii?Q?AB1czRwhmVH57XwU4lR/5XKQhdNbQby/1B+UXD+X7WSkOj/Wpo46TFylftfq?=
 =?us-ascii?Q?VE1gmG0yehc1rYrxI8rrctOqedEXqLoYoXI33pltxHHFXvGYfhaPzU6l8GHS?=
 =?us-ascii?Q?tW+Z4at3kzJgoOS1nt2ImVMcYY7lENmaU+HgWsPNSnpCzjgdRkpJKmXkoiTM?=
 =?us-ascii?Q?6EyhFDHWhA/nOcwkspoMq3n+aDS4CDLvUV90p7UOrrTqM5OY6Xa8IegujoJH?=
 =?us-ascii?Q?FJCaJkLfhk9A7LkTbFOI/3oUfI7kydb+5UIs+SLboveGzVwxZqGrv19YcODh?=
 =?us-ascii?Q?JQScORLYpE2XfhPtAh91mP0qFf4iXzYV1JAouYGCT4aem6+UQ3FW88K8BG0x?=
 =?us-ascii?Q?qe2SvVxnatA2P8R8UUv+EPzF2JA7I/kV7u2OHPG1MVlH3RzHwwksKXxCOv+g?=
 =?us-ascii?Q?rUk0zRB/tYUSGbt3BSAbw69r0wN0jk0q6A0V055iB66bxEvWvIiqCBHQyjn5?=
 =?us-ascii?Q?b8/QlEyaR+l8xi5EFglmiiXcP7YqjJPtpWCGug1Ds4KuGG0JZE7koUxYhR35?=
 =?us-ascii?Q?+7qBUgrh5V+PtYzfyeH9yt65XxfqaR8G56l84If4a6OG/fz1PeQA7bvzLmjZ?=
 =?us-ascii?Q?3VFsu1YPnVXI4ORD3s8pDkBAMwZ4ociaKHI8YwU1/SdIaGyqig4knK4/wKuG?=
 =?us-ascii?Q?jxwydXZVcqVXC306ReiCohiSusbIWrTkKuxazidzUSGs4ZLyuN1GqyTLD3aO?=
 =?us-ascii?Q?vEN1G8jFdSImrwD1/Uuq/+pZioR1DZl0jwok6Gp98urCGthrdnR/OHbvg1px?=
 =?us-ascii?Q?0tevEqmieeWTShfTbVQZrugNjVl7S4Y+odAqPEbr+gDQ0Den6E1SHJXzfny+?=
 =?us-ascii?Q?H1DChUboLHtiiYd7eM+Hq/KxW3mVPc4mWZZoFUn070t1VrO7w6cLEQulN9Xk?=
 =?us-ascii?Q?fwOWtusjnmjIhVPOEUPMGYEQIlHaF7Q5DbTipTxJoPVof0PPEUZWenTH2gWG?=
 =?us-ascii?Q?TDE3AqKwlvz6CTVTc6AgCgsXSkwFNS6X/oHQJO8TXneRVdta2UOTvQ25z0IJ?=
 =?us-ascii?Q?dmFbFqw4mzpSNrE79iI+kPaSIzvirXgShJKYceCuQTuN2Rt6nnfeVKCMevXj?=
 =?us-ascii?Q?euxEo9B5GIk/FWO+mtr2QwxAQGGlMoO+6fs8EaVo/m9YJ3x5+d2R+FCOR/DR?=
 =?us-ascii?Q?+r/I2bv14Nl+QTAmar5GXy0qcT1wK+01KYOXKO+d60a6++Z+5bCe/jUhR7Ny?=
 =?us-ascii?Q?pJKYjkpptg=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: Uy+bOFO90t6tFlG7f5tDl41fc9NtD2Vw6ytKPYEk6J1cQHZOTxm1wx+TAE+2SY7WXMxh7eLcsBd5DjXotPWOJgVVxE2AH35BOKf7MilE4tQnPEqYnAI8TJrRoxO3L6lpRGWuqO6idWK+FCYx2Z+c07JHkh+4ZOHMDrIaKmoKUkTgsD+0nXsf98qvEvGs8Fa386Op54zYY6IsQNal9svCUp3S2MLofWjfmyf1Evwvwzmx4R/QgJOPPnRgngO33y3ilmpTEuACJC/T6R32dBYX0Wnw7EUgxdz/d3BZ0+O0E8V/hW2V1dQkfSy/m23ODOcIL5iQADh4GaEXWfOyX9d3/g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6984.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07842521-258d-4d21-ca5b-08df61105bbe
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 16:18:19.6126
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tH0AJuXwAwJsgQb+l3qzKQDxtaZeqyaYTnz2oB/2CiDXWT1EpbHWJrMKY1a2YBRVvXZslmH4O2Ct+FvSgDnZ/ndQFByMFZNmor6kNUMrbfM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF64191BB3C
X-OriginatorOrg: intel.com

>From: James Widner <jameswidner2@gmail.com>
>Sent: Tuesday, December 22, 2026 11:08 PM
>
>i40e_hw_dcb_config() programs a new DCB configuration in several
>steps. If "Modify Port ETS" or "DCB Updated" fails after the port was
>suspended, the function jumps to the resume step, and the result of
>the resume replaces the error. The dcbnl request that asked for the
>change gets 0. I40E_FLAG_DCB_ENA already has the new value.
>
>With I40E_HW_CAP_USE_SET_LLDP_MIB (X722, and X710/XL710 with firmware
>4.40 or later) the function also goes on to i40e_hw_set_dcb_config(),
>which stores the rejected configuration in hw->local_dcbx_config.
>
>Return the error, unless the resume or the queue wait fails too; then
>that later error is returned. Change I40E_FLAG_DCB_ENA only together
>with hw->local_dcbx_config. Skip the Set LLDP MIB step after a
>failure.
>
>A failed "DCB Updated" comes after the Rx ETS, PFC and packet buffer
>registers were written. Request a PF reset there, as after a failed
>suspend or resume. The PF reset does not clear these registers. The
>rebuild sets the driver's default configuration with one traffic
>class, so the old configuration is lost in this case.
>
Hi James,

If the PF reset does not clear these registers, and rebuild only goes
through i40e_dcb_sw_default_config() (Tx ETS, or the default MIB
handed to FW), what programs Rx ETS, UP2TC, PFC and the packet buffers
back? The driver would then believe it runs the single-TC default
while Rx still has the rejected config.

What does the reset buy here, compared to programming old_cfg (and
the previous pf->pb_cfg) back the same way the new one was written,
and resetting only if that fails as well?

Thanks,
Arkadiusz

>A rejected Set LLDP MIB command is still not reported. That error is
>lost in i40e_hw_set_dcb_config(), which this patch does not change.
>
>Arkadiusz Kubalewski pointed out the problem in his review of the
>previous version of patch 1.
>
>I tested this on an X710-T4L (NVM 9.53, firmware 9.153) passed
>through to a KVM guest, with the link at 1 Gbps and firmware LLDP
>disabled. This card has I40E_HW_CAP_USE_SET_LLDP_MIB. The firmware
>rejects this request at "Modify Port ETS" with EINVAL:
>
>  dcb ets set dev eth0 tc-tsa 0:ets 1:ets tc-bw 0:0 1:100 \
>      prio-tc 0:0 1:0 2:0 3:0 4:1 5:1 6:1 7:1
>
>I booted an unpatched kernel and a kernel with both patches once each,
>and sent four such requests in each boot (three as above, one with the
>shares swapped). The unpatched driver reported the rejected
>configuration as the current one all four times. The patched driver
>kept the old configuration and logged the failure all four times.
>Changes between one and two traffic classes still worked afterwards.
>
>"DCB Updated" did not fail in these runs. I tested that failure with
>KUnit and a stubbed admin queue, up to the reset request. I did not
>test the reset itself.
>
>Claude Mythos 5.2 and Claude Opus 5.6 helped with research and tests.
>I reviewed this patch and take responsibility for it.
>
>Reported-by: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>
>Closes:
>https://lore.kernel.org/all/MW4PR11MB698422F21178E41B23C95CEE9B58A@MW4PR11
>MB6984.namprd11.prod.outlook.com/
>Fixes: 4b208eaa8078 ("i40e: Add init and default config of software based
>DCB")
>Signed-off-by: James Widner <jameswidner2@gmail.com>
>---
>New in v3.
>
>KUnit with a stubbed admin queue: 8 of 8 cases pass with this series.
>With patch 1 only, 5 of 7 pass. The two that fail are a rejected
>"Modify Port ETS" and a rejected "DCB Updated": the function returns 0
>and the flag has the new value. The eighth case sets
>I40E_HW_CAP_USE_SET_LLDP_MIB and was run with both patches only.
>
>The hardware run was made before the reset request was moved behind
>the resume. That change touches only the path of a failed "DCB
>Updated".
>
>The hardware logs show exit status 0 for the refused requests, with
>and without this patch. That is the dcb tool in the guest (iproute2
>6.1.0), which ignores the error from the kernel for ETS requests
>(fixed in iproute2 6.2.0 by d0e02f35af33, "dcb: Do not leave ACKs in
>socket receive buffer"). The error now returned shows in the driver
>line "Failed setting DCB ETS configuration err -EIO". Its aq_err is
>OK because the resume command came after the failed one.
>
>Not changed here: when the firmware rejects Set LLDP MIB,
>i40e_hw_set_dcb_config() replaces that error with the result of the
>resume, so the request still returns 0. I saw this on the same card
>with the unmodified driver (all classes strict: EINVAL). The function
>is also used by i40e_dcb_sw_default_config(), which has three callers,
>so I left it for a separate patch.
>
> drivers/net/ethernet/intel/i40e/i40e_main.c | 34 +++++++++++++++++----
> 1 file changed, 28 insertions(+), 6 deletions(-)
>
>diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c
>b/drivers/net/ethernet/intel/i40e/i40e_main.c
>index 937d95360..999700dfb 100644
>--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
>+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
>@@ -6959,6 +6959,7 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct
>i40e_dcbx_config *new_cfg)
> 	struct i40e_hw *hw =3D &pf->hw;
> 	u8 num_ports =3D hw->num_ports;
> 	bool need_reconfig;
>+	bool reset =3D false;
> 	int ret =3D -EINVAL;
> 	u8 lltc_map =3D 0;
> 	u8 tc_map =3D 0;
>@@ -7022,12 +7023,6 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct
>i40e_dcbx_config *new_cfg)
> 			clear_bit(__I40E_PORT_SUSPENDED, pf->state);
> 			goto err;
> 		}
>-
>-		/* Enable DCB tagging only when more than one TC */
>-		if (new_numtc > 1)
>-			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
>-		else
>-			clear_bit(I40E_FLAG_DCB_ENA, pf->flags);
> 	}
>
> 	/* Configure Port ETS Tx Scheduler */
>@@ -7079,17 +7074,28 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct
>i40e_dcbx_config *new_cfg)
> 		dev_info(&pf->pdev->dev,
> 			 "DCB Updated failed, err %pe aq_err %s\n",
> 			 ERR_PTR(ret), libie_aq_str(pf->hw.aq.asq_last_status));
>+		reset =3D true;
> 		goto out;
> 	}
>
> 	/* Update the port DCBx configuration */
> 	*old_cfg =3D *new_cfg;
>
>+	/* Enable DCB tagging only when more than one TC */
>+	if (need_reconfig) {
>+		if (new_numtc > 1)
>+			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
>+		else
>+			clear_bit(I40E_FLAG_DCB_ENA, pf->flags);
>+	}
>+
> 	/* Changes in configuration update VEB/VSI */
> 	i40e_dcb_reconfigure(pf);
> out:
> 	/* Re-start the VSIs if disabled */
> 	if (need_reconfig) {
>+		int cfg_ret =3D ret;
>+
> 		ret =3D i40e_resume_port_tx(pf);
>
> 		clear_bit(__I40E_PORT_SUSPENDED, pf->state);
>@@ -7097,6 +7103,12 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct
>i40e_dcbx_config *new_cfg)
> 		if (ret)
> 			goto err;
>
>+		/* The PF reset restarts the VSIs */
>+		if (reset) {
>+			ret =3D cfg_ret;
>+			goto err;
>+		}
>+
> 		/* Wait for the PF's queues to be disabled */
> 		ret =3D i40e_pf_wait_queues_disabled(pf);
> 		if (ret) {
>@@ -7109,12 +7121,22 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct
>i40e_dcbx_config *new_cfg)
> 			set_bit(__I40E_CLIENT_SERVICE_REQUESTED, pf->state);
> 			set_bit(__I40E_CLIENT_L2_CHANGE, pf->state);
> 		}
>+		/* The new configuration was not programmed: report it */
>+		if (cfg_ret) {
>+			ret =3D cfg_ret;
>+			goto err;
>+		}
> 		/* registers are set, lets apply */
> 		if (test_bit(I40E_HW_CAP_USE_SET_LLDP_MIB, pf->hw.caps))
> 			ret =3D i40e_hw_set_dcb_config(pf, new_cfg);
> 	}
>
> err:
>+	/* Part of the new configuration is in use: go back to the default
>*/
>+	if (reset) {
>+		set_bit(__I40E_PF_RESET_REQUESTED, pf->state);
>+		i40e_service_event_schedule(pf);
>+	}
> 	return ret;
> }
>
>--
>2.43.0

