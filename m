Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798535604;
	b=PVf9pmfGWvHHFR07BBXiMiwIJF5gRZBHVqFE3NA1iOQVxMC1BrTAVMFXQLwQJdpprMMn
	 iA9MXEiQ4OLNO7JrfF+YKdLXdgVD+q5sepzjp22wWADJ5MJ1sW5dk844qQPrttTV/1Dzh
	 ZJ8qqxtA1y18aTH5eUpe6ASdy2G1Kvh51FL82oZtNB9b/Avs0Igb3V65+UiZMxCg50RlO
	 Xwv5+0BX+g81lkrKLgCGt1LLST9d66SFUYrgHeTwr0/ZK3o1ThWmjo0OYS64Lvu8gTont
	 gDpRZZz1HlqMeGwr90x7AZoJgUWjgHSFOlHeM9Df0pnRZohBEVes2hYk0DZinVaPhyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535604;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=cCSiztCiO536X0KfbGDljggwTqmQNmjvMchPGQjA3OM=;
	b=3PRKODzIvgUrOjGQUn9kPqkka2VUBhRVSc+9xZUGJGJmTNxFmLPsmcC6nV7OpBqgt8Jd
	 JArHfgv49YyxA+S7d3jILOCRICjUlgNN8+eKQnoHJYM332e6uaMvK9jGkxX32QOw0Ont1
	 4DkX6JK4xKMy+jiDzQO9fgf2rBb4pfEh5y6W3JM1G5MR4dVUFEPwtrsn+/i16bfnHXV2A
	 IF0yO6XbzREPaMyDxNsEboxrugDg41epHc9e2c7Ul/JFqNFvA9JmfRJkcCsFOcpWxqfXX
	 jpQ+CMw5fx85wIePiPZeVmON3zj1UldbiVuspqz81UhqZ4EtlU/jv4Lut0/6WTUqxfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LELxuxW7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.34
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012034.outbound.protection.outlook.com [52.101.43.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB18F606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 09:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB18F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LELxuxW7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g67B+hjy7LmPh06NoMCG5gBBcVqk1kvc1hYWFJ0LQHJQ511lmfJqNTJMQKItQMD54QjdeIo0wjPdeLzXNV2B9iTE2ir+T2UeI5mdf2ilv1vlk9/hHaHd2CBZHe9ISDjN7AritRDHE0mY/LRuR1BRyDefrWChDajSf0SwIO8HJfDQiQ2Lch2npQt5C681JjsxMxXdjXgGoWwWYSzOnevYmwj3XRn2Vsm/+97uJkdEh8MvXyB4pKtUXKHsv3z/AavtmvUPGstw9DeE7fb8xVAxnyzNITj+pLyuV+gvjzaBcpC4mqhVxiAUESRjqRL/OSqiDtYI5Pvq6jIe1afz8c1kpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cCSiztCiO536X0KfbGDljggwTqmQNmjvMchPGQjA3OM=;
 b=P78HO8lDVFB8zyg87VJeDea5+qQ1xdrFUpwB16LRFqIvQHLQs3rZL3Qim9I1plazVJZLl0MpbGgq3SPw8lW7CJcgVloAKJPNuxf1n6d2l3rSD2iCKHbnbdc4KDQWw/ZFHuye+iVBRTdck/7ZUhVJoXj5iGKmJXR8MhOndl474OrTtXJ3RGOmsz+mg9GZdttuoYC7wlLtjVk23swsVoVDGFn6OYXLWTZMS4YjXGB+7RAgZ7/k6a7lMOmu6Z/QcQQjs9uwcycPxDJ0N0qFbb5QIQ9VfKnynUHWXIFIuRqV+v1gFpBQqDHWvePo1kQa+PWoADIXqGwA+NQU6XciBwnHXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cCSiztCiO536X0KfbGDljggwTqmQNmjvMchPGQjA3OM=;
 b=LELxuxW78WAdoQ/TRIAud5JqFz0/rluRi9jjNL5sx2ZXHHshYp2BQEHcm6SsyxIrULduIjnQtduUet/6fXGtIz+u41c7hsVs1LyKADw6OOWiIaLo4UbuV7EKjNHXPgC65kXb15EksbRqLb5pFQJcf0FsLJlMdnvvkzkEKDPMJbb0HLigvZFFQB4GWPb8OFanS0oESnNQP/frF0xkUGXZA6nHUki23XuC14nVmpzgt/zxKkjgJ38w8p+Ir8mmbkd+KWBRUIL2FszS+NC6vgAeXDBvkZkZ5caTGgxIG6ErOPOV6qEQ7cUaRVFTrDHqQD/IMOPdR4IUlGvIUvlQOo6+vg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SJ5PPF4D350AC80.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::993) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 09:13:19 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 09:13:18 +0000
From: Ido Schimmel <idosch@nvidia.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	willemb@google.com,
	horms@kernel.org,
	dsahern@kernel.org,
	alex000young@gmail.com,
	patrick.difa@gmail.com,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net] ipv6: Do not mark temporary addresses as permanent
Date: Tue, 29 Dec 2026 11:12:17 +0200
Message-ID: <20261229091217.664217-1-idosch@nvidia.com>
X-Mailer: git-send-email 2.98.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0017.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::7)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SJ5PPF4D350AC80:EE_
X-MS-Office365-Filtering-Correlation-Id: 67b5dd98-87c7-469a-a228-08df658bfa65
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|261223233116899003|7416014|376014|18002099003|261028144727099003|10067099003|261022105027099003|261021121427099003|261026140227099003|261021123027099003|261026121527099003|261009223027099003|261102123227099003|261021135927099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	+S8EetW7v3DKWfU5dqQthuTgIRGNR69PU+Jx1NWx943YzExEIVJUvbwpbYfRpnp83tswVeAj9ag5yLDLmfilcNTNH5Nv8I2J0Qd7j+kr6uKFm0BuNa2BH4MZPnY3sgSKtC1osB7Nf6aTvwqUbe2wMVDSnAabtdiK18rKNAnDJyl4V4aT73hTTj8pJ+GXsYkdMgDV/g9tC86Xp9I41h+qOfxWjeJR0cIJ/pbnEH2Wkp7/zQWVjy67PpYugjDyR43upM88mQXTu7CsPZF9LFz9YgWx8pNkbf4cow0qFGf+67d9fiGYeLjNEECq+3z6XS4VLoaGKTsAPJM9TU64B/KqUcbErAjmi0PJ+axVeII/WZBtOGjN16gDppwOk1n2XND0LFHJJzt1LnL9DVika0I4lDSpxx2m7+Ec7JUHmCm/lCZRr+q2yG0soFypQQ7Cjpdx81q/4oeImfArcq8/x+ZalfHnYDs28EybvPV8Co4VM2eWt8JTUkul++u2dE8/QFSv3nOaj44+Maa/QrrRsCnSVLSB/Il+duXaSybMCGCeDPXsFwi1DUPIlbn6iSb77bQMm3A5kIeiE3loLfu+VJS+UeOeJeYs9NKzbPfMwvbjvDkynRKoJhIKtHjnex0zXh9Hx+YUa6Me5EPKkwqHF04GygCMLHVNagVz0ipBL/uOYLI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(261223233116899003)(7416014)(376014)(18002099003)(261028144727099003)(10067099003)(261022105027099003)(261021121427099003)(261026140227099003)(261021123027099003)(261026121527099003)(261009223027099003)(261102123227099003)(261021135927099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1dDTj8t3uqE5aAJzMm6KQtIJvWHzi2V/IQDXQoH2JtYe7cqEd/IGEQ1Xs8a6?=
 =?us-ascii?Q?+c2WnRwpWeVby8UrxfdQyhjrPwc2yUTEV1Y5FXRDweGDAwcEyssvd2x2WUYK?=
 =?us-ascii?Q?xgPUEZRxzaAMcYXPh6Z7f6YUEnYbKvnrPDRkDUEP3j/scR7RW18Gj3k9C1lx?=
 =?us-ascii?Q?mCBi16T4ahDMZiQA52fz3+Wz07Mi0bGvhPqTABxWBPfj0HC8nOxcJCn2u34E?=
 =?us-ascii?Q?MUyOdnBQqFgL9wCc5snW1UhrJvHoTeRxl+jOuzQTAzy2gHOM6EA9892yoZdy?=
 =?us-ascii?Q?WR2PEvj17o/ongMxAycr9iWGNUs9ARAo5uelN0ZdGyzVwKJj8Ur+b34GmIOi?=
 =?us-ascii?Q?vJ4q2Zbw4LGWCIDA2IVMRiT9pSs+a5PpDOV6ZC5FIR5Ei+LA0J7Ljkak5eyX?=
 =?us-ascii?Q?hDusKaGBTnrUvHtJ1WcqUKXiHM20MjJ+GOYDd1ucjkBCJ50mButYan6qigxv?=
 =?us-ascii?Q?XAXDZ1Dmop+TzmYs2YsS1UjURs0pSvIrGoYEsVAiZG7lCL0wcYtLCZQYfaUh?=
 =?us-ascii?Q?796j+JafFYMCozmXJMRs6K538WuTITa7xEbkGmqYygVKcLRNGTf4+P9jGcf0?=
 =?us-ascii?Q?r9/LbhWO8rQuzRjx64t0pHilTkg371tSHwb5jm3a4wAjgW2QAYhnB9+F//8m?=
 =?us-ascii?Q?XxNw+zoroLLI7PfIrXum4WjnR2le7bBIz2FyCzXqoDnz0jg0KKosTp5NXWE+?=
 =?us-ascii?Q?l+AY2ukZqB6CzdKsZOAsdcmrDuDABgmfn3PQ2+ka2ZE/o8xEzAoeXEcd+w4K?=
 =?us-ascii?Q?Tw2/w41aETbQtjc3O1WiPJ+ccchiz3Gv4KILNb3c5w0aG3CYnsSa01+/L/H5?=
 =?us-ascii?Q?Ywo1tb+EJFr0aQEz58fq7mRQmiffWyjJTRkwEdm5Z3tekl44rt8T/9iQaL+S?=
 =?us-ascii?Q?7gxlhS4Ys1HoUggDRPvuEKOchwmLX+9RDRpNAjHW6Yca4xaOtedN6Zb7pVqA?=
 =?us-ascii?Q?Ra6MgVneXQZKXVvidtyf1cpoWnrnYARYwKyc1stfuHSU5WeVEoKE4xoG36AJ?=
 =?us-ascii?Q?EiQlkmGWpju5Tz1mlKApYCrvmrwRWjjOSmo7uGtvvOFzKfgAj4CmAPzG1V4n?=
 =?us-ascii?Q?4ZaEWG2MF3mVqnBoGxttZKy8ag3W4fbBXSJbxqP/Pi0VW33/OErf05uP8JH4?=
 =?us-ascii?Q?NqUT5GGAoxUxnAPUpW2J3z9w0GpgSZJFHmEWCd4dTc3nF2PF4sgbn9SFEs6G?=
 =?us-ascii?Q?RHAFK7cBboJdmN8EyvBVDDyv71p84ZPPjOe1aKuynD9uU1kxtk/VCy5fs+yS?=
 =?us-ascii?Q?UbZe+OaUSJfpEC34E40DnTORmSi1I+px58obQuVpvudvUW8RSb0b0jx5DEXD?=
 =?us-ascii?Q?6q77XL4/75NKf+PndI4XpjQcGlKX155lTVy3/p5kqli1HmNIj0dvSOd5aXOy?=
 =?us-ascii?Q?gdidWtyPcXssZisFrBOpCEzdq/SHjP0mGoungRBBuMjQYB7qOYkEz59UCZFv?=
 =?us-ascii?Q?xOXOv3q/FTiZZOuFEkAAxquPHnxRdF4S5D3Z/oFUoaNca64cs/DK3NdOQUo3?=
 =?us-ascii?Q?dfHrN17clFhXUuxQQYBAdbqhonkGuu5hGTJ046lfW+o9GVRNNyegqm3IYmEj?=
 =?us-ascii?Q?tfkqe0Zj2jrnF1gZ/xi4y4lfHjNNTWhz5AcwlOYF2qx6GJUOyMOiALL6IheL?=
 =?us-ascii?Q?w5yIkijWhG0BlGJ6MshLa+5RsZgkSLxEun7w/HK5wVjNRIPYtb4mruY9NN0F?=
 =?us-ascii?Q?daZG0dCaoMAvxJFN66929y5iWA+1hftrZJrtGID2r0GUoMZK?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 67b5dd98-87c7-469a-a228-08df658bfa65
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 09:13:18.7885
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L8eKNkPfHmsoEJVVtN5BpH4jMACtGAA9vgKFwUOG00EZ1Mbsue1ulzqPjbHwlraHFH/UQU11vu1gIbsR47K3zg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF4D350AC80

RTM_NEWADDR marks the address as permanent unless the request carries a
finite valid lifetime. This is also true when the request replaces an
existing temporary address, resulting in a temporary address that is
also permanent.

When keep_addr_on_down is enabled, addrconf_ifdown() removes such an
address from the temporary address list, but keeps the address since it
is permanent. A subsequent deletion of the address calls ipv6_del_addr()
which tries to remove the address from the temporary address list again,
resulting in a general protection fault [1].

Fix by not setting IFA_F_PERMANENT on temporary addresses. Do not reject
such requests as they are currently accepted and user space might
inadvertently rely on that.

[1]
Oops: general protection fault, probably for non-canonical address 0xdead000000000108: 0000 [#1] SMP
[...]
RIP: 0010:ipv6_del_addr (include/linux/list.h:264 include/linux/list.h:275 net/ipv6/addrconf.c:1344)
[...]
Call Trace:
 <TASK>
 inet6_addr_del.isra.0 (net/ipv6/addrconf.c:3163)
 inet6_rtm_deladdr (net/ipv6/addrconf.c:4864)
 rtnetlink_rcv_msg (net/core/rtnetlink.c:7169)
 [...]

Fixes: f1705ec197e7 ("net: ipv6: Make address flushing on ifdown optional")
Reported-by: zhuorao yang <alex000young@gmail.com>
Closes: https://lore.kernel.org/netdev/20261201122605.8080-1-alex000young@gmail.com/
Reported-by: Patrick Di Fazio <patrick.difa@gmail.com>
Tested-by: Patrick Di Fazio <patrick.difa@gmail.com>
Signed-off-by: Ido Schimmel <idosch@nvidia.com>
---

Notes:
    Sashiko:
    
    [Severity: Low]
    A temporary address replaced with an infinite lifetime is no longer
    permanent, so had_prefixroute is false when it is replaced again and the
    old prefix route is not updated or cleaned up.
    
    Answer:
    
    Pre-existing. A single "ip address replace" with a different metric
    already leaves a stale prefix route for any address with a finite
    lifetime. Unlikely with temporary addresses as it requires two replaces.
    Can be fixed separately by not relying on IFA_F_PERMANENT to determine
    if the address had a prefix route.
    
    Sashiko:
    
    [Severity: Medium]
    Temporary addresses with an infinite lifetime are no longer skipped early
    by addrconf_verify_rtnl(), which now takes a lock and calculates the age
    of each one.
    
    Answer:
    
    Not pre-existing, but noise. It is one more lock in a slow path, only for
    temporary addresses that were replaced without a finite lifetime.
    Autoconfigured addresses with an infinite lifetime already take this path.

 net/ipv6/addrconf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
index 28870650f928..2f0085058bf0 100644
--- a/net/ipv6/addrconf.c
+++ b/net/ipv6/addrconf.c
@@ -4957,6 +4957,9 @@ static int inet6_addr_modify(struct net *net, struct inet6_ifaddr *ifp,
 	if (!(ifp->flags & IFA_F_TENTATIVE) || ifp->flags & IFA_F_DADFAILED)
 		cfg->ifa_flags &= ~IFA_F_OPTIMISTIC;
 
+	if (ifp->flags & IFA_F_TEMPORARY)
+		cfg->ifa_flags &= ~IFA_F_PERMANENT;
+
 	if (cfg->peer_pfx &&
 	    memcmp(&ifp->peer_addr, cfg->peer_pfx, sizeof(struct in6_addr))) {
 		if (!ipv6_addr_any(&ifp->peer_addr))
-- 
2.98.0

