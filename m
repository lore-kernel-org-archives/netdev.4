Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798300630;
	b=AdevAUwdJLBcVBKkz5HLCZ48pH27hJesV8XbU20b64oPcHdQDh7KvdeRzocZAANocP2H
	 0kpO3tW3DkAk0i0wWqWHUndzwkBUOZ1ixYhvPzyYJYBp/GjxG9WObLqtBODaWwM7hQ/2W
	 CEKCrNGaekRVJI3atIbxVYrSEYumXSv2k60Bp6sFVLDe1TULH7v4RvqMgGLK6gCZxaeid
	 HWOtQU2ogXcoTr70fknV+GizHeZQWFhMXD13oWPxH7U4Kb/9lH4KQr6wuFwTzB2m+//2T
	 P9I4m9aT2J+7F/Gx/sNO8yfwpnOREGxBqUpgQ1H+FjDpUZKYYT6sDlKtRWpT6J8/3uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300630;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=nK8GLuRLvC/GzSD/HnVEcnCpjuc7lV6ragItWNVaKQ0=;
	b=ionCDR8tzWxTDt2MyS4KtQoHSWzKYsYP8bXlB1ZACE0RO83nEOhVcMTN1bB9P11wYLR8
	 KeABeHxY7iFCQ6sCAToYYDa56gWPIJCAxbrVhTUhdI8szxsk38B1Hae+d07G7Il6FCBvJ
	 2eol3tUGZY4cAqMg9ZyWnA+NYF1RlxSOdh61Ps0hxRg4rn2ixozdB09WXn4NzGAYvEEOT
	 sNfEFPCPM78XUiEvXur0VivKaDjNwcFGKPzcJIbsdlHf5e08MAFXkVOAViGBzf7IcGAfj
	 EOoL95qafL/4WJqG2vCCU1A2h07CDI/eoXSDcrj/Mfk4FkbSCnM02jsfkTFRILbgBwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AeQvQPbc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.63
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010063.outbound.protection.outlook.com [52.101.46.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925FE606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 15:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 925FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AeQvQPbc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=StapfZLMzbPURtnumLzoxiOwPN/KBA+6AzICpH3WGt1hc2boJRKfT2zTVJJjksi/VSEA2tAjtM3k5ZgjTRl6Gl+nuAGgBzFlj//oT4EWWB/dJu43sHaaXvL06n/Wfbz4P6nqNtTQC7TPNqGH15U7YlsCHLa08ih3Vi+gG0/j5o8JxR4yjmkvrE4Fy2hCIHxvBQUJt/wDulh/GnrF5GiDqT3U/UqTMGs03+/e9GrR39e7iel47zCnB/lzRN3BJH0iLQOZAQBuaBcXQXXqwj7YZ9u+G7S8q2xuLTVuAP922YraIAGjqZtQH9jCp3d++AmxWEOscTQ6Ma/HVp+QTpF3Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nK8GLuRLvC/GzSD/HnVEcnCpjuc7lV6ragItWNVaKQ0=;
 b=nAGAZ/Gz/h6BJkqiUOgBU3niVE46dh2JPKZ+HNYk9zPUHucHUGTP7hQ+rfSNh/l1icL6+tqO4GnzoMTaPHcS5s5yN/Bo++Z/Q6OSNeitqzhdT+Ju9XzqNHdlz987jXR0OfExC32ne7b6gE0o3+r/jgheoq1DO+eg2p1EidH4VTR7pl25uK0nPLZyCA4aMLKt09SDKqwxOhPjkTtq4PpO1kN2rJpJ8Bp3oc+5vxPTGSiZmvkh6cI6eKrj+TyU03mctzVICrIUQ9G6D0EUxYM2uDZ2rv/k+UNR+mTgBe7u6tfABhAs4zUx1r3VH+YZB4cc7clP9SiwII9KMNvN0bmrcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nK8GLuRLvC/GzSD/HnVEcnCpjuc7lV6ragItWNVaKQ0=;
 b=AeQvQPbc4VNs5rBxcS8UwY8GmDxZgAZX1lJ7a2vzyMOyGmKL65/Azmv/6Il24HYXlzgfs+UGquWjgAFB1iSJybvwKUMQUcBZ8l66IYX1wvznQPnb7pWag4dF9+zLUEsOXeBUbnAJhXERg+lWMg4kt6bBF+g8E6m13jnQpt83UjkC8KOx5MX2Zm2O3uTadkdFaeMFJQeFBqx+YJiRh9T8FhgiQ4jAvQRu2An/xAYI7CilDEC96VpwXUpT6+fxm6WN8CooDsVm3AYdjGJvXhkdsAjUG6QJuTRMTN8QP6TaQziEDwQP4UGipbeuRY8M/g+7IehwiRsmRTLWID2+nghymw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CY8PR12MB7196.namprd12.prod.outlook.com (2603:10b6:930:58::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 26 Dec
 2026 15:57:06 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 15:57:06 +0000
Date: Sat, 26 Dec 2026 17:57:00 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Yue Haibing <yuehaibing@huawei.com>
Cc: dsahern@kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, shuah@kernel.org, tom@herbertland.com,
	netdev@vger.kernel.org, kuniyu@google.com
Subject: Re: [PATCH net v2 0/6] tunnels: apply encap after changelink
 validation
Message-ID: <20261226155700.GC3580215@shredder>
References: <20261222021017.2722096-1-yuehaibing@huawei.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222021017.2722096-1-yuehaibing@huawei.com>
X-ClientProxiedBy: TL0P290CA0002.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::10) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CY8PR12MB7196:EE_
X-MS-Office365-Filtering-Correlation-Id: 00c53b79-e91e-42e8-9d59-08df6368e410
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|23010399003|7416014|366016|1800799024|11063799006|261022075727099003|261022105027099003|3023799007|18002099003|22082099003|56012099006|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zO1aUwoT6E46hb+uFG5Yp7R7x/muRGNeprVE8vLbPiXQpCrHZXehQ4fnJ2jCiCPwm3xXxVASaKG0agFRt3IcQLW67iKbdt9O1f2621tEU7rFqGi85OqsWYfSXC2kd3zhQQoFYeaWJ46U0lu5ALpzp4ba6KxApX5CJLAP2L+dIPzxI0H4+8qqOqBF2/OaGMHZ7UF9UnHOxiJftUXI6rxG2YPCFP9W9xrWkmvGb9uRLgAToMRW3JAI/B1azyKMJR1huYOM0mWvtaFZaKoQ/FK4DxLxFMg1nwO8bGJ0Gbe1glHu9ma81VRlwTygtOJWi5MyV0lKohktzKw6H3nFnU/dhjQ+CmRcJKShM3/XSP/32D8foGtganXG+nDGTMtAZlAINTGdfcAkgPg+xh8VRd8J1Fzee7e8yAR64SYyPIx29Sd94POEJXs/RnB0Fdp+kK/Hxq2FwiJVICBKg5h8bsElnxBsGz72r2C0Ix5NXfWnoBXyzScLcQCz5At4d0YRGkSq+VA7HxgCbREt/y/L0P1vG+jiJapOtrLYQpVVNLzJhzNvQa8EgAGDiNMasILvf5P17sCZ6yJj6B9SPLUDoPRF0Cqh8wigVKYJ3j4T+u88GlLDJ81fkFmNHvu0t4J02ZHPIB/ZrlHi0y36FTfUg2YZW2hu3QtZHE4UH7a0HPpA8no=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(23010399003)(7416014)(366016)(1800799024)(11063799006)(261022075727099003)(261022105027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?q5u9qLcezXYZDS20BZqxxPI+FnEE2XBA27M3sPEuThZSe14XMDFf0WbCAEUY?=
 =?us-ascii?Q?0ZoKbFZOQTOfIYUx1TU85u6ad0ZVLfBqsToZ/5I9Vssb7zelOZcQBmFaGPRm?=
 =?us-ascii?Q?872BQRRSKAguAmwCrCDSzutvEs/vc71KdzwSp21lo3eSQ7f113B/z3iLBxob?=
 =?us-ascii?Q?pN/WZzctwOKuekePGNGj6lfya1GJe3zvWMTI5gHjYga3hO7737q1gqPgZjRH?=
 =?us-ascii?Q?tkXbopfzpTbgygwKfOrqREgy2QTM18lzx2w1pqn+neVFZYCpNlyUl7Diz111?=
 =?us-ascii?Q?kJUd5XAe65Er+c81daSdKWcVCTp42bAt7tGXLB5WqxQ4sqdIosN/1mHUcapQ?=
 =?us-ascii?Q?ZjnZIrWl+x+7vSq5pW00yHt4xGpRczKY0hufVFq69SkOMgaC4nS8bYUGo20P?=
 =?us-ascii?Q?B8vQHaZBJ5p8gBe7TuVb+WiFxowSXzQvlD3VgwFEguhP5q6Z2IpdZospKaB0?=
 =?us-ascii?Q?zU7L9KZkh0+MZzvK4HokrZ8wgMVb/ewJIyrojaSgHEdM2bYU0CB3DemuquMU?=
 =?us-ascii?Q?GaxHjXS2/pEqp9wbxfC9nHPVrcOybNfKXgYgOy068hzwfmIWhCe+poRPFTVh?=
 =?us-ascii?Q?SPZ1LY7xXnIdyTsdGmtxh4I1j2snP1qFasTNCZB3SZH2SdwCAJSVoWNvwZjd?=
 =?us-ascii?Q?qnCqyTa8VgJdaZOjOkCsVYbQLL4MfG2KbQZGfqpLwmnDF66f45v5BLjjxK/6?=
 =?us-ascii?Q?V+lSIq7Vdk6/Dg6IB9FB6qbfKQQDoVp0sWW6foPIKlNR1YyUEqs+4YcaQTrg?=
 =?us-ascii?Q?2onaoHnCPcoJa9kXCQm+3rjByOVBmWwOdlhFsjDFHrwx8HURT79aBZMjQm7w?=
 =?us-ascii?Q?mhLKTpbiD8yAGoEJuKVVJak4qm8+th5//R3NMA6o7CcqQ37gCJRaPbb6zRoX?=
 =?us-ascii?Q?1VWQhIKhD4uWKrWgVfGAw/U8WUQ9RMFw91ARIJrIdlwj+DUFg11HwZIWUfFR?=
 =?us-ascii?Q?LBeZ/3ap4otTeq8kDqr07rKmEW1eE72EeqF8t904ACvZrOdYVd5O8THkN12/?=
 =?us-ascii?Q?WoGUnniZOBH/QwMSqCodTW+a8nffPHfrhf9IDuoAO+pFyqMVXfnyn5W3q5h7?=
 =?us-ascii?Q?OoUCuzh1swnC+ymty9vUrXE4U4InMfU6p3ztisZsN/D19Wg+oY8c5wbZuI3P?=
 =?us-ascii?Q?ExBNt1vYEYPVycvgmC8dQql7K/yvECozDWQEdWvw5qHuueeDy3PP4xqIAmvL?=
 =?us-ascii?Q?THIhYTIchdk5HqulRmbpEwGmve1IkYKlhds5hekL7Q3ZTx8VnYTOAkwYaT98?=
 =?us-ascii?Q?qJNUTR76Z6yX7W7HBTKtC6UwKCU35nlga6zt+Cjr4hH6BVnWrIHGq+9bUXr3?=
 =?us-ascii?Q?L7yB5wXyU/Hg/SfhrDLAo7xp2ERZy1iZUkvh4frlU0szyw8HguguyMQyRr2U?=
 =?us-ascii?Q?P5W7jCebhcBXiFpyJ4ZunzAerwEEP9qmPRnlof4DeEAYEOT/pWMAp7egfY3A?=
 =?us-ascii?Q?yxeIdEQ2KgE7/ga2AgJnbVFe6mfxPQvg8BBGx1X3D1+I7D/tizra5apn+oVb?=
 =?us-ascii?Q?9AIbtdJ+HVGtA62yDnfG+ae4e3iQxf650aTTCpZelR7Plyaifv4kcnHMPT/I?=
 =?us-ascii?Q?bA13VbXF2CZeQ6rXb/f3hK5FrEP0iin51OCIJtClQQmk5uCpEbQQlKhzr9jU?=
 =?us-ascii?Q?/GF4p2x9ZB1jBg7qAzkrX5jmWKttSzNJqMLIsUtaOFgTF5YLrcPJ7yE5DbGc?=
 =?us-ascii?Q?UL5s113s3wsR4dL5UidDRJLvtpP0/t5ov3kTisy8znlXCPPB?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00c53b79-e91e-42e8-9d59-08df6368e410
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 15:57:06.4791
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kOyXHl+2V0q2Xhiro39nYXRoRK3Y5xhadTve/whW0ywcU+HkYgmwFcZCmlcsETRLETamc9gEG6WNsc3lB52o6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7196

On Tue, Dec 22, 2026 at 10:10:11AM +0800, Yue Haibing wrote:

[...]

> The issue was found during code review of the IPv6 encap setup path
> while comparing it with the IPv4 implementation; It is not theoretical:
> on an unpatched kernel a failed changelink returns -EINVAL but
> ip6_tnl_encap_setup() has already cleared the live tunnel's encapsulation,
> and FOU-encapsulated traffic is then 100% dropped in a VM test.  There is
> no WARN, oops or stack trace; the state corruption is silent.  With these
> patches the same request still fails with -EINVAL, but the encapsulation
> is left unchanged.

These are all day-one bugs, not regressions / security issues. Please
send v3 to net-next when it reopens and remove the Fixes tags:

https://netdev.bots.linux.dev/net-next.html

> Tested with the new selftest on a kernel with FOU and the tunnel drivers
> enabled.

There is no need for the selftest. The risk for regressions is low and
these are not scenarios that actual users use. Please drop it from v3.
