Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796574734;
	b=n4XJYDkxzODd9wL6n1DsoJPc1AmhM6cRtfEMGld5TU07/C/LOWkCij8RMimyWtJnHvMT
	 pbhr9hkDZyOaI/uwjMuIIuLZ1TArR2pVYHyK4iKE3AVUjFszPUYNvRXUzyN9aPu+F+AL+
	 nkLO6BOYMW/9/l8zPiBoBt5KmF+/HHB57qOwauMbdzahurJP0bpw16rtIkD1tjU05zzIq
	 bOg9Y32kibPPoWg0UJj/LD7rZDlm/gw6/BX02o5pTNUGuFg4vcCwxC+0szym4MMTWgPXx
	 OkC4dl7DCKihbB6EDHLl77Yu+lWsCuvoVig2B/AWZAOdWTn0sAeWS+iNhx40Chow+1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574734;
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
	bh=HjZxfQeoYAGbo4Hxq/OZmBL4kM2xn3Q1HeDHisGZ9xQ=;
	b=kXnXtfgcYIIDVgBpEsVkxg8eKH/41kCpo10svOPdFTZSsQpjTJHsVsm03+7/np5HxkIY
	 R1J8pRUqVovwLMQUfqNb8vaotAX6F4scR9ACwNhm12SnhIRjJ0hu9p8mOLkEwedSfK4Fq
	 d4XPBOXuWuLUlI09aKo5eJamMPpeODdMYAU6wtgWXHObuA32SdjlMsBYAzyZd2PgJrDNH
	 /1ZZ07nzU4FLwbUh5cxsCjlJXaEtOaaN3RrC5SM4gVWDJ8/EwqFl2Z3pOFLT53jKMt3/y
	 I4DvkLTUuQZBmG5q99Xb9nybVuJGt0aEYwCe0IS3M1hq3vtWtYjlhPOfp066Z1KxD7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cBXDiEHh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.31
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010031.outbound.protection.outlook.com [52.101.56.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B89606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B89606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cBXDiEHh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n+9jSS/Me5RJrgMquxkdCtokHZ1hUVXg0OzVPLzwUDSF5cWnM1XRTnydLsJ68jLJoBtX5psXj0vjOWwLmLzBR555zR0yxWoVZelj0vpHfn3nQ0/KmD5yXclHJZGZACpO8uoZ8CHyVT0z90EIpQ4WhhBBUzftvDXczdme9iRu+sPu7PIBQ1/Mhd1W9KoAsH2Rm1OaT5gaxrwgKAGP4lyytZAQKee7691doDSKXqOd7CWq1SY2UPBwviJnkmcj2R777Ox/V1FCKZRoO7D4KGmuC59Bh4LAdqpaoQXBEB/swTDAb0isXNKDPsKglgC8GNYK681VLXsrsxAyLGIMHvXawA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HjZxfQeoYAGbo4Hxq/OZmBL4kM2xn3Q1HeDHisGZ9xQ=;
 b=m5UBEtId1fgqaU5u1EAUxxko0rvsJZvxl7mmdoBa1GRc8cN8CRBzd11vlTxIEntKb8NNjmr90TOkFsxi2Yqg8Wvm/AVj99xPSkju6Mmh3JFby26Rmx0kY9Hy4+ARtJK42B4K5Vc3yo0EAH4YrGvda4m1TmOh+5U1xGkK6yetJotODDECMi1NhwsaYv9yE4v2xBHWilHZeFiDrietGgrrKtUvkJcQ4DVbyJ2O4FjBpZKDVWsUZ2cRNMZMqKLNnjxWr+SWGvqfNqJ97ajJB6EAoVNcGfcPGOBsCEVov3tt43LDaGg+GN51sgRZFZ8m+rxugBIYn97WGE1craVvkqLVmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HjZxfQeoYAGbo4Hxq/OZmBL4kM2xn3Q1HeDHisGZ9xQ=;
 b=cBXDiEHhPFMmHGR71anR0w8dY/CA5rsDywZhI9yMhD6Omuf2uiFDNx4vIphDaKGsPAWkHhSeAwgNZEX9uj51EakY0xNNQfkw1QeV3fvoDxGiA/bHoLqv+J24WgLeWnCXTpOxEB52/4bI72Sm+kebBPGRGk0kV6GnJUHbiA10GmD7JuaqlQ5gi87j/DdZz2A+10sxI+Q4VgGsofGOcyPAuHQ356nMA2/fPamSyYojTzb+nQD+tqFacX2yyYEaGjf6HLvDBQgrJgpZtHOfSDqXQxhOlpevcCrzpSO1AsUQ4IN2bT8AlqFkaUgLVSQbZFoPj3qtgC8eyqZ9RT8avpsl+g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SA1PR12MB7102.namprd12.prod.outlook.com (2603:10b6:806:29f::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sun, 6 Dec
 2026 16:32:08 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 16:32:08 +0000
From: Ido Schimmel <idosch@nvidia.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	rahul.priolkar@asu.edu,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net] netdevsim: Fix race when toggling psample
Date: Sun,  6 Dec 2026 18:30:29 +0200
Message-ID: <20261206163029.238173-1-idosch@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::15) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SA1PR12MB7102:EE_
X-MS-Office365-Filtering-Correlation-Id: 051e6bc5-61cb-4b9b-5a46-08df53b678ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|5023799004|11063799006|6133799003|261009221727099003|261009221227099003|261009223327099003|261009220027099003|261009223027099003|18002099003|10067099003|261022075727099003|261102123227099003|261026121527099003|261021121427099003|261021123027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	BKtIsO4vEVSwypFi2jneXYxIOcMuN87JjuWW1nowBREGaEbfRYHx+4QUXBiFOQQO0Q6+GeEdbNO/MsLXsW6hrrRqpYlNmYjL2nCvNhry7C56ayfhSo3lHDSct6a/AGD+FiLDuZDTGQXGG2CY5LWdZoT4jnjlhAZxG741fVwOKtpVv5+Gu7T8x5muF2pJUedwwGQMVKuzTQIQaMLAdsxAK98OBHDibdFjM7CqRExCj2ih1nEjDsOa3u3gQGcDoKmwdZK29EoSZBTvjIOLbGfTr7YcT/cQiOqTMMVTZEdkJuMqPpmfEwpDJGsc4oEhIqDHeQIf7uOIiAHdEhtX0ryy9ihFRCPqUyLZRFzwsDBTsJREKQX7rGKrZpuR6QqPe7qaG2Hynch3Af42GPlYSeIDLS/NflAbdN6lq/hZoukqous3GgCmlntWeH9F6NQcL5ci/LsY2jB1ffD7z1pWw6j8AGlJCJ1heAbaAscutb0ECbUsk3tYYSByIZyz24Afo2PjTZQRa5O+CuGmEOajFyrHFY4ZSsGHXKIdD0fLQhKqicWAdYY5oq0nRY7qxwkiBvUoGgKXfX/CcTOxsk46tL/GW/LIS6B/wlKn2fo/cfRv/JOMeYRtf6Yv/6vDqHC85u0VGXq/kULoiVaxPG2gsvHDne5WY5iRYLqPhJc2jlT2rfk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(6133799003)(261009221727099003)(261009221227099003)(261009223327099003)(261009220027099003)(261009223027099003)(18002099003)(10067099003)(261022075727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261021123027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Y+A8axeZLiNwoyDInHgGs2/5fpBb/YxSxHzr6qD9ZhLlSQ52z5Z8Kcd7ZqLK?=
 =?us-ascii?Q?zIfL2QB5C8OxYTQjW60NL+f6lyLermTrurFiE+a77uTlvPQnV/YvpMBrvvkH?=
 =?us-ascii?Q?fQZ9A2wmXtPUijWyO8zBc/0UDBhe5xb9+VQ/9pxu0m8ZInh4XW+/ScTF/cPi?=
 =?us-ascii?Q?a3uhfc/k27QPsWkLtPv5pEAdCBho/jy1PSwaGQ36fEmPUyVISFcWlSbFL8gZ?=
 =?us-ascii?Q?Doqn0VsOt9q58Ym3wNxQW+pjaQt1abg4lOIAO4oZ4+b4vhOjjzx0ESYQkQDX?=
 =?us-ascii?Q?fybtziRyG71MXrac976j87RFKMbrJt7tdKxZdlxCSlJo5Q3HdkU34Z6P8X5G?=
 =?us-ascii?Q?xs7RHvZmNWdKmbCWBgNADpvIcoXxO73TQi6NKHAQzx8EYsPu1FPHjBwFGiBX?=
 =?us-ascii?Q?DkqmEq808A1JaxgFBFmnc3aOc5EbOQC90DwaUr5T9Eqt9OTyXAJ4JVAfk/Kl?=
 =?us-ascii?Q?AvyigyTpAn9nXfEVrskOGbWKWmudtf8tMtw9NDDHfLqazVkK+Q9V/TNkRgrv?=
 =?us-ascii?Q?HLhhMFMaL+SU6rPc3WiBXo53Dw6+eVJv7rpxUejmav77S1rrfMW10ua8YBN6?=
 =?us-ascii?Q?rr33QjGZQA44WjOGClPBd6PgRLSnf3eROQ2WgKXgmNSeH4PeWUj9iDjw2fBJ?=
 =?us-ascii?Q?wsuvXmUi/Wh0tBids+Us7DOsiqU75ZDoHDXVdM97Gbhgfc0qNi9D9b0tXygf?=
 =?us-ascii?Q?vkC2q5c03TVtASG/tFIHcnCRoAfjqh4S2GbRgKKoHkUImnvc87X6C/lr9Lp0?=
 =?us-ascii?Q?jCNAlhZ9y+jR5ndDYcreSaRjz7UVotjWnxwLTojiQ6X3XpoEneeuyUkTisLO?=
 =?us-ascii?Q?kK7WAMGQ8dtETvR1iqzPyN+5hh1nIQD/98Wjy61nEfU7rRBE2kg3tOWdJjOP?=
 =?us-ascii?Q?Q2fkGaNDdG/WWy48NWJFtEvzf+FAi39h8oz2AY7jG1zGJVZqoFsg7XYUAH7r?=
 =?us-ascii?Q?fFoWte9BJ5WS7NiurikJZuts+wu1rtEoQ1k3aN1ahP3hiJYNGwevcWcBBr8G?=
 =?us-ascii?Q?ZL3iKPn57F1VxXZ7LjXC6NczY3U/ybaBvXL+Aha074XVuUrTCORM1oRQ/eLJ?=
 =?us-ascii?Q?Cl+cjDpZzaLVHdOMBKXmeY8BRhV00vQ7w4lbZMVnMB9flQk4m9Gctkb/sFK4?=
 =?us-ascii?Q?ICHyQwvXq5B8dHVpjxCl4tQQsqRzmEdRtJX3j8TWCskordVtZ4XKhYcUV9ck?=
 =?us-ascii?Q?49VlixO1ji8x3hhRtMkHmyM+bNK17PgZ98pV4aKqJGTLzsuvZdUUQEo0Dwtp?=
 =?us-ascii?Q?GPQtk+mzzhIVE5JXwhafHtiqruylX5DaKiC2GEOHtHahiJEeIChh/xvD4fU8?=
 =?us-ascii?Q?aSs10Jv+G8XAhwGLrkjKcPK9PsWwNTrcOhFtL8tT/Jj8YTqhJAWq7u8EzC0K?=
 =?us-ascii?Q?+5J0EZxkQXjvG2r5pXKGJiPaKjFWWch6znNz2oV14jqf+Xfc1OFptuIJ/wrf?=
 =?us-ascii?Q?5ui1Hm/YgIl84m80Zvury9Qaog+pZe/1j674fEEleI6LWy1gEpDtm3B/TdSD?=
 =?us-ascii?Q?WTQGuPO3+NerjgUyB1wgEHr30JVzkY5HkXYZL2GJomHLTPFzUSUlXG5xqYFR?=
 =?us-ascii?Q?0x5+SL/vfNfL1vzfZEf0zKGTySOrhc4yVKI+pWP7SKjMhWOoLTz6oWMHY1QS?=
 =?us-ascii?Q?39Ntq8omEU5TMeV4IrFCjEydj379Qn+2TfF6tllSgOgM6b+SBpgEdoYhA9hP?=
 =?us-ascii?Q?hWqU0N/k0oga4sqeTCTdQtlb/VuHdhh78shdreVcUYqMB9Bf?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 051e6bc5-61cb-4b9b-5a46-08df53b678ba
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 16:32:08.5455
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c3xPT7zagYCxSzJET+uURcdXDC5mnaU8MSIdQ4bbp972+okDwzp5zx1Yjoj+CB6jJbR15P2Gen9mG25yVElJ1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7102

Nothing serializes writes to the psample "enable" debugfs file. Two
concurrent writers can both pass the is_active check and either take two
references on the psample group or drop the reference twice. The latter
results in a use-after-free [1] when the group is still in use by
others.

Fix by serializing enable / disable operations with a dedicated mutex.
The devlink instance lock cannot be used as the debugfs files are
removed while it is held.

[1]
BUG: KASAN: slab-use-after-free in psample_sample_packet (net/psample/psample.c:380)
Read of size 8 at addr ffff888100d60550 by task kworker/1:1/63

Workqueue: events nsim_dev_psample_report_work
Call Trace:
<TASK>
dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
print_address_description.constprop.0 (mm/kasan/report.c:378)
print_report (mm/kasan/report.c:482)
kasan_report (mm/kasan/report.c:595)
psample_sample_packet (net/psample/psample.c:380)
nsim_dev_psample_report_work (drivers/net/netdevsim/psample.c:125)
process_one_work (kernel/workqueue.c:3497)
worker_thread (kernel/workqueue.c:3580 kernel/workqueue.c:3661)
kthread (kernel/kthread.c:436)
ret_from_fork (arch/x86/kernel/process.c:158)
ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
</TASK>

[...]

Last potentially related work creation:
kasan_save_stack (mm/kasan/common.c:57)
__kasan_record_aux_stack (mm/kasan/generic.c:561)
kvfree_call_rcu (mm/slab_common.c:2061)
psample_group_put (net/psample/psample.c:162 net/psample/psample.c:209)
nsim_dev_psample_enable_write (drivers/net/netdevsim/psample.c:166 drivers/net/netdevsim/psample.c:186)
full_proxy_write (fs/debugfs/file.c:389)
vfs_write (fs/read_write.c:665)
ksys_write (fs/read_write.c:719)
do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

Fixes: a8700c3dd0a4 ("netdevsim: Add dummy psample implementation")
Reported-by: Rahul Priolkar <rahul.priolkar@asu.edu>
Closes: https://lore.kernel.org/netdev/6b119c46.be2e0958.18ba9b.19f8@mx.google.com/
Signed-off-by: Ido Schimmel <idosch@nvidia.com>
---
 drivers/net/netdevsim/psample.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/netdevsim/psample.c b/drivers/net/netdevsim/psample.c
index 1e71c3da4def..7b1bf922c429 100644
--- a/drivers/net/netdevsim/psample.c
+++ b/drivers/net/netdevsim/psample.c
@@ -6,6 +6,7 @@
 #include <linux/etherdevice.h>
 #include <linux/inet.h>
 #include <linux/kernel.h>
+#include <linux/mutex.h>
 #include <linux/random.h>
 #include <linux/slab.h>
 #include <net/devlink.h>
@@ -24,6 +25,7 @@ struct nsim_dev_psample {
 	struct delayed_work psample_dw;
 	struct dentry *ddir;
 	struct psample_group *group;
+	struct mutex lock; /* protects is_active and group */
 	u32 rate;
 	u32 group_num;
 	u32 trunc_size;
@@ -180,10 +182,12 @@ static ssize_t nsim_dev_psample_enable_write(struct file *file,
 	if (err)
 		return err;
 
+	mutex_lock(&nsim_dev->psample->lock);
 	if (enable)
 		err = nsim_dev_psample_enable(nsim_dev);
 	else
 		err = nsim_dev_psample_disable(nsim_dev);
+	mutex_unlock(&nsim_dev->psample->lock);
 
 	return err ? err : count;
 }
@@ -205,6 +209,7 @@ int nsim_dev_psample_init(struct nsim_dev *nsim_dev)
 		return -ENOMEM;
 	nsim_dev->psample = psample;
 
+	mutex_init(&psample->lock);
 	INIT_DELAYED_WORK(&psample->psample_dw, nsim_dev_psample_report_work);
 
 	psample->ddir = debugfs_create_dir("psample", nsim_dev->ddir);
@@ -250,6 +255,7 @@ int nsim_dev_psample_init(struct nsim_dev *nsim_dev)
 	return 0;
 
 err_psample_free:
+	mutex_destroy(&psample->lock);
 	kfree(nsim_dev->psample);
 	return err;
 }
@@ -261,5 +267,6 @@ void nsim_dev_psample_exit(struct nsim_dev *nsim_dev)
 		cancel_delayed_work_sync(&nsim_dev->psample->psample_dw);
 		psample_group_put(nsim_dev->psample->group);
 	}
+	mutex_destroy(&nsim_dev->psample->lock);
 	kfree(nsim_dev->psample);
 }
-- 
2.56.1

