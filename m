Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796252803;
	b=v8p44Waj9GqqA7vFkb1Zyzdilz39yyA+hdSbCYb4vWj1tiIduTR8lnImSp5dpxNjzcXJ
	 gcEKfodUw+J1S99pTTkZZIQQ4dEkY1VAYWZN9POWcFEKO9h+tB3GUU22WLN7Q4SOtoESt
	 uEgBdiZzugazQN/GPG/nPp3PQp8sXsc6QMiNyqcV9Vrd1YzGaVITDbMunQ5sTwQrUA17u
	 HEdLoNeqK3i0ZourZ1OtY2bnhHtstdw6Fv/bw+i2LDvL/LmeZx3xyq3lj9z8gigjgZ2dg
	 FwFfxOqtuLkLBhaOousXbECaHKdUElXKlSpD/P/7KWIiDIdlaAjqWZc/6ydSDYzg22g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252803;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:Subject:Thread-Topic:Thread-Index:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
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
	bh=Cuxz4ZpHqTaxXV7rKCAKYhPOLHSeGj6I/EhXwip2SnE=;
	b=lQkmwwew5ugtWauBx78cBO3nVbBAdDc2EsNfA9sD3HSWVlieOcYZBVab81m+l3J8ockT
	 N/sbxH9zIyO+Fs/MR4ipF1Z4pNB5/ewk7gHjV4M3t+5SM71r3wf+3HCJwO8STEc/jqWG8
	 73E8xKYjekfQeWO9VjaTAvYL407AwZluH32O9YOZZsja9mgWfqBsoFmGZDGoP3yKSE/0z
	 nS2VAF57aA7BdBYwRbnN+MihJpBztzf4jILzD5/n5TncrQ1uYzY2y5c9fXNHICfIXI83q
	 wk4BpYU/Um8SKOk8veY2kagt037oAWRfCXdInWp5q/vSxnoYDqTOJaVnXFk+c4J2uog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="I7/0f0iy";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5DB606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 23:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5DB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I7/0f0iy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796252803; x=1827788803;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=Cuxz4ZpHqTaxXV7rKCAKYhPOLHSeGj6I/EhXwip2SnE=;
  b=I7/0f0iyK2JMzMNYslhN+90aE6YGV/FplE0rI1vF70zwEOXDCvbsWUGE
   eRviBVVJZpBlOZfWNPw8A1Mc+SsIwq1zaisyTTrmiSM+Il0xMG5AINuKa
   uJY1WPM/xRS1Egln2nTVCPoMPFMLHP4Lt/GF45wPNIIlTc6HMhok99bXl
   wnJkagbF95lpKVUeZPLUQZ3zkgjBi1uGrzsxoTk+KiaW8V/FroO0MDbvh
   jilnFkPfAm9MhUbsPvMl2QxyHTTiPBW3eiAzfbNUouxOZoWtr52+utZhD
   tcYr5eoPv4ay4SFD+qaAZ1cy6CDX3OMmrHzkqpx+WpWdYzXMQjujbMz/d
   g==;
X-CSE-ConnectionGUID: QxzhA5+2Q0+xkWIvVt3WQg==
X-CSE-MsgGUID: 5Ova3+l2TYK1PmS6gLs1nA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5055114"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5055114"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 15:06:43 -0800
X-CSE-ConnectionGUID: e5J3zKQATeWNWr4As/wGKA==
X-CSE-MsgGUID: +9bOEQK7Q/SiHBrzSh7HfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13851292"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 15:06:42 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 15:06:42 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 15:06:42 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.27) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 15:06:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=owmRCNTuWdqiTQK/dKJNOHA/OfdGtgCN9O7oX1spnvJu6Kx9CIX4DLYTakvEF67ODTQbT5VTRvmbbKDWTv/MLWDrgd9XwqxT52nzUutIFS0FxH4mT3fbvmmbVjaoJkSkofQgH5eDhS64/pi5UhrR3dODnAs23y6o+U60nSUP04Grx7eeyz5FabvCMATav7SedECubhNcHJ2MeYgDcVj5t7yB7TrTq0g7r9INF1wGAzp9gpb8BBx0bQwBBwcR5WE8P2sEI70ua+evlNtVHpn9Tv7Iu4nURq4A0RAwxfb1GM3ZBGBQIbv9+Qk6KXJ532ahwZ22bWv5eWA7RwPsbkcb3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cuxz4ZpHqTaxXV7rKCAKYhPOLHSeGj6I/EhXwip2SnE=;
 b=IYVcOXLbERuxjCz8mJQVFdOHvp6FaR0WsCADD/YeTkc8C0z10P9O4aT6Zfr6BUbAJxNmmqfSh1vtZDmTgptfY8lf1FDo/oefJSwqRGXBe7vWoySxau4zogEGB/peEaR4hCHqK8AsvxhMcAiRMTXHFujAnbt7dk3+X9Pug6jD0JN/pC3NPSZeN96LbnNA9UMsYSPa35LOLCLQ0f7nsBajr8HB0JcNOPaV0DRsvwZmoqBRST78Hz7HR/2vbq1RXk4Ax7h3AcTQILndvsKmu34YwelsO7lju+/ChIJdjGMRAR9qB4R2Roz18Z2rQEpq0t2ZV/LwQCHXqRkZQAXbYxeYog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LVUPR11MB9812.namprd11.prod.outlook.com (2603:10b6:408:39c::15)
 by PH0PR11MB4774.namprd11.prod.outlook.com (2603:10b6:510:40::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 23:06:39 +0000
Received: from LVUPR11MB9812.namprd11.prod.outlook.com
 ([fe80::fea7:8ea:193d:bd2e]) by LVUPR11MB9812.namprd11.prod.outlook.com
 ([fe80::fea7:8ea:193d:bd2e%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 23:06:39 +0000
From: "Ertman, David M" <david.m.ertman@intel.com>
To: lirongqing <lirongqing@baidu.com>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Daniel Machon
	<daniel.machon@microchip.com>, "intel-wired-lan@lists.osuosl.org"
	<intel-wired-lan@lists.osuosl.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
Subject: RE: [PATCH net] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Thread-Topic: [PATCH net] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Thread-Index: AQLROjqv1VG2m6W63EhyDfW86NCqYrVi7i5A
Date: Wed, 2 Dec 2026 23:06:39 +0000
Message-ID: <LVUPR11MB981262EEC6AC4CB3E5C470C5DD4C2@LVUPR11MB9812.namprd11.prod.outlook.com>
References: <20261201082402.2986-1-lirongqing@baidu.com>
In-Reply-To: <20261201082402.2986-1-lirongqing@baidu.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVUPR11MB9812:EE_|PH0PR11MB4774:EE_
x-ms-office365-filtering-correlation-id: fe717a41-d80e-415b-678c-08df50c8ec3f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|10067099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: LhXoqFDam2hjD7/0v3DUt3yvAoMPDGVIu1uFWu2QiS9tzg1+ZHfI0MneuAqkW9HmftZgg8sGJebFNUMQs7Df2g/uN293b667W1z3BvfIny3egJjfD4OaA0EdVYdyaK7q7g+0QeFQsPhq2ycNUVk/TDHYrs4Ru0MBAnAxFjTPuhxnO+/99jMDNe1uCH57izLR9l7NkVzYUlCxl3rPFOQ/9s6X9IVBqGtI1kH6dRPrfKwL0E4/zwf70146WRuJSBUL7zSjECBj7me/Ku+0+myMaIPeq9Sy1IU92ZLIwluyQDGp3H7XKivrwNHSsA5xxdqdAX+2XMZxF5JEc37hsxhVsEPbkUyreK3uVVji4uz2TzoEMiQZOwCFg7DnSrLvpw9N7oxhCF7bcO6LgN2XNDTWV/KJ2TDsskdSjviKKOxMc/HJlGrZCoQQdpC2+kKimCOJ0vSNi5t8Mg0RxiCA2jTUUJkpi8UoIUpwROSN+37rQrSmO1vsRTzZX+BHT6cVu7PLfeYlf7wdYGmvhu+mXMEbyUV1hXCk5KurjqCJUfRFv/9FZWVXzv6UFkBeIygGDkpwodwQNxSO3KWogn/TsO2KnKAI8shxdcyU0gwDjXFb+Nh1AS2bv9aKU398Xi8DrE05B9wVm8ILRuczg59HCj0+qBI/E8PjcBSHsyEL6jTo/aiaXzjWyVUV4YgwPL7g6GFGbw2bQ6SX1QxDBAF7bag1z67okrbwywjdxD8oqnFlOEU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVUPR11MB9812.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?LXXwhSDedOk3PWHKYoF3JoubyWYRXO/VX/6qTnzDWX6dVoW7tAYIY9hiyiJu?=
 =?us-ascii?Q?JeSsTqtVPOs4RkcA0PXnhiYZx6pcNwZLHN0fSsrV0MGdnMbxcREPowxCFOCJ?=
 =?us-ascii?Q?wjq+JqiBKx1+BnQ0JprjFPlhRaM2MY7wzYeE77aqtxhTn86uC7Wjd+Y2s4lR?=
 =?us-ascii?Q?fG0nEE7kV4OV/lDxWgFvZMVrbwftXhOg55sx8JAkfNNphVI6q54+Ydso1fLd?=
 =?us-ascii?Q?V/bZU30WWTn//qom7r+NBwLjhy5qDK0/yr2KqrZNT663AhXahEgzXGdHvoSw?=
 =?us-ascii?Q?3nLS/sXZskI8Rk47OBCckSJilPzGeSqk/y3GRQXJK/B3urGQ+D1BDegf/MUG?=
 =?us-ascii?Q?XeoB0ETvcM+VVS4a5+1ESkZwHta5NmqWILcA5+cRp6H8uGfzFbtMlDil/27/?=
 =?us-ascii?Q?MMC4TlfwoQm8WwHcb8XnVjZl6dervzY33WjkqCnw26tUP/dhpv/Q5lyzwZrD?=
 =?us-ascii?Q?VAHn2qDK6ohVSCYhYIkLY5fEiUlWcUflcNi8t0TXAn8HXWKnMN9Qg9xjM0E6?=
 =?us-ascii?Q?LIUZDxEezxnu0yS9u5ODSl353rJ8UfqYJNornND13YxAjexa7poDMmN6MHzs?=
 =?us-ascii?Q?r7wBDZyK4gYrdUjTHww5FjLUAa9SYf9el5ds3wRNPjr1u3Cy9JPg8TPguY/5?=
 =?us-ascii?Q?kIlrvOB6xTRQjDAqchwmO0y40CaqzGZZTNkertiQfmYM0qGaRh4gfU7O4rSZ?=
 =?us-ascii?Q?zZNhSFMtvmO3gQRVoSK6wF+eIEjPFa2o9nIbVkikgSLE3nMpnBAGAt51ppI+?=
 =?us-ascii?Q?BLu7BKwe8LIZwVXtkCo6sqfz6ZcnrSHuvSEypMZNRbT5l3H/dX2c6vOUC/3C?=
 =?us-ascii?Q?8iY4mOjYdUfEnLWMnZWMIgjSnXnGnIegniyUXPhzsaHKEkrzzjSkkGiCK4Be?=
 =?us-ascii?Q?/EH/HF3iv4aF9RH8IzYHe9ieG+Fg1ovBgKgX7WooRJ1jMEb72mL9vlT0zYNj?=
 =?us-ascii?Q?m9zpsHcmMNebDZzPQy6BzCFlFL851halFItpdceQORXywCU52GcoifvzRaJm?=
 =?us-ascii?Q?RFQedeE6FtdJn1974kvbyuyAD1ZJY0tlNLr07aCKuljaB9Nf9eKwmeGfr+mF?=
 =?us-ascii?Q?tA2lHFklppqruG/ij7tsRj986mKaW1USRF2G7DfYKoDlsBSqxdwQ75qr7v4N?=
 =?us-ascii?Q?NRq9LBAFt4NWQD+1e4NDC51vGMCU+GtiOZMIopmTLMdzcVdP744btshPEF9E?=
 =?us-ascii?Q?NOj5kk69bMPsTthHWjoHXrejGJjc4l6yF9LmAlXSWMEcIvK/GIk36mG4ocKu?=
 =?us-ascii?Q?XRFGITIoC9lCIB7bFAecimLUlwFu0Re4LP/DdkZ3p3cw2scm1eEb59+pNvha?=
 =?us-ascii?Q?wQ8pAvcihKquvh/FSDc+fsdOnDPZhldwDPyNkUhAKElpVZRqw7+z1bbNMMlP?=
 =?us-ascii?Q?WaKDVntknWF07lsdg0WTZoZNzdK2F58JB0ehvtezdrrbty+66foCqdt0Arv4?=
 =?us-ascii?Q?HXVpXMQpytP/3uBeU1SOl1cHdCeFp9lt7U6X59AHmCemJ+99iUs4RahVFlhM?=
 =?us-ascii?Q?ET8poFwgtE9Pl7Pa32E73HDSRyxMozHi0DBiuVlbO5WjTLXs7A/51kH7lpJY?=
 =?us-ascii?Q?jJidK0+CrBqEA2XJkeLkfLgsNGa5BVpZ7+iK5VNFZ39IMq5oj/2+rQ8XcPvU?=
 =?us-ascii?Q?ZIv5J1AfcFgZsaHHu3VoWFNzO2Ea9kMdildkxMaj9dbV/X6gSUDMddq3PE6w?=
 =?us-ascii?Q?8v7J+Sejki8RQnfHgVOQKH7BJGyQ9nUVTFR1xq9V7rLmM8FEo002B7gGrF8+?=
 =?us-ascii?Q?t7skgx1xvw=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: duHh8g9ShWbRm5nfVEoeTHddG64pe/FaL8rF84Pb9wGDJCHrcgiOoWdr9MOb+SoO2kH17G736MSvxS7a2hrlYwGcxWn0uy9+m0s1zJTAhoZT+1kFhs0J5TAMw6N4oIPpzFVrT3LQkHMcgNO1wMJO5PW2XnCh+VKhhbO9P8Vk6XtAVQ9eaPnc1JoMw01Jdd+FCMl9WTzgYMY1eelhn0Ss2dTokukZOZs2oLbILwtDWnZvWJq7TqUjvLeAaVoA18NrgiP1wWYcJWK+l35MW80VwaWsJo3aV3HLI94yuK343TXurdZvIWZOnzyeXQQDMc3Wb2g/YNsOqnziApGVDCmr2w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVUPR11MB9812.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe717a41-d80e-415b-678c-08df50c8ec3f
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 23:06:39.6104
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5r7H4NFlyeukiFG+xZNNM1p9otfOqdMBzT2XPBHnfyErU6vFRkVHMnjH8DEjqVGHY53v9PksaWUwNrgephBWnWEzS/IQhRMEWR+HVzAixcs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4774
X-OriginatorOrg: intel.com


> -----Original Message-----
> From: lirongqing <lirongqing@baidu.com>
> Sent: Tuesday, December 1, 2026 12:24 AM
> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>;
> David S . Miller <davem@davemloft.net>; Eric Dumazet
> <edumazet@kernel.org>; Jakub Kicinski <kuba@kernel.org>; Paolo Abeni
> <pabeni@redhat.com>; Ertman, David M <david.m.ertman@intel.com>; Daniel
> Machon <daniel.machon@microchip.com>; intel-wired-lan@lists.osuosl.org;
> netdev@vger.kernel.org
> Cc: Li RongQing <lirongqing@baidu.com>
> Subject: [PATCH net] ice: Fix uninitialized ndlist in ice_lag_rebuild()
>=20
> From: Li RongQing <lirongqing@baidu.com>
>=20
> ice_lag_rebuild() only populates ndlist when the local interface is not
> the primary interface of the aggregate, yet it unconditionally passes
> ndlist to ice_lag_destroy_netdev_list() on exit. When rebuilding on a
> primary interface, ndlist.node remains uninitialized, causing the cleanup
> path to traverse garbage stack memory and pass invalid pointers to kfree(=
).
>=20
> Initialize ndlist.node prior to acquiring lag_mutex and checking the
> primary interface status so the cleanup path always operates on a valid
> list head.
>=20
> Fixes: 3579aa86fb40 ("ice: update reset path for SRIOV LAG support")
> Signed-off-by: Li RongQing <lirongqing@baidu.com>
> ---
>  drivers/net/ethernet/intel/ice/ice_lag.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/intel/ice/ice_lag.c
> b/drivers/net/ethernet/intel/ice/ice_lag.c
> index 08a17de..18b11ef 100644
> --- a/drivers/net/ethernet/intel/ice/ice_lag.c
> +++ b/drivers/net/ethernet/intel/ice/ice_lag.c
> @@ -2706,6 +2706,8 @@ void ice_lag_rebuild(struct ice_pf *pf)
>         if (!pf->lag || !pf->lag->bonded)
>                 return;
>=20
> +       INIT_LIST_HEAD(&ndlist.node);

I think a better solution to this issue would be to reduce the scope of
ndlist to the else block where it is needed and used exclusively.  It can
be init'd, used, and destroyed within that block.  That way we avoid
unnecessary list init or any "if" clutter.

Thanks,
DaveE

> +
>         mutex_lock(&pf->lag_mutex);
>=20
>         lag =3D pf->lag;
> --
> 2.9.4

