Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797496604;
	b=fctCAP9ko+To7UWQ83qGbJzmh9Kkkis0p7EpLuKokPPK5U4v2FTJ/JGHI4gkOYHNWT3M
	 z3bEBggrOg6tiplSn75BIg7thuyJK5/ar0n0YH2Kjt/BhxZeLLRyM0BsslrnvDX9PqmzQ
	 AqpSan2ySaVbVrTc6YpbzhZTmphuw2175aYmZa3EbU5H2YIArCw8AmFTmfyYXW43+lOs+
	 C1FysTzBby4FjW8GVEvsnKYzpzxkx47guNfsyaCLtEP/EyYQnyIg0SBnZRadOo1EbJ1hI
	 Rg6J6O6hsTVDKFa9Zdv6iCrbqsKC3MJ3kBZLYw+21YQlyFzRt1//73Tg2/GM9orrDTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496604;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=XIc4NTu1QryJdNKabuQJwPN7DQT2pLc+ZgnqXuGPtGQ=;
	b=KiVJ1f3I2Bq/iUwlj97/nMF+lZ0S+lLJ1O3/9pIr9/Bl7lUs8XrsU6R6qLLmqWaeVRLl
	 OBClw3ybAMVfkADtSMAnjTcsNrWBJNGhppTkmNgG6jdoCaaFWOEKpqX2dg+6xbU6a9RjO
	 S+2w97uPqEEoLNgu5i8HnSLFaRcoMK8CsrMydgdc0dKbkTUMet0hVEpmOrxYRZowa8k2H
	 VhWckfazOSzTyBaro/H3mWzKEGf/QKbl1ctDxQkaenOuBWUnKOuJ+3p8NPMrQJMtFbUAF
	 JDV10mjDGrZIv26vYMNffw/7Dxcu060YG4JOdyzVF/IYAtBNYdbnRP5YpN2gbfTQ8mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=wwPU4Zei;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.36
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010036.outbound.protection.outlook.com [52.101.84.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886FA606A693
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886FA606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=wwPU4Zei
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OSY2tKjrrxcGPsLtDhqNIVQQgN2qXEZt8zBuqiWjkIT13c2waBd/KzAvpvnebO/vYzvSiU/SqW8jUaZjZBsutjNEC97ikzMhNUjuK72VB5TiCadhtuJs1TpJzB48ZW5HnjL5HxPY7jofz/aVsxm7gCC3xxjy4rK7cp90ZX466XO+VkKOGN+4Zsljf0K88Pu6vUkcqNrcJbhWNOJ3ArUxMdnlzbLgQYxm0OPBMFMyGmneYj6ncEHN39aq84nUTDiiTAX7FxZUWcVmTrKsbCcZcWVYzMqWfZyuIl3rpBkYnWBbmmGqmJSP5KPzEI83P9rqQAoigXInMU78jr4dDZuZ8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XIc4NTu1QryJdNKabuQJwPN7DQT2pLc+ZgnqXuGPtGQ=;
 b=oBiUrVA86Z2OLMhUo1fsvzv0u+t1XvbeL3vcpC/5kgZNqrqMhDu/JtjhskjM4v964h5yhq6fHfdzlbahHe2vNpf8wYxkVIPL1OzcSZIEjFQW8hfZ9mij4HodFWDHYvlTpHUJjaSDyzD474iR3XQTIevbWgGGFAyYIIZ9R4sDQSu7dUwU1/oSKABrEDF0tzz0n1b1FKaf2buEiCkqCddWJLLmWGrkN2CTYiAHMx4eWLszGcBwFsM5C4thnfeouawzPmd6EfOyyKFYMI51sLbpXpvnNuiPXiEcael5Q4htIaNyeD3zdTH1LnuZVAhjIqXNXLLXuEcVSFOuR/vDJ4O2Aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XIc4NTu1QryJdNKabuQJwPN7DQT2pLc+ZgnqXuGPtGQ=;
 b=wwPU4ZeigY7SwsuVqEhVlszHppDfnsywDi7tx3gLaYRoSH2Vm9PfdANBR84l/dU/FAKD4FRQg2DqVc8vI3lzRcPGgEWa7I0yFx7pYfLe1Yfl6oi+z1a6qZnX+g9rIK02sKqpLCrMszsyonYvVJEPk6IPmZi0E4VX5pVpsSavkbMtYirNoUIVekIJFFrU1f+zgY06sDKvS+hygwvh+u+fy2sVAcdgKiIEmbr16MbLMF7V6BS/2PovR1jW6rp2i0x9sXftwGkKmDv14hHa2jJ+ziNW93rzM1+W5kgvpFsetI7gOr873RtYcwv++7+WlriFoRM692Fl+bYg629V4+J/rQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 VI2P189MB3564.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 17 Dec 2026
 08:36:36 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 08:36:36 +0000
From: Tung Nguyen <tung.quang.nguyen@est.tech>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	edumazet@kernel.org,
	pabeni@redhat.com,
	jmaloy@redhat.com,
	horms@kernel.org,
	tipc-discussion@lists.sourceforge.net,
	willemb@google.com,
	Tung Nguyen <tung.quang.nguyen@est.tech>
Subject: [PATCH net-next] tipc: require global CAP_NET_ADMIN for netlink configuration
Date: Thu, 17 Dec 2026 15:35:43 +0700
Message-ID: <20261217083628.193036-1-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR01CA0003.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::18) To DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:10:472::8)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU0P189MB2369:EE_|VI2P189MB3564:EE_
X-MS-PublicTrafficType: Email
client-request-id: 519239ae-36c9-4047-be0b-0a93e7d2ceaa
request-id: ce8c240f-033f-4579-bca2-08df5c18dc98
X-MS-Office365-Filtering-Correlation-Id: ce8c240f-033f-4579-bca2-08df5c18dc98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|41320700013|366016|1800799024|10070799003|5023799004|11063799006|261026140227099003|261022105027099003|261021121427099003|261026121527099003|261022075727099003|6133799003|261021123027099003|18002099003|3023799007|56012099006|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rX5qyQldX7cKLdcfI9uzQY6QWHg0ZOEU3qRwEa9Hc7c/46tZBtQ1GDgkXFQtiHipgDjOpne/xr0j5m016opjqAzcNTo/0vGQh2XiFSCH0GEbHjK29pvmVGcEQqQGdpPSaIrFnIDYgVqO8XxKkGrXvjnywNRXVn2TDY9hDnyZEL5koiU6zJUo8+ZzKs3CR7YrPgB2XpGtR9T6owxj9BVOPHbsz5gk+DW7DBGfruXskmYnj6PJfo6mAykyytt7G8GfBJDZwvrhvozE2wPdCnhjElJD1GCqyoeFBXX1j+2+rVN6S04w2f/p6hgmbaPF4q5KkQ0trh0Cmym/OwHE0dy0aLtxIquNv7FhzDvOvE8TBcIjlKrtIpdBpoDo+Lv43NmCEIk8vzU+EZ7JTqLXRfTffHbruGPfQkWZYrQg3QLZhr3Tp0ZZxHH0Yxhp/nha9zufCKFKFkNbwzCrw586auUAEJ/Y2/kKS83nF+TwpOt0x88IjcLwNebe43h6lkT9WlFcmD7hZJ23vsg+l0b8qoHQGN+Ke9bsf9FiETQjVGyxkpyMw0q8A6mUqqrdjVXe/hBhUcwazfmLInptbKbzNXFwXlw2x3HzI7+RdtCLN1RyHYovKve+yZrDfaMRPc4h0CQCKFNo2yRk4Ypv7ml1mdFk66FEL/NeJLN7rF4maIIqKUY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(41320700013)(366016)(1800799024)(10070799003)(5023799004)(11063799006)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261022075727099003)(6133799003)(261021123027099003)(18002099003)(3023799007)(56012099006)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kwvUu/NfaoOQek2yhb3AqaW5009MNADgfZVwvLZcC/eOUe7YbegLNtojpOO5?=
 =?us-ascii?Q?a4AIWVDURVfSaY8UKk+oQ7AzEdIDtGkYUtUaMXChLu92pn3zSsDiDkVZ46zY?=
 =?us-ascii?Q?aJb4sLQ6vUdenlWE+C0z7DVXIkbE9UQGzDXGRNnjpO8q7wukY+UWl+1a4uPg?=
 =?us-ascii?Q?ptlwb9xCjFIN3KNx38+jTbNEmteR/xz1ZDIGILCx9m+oFc6C6nACAJnsnA1s?=
 =?us-ascii?Q?/opjMlD0pK8AfkpFVWJh4fqA/pb31Nk54183JufX3Al9ktfn56/d1wlrJ7sL?=
 =?us-ascii?Q?/Zn+sN6fAIu97PJCwXJBrszMX5A4IzyKCRe+Wdl5+YvehgEsXCZZn7PlHGq/?=
 =?us-ascii?Q?JH+zuMge87WSaV7WoSJoaGHbK4Q9eSQBzb2sgiCWevuNrDpfhhdyXr1fRClj?=
 =?us-ascii?Q?VguTW1Kvg8q6fKvBYBXiiVp+90q3yauUaCFTOF86DmZDE4Bx/n/bzoM5hkae?=
 =?us-ascii?Q?cMveJOCZ48D2fkCb9D1WMAGCG7dRjzVuT1P2wZaDc7lK36OG0avkZuzp9QM7?=
 =?us-ascii?Q?qtXVLug9To0kdC74pPPkrcHKAts8nWYGm7P4+U83HmTSNuLR558ufMQ4NTaM?=
 =?us-ascii?Q?hd+YDLryQ+Hj0Ux/a2qeJaNZRVfPf3fl3tjh4+m5ACTU7U3Twf2kGM3IuvqA?=
 =?us-ascii?Q?5bYofKoJNTFbvoA85gXXfXRLt7WyM+Cf5F495vqFIMBt+Th8oz084tT7xfEf?=
 =?us-ascii?Q?P2TjUa3P7EVksUcQOGIpzWA7nyYdZCzRoZfZfC7sfMC1m996eXXT+Dm/E4QV?=
 =?us-ascii?Q?JGyd3P4gewXyXi16D8eHe2azZ/2t/thb9lqz9tWC//ChhLNIHLdQe9EyLpMY?=
 =?us-ascii?Q?ZsDhZEMK29Juezp9sy8cLVZFPgZg+Oa40+Outam07TdwBDfeBA4Q6AaUrLvi?=
 =?us-ascii?Q?yhIz9Indfr227yoz9Ceb47wTAE9/m7c91is4hRGin3UDQIGDuPbDpy6aXih/?=
 =?us-ascii?Q?w7xUxVHUSuR2EHvTJz935TNHG7SdGGS86JeF+lF2bDtjBBA/+7Y7wxHA/uEq?=
 =?us-ascii?Q?v3CBUHFAcgy80PmAewrmvG1fF7WQ3g9BN752c6MLIcclcGNN7GwB+S2KdWpq?=
 =?us-ascii?Q?eCteUuyL4Qgs0T/EnVczUmEazPlnUfAchDhqgM7xmrmAIw9LJD9SIvMU572p?=
 =?us-ascii?Q?uxUnOJ+DfTEAE7WtMBn46/XENGof7Q7278w3HdBPgU2G5RPGB52W2BNpyDAt?=
 =?us-ascii?Q?zgQdR6Jvvd1o1QzhsIUUPQv02+Gw0eoZ+3sUeSxlzWgiGVinmG4fH73KXstO?=
 =?us-ascii?Q?Qb/DrQzpvYqxzD/ADSRFABe5fKePkJkfNpzugzI8HA2n85+u7XFzLmAmYgGY?=
 =?us-ascii?Q?KUuF9Qi0Hv1JN2muNMPpwZ4FcdQGjE7MEzuFbYfRfaucNtZq5W7Z6ihx96aB?=
 =?us-ascii?Q?4N4lATmUB+Kf/k2YmqV7JUpyp2YZwM5nCLZ/qrlvpmibI6s21F4zzXWughY0?=
 =?us-ascii?Q?0bSJFYmUKzqEg9WO+7TqFBk4hUBJsEGd76OvqW5JCtRkp7v9Djl1ErYqKMzg?=
 =?us-ascii?Q?HMzR0yY54bI6A96tiAoUbrgAU8dc0Zz7IGGs4svePldxPCv33nsIZuzkhZj6?=
 =?us-ascii?Q?ntlxHtEycHpPn8DdbEZEUJrUEiZqVJUXi1xE1GRt4jiE/sC+Jt0mTwowGAP5?=
 =?us-ascii?Q?onauOYJyilQ5WgBNipy/pLlQz2Q8o8QTPCNxX3mLvrIA5MdXPWuVDJoZm43E?=
 =?us-ascii?Q?3ERtxvrewWX7ZLtmK2biVToLZ5tvjfeMCCoW+Qn97yYMLG9EqZ9o9tGqKx06?=
 =?us-ascii?Q?XmuLjDFKNn/Xtj/nbf46QkPxvqMS3/5z5g8twjqp+Yx/o9Mcutgic63AsOCv?=
X-MS-Exchange-AntiSpam-MessageData-1: KpabBPR9zebr5H+4CPMnhFmCIzp1IZns2WE=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ce8c240f-033f-4579-bca2-08df5c18dc98
X-MS-Exchange-CrossTenant-AuthSource: DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:36:36.2021
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 19IjPZMiAQ/SuUF18opCOKfDn13oGjiz3k75Ql9Ab3ywr2sdfcdIZmPmuWT03M4+bpnnCApo9LpaYw5SM78w5t/3/rD+lK8pChYRSH3XIYU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2P189MB3564

TIPC is a special-purpose transport protocol designed to operate
within a secure, closed network interconnecting nodes in a
cluster.

Currently, TIPC allows netlink configuration commands from processes
holding CAP_NET_ADMIN in the user namespace that owns the target
network namespace (via GENL_UNS_ADMIN_PERM in tipc_genl_v2_ops and
netlink_net_capable() in tipc_nl_compat_recv()).

This allows unprivileged users to create user and network namespaces
(e.g., via unshare -Urn) and configure TIPC bearers, links, media, node
identity, and encryption keys. Enabling TIPC bearers attaches the TIPC
protocol stack to underlying network devices or UDP sockets, exposing
complex kernel discovery, reassembly, and link state machines to
external peers and significantly expanding the attack surface
accessible to unprivileged local users.

As a security hardening measure, require CAP_NET_ADMIN in the initial
user namespace (&init_user_ns) for all mutating TIPC netlink operations
by:
- Changing the permission requirement for mutating operations in
  tipc_genl_v2_ops from GENL_UNS_ADMIN_PERM to GENL_ADMIN_PERM.
- Adding netlink_capable() checks to mutating operations in
  tipc_nl_compat_recv().

Read-only netlink queries (e.g., *_GET commands) handled by
tipc_genl_v2_ops remain unrestricted.

Read-only netlink queries handled by the legacy netlink interface
in tipc_nl_compat_recv() also remain unrestricted, except for
TIPC_CMD_GET_REMOTE_MNG, TIPC_CMD_GET_MAX_PORTS, and
TIPC_CMD_GET_NETID.

Privileged processes with CAP_NET_ADMIN in init_user_ns can
still configure TIPC in both the initial and non-initial network
namespaces.

Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
---
 net/tipc/netlink.c        | 24 ++++++++++++------------
 net/tipc/netlink_compat.c | 11 ++++++++++-
 2 files changed, 22 insertions(+), 13 deletions(-)

diff --git a/net/tipc/netlink.c b/net/tipc/netlink.c
index 4a861a7eb3f6..cc940a021f50 100644
--- a/net/tipc/netlink.c
+++ b/net/tipc/netlink.c
@@ -157,13 +157,13 @@ static const struct genl_ops tipc_genl_v2_ops[] = {
 	{
 		.cmd	= TIPC_NL_BEARER_DISABLE,
 		.validate = GENL_DONT_VALIDATE_STRICT | GENL_DONT_VALIDATE_DUMP,
-		.flags	= GENL_UNS_ADMIN_PERM,
+		.flags	= GENL_ADMIN_PERM,
 		.doit	= tipc_nl_bearer_disable,
 	},
 	{
 		.cmd	= TIPC_NL_BEARER_ENABLE,
 		.validate = GENL_DONT_VALIDATE_STRICT | GENL_DONT_VALIDATE_DUMP,
-		.flags	= GENL_UNS_ADMIN_PERM,
+		.flags	= GENL_ADMIN_PERM,
 		.doit	= tipc_nl_bearer_enable,
 	},
 	{
@@ -175,13 +175,13 @@ static const struct genl_ops tipc_genl_v2_ops[] = {
 	{
 		.cmd	= TIPC_NL_BEARER_ADD,
 		.validate = GENL_DONT_VALIDATE_STRICT | GENL_DONT_VALIDATE_DUMP,
-		.flags	= GENL_UNS_ADMIN_PERM,
+		.flags	= GENL_ADMIN_PERM,
 		.doit	= tipc_nl_bearer_add,
 	},
 	{
 		.cmd	= TIPC_NL_BEARER_SET,
 		.validate = GENL_DONT_VALIDATE_STRICT | GENL_DONT_VALIDATE_DUMP,
-		.flags	= GENL_UNS_ADMIN_PERM,
+		.flags	= GENL_ADMIN_PERM,
 		.doit	= tipc_nl_bearer_set,
 	},
 	{
@@ -206,13 +206,13 @@ static const struct genl_ops tipc_genl_v2_ops[] = {
 	{
 		.cmd	= TIPC_NL_LINK_SET,
 		.validate = GENL_DONT_VALIDATE_STRICT | GENL_DONT_VALIDATE_DUMP,
-		.flags	= GENL_UNS_ADMIN_PERM,
+		.flags	= GENL_ADMIN_PERM,
 		.doit	= tipc_nl_node_set_link,
 	},
 	{
 		.cmd	= TIPC_NL_LINK_RESET_STATS,
 		.validate = GENL_DONT_VALIDATE_STRICT | GENL_DONT_VALIDATE_DUMP,
-		.flags	= GENL_UNS_ADMIN_PERM,
+		.flags	= GENL_ADMIN_PERM,
 		.doit   = tipc_nl_node_reset_link_stats,
 	},
 	{
@@ -224,7 +224,7 @@ static const struct genl_ops tipc_genl_v2_ops[] = {
 	{
 		.cmd	= TIPC_NL_MEDIA_SET,
 		.validate = GENL_DONT_VALIDATE_STRICT | GENL_DONT_VALIDATE_DUMP,
-		.flags	= GENL_UNS_ADMIN_PERM,
+		.flags	= GENL_ADMIN_PERM,
 		.doit	= tipc_nl_media_set,
 	},
 	{
@@ -240,7 +240,7 @@ static const struct genl_ops tipc_genl_v2_ops[] = {
 	{
 		.cmd	= TIPC_NL_NET_SET,
 		.validate = GENL_DONT_VALIDATE_STRICT | GENL_DONT_VALIDATE_DUMP,
-		.flags	= GENL_UNS_ADMIN_PERM,
+		.flags	= GENL_ADMIN_PERM,
 		.doit	= tipc_nl_net_set,
 	},
 	{
@@ -251,7 +251,7 @@ static const struct genl_ops tipc_genl_v2_ops[] = {
 	{
 		.cmd	= TIPC_NL_MON_SET,
 		.validate = GENL_DONT_VALIDATE_STRICT | GENL_DONT_VALIDATE_DUMP,
-		.flags	= GENL_UNS_ADMIN_PERM,
+		.flags	= GENL_ADMIN_PERM,
 		.doit	= tipc_nl_node_set_monitor,
 	},
 	{
@@ -269,7 +269,7 @@ static const struct genl_ops tipc_genl_v2_ops[] = {
 	{
 		.cmd	= TIPC_NL_PEER_REMOVE,
 		.validate = GENL_DONT_VALIDATE_STRICT | GENL_DONT_VALIDATE_DUMP,
-		.flags	= GENL_UNS_ADMIN_PERM,
+		.flags	= GENL_ADMIN_PERM,
 		.doit	= tipc_nl_peer_rm,
 	},
 #ifdef CONFIG_TIPC_MEDIA_UDP
@@ -284,13 +284,13 @@ static const struct genl_ops tipc_genl_v2_ops[] = {
 	{
 		.cmd	= TIPC_NL_KEY_SET,
 		.validate = GENL_DONT_VALIDATE_STRICT | GENL_DONT_VALIDATE_DUMP,
-		.flags	= GENL_UNS_ADMIN_PERM,
+		.flags	= GENL_ADMIN_PERM,
 		.doit	= tipc_nl_node_set_key,
 	},
 	{
 		.cmd	= TIPC_NL_KEY_FLUSH,
 		.validate = GENL_DONT_VALIDATE_STRICT | GENL_DONT_VALIDATE_DUMP,
-		.flags	= GENL_UNS_ADMIN_PERM,
+		.flags	= GENL_ADMIN_PERM,
 		.doit	= tipc_nl_node_flush_key,
 	},
 #endif
diff --git a/net/tipc/netlink_compat.c b/net/tipc/netlink_compat.c
index d9a4f94ea2d4..3a9b8e8a6408 100644
--- a/net/tipc/netlink_compat.c
+++ b/net/tipc/netlink_compat.c
@@ -1306,7 +1306,16 @@ static int tipc_nl_compat_recv(struct sk_buff *skb, struct genl_info *info)
 	msg.net = genl_info_net(info);
 	msg.dst_sk = skb->sk;
 
-	if ((msg.cmd & 0xC000) && (!netlink_net_capable(skb, CAP_NET_ADMIN))) {
+	/* Keep the historic network-namespace-scoped check for the three
+	 * protected read-only commands; all other protected/private commands
+	 * now require CAP_NET_ADMIN in the initial user namespace.
+	 */
+	if ((msg.cmd & 0xC000) &&
+	    ((msg.cmd == TIPC_CMD_GET_REMOTE_MNG ||
+	      msg.cmd == TIPC_CMD_GET_MAX_PORTS ||
+	      msg.cmd == TIPC_CMD_GET_NETID) ?
+	     !netlink_net_capable(skb, CAP_NET_ADMIN) :
+	     !netlink_capable(skb, CAP_NET_ADMIN))) {
 		msg.rep = tipc_get_err_tlv(TIPC_CFG_NOT_NET_ADMIN);
 		err = -EACCES;
 		goto send;
-- 
2.53.0

