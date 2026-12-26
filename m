Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798288286;
	b=nb+SdmKNt0Sejnno8E7pv8/k4fs5Y7rW50Ia98z9+JRtlMXpyYX1Bosa3jcO56hFQzsf
	 Cu9AR3oV7sBwAOn3H1KU3paZX/V3vwsVebMP+H6MRVY7q98T+mtcWVZOL2X0dTBlxdyL2
	 +qctKMRi4RmD56I8dxWrx+nTVmDeoV7JUBOsTBzoYBTr9jHZ6gAEmfVHEil42VZqDuhJD
	 JrK76mBR1e1fVJtYyFxEbFTLJbXz4OGYBDb2MtYGdSEkaeeSlQBUfmSMdAigRgxOG3+4t
	 MvvbMYH0W3ojlE8m0EWVRMVL184DQ85QwygcliFotUf3bWxMtPwD2+d/lhp9O28qDfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288286;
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
	bh=fCTr99Cu6rlpV+DZGnjxFr+sSct6Rz1Gj4fj0lgPAwE=;
	b=UtAJrfePU07550J37qxQU/EFLyTZzdyboN8uNVIFgxjXfkgO3wAqh76zk6gaCr3HTxZD
	 mO0S48/C3jBOJxC4tVKz6Inwa2lXKof9KdZMRNH+Iwmh1EnGE6FV+N1uIih3e/R34QsPL
	 EUicb/24Hzl+vB2dJ0t5GRvUo94b8QOSZNVNkXgReIq02rTCXIzJeQhcSsOCgsoFIS3JK
	 +7SMZXWK+na/ztRUcMRhQne+ABLfe3BTklzXwVOM54eDCSrnvBPoa6tQH7MNQvX2vruxS
	 diCXKnBcl1a8PEPPsNjdJfVo/VBXD551HOBBN3RY4bPYMs/ZwOukYf2MbOboS8ExtVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PDjG0CyK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.24
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011024.outbound.protection.outlook.com [40.93.194.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526F0606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 12:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PDjG0CyK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FJCbsvUECcA0pZJ+P2tXQB5OtgSLArSRUlATuJFYNG6P7jM5GPT7/ycEJGUtuQS9HQVE/WFMvGUjn+aoQOj4JzXqeyxtgnlZvec7LNheg0pJHTk8eWn4MjCV6bXD2crJT0yPOpYGxuQp97VLjT4dgA/21gwJPkCxQZ26V4DTabOI+8E4y3gMErLJ5DW93gEPRR6bkEjTuSB6rqKMuxlXycUB/E5IbICyxbMu3m5xIAkscvkbJBhEjKdu7fafVldpeto2nSSkNbe7JNxPcRGR5DjrbhJOR7JMGHbK9m+4PA3KPRqrMCWGQaViIv4awh3xRj0yDcLAMZ/SaeEyhjbpxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fCTr99Cu6rlpV+DZGnjxFr+sSct6Rz1Gj4fj0lgPAwE=;
 b=kHRr3AKA1HcAjdpcY5AtKmYoAT9FHNDS86UKm44O75NxndgUZc6jS/v5wJIcAZnUIR4b3Mw7B8FMA5rNIEQmp1jfTQsFv9RlXRSf2QFkJNpiwnaAcMb7hF0ei6jNeIWyy+p4lIecomD/sSSoBur4iw6yI6mkBcXaDQ9Z2FTs8NnztD9j6RvkjiaZXWP9OBouqBmC5fYdXMFaWPC30yDddnjUdmdzz2gRlHi+J6CT8q4HT68MfyjhXJx8ptzEZGFm8drlgVq2Nv7GRAAjd85jxOtOeqsd5Wi/IdVGnGXWyZs7KJCKy8+CerYQ5Rbu6oxST2f7OBkWLaBj7dr7Bm4xmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fCTr99Cu6rlpV+DZGnjxFr+sSct6Rz1Gj4fj0lgPAwE=;
 b=PDjG0CyK0Pqo8l77lWKnxfb1i5qu18DSelYrW1YtQXxCW3UyRkfJV2t36nwAhN2xARa1w7P87MbalZeEig5lcdh07edCWONq2y93r1PTeAiCZSjoj7zMSrC/mBNTRmHxoH3wqrFOOQSJ1NJpTLVUevJWgglZy+BmmKvtcffrIAHZnvSslsOUf3/7btm/hfI5KvCPxxFvZbIjORFSMTzyeDv3i97GYCX2U5nixAqOVIe+RmepbEvjyAl7rrcshkOJsXoYupfAbJpw1sVEeOhirTXqEMLw1LBw0N/LFlG7U4D5t1dLoPHHJ+FBSis9AnpaYYfnwlqs/omb19D9aJM1xA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DS0PR12MB9057.namprd12.prod.outlook.com (2603:10b6:8:c7::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sat, 26 Dec
 2026 12:31:20 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 12:31:19 +0000
Date: Sat, 26 Dec 2026 14:31:09 +0200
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
Message-ID: <20261226123109.GA3435677@shredder>
References: <20261223065811.94575-1-michele.dionisio@gmail.com>
 <20261223065811.94575-2-michele.dionisio@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223065811.94575-2-michele.dionisio@gmail.com>
X-ClientProxiedBy: TL2P290CA0016.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::18) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DS0PR12MB9057:EE_
X-MS-Office365-Filtering-Correlation-Id: 783beb4b-1932-4f7e-78c6-08df634c24c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|376014|1800799024|23010399003|56012099006|11063799006|4143699003|3023799007|22082099003|18002099003|261022105027099003|261026140227099003|261021135927099003|261102123227099003|261022075727099003|261022113327099003|261021121427099003|261021123027099003|261009223027099003|261028144727099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	4luwtMut0FPNLLUEnGHXZ49SZUOQIFJJB0oYwVIIw0LkC7hoKlAo58JzlxK56u7/IwXyoRyVRsdneX9+JcMU8HUbFWydbvwqRafUUO+yen4cI8CvKNZVpmlq+X8M3ihwlDxg+oO6SZGGPKG8aksWGjFMfv9AMtArILvQ8wFCu+XUPioJcK2JlIWDOFJYkhcVeYAJU/WhmzQbuTjae28EPDQFoum6lLk1Fz20I6whpnKb1XucMhRfVLKWm7pSvncFMfXnYqD11zkPjb0EK014e1wICvdspFLYUJuwbJS7k3Lc1HkgOp06IVUR2GqfOAw3SHHud7T03Ya94AvGN2RhLTYSExqru0TYNWY6JC57OC8tXQ8A4wOdzVA2FYnK7dpsmwnyKg26HaLslPA6+ULnWhv1eIRNbg3HtO/PoYAUDV7Lisy84fIuupwQ5UHROraNLNIPYCQBg3dc7EBZhT8fCPOhskHRnREAqVpxm5gxpyB0uhEnPYC65F/Hh7GCpd8Hjdjo5CzYZ5iUkjZoBHHiIb8T90G9j1yT9fanqbcXJ/XrxUMf3PRQAd0/3uohkUDEMXeoG5OSVU/HfHh2ZvPa/7JEVO1mmjewbA+r6tJLkX7ZvBy7F7DqqfY1QdcKmizu1TX8zBduSYegKOE3dP6KLK9yMNSqub0hM0ihntirlRE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(376014)(1800799024)(23010399003)(56012099006)(11063799006)(4143699003)(3023799007)(22082099003)(18002099003)(261022105027099003)(261026140227099003)(261021135927099003)(261102123227099003)(261022075727099003)(261022113327099003)(261021121427099003)(261021123027099003)(261009223027099003)(261028144727099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?P9kbWmUs9cDLLzM3yApaEl2zCII+1IO2Url3ACR3eiy7RM567ROhYxnvdKQJ?=
 =?us-ascii?Q?8x6Vc+hnv0e8nY0oRZRLiZjczH8Wx2C8X1yx3QhHbiYlRkXOFNeXGZ3L9q1m?=
 =?us-ascii?Q?XPIhnWuD/G7+dfWGhYvpje7fxEEGHhWdHarh8zP8mfTi9Of1s58X/WxkTi5g?=
 =?us-ascii?Q?DrS8buOcxJHoDEUpNDjpmUDc+g1b4giGgvGtDcbk0EGK32wPejNGNVRbYUiv?=
 =?us-ascii?Q?RNqoKg5dW5i6M77bqsqFPIINZwkc6Tzr5xyqtNDQEFI8JmTdUmZPjg3Ogd5W?=
 =?us-ascii?Q?1UvowADUBLS+MzpKGCQAYRewLpm9WT7IdVH4BgLIG3bpCFi31cdRSINj3qoH?=
 =?us-ascii?Q?mvhYn5vNdxA9j4gkn+TOsSwD9VtuYEfPESMdKDzx81tLkfg0Ge2i9t0yjuXp?=
 =?us-ascii?Q?rJeg0JqGcFLgMe5hZD9JGBf78gYFexQvNKxvTwadSL3xjbdbFb1Neb73KgDb?=
 =?us-ascii?Q?3oTHnND0Ogr4Nk1xmx+vyl17jciNoFSbUiExmbrb1GsjyX+5zicwbHxB8Bqt?=
 =?us-ascii?Q?SpZb5t4BlSLlV+IBclgHnNZgQxknlfM7luM0SXu/lVxQU4CNJiQ2cUBBkDvR?=
 =?us-ascii?Q?P4v5bTyCiMTpRDyzW75d9+rSzZPeM8/awgxRNbTLfjOLE4FyCXmpatpTiQXi?=
 =?us-ascii?Q?0QD74epk5p88q038yVyJJY4OAwqBjUJatHNGoyhAH/eZPJ2tUcFUPC6Ep1tm?=
 =?us-ascii?Q?J945hsOTetXHVRbrfEFZ0CpKeXKw7Po5/uylYUNvq/AJ6R1dLOzruOXX3uyF?=
 =?us-ascii?Q?MWZqkUNnRakuCTGv5i/60kpzo6hoKcmP0w4kia8yC+HjnYK+7q7nbjvuftXn?=
 =?us-ascii?Q?I/4iyZgRRo0EwW51ray+Q/n7v/zTHYtu111lyvPx0mqROXOxT+cHYcGChncA?=
 =?us-ascii?Q?HVVfeL/vDpmDa42Yr/0NCZvnwtAfwZx3Dkzw8PGF64+nBBKQdY5/KU3L2QHi?=
 =?us-ascii?Q?eYn+zIadxrbjFnJuT0lpNx8CNcP/VOTK5CnopMzTvd0MLO2ar7jQ2FEa97lF?=
 =?us-ascii?Q?2yL3htrLXeBaDSHmITD342wkc9yk60eW1KlsuEWOIwhT8HFVQ/2ngf0aEs/Y?=
 =?us-ascii?Q?zf5Ui2C8J/QXSFFMy42pTdzmXlJvSLecf6sYBAMlJpW1sVLAMTGj2uWusJaC?=
 =?us-ascii?Q?KOL59JxKqQ/5u9Vdkq0fc+PWc0nXfcXjx2Xs01/axozBwQXpDY8RAAe0gyN/?=
 =?us-ascii?Q?JVWGbTK85VRC/8uoLZgybsLx7Y+HCC507Pn4A8KqGReGD5RvKohLVwZTOmu9?=
 =?us-ascii?Q?3qoz30tocTmAjSmqGE9EqQ16UaxcSHIE2tlIzV47O9ag0a1GMkost2zRvI40?=
 =?us-ascii?Q?ccejMlMIPGN6r5X7nhcg6dq2kBqueIdg/j1ER1h70kFqhJ38doVw1MWe8XQ9?=
 =?us-ascii?Q?Cp/P2C7TeYCGpQzy8mUcfOFv2KkvNzeQK6CHDk6pANwQQlrZsR2t82jYzSJs?=
 =?us-ascii?Q?v111bjU519tLIwLYZ4v/OjN9K2T19PiBegE8YuGDbcVUEYU9GowUvbrul1K6?=
 =?us-ascii?Q?ppWNYw+QAqSCh5BFrx+Uo+sTSZ4eI+ACCuTU3uqR6ExUPLXDiOgEt5Ghe4mz?=
 =?us-ascii?Q?ebnr1oMUVVe5675UvHPtSDluI9b1Y3tBQxhWHoZ0wmwm/zNReFK/ZkHq4ikI?=
 =?us-ascii?Q?4LI4TKUg2ZtM4oJuCqjx4M5h4L6W5dLa3PIYamEs1rcmu2kx88b/0+w+Tjy9?=
 =?us-ascii?Q?/qAqrX73JZoGx8Zjrde4EfknC8OIQjRbkn5xip8KbP71Lj7Gei0AVGwcfoli?=
 =?us-ascii?Q?VrYTqVm8jA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 783beb4b-1932-4f7e-78c6-08df634c24c3
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 12:31:19.7227
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BsVZUYR/ELu2yqXwA8vD5UBm5GCfq/7ugD6ULY8DP3PqlMLgLQ56kYkN3z8RK3qb/nR1+ncBRm5tT0/wugjU2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9057

On Wed, Dec 23, 2026 at 07:58:06AM +0100, Michele Dionisio wrote:
> When an ARP reply is received as link-layer broadcast, arp_process()
> sets the neighbour entry to NUD_STALE instead of NUD_REACHABLE, whatever
> the sender IP address is: such a reply may answer the request of another
> host, so it does not show that the sender receives our packets.
> 
> RFC 3927 section 2.5 requires ARP replies for link-local addresses to be
> sent as link-layer broadcast, and implementations that follow it do
> that.  A Linux host talking to one of them never gets a confirmation
> from ARP: the entry goes STALE -> DELAY -> PROBE, the unicast probes are
> answered with broadcast replies that are ignored in PROBE state (an
> update to STALE with an unchanged lladdr keeps the current state), and
> the entry ends up FAILED and is resolved again.  Without confirmations
> from upper layers this repeats every few seconds, with extra ARP
> traffic.  This was observed with a Linux 7.0 host pinging an embedded
> device that broadcasts its replies: the capture shows the unicast probe
> 5 seconds after the resolution.
> 
> The target hardware address of a reply is copied from the sender
> hardware address of the request, so it tells whether the broadcast
> reply answers a request sent from the receiving device.  Let such a
> reply confirm reachability as a unicast reply does.  Broadcast replies
> whose target hardware address is not ours, e.g. the answers to the
> requests of other hosts, which everybody on the link receives, still
> only set NUD_STALE.
> 
> The check is deliberately not limited to link-local addresses.  RFC 3927
> is the reason why such replies are sent, but what shows that the sender
> receives our packets is the target hardware address, and that holds for
> any IP address.
> 
> A pending request (entry in INCOMPLETE or PROBE state) is not required,
> because it is not required for a unicast reply either.
> 
> The target protocol address is not checked: with the default
> arp_announce=0 the request can carry a sender IP address configured on
> another interface, and the hardware address is enough to tell that the
> request was sent from this device.  Devices whose ARP packets have no
> target hardware address (IEEE 1394) are not affected.
> 
> This does not make cache poisoning easier: whoever can send us a
> broadcast reply with our hardware address as target can already send us
> the same reply as unicast.

This is not accurate. On Wi-Fi with client isolation a station can inject
broadcast frames using the group key, but not unicast ones. Please reword.
See:

https://lore.kernel.org/netdev/20261217063105.1117356-1-starchang@google.com/

> 
> Assisted-by: Claude:claude-opus-5-5

This tag can be removed. See commit 1e035297ffda ("docs: remove
Assisted-by references").

> Signed-off-by: Michele Dionisio <michele.dionisio@gmail.com>

The diff LGTM, but the subject prefix should be "PATCH net-next" ("PATCH
net-next v2" in the next version) given that this is not a regression
fix / security issue. See ("So please, people, the ..."):

https://lore.kernel.org/all/alpine.LFD.2.21.999.1806242116240.20621@xps13.linux-foundation.org/

net-next is currently closed, please repost when it opens:

https://netdev.bots.linux.dev/net-next.html

Please also read:

https://docs.kernel.org/next/process/maintainer-netdev.html

pw-bot: defer
