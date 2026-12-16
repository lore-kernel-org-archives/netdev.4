Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797448256;
	b=o5x7j2hRGSiMYDZKNpYO07lri3hYNaVXsaCOMMBI8E1CVwnAsQ/hQ85Xn13z6D7DiiMB
	 X7J5ti1WM4v/ySECgFr4Gq1ygnPxF6MjAuV27fbXszEI8zmxC0Jsy6FssWtRwrbNxjMvu
	 QVYi3xCic1LcSaAoFOcxe2KnajA2Sp8qfoIcGy/U0BmXbf5s5U84LwawAdtIVy+occRm5
	 bTpHAn72psnI6KU6cJ89v4bErjLpJ8nyJnQnrRbVwEwWm0zMr5zfnRH71Ymt7Ou1gmrRn
	 N6DImXXs6WEdAZS4ClVY1A2CLfHK5uhK5XUB9NW2EwkKGXWza3eFq0qeyinPh4B0r4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448256;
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
	bh=v6rW5XK4WhicJg0/fgRKwnRhd5j3Rc9NNkx7uWYaMW4=;
	b=H9njtSJtd5+4YjNCbgBircmaVN1Cb+R4go1gFNOqp/CvffXNDOERxw527fF2+rcBVCGR
	 P63ptEgs3QO6+rsxJhIkDHg2sgfA9OdJTrpsevnaY//dsUqwSMgCOZBV8UGzEUaY8nN7c
	 K9lOhuDNjCKwU+edoT2s1sYUNc6HZYzE4Py8MerYfP5jt9kjKfLI/0kpCTGmnCUWDWng/
	 bdLZRaNyeqvs/+1KPO3/h8bnKGrvRVW3RTY70oUIoQVsNr23lLp5lMpiRGCrzDIC/a39o
	 5yJSTKqZDOUw4ggjoeh2P7Ucwmyan0MFG+gVcBRXv+l07HOh1AjAW18loeFMwDcuzsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y28YqZ2N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.30
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012030.outbound.protection.outlook.com [52.101.48.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FFB606A327
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16FFB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y28YqZ2N
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b0i7Wi4SJfzhrKnQ5s0BAwrBULOlAHYMMHXpoUZjfHW0TDqtVypJVo+zFdT/FXBBT+iF2e9KHjpfdsSYFxzyXNNBB9aSPNRPTrApc5vVoSj20Lr97qPzSV+ty4OfKDESjLfqtOtOBUEiGvn3JvetNK0ZFWYGSQgJBPty2Zi8HxlBIIvd1HlpOGnFDihy/lgwC6aQ+g2A9EFOeWNqDecJMde4MZwtKzchjZuCNtCd4+FoaDZe2sLs7/C15+NgT6KVYwv2XQH1ywnoNGnooZjphvYNWdQ5qNX3RPL0fvfaN4EZHg/Eyrue4TfheAPBIbgkEKbwx7Xc46IDT73M7w8Ylg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v6rW5XK4WhicJg0/fgRKwnRhd5j3Rc9NNkx7uWYaMW4=;
 b=ydTpy3u0HW1OHZbeBKLIsj5JyMd1+9EP/DKe+x/tIiuUBssZAq3vx8jelSZ3rruhxgIUS3rWWJnxVjaqKnPFtbBxdowpw+oUeUZQV66H+8In5a1rUV0mn6SNehKVDBPKZsGnrh6stYuboOjuzezImgK8PGlYa5FqcuPul34HI/uR2QisNawiWe/xv/Wg99G/4wo4H1ziUI/EDm2R05Cr6iHSoLUzo4370S1uATN+RKubl8g1hX8RHIObU8hDZWXTri+SgdKKIdGaXURAwQJ5ZaHtbgaft4cMKxLrzTvhkjiBIKrgGqOhUfNg9JJ4fMhEn7sPAtXjGqpYnAc57TaiFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v6rW5XK4WhicJg0/fgRKwnRhd5j3Rc9NNkx7uWYaMW4=;
 b=Y28YqZ2NmRfRCPtx1tGy21Bypt/c6sI6Zx5pFloRAF3jeKH0IsEZDk7Io2X8Cy59fqql7+Xj/EFQtndtA3dTteUqEbiSXmuGIFtRrcPT3gjjchvYxPy+kXrUaYsiekj5ZID1irOl9TSRMrBgWiqpK5DPosvPLgMQfj96XXZReqIlS/Qf85N82MPxBDucA+ZhYIrFrHkYhL4XjAM7ZeV2qcRNZSD/4PV8Du/Vpu8NJ31nizkO9QqWvGQ4IKQD5T0PV6x0OtUgNkDxb/l25IJfEkk/GlK1VuJzvHPCDZnfBHFLQEe/nj0iPWwB/7quaFOEhVMCbB/gp/VsNjTJQIt+xA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by SADPR12MB333558.namprd12.prod.outlook.com (2603:10b6:802:101::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 19:10:53 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 19:10:53 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: netdev@vger.kernel.org
Cc: sam@mendozajonas.com,
	fercerpav@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	gshan@redhat.com,
	Joel Stanley <joel@jms.id.au>,
	michael.bommarito@gmail.com
Subject: [PATCH net v2 0/2] net/ncsi: bound the filter counts from the controller
Date: Wed, 16 Dec 2026 20:10:46 +0100
Message-ID: <20261216191048.1672042-1-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0010.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::14) To PH7PR12MB5974.namprd12.prod.outlook.com
 (2603:10b6:510:1d9::19)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|SADPR12MB333558:EE_
X-MS-Office365-Filtering-Correlation-Id: 5fa171b8-ea84-4e60-5228-08df5ba84de3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|56012099006|11063799006|6133799003|3023799007|18002099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261009223027099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3pC9gvs7KY6BVgRFKhidCOU+NtOHAFOqq+NGUcB+2WLzQheFxyM9rFsUUVAG7FEpwAhFwDP0LSSdkfmEUx1tjtOAHGqhCw70JW1Zo40TMI2UIzP/SXjA28oSqnHC0fkGR6Wd5ptEWP6ve/CD8DJxeB1VwPXmOnUzbDwRNjTfP2k3c0WrYhOVeIvVEws3Vl/mhPKYBV7wUH3Kn73NDe27pslKbKtlt/Crjgyoq8CqeF4Y2cBbXM3LDwgZb0k3xbseHDM5f0R+LWQtWy8q8d7IhQ10hJDGfgmewO8UUIkloj4oishuqjs1CE0aSawygSlOuVniJOUiLbrQIcHW7wdXhx9ERA0TsMWWRyhiOF8c/KynTtnIvv+a1lXf7khOKfo/OuTKAtuBEELiTeEUJNNftx7BYGwJQI5SuAw/y0ESQ5H/uyJ4mh8JliqwKUTPhTf0GxFLNfC2+wASFQLGwu6OCmL3XXFedetUO9FPs23e6rWxsDHhX80vNOeBdY9N5WQNbafdLMWBeXHS+Fod58UKl5JhzVlfNqcueIprYmNGr24j0WseabfI1z0Hlz202l2bmIYn47Qhxz5+WqijZwM7oxsLu131YcTuUwWC/bVBpAWvzTX+Qq22PF4Mp5tnHfLqFSeR/SjLbCqNrDhiYsnGSbiXchKV9FBWRhRzCblTYBA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261009223027099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bWpbiKgDziTNsrTwVCTJwvs58KlQFZtFhPMntRNuBlNfDD9mREg/YPigf2tn?=
 =?us-ascii?Q?fsxhioG0aQLvTWAU6B6anm75WHIDriqkaEI8RKYoVLFRcz6LGkgLkqjNGEHh?=
 =?us-ascii?Q?QZv4TvwOl+4nYPTRVfsOFIvN6wwBE6pDl8t5t/Rgua8rWOkz0Wz1yg7JiSkT?=
 =?us-ascii?Q?0Fx3sw/a0ilCH1z0UC3fmq0zgVSahgfRbj76hNsE9ldQaadNJFnPqLkYKmME?=
 =?us-ascii?Q?oj5p6/sJ6YN2raAuBuwvg59s2cG11M7EuZHcnUhRfYEl1jQrgFr8SCoOhSeu?=
 =?us-ascii?Q?ImKR9IEouirbpgqSvIUjp48vxCSZtU3kGFU2NHvhSJfk9QKO1M/Gk32ASho3?=
 =?us-ascii?Q?UIOdPAFro57FHyuLB7ewzZI/CS7nE0J3ss3XTnIbZcHdauEPd/ns4Z6Rgn5I?=
 =?us-ascii?Q?Li2p/4F4VUZtXS1i+3eRmXc/2XwaxejO3bsVYEnLtMbQ1LWbHv164l6py1A+?=
 =?us-ascii?Q?1ltZytPO9HvsVI2jyQdX9fuqJ4GFoNqORTdGlICv5LSnBgr+520SPXsfLZNh?=
 =?us-ascii?Q?8XZk9oaCEj8tm98si0myNTt22QaHSui7v46tgM5XOg5iQin0rM5hztaceVam?=
 =?us-ascii?Q?Fge3VMPnB7BcIQgyajFUqK7Q6ZvBgqVJo1oBQZE2eU6JOB+MwyGFtiJRs08/?=
 =?us-ascii?Q?krPkoJBZky9duxXwZh+2atRVHtPNkkdzjLIKaohlWYQqHnRXvw8SEHgCxxUK?=
 =?us-ascii?Q?tU3DXB1EQf8Sh/zJ15lo3bSdRRXQkIK/46QQa1si50q5fvs8Cz6IBYL56HPK?=
 =?us-ascii?Q?3CcAfLG2ZAxeWEEYS0O4vinM7zzwiki0IoltYmdg6CsZEuqfFeGop19HcdRM?=
 =?us-ascii?Q?U+Dc2gLYKubaT63eilzcPJ1nYqwcSSJZwoD5iUGbdid0bDMP3yzUfA9+i0IW?=
 =?us-ascii?Q?2lwRryR13G1yP87rvjW98TeQ13ySAjhTpO5JIGB6fwY/Q1Q+7IGDHmab2yrH?=
 =?us-ascii?Q?tQlL4SVDP+ZHcNR0qTZAwe/dnxhXtqvqe3M6rVBq/dylonfXiNPCOxHBNk20?=
 =?us-ascii?Q?HW+LzaSzVQj0JGk74FphnTtBx+ZiBIP3Apbp296x7pxdNtlrxm02SQHSiGhB?=
 =?us-ascii?Q?4wxojRmxZiy88SK6/TiDIaHQAkhYerj7Zi+kaDRwo99Tx8eh/SHInZps8ook?=
 =?us-ascii?Q?8fZzd4GfEKFru/U+yEEVAY80ylxreKWoGHyPJdTA0dOmKTmnxe2JYmbK+s98?=
 =?us-ascii?Q?QdJqLqAeGM7cqG+9HoAjWzlVZpyTGWKUDWX4DF0g/ERdDCgd5Xp+oyihzOZ1?=
 =?us-ascii?Q?F5tyn/BrBwaLPNWZocFxeb/av99vVbCvjLaxbGBOpdONJM4spwfhl0PVosz2?=
 =?us-ascii?Q?cHj2/1n213AFoZrR0om95zS7Y14avOQa0q5XM1QyeJkygv/gowlQcKcBPB73?=
 =?us-ascii?Q?u26lL6/pyxfOimFmQI2/uO5/9iNz7hmzdp3hoG0DPQsDdv+9feCUjj17ilbP?=
 =?us-ascii?Q?O3BPa5MSm9SLRnXIrUh7HbZosjdQqNZaw3X8UCDrdq9QiNuEQzqzNj3roRpG?=
 =?us-ascii?Q?tlRJqEPJ0khrNaFQGWdmFnw/zvZMbZSDJHtuTz9/sfY8TCyzb9X+cpFlGeDj?=
 =?us-ascii?Q?G+nLPV1xCG1mzwa3JraOp5i8TnutK2sO2BIh8if8R07iysVCpem4PAKK60+k?=
 =?us-ascii?Q?y+jY2caYfNPkfs1rTEv1lhIBVJ8pVmIRJ4uxhdUjQduaZL1XEL9eWN5IekK+?=
 =?us-ascii?Q?nB67ubLevqk50hXdT/EBrj/uFEd+Y3P5J7GfTDEweVgAsesVdvEzGcDncQN1?=
 =?us-ascii?Q?sIQzEGB28w=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fa171b8-ea84-4e60-5228-08df5ba84de3
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:10:53.0717
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OBNfwCJALto48R2t/G9ViXoc/SPOo9JgBQMvsRe7QEVhy4jll2hJPVjj5ZZ/JGu61BQXK2fMFcyvwdQWCBnCcw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SADPR12MB333558

Get Capabilities and Get Parameters responses carry filter counts that
net/ncsi uses, unchecked, against its filter tables and their u64
bitmaps. Patch 1 is v1 [1] with only its message changed. Patch 2
bounds the filter indices those Get Capabilities counts allow by the
bitmap width, as the netdev AI review of v1 pointed out [2]. Patch 2
needs patch 1, in stable trees too: its VLAN table can be smaller than
a Get Parameters count that only patch 1 rejects.

Changes in v2:
- Add patch 2.
- Patch 1: no code change; the message now says it is the handler that
  reads a short response past its end, as the checksum read before the
  handler is not bounded here [2].

Prepared with Claude Code, which found the bug fixed by patch 1, wrote
both patches, this letter and the tests named in the patches, and ran
the tests. I reviewed the patches and this letter.

[1] https://lore.kernel.org/r/20261209125650.3016989-1-aambrozewicz@nvidia.com
[2] https://lore.kernel.org/r/179717027905.3136.17962750747770288452@kernel.org

Adrian Ambrozewicz (2):
  net/ncsi: validate table sizes in Get Parameters responses
  net/ncsi: bound filter indices by the bitmap width

 net/ncsi/ncsi-rsp.c | 64 ++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 54 insertions(+), 10 deletions(-)


base-commit: a219d9ce3b857f5ee15fd9c410213d24e78a56e4
-- 
2.43.0

