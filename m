Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798137496;
	b=iHWEfRg074FQcNKvfweryPymf2BAsadjaBsPnoagqEWC5Qtqeq6I87hQygLM/+YzlCZr
	 iDJl9UTIcpGcSM/C+7pQIkW5b0lteXVTXkuRV+kxaWNqFv1ZhQGLS4Y5tpN7mYrZdq393
	 gmFiAbW3bCEmP99LcIkz5kbHQgvxuNM35e3cNy8WS3Qz7/atjiNy/Leics56h6OH6e18W
	 yrdasMFfay6P1jwKdZCAjm2V5KrLSOfJ7vWD5Bh/9Wfmrqhdf06+bLRb/UJ8xPy0GSDWp
	 tybPH3TCE7UR9G5rO4EI5qi+q1jkPDkkAf7n2ikVjif/uszckiwN8ZslJ+6lzNYgXag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137496;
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
	bh=cmQ3rnyXXZfYb2lIZCF+mo+gDOoe+n84HPOXS3r6dxs=;
	b=CzMbP2tH7hEdr3T65lHLlLv3cOYjgH611ORBic4L0nzcjwf2ifqNWBKPK+A0bd9yLdhk
	 ezLQ5yVZdERye5+rDDU3z31+LLBWolYxCz8sflfUFj7aq6jjZ7s4Z9zOvTuKPDVttdaDF
	 aVEZ3xbrQ502J2Q7VKwQ2g09FRzki3gS37ibykK28GEhWCbJ1z69iEQkwhDx0L3hGKrHa
	 0byXALUzA1TlYVy0YbW4cq+PrGTpFNhGaBkX0fHTYPkNVo7Kl8z/FAomV9y7KYI3JxdHv
	 99kFJF3bVdBfNc7mFifG4RWDqT+jRIGPUaF+htkpUGQcp+kwjU+LT0s+Ic6Htol3GRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BeHyoqEt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.1
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011001.outbound.protection.outlook.com [52.101.52.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D41606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 18:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BeHyoqEt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vAyT9VYENGyvhsVTBHpCyEIDJfwWk6YL3OaanGZtAaT6Z/qqL7vVTndMrqaJJZf0ojBe2r1ISCVt0RKn8KGQUyXmXwlgdV6nCx7TwHGV/eL1mT1YUcBoUsL2yrD5RSqkFwav+G27KbDvJZNKF+BPNu+gOk+BsuVFXpXsWmHpBGBM/3O0z8P1fxpP3MdngWNRSKRmuG9l3bsYc+SlsjxrPB6UXXi1M7ZqKRmIBcTAluo5HtyjRV7g/JQVyDbwYNQ6D93A32XXKwbaYH5v9rdC631ffopEdnWZePVxugnLM819JbXA8lio0T/oP+WtEL37dTdpYXhHUcsn3aeWA7D5jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cmQ3rnyXXZfYb2lIZCF+mo+gDOoe+n84HPOXS3r6dxs=;
 b=lEaz5+vADVfV43qzsz/zIiPOR0NSdLAVOPtlOGgCeZ3AYRHNKvNnY8+eLv0npJnIlsY9ftMLOIx2FupN45BH87wij2d4ng0kj9Gu+hsJnKmyXPhGl8dSrAVeQvUpMcyHeBvjX1/R4jwOE+ejYmTgiAeD63QqSDFs8BREMqzzIShW43ZRSli7oq2BHO5kRUX5Rw2Hrk6Q41bTCZBkFghEsy1a6OkBMZRPrEuQEy4KKbeD9KTP/yoj/nGb7DupejOoYb5R4IYxKtODjmDiWgJVksJVnngOmGL2wo55IK4TC8gnuUmsIgRFyCuj0BfYN7eNqtQ6w51qa9ZmxPUZY+c9/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cmQ3rnyXXZfYb2lIZCF+mo+gDOoe+n84HPOXS3r6dxs=;
 b=BeHyoqEt7sAV3fVJN1zWeTcqfNU7AR2vbb/fddvONy3qWMHsAR8wm0sffo7CTBGU/EmagZyb7sWQAW162kukKq9gbXvc/hogiMG03BnZyPlw1LyWYsQ2uqDeMva0rVIZkFt6aSMqK95jLyICIePeViaJ+5OnP8pUDP8KeoEwcfWWbf17Q3i5PXSYpyDJ9kEjvpAkaNbR42ekKlb/bfKTy/Dn7SzT08ASEUMg+sNNqDi8OhHN/TNqAy3rMM5LxpJjcigicEkQYN2YURKNT+BtNNdnIb/U+0ejh8x0L6QNmuj7pcCEyVSsfiqVp71X3I45xoUHhXv+MOFj55YLGPXKUg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by PH7PR12MB7282.namprd12.prod.outlook.com (2603:10b6:510:209::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 24 Dec
 2026 18:38:06 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 18:38:06 +0000
Date: Thu, 24 Dec 2026 20:37:58 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
Subject: Re: [PATCH net] ipv4: frags: set the transport header of the
 reassembled skb
Message-ID: <20261224183758.GA2771656@shredder>
References: <20261221110400.168736-1-z2ad0nam@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221110400.168736-1-z2ad0nam@gmail.com>
X-ClientProxiedBy: TL2P290CA0005.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::15) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|PH7PR12MB7282:EE_
X-MS-Office365-Filtering-Correlation-Id: 70497b63-0e67-44cb-2d71-08df61ed0d1f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|3023799007|261021123027099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|261022075727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	J8UOTX5Zmwh+7ZfrjNTdKSf6CrVYZ5z/9KNd/0DL6kwYUXKfsoNSsb0Z8H4BkIAg0sdJXFHBRaKqaShY/K8TXLpu3xcrU3fceCu4IYyc7gIXNUlhrgFdgOCPPBtl/9IkkncSebQcJFFqN1tp4JQ6sgemjdf4iyKAqyNddeT8X0Q4v382tPPDYDL9zAs1hHhA973W/0X9LfOZ7Z5YNtueLPB4AKEvUJQ+RdDWg3crjyl/vyEQ012cfzP+/Y6T4otysAcwza5eNwtH49RsXHZGK9opyY39g7caPZemvjQql+2PZNQt/l+QHfPPyy1Kj8Sj/AjKEue6aSOLJ5FCm/l713W6iOhDQwQcpFb1UEVz1skGlQ6tD98ZsfqeDgcwdmXiY8vIQ6k3ohLExIFfOxSUY5DPxCqxQ2BIkswcEHhxtydvMzXi2ihiraG7PPAiYW2V481UDelScmHaH44A+vYNC6K1UhYsNkZYNFe2aJOugOR+tkFPTZ/OIUXIprXJ7/q/++wEUmWXzxa644QTxzsypHyr0LF6lZz1iJJOJHnUDgd69KSu6cYFrapoCaEA7zEWqKwKCLz4fsfoYcdyEpTTXYEWkilepKFymAA4+rZIgbcS9cPzpMHrDljAB3AUZHWeJy4pLIShFu6tKBjNHMlOjATipeG+wrlZupuZ/VLq0i0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(3023799007)(261021123027099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022075727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fcjTzUD8iMA7VB/mJM7fIXuif3p48vU+CQXkw980n8X0DK3V7EtbHCVUk0pd?=
 =?us-ascii?Q?QPovRc8KURlRN5yotiVC5hY0cuyBTtxnF644ZazJgZ4pWBL8kdSzPKWTFkqJ?=
 =?us-ascii?Q?Jfd/vck+sOMaWd5jBWRqgy5gP4H/EiuapnUx+F9zqfukYmfJZ+XoCTa0Yq+w?=
 =?us-ascii?Q?si6y3H71tFFGwiVfYIpRpxCOtpYU4G0khcMqjQsda+4vCMUOinc92VUujYFG?=
 =?us-ascii?Q?jAmvDkCgrQ8+RXDIrlhOLaS+H/neRvJt5COCn6MiVUjljWj08zza8h+jOFEl?=
 =?us-ascii?Q?/KgPPK8kH6X7m4ppxKezKbskUmz746jDwxShmvoh1WKwO2NjkaZ0uk2nj0uZ?=
 =?us-ascii?Q?ZB/j0TBQ8Xach7qA5OI0O3oOf+mRIrXSGM6jULEKsxwNK06B6q8Qu0nuPGH5?=
 =?us-ascii?Q?LEzUtf4lM2l8q5tXpfD2ntOXN3AQoklT9fE3qs5gsbtQvk+9vcf5q+HQDtfh?=
 =?us-ascii?Q?mPxrWRZkw9+BnCLQ1D6O+rYhmuNM0bGl+fvu9w3GdO0V9DnTdJ2HbKt4pv2G?=
 =?us-ascii?Q?xmjcHDg993VJXF2A8vXxgasBcwHL4Sly8azQPPPCZDPMA2CYsGZmI+5sYf3T?=
 =?us-ascii?Q?nEmFnKmZtLlsYuSXUsWwEhlmpDWlFC0IR9c1i7gvVfNLsy7ElFQGmNYl95ZW?=
 =?us-ascii?Q?YsNYpjpCsg9/0KGpZRX1odi2zc+VVtZfaK9UGQKusE9KQloJceaIkVdpXMei?=
 =?us-ascii?Q?exNG04AX+RJY4kjD1piGBulBsY+YAe8QK1dT6WsPMBIZvFrgPJ99khvRWed2?=
 =?us-ascii?Q?fYtyaD1QVYKx6UATWHqHL/aiexfCNgITjYbrHivstYqD7U9hVWq1AtJcFNpZ?=
 =?us-ascii?Q?Oq1HYwvi724/h3wCcjh6OU07VsJoYq86VVVh0Jp2NUn7DowKAePB38LJL316?=
 =?us-ascii?Q?JzdZn81xICxPLQYtaaiCRyetLEU9cfOs2DacEc504bhxTpKeSBo0F8+orcox?=
 =?us-ascii?Q?R4kXxTFv0+rCSqD9ft5khkELy3m1FNDaWLXA22SwjjaHzbvNF5Ub/cw9gKl5?=
 =?us-ascii?Q?LCEYTc687i029tY5JX0vjCkoA4iQlPlYRgsbtf3EJQxsj9BHmDL89HGgYV1Y?=
 =?us-ascii?Q?9ydvX2034Puto5tUDBxbMxLYi5FTI3pGpL9KvuP02YOCK+LZiNYPVXc4FAJX?=
 =?us-ascii?Q?0Q5spBjBy72wXLgIJ0hDERMOge/4KjNpSqVN7AgVWzoflcHCNQTd35/4j1Hn?=
 =?us-ascii?Q?guaIEm1lcvkMLEL9exqqKxZpcNBeijBIXYe2eXGE5WtVYM57EFi0SquHsIFE?=
 =?us-ascii?Q?h6q8qEWpiLTnt1OCh7AhamOGhoWBCrCJF14dR+nZOk9oVHsQMO3cV+bbE50i?=
 =?us-ascii?Q?2X1hRZq3DgNB/g9M487pMVpX85MV2Jmh6Kct/BYCohePt9AVpPqBZ/a8LVrG?=
 =?us-ascii?Q?IEXCo3V8rTx77wkISSiA6SWGJG59oKN19XEIJDRmzPGnItSVLTYk0sz8okpE?=
 =?us-ascii?Q?KbTg90+RBSFeIExZVs0t1qj+KiO+h37ruyEPnIhcMNIwdfOFExkVynb52QF3?=
 =?us-ascii?Q?8XzwAgBF65tas/oyMlZgjz3TnR4aHowQpq9Ar3mCgyoKvHisujBfeGvLVk9f?=
 =?us-ascii?Q?9PsleIYc/W1chhZPxLpbByh/Gih+IBYszRTC8CWBgHfyT6kjj7fMY61vUWht?=
 =?us-ascii?Q?aYwNfYXOV4GpuPkSyGxDkBmIQekFPCJvjpMh85OuHkUbr7bzDtBIaiyfpeVx?=
 =?us-ascii?Q?xfH8OmTjx3VBLqJByYKE/weuQbRumw1V+sFFOE9baBzjhAc2BLdut0eqZCIw?=
 =?us-ascii?Q?EJpofNEXEg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 70497b63-0e67-44cb-2d71-08df61ed0d1f
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 18:38:06.6746
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9YNw8zuSbIVQjM3ZfMsEPj+mfUTMJwJuIfu5ompTe5/wSrHIcEnlO2ZMLknH9yvqBpUZfwFEqZGbd6B6wXCjAg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7282

On Mon, Dec 21, 2026 at 08:04:00PM +0900, Sanghyun Park wrote:
> ip_frag_reasm() turns the fragment that completes a datagram into the
> head of the queue, but it leaves the transport header as it was on the
> fragment that was queued first. For datagrams reassembled on the input

If you need v2:

s/that was queued first/with offset 0/

> path this is normally fine, because ip_rcv_core() has already set the
> transport header of every fragment before PRE_ROUTING.
> 
> act_ct queues fragments with the same defrag user as the netfilter
> PRE_ROUTING hook (IP_DEFRAG_CONNTRACK_IN + zone), and on a tc egress
> hook those fragments have not been through ip_rcv_core(). Their
> transport header may not follow the IP header, or may not be set at
> all. If the netfilter hook then completes the datagram with a fragment
> received on input, ip_local_deliver_finish() pulls
> skb_network_header_len() bytes computed from that stale value, and the
> transport protocol handler reads its header from outside the packet.
> 
> Set the transport header right after the IP header of the rebuilt
> datagram, as ip_rcv_core() does for packets that are not fragmented.
> 
> I reproduced this on x86_64 in QEMU with KASAN, which reports a bad
> read in udp_rcv(), using a reproducer that I can share privately.
> With this patch the reproducer gives no warning or KASAN report.
> 
> Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
