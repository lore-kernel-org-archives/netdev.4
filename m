Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797797874;
	b=wmIwr8Jpvxr+P+PF/h1Gn33W+IhcTJWDPXDVZx3GDQheJGb3sfW3mi5yruFo2sgF6Lcq
	 HICuB4L9772VabZjlzkZSGlMOZSrSDJ0c4JxAo107W24EszTTgePzxAffwTmnvvOcWIfX
	 uCBJYTSed/53Sua/dh5dyMclfbsgzKPeOeH/URSExWWmOT5lP92Ssokup8+aVZNx8QiIp
	 l29TV4R7otVKOMUGqqy5r7+xf7nWUJwerEJ4PeLw0iaBNcsfe4emYyRjzsqOgKAC8v+dz
	 /65lQERZClrwJj3u9qoB3TCcVGYMvtF3seeRZZyAXQnjuMacy0PNxcbMjVP//8/LEmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797874;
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
	bh=m2/eeAdcy6px2CwZCSktZi2sQwoaleqr46V5HZJyhHQ=;
	b=GWKjEvG9Fr/hUodODJwn97SMPzoGN4cnLKvZX7R18xEtPsuMUnoFHTLipths2aMAfE4x
	 cIUzougT1inKJ9BoMLXG3PeuaD8vbUuJ4SxBZIeP+nczv7P1b1h7lijZ7EvKRcUqURQoF
	 +E+N9RuOxUBeEtMrCgdEPtsVhP2yTfDGHDPvxHAtDRATMZyUSZJ+wmevezUFV2r+kk+m+
	 6trzvifSzRYwPMokwbjDGy/lHUkywuKFoX6RL8n5e6uWyI0P+0FUZAMu6wg7iYEpWkNDJ
	 ug+RlGcwzGM7ZvAkoW0YS8EOnKHhLzuCQyyfKTYuqIXDkxkGT0bsdsQzQZToOl74eAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RAnI8wuM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.54
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011054.outbound.protection.outlook.com [52.101.57.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C41F606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 20:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C41F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RAnI8wuM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tpym8Us1k9fHRMYNGq6FvDdjZCea9MpBa5qdML8HPZKVGvvchEUKxBpRwxIpvywt9ftHPwB+lNmNtTihiMCgdZptmcxOI/tP6J1FBJXFRGezD0E6o/D3hevPf64NrzKajKown8m7VjHBqesfOVnlmq9sPSsiLatq5R1q5C+U3zy5+HfkKqeRrFpTzRav+f6P1KM89YgRtIHNWh7tSWGSS2tqxcWrtZ5UVTjqnrH7+6mJUl/g+fV4k3KUmt1fJgWs82StboOw/0oghRHAD+IF6K51vdCOwbv/wozWHyI/mw2VSdoIKsmb1MjaAQuCrgn6NlENYaqLU+8pPdhUixnmyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m2/eeAdcy6px2CwZCSktZi2sQwoaleqr46V5HZJyhHQ=;
 b=NvY0w4EWwM3WrCNzPLz5DsDqioh35x3IV/T4NJtUqIagQfODpPlWMj14oH73Kz5K8YSzyKZ9RIj0iq0G/b+9d1/zkOttZYYQfvYBwRWZEANuyTxnwSRBdfO+J0mmjBl0e4R6VC3MGNyzDMKdefM80t/XuVCULQtQ71Zz/htwlxedmZyMP1SNY3SJXVMwqlvP3fPpDlkT/l6KpzLniuBnSlCaEhLk76cE7IDeRfsyBofoc9YEBivQLkxHKhYHZUmCUvI4D+940b5PiJAKiI9c3KiXNL0O8xEbFYmXqSabPebVYBGcpN9a7eKhrIN90+O2fOHdQaa+MLBuJ35TdYWjww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m2/eeAdcy6px2CwZCSktZi2sQwoaleqr46V5HZJyhHQ=;
 b=RAnI8wuM2NInmx2dfDVB8/t/ge+gCuQ3j8X0RCqnyJNXzl4X1Kp4D3rqnc17rHBUyPqT4GFDQehqTWb/vt4DgRDv0UdZ/GE5yzpbUEOPLk1cOgFdyVVpM6qGT7Ro5lEQFOG8ziwhwrZ0DOWQyCp+4GCyysigueGqKQqubRY1uDqSr2m4iSqUAHi8sfrqfP4tlcNfGwynSN+pXUEu/JukvCasC5JbA1yf71E8r/iwExHH5ymPsP/UjS4jNd0T7UxyZR0AwFxhpCLrg8+0dp5SMg9G0FrbxHEZaz1FQcDwyEWsS5bMxdmnk3mgOrDi5oXH138mMQPGN7avXvAaC3LvEA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CHBPR12MB697279.namprd12.prod.outlook.com (2603:10b6:610:36b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Sun, 20 Dec
 2026 20:17:48 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0731.009; Sun, 20 Dec 2026
 20:17:48 +0000
Date: Sun, 20 Dec 2026 22:17:39 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Petr Machata <petrm@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Vadim Pasternak <vadimp@nvidia.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net] mlxsw: core_env: Fix recursive locking when a line
 card becomes active
Message-ID: <20261220201739.GA650918@shredder>
References: <20261218164825.3544605-1-sashal@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218164825.3544605-1-sashal@kernel.org>
X-ClientProxiedBy: TL2P290CA0019.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::14) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CHBPR12MB697279:EE_
X-MS-Office365-Filtering-Correlation-Id: 55ae1a03-591b-411b-4403-08df5ed650e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|261021121427099003|261009223027099003|10067099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|261026121527099003|261102123227099003|11063799006|56012099006|6133799003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	+27LdTyMcGvfcmPbVkQduy/J7ANN+vvu4zKTLSfWvJ8IlwtmHb6E/7sf2D86Kkj4zjNLtxTZZOLPn0lPqrndVEBU1NIugWiKOOG2YmEg13PpILL87vc/02xjTc/7qkU9tqFYLHdvytj/q9llMaC+5WblgcjUfI9cOJHrpeSTiS5t/IyNJBtFfiERfvApZaCmIDgEHlS6JjMRRW+0+GGtshm1/WfbidGjLH4dh9X5cAwfdEn6wduLYvWodU+uFLPwCXHyIZq52NpGmtJkr+/+XH6moc8ps3NNG5o4TWdn6eKq6ETjo4kmNMNjKy9YyXTlX4x3FWzu/pYdClqpdHQuXibfPB/A9PB4We1fMJpgiLLaIc1XenqEQOpFMxfy7iIU+wXBPRPVd9PkPQF5EaHtA67alI9mPqk/z9MtJc19zxtFpJpinYwqW4p5k0bj1tMu7kq8MljRfSFY+QCxIoZMBr+HGM0xUg0zOU0pzzkOX6jgBL0ZjxWIMFnA8uVgibpDuFY3EdCmhP7OTR+eR4BQRlrDtG4OjgDic984iYxnPM5XETx2EpIP/G85M8BDDgjmGOUHE+AcAc04T3pt+L92jOTdvI9dNxPto8xgHvIO9lz+0y6eT2lpgSsWBepMaSQk8X4tXtI0/OG9OnKGM6OPed4/yvpJgg5VnF3UC8atMJw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261021121427099003)(261009223027099003)(10067099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261102123227099003)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?iGWfBUJZI993LQ1N2lIh1tsQ/mGTqeVDRc799O3QJvWVsmobckLPmNmdnGzE?=
 =?us-ascii?Q?kLoHofCoVc/8nL3tII5+QfkNXOCaQd8M/lZ5DL3bcrk4kchNPA849kH66Yv+?=
 =?us-ascii?Q?2vCXtzXQo00yr+xa4xyHdpze2+JA6vOakPCmGHSmVAVhCRfUNB6HraLiSqn1?=
 =?us-ascii?Q?ILj7Xxo+iplLdY8swDUCZFmD1RJbDEycpSQZDGn2tCrLp8jQUdnnWaeoWJAi?=
 =?us-ascii?Q?35tFHe28lKbV/Nyn1M/U1XQRT1gBCa7TX05v/IA1EIezaJFpVjJIEqzBDeXB?=
 =?us-ascii?Q?1tcgOFa/xyORcq8tMExR35xbclxxoBIixbtN9eb9atZ2cNlSU4Aq0pqMUgmj?=
 =?us-ascii?Q?fjBJcbahNfyC0Km7z1MGMZrB3IEqZ6zwfbVOfpPFiC92dHAP/tGy/PRGNYL9?=
 =?us-ascii?Q?0L6Etp8X/5TbJAUa9ecGEjw69ShVqycNyAbpLDiSqVhtB94ON1YdfJF0PVcp?=
 =?us-ascii?Q?K8FLrl+8GQrENFDfRJg+nvEqRkF20euae/HblG3KM9Tyac4qpOCVkEUj0haw?=
 =?us-ascii?Q?KvB1wqxLb84hPJnPkctKnKuCI77Fy5mp4GsSEzDYoPNqI6+czA+pkv82j6xj?=
 =?us-ascii?Q?zDoQvj+eC7NbB1fl94yeNbqbtFaL7ULdUSzVwKL2e/xsLpDPweV3W18j0spz?=
 =?us-ascii?Q?LIBxII2wV2C2BwGiNsuQnSsXRYjCKlBYgsC188c0W6txaPfvxi0RHyZc+kHr?=
 =?us-ascii?Q?Ind/c84ItQGW9xcujdl3czonbFt/4EHOrruaBfPAs2iJWyG1xoWX08HpIFp6?=
 =?us-ascii?Q?a0Z7VCtYuVCKJ5l17Pcs1TwbIbgaQ56Osl+/7JBF5Mjx7a3lnXIH9ihZyQul?=
 =?us-ascii?Q?fc9nyCANPzMjMTgHxL9j90NEmXgGN525E4J8cvdUtnGnkm8uHatX2cIzOhol?=
 =?us-ascii?Q?AbyaOJ88OZ8uGjSkiCCcZPq4jvoHZsQqJO2pWey4whGG4ugcKHn7QMqKHASp?=
 =?us-ascii?Q?14vrhzG5yW/KBrhToO9R03S87a9P9KV1ZCBikDA+cpsO3QxwQ2HyE6d2FNU0?=
 =?us-ascii?Q?0NyH0pvfQvxkDnmONHWpJGdI5GofDSke8S/Rst0eH+FNhU+gYKq1ax/nAWcd?=
 =?us-ascii?Q?hNyC+TY+j03yzPfTek1nBffV20QnK+xQZE8ULj0DR0IRBtYBH6UNocJseu+L?=
 =?us-ascii?Q?ZJMmVs6Y6iEgGBEgUfJHWntLtCuzrxNj+Cbnu4P75QS5bp6pNoVy4VbFD3rH?=
 =?us-ascii?Q?xz3IV6VGcahMd8aK0FlFNMh5NS8sBWPdwV/VorUluJejxkjPz92YOUAeanb6?=
 =?us-ascii?Q?dZLc4emvJbyTQluUiy8gn8LtlclhlM9SkzrtTQGF/NWmcizZTAhnmFisb3ay?=
 =?us-ascii?Q?48f2vqdKDbGQJ+Dhj6+k2OwASVBieQVp8yDxvloZZqB8ouihswUexsm1MZDc?=
 =?us-ascii?Q?M/sVfEnaF5orpMEJJlWn1rSRljRuMxFdkJrNjGOLpr1cz5LUaLruubojcZnu?=
 =?us-ascii?Q?ltXzNUL++d7MZEKbgh6NDUS+anklQp19G8+JAYtL3jgoQ9Nv5zPg7XYQfsN9?=
 =?us-ascii?Q?oJJrUaY7la4scSE2E10IbHyY58GfdTAFBIBnFOAgARDN17QdIYqWO4Lrx3f6?=
 =?us-ascii?Q?2H64b5VknZwuYmg12blnF4NOwgX3B5vHL+p2jBN3IUWqc4815aBgPDEDrZvW?=
 =?us-ascii?Q?tNuxbLusS73psiLIKzZNZybPY32ibhv1n77MJwl2nQn6v0+q9c7eyPTRFc51?=
 =?us-ascii?Q?lVw6XY83raZGTEVFn8zWgn27s4Wdx8I8WwrINaIU0cHBRLi7LsYVyVbwJ8BN?=
 =?us-ascii?Q?9H+hoUYDVw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55ae1a03-591b-411b-4403-08df5ed650e1
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 20:17:48.5167
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IcPNM0Wx0ZjFHwazT1uJMZgbPZblul6DYk/7iIHlcB9Qq5ay1hnLAXxtfkrqeYxgxFYI/ray1fK25VOuInqNUw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB697279

On Fri, Dec 18, 2026 at 11:48:25AM -0500, Sasha Levin wrote:
> mlxsw_env_got_active() holds line_cards_lock while it calls
> mlxsw_env_module_event_enable(). If the MTMP register reports a nonzero
> module temperature but a zero max_operational_temperature, the MCIA
> fallback in mlxsw_env_module_temp_thresholds_get() calls
> mlxsw_env_validate_cable_ident(), which takes line_cards_lock again in
> mlxsw_env_validate_module_type(). The line card activation then
> deadlocks on its own mutex.
> 
> Pass down that the lock is held, so this path calls
> __mlxsw_env_validate_module_type(). Other callers still take the lock.
> 
> Found with slockdep, a static lock-order checker. The deadlock was
> reproduced in an x86_64 VM on an unmodified kernel, using a loadable
> test module that stands in for the mlxsw bus and returns those MTMP
> values. It has not been seen on hardware. The fix was tested only with
> that module, not on Spectrum hardware or with selftests.
> 
> Fixes: 06a0fc43bb10 ("mlxsw: core_env: Add interfaces for line card initialization and de-initialization")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>

> ---
> I do not know whether firmware with line card support ever reports a
> zero max_operational_temperature with a nonzero module temperature.
> befc2048088a ("mlxsw: core_env: Read module temperature thresholds
> using MTMP register") treats zero as no MTMP threshold support.

Not that I'm aware. Didn't hit it in practice.
