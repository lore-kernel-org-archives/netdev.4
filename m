Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796133365;
	b=Pf5OymN0mEGzOBWu3xSgwxEAR4rsntLQHwwR7Qw+w5ayNU4GGOulPtnXDs7j4ShOdK3A
	 NSgw5VMg2ZVwGoC/qKxZCWAZyKJ5/Mhy4MPqfPOXYnYdGAXLeoxb5c44E2LLtJiqXev/s
	 vS+LLDnJKm2ll4I0AKbB4UXUxZo7KCTbKQVmPB5oYsYWZqEoRFacAVAlb5RotJwRow0Xd
	 4w95mFSI+8ehNw88/09MB7Mmi/AcH3C65Gapc9kL0B+TGFmxDl950fM0lP2QzdyCkY6u7
	 9MyaHuIgPRFmv3+qPwMi4jtqoNbfcGy4ElzTSwbrBsh3J9/f8PVsKm/2SY/yEdGqM8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133365;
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
	bh=L3r6B2xF8QSJAJzs0dF3IEhDTmFBur3DDoFl5kKwXWo=;
	b=N/6IPLD1XWxXd9phBqHpxfoHzw2QJnLTb/VydrN6wfs6U4RmFOD59M1m3nLOKj2PH+Zk
	 fwKyFfhfaQak035cHIqoEzMLsLPMMVNWqdQ52m4ldZ424JUOgGHPLKGzZw1jt5Zilh/1D
	 ucTT2W2IwPv795xwqQ/pKH6yH1gDis0FzK/mvJDGviKtu4T0d0T87/J/Qz+gK0HYY1FNY
	 zuphb5P2AcDutsOu/99WpujOBhaRyssyXbUeOI0rx2YnfSC/NsoR7eMCDkOzqvAWWSgP2
	 4DZMOkiGBItaUOqac4e23M4gW4f/HLf/x8p6F6/bUK2i00qgiujBCCFXd6DXWKQ198w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HevzaJRy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.38
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010038.outbound.protection.outlook.com [52.101.46.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 697EB606A327
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 13:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 697EB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HevzaJRy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oDgecyqDhAF2JmFwr51yKGUlxDCSJ0Wh9e6jcz1c8787CIEI4+6LyJSGiKWYNambHP39mF5uG7UHHclcWiK2qbEBhodX4UTZKEbwDBH/ReojM9+xkG/S/TDwILaw4EN/cRjq6Nt7yeQ3Xjty+Oj6rQ5lbvVrv8P/pHA1/5HeVjQ57v9EoaWXjm0GvQ8u2O6+jtSBmsL2UB3bWRlunQS/Mcd0dZRGBrjDn3ChNWv+lDHpj/vsawKMNUzYuMeu0lZwmDHtscTto7A9xI1gWQjx0KMyt9iHFabPEJFp3E8UdCQDE7tkhGGN0TGpgfbuxFEvqtODRBWKwUURMTgKf+f/lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L3r6B2xF8QSJAJzs0dF3IEhDTmFBur3DDoFl5kKwXWo=;
 b=i1y9d7MfzdbVUS0Hpv/5+VOqU3zkFI1wBvqCw6aZ1nm/mSdkFH+D42ciYznn7mynXlGxvA+5U6cvjV14j0MFkxiOPMWmfrqm42aOy4AcTTfTNoICtXxjrLg1rQNhrAhUzlf8dqh688mIYBFb3pldwmUnJZGJrW0+roxTfiCngWUPkGN3O9NTkFfXcygYXZ7c7AWScQbZL3IMw0fmEx+DzvF8XKwcVYJERQUuuxcxfta9FIeiIZypKmIqkd84OE+5s9kiXUUJHvqsPr8XUxAvkjekMPq9zSqkktAw1a1cp8ZIPfqcSZVVq9g/x4rQ1qMHghKfyqY2mcSPWjkCGdgpxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L3r6B2xF8QSJAJzs0dF3IEhDTmFBur3DDoFl5kKwXWo=;
 b=HevzaJRyOodUh0HMm8lQYZiZmbnwbZmjlrvLBea63+UHlmQaVDR6IkFo2AEwOzADa8EFwQckZM1VQ5+pspU5YIIq+scSWPxe3620hlhqGtf4VVA4G+Di8BqAiF3UQ83wuHmTYbKDas3dJujrHJip7DqdO6xaA/7EUI3vGWmzPhdo0nrHwXLxo8N5WvAOVrOJiDhxCjmgv2H11/qwvnwj2NSmuo3zRmHJDoc73P1tk+LrAfVWjqx+DjlOIx1Acxz9JNK89CYJTOyBx6EtBQSF98m96TW/RlmFAwOAJJFRuG+9A2oTBDZGJGMBAiU2Vtso+zeBy3w6XiGgsBs7jWElPA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by PH7PR12MB9203.namprd12.prod.outlook.com (2603:10b6:510:2f2::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:55:58 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 13:55:56 +0000
Date: Tue, 1 Dec 2026 15:55:46 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	David Ahern <dsahern@kernel.org>, Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Dmitry Kozlov <xeb@mail.ru>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2 0/3] gre: fix the headers that ipgre_header() and
 ip6gre_header() build
Message-ID: <20261201135546.GA2114248@shredder>
References: <cover.1795755931.git.kyuwoncho18@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1795755931.git.kyuwoncho18@gmail.com>
X-ClientProxiedBy: TLZP290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::17) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|PH7PR12MB9203:EE_
X-MS-Office365-Filtering-Correlation-Id: 119b9bf1-9738-48b3-f299-08df4fb2d21c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|18002099003|22082099003|56012099006|10067099003|11063799006|260925022911599003|260925021911599003|260925021311599003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	F6rkHbrm9ystSdyZ0tLKfxAmQ8afsmuNCwBPILijkP+fF+UmA9LKg5woCPhTBoKPcUsnhqZqGFFBhwz7L8i7HPuLTAQNY5b9jhdD3Yi+n9tzU9MAF2P3NZIcXw6JJ9mZbNDpL55Vwu1Qkw4Bf4F1hqGlvenRLpsZ6phcE8CcTWTL50v6J7AFbBvE5VoCxTgRn6qpD8+0INpCvOCft4zWBUZvmghE5hlz1W3aDp2OVLUKvpJpx+cQ7qcpaJyQNBTx9nuQYRoN2hqkwAOnw4OspxlYpcbBxSus4i5sc55nfcqcWoGUisf5ETIxECX56iHT9X4mPyPHMlWcpighVTJTyJBLmKukZOhbraRUygkZ5sdIujygFDhazb06zDNfRTzuJZtjtPSkr13gRMMsFhkOHWZ1tO3K7TalfcE/9kjpVx5afYcNmk88ivJp5jYc1J/WJWSW7XcDbGG+ktADVeaF/BXXNiWsBYSe1WrryLpgLttGdXI0KgktkqSiDyaWaMVm1HFV9HIzp2OrbohRi++L4Jrx0p0caLAA7WuLjpVYcMn7XctvRo3vh+SqD6H+UvYXzkdAMmGpjNRLfRZKQIZYKzhdck0bjG45zIFWSHipnC1Q5+P7B+xZP7iu5AkIwoNpQMUvjDhyY7xWo+hphlXnD6Q6WrMmtAFDpHmFfTSgDKY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(18002099003)(22082099003)(56012099006)(10067099003)(11063799006)(260925022911599003)(260925021911599003)(260925021311599003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?iz/xFVZK3YRBUBHKe/nBdKfkBfTTwOOdeyEDdSe6m2F9oIZRJzBWWoD8pZmS?=
 =?us-ascii?Q?zS0uzrgFvkai0d1EJL5UBceD7lozLOqNTukqGKAvfVvVnacQ6jf+WnxUibiM?=
 =?us-ascii?Q?bGOtCLfRRjw+JP0tALYI3nfKOJyPnogFpgTmxAiU5ra5IlLdeRMfhaRwmk0i?=
 =?us-ascii?Q?5bQ0DPRGzkCnM5ood9tJsbiLoi7Xiy5psan7+bMzhnWt3SLWW+xLuSFoALt0?=
 =?us-ascii?Q?K/OmI/K69Jra5YH/I0BOZArpkEW/XyCwqTq2C6dJUpvARaqvEq7D1plJCajc?=
 =?us-ascii?Q?SlBrKrOz+PSuaMvSl2j+LPSUcZnIubCoqcVylu9aBN5/SgQ0PmYqG/Pz57+6?=
 =?us-ascii?Q?qHvh2OQo/XL+4qpo8EDLa9xw9lKDLkW9ppzLpIcQIdLTVagJWBr8VJt9QFDI?=
 =?us-ascii?Q?EfxpO9gabA9ZFcCuRl4kO2OJYS6CQViqL4dts4DxtcX1dqmPyroWwtbF3ZAv?=
 =?us-ascii?Q?1fCjPDnwSaVwpYeUWhmhebvf8RYGV3fBv6D5tM9vdEa5ARsZqKy1N2JlGCB6?=
 =?us-ascii?Q?9doGy4KCFckOz+jttksOFxP2dUMNlt8gzv/aFSY3+OQsJbv2JP+AotIjxE4G?=
 =?us-ascii?Q?Bg+l3bp7phZ0rucBGVJyCZ5ZVdEnLTAiOVifSIcKaxUDVoyxEMoy/I9lughs?=
 =?us-ascii?Q?tLp9xMeYTfzxj8dpxWraCv0pwuztrWCcBciTwBluM9BwYz3XwSB4QXEyJmxO?=
 =?us-ascii?Q?1YFPmapzLb7x0B/xG/2LRMcum+yDXNzY5QOulwV/L/L3g20L9fbhdofigfp6?=
 =?us-ascii?Q?4Z+NOk5TE1zHoiaa3Xz3esA9TugBT4XV8KH2boqtGPoo6XXaoXxdzocsteEl?=
 =?us-ascii?Q?QYVxCku812ysbdMxRUrLlH+3bEy/lmWQAaPSLxnHBWxcxe+FktobyB0P+fXs?=
 =?us-ascii?Q?Gtl8XcE4oYmOeJXg7RZQm9xoCISAyDT6Fb50zU/4ki7Mr5E2wdEhFO4I1jTH?=
 =?us-ascii?Q?4/QP+mODY8JVh+l7uTl7y8lhvkRB4Fi6ucFE3EcQ4OFsEgHl2yTpaiX5rhqQ?=
 =?us-ascii?Q?LkaP0pSfKWwm3GQL4pEGwsWKP42M+6ZOBMTfK85k5GeZ9vjv2YZx33fFi83V?=
 =?us-ascii?Q?4JOhm0GWhcWQ4DgDEHu2mWk5UYqwZrEDcgYC09iCYwqt1m12gYHQfDQ3d9o5?=
 =?us-ascii?Q?0FMOsTjyAixOOzLaNKu3pGd1q7LgPmKXFdGfEpMWnSIiF6jVfNiJy2GWdUNT?=
 =?us-ascii?Q?ufg9MAws0GcvqcI3sVJtzoyjZLIeIAxuk40z6yYws2/4zJ94J6/UjUTsUoS0?=
 =?us-ascii?Q?hpm0xq06UQa3lUHNU0LLrAXShpMOdY6mErP6EdIXLL2BTEPLwEIjQwOhPz37?=
 =?us-ascii?Q?xlpMri/7kteHQH7UemtDhU0bLZE0ODXr0bi6SpNml3jqQmxSAeWXySl/eP7Z?=
 =?us-ascii?Q?nP8pFDxzR/Qx1dmjz33qM+jas+UbjQ2PQ9SHMC/fDILSf7t016LVMbkVHU+h?=
 =?us-ascii?Q?pN9YfbGs3kEb1r1PmoWZ41iXlw4jYQjTq0S7I6aK8kKJHqfbxzGaCzS0EOfu?=
 =?us-ascii?Q?bixJIc4TQfb2YX6XQLiGEvd5zv4KaF/a9gSXLiYPfiks6of82PSbBRD2mviI?=
 =?us-ascii?Q?J2ga3I5mXFQsLm3/UzAojfjLkSjwqxcVYJNBj2mBKy/l+LhFI5HQSXdSLBxe?=
 =?us-ascii?Q?hgUwQLiR4z9cc6Y8btIW1XI9OLOqXlOp/BABMqQYHhIA/RzHGSUi5SQYrsi0?=
 =?us-ascii?Q?5CnWAwa+241AzXhDy6nnPmEZvxD3e8shmeYcZNSVSWijcCXy?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 119b9bf1-9738-48b3-f299-08df4fb2d21c
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:55:55.9560
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LEFRQZT22LPS1P1g/yh6NDVtcsQCPOQ6PTx2FUbLvzRtcAq6+hr/gTwqeGVLPa/g7iEAgtha7uBBvRyyRRIb6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9203

On Mon, Nov 30, 2026 at 02:56:14PM +0900, Kyuwon Cho wrote:
> ipgre_header() and ip6gre_header() build the outer IP header and the
> GRE header for AF_PACKET SOCK_DGRAM sends on a GRE device with
> header_ops (remote any). Neither clears the optional GRE fields, so a
> packet socket bound to the device reads the key and the sequence number
> from uninitialized memory (patches 1 and 2, from Ido's review of v1).
> ip6gre_header() also returns 40 bytes too little, so the payload lands
> on the outer IPv6 header (patch 3, which is v1).

Went over the AI feedback. None of it seems interesting enough to
justify a v3:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1795755931.git.kyuwoncho18%40gmail.com

Note that patches should no longer carry an Assisted-by tag. See commit
1e035297ffda ("docs: remove Assisted-by references").

For the series:

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
