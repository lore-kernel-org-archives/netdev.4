Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795939736;
	b=ZLxaowe7vpF8fEXuI0U+aVWhl7NlYUwXC5CnG5lIHkeJQFU2miIV7loKAnyg7oqd4bFF
	 0GKjVQ0Bvo7FeQAbIXfYbkHFYyUQTLZuXwZyZtUCrnBgckzEsqyzDO7mEvrSmHaae+KEq
	 sOkk7gdjUqvILP6TmJDI2U6OiutAnHWrD8EwDpI9cO3Jen+EfbkmY4SUBCNyY9FZ4Tdjf
	 ipu2KZ5uexDN1vqMc1ibJ2ZAH+VMJHIVdamARpg+hmDItnu8pGltKoRPbcUEDjr6ynkML
	 usSWwDRzvmPm5KtJ79D/qKpeUuudduNIlcCB1sAtEMoqLnbz7RDh2mOkCcnD4i15eLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795939736;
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
	bh=CzRkxvS+F0y8rKyjNGw7o0EUuFPa40cTaohzh86iARk=;
	b=Y/64nmKdCAsHY4K+xPkMtnFWOAupOK8CRo49u8BWJEvWJ1qRAjFhoIsEC5f+LYjszTct
	 oTL+Fa5xpq3jGkquiU50EvWGK3WQ7mwqJsvSy8c3R/IGa37HedVCVm6q0nY9RRjmtjrUB
	 OEndE+yRJaxjylHhOowxhNESlbKsMCBEuoS5ibobWwFGHna+S7/UjgG8+XunFbaZtMBzJ
	 AnW2ua6w4A3pwLh4KlC3Sl14o9oZu4c+66MhrgNQxxDFam++Lw8EVcDna+LTRQrm+BvQS
	 8ild/e15yFt9MMPT8H6w9gG1Nvr31kpXvTDd3JHbBTqhK3y8c3Drv311ZVS5ROLAa+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gYUEjJV8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.2
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010002.outbound.protection.outlook.com [40.93.198.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5FF606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 08:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E5FF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gYUEjJV8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pbTf33xprCFUGAMuj44HYFaPAiSLNBhh1Z5t+74c1LCAIt8DZxcPzC01DLj1uNxI2KVBQiCF0u6XntrxwZiMUOD04MDoHklUPoApl4cMK7dpDWNsbj62S1pc36zlqv5g+Q1Nc8jRtLnXmnvih3EzA6VU2vzl+MWU7RX++GlG79r7pPsOmCEjY4Q2oBphQTmPwl4q6iatlfpVX7t468RbYGDqvEuZpjL9jsu+8YEHBIUAzNY2pb9XY4aQqGoh3KVtm7L1y4YITAhcrOrTTouqj3QyL+Tx4RnsFEBPHq2px0v1JUGJKI86HgzkYPJ9M0bbjrZ+JBt0o7zqj6HTE30phg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CzRkxvS+F0y8rKyjNGw7o0EUuFPa40cTaohzh86iARk=;
 b=WWT72vxNVspz77odIf7gdwHZsGIxtdwAf4sNtO9/xcUBLTtIipsJ1M/z9RIZ/XVR7zxsqEq/RlEDW4daU85kYEewacJgY6fn9sunwDUPySph4eB2tHq9eNKsE3Bim8xP+CW9rRAVaZEea04DuZLt1zdxZXALkP4vSuMX/C996igDQjfQ+mDCnUtgd1m5zJP+zJ1KeAfDQbv1oYW77hRF/S0umvhcx1oUnbXPoYSo3gGvstSWqCshQN/Bo47M27MYwHWtImo/mE7K15R4GzJMyqvNjC2+t8zVHQ0i2I6UeZxvwr1IjFLlNm3dyGU8pAWiJbW8OPoUTRFVRlicKTb2lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CzRkxvS+F0y8rKyjNGw7o0EUuFPa40cTaohzh86iARk=;
 b=gYUEjJV87R+hVDN7HF5NZb3gfvip/+zjSdBe5Z/thCGEhv/O4KLBxKs21zMfrGU4SXIg0+uDpxmJXwkCt2wHCO3bgCRqSSy5raL5yFz3PauI2nw7PrMrC+l9uUvui4g5oUtEfUKe/W2rJqZKj5sREk2tHJDfcdaRLrDGN/HJVzXs/JmO6DH2r6ExhTQ2tFr0EFqNSqw/3LPg5Uupgum/WFr5WDumGz80xEG2e+LZypGVOa0Bp8RDDJzHFCNSuCBsBphNsJiKbL6h2Y/UbStag+RRoQKpaGJIDqSMgiT7UNhL5s/kdBhpwWKbMJG5CrlBMzQdFowsh3+Zg0KENyXttA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by LV0PR12MB999067.namprd12.prod.outlook.com (2603:10b6:408:32d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 08:08:53 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 08:08:53 +0000
Date: Sun, 29 Nov 2026 10:08:43 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: netdev-bot+sashiko@kernel.org
Cc: kyuwoncho18@gmail.com, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, dsahern@kernel.org,
	lucien.xin@gmail.com, willemb@google.com, horms@kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] ip6_gre: return the full header length from
 ip6gre_header()
Message-ID: <20261129080843.GA536787@shredder>
References: <179553307366.1670514.6802805102726706751@gmail.com>
 <179591921239.3135.6275849297644683022@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179591921239.3135.6275849297644683022@kernel.org>
X-ClientProxiedBy: TLZP290CA0006.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::16) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|LV0PR12MB999067:EE_
X-MS-Office365-Filtering-Correlation-Id: 2bb48cdd-5d5f-4ab6-43cf-08df4df00214
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|4143699003|11063799006|22082099003|18002099003|10067099003|56012099006|261026121527099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	pxWsUTCR5Io7B/uEbXJpSCRRCs61F4I0z/mNylJulBFXb8J6wCDqQj5POQQXBZVyoSw7uzY1qZwtn/RHyTaK23VbP4Yw/ty0ubiUgywHAFXUythqG9X13VXCmGn2ocMDU30OhdAGQrsGjtxhRd8l7De24bbQfO5AMEb/I95pnkm/A/I3gncE4z2Y9MqEVDJ08Jd7Zfa0Pk4xJ7ktfmaiT8dBiaaw1tlKkAqO9I+7sI3KZg0g+n6m15Z4eI5cF+yVBtQmfdeFwj+OJ0bnB/04Dy5j38/x+44IOp8NT9E74lFo/ATEkFVBgxD5eOr0L1ZorQV82jDb/X6CKEWpbB2wJ9FFeBYxk8OOdZAy8xugEoQ5wDLy88GjvJYtZJJquRAriU+K+tpspekyZ/gid2TL/h+lpvx+v8IPZgmRKrtmtbrmBJmoTGCFrj0O1MQJcEuuouiQMeWguL4PBaDCkyI1+mFINRgc9pexzzlc9vgh98zHVnxoYfWCBenf7bJ1ygfLVKJKN6WA7nDCC+QMntWefLHAXXs3lgGzbeHLs/GD4rpJ9ATtDiMV8TtxbRWQf0Zke68aDxWTme3IuDzGpWsV9M3E78hZ3wO2fckc8XYfyqfs0tss2x7YNVE7eKrc2TJVS8Qdlfm/Tb/OLDUbTgsbbkiSSDS8dgIcsoUFkKEdnnQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qWtyfV9fj2MS/DHPMYcMLj77OmdNKZ4S09kC2RmkCH9Qol15yUviK190iok0?=
 =?us-ascii?Q?JDqNC2WwF9OCyK6ZL1fcG2HkKju1+Rpnvw2hfFkBGefWaBgSmOYjCRnoJNAM?=
 =?us-ascii?Q?7BiU6VOOsLq7+nOa0keMaGOR0HBp6SWDTQ7OuH/OApyl6EiytrOIkXWXBWT5?=
 =?us-ascii?Q?fNxMDbK5WaUkvkfOvYIsqaAPRAo67JvTi1AuX7Z9zyJ0mpkQh49BHFEg7p/t?=
 =?us-ascii?Q?ck5SQ3eMjv4zAitp3w8GBQfyBWoCr9cO+wbLVWu4PLMy8ueP4NQQafm0/YIl?=
 =?us-ascii?Q?kwB4fWnK0z1s+4WnjO6KU1KXLReVYLr55CygkQld5AY1g0NAC8sNQcQhpfjH?=
 =?us-ascii?Q?CF6/Uk2Mv4aiJjkY60sDpBXOdbHhNBOqm8mMw3AldL0co5JI5+9kcnoMRhTF?=
 =?us-ascii?Q?DrmFOvO5mD7AZk1Mc/O6u7e4TkKniob/M+C8RZyKmwEXLYmgAVkws1r9fpwX?=
 =?us-ascii?Q?GvulFOnOwrbdN+VAtBObhJbCnsylOvS2TZRhSzPUde5alFk5lstc1cyHzONH?=
 =?us-ascii?Q?nl+YBKnWWwKYUgXkEGJfVMXDGhraWRHYutiPw4D4AITjM5MqN/Vln5eABXoZ?=
 =?us-ascii?Q?KWDyXEH8VHAD/AklpDlYZm49JUREe3AslXDDLs/8WdAlhs+fVeKMpBPSJZbc?=
 =?us-ascii?Q?akzaVgUzPdR4xYAZvuJIL0Ow2tBhU70ZXfIKrLMG/fOxu7MFxQiXWAIMEA7A?=
 =?us-ascii?Q?MVJA5niZNMuH81ROmDWghqk0G4UKiWG68x9JSHY/sgSiyPqEDCk+XJPaJFRe?=
 =?us-ascii?Q?VcWQaKr/kQrpL52HlewsCpRARhSxEyaZZYNKjsu43S4zCXzmxHPTdu4l4+n5?=
 =?us-ascii?Q?QTZZbddEsyJOJoGv/ve3iyqZJTuaJ4QVHyETnqUJFLj9AdT1oJ16haZks8h8?=
 =?us-ascii?Q?WnrHrb5qG9pkZLnro5iEzw4Lde41pCcuDDSzDo8Y5QqDlnKn5P/nYB+nilR1?=
 =?us-ascii?Q?cmoMCTViJZu1cGDKS4XKNaO27QPf4mWqttCzy9ne6azcYeGoNtQ7JYgRefy+?=
 =?us-ascii?Q?itxkrcn+b2bl8bKk3dVcunQXOLEphihsSdvb7nc04eMyJJltlJcrRt9g3mXm?=
 =?us-ascii?Q?IUdmesOB9hpDtFPtA19rPnvLKOB82WAh+D3etR8jMgvGQHfr8KkLH8zP+KqT?=
 =?us-ascii?Q?FPp+vdVRFvNrPQmbg4ADupJh6ZX6KcnYT173k0IpZlcMlE6I/NCNNMl8wSPd?=
 =?us-ascii?Q?F1A2ZOkcCkK/y5E+/YbVj0k2DrxkLt+x9ahGmWrhYn3lNQFXBAdNp9xjIbCU?=
 =?us-ascii?Q?Q6bZAntj3blHqllZIaBddY5MjnkGQy9WFVjkLCPfZCjBUtzsxV+JXK5ETsCw?=
 =?us-ascii?Q?i94CxpG2kW0I76iGNOBLtOO7rZfmp7YdDDcBlhBNxwpU4YWcT/3fM+cnQxgc?=
 =?us-ascii?Q?mNZb7nHqN8M4xl/L10xkkwsDwuS1KqnEwekLSmZUteUtFKv/BcodoWnQhuft?=
 =?us-ascii?Q?3nhU0D+toXlmDkkLQvJbbT5AUF2zS+I1hu7QoQ/btacZ6InzrdysF5b3KDuZ?=
 =?us-ascii?Q?ZcUISbk1isD6Nt+r8tzDACjvD4m+NIrE3BXcpgs62/rV6RwQdUfxuuxZ7DpL?=
 =?us-ascii?Q?85SGJ3DwOhJvFmmm1/v1yt1Qf8mv1LmupkSOdF7rHa9shHrUCfzI0/2M0w8e?=
 =?us-ascii?Q?oXH6bIC4a9zSUYs3/nmgkD9vTqhcES41fkJ70QeKK2YyGngw9o0QH7VVIQ5T?=
 =?us-ascii?Q?oNLQ6KNhvelgsAfeV+xwO0AXsh9qBtKvMTXG7Na+yWBRS92n?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bb48cdd-5d5f-4ab6-43cf-08df4df00214
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 08:08:53.3558
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4ZWtYb7gkNHvZpz26UugZf2e1MsLocCu6lupXzbicFZR6pxtr6u7uBN/vs5ZdH/He9MByXSBScwNo/LLbCnFIg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB999067

On Sun, Nov 29, 2026 at 02:26:52AM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Low]
> Is a local packet tap the only place these bytes end up?

Yes. These NBMA tunnels are completely broken. In this mode,
ip6gre_tunnel_xmit() passes the ANY address as the remote address to
ip6_tnl_xmit_ctl(), which causes it to return 0 and the packet is
dropped. It never makes it to the wire.

[...]

> [Severity: Medium]
> This isn't a bug introduced by this patch, but is the header built here
> ever removed on the transmit side?

See above. The packet never makes it to the peer.

[...]

> [Severity: High]
> With needed returned, packet_snd() now copies the payload after the full
> t->hlen + 40 bytes. Doesn't that leave the GRE option bytes uninitialized
> when okey, oseq or ocsum is set, or when a FOU/GUE encap is used?

Already mentioned.
