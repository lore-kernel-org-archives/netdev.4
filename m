Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798042297;
	b=q+Ynwy75w9vt5cZ7GZnE08+fKxcwcOLjZpjn3HQ38vyO2rSIbZSmVenqdL12eN/XRQgf
	 QY+N/78/I2ICgPcWZZu7yCFGh7NRDDVhp9BGf/ZcBNIwdyGZmbga2A98FHrBzOni8QkeL
	 gC73+hpsLqowQCUy67cZV82TRYIizP1nHis12wPg4LgnbBoXMLYfWAWsVVNX8rQgbdUH1
	 rZPCIJdW7K9K066m/XHQXga+7EfyrE6/o7mybfLAa2w4+ZoJUoUz8/Qv+YShcCFibmFhh
	 uftG1Hub+3YNzPNUzhsv/NXhqMY6EEulerxtAkcJA7cj1Xkc2D/UeTEi9i20xMYsuaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042297;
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
	bh=y6AGQY+ahoxHtlyq8f1P7Gfv56Yc2XRkSxJ4l0qFL3s=;
	b=iFNHzVcigjh8SxlwoV4zXmPa9CE8S03bF/8OHwhay9jrXLfidXLFqxPLqwMW+0l0kjqb
	 VkcwtlvoT/qmgmgHPr6pA522G2gnFMb5uo8ZcyoU6kBubE3lJFyITiCcD3VM10ZsCW/2v
	 CiNnSInTh0yXpgtHon8JFCdosw8b6LD77582L0tU3ZRgavqEYTYjnvy8W/F0kJHOhUfEa
	 UcEZxdah48wYjpJqsJ9S23I8Q2giePxXuZpPNcYSCcGs5B8k0W3dK1bQjMojBryjYwtJZ
	 FChg/Rwnhj1djnwIoMSdmgDDhbqau3QGX0Nulgvg0SgLmkpN7q3G9juOoFfCEgJlLyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fkwM24C1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411A5606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 411A5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fkwM24C1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798042297; x=1829578297;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=y6AGQY+ahoxHtlyq8f1P7Gfv56Yc2XRkSxJ4l0qFL3s=;
  b=fkwM24C1luE/99EO5mBrQD12U5SbxoHG+DFcphbtaEj13vfCQsohpr35
   lkYFGM1DNg7bkIXN2yfVP3lE4jX2mbiMpmWutkiNZ7f9qt+SPlsySOCmU
   yGBlU52Rf03/uDcBk1LnKBCaFTsqo4MJtfvqJ6N7ALb83qt1uhcpHm2W8
   FisLRr5exCh1Lmy38oh9H1Oj6lv3KCoM33lPH+dfwHZxxuE/eXp4jUXK9
   vTkACEJKO+OOHhJZmX1iyTeggh/J5mIobVe1B+KeBlPBmXPibXa6Zmfp6
   A7Qdw+j2Z89vLn/AoGFumihxanf+VD0xYevcAlTczAMqngapYRMslpQEN
   w==;
X-CSE-ConnectionGUID: z5K064bNR3+9b4F22h3RnA==
X-CSE-MsgGUID: PP/pgGmTTRSQvtZ8QXQ8nA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7024544"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7024544"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 08:11:37 -0800
X-CSE-ConnectionGUID: +GVNZS+EREuzh+SaKsaQzg==
X-CSE-MsgGUID: mSl6krU9SW+ZXSebiQWcHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="21261247"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 08:11:36 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 08:11:35 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 08:11:35 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.58)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 08:11:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CI+m5nuVmFu2YXg8OGQIrPo+juINgyHwmA6UpXwFL34FUQwDHGvo7pf5YbfluAdFTxjV2kyQ0JYxt7o+0VD1u8FQDxtTfeQ95a6eKeDAn4h78NtY5Trs63dfX2thjPlHk9+RRPAgXnEA/wVv2IUdX6rRQFu/CWwYE4t2uq8wjy+ZER3ZlBRmGpHhKVQQ8ykpJXeyYVrSq+AXf93obTRrOaGMxj6uruBhwZHyBDVqaovhS9Cnz7NWJwDFfZYHhEdE/UNCtjCnZh4j25FSLiNUZpLKpzXlkLssyYj9bXbzdBIiS8cPY+yMuILGqGVM6g151k1NhfD6rLiOEX8rt9zIRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y6AGQY+ahoxHtlyq8f1P7Gfv56Yc2XRkSxJ4l0qFL3s=;
 b=kAkI2LNKYn+xoTlAVTjz/CyKC7DzGbYOZKYX7D5ctZ3tWWlAh3t1zCKJt8RvSDuGM6aqxd5NEwZ0QNYP3sdDvXoSoQPEL3c4jjISLqPy0omp8LNSinI/BChIqAYm3VFr86q2oDotw5vKf8pixkkrNGUpXWbXFCJ0atQ+B0RdnKBB5eRfUGbTWtftzVlPQyicm3OMHl3Wuc3z9VbvLpnpJaVd5KLbZIauHosCqAnAcAtLp+PxGapZqxl1ZemchnX0eLqhdZjUBgLzZz1OsNRDig6dVfwPlpF0CiPeYB/s2xm3wuWRozQP0bzfssXO0J1ljoJvJ+tONfUl+bQ8xM7xqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6984.namprd11.prod.outlook.com (2603:10b6:303:22e::22)
 by DS0PR11MB7578.namprd11.prod.outlook.com (2603:10b6:8:141::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 16:11:29 +0000
Received: from MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2]) by MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 16:11:29 +0000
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
Subject: RE: [PATCH iwl-net v3 1/2] i40e: leave DCB state unchanged when port
 Tx suspend fails
Thread-Topic: [PATCH iwl-net v3 1/2] i40e: leave DCB state unchanged when port
 Tx suspend fails
Thread-Index: AQHdkmECJQZt4reWfk6i9wvKsPipErdqytUg
Date: Wed, 23 Dec 2026 16:11:29 +0000
Message-ID: <MW4PR11MB698458F9B6DC0C06023944439B27A@MW4PR11MB6984.namprd11.prod.outlook.com>
References: <20261222220820.1792330-1-jameswidner2@gmail.com>
 <20261222220820.1792330-2-jameswidner2@gmail.com>
In-Reply-To: <20261222220820.1792330-2-jameswidner2@gmail.com>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6984:EE_|DS0PR11MB7578:EE_
x-ms-office365-filtering-correlation-id: ec1c1610-758a-4471-4656-08df610f6782
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|38070700021|261102123227099003|261021121427099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003|261022075727099003|261009223027099003|6133799003|56012099006|11063799006|5023799004|4143699003|4133799003;
x-microsoft-antispam-message-info: 6Wi+BPqAaNGCLjp6C8V6jnuKpEfyc4oDYEPS5fzRD7WqB64un6msANK52Vj2JPx/wkMN6Tc0KHpfxs8ywxtlhzbR3RSuJOas6QoNvpOWxnzaDWQ4ZHKc+eFKHZOkYn/p0uj7c7BT+uKGmaioAwh2s/2Le0quV75P0m+fQ9u1JfkzXdQtMTSSgs9O1EY5IoeW8w7aWbIelCdwDXWHS3f7u4dSRqRbMVzBgMf4BdwPj6e+QtTlQW91JCsZn7WAkk+hH2zKrv1aYVDSC2/hpFaU4ij8YqNQ68W0P3hYiPeJIWteP3J/MYCPobTGFiNV4MjUBMPPSAraquM0Vpvb/fwBvwzvNrnMx6VER5dLIbtAflpiPgE3jorLQq5oXVELGzN9a6MD6U4+yZzFYS2c9j0wMoFZ6e+Ex2HCOG2g+RdXVoCB8f/ItogB8Sux2VtPR6j1C2rGaoYAv724fxY3COAbkD9iI15Z2GQtONJHPNjpFb4nP2DmaVAbY8WlNYuxqKvvuid8RujZr0/Ucro73p7fx4ixu7ElAZYt1zlfodzIdeQKYXahvDwWVeN8fdFPdrdO+jwpCRNINMCz0v17HjFAqh6lb6qaplQeOMmQ0JZMSvJR4LCDYeK2djnj2CEC3Ad4XvNQhOmrBt9ELVSplMdLxhaCpHyoW7g4zD6APjeFSi0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR11MB6984.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(261102123227099003)(261021121427099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004)(4143699003)(4133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?P8jlekbXH5YXAQA8+FG0SI0Nci2pqJQXatBJY2pogtOisk2UFKRbQm2yIAiB?=
 =?us-ascii?Q?EmfIKBzOdTIA/5shvq8kqZXJ+eC4cnNXcfUgTbDFMqEFvtu+MfA9+8bltPln?=
 =?us-ascii?Q?QDLWOK+giQdvEuX3xL6Njc6NbTHM8dGBtA+oqLOh0pSSw/aNAhgfr3xfFIWo?=
 =?us-ascii?Q?kzYkZoQOlGcxtg4mybKViqRnAtleASQBDK73kHZ3u4o855qpyCXvf9ez5Vyi?=
 =?us-ascii?Q?oSvbrHkCNl+fmJyNSTW9aMHMCQ4ouqZsDFzmsPAAiGI7oqW0hj+mtmYisIhL?=
 =?us-ascii?Q?quKG1t4UpWUpHM2fJZUHQFTDApCnQa2Mcb0hwzPkAVGBmZYSW8s3zaRowpNq?=
 =?us-ascii?Q?3tyLnmCx+0wN+ORGtS4Qdljnd/lGIHjs7gtVY2fWiwQ5IQH69o6716wkMum6?=
 =?us-ascii?Q?HBvE+k67xd2yaK3J9UFIZMH+F4MUOULH3LC6Fe9Q8w6h8NhE9e3eIyMqMxGl?=
 =?us-ascii?Q?HVLvTmWaBwc2GIDgn4leWNL+sUMU603b7FI+YF6DNpR8G0amCs5EtqkwjT+d?=
 =?us-ascii?Q?4QMY3lcPEj3rTsO2BKqB1XlsDByq+AvIpI6fxioC6HtR6dP/qaKNMDiovX8B?=
 =?us-ascii?Q?2ZA3DCcytH1JJn6mB8f+LvVog6EgNOIAd8EhL6DqiAdcg/+4gN2VwmPweZtn?=
 =?us-ascii?Q?CnPlgL2s4HWGkdp2SoIvD/bNO1Vrh3yUNOzNmQg5VbrqSt2SihxrIsafEl1S?=
 =?us-ascii?Q?ZY60i5NhyHsrjJXBaPO+k8yKvBYS9AKFFbjpOEQoYGlm9+Q0bbrO5r6b1DIM?=
 =?us-ascii?Q?eDEKpBi2KpJHuLGFH+NQEW/hMW0USYtaDuZ2HO/9b5zrh1odMNldJ5G5ukGl?=
 =?us-ascii?Q?LHpRouPfFAk7akCalKoVSjFeK4rX7J7ZcANpArn5ykeHUNh5VlmRsFI8Tcsw?=
 =?us-ascii?Q?c6ExaDxmR7f1lcroctmKdHzBKxRFhHXjDzeqwsJN/JumxR7OYEEV+QfpfSGL?=
 =?us-ascii?Q?vdbgo2Dv7R7YOKa+Ta8jSHP1yZeP/Dw1JJxdxlGxehW6jCjfkspnx9Nz4EpL?=
 =?us-ascii?Q?HXMrLq6Zq2T2j+cJ++ntABj6XlZil+Ylsswmq+saE3wBR+u4mRXoDCdHgIOp?=
 =?us-ascii?Q?q3qFrYFm/C3/V+kirAdtD/NL5AgYNLiw7CaOkKgaM3bEGluAfXGAbTKpYqqU?=
 =?us-ascii?Q?4ZDEMSUi0Ka5iC7X16PTQfr6aziBgyi5OH1/OoEtXGj3CyfopVmPyj2tR37I?=
 =?us-ascii?Q?umk5dC8PSMhgEE3kNgsp23n8Ovs2PnkJprKxs01dC1OfOFm30uxnJ+pu4rLh?=
 =?us-ascii?Q?QZ/8pcROmhoTPKXaRZN/duU99g9ffS1dg/SMBVCEG44cIaHImEWiPDR933Fb?=
 =?us-ascii?Q?0RV4QRhWGKqQBFvoSHuHSs4Aswl4rQ8pLBjGHk3YNPh1yAbosNurYKLthHMk?=
 =?us-ascii?Q?9jepbllN0hxlyMDyLscTX3efS1k024sk0vt9uwXv63gSijCcTvu4AsQOuZ+3?=
 =?us-ascii?Q?BSN4cfGZycnAD7W/ScqrP77QMukp+6i+jI3rN5onxCAfkuk3kgg0gziNnq/T?=
 =?us-ascii?Q?tu8O/UzLzj8pLwHhDvm5y4HeMVZzNSUY7KD5Wg1z/nGsPvSHtIi6j9oRyZ2h?=
 =?us-ascii?Q?X2SBlL7cngsHjpQFfZCmp8ZUw6w/VUKavH4JzZGSItMMJa3cz1qRqA2tFQ27?=
 =?us-ascii?Q?kGUainCItpbXFlTW/LNIexAd/8qlzjfQm+D3cfUcgzuf3H5y9/x85FebjzCd?=
 =?us-ascii?Q?kYLzbueYwYKyYvh5xMhQLrichbHtP0Y7IrsToz7OMUKhXoqEmW5+n1al4zys?=
 =?us-ascii?Q?Wv3KNwgvNw=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: NPtqLrWYwGI52I0VItvGsWbOWCVz1UxHv5Q/E+O2LXHkp46f0m0jfr6cF0uQvXJsNNXdU33POufWrOqN/6/Fs0tJvxXbJQKCrrt7WOSU9yzPvfV2W5+KUJZ787IGQK2qA+UbNc1hWSbVY3YlmLFPPOZ99Y13w1pclpClGuXcTemOIDAXEmzxfYVXzdNRLPqlvseZG3jUqfzMCk0Skd0PPUnGu3Zi5aBmRJmQ7QOyO0QNmJWt7zfS7ETMgn1DEDD0EBmHBBd1eYTv7F/EN8hdiCimIFZmjDHV9+tu+yjGdBTaTp3sYsa42wbpY65r/MZaT2f81n3rmLA22CSyILvKjg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6984.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec1c1610-758a-4471-4656-08df610f6782
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 16:11:29.8737
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4VFPtOvzGpe4X1of9RGgRXOVqXGpJIMil+c8WYBJtHSRKBsK8eXRfPHAik7TKfhnFQ5R+tTetiZIIdHuJ+q4oa6KMBTS0dewHzLxqd6yQaM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7578
X-OriginatorOrg: intel.com

>From: James Widner <jameswidner2@gmail.com>
>Sent: Tuesday, December 22, 2026 11:08 PM
>
>During a DCB change, the firmware can reject the Suspend Port Tx
>command. Before this command, i40e_hw_dcb_config() changes
>I40E_FLAG_DCB_ENA and sets __I40E_PORT_SUSPENDED. If the command
>fails, the driver requests a PF reset but leaves both changes in
>place.
>
>A dcbnl request can reach this path when firmware LLDP is disabled.
>Nothing in the PF reset or the rebuild clears __I40E_PORT_SUSPENDED.
>As a result, i40e_vsi_stop_rings() skips the wait for disabled queues
>until a later DCB change clears the bit.
>
>Clear the bit when the command fails. Change I40E_FLAG_DCB_ENA only
>after the port is suspended, so that a failed suspend has nothing to
>undo. The code between the old place and the new one, which stops the
>VSIs and sends the suspend command, does not read the flag. The
>transmit path can read it until the VSIs are stopped. It now sees the
>old value there, which matches the configuration still in use.
>
>I found this by reading the code with the help of AI tools. It was not
>seen in normal use.
>
>I tested the failure with KUnit in a QEMU guest. A stub made the
>firmware reject the suspend command. Without this patch, the bit
>stayed set and the flag had the new value. With this patch, the bit
>is clear and the flag has its old value.
>
>I tested the normal path on an X710-T4L (NVM 9.53, firmware 9.153)
>passed through to a KVM guest, with the link at 1 Gbps and firmware
>LLDP disabled. I booted each kernel, without and with this patch,
>twice. In each boot I changed ETS with dcbnl from one traffic class
>to two and back, three times. Every request succeeded, and the
>reported ETS settings and transmit queue classes were the same in
>both kernels. The queue classes did not return to one class in either
>kernel. The firmware did not reject the suspend command in these
>runs.
>
>Codex Daybreak, DeepSeek 4.1 Heretic, Claude Mythos 5.2, and Claude
>Opus 5.5 helped with research and tests. I reviewed this patch and
>take responsibility for it.

Shouldn't we use Assisted-by: tags instead of prose? see e.g.
96f01b53c2d0 ("net: xfrm: reject unrepresentable espintcp transport headers=
").

>
>Suggested-by: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>
>Fixes: 4b208eaa8078 ("i40e: Add init and default config of software based
>DCB")
>Signed-off-by: James Widner <jameswidner2@gmail.com>
>---
>Changes in v3:
>- Do not change I40E_FLAG_DCB_ENA before the suspend, as Arkadiusz
>  Kubalewski suggested in his review of v2. Nothing has to be
>  restored now. The helper keeps its old signature and the caller
>  clears __I40E_PORT_SUSPENDED.
>- The bit is now cleared after the reset request. This is safe: all
>  VSIs are already down, so the reset does not stop their rings again,
>  and the rebuild takes RTNL, which the dcbnl caller holds, before it
>  restarts them. The race noted under v2 was about
>  I40E_FLAG_DCB_ENA, which this path no longer writes.
>- Dropped the Suggested-by for Jedrzej Jagielski, because the change
>  to i40e_suspend_port_tx() that he suggested is no longer needed.
>- New subject. v1 and v2 were "i40e: restore DCB state when port Tx
>  suspend fails".
>- Tested the normal path on hardware.
>- v2 went out through a mail client that replaced the tabs and
>  wrapped long lines, so it did not apply. This one is sent with git
>  send-email.
>- A failure of Modify Port ETS or DCB Updated after a successful
>  suspend, which Arkadiusz also asked about, is fixed in patch 2.
>
>Changes in v2:
>- Move the failure handling into i40e_suspend_port_tx(), as Jedrzej
>  Jagielski suggested. The caller only saves and passes the old flag.
>- Restore the state before the reset request to avoid a rebuild race.
>
>v2:
>https://lore.kernel.org/all/CANY+HFeOn9f3ihaC2PZJX8ycvBWOSU17ENH77=3DfM2Dq=
Nv
>p+0pA@mail.gmail.com/
>v1: https://lore.kernel.org/all/20261221030835.2626358-2-
>jameswidner2@gmail.com/
>
> drivers/net/ethernet/intel/i40e/i40e_main.c | 17 ++++++++++-------
> 1 file changed, 10 insertions(+), 7 deletions(-)
>
>diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c
>b/drivers/net/ethernet/intel/i40e/i40e_main.c
>index abbc71e81..937d95360 100644
>--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
>+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
>@@ -7013,18 +7013,21 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct
>i40e_dcbx_config *new_cfg)
> 	 * and suspend port tx
> 	 */
> 	if (need_reconfig) {
>-		/* Enable DCB tagging only when more than one TC */
>-		if (new_numtc > 1)
>-			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
>-		else
>-			clear_bit(I40E_FLAG_DCB_ENA, pf->flags);
>-
> 		set_bit(__I40E_PORT_SUSPENDED, pf->state);
> 		/* Reconfiguration needed quiesce all VSIs */
> 		i40e_pf_quiesce_all_vsi(pf);
> 		ret =3D i40e_suspend_port_tx(pf);
>-		if (ret)
>+		if (ret) {
>+			/* The scheduled PF reset recovers the port */
>+			clear_bit(__I40E_PORT_SUSPENDED, pf->state);

Nit: the line below the comment is there because the reset does *not*
clear this bit, so the comment reads a bit backwards. Maybe say that
rebuild does not clear it, or drop the comment.

With that:
Reviewed-by: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>

Thanks,
Arkadiusz

> 			goto err;
>+		}
>+
>+		/* Enable DCB tagging only when more than one TC */
>+		if (new_numtc > 1)
>+			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
>+		else
>+			clear_bit(I40E_FLAG_DCB_ENA, pf->flags);
> 	}
>
> 	/* Configure Port ETS Tx Scheduler */
>--
>2.43.0

