Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797354113;
	b=rsdugbMUprAsDaX4ZAMqKznVmBf3m9sZ97gpEnfF5HzEEUt454iZSKG6FK0QrH2ybfBR
	 5JZ8Lz2uIBibhyDomWR6LR62xH9m5Qi74KQZWX9nOx2PPHbuZzuIc0UiUOC4u9+VL88xg
	 AOxVHZOy2gnoeXL9Qo4KBCLwLmqy9rSOHu5uczU04QQbtTdcMtVkMVCcnV7fcLhp1oObW
	 WqPcM3edBpRpx69svFbr8/g0TnryLl1HxwU0li9i3XIZz0QHO1GgNi+5OB+AOfRPp3uDd
	 4vraNHjZOw9bi7y/ZtLEQjBWVob2p/RRr3y1D89r1n4DdY/+tzArd3uOrKY6hrNjgcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354113;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=bvYo9A/zMDpL9VCxgLLzpK2TZKDD8AAdopnhoyEs5ls=;
	b=EikB/BedG/G6GvoIJvvQyeDkY5TO85Vl1hRQeJe9Ctii/7OcJUmv0pS1dwEaWvSF7x0j
	 P47KE9aXsyyLPuxc+EOpNeMx0LytIyGZHsPqRvCHZjNUj61KtVcjhGGnUoxjxDFLh09pX
	 FTErQ4Wi8XG9m+2Kdld9fAmg942DtCDBQQJeQd22l06hYZavvHe4NfrUkcwrC9VFHCGDd
	 AsWfg3WL3yJOEWldbl7sRyTO/MzZMA5zOlo74puxNbjgfCTD+DtAv6hiAtX0ueLUB6I8f
	 BQpj5QiXk7FwXkXKshiNbVM9v9ZSAYLjxS0NHGBuxO/RhxfcqM4rNgKaxNu5VoktOLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=E3w63co5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.42
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013042.outbound.protection.outlook.com [40.107.162.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADEE606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=E3w63co5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z37mBSk8QMzEmYlblguFW6+8b/GpFV5IecFeEi033eHkfKuP/y3xMHbPzfWZFT2GcrD7F+ryqkjHMN2V1n2EbhfOHX49p/U1Bnct08KkSQIPyFpS9D+n2lo72wf3VHI0zoq0iCHPZUcZE7vsp0IzPoc4I2vIEKqdLKy4WODKQqe/9z1jGQJlSGVVtO38aCRFimJqv3rzkuqxwrIvvPOXXQ1Kxs6vqIM0CV/fCwWQyvIPjMYWcCMCgYilhcauVl0Gz8ObomJEV1EpRK6POxVIiR4btq/1xNla+Na1xpTBJsflFuextRzjXCZWSzDxSWnDvuhrZ37/BrwnpRx8yXux/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bvYo9A/zMDpL9VCxgLLzpK2TZKDD8AAdopnhoyEs5ls=;
 b=MBp/ECrd1sqjlzV8CooVAVUgvG3uaH+1XFCWPbBKslNVUz9pPJxhde5n+UU0Wq3A0ibnTkaE9lJdpROoHaHQW3XR1J9u2tBNrleHcYc/ZqI0SAzsE46XQdqiYRSvd9h4IztxrFzqe3NbBEC3WWODYRUUCbSu79qnECOqB65pegVChjYQN3iutoQGgJR0kN3vKvas3Dg2pVYoIIifpjptkAV2klPxgophiNPY32jWhU2qJGTZwOnMkkG61Gyi8h7pvjLi/zRFTIk8on8uaA0llV8E0XrLTsmMMf+X598aEYukhCzbwjDM4XDDk2WAp043qdLoM5+8YjEOLosk4Wr+zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bvYo9A/zMDpL9VCxgLLzpK2TZKDD8AAdopnhoyEs5ls=;
 b=E3w63co5LXMYAp3JW9AsuSSQe3SIP7isLOd/JVkKn5KxfT6LnhW8gkkGxNu6+eDD0u1wb7lFImhxodDE/cHKPSsAlHUHUaZLenSTdHj4ttlXm5J9inzD38RcA+E1xYxR3inRuKld6PKmCP8HpiQeIgjrhGIzdKxhu5Ynjecs13Jbm7D4vdjqqB86nOBIUSGvwPtO0k0/Jy1yjFUw5mRXpXNPRJoTkPejhZSUrdeYGca0NqvvY25U/ynrlwAGJ6iLd5c4wvKiOGuIqp5gj7fSEwbqdcGVRQu/1jYJ6e4Votxp8yVkETTVE0+LNfFKBcNwYUXfTIrXep4GrBqMKeeeJQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from BR0PR04MB755739.eurprd04.prod.outlook.com (2603:10a6:2c8:5c::9)
 by DB8PR04MB7097.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 17:01:49 +0000
Received: from BR0PR04MB755739.eurprd04.prod.outlook.com
 ([fe80::84cb:5d9b:dce:2492]) by BR0PR04MB755739.eurprd04.prod.outlook.com
 ([fe80::84cb:5d9b:dce:2492%4]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 17:01:49 +0000
Date: Tue, 15 Dec 2026 19:01:45 +0200
From: Ioana Ciornei <ioana.ciornei@nxp.com>
To: Josua Mayer <josua@solid-run.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Ioana Radulescu <ruxandra.radulescu@nxp.com>, 
	netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>
Subject: Re: [PATCH net 2/5] dpaa2-eth: Free the IRQ before releasing the MC
 IRQ resources
Message-ID: <nmruuehhiygpzkagjfsweevkay7hvu7dhggog7tqkdmcdqwx6v@rtdmhi46jkqw>
References: <20261214-dpaa2-crashes-v1-0-6e48e8b23bb4@solid-run.com>
 <20261214-dpaa2-crashes-v1-2-6e48e8b23bb4@solid-run.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-dpaa2-crashes-v1-2-6e48e8b23bb4@solid-run.com>
X-ClientProxiedBy: AS4P251CA0019.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d3::7) To BR0PR04MB755739.eurprd04.prod.outlook.com
 (2603:10a6:2c8:5c::9)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: BR0PR04MB755739:EE_|DB8PR04MB7097:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8278e652-1261-4f7e-83f8-fd5ce0987432
request-id: 7bb80104-8e1b-4afe-a35b-08df5acd1bb4
X-MS-Office365-Filtering-Correlation-Id: 7bb80104-8e1b-4afe-a35b-08df5acd1bb4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|19092799006|18002099003|22082099003|261026140227099003|10067099003|261021123027099003|261026121527099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	K+ASKkDBgIeefxyyRpQbSP6fAlpeN5C2djoI2Ddtpvo8bCA58LULBt8IOZn5s2g97H2Pc8zMRmaveb49/Wc31krlsiyD21BFIPLlNM/zRkwSN/jPTR+j7TtUz3TcsKI737tGGMcXqKB678htRYy8e8Z+tTkwK+i7iqoNWvcFaamHWR1f9AHyYhiAosjN8ByZRyR5BFIpgpk9bf1EUDTmZg5hYRdD7iQU0S5RWwq1SMu/+lkIiLYiE3m8d2QseyUl7gWk4ozdRxJWB6UMo0Q4NpctHY5TWVMd7y/i2eWiRYbb/5WoHQXXsDDxXJdgu6J39j93SLTQj3dS10lt2VsU4hn9yPp9GUUIDILt/sIVUJgujfBPoi1pSDxzoKJWk9jeVbLO5q/N1nEmYgvjpK2uokWZtjxCksivj4ZwSXZIm99gbibGlf6h2WHyZE9YPIuNxbXZMUb8W/8xZVS4Ki/NBQ9+6FPjunKsxJG3mDc1U871BhHQnMdf7EVVXa6IHCEJhGW4pHWbg0TWrNFnnjkNW5s30RU4L6OqyarIuo+IMF+HWOpJBB2iwWYYz3PV1ZycJBMIkGUpjCF3SM+Zt2yPr+++Tak/O5/4kcOgke4f2dzuK+lJyP4g80vLJHww6CY5kZDpwrgmmIAn+Eap7wHnYUpF1baO2fxZ2W3isg2dpt4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(19092799006)(18002099003)(22082099003)(261026140227099003)(10067099003)(261021123027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oR38+ac35U3OCUwV0to5LdLS6KVs9n4mFX7waULM0yzIi5mRXSoyc7LCkuzN?=
 =?us-ascii?Q?ceCn9mbFQkMr0JQjuZKAnIz2d0R5NovKSy3Tp8wb7J9bVXWrt3S5OSz0ow8R?=
 =?us-ascii?Q?UvnubWZ9SJkLsGbUvrptkIsJNt7M7zG8cRp1yFTy+3FB/tilEn9JKwBiugS1?=
 =?us-ascii?Q?R4dKTSSrTVThVJ/V6511XpddNCE06ogQftKxdV2eV+n1BrL+Q3P8n6sztQhG?=
 =?us-ascii?Q?M2dcYUa1ml21NbUxxv/pWQ2B8DNAgNUb7M02FKa3u9WML9FO8RjgJlpJotNB?=
 =?us-ascii?Q?G618JWcBHeg5IsqhNFBOkJkqEb4umxEdsP+FXWT4zIK99b9UUe8QudA6gWzO?=
 =?us-ascii?Q?Gxjs8XeEJcVA3f95NxZbNxN3X34zntAMvoPWJNpiklWmhDIwLm/1K8EVUdO0?=
 =?us-ascii?Q?ekY+eczc+pNNG5KJ2xs15FZUWRZXglThwcQHBDvGN7OlTwPdL0QTlJJMJ2NP?=
 =?us-ascii?Q?pMdiLJ7JTpDWBQnJ0yu9XoEM3ojlNSlT9o+SdpxMs+7uU+RmZbOAqkn+OghH?=
 =?us-ascii?Q?BfGDj/3nFxrAaP541TyGykKWvUMF78S1S2dwAiQQfQCJWt+vtreDaZJ4nGBx?=
 =?us-ascii?Q?0vXydqyCcIQQIV7MSZo5ZrA3TJnLSCGQekNrJgZDpE7ZsJfeptfA5TkHlN4X?=
 =?us-ascii?Q?PttxWnrqAxJLQJHIBqYYTGDO2oj9GlVTnqrPZwUzmT5fAFnM0Rri6CHYTZcQ?=
 =?us-ascii?Q?gJFNfOJZkQXoTlpTzsY5jBSNMf/tmjB9usUrCha6pJw6dWNYtq4myy6Djgfn?=
 =?us-ascii?Q?bjOI+K8GLnGRmZ3YDkaatSqA5I2jxpeYb1CKiFMNea5ED8D6H2a56z2iCAAk?=
 =?us-ascii?Q?owqbEzT2H84bdHuZxesRXiw8cJrY3HpJMJXDpc7W1cdGxmVlVX+Rpjq/lsnZ?=
 =?us-ascii?Q?kUWowKJ5cJUqK9EBVxOlmxiVrCfjOFFvw3ZOTMsvWatQj4x4E/O5+snF31wm?=
 =?us-ascii?Q?p8pS/5H4hXHk6Pi6lhc+Hs/0LQOkzKYxeEiBVp/mBeHjXeMpRR8sctY+WL/7?=
 =?us-ascii?Q?WJAi/Fn7j0+ycUHHf+X60ZM3c2HBiZ6VEdk0lkni7kbdrmcFLDXfhpbh/m7u?=
 =?us-ascii?Q?QxkftDAU9zzzMKlY4VBB1ujp/7yDTc3iYG5VOwX4F2jhKBrVG96I+ztoXtIB?=
 =?us-ascii?Q?z+tx5ZzHbIs/z0HDlKaKpnHH6y4qKA07oIRWm0N3pk7C/NpDzUQsh8gPhNfC?=
 =?us-ascii?Q?g++zJtDeWzm31LEXAswyjPG9R7No1hcX9tbBkraa6fn1isaaEiDhcZGOrh52?=
 =?us-ascii?Q?wLSV1VwU7MS7Z3y+NWx9HEO3ebyhQ8zW1lYMdvsy7PRLckktMNFzG0jtqRUi?=
 =?us-ascii?Q?wJEV5IWxHFw9ecc1AeTeqdygospkiEBxNiScfIjeGZng0J/WRpIaKJbSc4HR?=
 =?us-ascii?Q?QxpcyCtzk33jVrkIIpMn4smMrzguj3YBjr5nmZkll8PNXIP+mccPPeyNl7Hy?=
 =?us-ascii?Q?yJJ6AYzddfT0OGPnhx5MzJ3WpCBG6oASgt192/JAfVUevH+9TkIUgJp6vgmm?=
 =?us-ascii?Q?HEGrbIm39dtgrbaoxWQK25z8i/buVsQCGg/OR/BAAZT2eOPLThL55V9P627H?=
 =?us-ascii?Q?D5eZLoJtjUZqybONh8lC8E+mfT5AmXDcwS+AxYYVvyBVAtDwcUgN69cH1UrT?=
 =?us-ascii?Q?2yNKPfHa4bvHedMeL5FKv6qe9o8s7Ph0HkB03L7j7xz7s0PDmpPIOTrDyksM?=
 =?us-ascii?Q?wOigyaPJd5w8h9Zv94tZ3VeUjyaWt4vrbRtats4I3pLaoSNn35dDGJNhE96u?=
 =?us-ascii?Q?Rr1oU5SOmg=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7bb80104-8e1b-4afe-a35b-08df5acd1bb4
X-MS-Exchange-CrossTenant-AuthSource: BR0PR04MB755739.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:01:49.0841
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VgWNm9dIUV52bMx30zPX11stADR1bAuYcegWezTujV+TQEEdrE23qgNWWMse5rjSNFMMLjU/t+wN7SUXMBHkMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB7097

On Mon, Dec 14, 2026 at 12:20:46PM +0100, Josua Mayer wrote:
> The IRQ was requested with devm_request_threaded_irq().
> fsl_mc_free_irqs() returns IRQ resources to the MC resource pool without
> freeing the handler. An interrupt can therefore access the freed netdev
> before devres releases the IRQ.
> 
> Explicitly free the managed IRQ before returning its resource to the
> pool. This also waits for an in-flight handler.
> 
> Fixes: 34ff68465a17 ("dpaa2-eth: Move DPAA2 Ethernet driver from staging to drivers/net")
> Assisted-by: LLM
> Signed-off-by: Josua Mayer <josua@solid-run.com>
> ---
>  drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> index bb3c55d84d89e..19427e16df114 100644
> --- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> +++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> @@ -5036,10 +5036,12 @@ static int dpaa2_eth_probe(struct fsl_mc_device *dpni_dev)
>  err_dl_trap_register:
>  	dpaa2_eth_dl_free(priv);
>  err_dl_register:
> -	if (priv->do_link_poll)
> +	if (priv->do_link_poll) {
>  		kthread_stop(priv->poll_thread);
> -	else
> +	} else {
> +		devm_free_irq(dev, dpni_dev->irqs[0]->virq, dev);
>  		fsl_mc_free_irqs(dpni_dev);

Sashiko points out that there is another missing step - disabling the
IRQ through the dpni_set_irq_enable() API, which is correct.

I think that once that is added, a new function which cleans up the IRQs
and gets called from both places would look better.

Ioana
