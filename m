Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150694;
	b=bKkK61UfYF0WX+MbakGPVV9cPsn6B75TphCj0wfhKpDI6KAF75yljp7UoZfcQ15jQ+qg
	 mW6tZwkmbYJk7zJSruN2cIkNRM2k5eG/M+/uB2CmjFxTBeLKtbVajBtw3ZM8HtvHZz7tK
	 OlOaT89Yl9btwFf6evkyS74u3CQUuAmyUfNr4zpGgSpdyduw6nT3Wy+V5HOAscsxuSFrL
	 WkKbNzA2jUVdMyTD7aOVCBlq616848GSKD4Vb5vCR9qg8XSsk5akrmfUxgS7iWelJLCIQ
	 cjdsNLuwALToTLCTaFvM4PPIm7aldeIvZV9wteBvgR4i7iw6TBM76JX1kRx5O0ZOshA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150694;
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
	bh=yWgBJP9/WdN1fa1zs8QYxpVZzsZo6FWzd6eRGxhsSX8=;
	b=nod25auDNbMYf7CcNxWKKXoSZYNPokDXb35DB/V73TZki8tfHwe1ogHEj/fYB8YIwRhY
	 yHTuC5xW2belLfglsgqSfVZ6Hi9VlDOwGr1hhg2lBBpA72v/5BKkPAjVWWf609J15QV69
	 eH+9L9pYTd1FUl1euZAtT5ks7Rp153G9oUY8Xl5HI09nEbAib3bS0W6HAqjfUXKow2pLp
	 SGi/NGDTtQ2HBimZMzuFwlScpjw1WobeeAEavTWdFjCMZNn+iQmUrcYCvlG4SlD8obMNk
	 VFE1T4xgG07yWUZsRLsP7PERgjPRM2VnictyC4bjgdWild7lZ7I9fRBz2xkX6o4GHhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=S+cbThSR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.30
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010030.outbound.protection.outlook.com [40.93.198.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A652606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 08:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A652606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=S+cbThSR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kr8TvFVpPeT+fNzhrq5t+eGm+2ZDqfYe6uipombv6igd+h+pvYL8Bv1DTcRRy5qK4bKyyJMt+NtzhK6Du29qi0GfCB7xHuD4jzFvozLfCHe0CejGyOHW/o883IRTF9U6NjJuf9Aiicnb1RwmICyo1JUtj4Vmhh/Wa7fMDAK2fYEKfIoWUvIAbWgcczL8y0Mb9iBRt4/xIYHB65pfnXWfabCZZmTwHpmxwOupqdu/AR6BEZpO0+JjqtBfLQeU5xJ/2NnCFb5XbQMfHSQ2Qbuz7Dhr9kgd2G1Ktw2KvYD50xXYw+ZX5EwpmE4sh/fx8AvvR+HzCpuX6RF1qJc9NQ88Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yWgBJP9/WdN1fa1zs8QYxpVZzsZo6FWzd6eRGxhsSX8=;
 b=TqUDDoFRKQpHV90Xij+zF1/7xaal4DXhsTyiZhaVxxcX6f3M9SZmUSpbXtktvkEOvFr+XpTRO59aryToE9zgdUwxm7ZDZjZ3Q/NOfcUoxJUQXrddkk+ueftcUXIqCAgg5As22Zy95qlkTmLHsZCKm7C7+uPeOYGX6jQe5030Z3MqYFUXvyGht89afHhGwIKxEMVOaQm8mgYBMy5ICR+sXtJVyo76inv9pAIsEQytOC7C3+CA2JsWbXvjc11piadtFpXECac5l7vOgd4l2dLvYUYxZsUBLRRO9ohvCFGJ9ORcnLPMkTPgFcx9hApb0pSFV2CAdqUVvXT+xNhhYa47kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yWgBJP9/WdN1fa1zs8QYxpVZzsZo6FWzd6eRGxhsSX8=;
 b=S+cbThSREstvPqLMzj+xj6sGmmfz2Goz9xbm5tmV86PhjLw986E3OYXGV892lLlRFWYApvSAy5hqV5UVrGH/YPV/Qh8Qoeebg7QuF49WxoYrKTj5Yp/mSIHOJm9THiNdflQeNEiXEAv35cmJ5pfpc/ibXJtK+WRh/oqxlNGNXp6pp9PN5ikwSUbDJwJTfzn9TgRGNj06pDPxKFsgq6qiLK6F0CazPxfzx4TkcC3oZxBrZrF80WFLFT2ZQq5vLRAUx/OQLFTw/a07aYAHfiXt6Ki4uZVFVxZO6+nxVM0lMYhE2Lhol7aZFYA3d4iqB595tBi/9EQFcYI2g6BIqqpWKQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by MN0PR12MB6366.namprd12.prod.outlook.com (2603:10b6:208:3c1::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 08:31:29 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 08:31:29 +0000
Date: Sun, 13 Dec 2026 10:31:20 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Ren Wei <weir@nebusec.ai>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, dsahern@kernel.org, u9012063@gmail.com,
	mvohra@vmware.com, matthias.may@westermo.com, vega@nebusec.ai,
	sashiko-bot@kernel.org, rakukuip@gmail.com
Subject: Re: [PATCH net v2] net: erspan: avoid out-of-bounds reads on short
 non-IP frames
Message-ID: <20261213083120.GA445774@shredder>
References: <20261207022418.3759355-1-weir@nebusec.ai>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207022418.3759355-1-weir@nebusec.ai>
X-ClientProxiedBy: TLZP290CA0002.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:9::8)
 To LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|MN0PR12MB6366:EE_
X-MS-Office365-Filtering-Correlation-Id: b46ce1bb-a020-4fb1-09bb-08df58f37c15
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|11063799006|261022075727099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|22082099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jQsD9TDmpyCvzZKgiQAc3H6Cl60Ifhbl8JYau+cIOCkAcVCY3eBaenVU9rf+sXpvWcLReK/tZeZVKl6nlD+/T6uIrvVUqURpZIunX2DgvStDuL8WDJV1wHSRzO9CgY+ofxrasNTSxYcbOcsVLGI2Uh4eTw1QNyrrSbAPHGapqPrdOMO/C2IGrayNPYkmtItir66xv9Rb4bsJnDCDPsJRn1nQ2PWZrQHfnejVgZcqGIhLCquRT7mPiNxkn+m4lUgLt9dEQCTfZHiH3q9PyEDk5exRBGr00LQ8gQx44yu2c3p8g+j0o1+7wklZH2tir6iHNsH60QTxx7wstgDhtkn/e111Szy2y2f/X6RyOsYLy11lZyVjd+CH3+Ka5ujYXUywQg7onuuw7UsnV1OY2nC44RcxslthiAPEj2LBXH9wStDVbPyQgb5IJaMV5KrLYymN+NVUNG6IY1oe71wHczKjEeojCXwu3eERYPQmTWdhhFcIBfkEKsJ/uHW7ILx9wG1GnjQSTDptxfhw2kJil1erYKRNPNeb/Sb6K9sPTCplSoTRD3akfeRB0U6eSsX5zcUhHk19C2MPrmI/F3anb/VvdyLfLMOmAb20OAFR7RD0/qL8YvjLetcVdVPkJN1TfTVDiieFEpthkQhDsKNpY5njDDAmjcjAPAqgD8BWjiNmkkU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(11063799006)(261022075727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oDyya+mUM/5nS4pi7Lg5gEm2d59kcPSddy9TRqe1HzDlC0kTuyk/dCoHUt7I?=
 =?us-ascii?Q?j/Ghp+QNP7dGYlK6ihYW+amcJtuydwul9b1qOY9ZPnVAJe78nVa42y8Lx8pO?=
 =?us-ascii?Q?6W8YIA1jfS/OtpBQ4QOYCCdxHAKJuuBQbVuUiQJXzbz3w/n1I+wxHf2x+a5O?=
 =?us-ascii?Q?OMH96N5CGr5rg4P1ponTMPs+CBdokLuqcY+ZM8uxYvnoGIRwFP18e/zFX0lH?=
 =?us-ascii?Q?o9F21Ml72uHbG5hizLnmOGOaOarKeW/xT741okwTnx2/eDIGOcCtJeN9sSFp?=
 =?us-ascii?Q?jT+ziK+wzRUjE/BAFZuK+jR+abux9dalUMbHw2eEhAh5OwTOsSRYx59mX/dY?=
 =?us-ascii?Q?4zUbITUyk6DWP1IJrOXRppSyHVkJUn6AvpZ6vCCIOmWxgHpi0YQvKwZkG2Yg?=
 =?us-ascii?Q?NUkW/4ryELQ5tmPwf0o4V34kS1PaPTXa2Ihxj5rv4+SpF+Yz1oTY8RgBXuT/?=
 =?us-ascii?Q?KYQPlWEUNz0JqnVGDPl5I7ZOSHi1A6mK5c2vmWRMi9jJo50lDeBiZS2WnLa1?=
 =?us-ascii?Q?2xZXwHF5sCVg6h3ne1/Ci0fS+amDt9/e58xYOKG/wXFb8SkJseYLmjrzYi/O?=
 =?us-ascii?Q?GeQXbgCvDK99wPiv2Vqt5b5XN81KIB207lSsijGq4MlSn5zAxT9lRF5ijIz0?=
 =?us-ascii?Q?9lQblXSgxhSbUlnaM2IqFtr8qD+riFOd+Zw0SX/TTx02yzTpc/BzzaBGlNde?=
 =?us-ascii?Q?ISdwlSDWY1phHvgDbm1zXwU3JkMYXBoYZ8L92H+B7QFtTDYUjNibnRwf438N?=
 =?us-ascii?Q?hVFN+Z8K4InWl42akKR3cltW7Bkg3MclY4D7Fktc1ulfK8oCXqRmooa8zdBz?=
 =?us-ascii?Q?tnlziK2P1GCwfvAPrn0kuLU5iYBhTHoYQfZn2hsMXOqtjTV3vFC4camLqbTn?=
 =?us-ascii?Q?9gsE82qps4OQFFH4IDK6rCorX9YBQZkmHRwin0CpP0/pmc+hVa7fy4VubJSS?=
 =?us-ascii?Q?fnPSm2xhZ7eExdGDRuLfqUE+DqllbndeRwE51xkJjhyETyyw52ZIRjbfSMy7?=
 =?us-ascii?Q?djJqarZ7xDWF626AoLeWBVi9QyZtjt4k1MVh7muLnE1TbDKCrG9E5OKF9U13?=
 =?us-ascii?Q?hhaJAJy74g4cVH574LHKieAuT4M0kswb1SeZcD1Wqwasv2+zxYSGIhwhqazr?=
 =?us-ascii?Q?h5zpPPjeZlogHjEkLHM/g8GQqQIZlY/UD/VdGsPtXvkzw/ylYDxc4fnqUvRN?=
 =?us-ascii?Q?ptB7C2oTRRsA6rhSrxGO1xoPNDh1lUiQKW7eQpYay+W0hQcdj981LkDJg6yD?=
 =?us-ascii?Q?xsyPctpi6eDCYWb6wDxicZ288n2ZLUHMMFxHJmmtkKkkT1gCjC2D6aIRN8An?=
 =?us-ascii?Q?9igy9WL1dF/DX4g+rMOea9fb7TE95EcUytGE6ZBIbiyy1deLJF8YNuf4MUwU?=
 =?us-ascii?Q?cOqSa4z/GCKR1lu8pm8fdXnDRRPJYKuKkUc3YYkCb5nR4Ow+sXm3SPz/IQWr?=
 =?us-ascii?Q?mR99WlHj7MHHdQM+UxBQGrQgHg9JQRfw2N1JUVwEysyhUkYl/FI63kuCIlYa?=
 =?us-ascii?Q?xcCavSF4GtQcCHji6/09TDuY4b6U+vRwIUQlaAUkMW4i1fqe+Iijy0b8u3wW?=
 =?us-ascii?Q?rpNWI0Ua8rUQPWj6rMZsznPHeqGKT01MgQ2wsZFr3fYjy3HseCdKlCeQDKpT?=
 =?us-ascii?Q?bukblWTvBLKFQjJtmmVpYleqD58Zp0Z4PRzV/h5W1jZO/zke98yocuu39CNr?=
 =?us-ascii?Q?Vw/o36VlZuG09xTeCMrfHpOuqNSQaNZeZNvucEc0GdZDsZiV?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b46ce1bb-a020-4fb1-09bb-08df58f37c15
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 08:31:29.6192
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BWSdOsMlse0KjLflV/JaM59C/LKEtHfCLLywT0Ew7P0E+o8cuxsYuonUpbnrMNytAa3Fo5nI6rGlvSvCroWGsA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6366

On Mon, Dec 07, 2026 at 10:24:18AM +0800, Ren Wei wrote:
> From: Luxiao Xu <rakukuip@gmail.com>
[...]
>  include/net/erspan.h     |  86 +++++++++++++++++---------
>  include/net/ip_tunnels.h |  88 +++++++++++++++++++++++---
>  net/ipv4/ip_gre.c        |  33 +++++-----
>  net/ipv4/ip_tunnel.c     | 129 +++++++++++++++++++++++++++++++--------
>  net/ipv6/ip6_gre.c       |  20 +++---
>  net/ipv6/ip6_tunnel.c    |  42 +++++++++----
>  6 files changed, 295 insertions(+), 103 deletions(-)

I don't think a human was involved in the creation of this mega patch
and I'm not going to be the first one to read it. This is not reviewable
and frankly unacceptable. The erspan.h part duplicates patches 1-2 of
Anton's v9.

If you want to help, then please review and test Anton's series instead.

pw-bot: reject
