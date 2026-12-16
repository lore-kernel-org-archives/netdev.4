Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420750;
	b=lMS4gIlQpsWurjFPYyNvDuPNryinXWXbIIKq350TuZRkKU5gBfyZypDcNmkSBekRTrTW
	 EbnN0A4DbLwlS39iB9LQsDHU1h9Jbxh1QdOjtzaHoQcCvzkaXajY0z4Qn2D30INXlB0Ey
	 p0xza7TtQtYohrzpYLjz5o5k51a1lRob+ceX2cdZiclXW23NAPdWeLImjhRh01/sACCLQ
	 olvRJYujP9gauv448Pmf3wUVHcr7AW4c3pP3jqteEIG2aGgOglWrsYm+j90CX27E3Z5qm
	 bQ2pvEUoFFR+OR9gjI4F+nKjQO7OFcZ89ELHBGqGqDDt3Fmr6mQrEAO+g79ny5WczIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420750;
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
	bh=uxNvdS5ZWwBD38uO/aGBTYTHze4UtsjsNwYAaSX07b0=;
	b=k6/CdV88UedsgYpCRweK+l709PZztyIN0Zhu72SOWo3it02526jAnlOoZOe6BP4Cgpnp
	 s7WcXnLmqQZM0rBcBckw3aPUhCb0ywDP891mFuXhkyuLO6KKkZRI4rzeTGXQP+2W+u3Yj
	 wiDITwdGFUUMF3wmgbQQLCDBw9zTRmVsvxWKX+Fx7KD2JPXvKUN+frFOoHcgLcU95zc5u
	 t/TE0IvOgiK8/fKjJwZyeIJYhZ47yfVdTBGjZP7QMC+K0RNYrCqIsgJEgWa3okZumLXxy
	 kzEuTj+vejcfjL45/SzBSdMrJ2vwQoOSuzXaraw3LUd0Ut238c1GLlhxEfwey/OwpWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BZft0ElL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.9
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011009.outbound.protection.outlook.com [40.93.194.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD68606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BZft0ElL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CBU2Hlj1tTMbYhoA0Eixg4oNxudbCEI6+J8tZgByxpO2d10/K3FM03nqSzsT7L0hJmtRXEu7Y4AGfVxEO8vWhdILQ7jFWl6YoZRbRO3JcCg1zzzIJUfeibfGCwM/4FtLQ7lr+sjCMXNzeUFLVzOr31W3Rt2g1R5zoqJQdvnmM5NynA1IThu5Mng/S6CwIzUCogQQKS1yVlM1Y8XdR7s/zQEZnmwVlJxes0kdxFwOfTv8TrLCGKEhn7kkR3/ohuNxnaSDx7uhAz/4/4kMOc1QG7oppgd8TrevYW/0QolcZ8pIQZI2cNTrVKO0ivqZU0lWV66RkktCVdixZQTnMOsKpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uxNvdS5ZWwBD38uO/aGBTYTHze4UtsjsNwYAaSX07b0=;
 b=cI5D8aFrxscu/9tmr9bfaURE7NuY+GyIoLHBeFcpSEtyb3S6PYCeutrf6J7Xlgf+RQppPVHlHmMJg+69NMmxB/5US6Vgf/R219YrVrb76m415fF0oHxLcfDEzfAPqI7EgF+Rfxc3jpEjEb4ksWxDxS2zx1dqh6o39YVpvWLQIZhdSN5Kt7Va5DqcQdKmVNnnk2LUOrufTdQ06dlypFHQr2v+A1QK3w0mTJvTmI8BvB3xyco4Y4G1U3qzVW4UbcUNuBRe/RhMaCtXlmhZskLaoW6/c/BSHVXZCtoi1NrHxkkh9LdDk/e5JZXq6zGATHQ9cEemrDpBh61yJ+w27tgIHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uxNvdS5ZWwBD38uO/aGBTYTHze4UtsjsNwYAaSX07b0=;
 b=BZft0ElLpCuTlpCjgEsRtxeorXC/5xklHPQBTRApGxrtrFCoWbBktPSY6xrxMo+gL8vQBunoLsk0jb0onc4s4bZ/r/luZzm90dkk9AvCKZ4ng7oN7H+/TOODpusI3fRTFng79pecmyXmCppsgUyS1IQKOLXW6Z+vVoCecrKmou2M5f/pUvjfqJDzajvmDZpWTMHQC6jy5YHgOxBKqT3rqhd/7vCkuV1rfHMovCUj/Flf9v5uljxEPB1twHedPm3pBk7/dKw+f1ep58NwCgCr7bfMU74b0FbVXH3BOBb4+zct/jq0l1JG7UoefBIocszO+1PKitElHZphoGzvJtXtWA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by PH7PR12MB7164.namprd12.prod.outlook.com (2603:10b6:510:203::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 11:32:21 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 11:32:21 +0000
Date: Wed, 16 Dec 2026 13:32:12 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Fernando Fernandez Mancera <fmancera@suse.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
	edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org
Subject: Re: [PATCH net-next v5 00/16] Allow compiling an IPv6-only kernel
 network stack
Message-ID: <20261216113212.GA1917794@shredder>
References: <20261213142444.4623-1-fmancera@suse.de>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213142444.4623-1-fmancera@suse.de>
X-ClientProxiedBy: TL2P290CA0024.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::8)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|PH7PR12MB7164:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d8aac3e-722a-4c3f-770a-08df5b683f8f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|56012099006|11063799006|6133799003|3023799007|18002099003|22082099003|261022075727099003|261009223027099003|261022105027099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4v6/gkAdwAx5sW2XGBDh0z0evb2lZ5d6iiflKS69BYdJLYKw/RTRTW2L3St/elpogTd2PP3iFSwz2avRwUoTOLyBf5Gxf13mQFH+TYqZUfOhefGmhqG+xwcyabSn/jtXDnJksM0kkFGxe2db3aszzPKl84RAR64ggYHAUcy4S8KSMgCvGLObOH8TVZEQEH/cimumcdwIGN/masZc6EK+vvn2eWmJW+5UyJky8pAgj6KmAN1YKpa6Xu+atm+7gZNX0TEPPiohmpTs+g/TIoW6mAAHuRdrfDAidkp2COJ7I5HI2Q6aiFkrRtARO9nZGDePQ6NSWx7AvA5ZfKnOs8hw0u/XKAxrm6UEPcKDCYlkZSj7zj6z0JV84e9tYL56+UOIZP0buGGGA591GAcIRJmXBMWqund5463ZTtYApxnDbZhul9W9aMMD3vLus5rjWEtCIq6tzDW66c/8H60h8fHb7+MYT62+CBtldqeLHLUwXUuD9kobhgrHkQiOR8Js+sY6yz5DkbQHaVRUYYUPKvv2P2sP9OrEChz9SskdbpA1oq+1X+5yNGS9bHvde3JhiPDPNVq8kmxFl6fF0f7UeE7/+vRY4yd+qcFNQ9abNNKOETBX7w8kLHKPaDRscAtB6TPirJQ5DjtoYVqY5yo973/1iQ5G7XzqhP+yWNbVTRR71qk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261009223027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Uh62mwsaiqIUqH3JQ4D3zuSlwQnKROZpxEdxpR3j2irL3UFSYDYeTLc75oDn?=
 =?us-ascii?Q?Qu+qt7w5x8qqtNO6bP3jOLj3fPmkj7A8Kqg8Gou7s+8GIoRdlpfOfTAwvW3e?=
 =?us-ascii?Q?coP3eDDHKUIejj5SWHymPd7bXlIWM0z65StQi3OA9JW1mL9rwA/vVbyLoXCR?=
 =?us-ascii?Q?QGa7U7ZKfLVyIigyxbhRtm1KYalwpzJMtb/XaHQKKVB5wO12Px21XuEY3RRJ?=
 =?us-ascii?Q?0+EDBozIO3022G84G4AdP2b0mIZiJgZ1rlKLbl83PDbiP8YYrf8UiJzdVMvk?=
 =?us-ascii?Q?7qOeQ1BRMWAh5ZeTTPbbQggz7IWbCIez05VaP2+ZS4Y/BADNwWzYaUsTi3c7?=
 =?us-ascii?Q?rJA474w09y5OFO+Dsh663N2bsfwhhqLBEaUzgCZQASa36iE1OGdH4paXdcNM?=
 =?us-ascii?Q?EQCmhL//O3QI66R3LVWKUf6BizMURXcmA05H19+AZq9Vymhl6Sq1SAt+DypX?=
 =?us-ascii?Q?JPksPJhW8LrwV3yMy+ndRYBDahf1fuM/YpbLkGyCQVE1mQhlK462TDWU6tr2?=
 =?us-ascii?Q?WtkjO+wBml+7QNwTsXTKJdy25rmY/9PV8SXo7xmuHQhm363MXUwNaD/z9rt6?=
 =?us-ascii?Q?EwH+pD8eTP8THqIq9HJzaptXdMM38SMqEsXj0tVvTf/TISsmk76IMM3pKftP?=
 =?us-ascii?Q?3anuqoutMCZ2zh5NJHDZj1jSlvyuJWFHHqIlUjWH7KOGNGiROrDX817pY9Ve?=
 =?us-ascii?Q?EU0MnDpkWwdBn3rzP44pnJYJMdLpqWHXyRkM69L+pfB2LFReBO39iFr27DjG?=
 =?us-ascii?Q?Kh+P0WGbcIBQ4wTeBHFL8cn3MHL5xZ3IW7u4nm3H2dzTuvkB26an0YrGE7sl?=
 =?us-ascii?Q?CMMQVExUVtq61RbbF/XMZsYm7DqndyUAcSvORbHRcL62fziFS+RnTvcRr08A?=
 =?us-ascii?Q?9yzZlxeeyB1vYDWBQpg4urmJ+SSnuSfQkRjZ4+f+UYjn9lL3OoUoTyHTKF6i?=
 =?us-ascii?Q?cTSXWcSP7+A2DkvDYPU3x81C+Mycs0oJ9u9EogBPEtBUGjyf1SwKBTwPe3OD?=
 =?us-ascii?Q?JeFsVDQECpjDyeLT+/dc7MJyw2Y84OTWbjSrhTmfXXdYQERXklGGIUgDTqXj?=
 =?us-ascii?Q?l3rSxmc/dQ6lkBjXDDgMXuEUrs595vzfmNr9wQQoyJFZ3fVX5IeaSY2TM2SV?=
 =?us-ascii?Q?EwA0duL92GPuAuyYokeZ2JL5irmGCfbQRJSeCJfeZ6hGzG+zyVUDZoVQ0jPA?=
 =?us-ascii?Q?UtY4/JsKnEmUW3E7R9X27jgSj/e+VleYcpI+I7tNjeXyc2VGZ2+gmtaIzRi7?=
 =?us-ascii?Q?EtEIN0XPa9IZw60FEj6oY7MXw4GCqO5qeO9/y5bDk78UT/2/BfZ8FYmffvnc?=
 =?us-ascii?Q?Yn5/ByDRXNdg1FovDvjRHCXbVODY4hdP7Xaku+PAfHY2qxLkBx9lcQO0ND7p?=
 =?us-ascii?Q?ndyriGWk68nqKNxxo455SivlDH5rjucwOhhe6LnvGK1CAfcwTCypjn38uVAG?=
 =?us-ascii?Q?XCr45932iEzjgWuSOTfQIpmBJlbYsQEZfQq3QRVX7y1QKXZmCM7Dutr+5H1A?=
 =?us-ascii?Q?HpH/6e+WUk7qkp1L1ef15SJgydKuVDqWJcXTP961yB7GR6sPEXxoH9yTnHiG?=
 =?us-ascii?Q?6vmsPlJbNyshdiqGsbQ6SnXeKMn957On1iwHa+4Tcm/EVmdnAvri32n2WBP2?=
 =?us-ascii?Q?o2/kqgsVAk7NhQ7ZLcgG3+2YVGs41IwqjYPRvwuv0smWKMpei0G19Zn9UXH4?=
 =?us-ascii?Q?HU96z/U02X2XYoXHiYlR5IY/gybmKoUHBVq3waZccWOO4JvS?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d8aac3e-722a-4c3f-770a-08df5b683f8f
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:32:21.4380
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qO99s0D7lZN3kixQQrxtaKboPMqSKK+GK2uaOm3wz/no/78NTkPXjqDbzWXZgOxpEC/SKC3DjbuzAbOSjU0CQg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7164

On Sun, Dec 13, 2026 at 03:24:05PM +0100, Fernando Fernandez Mancera wrote:
> The primary goal of this patch series is to enable the compilation of an
> IPv6-only kernel by decoupling the core networking infrastructure from
> the IPv4 protocol.
> 
> Historically, IPv4 has been intertwined with the generic socket and
> transport layers. By untangling these dependencies, this series allows
> systems to be built with CONFIG_IPV4 disabled. This configuration
> targets strict IPv6-only deployments, constrained environments, and
> specialized appliances where removing the IPv4 subsystem reduces the
> network attack surface. To provide some numbers, 0.3% (32) of the
> released CVEs since 2025 were strictly related to IPv4 code. While the
> number is low, it is good for users to be able to disable it if they do
> not depend on it.

These numbers are not very impressive considering the fact that CVEs are
assigned very loosely ("the CVE assignment team is overly cautious and
assign CVE numbers to any bugfix that they identify" [1]).

There are also runtime mechanisms that users can use to reduce the
attack surface. For example, dropping ARP/IPv4 packets with XDP/TC/NFT,
preventing the creation of IPv4 sockets using
BPF_CGROUP_INET_SOCK_CREATE, disabling user namespaces, etc.

Were these options considered?

One could argue that with TC/NFT (but not XDP) the IPv4 GRO code is
still exposed, but AFAICT CONFIG_IPV4=n doesn't disable it.

If anything, I think this series is going to weaken the security /
stability of most systems due to failed automatic backports. See [2] for
an example of a patch that wasn't even automatically backported to 7.3.y
because of a trivial conflict.

[1] https://docs.kernel.org/process/cve.html#process
[2] https://lore.kernel.org/stable/20261109200127-failed-7.3-7308ef8b4a67@kernel.org/

> To achieve this, subsystems with hard dependencies on IPv4 were modified
> to use conditional compilation guards. When CONFIG_IPV4 is disabled, the
> affected packet manipulation routines and routing hooks evaluate to
> stubs returning standard error codes. The INDIRECT_CALL_INET macros
> within the transport layer were adapted to safely bypass IPv4 function
> pointers without penalizing the dual-stack fast paths. In addition,
> there has been several code splits for UDP, RAW, ICMP or Ping isolating
> the IPv4 specific code.
> 
> Every Kconfig symbol that gained a new depends on IPV4 was audited
> against the code it guards, distinguishing genuine hard link-time
> dependencies from options that were only conservatively gated.  Where a
> symbol never depended on CONFIG_INET before, depends on IPV4 || !INET is
> used instead of a bare dependency, so pre-existing CONFIG_INET=n
> configurations remain buildable as before.
> 
> Finally, CONFIG_IPV4 is exposed in Kconfig as an explicit boolean,
> defaulting to 'y' to preserve existing configurations.
> 
> The bloat-o-meter diff and size output for x86_64 with dualstack and
> IPv6 disabled:

s/IPv6/IPv4/ ?

>    text	   data	    bss	    dec	    hex	filename
> 31608053	8913174	1145484	41666711	27bc897	vmlinux.dual
> 28809691	8183494	1101724	38094909	245483d	vmlinux.ipv6
> add/remove: 53/19751 grow/shrink: 65/601 up/down: 740100/-3490467 (-2750367)

Please provide the output of:

$ scripts/diffconfig ipv6.config dual.config | grep ' y'

A fair comparison should only enable in the dual-stack kernel options
that cannot be disabled today. Otherwise, savings that are not the
result of this series are attributed to it.

With:

 IPV4 n -> y
+CIPSO y
+NET_SELFTESTS y

I see:

$ size vmlinux.dual vmlinux.ipv6
   text	   data	    bss	    dec	    hex	filename
29297648	8280542	1101868	38680058	24e35fa	vmlinux.dual
28972134	8236478	1098092	38306704	2488390	vmlinux.ipv6

A reduction of less than 1% in size.

And:

$ scripts/bloat-o-meter vmlinux.dual vmlinux.ipv6 | head -1
add/remove: 5/1436 grow/shrink: 30/177 up/down: 50858/-373899 (-323041)

> Performance testing:
> 
> Basic TCP performance validation was conducted using iperf3 on an AMD
> Ryzen 9 9950X between two bridged virtual machines. These benchmarks
> verify that there are no obvious performance regressions.
> 
> Kernel / Configuration            Traffic Type    Offloads ON     Offloads OFF
> ==============================================================================
> net-next (Dual-Stack Baseline)     IPv4            20.8 Gbps       7.22 Gbps
> net-next (Dual-Stack Baseline)     IPv6            20.4 Gbps       7.55 Gbps
> net-next (IPv4-Only Baseline)      IPv4            20.9 Gbps       7.86 Gbps
> Patched (Dual-Stack)               IPv4            21.8 Gbps       7.77 Gbps
> Patched (Dual-Stack)               IPv6            21.7 Gbps       7.35 Gbps
> Patched (IPv4-Only)                IPv4            20.9 Gbps       7.91 Gbps
> Patched (IPv6-Only)                IPv6            21.1 Gbps       8.06 Gbps
> 
> Follow-up for this series:
> 
> Future work decoupled from this initial series includes expanding
> Kconfig adaptations across remaining kernel subsystems to support an
> IPv6-only environment. This includes patches for network bonding modes
> that assume dual-stack availability and analyze Netfilter nftables
> expressions and connection tracking to ensure pure IPv6 operations are
> fully independent.

CONFIG_IPV4=n doesn't seem to be very usable with this series. No
firewall / XFRM / NFS / MPTCP / multicast snooping, etc. IOW, even with:

104 files changed, 6824 insertions(+), 6331 deletions(-)

more code movement is expected.

> The main structural cost of this series is the code movement from
> splitting IPv4-specific logic into new files, which will make git blame
> and bisection across the affected files more cumbersome than a purely
> additive change. Where possible, IPv4-only branches were expressed as
> runtime IS_ENABLED() checks relying on dead-code elimination rather than
> ifdef blocks, to keep the preprocessor-guard footprint as small as
> possible.

Not only. As I mentioned above, this series will most likely increase
the number of failed automatic backports, which will reduce the
stability / security of existing systems.

Is this series motivated by an actual production use case that cannot be
addressed otherwise? So far, neither the security nor the size argument
seems to justify the churn. TBH, it looks like the goal came first and
the motivation later.
