Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796620527;
	b=lpDyTUVipUivVR5ZHMmVxChnfKpy0SQUFV4dxZeIVS5ZOknj4t9hYeP6gyZCm24JDMFX
	 tcS1bu4X+V9XrVkupQ/K3/sgKTQOyHOmkrnLaYRd3hLVmUvPinJjUfuCPDd+3/KYUgYi4
	 ltcMlK+usOUT3jBD3CV3YxHwBDv1vLlpU6lzUJZMKbEuKLCqN12PJLYCTap57WvCHvO4I
	 Ng+1xbzuEQLWLlACeHGcYbhADMMOmsRBWH7OSkkthbOZ4zCujuux1U6U4lcBE0wYbJyel
	 hxWyZpLs6I+fuAGzEGA5YpfCFqtjbMlPbR/DOTrNX4BwO8cNvNVhkqHgRFnds1d7hNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620527;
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
	bh=tUY3Ni98IY3aRzZb7JAAtFoqOPkrlkm/9FuKLEhz0Y4=;
	b=ADt2E0GG/PWcfExhcuocCr1dEEYnE0DEmP+XDZuEEM+Fk9XeCjjUjVyq6JolEUzvi1zI
	 Pzj9BMEpZ0oZdO/aj0bJz2Mgqra8zBLOFLZh5Autag00J7TT1psgZpBM2Fgp0+Rf5LzUB
	 EdlTbDc1fN7J3ZxwrK5nLMtBVpSWT6IF0w//6pHnbKNfg5dHbuVUMAatCdX6/YasF4DiK
	 AJfsjFRJqHX/SVa8V7pyV0XF8W9ygvXK1aP0nljwcbzYAaQuO3zUZ3LsWk483Sxdwvws+
	 G53X+lEL2e3hCNvEvHsuwjEVkc5yRms+6vYuIw7jcGUldk6Vg82U3QMdRs9skm6uNfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=CIMraTRB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.16
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011016.outbound.protection.outlook.com [40.107.130.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F01606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F01606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=CIMraTRB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lgP7SZBWXNV43rPe8tMxi3xhmgEsh39dJQC25au+gQ3OwLNaBh014Mb5zPm/NYgy1tOdi0if1lplIYTEqOqpbXQXE+43lz1FFZgbBGRokiCTmEOWkyYls7BOIVNTl5GX2lTYmSGml0D1Il1gksS0MXv976QUZYYpTGpkDMEi2iy3YlAtjZ45/i52a28fr/fSMuNK3iAl+SYwGuoG/ZwEz5NxfSoqSSevkKYOSrLINbP3P/gfxrQRNdNYiAf3qYhWvramGCNHUbrdIbLaCIj29Ecu9X5PRkwx7qYH6HJbI/oE+aKL6msSokBi0gTVZCIl2G+K2zTP15+s2Ji2eLMezQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tUY3Ni98IY3aRzZb7JAAtFoqOPkrlkm/9FuKLEhz0Y4=;
 b=c20XLDFX004RRAD9ql3iKicgRJ5oL4yzrmDwkVdOoyFbkX5Ipkct+T/K9MQNdmsFO3QbKrKwK0khBRwPIm1UKougZXtUmZugTEGAIyTrzkWGOg4x66jD6KRPV7OAcpSQ93gotdqDoTFWxHT+OPshMEwHNzm+Jzhi/LA2oWOCUw53dEdGaiM3pNC8O9ubC4bkaU6Ni7ZtzbP8XD/fEXtYV8txHL7X515DKuthDO7bPkDm2hgQP/4ALJrtb+EsWpiZouxMIwdKjRMrqSc/vqLKVoV6JWdNmi0k6jis1trxXp8z8viuNOKn0J+gr2LrQqfDJt23b/KGEDm58PUQQ4C5PQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tUY3Ni98IY3aRzZb7JAAtFoqOPkrlkm/9FuKLEhz0Y4=;
 b=CIMraTRBF2lVpYrQg36w690l0LudWgSzoYlPznVFW0RERhzXMUdSP9uOTnuOXsoSFI1Nj132C8cTxOeVSH8jwP7GTqpsPrgu9+7ZrRzJe/aJ7f1MYtVYS3kgfKDHJnBMCA6utDhw4A3PAgIudem8TEa2F8XZlB7/gd/AZtLF3ozjx9pVDzxuuc22d7vGfCEAZvZe0cp5n8MlK6tqDV6PgmpBbnxVnhv4pwERBJ0JD4sz7marH1a6kGh1H82C0TXNcQDlyAbhyY6ecvdMqGD4MQ1BHcGmDCNEoXIJxlDkP7LlaRQ/4qvbutaGYwbg4ZuSwGLlRY902D8a55PoNMuRlQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by AS8P189MB1271.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 05:15:22 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 05:15:21 +0000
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
Subject: [PATCH net v3 0/2] tipc: reject invalid use cases in connection-oriented client/server communication
Date: Mon,  7 Dec 2026 12:14:04 +0700
Message-ID: <20261207051503.97059-1-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0036.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::22) To AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AM7P189MB1137:EE_|AS8P189MB1271:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6f7f2047-a99f-4049-a089-f536cf812c7b
request-id: f2c09240-0eb3-482a-fd57-08df542117a1
X-MS-Office365-Filtering-Correlation-Id: f2c09240-0eb3-482a-fd57-08df542117a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10070799003|18002099003|10067099003|56012099006|261022075727099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	PKarBRUN0Nj2EFlCsdIv0+qWCM4C/8RmyQWS+5IS7CsLVevV2NwZ7v0Ttsn1FlmpkG2A2fApK9EUgFuKW+1pMrhFq+2zQ1FJkA/L3KLyO4kgDu81tJmIpmU8fUPcFLVNqVPxRijSz2SeC90h3BV+KhYa2mnDfCdZHfI6LRe1S8vJIKKK4iufi7ID4zZFydHZrPeINtmaiW38kbACyfNE561gWL9hnu6vq4fkM8q/hA+Dcmbf1dwRayoQVIqbUQOFYU6GTpvlKakyi+s6TGcWQvGnFss6cvG/tkRAxc/iIf+7PAua2TtxU8DoTo8g575r7tA4BxIeOBcHr4BWZvBsNlt/kthJ8V5Aqi+YqrSy5FfW3X10DIkMv6IpxhoWkfyMEsPzHwO9m0JxCaNV9DFDMWuk5T9bTRZCRNgEYUp4I52Ms9vv+JYE9sRl2hsmjLZf0qY6zzInnciB7jG7u2PdsOOEwHfLCiTvo3obzp3H4y5EsQ+hM5Nhz4UU7V2aNQD2dP8xOX2WiFh6K6mRHKbOSttFRgBrnjFhAjWnlAUvzNSmNtTp05LRQToFvCgTBXbAFkoOL5aw+pLwgtDYupfSAa45E2Vq/HkBZ3/F6oMmD03zFrng39wgVtO2hjvC2pYk
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4IjIpkxqsF1pIa7zSpTBtDuGcerOp1ZY5Hie+20dzdH+R0uMsWocZ3m1nsan?=
 =?us-ascii?Q?CDYFidTxBl3iEC1vjFPmTstlzZvH90HyjU0xY9D6iuYFxZ8OdTQgqazMthz/?=
 =?us-ascii?Q?DQJvqwotZGTn6/N02nlv7AgZKcjzJqrO9ATdg65QNBvIDyrcS7hfoOayhHyf?=
 =?us-ascii?Q?mrmiZKh0wwnK0suIJZwT9ZHdPpOOgoRaLOWBql0iV3dD4CkLSOEnNDc5goNK?=
 =?us-ascii?Q?Tp8bH4laSmbaLf2e6G40AoEOy6y+EYU48VEg7ef6lvqAV/gRzzyGGC38nCTC?=
 =?us-ascii?Q?/ZB0E8KkhTTrks/D04ZquCx3+KxaRBQQCwotFSSzbeMQvKwQg9dsKwbRXpFI?=
 =?us-ascii?Q?ki7jzmPv5z/lz9Bz8wPYD+F3P/FOueTEjF1FAEKW6mxrS908EjAQXVPeNoBr?=
 =?us-ascii?Q?dTKdFsrp7eGjjrpanPduOauix+qBdJ0c3pWjXo/0NkESD08kyxW9XRVMqVR8?=
 =?us-ascii?Q?gV49k0e1yjgFatyexLf+cDLyqER9gZbpK7y1s1EGQoBggNngpvSZYZAKUA2O?=
 =?us-ascii?Q?qD6uRSGwo9geCMS+AjTf85TghnIs3AadCF0qaXweHX+k1VHfYMKxe8zl7MKB?=
 =?us-ascii?Q?m72jEOqhc4JdKQNdhswopBoLWfIJnXV1w3RPMUI9Fwmotq9drXJV972Qeu3H?=
 =?us-ascii?Q?Z7WnEuYxEo+cW76/THIl08wAszoQlIkvPdvG/ZLmE2b+z0muvG2ai1PExnye?=
 =?us-ascii?Q?Rc33U8vdSpAvfCZmsUt5rgT2ZveNck5dOukIRSIlBDYnHXtE1tSF7eB9UJDf?=
 =?us-ascii?Q?ZNaliJVCgxIFeM8LyJfQI0U1CwjD6aLkjsBHKP4rK8ZUbsnkwYu5edOkCFiA?=
 =?us-ascii?Q?EUFtoHIN6pDJ5YK+NvzlhisW6wagPO61B8TKV/x1yNA+pSeLtneutW174KLM?=
 =?us-ascii?Q?kBh2KBK/nxEzz2pi3Y4gKNHoHvOZ+p7teoXQOLoX1P6hV23pB3eXa9GKIfdU?=
 =?us-ascii?Q?L0KtHRG0QxTBtH8t+oAOYcoEEkegX/mibrQcLoDBrQjwrO0mpRCCWudGPSkn?=
 =?us-ascii?Q?s56B1KJSlBii5MTuKlEAXvCcBp4deix5DZkj9iVGUxF++rZRwK/11llHk0wc?=
 =?us-ascii?Q?qCKakvHavHFOxMcznpDg9ga8rbnjpxxhW42gQHeXjsgRsEaKeWrYlbniwiWj?=
 =?us-ascii?Q?mO+PBoL7GKoMzEUHPi68YACQKo/QWVRVU3mDD7wxF1IWstrLeTcLu+Rt9nI3?=
 =?us-ascii?Q?oxyXbwTxaxcConsK50RE3zxKE8M2s7UudBmcGp2duDTBZO3KjOx50vnCtahi?=
 =?us-ascii?Q?KDwaI8cTTdZeNqFtQ4mOehqWC75+HGD5Nelb+rblYM0iU6qHjrk5S1KuelyW?=
 =?us-ascii?Q?4wJiEAB5fJuJoMmQZO+q3W/21bBI63tMyx+KBFjUZPN8xS94gDPDFvkB7iKt?=
 =?us-ascii?Q?NGrToWBUOweDle4HrTfYiT3HiZsLnAe20pTGn3TA5MxAeSOsUTS5rWZrE31q?=
 =?us-ascii?Q?p4SNPll5TBW2618y4NG0JLS9l5vmtWUOZSrLu6/auFPP1Dr4Bbu0WscQL3n1?=
 =?us-ascii?Q?51dTDarakzP6YCSg+jhlh/Mt+maCW0mpejxWAw3tDdKwKx+9v0Gpsz6+GUy8?=
 =?us-ascii?Q?P+UouxFoVbPmWnHeXALueCn6anv4Xw2S+wDl6BvqBeizJtk5HaHHBKL1zTum?=
 =?us-ascii?Q?uXDOzYWi8D60NRqphiGj1+FDCamfUJ3/bVvG3QtwOHhY2FWq+q/FRJPWFihi?=
 =?us-ascii?Q?a+jVMTFeo4JPFb7Yhw68BDjv1mi07MP1j9H55gKlRB05uj/tvLmzC0lkW+OW?=
 =?us-ascii?Q?wT9rQW+pUnq+2txU0JSk69KVyf6JnHQGbvbR1gPKVuS6GUXDdXI6f6WNNmQJ?=
X-MS-Exchange-AntiSpam-MessageData-1: J6omfMee1Qwj1kyJjmilC1HIy+OFRg5G9s8=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: f2c09240-0eb3-482a-fd57-08df542117a1
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:15:21.7777
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6CEFt0rdalumykhH9p5jg8SZIKXCf+xp2RRI4wB48Fypbw1x1922rpK8JtjAZxcpX7C9hzBflwp5ReURwZZeE/ovQAMYrICC8znKA5YbLgI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB1271

Patch 1 rejects implicit connection using service-range sent from a
connection-oriented socket to a connection-oriented server.

Patch 2 rejects SYN sent from a connection-oriented socket to a
connectionless server.

v3:
- Patch 1: Correct the patch title (SYN -> implicit connection). Correct step 2
  in reproduction steps in changelog (remove "client that binds to service
  range").
- Patch 2: Correct step 2 in production steps in changelog (remove "client that
  binds to service address"). Replace msg_connected(hdr) with msg_is_syn(hdr)
  and use msg_type(hdr) to get message type in while loop.

v2: https://lore.kernel.org/netdev/20261204003240.63452-1-tung.quang.nguyen@est.tech/
v1: https://lore.kernel.org/netdev/20261202094607.219027-1-tung.quang.nguyen@est.tech/

Tung Nguyen (2):
  tipc: reject implicit connection using service-range sent from
    connection-oriented socket
  tipc: reject SYN sent from a connection-oriented socket to a datagram
    server

 net/tipc/socket.c | 5 +++++
 1 file changed, 5 insertions(+)

-- 
2.53.0

