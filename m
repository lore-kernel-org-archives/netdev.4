Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798377995;
	b=d59CGYUThhUkHZ97Eu8763CPHHGTf8GfXkj3qMPFR5UkdWyesYExq9YYSCbMFa9+LZW6
	 fWY/ttMkNyCU4k1IrxthZNZnD6yikSAsmxoIsl0cKH3TO+1QQrV3N1xpf54naVkPWCqf8
	 QTBC6DUl6Rq1Bf0fDn0npAFk0iWqM6UseV/5IMgmH6aEjtnDJC1n+mYuSP0cjRY3lTFch
	 UQHG1CCZLEggBbgkLzNZCK6pq1KOJn4KDt4gutHYSpXnhK1rdGJnz6qeQ2am7IVfA/+HZ
	 Jf7hSameGKSNsloh7mjHcvxhidYKprA6F2mYlEKuAsGCMUXLzF1fWsgM2ghH66x4YNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377995;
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
	bh=ubAHkNmB3YcWgWdV0cd7i7YQ3ydMa1JP3gkhsnIpzSc=;
	b=SnQO5s2G9oAVsjG0wFAaXMb6FKhWM7fo8lYZHpTtaZ4lwRA8+BGQ1yk0ualGay+356iY
	 rEqFvQ+/Um8keI6dGmF9xFL1Z/kf9o+PHtJks2qx5m4JasAVFSKW4D23PMc3puLw4Jda0
	 fsMyCD8c4AFjQ+iDhLBKyq0jsKSYlwdlo8J+rqBadavQSWnkcd0jRPHVt76kfOq0jhHLW
	 RwCweo2x76iaZ47Tzc/NdHaKyJtqgHjiVKy+jFxVsCT4Fyu53sBM4x+1a/Yp6b5IPFaNP
	 07StP+aN8oJI9+VPJUXo6i0Y5jyohIObTt/XL9fZ8vVrSuNl7yWJaX+9O61OxfJeRdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RJgXflBr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.18
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011018.outbound.protection.outlook.com [40.93.194.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF0E606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 13:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF0E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RJgXflBr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EJsLdUvOTC/rqGgHP12pFwNt+pICkMYBrudCxavzX0LqphmXWFW3DAg/2KLaiLZdkRCj4XRiVLwnvPY8AShjddl9lzi1lQGzPN0SOzhQdF4proLawx/p3yA1CVvQz8tRFUJKe37C9+58Am/FmokoHvjM6GnkPSc+G4REQq1N/xGq62S59xppEdinQ8qrT6EjNaHD8MYhe5i6DUPNELTWQkj6zYxP44BHYmtN8rbJ31C9PbkDG8SoiIlbMvnkII0Dhaz5xxKkOB6BtUXICQ3Ma4WkKGSEiDiMN8zEpK6lImbWKR3vTFwr9dlLK3HfotHfXHahPoFn8TbPYPD12pESpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ubAHkNmB3YcWgWdV0cd7i7YQ3ydMa1JP3gkhsnIpzSc=;
 b=Gq6kQp8XSDxCVdYHR6hGcTi3+QB9TgI9iapZd1AiqZMKtlvDw9IvTddlcU0Aixl6b/zlBrPyjW5/cEW3H02CmTT+4P7SM2mLjTW5J0neqm3LDOTin7nQBj1MNWvAo6ZF3uEdYc+s2lAID2uQKG7Wp+Z7Wi8IVrV7eIs9eDSfDAbWLqmfA8GR2g12DCUX1c2I7Uzhu3nKVI0/IQC1BKhRmEnF5pOWKmz7vKGWX8Wk554gLZ/ppKQ22nvblLXsHe5ktmwS+XTQrX0R1x9MkEQhtBgFxc0J6lmvwNur1qSTrvap3o0YqSJr9QTU8l5I9zsf6Zd0VuoAynnyu77yIE2aTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ubAHkNmB3YcWgWdV0cd7i7YQ3ydMa1JP3gkhsnIpzSc=;
 b=RJgXflBr2GlZTLt5OA7DZl5OIsTlf1SjDUPbtcxEcd0ZP3OxdPpbPdnnQjCpRVqX+8Crs8nOhomtUu0VapKObcgNRWWBtmrzFdW3YeJhixZdTlUNcA1HOnIMavOznoLo+6PYQ3ct9Mts7L74g+EontrPKRcnlKckGzSzqbU6gE9Vo81ggtRY2OM79qAAfnG2N+ihb9jVlHZLflhNC9dotPL4xw70Gp5taiqr3hnKhNjmxi7wjBC1insIa1heUaj/RhWBQPVJA1TbMVYUuIVD1RnmaQuvJfhLt4tE6bky5qvhhxh1Q5kx9giXoG0fTPOig9/okufxqeaydb2VUo821w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by IA1PR12MB7541.namprd12.prod.outlook.com (2603:10b6:208:42f::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 13:26:31 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 13:26:30 +0000
Date: Sun, 27 Dec 2026 15:26:22 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: netdev-bot+sashiko@kernel.org
Cc: michele.dionisio@gmail.com, netdev@vger.kernel.org, dsahern@kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org
Subject: Re: [PATCH net 1/2] net: arp: let broadcast replies to our requests
 confirm reachability
Message-ID: <20261227132622.GA3963093@shredder>
References: <20261223065811.94575-2-michele.dionisio@gmail.com>
 <179835678220.179043.5561526470899926072@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179835678220.179043.5561526470899926072@kernel.org>
X-ClientProxiedBy: TL2P290CA0015.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::18) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|IA1PR12MB7541:EE_
X-MS-Office365-Filtering-Correlation-Id: 28599a6d-0f6a-41d1-8751-08df641d04c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|261223233116899003|23010399003|366016|1800799024|11063799006|4143699003|56012099006|3023799007|18002099003|22082099003|261021135927099003|261021123027099003|261021121427099003|261022115727099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7bXQinPlrlhm2Ds7W1w+uGdxaH8JGMJqPPKHTWtwkoh2xFloYgISEb/WDQtpwtt8uFYEWhk9faeG236YK7lVvSuUb2aflTv+JRh81Sta7/xil42Hvj0RQMW8JwATGYIYNBKr/q22+rviswYzfvQjAmVQZpNaRm7v6mcjSdbZTvDX/HzZ+6ioEOBRlbxVu31JMBXtp5Z7+t/053P/ITezZb4fWxg/1CoocyZ5UtN35RXXn2tpCXW9XGJESodVlE+YynIryZQ87C3MxogoU9AZGj2c0IBVSSW7kWdeJlrvw3QWpDJbxBcpjXgGzrBdbrT40DT90WYvYpNESM2uM0ui+fmdPkeUNDXQnDY1V7WAR8mu9P6u4DE0phDEEUnljNTk3pfsAvbkWo3KD7Tb2riQnXm/Frj/KqWds9pUQEDKoGyG9oXJqxaVYfIr0ivVolARg1iJbGoospU8/O93ItwXsWZapMCnKaQKbl2x72X3T6gR+KmzEn3JHH+RDiA/XFtt9gmlp6SpEv2Fl3wk6XUxgnAJZMZP2DVdlTeiXaoX3mzrbHCRBsmlF3x6KQer18RJhcspqb2u90BfHc3nqI2wujED90H17sYNHw7E6Kshe7tEM/xYKj7Jqwsk2YINhZtNRsI2tvDoDd1j3gFyQTPVYIsKk8ny07nohVjqmKB5skE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(261223233116899003)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(56012099006)(3023799007)(18002099003)(22082099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022115727099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+6jqyrTqeK6Ov0JHblmcf/27TZvFvdKN2GUDevAVmJ9R5j4Wqw4bjCFOdxgF?=
 =?us-ascii?Q?meVuP5QPKxBmoKs0RQ0CEzWRkSgU8frW9Rdekv4OE2tEbmjcddZPjuojozhs?=
 =?us-ascii?Q?gWQR53QUrJCpdqjWV/uS64WJWb3pUdIK4xPC+n2JYrdFqxD/sdpl2XgOzLI7?=
 =?us-ascii?Q?JDKVkp6Y8knFaxEC1bDjjbLyTcfso1AnDpiAnEcGRf2Kb15NB+C4p2Fy3XCG?=
 =?us-ascii?Q?Em4XC49UMXClOVgriEu6+CQ6QvgWeR3X1t2sflCzsyENcfWEYUdKG1xfZHZr?=
 =?us-ascii?Q?sIB+Ji2T3LII2GmP4o1Ens5lBvxkc4itbxQp1l80N3/zD9p/4SGsRNkq/CKC?=
 =?us-ascii?Q?HcFN3K0YM3atemZ4m1vFCuZqwA1qsIEY8PC7y5Dy9wpakzvCiQKUIe3OtXGs?=
 =?us-ascii?Q?lizNdNl4VBJq/4/I85Xmy0dhEBAU7htfB5ZPWhoLu5mLI0xZTN/qQ2iFKLWu?=
 =?us-ascii?Q?YbAaNRd+zAaRSzaOlR8YLbTAz41s53A5D2gJV85XHVUyqpEJzPAzJMKcalDk?=
 =?us-ascii?Q?YdqOBFeOrVlCvvFi0H3M1+58OvBlHWKHePM3hxHLcVmswhz0xmwsjq+wxvhd?=
 =?us-ascii?Q?ep7eDJ6ub2xKh4HlTx0dKU6QOwRlYs3RCs0Yxt2y2ZBZ9mnlyRU522l7t5ac?=
 =?us-ascii?Q?O6difdQn6ccXRAKbOI2b9rDuVSiM9oVjCodGddVczFEI6NqwvEGWqMhnIrBh?=
 =?us-ascii?Q?iCpPsRuh6yg9B7NS8rzfawB6ipJ703pOxsbWTEuh3oPfXCKKa6ZFsuCupDCU?=
 =?us-ascii?Q?2hci7guo+MGCyMH0JmOaOQO+3NY7ozcXhH0rb0rUZbic5/16/aAVKoeuF+YI?=
 =?us-ascii?Q?rp0WGKOcstMOOmLTT8spGrrKSo7zoIHUEF1LARucd/3wnxnpjQVlbdF4fzAH?=
 =?us-ascii?Q?PWQ2ueot5OpFsoRqrNNVDWcmCfAmYAHWFXMYazIrrRewT4HZn/z/aegyL35B?=
 =?us-ascii?Q?0gj7EHhmo122+EKEaBlfMw5hJr5Yh4k/QgAaWjeHyfOc4e65SF4YXpOUCDzE?=
 =?us-ascii?Q?skyeIPhxT6U7U2pirhPa1mlTyOjL0X33tpUeaetJcWQS/lqBsdDAcqNDAON8?=
 =?us-ascii?Q?M4DOyIGyed1zkCtxbatabUGydnDPAaLnoCDIFa9NKNXB/huCl45f1do519VF?=
 =?us-ascii?Q?mMueddHkZvbCJRf9O9mQqT1C0vEwaQaMLY4mQGk+gEc/VIuSgqNflDvZ3nfH?=
 =?us-ascii?Q?8Lh04Wk1IMT8ENMsrjAGng0gk3iQoh6bhKv9fqMdp5bEqJFxKLVYDarskYWn?=
 =?us-ascii?Q?GLNCOzaKw/lbMAdaqQvnRttKbR6XQbqtvHrMfmwqPpbzRNP298EmgCjUevCj?=
 =?us-ascii?Q?vvnW8ZmuQitEvtOSgBKpTssgUTPLUZUQ1DpXUn/koaDNCWGgqFBDyM7Gykdy?=
 =?us-ascii?Q?4sp53eZhwaItqUDQSQGCwSfmLK6BoatufEgaHoxiJ6g7Lx6bopv4oZUSZ3FS?=
 =?us-ascii?Q?9OcyG9jkIB9FiunmMBWwtXsl3p5veJmSlHt0E0hlltzUl2DmYvMuTRUFw43/?=
 =?us-ascii?Q?qfW4rQ6moioi83ryErs9vzSJziAd8x7hhacvZ7dENcLr01R4R7pzVQhJXgc2?=
 =?us-ascii?Q?ciHz//aI9CGx0Wnw8Qw3eKycC0Iyx5wy2JcjZrcifgf5svTUaPncYZS7oE5Y?=
 =?us-ascii?Q?evYi0mWghZe8u+vVBM5i5EMaqHx9Q/YKakpFpWBq0YtmP1qnyVWUKFDrv7fB?=
 =?us-ascii?Q?RrzCN6jM3fv5Z5J130qUe/LWxBbbxo+koHB6UI5vOuLIDPGzzIoBbE4DcXDb?=
 =?us-ascii?Q?mdQaJPbzKQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 28599a6d-0f6a-41d1-8751-08df641d04c6
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 13:26:30.7979
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LQxbCVleev31KtODvdO4cwrhcRCZSceCgGYp32/yqbRmWHvhXbeGduoLEuo7T0dnpgIq2nYwPBXNjRFw12rHCw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7541

On Sun, Dec 27, 2026 at 07:33:02AM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Low]
> This isn't a code bug, but is this change meant as a fix or as an
> improvement? The text describes a user-visible failure, with the entry
> repeatedly reaching NUD_FAILED in neigh_timer_handler(), but there is no
> Fixes: tag.
> 
> Documentation/process/maintainer-netdev.rst says that for fixes the Fixes:
> tag is required, regardless of the tree.
> 
> The skb->pkt_type != PACKET_HOST condition in arp_process()
> (net/ipv4/arp.c) dates from the initial git import, so a fix would carry:
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> 
> If this is an improvement that should not be backported, could the commit
> message say so?

It's a new development, not a regression fix. It shouldn't be
backported.

> > This does not make cache poisoning easier: whoever can send us a
> > broadcast reply with our hardware address as target can already send us
> > the same reply as unicast.
> 
> [Severity: Medium]
> Does this hold on 802.11? An associated station that has the shared group key
> can forge group-addressed frames that appear to come from the AP, but it
> can't forge pairwise-encrypted unicast frames to another station. With client
> isolation, it can't get a unicast reply to the victim through the AP either.
> 
> ip_rcv_finish_core() in net/ipv4/ip_input.c already refers to this case:
> 
> 	 * this is 802.11 protecting against cross-station spoofing (the
> 	 * so-called "hole-196" attack) so do it for both.
> 
> The DROP_UNICAST_IN_L2_MULTICAST check there doesn't cover arp_process().
> 
> Suppose such a station broadcasts a reply with sip set to the gateway, sha
> set to any MAC and tha set to the victim's MAC, and the entry was last
> updated more than LOCKTIME ago.
> 
> Before this patch, arp_process() in net/ipv4/arp.c replaced the lladdr but
> set NUD_STALE, so the new address had to pass a unicast probe after its next
> use. With the patch, can the same single frame replace the lladdr and also
> set NUD_REACHABLE?
> 
> Repeating the frame would also refresh neigh->confirmed and move the entry
> out of NUD_PROBE, so can the failed probes that used to clear the bad entry
> be held off indefinitely?
> 
> Would one of these work?
> 
>   - don't let a broadcast reply both change the lladdr and assert
>     NUD_REACHABLE
>   - require the entry to be in NUD_INCOMPLETE or NUD_PROBE
>   - limit the check to link-local sender addresses
> 
> If the behaviour stays as it is, could this paragraph be corrected?

Let's limit to link-local IPs which is consistent with RFC 3927 and
limits the damage an attacker can cause given that the gateway address
is usually not a link-local one.

Please update the commit message and the selftest accordingly.

[...]

> [Severity: Medium]
> Can a broadcast reply from one address now confirm a different, cached
> address? This looks possible in arp_process() (net/ipv4/arp.c) when sha
> differs from the cached lladdr, tha matches dev->dev_addr, and the entry was
> updated within LOCKTIME, so override is false.
> 
> arp_process() then passes NUD_REACHABLE without NEIGH_UPDATE_F_OVERRIDE, and
> __neigh_update() in net/core/neighbour.c refreshes the timestamp before it
> rejects the new address:
> 
> 	if (new & NUD_CONNECTED)
> 		neigh->confirmed = jiffies;
> 	...
> 		if (lladdr != neigh->ha && !(flags & NEIGH_UPDATE_F_OVERRIDE)) {
> 			...
> 			} else
> 				goto out;
> 
> For an entry with cached address A, the sequence would be:
> 
>   __neigh_event_send()
>     NUD_STALE -> NUD_DELAY, neigh->updated = jiffies
> 
>   non-gratuitous broadcast reply from address B within LOCKTIME
>     arp_process()
>       neigh_update(NUD_REACHABLE, no override)
>         neigh->confirmed = jiffies, address B rejected
> 
>   neigh_timer_handler()
>     now <= neigh->confirmed + DELAY_PROBE_TIME
>     NUD_DELAY -> NUD_REACHABLE, still with address A
> 
> The unicast probe is skipped, and traffic keeps going to address A for
> another reachable_time even though the reply came from address B.
> 
> The reply would have to be unsolicited, delayed, or meant for another device
> with the same MAC, since no request is normally outstanding in NUD_DELAY.
> 
> The ordering in __neigh_update() is older and already affects unicast
> replies. Before this patch, though, a broadcast reply passed NUD_STALE and
> left neigh->confirmed alone.
> 
> Should a broadcast reply assert NUD_REACHABLE only when sha matches the
> cached address or override is set?

No. A unicast reply with a different sha than the cached one also
confirms the cached address.

Makes more sense to update the confirmed timestamp when the sha matches
the current one or when we're going to replace the current one. It's a
separate change for net-next. Shouldn't be part of this series.

diff --git a/net/core/neighbour.c b/net/core/neighbour.c
--- a/net/core/neighbour.c
+++ b/net/core/neighbour.c
@@ -1455,7 +1455,9 @@ static int __neigh_update(struct neighbour *neigh, const u8 *lladdr,
 	/* Update confirmed timestamp for neighbour entry after we
 	 * received ARP packet even if it doesn't change IP to MAC binding.
 	 */
-	if (new & NUD_CONNECTED)
+	if (new & NUD_CONNECTED &&
+	    (!(old & NUD_VALID) || lladdr == neigh->ha ||
+	     flags & NEIGH_UPDATE_F_OVERRIDE))
 		neigh->confirmed = jiffies;
 
 	/* If entry was valid and address is not changed,
