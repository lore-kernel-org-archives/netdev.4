Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798306783;
	b=2XdK3j8pjHey5I1vOWQA+pQNBamgXTZ0OU6TLPR89PmoXbnRg4t1uQCPDBXzFtqNCeA4
	 XNb5bJKsS2qx/fvRWbPWXdgSgNsnrawGG5eGo/T/eBBEwKhlrAMjlqcEi8lyR0Pqu+yOS
	 XM5irXAbxYUjC+/Vl4C47lXTTuiO09oAlku8LoNolp8hRwA8IlWcaMRjdSQzttpYm6miC
	 JBLi2spp9fzLbhIbrwHHIlC0jFpSX5whFb2gv7eyjdKSgreTb3UaL27x/FkKMdTLz8NVf
	 o34tTQTj1BFDcYy6zGQBb2Som0rdtjXDRJb2gNhRZN5xc+71JYM5OJ5KoCDHZKPZ70w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798306783;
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
	bh=kIjz9mUk7snAslrSBTmOc/fYsuZFfoGWpl5l5dCRL9c=;
	b=vsWO07lnawtkVxKRSnqZhsMEcxTIcbAhMdElZdNoGK2u0oL4tVPZjZwWjQ5lGPIhV8KO
	 Urz42zVIN+ZCdrNCEjNuLQ9GCIQnGMblwNkT5E+l/iYckOBiSzjtHPnu7x6j65+mtWaj7
	 Uv3vd8ngzX4nS6slB8LzZBp2caWFR389OpLXx9V9lzFmyHM6ql0fRiG3O9onlmcVKZJIh
	 ykfN73rXUL92RIzykbdEFlUI2zOoybS0QMpiDv0ujdNI9/mBMTn0DzJMAr0g88dIgYfti
	 KL99zaGCRjoKFkqWerwzVL6tZeMx8ko6AJpZySDKUm4vdYpC6JdjfSRx0Qq0qaU0zxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oRt+Fegr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.52
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012052.outbound.protection.outlook.com [52.101.43.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D01606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 17:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1D01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oRt+Fegr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a0Ws05VEX31Gcof8H/OmnpwuNAlL41ZGE6Ut+2GapO6Xt8GOb3LFj7f0FUlIJSKi5zqHSo/BBYs2TILg97AMwRe3O3j9X8Nyevwue2tY5CdoIGXMq1hXPmO8g8XAiFEJlJW1C4G55XqKOQj+6w0hb2EMLHeWEBZni8q2SjrSgZMwmMNijkk7FK8z7pOe8c7iuXjwDE7twv3PHfBs3+WMDoIV8arpihynA7vV2lO6AG/+1oGsSn27s3eIDol7cvAVTlIuyurq+yz0MakLe0BxFqjj4UBNOFeu/TkEpR+6qt0o1KH3I0VF0MKDVnofqipPX7KECtYvtDRFgjLE1HJrNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kIjz9mUk7snAslrSBTmOc/fYsuZFfoGWpl5l5dCRL9c=;
 b=vOOkHuuQvf7r52fG4jf8uMpzYo6JNqjGuNHUusa4ELi3aW7Y5aN61u1ZErmXIHWEL+x4/ewoQt759//9pSWipId3fGgVfr+srFK0nFL9Fc9dwKuyoK+QmSbMXQysnpxx+H6mE2mFtW9ApW0X2+QF7PQrgrOgHtnJoU9MnRb1gOD3hjsLNbztyDO/ASJg0F5/u0tadtFjVxo42wuW6nEgeWbcsMAlwjLKYPPsF52IGYWlFJ15+M+jOTmsZUwCC3zUEUBLK1g+zifEXYBf57xWwr3Xh2CgWgrnXonrl6sj9yL+4MvNPowRcansXa06rwWprj1Tgchn2E/B+Puw+ta6Ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kIjz9mUk7snAslrSBTmOc/fYsuZFfoGWpl5l5dCRL9c=;
 b=oRt+Fegr08e88VUcAPYyKSZ2ogGcf1+A2D1Y7Fa6OACTs5+LFuH6c7dI27D3A9eDqUXU5rwIrX173+B77qgfo/R+tgyk2OBL2xHQpDT9ESl53ojtloAMlMh4Omlej3T+05QL2ow+eQRHjTnUYtMTd0XcHZic7hcr4Q4EZ4aV43yhlWFtMwa315ZXpencKg8+G+GZ90UYQMJGNLnJagksGjpf7AetegefeZJctKj/LiP96+zBZFKb9ChAqT7GA8WjbUaRX5HqDtvyK9NN5Cjq3K07rzAzRqV4jvAGR8wOdJEjD02XiBzlJ+pwKQKvRa/gOdC0M7AEwktUUtX+g20l9g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CY1PR12MB9651.namprd12.prod.outlook.com (2603:10b6:930:104::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sat, 26 Dec
 2026 17:39:39 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 17:39:39 +0000
Date: Sat, 26 Dec 2026 19:39:29 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Hyunwoo Kim <imv4bel@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>,
	Ralf Lici <ralf@mandelbit.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net] net: dst: keep old metrics alive after copy-on-write
Message-ID: <20261226173929.GA3669719@shredder>
References: <ay4oAXB8BajDVUBj@v4bel>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ay4oAXB8BajDVUBj@v4bel>
X-ClientProxiedBy: TL2P290CA0007.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::9)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CY1PR12MB9651:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f0012ac-3794-41c0-5309-08df637737b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|7416014|366016|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261021121427099003|261021123027099003|261021130227099003|261022113327099003|261022075727099003|261021135927099003|261021133027099003|261028144727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261022115727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vwn/xeftKo3o2HftztsRwt4+4j/FG/OuTqq+ruSm7J/fVbFW75GocPCVGo87VMfBz9WrJ2Bu5ja79VRWx9ZKrl4NIjuOV+XmORq0TaqwGyWPgcT22PCVKTO8OtV2F93PASeujscQB8TnyHxC/YkeYhy8DJ5NYRdbnRmDUFftqipokdzAicaxUjBMs59QZIOLWh/cVxndopxY9bh8rsGYcl8alWIrsf786NiIgJF3N8C50WgcA52RF7HipjvOlT7aUamU0d1ucGmrzF6pbGJSlqOEuLi+Irg1z1U0fxOv/OMyveOPkre+GghXek1uiW8AD70Xu0sZgoczPETSoTMQ3m0YksJScSgIcFF9ama8ZGHs9qGnX7ymcWE0IwF4Dv0AaDZ8xC/f/m9DvQYqdu1Zhyi42hw/zfWeSRaDZ8G+z4TWfTiCrGbmbGEIdsLrVS5anbIPtAYlmpd+BuFJwqbEjdaEV+pR7AEM4rZO+dIK/2fKHJt5MdezIiQENQcWx/RpKr/cvDMdD+WtgxCZSNNa2Y3RaHZ80jje+Sl3vhgoal34GluXRtujsIASl6ZRC7i5Yo+Xb+xTfhOIDB5y4WjmiuPhex+YWxQ05ofauVwztU8SUMvdq9SlPZkRPZSr30KHU6JQe8BDDNWNn78rJx4LHQsKl3oCauiDvSQmhqiDOkM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261021123027099003)(261021130227099003)(261022113327099003)(261022075727099003)(261021135927099003)(261021133027099003)(261028144727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261022115727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?onG79Gx99DxHBAX80OYb28/u/QYQHz85hcCysaD4Vme3qEJ461/1o3BuEKzT?=
 =?us-ascii?Q?fBxDYqckQqyOuv3WH9DjVlAGbr4m2kmvYWMKiCOJPDzVh4ULwCgYrnJTqeMx?=
 =?us-ascii?Q?wDERh4eBsiSzVu2zMwP9R5ZPd+9Mpxv2t0WKYIwJMNTIijXwp6qmRQpR38wc?=
 =?us-ascii?Q?jEZAfroGkeqKe8KM8hWeMP3su5K1TM5qeY/uP9bZAnu051CeYucX5CH3hLxL?=
 =?us-ascii?Q?qrVeog3D84rkJOYLezhsW5cO4zZGlnLKcMC+b07dWmRTNe8QlPSIM8iOI0SW?=
 =?us-ascii?Q?9Wdb3zuuvA0zDmiWovS5XnqymaIavuGuhfSw99OaEDXzV6hYFUmPcwc+i3qs?=
 =?us-ascii?Q?X4roTAbxeHTgYlMhfi4ErhCmFf+Hlbjb4qFmLLtMZEfCoFyY64NcDbdwq2al?=
 =?us-ascii?Q?86eXYPJfJcPQ06bXVqdboZPF/M3RHeVc/q/xvwawoE35yTqy2c2vAKUCk/Jl?=
 =?us-ascii?Q?/BezU6lg0dN5/QWsBGhajgYCZRS0crVXdKcSzLLGgF7UtWllr0aHQCR+/4M2?=
 =?us-ascii?Q?ewrQGmojhqcYFZvRf/jl0dL26p0LP66+uoQDd46XP6IQOSHUFMURLUvUTbcG?=
 =?us-ascii?Q?Yk8MaVR/hmB7CY+Of4PvmYdzxT3WkQYSIZHryx/A97kqQDm2vTjWXq5p7VGR?=
 =?us-ascii?Q?DJ7feoJ/s7SBFxp2SGTSafeLFPTyJ0aiIxexZBwKD4K79fTZ2atpTl217Rlm?=
 =?us-ascii?Q?zKPcKc57J2ONbCSuTqaExpH9z9Bjyj9sH0UMarUZdRejARTL2M47Ivp3IU0t?=
 =?us-ascii?Q?EISijO2sHV9nYXAWkv0WHsRMnvgQOFFgkFukLjwCA+qklylyE9+w/vb93Arh?=
 =?us-ascii?Q?+1DMLs0LMo+0stLBB2uIkWs5yy3gaW95edLOu98y8Xm2wQEsjFKPtEtJBu9u?=
 =?us-ascii?Q?N+FpyhHCwZqZsnAyxpyh7Vp0yWwlUh42kpgMHRCywIE8dkKyGbwx1jcfTc90?=
 =?us-ascii?Q?6zWE+6t7wvmiX45zQZODENntPV0r183L6y/O4mQMdjFrN+jBhC+rlPq/+3uE?=
 =?us-ascii?Q?iZqxdFP2FYtZY7+QmE3vayL3MtTQxa2+T/7FbWIMJC6hY1RVSZOHVvH9eXS/?=
 =?us-ascii?Q?8khbPvm9cCaQAJMH7+Ahl0B9gCtmNgJ88weV8KScwVebppzdWMvqpGzJO3ru?=
 =?us-ascii?Q?l8uD6WN/rEfB4NhXF/DMBq17AbfwKPE7cSuZSBKQ7yzH+GnSMcvGiizhb68r?=
 =?us-ascii?Q?mBDVHAvahOe2fPOH6otcoWV10RiBSfQ94TEqDzxthzO6rhON9sQwJm2pI/KV?=
 =?us-ascii?Q?GkP+YjQMy7ikevPXdLIcwccOz/XGO6CEB7jJgRZOxp560q54cK2+pOEvoWhm?=
 =?us-ascii?Q?IHc03vS3JlBgW4BbQMvnvOQRZWFG9iIW8zZAZouNy2cvY7+dUDRUXMJiWgWX?=
 =?us-ascii?Q?Vi/idIlAv7JnDCk9Zkah8ahrHQMhPw0nTrO5VRLZ+c3N9z49nzDtPN6ABG0s?=
 =?us-ascii?Q?0CGp4YikrQWtMLJdHACHk0w/Ouoye2euGstozBkFhGb2bV0GqOhOfq1D4zGc?=
 =?us-ascii?Q?Adeuq+Zks4CNEjj5zKj2gZ3eFX/EQbIPhDAF1nI+o14j10BAuEupufsl60z4?=
 =?us-ascii?Q?VvzltzCMpWyAjjs3pFSP4aXGjbUBocnRe7vqlfUV89VLnNPb1bpYRrH4OnBI?=
 =?us-ascii?Q?rrg7aIXwLbLTLIocEtT8eGdA5oOXwoSwesaATy/8Be9CacSq/wgD2QmzrSfi?=
 =?us-ascii?Q?KD7G24IlSZrh2aLmauYoBVoQlkPgwscXor5NLvP6F1thnusMGlDkRZQw+/g9?=
 =?us-ascii?Q?M3RTPMj3cQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f0012ac-3794-41c0-5309-08df637737b5
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 17:39:39.7669
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jJmNfJ1O19l8eqnA4g5z868TBaas6lIc+84Pn6qNi9P0Ql1WUyc/Bf/kl+h5OlytT0tV2o3WEetcXgezSvorXg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9651

On Fri, Dec 25, 2026 at 05:23:29PM +0900, Hyunwoo Kim wrote:
> An IPv6 redirect exception can share metrics with its parent FIB route.
> A TCP send can load the metrics pointer before a Router Advertisement
> updates the exception's MTU. On this shared exception, the MTU update
> triggers copy-on-write, which drops the exception's reference to the old
> metrics. A subsequent Router Advertisement with a zero router lifetime
> removes the FIB route and purges the exception. The purge drops the
> exception's reference to the FIB route even if a socket still holds the
> dst. Once the last reference to the old metrics is dropped, the TCP send
> reads the MTU from freed memory.
> 
> The race was reproduced by inserting mdelay() between the pointer load
> and dereference in dst_metric_raw(). KASAN reported:

[...]

> Transfer the dst's existing reference to the old refcounted metrics to
> the new copy. Drop it when the copy is freed.
> 
> This issue was found through AI-based auditing.
> 
> Fixes: f5b51fe804ec ("ipv6: route: purge exception on removal")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Hyunwoo Kim <imv4bel@gmail.com>
> ---
>  include/net/dst.h |  1 +
>  include/net/ip.h  |  9 +++++++--
>  net/core/dst.c    | 44 +++++++++++++++++++++++++++++++++++---------
>  3 files changed, 43 insertions(+), 11 deletions(-)

A simpler approach can be to store the pointer to the old metrics in
struct dst_metrics itself instead of adding a new structure. The
reference on the old metrics is then released when the new metrics are
freed [1].

The structure grows from 72 to 80 bytes, but the allocation size stays
the same (kmalloc-96).

[1]
diff --git a/include/net/dst.h b/include/net/dst.h
index a692fe85f4bc..a7c3da9c7a8b 100644
--- a/include/net/dst.h
+++ b/include/net/dst.h
@@ -100,6 +100,7 @@ struct dst_entry {
 struct dst_metrics {
 	u32		metrics[RTAX_MAX];
 	refcount_t	refcnt;
+	struct dst_metrics *old;
 } __aligned(4);		/* Low pointer bits contain DST_METRICS_FLAGS */
 extern const struct dst_metrics dst_default_metrics;
 
diff --git a/include/net/ip.h b/include/net/ip.h
index 4f32ad6d27fa..e419f1b09068 100644
--- a/include/net/ip.h
+++ b/include/net/ip.h
@@ -563,8 +563,11 @@ void ip_dst_metrics_put(struct dst_entry *dst)
 {
 	struct dst_metrics *p = (struct dst_metrics *)DST_METRICS_PTR(dst);
 
-	if (p != &dst_default_metrics && refcount_dec_and_test(&p->refcnt))
+	if (p != &dst_default_metrics && refcount_dec_and_test(&p->refcnt)) {
+		if (p->old)
+			ip_fib_metrics_put(p->old);
 		kfree(p);
+	}
 }
 
 void __ip_select_ident(struct net *net, struct iphdr *iph, int segs);
diff --git a/net/core/dst.c b/net/core/dst.c
index a1b58850d56f..ed27a99f85a6 100644
--- a/net/core/dst.c
+++ b/net/core/dst.c
@@ -204,6 +204,7 @@ u32 *dst_cow_metrics_generic(struct dst_entry *dst, unsigned long old)
 		unsigned long prev, new;
 
 		refcount_set(&p->refcnt, 1);
+		p->old = old & DST_METRICS_REFCOUNTED ? old_p : NULL;
 		memcpy(p->metrics, old_p->metrics, sizeof(p->metrics));
 
 		new = (unsigned long) p;
@@ -214,9 +215,6 @@ u32 *dst_cow_metrics_generic(struct dst_entry *dst, unsigned long old)
 			p = (struct dst_metrics *)__DST_METRICS_PTR(prev);
 			if (prev & DST_METRICS_READ_ONLY)
 				p = NULL;
-		} else if (prev & DST_METRICS_REFCOUNTED) {
-			if (refcount_dec_and_test(&old_p->refcnt))
-				kfree(old_p);
 		}
 	}
 	BUILD_BUG_ON(offsetof(struct dst_metrics, metrics) != 0);

