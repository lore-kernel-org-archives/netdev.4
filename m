Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798550857;
	b=N39L/F4FfjURFsRckA0z6W8OSdPF1F9ZnAYS+Am/d0Rj2v/hTck8iphTy/FRMd5MVjiQ
	 ErHg/e+rlaL6r/oqfprRersKw05s0rap62diFyz5H3hXwX1MRIj1OSTtVNeScKlO3tXpt
	 vJ5lpFp43Kn6BhsYEej2oF7SnOLEy4F2TyaksN96Du1oisxbjC9ZoMe9v3AyKs+CIMaBP
	 g1We8Im3Xb73IHHdYLzXkTr/lhnktuAQ1YKoJw8wIl6PBbYbW1EyAa4w14Zn/F7o5DKgZ
	 3PDolMhIgIBjPDWAaBhyhAtuUGAxaC3IV/E09ITQegLnyiL0mJhW5Nb9ylNSgJcjs6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550857;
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
	bh=SkfvWyXK/6nHC7mkS23k+OX6QYwIo91sMsdk9qVmPnQ=;
	b=4lfXSJKTiN/OXKp7FzierxpkxvuUhtVkYA7VcWFZ5zKAbuxtXpON1+e7YlZenlOV1aQu
	 pmcSlRC535dxqC5TRsmVQx+dAYHcKdBcqP+j5DDACxhTgu9yVLQhAtCO6sH3xwSLTXhOl
	 Y4LZVUoNR+8dHyRi+334Zm7dRxjI4ZcRnYksxN+JE8KLph+qGCqU6oWaS8CqXgQ8QB5M0
	 XBHdmgPh9kCAn+M2tYGMeb40M5oF6jdsAta/xMtQdfszK8WOFp9BAQw5Ab27zDx0VCVsh
	 uEChfZ7VMibpCJekz8HCaubQtLgFu5lsaj4tW3aD+6nj6O2fnF3q8Fe14qQkEVwv/ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=m178PrV1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.42
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012042.outbound.protection.outlook.com [40.107.200.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AD3606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 13:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58AD3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=m178PrV1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Oxf/xTyCD5XeyNXbHp1V9Du1o1FLXoMmYIG+gc1sg1K1ZYtb91TYb+JkYQdWXGnojlzhNDTqIXk17G3d6aCk9H/WZysUOhMT87e/y8szaoQX4EuBNPgPaWiTXt+N5VHWKfwfgVev16dyHa2bBzQIArMYFkUB/hnbO59tJatkr7juuyWwC1MwhPVyorr7GlRbVNsergx8VpbUPd6GVzmeMB3oEpKjR1H91HMHPXUQAhIAuf+V/fCZq9xK1RDVU+qqcZC1xhjZXWeX/edUNLuS6Bja5BP90TqNSgbbhukzeHomcXgy8aW7asV17UO/li68z213Mq5ZRfjIHaDq4al0wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SkfvWyXK/6nHC7mkS23k+OX6QYwIo91sMsdk9qVmPnQ=;
 b=COVpqjIh1TA/i9GKhH0mF2IKPW+sYl63lvhi1PUjL4ONKUcOFxbHXZFVcS088R2RKGQRO1pIGFJPvJ1ciDkk3GFZdsMTc8zqwP1oxSXVv6emvQ8SzJgEf9lhWpT7qXUjRE/wZQAtZHyTpUEEVs42jKCNeyGWB5D7k0WuDMM4gaJ/qRMPKEGXOfJlBwcETg3GSaZp3uGowl3F06QQvskiUWfHOOaSek39O2ekG0B7vyiAbhCQslVvzg19p1ABAX0LxxhS7qOU4A7HDhB6XvU+CdUFYZK5aLYzBla171VLxH6PxM7NDiJ7Vky8fS9SF4yWoOmqA1CTVkpG0sOilLJMKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SkfvWyXK/6nHC7mkS23k+OX6QYwIo91sMsdk9qVmPnQ=;
 b=m178PrV1uwLFagI2DIS3cVpDptS82EYXdg965SaUtnOOFqyXWR3GwDMu7JFR8tOREHtQUuJSOsstkpYgrsgFUMd+yQfwYjSH2Qgc3ihuvPVJ0vnQIb67X4OxbEUWx8SJVpdjUJSs0Y7uYn9XZ2owqEGlYClgt2sTWTNXrr4OV1rd/dU9mgV7zj3hZgnzy+5L8b8lTRIfKjqjRt5lgnaLVW6r0XG1SLE7DsQM8P7FfDpMb6CqWZjc1F2qW0jPqcv2BWY1U0Qh8STGogBiTHKq+JEPcA3Pw2xABfphS51QxitHpB+JVpJNQz70+b54bA1BcuK68nuC+TDF9Rpbv7TZ8g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by PH7PR12MB8779.namprd12.prod.outlook.com (2603:10b6:510:26b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 13:27:30 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 13:27:29 +0000
Date: Tue, 29 Dec 2026 15:27:21 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Michele Dionisio <michele.dionisio@gmail.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net 1/2] net: arp: let broadcast replies to our requests
 confirm reachability
Message-ID: <20261229132721.GA849684@shredder>
References: <20261223065811.94575-1-michele.dionisio@gmail.com>
 <20261223065811.94575-2-michele.dionisio@gmail.com>
 <20261226123109.GA3435677@shredder>
 <CAFwEtmqWtShTzyC+e5qg8gNv9+3zXTrvwS+06iP0uynRvV-ZuQ@mail.gmail.com>
 <CAFwEtmq4_MMmn43nAbrcS2WL58GCeXyd6=XxwfNivuM=5ONf+Q@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFwEtmq4_MMmn43nAbrcS2WL58GCeXyd6=XxwfNivuM=5ONf+Q@mail.gmail.com>
X-ClientProxiedBy: TL2P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::6)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|PH7PR12MB8779:EE_
X-MS-Office365-Filtering-Correlation-Id: d8681443-0f91-4d93-68f0-08df65af7caf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|261021135927099003|261022115727099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	GmOufffmHq+jDc37IrzIDmd2W0+29F8zqV4cqmA1zKLtkYqYXfqFPgkdosCnKhvZLNToYGTNccz6SfPIWhLWA/isqnJBq+VKTMEXoc8MP5R+mdRvxoVfD8wJRtI3nq56YiictvpP7v52UsnzefsLnzoid26d6cxUCiAZx0cTJmm7jSEeRkfhpXdapX0fea3T7nyfVocyszFfz7SwTtdI0VaJtrSzpuPzOI0iyDfbOhPPoMvI/U82h0e+3b300TgH8YdNP7qFQI+9si7PrAajFdtVbQIDWOorr/lv/QGHvy1sOq3pP5mNFlZ+H7T03UCTiqfjuvr0izO0YPf5Dn9nGX9rNPNx+cuZawUBaTxHVphQAgWN0tJzyBTvJmz5690/WkynaPxhi6Oy/+Gn9C9HDz7JQewcjIB4qfFzZhAp0pJWUwuOUHNCd0toHEwhdlWce7BBtzRvpjNBDRhIOucfbjfjrXxSAHk6FffvJgbyvkfc+ntqRQNfGaSkbCUm6DrxnhAN+r0pF/nlfP++jlcqU6ByIH9tFBLkEz6GaNhC+DzdGAraagSfccWQOO+QDyeQuAGToNoR+4hNJOq6x/cma9VSOvwRUTJ9YSG3fhaIiVo4m7NqGEjvCtqUWIb8vsUXvJI4kEMc8nQU7QOOTI9O60YraVtM2L2sTMNuvAYe4lg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(261021135927099003)(261022115727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Db04wQLSiOr0nsroo0bMY9LMN89uDG1uR+QClWqrxvjuirH6mUiWsl5+wlse?=
 =?us-ascii?Q?eVskg75QM18n1ai8rTUsqBkl327HKoeHF7+bUKR1M4YkCHmzpG+vZjb3uzlF?=
 =?us-ascii?Q?Z4pWHKrcYVXa+DTptiJpCeE8wRfu4wR1t6PMRi1y82U6IDyPSPAtZsMBS3GJ?=
 =?us-ascii?Q?HegyzjKQRJGwoFWph22O9xbjbSnVMSr9yO5AEb3S4NekEgo4+PTC8Na6m6ld?=
 =?us-ascii?Q?OZaO5XTqEybCeykkLhH9Cak3n2YzQ361CuQ3qvBWoWWoyQu6i/DMuDMHlJ3L?=
 =?us-ascii?Q?L3hgqgwHxwvJA9IVG9Jqd0hAlFv/vSGnd/FcbVlGL9+dEnm8jgqHe58R03S4?=
 =?us-ascii?Q?SGkDCKLU/a4ku6s0xWHUVoOVy/yefx5MKJrAj7azOcuE0PsWLTAJvmOgM2hX?=
 =?us-ascii?Q?9O4IL70eC+1g/efdKQGSt+3EgbH66fi1IhwUI4FyW3KSBU2+EngmrcvuIPqK?=
 =?us-ascii?Q?yXppJBUaw8Y43aj/RuyR7H68UNl0E1xP51UC349IMhITLEzsYu5aXH4s27in?=
 =?us-ascii?Q?Za0uGUYiruaZpNYxDbb0o9dOY5wurZJaSHMmhEJqLXRO0cMfvkQegC9nKZMm?=
 =?us-ascii?Q?rdJ5o2EURX6Ca4N2EoNrJy1TLtSeo2NPdz4lIFY2rtObLtBb0ESN+yVGq+Co?=
 =?us-ascii?Q?EFMZxBkDcOfQPBwuPJd7Rmwbj/D0BjMcJ/FWIyiFVf3SKbJPQm/bKj9xQyQC?=
 =?us-ascii?Q?sTCWcrupxZ33C8TzOSDxjvSN5LRZSaUAKJdqzreTZ3w/XlEbi+irVx+Rw74o?=
 =?us-ascii?Q?U97Ozfq5j+NHDvj3VU8xY6v+ZfPlndAE/nVqm6ybGtb7hrA0rEatSE15jgWR?=
 =?us-ascii?Q?mOY5RqZr1Se0mzC+fa690Qg4zbs29BOfylY0reyRUklf6ms+2svbwf949Y2u?=
 =?us-ascii?Q?89gqm/JT+ZbZg7en+IK8uDIKueZebN76b4fsy1kaYVdif/kRn1A7DyHkSTsb?=
 =?us-ascii?Q?2Jt9O+MxsxIk/RNcUPbX/s7KS8zpN/LoCczlSz2TfA2TGkd7NpWlNGSqbsOW?=
 =?us-ascii?Q?LBMa3LD9p5LmvLVq3J3e5RifuHxlbsCQ395RenE/UCn1MpcuACaBrtc87Qn/?=
 =?us-ascii?Q?F68xwmXCxcN6XxD5D85rdd5AgKrQF8ow0KsDGILoV60sVNvxwzJVX9ohXV7L?=
 =?us-ascii?Q?6/f0ObQ2u5puSaSjg08IxmfPLoX0NQqVvfOgeoFFPJHUK1lO2vCcY42fZtME?=
 =?us-ascii?Q?aZ2KgxaeEjzxoqqIfL6INkohY1cOGCkonvpMTkfaaDQB1LKtPBqFM3ta0bmn?=
 =?us-ascii?Q?t5rVpPbp8H2cMJJLMs+kZJ0XCq1/qBEYRu9J0GqJtbB2MB8Yo5tVcCabvazE?=
 =?us-ascii?Q?nTD7QqXp9HkMiOp1eTXd7QX9i+4NskuPtWB68OUEM+13WTqb8cmmwcZWRB+g?=
 =?us-ascii?Q?I8OUWEdGVDqJ2nTrwGc06S9JXC+iMmY66/6+STF3q9uh3xTCL8RNQ2yjuDsQ?=
 =?us-ascii?Q?1fM+658vwDD1fLFiXaPY75Gtn02aYtsFTpkfwEEfi+vPOb4Ouz9BNMVKu9iR?=
 =?us-ascii?Q?XFfkXwxZx7HpuBZhobo43lt72rH8dqIcw/SnZ6zUovX8y+gT09svJ9nQZfW7?=
 =?us-ascii?Q?OTw3SPc3K8m2iSYGQ8JAku2vSWSHq+lfrSce1B9audsdHYoGr1d1ttZBosO1?=
 =?us-ascii?Q?hAyuTrPzBoMUrMFe/EWtpz8vFbwOVuSUnLJskuje50AX0qoCJNseLh8+c3FA?=
 =?us-ascii?Q?xCaxU4wesDMJNzknydyZ0K7pJMapgnOkmx/k9NyczOP0kom0?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8681443-0f91-4d93-68f0-08df65af7caf
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:27:29.7176
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rGYJcRJlh09ZmN5ZwkMzjVSPghBqSrE1FLm4TIn4QMF40dZ/soWaAe/bBMjV//bAgY6iwY75qvJMZYhXkiAi8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8779

On Mon, Dec 28, 2026 at 12:42:31PM +0100, Michele Dionisio wrote:
> > Let's limit to link-local IPs which is consistent with RFC 3927 and
> > limits the damage an attacker can cause given that the gateway address
> > is usually not a link-local one.
> 
> I answered too quickly in my previous mail, sorry. I agree with the limit,
> but I would like to check with you how to tell that an address is
> link-local.
> 
> I have a v2 ready that adds ipv4_is_linklocal_169() to the check:
> 
> return skb->pkt_type == PACKET_BROADCAST &&
>       ipv4_is_linklocal_169(sip) && tha &&
>       !memcmp(tha, dev->dev_addr, dev->addr_len);
> 
> It works, but I don't like having the address range hardcoded here. I
> would prefer a slightly more complex check, based on how the receiving
> device is configured: the sender IP address must be in the subnet of an
> address with scope link on that device. Instead of
> ipv4_is_linklocal_169(sip), it would be:
> 
> in_dev_for_each_ifa_rcu(ifa, in_dev)
> if (ifa->ifa_scope == RT_SCOPE_LINK &&
>    inet_ifa_match(sip, ifa))
> return true;
> 
> A gateway outside that subnet stays protected, as with the prefix, even if
> the device has both a routable and a link-local address. The check also
> covers subnets that the administrator configured as link-local in another
> range, and it is consistent with the sysctl of my RFC series [1], which
> uses the scope to decide when to broadcast a reply.
> 
> The drawback is that it does not cover a host whose 169.254 address was
> added without scope link, or that has only a routable address. Accepting
> either the prefix or the scope would cover these too.
> 
> Which one do you prefer: the scope, the prefix, or both? If it is the
> prefix only, v2 is ready as it is.

Prefix only. It's consistent with the RFC which only mentions link-local
addresses:

"All ARP packets (*replies* as well as requests) that contain a Link-
Local 'sender IP address' MUST be sent using link-layer broadcast
instead of link-layer unicast".
