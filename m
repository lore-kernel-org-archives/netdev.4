Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797326821;
	b=Kqyneye5SLLDi4jYbcx+SIloDNjBfvHG8siZnpbWjFeFjGqtH2Gawmgnb2kBqZlU3Nce
	 kmPlVqxi6VLlxcCuzrMxUOK4SNf2L1PUvhwpM/tvAQ03GX9JDMJJInKsch395trIqoH6h
	 kGj52kgTxkq5hd6rg2kw7w0rQox7C1Nrv6eXrBYQ6jR5PaxCGtnlH+KgIA+3E/sQCOCrQ
	 htJz10rXxILQM7quCV65fkuCZOLmUrC54eTJg+6VpKRMSAd925nyymg4qFqHBL3RugXGZ
	 CbZNIWtE5PshK99bjL0idvEdLfWXstslxXmEogR0eGGM180xuR+K7V8lTC8NXFoOxQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326821;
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
	bh=40p/EdiGiAbCx+HZuqeGAtdMuKHI2UBUO2yEcMCFFxk=;
	b=KhnX4F8sZ6QaV1s/L0i+FQZ34+KICzz0H0EcGw1/d2YLxJQVB3P9xu2QarqHhZO47gg0
	 sih6fkpoaxBFBkSPLtFTfBQ4eFUtvQZv2zF+N7eBQiAp6XX1s9JgkGwf495JGANBrKQSM
	 /sB2mO/3YGJSZi1lRM8igIE9Rxz0Xs2+ML+Xz6mWJOC+oVWVkx+sVJmujcMf7t2E6AwEM
	 MSqwM7bOimSsfWvyYYQJ5Qfhxepf//GO17IP+/gS0ecMn28prgMsyswnoIaga35lx3Puo
	 uBzIxdnxqv/UxTb6HJ3d28pJxHV2fRthnsXDKH38BaPSPc32/G5y40ThoxRomGjyqCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=EWmmKtgo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.69
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011069.outbound.protection.outlook.com [52.101.65.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340B5606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=EWmmKtgo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RBbul8C0lQ7kiL5sRIz1cJzBQe6jj8r9hIwsL1hBhkjOuaH72j2tVzb8Rd81oQ5HELSrVSG28CBt5g4dp+G4SnzmQioYAlTTsat12FyCEWze+xpqQo1saxldfzh7SZ2+j3Kb2RJy3JdJ1TRE580ypn/PvIPe8+fAG84HzNah/ZNlX5geeEHkotXayM0rtuy4dg9Lr8ovNEy8TDcaXDyCbl5X/Cp+GsltqdSs+eE49UksoGdivFXJdeVtOcPzqQ6YouQuROAn8JUNpcq68irBTk0Sg/lNOyQNKzMN0NsDM2appoYSfQg7LPVd9W/oV6OW7HxHydXptLedYrdRc6NHdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=40p/EdiGiAbCx+HZuqeGAtdMuKHI2UBUO2yEcMCFFxk=;
 b=XHs40riUgltWwOHRlOOBJLZycyGRxEpEn8+oBXbdbk/l5oHozRgi5HHQpHRJthBIyiErvxtWjtzW8kVTz1A7b51axwoHtHn4mh9kyg+wwr0T1pMpIw6/I3RJ62v9UTXmUB8hzK5CRNeeZEjJ3H6j8jncTWo4iWWplbCZXOuwinEp6ggFFaSC6FOQ96RZk3mDeWZTSgtMBq8/MYkJNsQnlHOvadR6/6tKjkkjbhhcouIlt4V0afjE1Zy8KPDVLtlrbFO7CbhIKT8yC7F8Izy5S7zSfFXwqUHWKQlFaGUG4YxV20Sv82ZyHZANaSw6U4iS+KQz5VR6QCMrbxSIcGA/Xg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=40p/EdiGiAbCx+HZuqeGAtdMuKHI2UBUO2yEcMCFFxk=;
 b=EWmmKtgoxXo5uHc0JchRY8P0U2+EdVxEA20Lo4l8f4t7FxD25FA6t6H4Ku5CAGPaGxZJdC6OpMe8k2n0ydViX9xaYHgITSntwC/VmS+bzXYORIJkAtAaj1gBETfEoS9/hyfRWRHoTfmkfgF3piimoYUAOpBsy28FTaZkuWiyp+UKciRV7+b8YMEUd5mBdQEM6WYKbSA8m0LKvx6NqG3nTyoeQtBGWQoF1DntopnifIhZWeOawZpwOONFn6r11HrvSwHN3GGCqQaKdp8jnlMT51mRdURlUPbeOhPSEMsMbrk6UANkIH0GlrINNvqNexyLQOblvggJ86zOKvXIj3FSTg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB019273.eurprd04.prod.outlook.com
 (2603:10a6:290:d3::17) by WA4PR04MB974649.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 15 Dec 2026 09:26:58 +0000
Received: from MI9PR04MB019273.eurprd04.prod.outlook.com
 ([fe80::263c:943a:dcb0:29d8]) by MI9PR04MB019273.eurprd04.prod.outlook.com
 ([fe80::263c:943a:dcb0:29d8%5]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 09:26:58 +0000
Date: Tue, 15 Dec 2026 11:26:54 +0200
From: Ioana Ciornei <ioana.ciornei@nxp.com>
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, davem@davemloft.net, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, chleroy@kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH net 0/3] dpaa2: assorted fixes
Message-ID: <kiyjrt432rxrnhai646e6z7lhwegcqnarxauy5qsasdp47jzu4@2ixtsfy4buod>
References: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
 <179726749754.3294.5401986536800406742@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179726749754.3294.5401986536800406742@kernel.org>
X-ClientProxiedBy: AM9P192CA0015.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:20b:21d::20) To MI9PR04MB019273.eurprd04.prod.outlook.com
 (2603:10a6:290:d3::17)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI9PR04MB019273:EE_|WA4PR04MB974649:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0fce9e74-8105-4498-9726-fce9b96fd535
request-id: 178a5c1f-8dab-4332-4dbd-08df5a8d9105
X-MS-Office365-Filtering-Correlation-Id: 178a5c1f-8dab-4332-4dbd-08df5a8d9105
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|366016|23010399003|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|6133799003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	ui64nXTZNfmXstu54dTMbT2oogltdHJERInG8CmfNoABluXp5s3xBX2o+DzML34bHybXf98Q49aWBZ1dnjgE9pmWznfEU+Ax0qZU77q9rdS5ivp9wrG8Ac46U4RLVqpmx3/rrrInVaNpBE3Rz4YKa0lhj9TDBK+6ohiP6tMG2Soe9CtUlBhAskJazTBiThYqZ6Vn9UXnbxPgdlIZ5jFLgPYuUt7FBOdoU4AzItOHUgcdYACjadpA6EUEo33NQXu2TfyjWV9ysqCdcvH8zH/ZZ1/350ZQP6uN15+eZBFgGwnQHsGQ0fuQLi9l+sk5mHwbelbcm3bVs/BRCe8zZV9oGFqTS2QejBxwMdMhEsgnxtJFgZ9RwrP+850JJHmfB87UrhHx2iBDlVq9R5LVwa4l9/pUFWDbwmqKByCq6MIgxhxwnv4MYBJnLQ/Ik/Y5uOL6BgOT1B3acI9DzFBTTBrLy3yFXb6z66R9Ct9QeWv6VSeSiDnnCTAcsArcf2z9LyjPwzdlG8diKwDPwpQLuquJhP4E1R1BuCJTYd53LWDXMYVboPBZtBPnDfgDb81ecl9FA2KDWFiEch5emEQ9GFCF+lBwple4p7vN1BteWAWopR5CIkVrqfMpmeLfzArYGfnsJgLPQBO3WaULE/zQ6DQnw0QBmFpzg7CEAL4L1F1KQIc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1NiY62t+hiGJMkpNZPAnyHKXY5LvhcVjzDc9X3Hi6RdCH6wFBMgWKlXiZVpM?=
 =?us-ascii?Q?YJnRZOlnycVkgToBHOqzU/wRFQ7d7B00w4RZI1rm9XOinTb0NfbuK3vuYhZ8?=
 =?us-ascii?Q?qI4L+jdx2iyn3b0/BJEJNCOJhdy0nVT+jM1Amw/Jm2zxo3a9VGRM3s7sCePk?=
 =?us-ascii?Q?20hFwHAqDLUtP4GjzR+6d7Hh9A3yo3BgAxvSgZJHTwZRmBE3BmcZoQcSvwKz?=
 =?us-ascii?Q?hHbrjJ/5uCco1WaRYgG2z+ZWCg3oDxTZQdjZVRNEyPjp/7jpC0JvOKMz8yaY?=
 =?us-ascii?Q?OaxekIvVBdel5yWcHKdkM+9iuS2eNZR7WUPo4MZq+HqB3xx+aXtCEcYaXEp4?=
 =?us-ascii?Q?FbFl+PIf6KNTTM6Q9BdmjgcrRtrCz7uhqpEIDe9Sg2RS9+OiyVtmavS9Q+Gl?=
 =?us-ascii?Q?DicUSCaKe5W1CHT/6+EdXb5O2xP3ihyKP8lKjx2TdAYMTZ6nBCuT9aZcFis0?=
 =?us-ascii?Q?A5sSPSgCJx8G53ilJDH/tEyiKqtJjhKAzAyfrDlgBZxvJWX4uOGQnzRS3yvT?=
 =?us-ascii?Q?t7H8w8sy+S5Shkcp+oWU6Gmd6+f8Q+0fbWUVGljlTDYzTs6WYtrP9pB6s8HH?=
 =?us-ascii?Q?nSmrLt1BkvOXndu68HT/HYEMg+atsYaOo/HqlS69nTk3rRfhKYoQHwsBOpdM?=
 =?us-ascii?Q?uxLARsUz/ePrupc0ZcEA0j0j4kJjmRV9chyAXmoPFBVeiCHnF8yv4uJjDe8Z?=
 =?us-ascii?Q?4HYnn1OAmmiuQCmy9SRkuUdpGq/KMmUAh//2wF73WXssj8Jb+6VahfMIXNB0?=
 =?us-ascii?Q?fvmluh1uIsBLXcO0Oeb71ti4yZs0jlU8obq4DI5Kx0SQ4CCBGIdcPJq5qP1g?=
 =?us-ascii?Q?G+aCX0WaldhEPr7he8Oc4hn11QHsoICw0RKUNOR55PeJEG1uk7I+9n0htDwu?=
 =?us-ascii?Q?Pox6xFdTYjqCWzGKpRty3tsWBvGUd7cQDsu15Ij9kHljV0ubzUPI+ccqJTZZ?=
 =?us-ascii?Q?RTvEDof580RAQTqKSC6LYgiBtPrO8k4z1FKhBcibIgbfBSQKCR+jRBGejF7M?=
 =?us-ascii?Q?71tMAOUPXV/SW89vanRW1rSolKwtiHV61VD+gmBh8x2XGzSgyunJO/Qp6uhO?=
 =?us-ascii?Q?gOVKj85WSz0em9eQY7pHVw8Z3c5Zd6MVH36gMJVTmEv7NHKu2zKHOSqThUez?=
 =?us-ascii?Q?Qa5LW0qkxN7BW+0E8erUYm9pz0SimzY6fT/id9YCnqwClT6zQnr36hVx2HGS?=
 =?us-ascii?Q?06HyyHBOPQfUnqwSyv7rlpGiO2jVZzgGrzH/FLjR6R2ZZHQj2IJ29H/Pzyn4?=
 =?us-ascii?Q?1iXc5zAQZVHTSSxPQmByZnttAZeqfVFuWp9Hik8tDBU/TRCPr8PKUtS/9E1J?=
 =?us-ascii?Q?7OrWb2/pxURytUdAMdCUaL4BU0G81cy316AmjFIknDOyIFkpO0llCV9MUDKa?=
 =?us-ascii?Q?K2ZkWDuQOVp9Tx/Z/j/st7mG7fv+KFm5fdkeLItY2pYt0sof8Brv9SknbUJb?=
 =?us-ascii?Q?gibUlrQ0M/9WOKEXbVSo5vzvTG36E80dQD4SwqJ6DUd4iWAKaMcu9U888fky?=
 =?us-ascii?Q?xZRENammmGk/Yh47w30EviLZY0cYu+dPdKLriiBNLbPMBHewTK1XmPburCMB?=
 =?us-ascii?Q?iNZ7anJ/D/+DoKpdNMycYur+nP9oJykNGAZ1pnGzmM0NuVw0sEINMWtbc4dU?=
 =?us-ascii?Q?rZ2Uw11xTDuuOORuR1vcYj/f2pIoV4ot8r9lJU01wtXxVEU3ihDHC8cjsl0z?=
 =?us-ascii?Q?7yVM/2Xrob7XX5ixbRRXcfNV8XDwnkKov0iRVuvsDLb5q7HEGSoifH+2kWkj?=
 =?us-ascii?Q?LBRIxEH2Hg=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 178a5c1f-8dab-4332-4dbd-08df5a8d9105
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB019273.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:26:58.1256
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SflDMHHfR2RX02jTIoxcAv9oCKxFI+qNMjhC9eKXGNWdylSAY1sfXLUWTlm7celx12ZifaenlQqEAHbwqq5oWQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR04MB974649

On Mon, Dec 14, 2026 at 04:58:17PM +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

These issues are were not discovered through code inspection nor LLM /
static analysis tools. All three were hit at runtime on DPAA2-based
hardware while developing products on these SoCs / driver developement,
and none is theoretical.

For example, the problem fixed by patch 3/3 was discovered on LX2160A
where reading a flash device connected to FlexSPI stalled the QBMAN
portal accesses. In rare cases, this can lead to a traffic halt since
the CDAN (channel data availability notification) does not get re-armed.

> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

Yes, the issues can be actually triggered and are not only theoretical.
Also, I think I mentioned in each patch's commit message the way it can
be triggered and why it's needed.

Ioana
