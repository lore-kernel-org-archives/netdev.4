Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797948871;
	b=T1MW0gPyxgewp7fnnGN5uMKt+Xu3vsTbiTQPdNFTC5eNi9z2ciqnzuxJJ07MI4HumNAj
	 tmHdmPHrdR0bNik8qeBYKXtdrfWi9s1nLthrX+dwXblObKYh4XrMya/iO+K/mk8+gvLic
	 0NUDL+ilFehzsmDKw3OnwZoQsCnYilf8ZDTjGFYvmY0nvsf8F1ioSJNk0CaUBC6VXtGw9
	 QhXvRun+3JLgqm4+/B5UiNmKwjGopRVhhoyL+qJJ9TxuqY1GXfE8H7OZHy0FlkfSsfEQV
	 iOKIvv0q4lPLu7TBkM+Su1cb+fVAJhAaMJnI1FRO8ul4IcV52K6vqtpEKByuXFzAhgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948871;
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
	bh=cLyq79fXMzXcXEUy1igBvP4NF4Es2vPRJXiwRCO1uvE=;
	b=mtSUd+Xhg4JgQIB1+fYORyWrWPL1j6q1FP3dFfe3eJoo+YVLO6kV1DvuEb3BpaNAkwW3
	 njDaBO8g+BQmCDisPPsVvvacNXpTddqJvgwxdbP8HMUxFTrY6TxiCwHl2r2YtKjunDz2p
	 uRTzFcs16BW823/4cEJEaZFqk4j3ysLRrImOzt5dD++HlV71mlCVlMeGFYnX6zrannli1
	 +zOmP2jt3sVOAPLFP1Pt4M9nJGk7MFo1qCRNazImW9jDUww3gMCCe05xRVS5TzCZFCP55
	 Cf5UStJhUrv21/Rzh85StGPzcZe1wzDSjcqs9/w/03f+IElGJdQ86X5R3wq8zyNX0Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fXTWfnZx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4380606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 14:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4380606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fXTWfnZx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797948871; x=1829484871;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=cLyq79fXMzXcXEUy1igBvP4NF4Es2vPRJXiwRCO1uvE=;
  b=fXTWfnZxOBNmlOTdZwfUn/Kw9Lxk8xutyixg4VUnFuxqTVEN+R4ontMy
   lZcN9NIAqkhb6KOWrIpmnyCabnNKyiGORIq5I8f5aCHNfkhrgtbj3lI9Q
   /w3+f9QEKu/gWnvINrkCLgzEfhRkyhHXiOKw8adNYERa0JXnYY+0hLou/
   yHlMf5Fuem8Nn0t4QsfovWAWbfjwRo0VA9YXgzTkiP7CMNiichB0KkMKx
   KcEe0ms3/aSTAIMAV5hfx7zKUom73u4pqXA1HsOw3MB+3r788QKzl8I39
   kHGomasI5AcLAbYWnl3QqFFxvIXnjOnFZ4A6SlB2QQOJeavfoC7kQWepv
   g==;
X-CSE-ConnectionGUID: 0eIsZQ0DRqO899Js/0BxWA==
X-CSE-MsgGUID: Wpk4MUVWQ3Gbahv0u9bcEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7081450"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7081450"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 06:14:30 -0800
X-CSE-ConnectionGUID: ddzReTAlTpmlTpi6BXfAqA==
X-CSE-MsgGUID: c6roeHuUTReKD2JFYeF2cw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18929705"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 06:14:29 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 06:14:29 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 06:14:29 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.55) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 06:14:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pyTk8lcbNk9p1wAI3kWbGPcTtYRtDOZFAv3aY+v5Ky6yWSY3oyovClcZCBiCYDdhFTPeBiYF7MMwHfeB1IN8N3RizhH3reXtbneKmbM0d0sWo2KCEClEQjC0xRc4PJomSKBEQ2vMnpB2B0JMCBTJeQJRrWtC1tbmpB8qlLzPlZBTqxRZjYLXG3pTQGBigUIrIOUkPOzEbiu33eYNLq194T1eetD0JIKTqFf/2lsquacjveUXfNnSj1gUNv5fOmPRIjejLki3EHn8hu8vvCnOEPHK1iF1jX28uOUSl8TWORMFsP+jUVdmz5b7buORwnRnE/qZzzuGoNAC5jsF2MkvOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cLyq79fXMzXcXEUy1igBvP4NF4Es2vPRJXiwRCO1uvE=;
 b=JK7hF+W+0nZsb+bQExQxOP5yt0GDl0/tITdmsn1R0R0TatuFfGv1wq75UhgS6Tbsq3pqdP+Z64WSaWDtFKH8ch3R4FpPncD4oqv3tRN2dS5P7IBfPIDCRvFLcbFrfQxYjrkTKMEeEFTofavmASS8kXForws4fwmEcZd+m8RPYBthS3nF07Irh7bGeUlwE9YaxaJTroezATfU03IU6d6wP40G1V7eBKqvfZKyhamB8j9HwmJ/y6yWjwonuT2F2Q1eyo8zi1cNt5GlXpu2HXPBP9haBsneuwZAQXgTblddvx6Xf4JisOwjsz3Pzld4bHK1h//jOPnPq+t9ggzSzlCoDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by BYAPR11MB607496.namprd11.prod.outlook.com
 (2603:10b6:a02:85::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 14:14:25 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 14:14:25 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Ivan Fedyunin <ivan.fedyunin@gmail.com>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, "Keller, Jacob E" <jacob.e.keller@intel.com>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>, "Lobakin, Aleksander"
	<aleksander.lobakin@intel.com>, "Fijalkowski, Maciej"
	<maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: RE: [PATCH iwl-net] e1000e: add Dell Latitude 5450 to disable K1 list
Thread-Topic: [PATCH iwl-net] e1000e: add Dell Latitude 5450 to disable K1
 list
Thread-Index: AQHdkhrQ2nHLnzReOEKNS4KI9l9uabdpGTbw
Date: Tue, 22 Dec 2026 14:14:25 +0000
Message-ID: <CH3PR11MB566895E358987E0944BBD5328FE558A@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261222062300.62173-1-ivan.fedyunin@gmail.com>
In-Reply-To: <20261222062300.62173-1-ivan.fedyunin@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|BYAPR11MB607496:EE_
x-ms-office365-filtering-correlation-id: ca025735-a23d-443a-1e79-08df6035e22e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261021123027099003|261021121427099003|261021135927099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261026140227099003|6133799003|56012099006|5023799004|11063799006;
x-microsoft-antispam-message-info: FnhBgraUqTLTepNLlbsxMBnZJe5+E4zIA59qI1+agK6ZfODpRtf1H1lxfIU4CwWcCHLz6Xq/+W36JVmBKXyBkSZmqxpdyth9w+EGwjvi/V1xhXa+tKAeBpwgfA8xjjrY+vPmo3bWugg/i9O5frU0KDyG80fWBjZlNUllaGGr1ahodjFpGQkIg5QvqPfHPveWiz7dhBYpSYOvDa/bOhRH+H0tIYhYWPgaJmO9ShWplrTqiyR487EK84zHCiFYsZkzzI1YtypWKNEe/q/hSDBYZgA5LVX2WBSCKki5TdnApMdEd1hTHSWlhMQj7027FG8q8DAwZ8TZJBVSsy/8UroUn86diIwL4VhXEkoJyHbtfvxI3TQbgk+/V8TIkMPO9/Ctx9b4eE2bZVZRdTPFbGRIp8KcG3pUg4v8sd5qyQwyDmRUXvS+kUYdGmpZOcKdhNw3yZFFlIaaTTuB/58QEVgIep1YeDm7NG7mMslqpHPz4XzG3RimxnsXxbLLxZVQGXf4esXxUnwIfrSZmYC0KRshv1lA3DmqO/SzHEuYNgTqKSD7dvOqulsBI7aJfeVvtgy6L9JzuG5e7sAGsHWO+1j0DkVr67l4pkcwuvqmjh5UcTgajmEN2Pawioxc4jlVQE8P1NgfXjxwrhZo7vq3uVIloSzXkTITnl2wus6nhxkzo+KnqKV7sUHfzLsXdQE+jExoOrgd2Fmoq9qOtITRPICnekq1opGxHonKnObWCPK7gSk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB566895.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261021123027099003)(261021121427099003)(261021135927099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(6133799003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?SrH7f3r9TBw1UAp1qwstQNDx0LTMNGzPZJKI+mN9rffm7eSCP2oMwcPypGJ7?=
 =?us-ascii?Q?LgE9C1UCkVu6Eo3ASF3g8ybRCuuYG3Qg627SkOODhEEzV2FA1fUJNJhNGrJG?=
 =?us-ascii?Q?Gay9BlnfiCLlQDsmxLGA40nMctyQ7SrMmor85lLUJwJy7TAiCBhT/afN7QYv?=
 =?us-ascii?Q?rsLuNv5Cx+obp0pjrX5hu6hTi3JmZSHMkhlvJ96ToQOZzcfP7+9JLG49e+I/?=
 =?us-ascii?Q?1tmjk1bXo5lxhtMuSFp9/3kEXlN07HZ9GTdCsrnYiai6QbKCTFNsuYk7fXkf?=
 =?us-ascii?Q?Pf09/95ywEqgqtyoHVHLgSkdL8X+VAmGKCd/RSil0EKUaM+LtPWFAv9k1nTj?=
 =?us-ascii?Q?lksaZCWtI/spUeCLmFBQKtkuvAQXac9qNRPKao8POzVrI2mZL7/ZHwsswh2f?=
 =?us-ascii?Q?zBmIbCjwigxnz4rp8o66kZM8zXbKLCTmlQtmpiif7BYMGVkyyYmFTsvE+dI5?=
 =?us-ascii?Q?fZ0rlqAHIV3cvAy+UzBVDP9m1nrDJCo/9DCOqxTYnnmH9HOmpEmteZ6k3dYp?=
 =?us-ascii?Q?GNrmqihiq1PQJR5gan20BJ04kDygemYYFvSDW9tSep0IwFHHlWqQx8neC8TB?=
 =?us-ascii?Q?jiNUNe+OevTAk+ujctlPVBSX/yucZlxHDpnyGmc262SH1puxovCPu16DjuU8?=
 =?us-ascii?Q?yS2FRxyPsjTwRl07LRX3XpGogU6m4cvxUTdCihCb/2ApEgdZjbKiw6kRGzo5?=
 =?us-ascii?Q?yhGRry9vBQ483UX99pKFoa6fcF9MbocSlo4LHa2AN8hgpZuVzKX2CydE9OAo?=
 =?us-ascii?Q?BsaQQcB4YEYStX+RwaBR4EMRmCxHlmwPgfcFkNjFfSXe6LI60FK+gNZpgmXi?=
 =?us-ascii?Q?vBVsy5CFstW2rjiiiSbj329kYveSbKIauwWUteTcHqQLEk9UthG4yFQTiE1X?=
 =?us-ascii?Q?nQuJUsImr6ySmX+E4J/ymLK64RH6tYMCXVVdPElhBPmPVUAnGPgiLgUgaS0/?=
 =?us-ascii?Q?UhSmsDHZOwU08dQMN+xmjokBIlbXk7PAhh9DctdLDw8c6dMrKRHjwmtcM7UQ?=
 =?us-ascii?Q?JY0TG1WU1r1drfKwHUoMbcf7tbnYQkY85CJQTik+FyFMHQNcIcnLL+HxJQU/?=
 =?us-ascii?Q?ooR/WVI++wWRuquz/Z3h3OFvzubLugFTBH4aTsb6l6kiGZ+6YE50+puYM2hN?=
 =?us-ascii?Q?s82JqaACckOm2AmofX8RljbH6K4UlcQRYoDVCkD1B6EvAILpfAQFOXaINtAx?=
 =?us-ascii?Q?BSMbC8Z2JHGKvxTcRm+K2EXxs+cI5vVocg4Lgt0labwL2xKSvGa287CP2/rI?=
 =?us-ascii?Q?ZdPU+U/811oLQns25K8Mp4yEtkRioUKs3N2OfUJ44lNEkDO8cfHLdJRU9L2a?=
 =?us-ascii?Q?2mr/584NEyJBjU31kb5pO/LO6gShUqjmRzUUxZyqK4OFjecrDZEOkgWy/3PL?=
 =?us-ascii?Q?Hxax8kUApu05p8KCIXb6ktEhDGSIeU1GdaXi7kBQrYIqvsr1EUkFxNZfx00I?=
 =?us-ascii?Q?UxKBg6wiuU8XI0BiBhq1KOxE+VerYHOi2R+ZfgNWtmJbZ58ahPpAQ/bTDCv5?=
 =?us-ascii?Q?aI667hHH300EuYKoM7/ZZp/okoXNgHO1bDVJ63HwkzAbR/1wMuVNZ5XVJEYf?=
 =?us-ascii?Q?bQWcBrNzlWTU80reqNG7cZZGDWGYcHjSh7kPUNlTlrZuIwcdK/5/OPglexMM?=
 =?us-ascii?Q?ywUI6jkZRvAjBGaHkYWEUzjtCRsvUHDZ2Mf75Vg1WnnvFeCyyC83/c3Se+In?=
 =?us-ascii?Q?Qgyk1sAoKcyr4c5eDI+nYaWBQWHHOCqXDZtHpSkjsg37DggGcyoIFg1IBdaq?=
 =?us-ascii?Q?OtB9pMfkqg=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: YpJI4I01yAtLTQyYsddXWS5p7rvGC7D1+QcD9owkpv3ejN5+XCxeBiLCxpgd+jSLjUvVoWfzX0hOcVdzonod8dWmP1LfKpKDDolywkmXktsFnnX+CDUXF8hN75d0jTzS2gM4FvKANUQC2fqsjv1yRknaPH/GmCUSzk4Rxck1IdXJgGD4rJVHT2Ip7WC56DY7aRRDo8qUJDAoKMHHJEjlG0ENW3AcYHUV0QbH4zRYVueSFFcNQjq2hYmeMRLoKWH8ozTKeuVAzkJvBjAsypd9bHBTPlrsTc+QbrbX639ejWvS9XWAACkffj7JZoFR/VbOj5K0r5Az3A3QUu9EgK2HNA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ca025735-a23d-443a-1e79-08df6035e22e
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 14:14:25.3552
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8ulnmFPT7/uJsNOdItWU2rO6sKLyvbJZUgwlMbuc4WMvywtoJJSWFJ/EajvA/wyIS0ViRwDFnGKVYjkYgDM1BqSDIUVWpO9kqkAmdIioevU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR11MB607496
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Ivan Fedyunin <ivan.fedyunin@gmail.com>
> Sent: Tuesday, December 22, 2026 7:23 AM
> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Keller, Jacob E
> <jacob.e.keller@intel.com>; intel-wired-lan@lists.osuosl.org
> Cc: Ruinskiy, Dima <dima.ruinskiy@intel.com>; Lobakin, Aleksander
> <aleksander.lobakin@intel.com>; Fijalkowski, Maciej
> <maciej.fijalkowski@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>;
> David S . Miller <davem@davemloft.net>; Eric Dumazet
> <edumazet@kernel.org>; Jakub Kicinski <kuba@kernel.org>; Paolo Abeni
> <pabeni@redhat.com>; netdev@vger.kernel.org
> Subject: [PATCH iwl-net] e1000e: add Dell Latitude 5450 to disable K1
> list
>=20
> The I219-LM [8086:550a] in the Dell Latitude 5450 silently drops about
> half of the received packets once the link has been down for ~25 seconds
> and comes back, until the port is reset. Drops of ~2 seconds do not
> trigger it.
>=20
> Packet loss after a 25 second link loss, on 7.2.12:
>=20
>   K1 enabled:   42-64%
>   K1 disabled:  0% (0 of 2500 packets)
>=20
> Disable K1 by default on this system.
>=20
> The problem was diagnosed and tested on the affected laptop with an AI
> assistant (Claude), which also wrote this patch and changelog.
>=20
> Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-
> enable K1 on Meteor Lake")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ivan Fedyunin <ivan.fedyunin@gmail.com>
> ---
> BIOS 1.16.2. When it happens, the link comes back like this:
>=20
>   NIC Link is Up 1000 Mbps Half Duplex, Flow Control: Rx/Tx
>   NIC Link is Down
>   NIC Link is Up 1000 Mbps Full Duplex, Flow Control: None
>=20
> Disabling EEE does not help. Same loss with two link partners (AX88179,
> RTL8153).
>=20
> Built and loaded on 7.2.12: K1 is off by default with the patch and on
> without it.
>=20
>  drivers/net/ethernet/intel/e1000e/netdev.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c
> b/drivers/net/ethernet/intel/e1000e/netdev.c
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -61,6 +61,13 @@
>=20
>  static const struct dmi_system_id disable_k1_list[] =3D {
>  	{
> +		.ident =3D "Dell Latitude 5450",
> +		.matches =3D {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Latitude 5450"),
> +		},
> +	},
> +	{
>  		.ident =3D "Dell Pro 16 Plus PB16250",
>  		.matches =3D {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
