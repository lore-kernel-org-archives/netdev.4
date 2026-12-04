Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796396244;
	b=TdksoLZ1t59OXU4UXtcIoGFGOVHeWKG4HFwZhnnRmURbpYZ9IH/JrkZUn0Hy9Wg7GPn3
	 l3oMreQUXCoZAfkWW1OuRdBAD30Wjrs4+0MDyMancHJyy0kSBjsdlgUAVapavQcm21b8o
	 O6Bj9Dowjri9VQTCsmmgYtHSdkO+uCWPn4hWE0ElGOihlxu1bmX1BYWJPCIb/ywbf8DT1
	 SSd79XTnKsxrCwr/E2tdGR58pr3LhTpWQUHaZku1AYsSZZSeX3SV+R1AjTXk7TT9oIIZq
	 wvNWUspOYNSndQ3ZrGwRcgmNLz3vvpTkPPQ7+NtHYTpbPXGCSOQs3P34ed8830KFEmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396244;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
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
	bh=uSlvicaX9JZ5frsiD4j4ijF7Rmq7/7Nb9e/LYYovG5U=;
	b=kdawX4hUmk7l6xmVCItjkWHltzF+zY3HsriofH03cfz4rslGNO9fBG9pfweGatvfrJRD
	 G7HqvY+Fd/6PffLeTNKsjkai5A/RWIWGwotXQ3+xVwm0kcNKbcQRZkBbr8bMh/x1yOR3M
	 3x17DUklZ+Dy4yOaCrikZVFPGxVXNhdyuMAmaW7fGVzT12e5WKFSMWJgOhlr5f7BOvKzO
	 l4D60MwjvD3trDVpfMyeJCVLiukS0ZbpeyThGRekO2Lg07u0CZsexsWciehAkUt0CiopA
	 gR+BU4sFFlstR1LrIET1PKLSTAy/KB/C+v4yFkYxgA1/h9ui92UQlq9iP7o76RMgFXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PMSZ0ki+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F8E606A6AE
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 14:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9F8E606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PMSZ0ki+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796396235; x=1827932235;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=uSlvicaX9JZ5frsiD4j4ijF7Rmq7/7Nb9e/LYYovG5U=;
  b=PMSZ0ki+jH256IGzpSXwC4dulxmgfOiRt3xsvOjbHUWK4s8j0RcoDUgL
   MerEq5DkrLiIwMMcRpTnKBD986zz254FCh+w1Wym4ZPLhVc0K8P0KJ3n/
   EtDgKDecQk/BCMpl277jlHUkkxbdqKsHKwpXVCf/2d0M3/aYJ9ffgajDK
   IlNHqgFm53wupVyQJ19PfewmjLKDe8A6A6Txc0+U9uKiZJ7HqNAgX39Bu
   KLHSc7wV4ggkoUOrkAsiZHooNyzNAW4jrDGuNU6yr0bBbDa4wuGG9k/ja
   1JcYwD5tYIJHhUAC53Bg2CnWlzjE6WvU6eLP7xe8jjX+jLCbaEeRTHWSf
   g==;
X-CSE-ConnectionGUID: ehTlEdAxSqiPwTbyp2xRhw==
X-CSE-MsgGUID: ggH/QVB3TeWc0bUL2ExzuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5294703"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5294703"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:57:13 -0800
X-CSE-ConnectionGUID: 9Ze9GTr4S1i0b01zg4M1kQ==
X-CSE-MsgGUID: XSlBfOedQtCJKVPjvLRBqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5569665"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:57:13 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:57:12 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 06:57:12 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.50) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:57:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DcKyzpWiQFtpCij6TxUnfLBTN9l+ytYiZoIleUBPUl2TBY9oM/TGgxHOr3EQAabFsMwNiVuDVXfHvCAz+1Qy0n+AsBX8xar0j3NBTs0Y9N8LlU3PNzBk2JPF7Oj9HBw+r+wc+atXBq4MLC0N/SD5ptPw6zUcWZApKAr/ExMS6Hx35hg+cvtwRcWeKxbniDVhSim/NZFgIEq8iX/hvY8WeAhItKGd4JVjvqRO8SOzHt5mMTAlRTPqtbsx9dOUKHAW3UQEHFVwGt1h1jKQXthiFxkYYcCyZgIPMSKTO+SZ55x/RdJ1tAdwaU6C++CW/wtU1Etd5TDCMzqKRKfseNhQTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uSlvicaX9JZ5frsiD4j4ijF7Rmq7/7Nb9e/LYYovG5U=;
 b=klz0r/rJq6c/w6wYFjDUU5BOnJpPXc40nO53WaJ2p7YFSZVFYMl2I3Lb4RXxuMTPB5fNBE73Z5HhL03EplECBij0jeinoYurYFxeMzrl0Rf2wc/0HtKr1XmrL4prli7WmwWobof6rJh2R2wZbr7BhJOcyrnkihCUsfvP1ptJrhPG/NaG/eUX5OZSML/Va7lDlNPvHxX4dMvQVHV5jAkv3dukSoO2Sg2b9v67KxMpUJ8J0Cjqi1UW+75qCTviXtQSvkgDmt7dBclUTqPEl7zl7bEaXE8rJZedVlrnAPWW9KsaEa9dGTkAQLP6CB0MxYwQ5QVq/yV2G2swnRXleR9HqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by IA0PR11MB7308.namprd11.prod.outlook.com
 (2603:10b6:208:436::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:56:59 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 14:56:59 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "willemb@google.com" <willemb@google.com>,
	"donald.hunter@gmail.com" <donald.hunter@gmail.com>, "jiri@resnulli.us"
	<jiri@resnulli.us>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>, "horms@kernel.org" <horms@kernel.org>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "Oros, Petr"
	<poros@redhat.com>, "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: RE: [PATCH net 1/3] ice: move only the valid VF queues on LAG reclaim
 and reset rebuild
Thread-Topic: [PATCH net 1/3] ice: move only the valid VF queues on LAG
 reclaim and reset rebuild
Thread-Index: AQHdglvDuuK1F1hkG0mWKyv8Z2+dULdM+qZw
Date: Fri, 4 Dec 2026 14:56:58 +0000
Message-ID: <CH3PR11MB5668958BC1F1DA63894FAB3969E54A2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
 <20261202124956.18277-2-przemyslaw.kitszel@intel.com>
In-Reply-To: <20261202124956.18277-2-przemyslaw.kitszel@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|IA0PR11MB7308:EE_
x-ms-office365-filtering-correlation-id: 60bb049f-c4bc-4711-43c6-08df5216d8d9
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: aPpuLkk0tj8Nl7TxyLiA23G1r0QrkSSA9PiDeKLKYiqm9wsd6ZraeYlb9fGakbN+xQGLpLC4VfRSwGXq6LVVfnvdHME5gay4pG4wDnspnNjIp+XUHqj52uBlA5nakHVxi3dqKoXu5c/NskhyGITJEvTtbcmlGtLaF0eoJhjNow3v2MkbFHTdocVsr8Uzn+fQsS6e/JL/RY7iN3rzUEstYjzqtdpM76Ih2TNI5WMnc7dW7thE628Adyx4AZOBb+q6FTRc30W0NYrGIGOhulcJ9ojnu3pWZ0enWzRCv/M5ZiZDZ+e+5UA4JFdfSHmgVxy/Ci81RynJVxQrhAJnAQN9rP7JmmfdVc6wvqyYX/xUjSokn2UkXSO9W9fT8ww3QYM0FPzeOY1Q33iIGnPMt0/gvHcBJw+98ysuUECnbk3cNNJC33f/Fe+TGsTANXqFxBKte/Z08y9aizNIm4Jrm0N/K5cdxUFjI/teEtVM/GG8UntDWDyoLAsOTjbF0MEMD7JDfmD0xAgpo2FTWtSunMnGxFeW7WxhP8/x7dI2n8Bv5cqbnw3PUabHx2vYjU/frxzFDo7Stjj+xFZanww33E97ON02wOtjLmbG3NGcPMmvxnKRPIP5li2AcGBZ0dojs4Lqld/jyOc68llFHTwXnTHqICcjZqQRe8cQhxZYo6QdKEo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB566895.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?eJ6gayswfiNi/j+wJp4O7TJInd3C4CXaWi+GXJeTY+kSHUH6MC0qw+9SzyJG?=
 =?us-ascii?Q?L/Zk4wOTR57ML8tljGMd6llRclkX1EeKCqttK/U3FKH9s4tiJ1+/32oXXHgQ?=
 =?us-ascii?Q?lVOD4vNIKin501QBi9i+0mkCV0nlAUUogrrnhY2bTvHu8zneJZ3Ju7sOzBGo?=
 =?us-ascii?Q?FA+Z+VyvE85HpcKlUJIVmRCjku1s3BPvM52IvPbJvJ+kIVBkB9ANZJK/wRC3?=
 =?us-ascii?Q?JcfMQ711k24/GTiUsaa3p6hEB7Q+/kMglYMepx58sRny4BKI5uyrF7HVGlxS?=
 =?us-ascii?Q?zZuwROPbDw+Xo1t3/eW7htrR//SN8vhWBjSwI1/Z6ulSuIzBqxEfTtTxPNHw?=
 =?us-ascii?Q?AYn0HnDv/PGSrqidld48piNGEkQAirGRTnctzkkowgsA+UkGipyemfrp9x4w?=
 =?us-ascii?Q?Bo/OzStaVqYXUuumDZ6WEpo0WLnjXFcXs2H6uneQ+hC3lt8nOZxUSZ+KUcm/?=
 =?us-ascii?Q?JY1mQ+rPQHPHZpsn75wjlcDDGiJXw4ZV1/0V0r1VCTBzZYaa1Pvw5+esO7Wn?=
 =?us-ascii?Q?xM2tISP8gutjauR7kAAHaJrjPo+H5/bUf0UwljRZY9rYIAxsOaKPOQ9Q96/O?=
 =?us-ascii?Q?BGfFfGzFX8WashjYEa3M+Z5eoYmfVkLVMAPP3f3r70wq9hanrBWGSWvG1o+p?=
 =?us-ascii?Q?nv/iIeWc85yvmwSiwZ9OaRrwPuxfwhp1azWT5oppFSZ9WKG7Z2oLZ95PBUKj?=
 =?us-ascii?Q?ZlgM3UonXDX4gr9yDLMw8b4BneeElw27bwDE8NkhkO0zdFmKcn5n/bcn/tlQ?=
 =?us-ascii?Q?w1O4Fqr5JvZTiwzx0LdhYbEcQLrxkqD5t4E8AJ/nDPkF+KZjfbeufVCNqSvV?=
 =?us-ascii?Q?PcnBTjiElcMkoiOVvLV7HF60ij8dhhfHdkdHpQRKhstn4F/2o4yI6t9mUDXZ?=
 =?us-ascii?Q?ebOzF3SXORxjyfTw/pccUwOHULkYNdRKHhsJjoospkLm3yc8X9QRiPW8FDch?=
 =?us-ascii?Q?Tm+0L3EXT/WxYNRtbapnMv68qCrzxXR5e3S163PJvGGdrHpyVjHXCDJ+seHc?=
 =?us-ascii?Q?WmB5CTbClhczlecZc/bsZBJ6agEasPPK7jpPcBes9PEgedeSE6WyCS8KNdzq?=
 =?us-ascii?Q?6FM+q8CaaV7gm+1mF9JCWcdjoToj/fkRSBgAzm4AJR/J/tNOi8rJjxde6PiU?=
 =?us-ascii?Q?jt1SByOdeqxtMS9z5VYz+UwVqlJ6s2YejCffVbyVMdVeFkrSKHz0t75d/SO+?=
 =?us-ascii?Q?CcH4PumIfHJ54ZPil9D1HxbzROEe/qF+c/+r4NWwsnxQTPKt7s3OvQywFaqe?=
 =?us-ascii?Q?Vguvoa7EsSkR6c81rul02trJPWckJIENLiEXWVtG1buXNOaysG73cYRkjdey?=
 =?us-ascii?Q?OcYly8PLj8EnJlcPCe5i2wtnJLTQ8M6FKXw7QmipIbYfnES/GSb7qWUzgcEf?=
 =?us-ascii?Q?BFsLMWl7YY2zVjwbSChu2efRCyG+r4UA+zo7E+gTmULOoy5h0KqRoiprh0m+?=
 =?us-ascii?Q?sRxNnOvudxk11Hpon+PNZSi16+cFevZVg3oIWJhiYqTy221FJXRB8iY+Oo7y?=
 =?us-ascii?Q?KPbYN0Jfk+nbwIqkyqm4P8sMUsrHOB1JVXNtgWxKYzMSAXZg5x7eOXDsESfr?=
 =?us-ascii?Q?/CXmQYPPg7P+xr/aidRuJxD9XsGlvRZCc90ipboWOdZqSb9gjc+eSwlybl9C?=
 =?us-ascii?Q?dx5gIW15D9P7UtNQ7O/l55nDqROSap5PpykL0T0GrTuVHS5HNTMLjsm31igc?=
 =?us-ascii?Q?H2znvtRUKhCz0vhevtC/Rcaffr4wqthh14Ms9BwFAjF/x8Zcz5n6R9L+gaQt?=
 =?us-ascii?Q?CdpVEPr9Xg=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: MYqDFvjU4lL2GIHnG/UIvKfMpus7Ord2U7ptK2sz5giv3gfo/hrua4GBPcHPR3QJ+0Okn4ZVH+7gVE7TNSRFno5zAxRTpiTMvmf5/s57db/utqQEhknNNLE6YYEDw3lia+MtuPJYAHLsCScIOHgmjfLaWcg9ZmfWmNSLK81qs0BhKs9MK+eH6DDfmQ/4eofjm8EmmCrRVq0Lnf3/h+tJhyD6l5vDyxqgCkCpP3VPtBdI0OS3lEToztR0ssZcPYQ2jimP3s8Mc/k/7JzSDvj0rZeKLf/A2orGSLS0t2q5vY+FHqVucPsIXY9hUqt6qAtCYF64911EFWs9bOLfwR7ORw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60bb049f-c4bc-4711-43c6-08df5216d8d9
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 14:56:58.9778
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lOTaB3FAVSNQIcKHDVXQJ1cwrAJgMoVh07C1lUCpAaHsmlEvsxB1DvTwLZIz2rI13uLu3wZD16Ra4gw9B9dGayjEKp1pu3WqM0nTpPZyqAI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7308
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
> Sent: Wednesday, December 2, 2026 1:48 PM
> To: netdev@vger.kernel.org; pabeni@redhat.com; willemb@google.com;
> donald.hunter@gmail.com; jiri@resnulli.us
> Cc: intel-wired-lan@lists.osuosl.org; Nguyen, Anthony L
> <anthony.l.nguyen@intel.com>; davem@davemloft.net; edumazet@kernel.org;
> kuba@kernel.org; horms@kernel.org; andrew+netdev@lunn.ch; Oros, Petr
> <poros@redhat.com>; Kitszel, Przemyslaw <przemyslaw.kitszel@intel.com>;
> Sashiko <sashiko-bot@kernel.org>
> Subject: [PATCH net 1/3] ice: move only the valid VF queues on LAG
> reclaim and reset rebuild
>=20
> ice_lag_reclaim_vf_tc() and ice_lag_move_vf_nodes_tc_sync() pass the
> number of queue contexts to ice_aq_cfg_lan_txq(), but
> ice_lag_qbuf_recfg() fills the buffer only with the queues that have a
> valid TEID and queue handle, fewer when a VF uses fewer queues than it
> has. The command then also gets the zeroed entries from the end of the
> buffer, which are not queues of that VF. Pass the count of valid queues
> returned by ice_lag_qbuf_recfg(), as ice_lag_move_vf_node_tc() already
> does.
>=20
> Fixes: 1e0f9881ef79 ("ice: Flesh out implementation of support for SRIOV
> on bonded interface")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes:
> https://lore.kernel.org/netdev/179555745171.3135.7481127088391251734@ker
> nel.org
> Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
> ---
>  drivers/net/ethernet/intel/ice/ice_lag.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/intel/ice/ice_lag.c
> b/drivers/net/ethernet/intel/ice/ice_lag.c
> index 08a17ded0ad5..ceac5e7ded2a 100644
> --- a/drivers/net/ethernet/intel/ice/ice_lag.c
> +++ b/drivers/net/ethernet/intel/ice/ice_lag.c
> @@ -1277,7 +1277,7 @@ ice_lag_reclaim_vf_tc(struct ice_lag *lag, struct
> ice_hw *src_hw, u16 vsi_num,
>  		goto reclaim_none;
>  	}
>=20
> -	if (ice_aq_cfg_lan_txq(hw, qbuf, qbuf_size, numq,
> +	if (ice_aq_cfg_lan_txq(hw, qbuf, qbuf_size, valq,
>  			       src_hw->port_info->lport, hw->port_info-
> >lport,
>  			       ICE_AQC_Q_CFG_TC_CHNG, NULL)) {
>  		dev_warn(dev, "Failure to configure queues for LAG
> failover\n"); @@ -2495,7 +2495,7 @@ ice_lag_move_vf_nodes_tc_sync(struct
> ice_lag *lag, struct ice_hw *dest_hw,
>  		goto sync_none;
>  	}
>=20
> -	if (ice_aq_cfg_lan_txq(hw, qbuf, qbuf_size, numq, hw->port_info-
> >lport,
> +	if (ice_aq_cfg_lan_txq(hw, qbuf, qbuf_size, valq,
> +hw->port_info->lport,
>  			       dest_hw->port_info->lport,
>  			       ICE_AQC_Q_CFG_TC_CHNG, NULL)) {
>  		dev_warn(dev, "Failure to configure queues for LAG reset
> rebuild\n");
> --
> 2.51.1

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
