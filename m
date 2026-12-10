Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901906;
	b=2gGGus7hdbvz7Qg5yREhxMHGKIqrWsY8x/o+pI0BZreqhuaLEXNrZ72dg0jAma4fnYeL
	 903Zf2+uG64Y4s8js5Wkev1HLvFy+WaBarF3JeT6ZqRZXITgbJ7LJQne6yCjhzMfLWQ5A
	 wm0qGTIQrE5hTVsYIFn4QiJNtKII7vvpa+cPJU0pq49GNKYbmSGEv2N2K6C9lTEg506x/
	 M6g++TVz9HbRvpA5UOI1yPjkylot1ODKndOabd0JWarOklMhUF9iausmQg9Z1dhs0WOeO
	 EjHznkf3+V+U92BZQqUpxbPkzAgdEmHvk8UyZ/CJ/CQhM6178WxbhUOcbkSewUQCZ1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901906;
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
	bh=WTOn05Ao8S131zTosZ+TT4Aac3h4NFk/PqTQue5KWc4=;
	b=O6VyB6vm7y+9ZZqlQv+Xm6KieU7cb9W6UfZGhtVHSEIHmSMY5aF1FRW1r1GlqCHdFBS3
	 88k53Sgf1DSG2XK52LPMrfVgcs4NZgZRWQuSKaxnXlux2fLM0AZdGkXwTPnpTn2SbbbYH
	 Hijojok/z9v6UVvmbah1hUnrNO9q7Sv/Eblu1xIDvRPqt7qeTFPgOd5r/HRs0dmjzJJXE
	 eAaja/cQ0zewxJiioFQs8/kYpJapKL834wVCVvF+vLetweUOpMufNnw9VX3xvHkHWC4wA
	 j7ehE7WR+ChoGWRwSUWD77roDd7oOAmdm0B9s/HBK9lXJMzPB1QbPLcLaX1KxqIOsGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QiOzCiVj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA32606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QiOzCiVj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796901907; x=1828437907;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=WTOn05Ao8S131zTosZ+TT4Aac3h4NFk/PqTQue5KWc4=;
  b=QiOzCiVj7ouGj/nQW6/N3/o7tX9o9pzlfAHyvOiuGiRQvQcFJZWB3+Ur
   OFr6oDsV2GFF2S0k2/zQWfdX7KvmJlT6scqiA4+pAloGxstRbIZGb4Ijl
   Vv+Tm134s0xTuOTEcA6Vg9HiFBYDPaODzGGjUBIZc0hNxIwc4tnmjXA+s
   b+NJrpQglsm70EASrpcoG0iIGF3tx1AR64dVyWdT7rlJ5MxfUn9l4OMVK
   p7N6mqhQ4yXIvIOFPMKbGvOCpW1ut3T5XbmixZssNW1Ynur/506jN+Pd8
   He3SKzxUmKfjDEbEUsk2zht053VFL9e60TMk1BnUbM70FJO3GgzwidLhD
   Q==;
X-CSE-ConnectionGUID: AR2ZEK8hQ+ygrb4Vx/YrWw==
X-CSE-MsgGUID: PqOZ8C16TX2DIomF6+ZNSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5745921"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5745921"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:25:06 -0800
X-CSE-ConnectionGUID: zIp/vONDTzqajoUFv780+w==
X-CSE-MsgGUID: Ymn3xXaRTD+pElLOhSDspg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15720363"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:25:05 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:25:05 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 03:25:05 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.37)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:25:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tiS/T2nI1Cr4p8TAtdMquW6rNUQ53jxPlRxfx0wPxaGyVXJD0nxw81MBWHD8ZuRemCklj4e4GSk/393rcmgPz7Lm41blXZnQ6oX7OXX90Q/OPhxgbK92U7bvl5yQmGg5/v45xdsZYQP+NsLEKs36LqXG4brKi8zENfPP4rcdTYKmH9vcuQOLQKgJuoewR+7zrxZL3epLXlLHgletDGsHNG9rWu1n4FvTbcYioLVx4sg9vDzLc+4nlcKdd87DMNDTqAZ+Y1ERTNmDb3YiYFsp9DtVu2uV2j0B3hCgEBag/wJMe3aeYvQxT4kBq2gKE1M7+84k+lTCXcZOqNylOHumYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WTOn05Ao8S131zTosZ+TT4Aac3h4NFk/PqTQue5KWc4=;
 b=YtTrpN5/umv4I77zW8v2NgieQC9SqOtRXozItTdfhOWVUpBzXTRfrJDfyLMaPGpwy1VxEo+ZZQ2DjrcMfA+rDoURS9yD9XInvO32mWP7C31UVPHJKwQUJiEj+GTZUUJwzVUDPlokF7uMOhTh/S0i/FFign+lQ+lgQGFCf7V3GG9xsuD6zV75xhA/ZjMSkKKxN1zQirwc8Bc+mCENhbp6eiUcMQb7FZ9E6PxEQGMyRlSRUl9o7omjxDAt5WAaWkLcJMfgXyVxcqdPrquoGxj/unN/lygAP4U+bsSLGvK8b1tEROECZzqlvcyVT9f8meId8oox5k1AzgGllWjy3lkj8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM6PR11MB3978.namprd11.prod.outlook.com (2603:10b6:5:19a::14)
 by IA1PR11MB6345.namprd11.prod.outlook.com (2603:10b6:208:38b::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 11:25:02 +0000
Received: from DM6PR11MB3978.namprd11.prod.outlook.com
 ([fe80::f43b:8079:e31e:73ca]) by DM6PR11MB3978.namprd11.prod.outlook.com
 ([fe80::f43b:8079:e31e:73ca%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 11:25:02 +0000
From: "Singh, Ayush1X" <ayush1x.singh@intel.com>
To: "mheib@redhat.com" <mheib@redhat.com>, "intel-wired-lan@lists.osuosl.org"
	<intel-wired-lan@lists.osuosl.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "jiri@resnulli.us"
	<jiri@resnulli.us>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@google.com" <edumazet@google.com>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>, "Nguyen, Anthony
 L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "horms@kernel.org" <horms@kernel.org>
Subject: RE: [PATCH iwl-next v6 2/2] i40e: add devlink parameter for Flow
 Director ATR sample rate
Thread-Topic: [PATCH iwl-next v6 2/2] i40e: add devlink parameter for Flow
 Director ATR sample rate
Thread-Index: AQHdWYeB5GhJcymLGUaB6JeaUZheHrdWfhrg
Date: Thu, 10 Dec 2026 11:25:02 +0000
Message-ID: <DM6PR11MB397883BE53B72DD5AAA7BA71A5542@DM6PR11MB3978.namprd11.prod.outlook.com>
References: <20261011134952.54887-1-mheib@redhat.com>
 <20261011134952.54887-3-mheib@redhat.com>
In-Reply-To: <20261011134952.54887-3-mheib@redhat.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB3978:EE_|IA1PR11MB6345:EE_
x-ms-office365-filtering-correlation-id: cbc1ae3e-211b-4b72-5140-08df56b03bab
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|22082099003|18002099003|38070700021|10067099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|261022075727099003|4143699003|11063799006|56012099006|6133799003;
x-microsoft-antispam-message-info: SGvPdOtoxkjcgL2l55NzHT483PUD4M0vTxxCyeX22Fb+pDnSEQZadA3/YFqancO4HY6/qRrJ6XTaderL1W5bK7FXJp2GbLUXrRS629gP+okKO8PxvJUONY55CXC72RnkOLBmtYgqPZszqwDXb4WDZbf1WqgaotjvHKgmvGHVf7CEkp2PcQnAN1+UX9nGGLlaSs9gy6FYBcCgoES3kbQkOMmSu9jLMiASoHFNHAoQ1lQBDBVSlvS+NJ+HBflXNwyrn5WjjNfJiE9CRaEL72BHGvfP4BvyJqifTgsdQfhiFB6tsE+1oZB6KSr7ZKnPU6hPsK1s+oV+C4RuV4xjWU/nrBXEnMCnncKzpFaLPja11VOZ4Dk+TW4/wTBrE9cEvhTZnCsB4y5JTQtDWuvIbhFbhnczJrkVCPJ4Z5dy44rPL2bD+rbNSk5LtTFI9GZXuZo3LBEVO+djExyWp2xrasGiWLpc7axAbrOm20XnIMebtVDmwC2eaq4Uc0izgtqKnx5T9P0VhGlvu5DZQiVKrLhIr/r5mwxrZC5X5YZnBIV/7QY/Wj7q87OcnjC+D/byMdEPSb16xGdUUXaeNrPfhnbuMhqtIq/G6wGLST1Pb9be8eXKtaE6aBIIpr+chXA7g/cUrCEpDToZ4HLbUobggczZushoEbcciBSLSF1L4U8PQGPDWqbuUWrLBmkDVKvUK9reP9+edc6Qh+0wG/Mn9oDNyDvNb/xAdvJPtprNB6626RA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR11MB3978.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(261022075727099003)(4143699003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?vV8KulfswuGTQqzhrj+f6L5XfemFUt6YPBfuMekX8nCbCioh2Ghaci7TebOy?=
 =?us-ascii?Q?DGg6Tpcwm7Sm7rZJfrjjSi9yOxgIU2wZVFPcafM8gPi9gXxYlc+fkiQ3u5bk?=
 =?us-ascii?Q?Xyc8qq90+r7Y1b99LMUk8FO+LmTEvNb8VDDsyhv2HdwuhX53a2qyscyUEGf+?=
 =?us-ascii?Q?l2kA2zD4ykIXNLuuOBB9wqajrakpXjslMiCKl6eY7IiuKo6xNUCaxXhbJBHX?=
 =?us-ascii?Q?ON0c4dRh0OpKUtvDfw6FREtgiAO7M71Invp1xpg5eWQ/ee2WovTSfhYfRWji?=
 =?us-ascii?Q?xPyTq9nKAvdsSsbsB/pxoURRS6ImVuK9vcoEPBy8mFFEUdrZryZOoJ6UKjef?=
 =?us-ascii?Q?FaZVwXWrGN1eBmG0hmbqDiTLodq7eG0o7r9lIDpy3707cbeHJe0xsKKFiTnE?=
 =?us-ascii?Q?j6IAxusDqRrc0+xN5M+sGpw4b8tt/qB3qKFWETNnOtjqtUqZqlMOvWyN4sOS?=
 =?us-ascii?Q?4iUCNblnDDj5075KGoQflxpIs+0zRGMSwMs7Bo2+uwWuM2ekHPAGr6DdNYun?=
 =?us-ascii?Q?qJC2QfXZbg9fAKFyg+QQwXCxa1SUdMl0PmP6NmSzXu4PkjRAYH06FWezFs0b?=
 =?us-ascii?Q?AWC3Z4fS8mzdHf77QkhRYcWTOJqbq2PJ1p18JQbnkzgJQDqnW9RACqkycvzl?=
 =?us-ascii?Q?0cB4YZ8LYmArcYSw28ZypPQBxhJYcqVwM5sEA8OewR7mhSftJkZgO8R2eTMJ?=
 =?us-ascii?Q?jKNH4gLU4FtYGZjnkcBugpqZkGyBCTKcEv4s7XVX0OxSIZ5++hkb0Lv+ygOP?=
 =?us-ascii?Q?7Y5fTgWsDgQDD23OTz7cH9VY7zxqG3E4QZD4K0LgMCWovhWrY9C4i96rQwzR?=
 =?us-ascii?Q?Wxp+DhEZ01HqOHKD6bSCrXGdAxXGWGG6XuvgTlh7NrSUGX1qLwxRai1FSuuU?=
 =?us-ascii?Q?iyGgQ2u493W8Ftsusj+XzGTb6m9VekqvWtOHUB7RJDYyysXtMyZKfKnHYWVg?=
 =?us-ascii?Q?3apR+JNYLLA9BYkuU+6UszD9l7pSNjMltES11GvcgagThZ0oGYWHx0XIVebo?=
 =?us-ascii?Q?Wt0YUUGZD2bpRdXgsHc2kLvzrOwmTpTrW824dZqMQTLYLAn/OhBHAwC3XUvq?=
 =?us-ascii?Q?o5qk86430/S6IE853MIpQoF8Ap2VNnHXy4p7qOvT1fsH7Kob2F6pUe2Fu1sD?=
 =?us-ascii?Q?NWXMJEoKb0scbvQMRxZUT7L7aLF5q91yjDGe+HXY1oYpnD+G3p/jn+AEG1P4?=
 =?us-ascii?Q?XMMEzSXnora7e5oGrYogYjrt316BTwY4cCFv5G7zntmZTjoJbRpgRmcBkhOP?=
 =?us-ascii?Q?dQztfjV+Oay6zCrlGnA1fYA3/QjkoUZkTiqGTCXSZGE6yAiwazsBqSz4FdSi?=
 =?us-ascii?Q?i4ttewoRmXUhDdHVNDg2FeZWkME35B+Y6qcjxB6KamuvTx9TsdZbFdQMkscY?=
 =?us-ascii?Q?7aRy7DpAM3h6/NjKNJjknu+arVOkbpR8YCHNCOjKTsJHgrQ8vPbRcMz+oNWm?=
 =?us-ascii?Q?bb4zMP4ZYwslhBY6oLTMlAuBxjS9YX0TP4Svo5N34lv4P/PGNjJKOwR9xZh/?=
 =?us-ascii?Q?zg4b7CaCLM4VewvXQSEUh6C6BreLl9KrL+wn6wyfvNHOQg15pZK2kEl/PG5F?=
 =?us-ascii?Q?3IaX+cBLH5pBioFX8uFuVPM+GTA2pJtn6EZPwtaEvTODaXVn3z8m+9GXtfXs?=
 =?us-ascii?Q?coWg8RrVpli0o/2TCMrYKustFOi0sWXco0HXVKADqariMHTMozE6T1r5Uut6?=
 =?us-ascii?Q?LGoHsak6W3H/pMSBNiJgWbfGHuRx3sK+hh4eS+eLTdyV4IICfV0C8SD4ixzO?=
 =?us-ascii?Q?u0BnoPi55w=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: Ene05Cqk3+86Ag2qZjaavTaXx+qQ8gZtOaFKfRip66amS4MhgGh3WmEvVVV6AK59p8caGxIyFzIq9M5nF8col2F8D0nJ6GaFYWp6A97hizGUskgtX+VxUR+rdUG5DmqycpqHfEsvA355caY8QEtXRxFlN61FmNZT0pDYy16kH9k4K/52KQgad60tTxA2NPNBNX+Kg3aTvAlgPdBzCrHKl/woKsDTsuVNuzuL3sYy2PQ0WfHI8C3rAYjZMWvCh3dZCiGpCQIcDfYYfjiXgChn1nkN7XbB7lB0X5y7kDD6nT4wtrGEfvJav0bB6WnXaZs1BXGfXxxrYzYzBMGHgwFg4A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3978.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cbc1ae3e-211b-4b72-5140-08df56b03bab
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 11:25:02.4847
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Gl5WAtGhzGqnExz1wqEdIa+Pj7V88lasrkAt9lA8dcIMAfuxWE7BFb/Xhiqyfzy1YuyhiUfHu1N9fVI5QJFPJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6345
X-OriginatorOrg: intel.com

> -----Original Message-----
> From: mheib@redhat.com <mheib@redhat.com>=20
> Sent: 11 October 2026 19:20
> To: intel-wired-lan@lists.osuosl.org
> Cc: netdev@vger.kernel.org; jiri@resnulli.us; davem@davemloft.net; edumaz=
et@google.com; kuba@kernel.org; pabeni@redhat.com; Nguyen, Anthony L <antho=
ny.l.nguyen@intel.com>; Kitszel, Przemyslaw <przemyslaw.kitszel@intel.com>;=
 andrew+netdev@lunn.ch; horms@kernel.org; Mohammad Heib <mheib@redhat.com>
> Subject: [PATCH iwl-next v6 2/2] i40e: add devlink parameter for Flow Dir=
ector ATR sample rate
>
> From: Mohammad Heib <mheib@redhat.com>
>
> The i40e driver uses Flow Director ATR to periodically update flow steeri=
ng information for active TCP flows. The update frequency is currently cont=
rolled by I40E_DEFAULT_ATR_SAMPLE_RATE and is fixed at driver build time.
>
> On systems with a large number of queues and high-rate TCP workloads, the=
 default sampling interval can result in frequent Flow Director reprogrammi=
ng for long-lived flows.
>
> The amount of TCP packet reordering observed on some systems is sensitive=
 to the ATR sampling interval. Increasing the interval reduces Flow Directo=
r programming activity and can significantly reduce the associated reorderi=
ng.
>
> Since the optimal sampling interval depends on the workload and system co=
nfiguration, a single fixed value is not suitable for all deployments.
>
> Add a devlink parameter to allow administrators to tune the ATR sample ra=
te at runtime without rebuilding the driver or disabling ATR functionality =
entirely.
>
> Signed-off-by: Mohammad Heib <mheib@redhat.com>
> ---
> Documentation/networking/devlink/i40e.rst     | 21 +++++++++
> .../net/ethernet/intel/i40e/i40e_devlink.c    | 46 +++++++++++++++++++
> 2 files changed, 67 insertions(+)


Tested-by: Singh, Ayush1X < ayush1x.singh@intel.com > (A Contingent worker =
at Intel)
