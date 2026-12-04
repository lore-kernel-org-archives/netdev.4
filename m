Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796344372;
	b=AqHSpUiit1zprWZYeB9yXrtx4GlsbcE4k1ZOQUTIYXme7NZSzne5tpt1jx72ZTLCXXXi
	 HZEtsBnbslA0tZoyviQC31izuY6c0eo+MXaKZqhtJR8SgG56twsh7VzsJnMH1H7rdbS5O
	 3x/vvzFMFUybhH+josB53PLTU/Rs3bzc5OAMhLSX6oINrrA+2X+E24RvwaLyovWRXRrgn
	 GnTj9uzCVYzl9J+Ky6pQJg5ccirALDOZtkNKi1XiVvxwcr98jD2KwrvdLMbDRo0sPhnv5
	 UhLG+BOKxcjJz8/0pzZMIKDUC3P2fQJ2IX9AIxfeJYXMcVx3py88Y7SAmvy7L4FS9qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344372;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=QkD22QY+Q49MQ3+xGp2QfI63xzxfCgjUsLXR4HBMFVA=;
	b=yvwTkLpDq2XdsPNyxRvMofa8WvFaiL2vWCCOYCsbNnZvxpAmwmvN5wTzYR2xDt7GSDMz
	 mk5lRB8mYGdrqKg8R2sKpwHLBI0ZIzbkkbafA5Lzipy/r7OnPG+nryg9/avL0cbYVT1oB
	 a8c7VleZqVkhbBfjUsvj0pqyuWATVU3Hgev+qlm/cUOKpd7naCCKKzq3pS25/fgYAjSe1
	 7dsu+8JOD7jC9ZCYkpxnEEpylqHcSCzrPfaVAoptpYvFjbhS/V60cWSCGrY4fgL0j+omK
	 RRa1OsWuxalgiUASJrBM5A6zSBhznaDpfVqhwM+gswBHYNrbgXBhAPUbtMmQndMzl9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=XiEvdHvo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.58
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011058.outbound.protection.outlook.com [52.101.70.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2927606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 00:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2927606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=XiEvdHvo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jMg4cHd7Jy2fI+RYxmdTn/r1lnydvX5xzLIUgtQDUnlK0V/FtMPJhSyZa9LOLDWgCWYZ5Ws31TxssuLXya5FN7Y4Eaq0Dx6lugBjntjJiO2l/VGrFpelDr4jgPPFsyh4jY79x/GVd4k4yM8PrU9ZNtNyI6l7zQLg+r25MiKfEPlaFoTP5eYpELFNA8cZbZI68wAXsCuEEPYvQuwEj39uGzd8ThAVZt2X9wvbkjQGPGFTIlUILp7ZdC+etKM0Jn+CrogWq7LXw3OMDV03or0weFXBCz6kPjbK/TzkVoYkav0WczmOgC6ZeeqQDIoU83oVCJc0qGyJw0vjjw6n+dkGMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QkD22QY+Q49MQ3+xGp2QfI63xzxfCgjUsLXR4HBMFVA=;
 b=FhE+SZalIltShFx1svGFItUgDokGVc/bRVo8dDynHZ3L3xvpedkqjTkEcQAmEoBQQbeunG42j/Y/kHUFII7FU1Nso+Z1FrwxAa6HvKXiMPj7QZQTcevQLr903kxiHU5XUedVemznOLLNdCadPSLREet6GTJX7LOQrR7qjusDdXGKmb2xTq0J+4Obe444je2B2XfB8h1/yIISwCkuN0l6g9j05Jnl0i51CmFn9FveouxJ1+LiUOtTN6E358VBMeahNJVjvg9RpbCgMYPb5yYSzmtpMvHuC+fCMUT/p0BOWOoaQftTJxx1a5st5+c7Wpi6u5v/wMUc+aB1NADq8k25zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QkD22QY+Q49MQ3+xGp2QfI63xzxfCgjUsLXR4HBMFVA=;
 b=XiEvdHvonCCuugpNQvQnyLkpqvET67CNhgf++y1lkAhagXS6mm4vOOtxDmhmymHS1ywMieK+dV4bn3ZPgSFbbP7HkmN+Jh7sQzjEq6Fy/jMOcATmgDZ9Hsw6Y8rNQAHHZH3vgXCJrTLNMl9/o3qq/ja2gPDgmwZsQwzCS2Zl2NmfDa74XppKFf9fqkoJGuV3O+ISNHkADqje/hd/rFULcqkXKFBVDKY8hmslTsVyySpTGbNwX1ObQ1DhFUajhEcQNBbnNCM/wq8nW6P0whqCY10dcp0/zHQ5fCHUmE7OYaj1zcScKspJdCl5/i3bNpqVdAQOSVlKEnpSOBIih0ym6w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by DB8P189MB0635.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:122::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 00:32:47 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 00:32:47 +0000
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
Subject: [PATCH net v2 0/2] tipc: reject invalid use cases in connection-oriented client/server communication
Date: Fri,  4 Dec 2026 07:29:53 +0700
Message-ID: <20261204003240.63452-1-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0059.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::19) To AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:17e::23)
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
X-MS-TrafficTypeDiagnostic: AM7P189MB1137:EE_|DB8P189MB0635:EE_
X-MS-Office365-Filtering-Correlation-Id: 4eb8a54d-01ea-457c-6352-08df519e1ebe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|23010399003|376014|1800799024|11063799006|261009223027099003|10067099003|56012099006|261102123227099003|261021121427099003|261022075727099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	DGyHWwvruerNa5Tlsj8/wVYk4q0JlkwA1O64z0ikzxL0mrEzmrswYRf12J7qKNuNADEtKQTB0bVZl4wZKwqXYC5iCE8aFxtfUPStdr9MgdaIkiOeIih5dQn+zxiQOm5QgsJudMRIdRtnPVeK02hOgerua9y13qO25ij7W3E16oCfCBaascqbT9IgRCtM3CWD1vx7xQWtnpZ/Hn7ax6sX2IMrpu+Aw9KND8ePGYASu1ls7y+Ko6lfgngadg0CFToAnt9Pp/zTWc4sFuaxa5v6VrrkS+OjZaSwKWcl/zBiRs/6qFGK5KImzp+zlXzIbheonzNTcQ0UHM0D1ssIDvVFhL8ZXlAScXseWXl/vcfe00tGavUGZNInHZDGjxdESJ3VfDgT+UdLspCyIRwL/qHUU18ggN3LXxeVcTqvbdthBCx9s09lriwgCt+ByIWWfEWIRCIoNAc7cmZOfusw6ZspwjmMvfHF8/Qn+jmwADCayi4zJyDXBF7hvivbwmk4YsiclpKN/9ei1yRDvU13ynZ246IM4LAiBUxah5LgSicZW/oZSL7h4OUNHHpn4VJNfzQis5WVktzsX1LLVzwtTI5i8vqEfmsXXiwtmWqKLtRNikG5E8so1/4GoqvE4lFhpHrE
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM7P189MB1137.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(376014)(1800799024)(11063799006)(261009223027099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?TjypbENnw+OEPCmzLgiYPv/sXjaECP2I3+uG3hCRKzkUJEYCqtJcKoAW7CTY?=
 =?us-ascii?Q?4VJ9KHcMiCVzqTvWCh+lAR4OK449Z4tRTlQTHVy4AFjlxwWe2gMpUT+JV/n7?=
 =?us-ascii?Q?6fAt6/OdS6/cKdHS4ygHjkWQxLiVPU9SjjPT2tJ7WwGTLhBcosXMUXlHSdQ2?=
 =?us-ascii?Q?ykOjfyFCxjX/qzKyZYwwFZb+Xf2qxwgY33s7NxyyravV96ti37dylLhQUOwl?=
 =?us-ascii?Q?GTh/J5nllZ/dMqpcfk0yl683GL/6A6IdCG/8j0kTTLOQb7254Gp0aeB2rq3d?=
 =?us-ascii?Q?ok2fEC/QXB+0x65R2dSzeeRCeR1D8eW5nv1AdUFIiEfJMkEDmmIyHHzOrFSs?=
 =?us-ascii?Q?k+feZ8Eadp/D3Ck0l77k0qMoPHmQqsArQD7fV7cgHaMFuRwGqXgKfPJTC0tC?=
 =?us-ascii?Q?RKrAYqwbCy6H5+17NAJPkdAzkDseKVLG3xwbrdQa8q9e9P/XoP8NgcjAOtWO?=
 =?us-ascii?Q?ZDfGjKC92wM3WxXfA8BeHKNSCFxNEVU7+TcEgtCs1esD0zchwzdZNOWZco3T?=
 =?us-ascii?Q?8izMi1JSs8hzfkXUSTqjaHCDocpox2t9wAT/AUuhc7J7hTHFCkxVYYGcyUYi?=
 =?us-ascii?Q?4ywlHDMI8fMdleTHD46KhTCeGM+W/tJBmTMTILCozJlkxXfKq7L1e4UqoFAl?=
 =?us-ascii?Q?/78t0jAifOlYXDm6LrFw/S1l+kScmMXcTjkbe+wPfXINl1WmM75GavJ2sGxt?=
 =?us-ascii?Q?1kVL0//7cfpW2qYfYpHnG9MXORMc55g75De3trPds1ZI/+CC3GsCKO3fB03U?=
 =?us-ascii?Q?Tg0gQFK9FQKQzjyRJOjr7m/T7Rtopkx/jHsx+3FuKJ+LpoMmCs/3h2MUSUnJ?=
 =?us-ascii?Q?e7vClbWuwmHUEqI1+K0zybuzAH6/WEwIS2yeM0V5M5vBLzAezevtKUlIo5aW?=
 =?us-ascii?Q?A8wUjWUPGpTfmGx7pFCMzMUAHN29wGULROgrtZ2sRoi1aPBL+lk+CELaJHKo?=
 =?us-ascii?Q?sEfF+5HHWSAyEfZPMMkOLPCl06hopgsNdNfsSCZpfWQJIA4+7cdo/cZJQ2UJ?=
 =?us-ascii?Q?RnN5NKsTt60whS021GL3qZClI2YOo3IchjMmpPQKsvFYr8cBe7Heo33Hhb3T?=
 =?us-ascii?Q?YFl+DvUkcrZx7P5kcSMn2YDJcObxqaQMtLxyxof3nYnmzOh7e2zMCvj4iz7I?=
 =?us-ascii?Q?YmASRu3BBFLFb3/g47YjAM+H1JaY4tMorAjB3tjDnvklrRZLl5BKICkbStG6?=
 =?us-ascii?Q?Ix99BhguEU/Gezhoz0ro5sb/OxAOAe9r14UjOca9DYZXkBW23FICLG17IUt6?=
 =?us-ascii?Q?trMHxdbHthWPoDWZvqYA+Rh1OjpVbkpp4BUEItJTLhwnO6dRLkc8QmJfqSJ0?=
 =?us-ascii?Q?Xht6muaC5WcsrZnN5MRqCCiq/QlR4rOv1LT4wzBtkRNf515HA9MG9/TA+HxL?=
 =?us-ascii?Q?YlJ8D0elsPuEGfuX5eecXt3EIhsSnd6pwZJ9FZ01cUqChsu11G8iwxH4a8Nx?=
 =?us-ascii?Q?Djg0blRsqKCgDa6atFLGPw77QfFUyCzBpd/MKnO+/bOmNNtmiSLuOl47JjFT?=
 =?us-ascii?Q?vsbpgMwWoA1Bwg4XVmvoDjauuLsr+F9lpSh1AaJMbn16imPhjRdSPPrMw/gr?=
 =?us-ascii?Q?FtRmbZW++L8RQIANYu1fd8MTuKsFhr4IQXQkCXqnbOYjJPMFLwmfWG7wQ2Ek?=
 =?us-ascii?Q?yi+lis6IUp2khvjJFaL6rgxMiQzBlw7k3bs23V9tM+P3ymsSL9fzMZe5L8Cn?=
 =?us-ascii?Q?SjfKKchVUcIGEucCA8MD8RIef9Es0tSVohcu2rFB6TFOasZluud/7xkznf3X?=
 =?us-ascii?Q?cpeuKTXgcX9wjzYKNXE0+xJJXqrvZbqA3Wa933jul2XHPSwmHlJ+TX3kxlC4?=
X-MS-Exchange-AntiSpam-MessageData-1: LubJ180gJzvmSqoCjycaDSJKza5gZIixChc=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 4eb8a54d-01ea-457c-6352-08df519e1ebe
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 00:32:47.3495
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RrzcR5uzhSHcN9BkNUFQriCx29D14glEa7G0pdSXkG2P8/ooVfdyJSDE3M5AGrA7EjJHKKwmhKbBRE+9dYbrlf6e4145HfonH8dxjeJiaPA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB0635

Patch 1 rejects service-range SYN sent from a connection-oriented socket
to a connection-oriented server.

Patch 2 rejects SYN sent from a connection-oriented socket to a
connectionless server.

v2:
- Patch 1: correct closed link in Closes tag.
- Patch 2: correct closed link in Closes tag.
v1: https://lore.kernel.org/netdev/20261202094607.219027-1-tung.quang.nguyen@est.tech/

Tung Nguyen (2):
  tipc: reject service-range SYN sent from connection-oriented socket
  tipc: reject SYN sent from a connection-oriented socket to a datagram
    server

 net/tipc/socket.c | 4 ++++
 1 file changed, 4 insertions(+)

-- 
2.53.0

