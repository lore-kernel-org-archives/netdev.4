Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798642238;
	b=AZez6vkFXTx+KGYti8CNCdtp/Sv3hgH88Paazv6dwt7X9cgHbhAGWLHrQHbpVx6ZqKqj
	 g1Y1txAvoovGucJJGN/5bxBZivD0dkhhQSiuaFkY5XwbzbARCKeZQ9vQL2CV9O6OqTJXh
	 0xXDP4eYQ8TzwKEPKHQzzbj3L8xy6f9/zKek5ETLqAlioOXnzYEBd7x94um32dwXrt51H
	 2JbPdwl84Ga9YGcJjAZSszo+8rQiDKNqdYoD/lNBwR/SVBpDx9lRaKXUzkfSf92AtQsf3
	 j/nj5YkSsxlH5h0BdlaJOQ6kc9wVxdSQzU4nTE8fCbsgRRLKm1BQ8JYz9f7pSbt9d4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642238;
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
	bh=Z365omg7LsCD1ZM0T88W48DGlq9ypq52jDX/VJk04JQ=;
	b=rarYjYlQAKDDu22JlKkaemWGKWH6+LPam/SJooHDrZZDrqei8DXqv4QJPsjLYXQh1juf
	 to4r9mnnMed8F9xsdGpsLgP9rnkRTxY/ZOB9QQMaGVrd56o0g2OBycawJMUpheJoc6Wm+
	 vTkNgSq+nYf4qbaKzAgII+lizQAAnlxw8V3Bw2e3aIyT5E2x+OE9FgXD81CjjnBJsRywj
	 XK6qg7FtN3ESiss2fo8qQw/FEBWDjFC8URDTDbd06cN3+VApVDCWNdexvyOl1eGQwwVAm
	 ZuWYG7m4FuVTyFMR4DKiIrH4xBHK21sDdwXJdgy1/zZvik0qot6utOZiyvR8AEOOWRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Rb+eVvRf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.48
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012048.outbound.protection.outlook.com [52.101.53.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACB0606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 14:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BACB0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Rb+eVvRf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dp56KunVfQGzO7Jrp7O3FXu3hX+xtEgZijyJnpBAHD+tLfuEX9YlupLJ/OLJxJUEm0V7VTltBCOfyLJFmb4+qAm1ZfyBJ/jxTa/knlgi0M+TzN1HSMvIajSmZHaYEqNbLbeYLknEgE0Rto8uAbAkiImg5/0lZ4k+OlW7LF0bWFNMm8wYWeGdAZic/5ssPqjJlwfd6CBl7cOvNGCx5VIoo/H1dOQy+xgSiwKKOr+eKJzujljvS1IaBLKSy3fAafi3y+PJkieAHrUPQ99axUXds1S/Emyw5600LetUYkwXUEH4+xnaHlLXwZRipFHDUm/TopcaXJcWjhEq/Suyk9FaLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z365omg7LsCD1ZM0T88W48DGlq9ypq52jDX/VJk04JQ=;
 b=YFB9IDYdCH42opktF3ZN2OtSss+zn3SVavlr+pvfh4kNFnzKlaYnUyULr1zXSwIRc+/4WeVT/3tM2TUoJsrvt1rWksUDv0VncCxp2doqM2Vo/kIhst5gZR9fk0fnRlWGKGOpkznkUx2wOcXQpxTm0uXOdxMKvQs4WxJlBev7M2hrxjaA+PMCaB2LRmsvjocGr4ovCZz4U3bUocWkBSC2axDJWl6svQi6HmqPIqYom+mKilxLpYCzMJX3oMoT5sXHBm24O9b8LrVDfp2aXxjImzL9VVixdq1Yl2askJU7gSLJybDhYwzmbhfPksQTBhcvc+gJ4NL774GAzXh5ZreOvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z365omg7LsCD1ZM0T88W48DGlq9ypq52jDX/VJk04JQ=;
 b=Rb+eVvRfvGYOxVJjqXdD9si8qsXWdHgzbhankvtTOq6YrJokpfoz5wfNcY5AAjx/5uaYX7O9JUk16xFCfqU3pAu4sPMiQUa5shkxkCvkzbWhPykDIjHpbrDZcRYEB7TqiFpZ+dFbgtBwcgDN2BXhu3kXFoXjkiBv3D6xDKB/l+MMsZqWk6t0F3uK7AH+f2/10iECpka3upIvziBjuf1ajK1nOTxeJHhU5B33fKmiwvVPaXsVvrhq1fTrVoG4F4cDplKnq19L/5atL3armJnXNgtVgGK2/FICV5aeV4i7Nwb/n/RYdipwCtZL+OnC22HOm+L3ipaj+/S7J09LdctuEg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by LV8PR12MB9714.namprd12.prod.outlook.com (2603:10b6:408:2a0::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 14:50:31 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 14:50:30 +0000
Date: Wed, 30 Dec 2026 16:50:23 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: weidongw@illinois.edu
Cc: Petr Machata <petrm@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Jiri Pirko <jiri@resnulli.us>, netdev@vger.kernel.org
Subject: Re: [PATCH net] mlxsw: pci: Fix DMA page leak on MAP_FA failure in
 fw_area_init()
Message-ID: <20261230145023.GA1486092@shredder>
References: <20261229-kbug-l1294-v1-1-44d9eaa54d50@illinois.edu>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229-kbug-l1294-v1-1-44d9eaa54d50@illinois.edu>
X-ClientProxiedBy: TL0P290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::13) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|LV8PR12MB9714:EE_
X-MS-Office365-Filtering-Correlation-Id: 05a8f838-2cd5-4169-cca2-08df66844012
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|22082099003|18002099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	eWbfDTwclyqrW+l/wBdbgtp+GAMxSGTkNe0Nd2y5Etrip+ZiSA8YbhN4mN2FqjQO/oFtHXBic7lloXqnoXslPN51jJFFPvCL7RteDD0lFkQNqh678EqPsmZ8o4RJ2dSyMkQFiX7PIOUAnwbmtnK4HCQ7TRwGZsgyUi8We9t6MJRlS06Ry2+JeVXJSmw8/DR1OSTlBDvapAqtfdxM2AL2tXfkg6y1Ul+cPg98NPLOSdFiYviVsMRQCPACR8nhJ/CKCkIC8cOR7YQUSTBSyUB3/r/X0MW0uwWj0heA8cBMEfWpw/Gyfq+Q+wNTtr0Y4buqOpCoXaERYD+uV9I3iefh6JtP8Z0tWP3Puy49Wh5+SjW8f/d6EeA3zn9FEZDyU+I0rkV9QfXusqGz1j/vmqUQn0IS0Mt345HVT3cCd+vwA+m4gwqR1bXNOQLUujpWmXpbgZgC/ZBHstxcsskANVChVyfw2uAWLM1QWfKMfPG64gpQTR7RWsG38duw/GEHvqe3jB+iwJrXa6OP2rBDE5YqXGK37mKpkon+jihm/sn4CgjaBRIE4sDK10wdTC+TRCJH7f/S9NY64iz5acWB5z0rXgJKorWb9TiyrU+7C6XAgfZC30uJ2RKnjmWAZ+aUGvDekajPz/q54wlCElOwvyVYzIb8rMamOUNqG78zapyWPjo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0QYnDhDrKVoS8ak3li5oO6FwCF+VWo+0EohLh3Deicq+VmDn5cGlCddq4zfA?=
 =?us-ascii?Q?A7XlyQw2gvm5uX0/ajDvyXLMKBjLicsjaVvd8qkjmsjoR9npUYXKuTQPdlE3?=
 =?us-ascii?Q?4LCYilCXewoAchACIhVMgbFgwJWW0Lm2YZzLc1caPSWy0diPaz5xAt8clVys?=
 =?us-ascii?Q?AvLtI0HBFmUKBATDlmQ/sZHhcGHHVoMcsGXrohmheKFALKYHwyqthj13Z+gK?=
 =?us-ascii?Q?Hr/w6sdsCPXHd/R19jMKmFKnP1FZaY66t8YtnJwWOJEKDQ/Wu59k5QdGeYOH?=
 =?us-ascii?Q?a8vXjHIgqwem7T2xAkE+hLBNfvJGZqbwj16PZYaAU9vrNJgxeFwWUup34mEn?=
 =?us-ascii?Q?VkIN/cYctSY51UezwDNApFmz8vlzLHTMuSkfDLgXr+7ApFrcuS+pGDoIbRes?=
 =?us-ascii?Q?zAKO4W4XspKtbYc+Ffd7d/Uvh6NEkM0OZOhg2JnVNIGa0Wn3UUKTU4e+ZpsN?=
 =?us-ascii?Q?O56lFQH1AP2woQfxvNCLAoS97+GLQFVbwxAlcxQZVgilnyDKfGfOyvOjjnaJ?=
 =?us-ascii?Q?FOrF+aQDC7ATeTHUMSAX3hFYIhGMU2dfLF1r8R7pnfIjfvqwCP/3r5lvF3kW?=
 =?us-ascii?Q?cA2LBXmOeQiM05rULrasOoFUgqfoOdTc7K+i+I7nZp1In/fVJx3VhrMiPyy5?=
 =?us-ascii?Q?cRv4U2wyZ52x8hRTQpZRrIzTYcyx4PfYN3r6l4v1SRTOVjj6y9n0kU/0Z1xL?=
 =?us-ascii?Q?hM/MQhZ2Wpm6ODDU45Mj06dLL+h5xB/M+3LHyHyhvsVz1gRMTHvnuNCwf9MG?=
 =?us-ascii?Q?tvVfaDe9QTpkHereLhwLrBpJhKmMxyLjarYWqLemGB0UeHqtbrJUJXFVl6GT?=
 =?us-ascii?Q?X+rX4/A+BIe+ZQ/77w7wZkWlyADEhJ2wo3HaiZTtGlrNYfi14P2Jydte9whz?=
 =?us-ascii?Q?W/oitR4UVGtyozu2S7q4zHPn6Gi7ZapLyGkDao8xS85YnlWXPKjldPNUa+1j?=
 =?us-ascii?Q?i2YxlOzLroLHp4Z+xR45kdEFiOwRn2nujx7FSTL/q11/Ga8m6B2OyFe1zvTj?=
 =?us-ascii?Q?HaBht0qyC+5LR7NBGESINBix6/1OrtUy9Q2UULHOua+2H1Vfo/YTwDKNUc5w?=
 =?us-ascii?Q?km8rEE2KOGtNUFOLQP14e85zNuIkskacrjWNv01ueLOaE7KNdCoeZZtPC/Du?=
 =?us-ascii?Q?Vy2lZD1UzNbgNQJh4ikUeTG+4PHsZ+Mojr2EM25nlcH9pvdwhZC0NlktnqHl?=
 =?us-ascii?Q?Y4w49R8FQq/Wwb9XxI+nvhYGrxIKwZ5WUTC/ceaeN8TnJiVpKPTJVjHTqQCB?=
 =?us-ascii?Q?7+kPrImgeD63PQYwtXmODppqwMBRiQlRcqxqFD3uL6AfEAnJlN1Xf50HqBXt?=
 =?us-ascii?Q?pAKJZbR0e71Vp1p0RIvTB+SdQvVfL0UaHJ4Hs7xUayQhkGcoek2hb8jbP8aA?=
 =?us-ascii?Q?KwtIZddwgMk5KTcfJKspzHSkAuod7lMMX3R8kj/qiJpa6uYvBOYKKC8gHNrw?=
 =?us-ascii?Q?9fkuWemsAYiwg1yIHPG5Puu0kSPuJ85PqLptKmVJpAVsb5fZ2+EAbif2XhrY?=
 =?us-ascii?Q?E5q1K1gL++FEab0+0pqenOggYqquoVyCE+DHZFyVJ+bIkHbTlqk47bH8E6If?=
 =?us-ascii?Q?Zgsx8qvbtfOjHptLnotV/stAS9ticHUMNCM/74wbPWJ9TtclDMFQqjoKGjwy?=
 =?us-ascii?Q?EgKdrAj9Bg5ssfhKL+AnlVkeTu4GHLLWGWFRrV1d+oc7ru6DGQT9Q3PCf/uV?=
 =?us-ascii?Q?T8nL6W6fC6IgC88QBwKEo0Gqv3fqVaUmg1GllX4SXzSxGhfs?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05a8f838-2cd5-4169-cca2-08df66844012
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 14:50:30.7790
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hF6lbGn5oh3fQwVkJ0D0ht8p6jhL5S4Q1S/9hCFd3Z3kMexy7hcNfSzEj9iDMw6uQvp3A0dQ1wuG1/TJgpn1gA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9714

On Tue, Dec 29, 2026 at 12:58:25PM -0600, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> If mlxsw_cmd_map_fa() fails inside the loop of mlxsw_pci_fw_area_init(),
> the error path frees pages 0 to i - 1, but page i is already allocated
> and is leaked. Increment i before the jump so that it is freed too.

Another problem in this error path is that we don't call UNMAP_FA before
freeing the pages, so they might still be used by the device. Please
fold the following diff into v2 and adjust the subject and commit
message accordingly. Note that it's safe to call UNMAP_FA even if we
didn't call MAP_FA (tested).

pw-bot: cr

diff --git a/drivers/net/ethernet/mellanox/mlxsw/pci.c b/drivers/net/ethernet/mellanox/mlxsw/pci.c
index 38ca1f81c811..e877945af8ee 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/pci.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/pci.c
@@ -1749,6 +1749,7 @@ static int mlxsw_pci_fw_area_init(struct mlxsw_pci *mlxsw_pci, char *mbox,
 
 err_cmd_map_fa:
 err_alloc:
+	mlxsw_cmd_unmap_fa(mlxsw_pci->core);
 	for (i--; i >= 0; i--) {
 		mem_item = &mlxsw_pci->fw_area.items[i];

