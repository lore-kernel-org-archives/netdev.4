Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796969654;
	b=Los+JrbkPUGco+WqN7YlIX6cELkhcwwBkJMUY3v5ezdvgJOj3eBnZQPF7kcKqXOpxnDl
	 JFzKUEvks9KWOAsjhY7lKpbYdaPfPOUy5/0sm+bN4PN/8Sg0uuUqyv3H2H3gT2LfTNByS
	 ptsLZrvq3xDk99onYz1IRPcO/bDsNSFVsqpdmTO7WiFWZ5pkfVPb1DWpqIEDcMBZ6dHub
	 cHUjrUmFbcouPsbbYKVxVisG3mXzcOAkvAFLaiAj6S4aI+UDLUrBArdvGQUTPe4ot6Pz+
	 +fFUg/XG7EJv92Spb16m2FLskAY8HJGq7a2oScWNY4a0hPBr41224s4+okUXLm2VRHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969654;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=l+fS9M8c++zEsvBc36JLFzPb3uDv6t9Glnc16maDOaE=;
	b=dFD7wOSzVNisKyszTRAfZZHK9OXiTP733qIHr/dpFKp/eBZCfXOE5c+EynE6W2odEBkR
	 gUl1Z0k74slq2Mdc6qMTFRl7LQnTW7udJVEaKfLG78VqIBeN1UEsSuxOg+94MUcS68WOm
	 cACNwtyWY8LfYiuSc/7ux66GSGptA4SjDSuFB0VV46nMUnQbst1/9ZvigqV+WUCv4R/u+
	 QrrZljX79KCRU/qXyJvv0dnIKzM9l6nQR0iNZxoT+jPTXdrv5JSqnOpqCEGaU1oz/ADja
	 IULd4jGSQD7L8rPtNPT+Q0yK2EfeqH8Fgh5fon1KF9UCZ9ST4cNyJRU32zWAUJF8GSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="bumy4/Iq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.37
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013037.outbound.protection.outlook.com [40.107.162.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7103B606A6A5
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 06:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7103B606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bumy4/Iq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=slOulryAnhpxmxxYpJ7atVUQXBfULuzSoxqnKNC6JTeYcczg7O5Q80xyx2TWdCxI3Yak81fwvn9LfZFqnUTlfC5toMgzOZ97nKwdLEgL7xT8jBJFNd25Jf2rpcxl4An9SJASkB2d63QHr5LwL+Tf14ynqJGQNZUyw9/ekA2q0X86wTIko1npgiUK0BzXxg52ZANZy5Bj/JBf7xRXrv8eEpf4HqgRq88R1gxZ1VGnZU8mG+8uOrgy1h+MESDhevyeaieG+BY8goczlmGVkUEENmb3hijm/rimj5pR+KQpMpUUa6zjJgpt3Oxby2t64fJTW7IIVwwHDzzx6WhKtcW78Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l+fS9M8c++zEsvBc36JLFzPb3uDv6t9Glnc16maDOaE=;
 b=ouOv+K65Ga/HIRKc6/lina/bC4LeISgBwUcx2lykmlu8VLn9iBxsH5Lvj359Cj1EHZ/7ryINwfQC3Kb3I8HOaUspQFPH+sdv7PKv1TPrwpiFYWmRcUThsOBsTHeb1JbmhFbbxFsooP4qYPpkYILvfSYr/wBXuQQBQwtO8m4fFZYoEcinY+EmAY1GNhqq7eaWFZd7lKEZ3aUcyXaKVwB9SZjQr/EBhF1WS91q106PAULygvm19O8W7uVfzMJGIcNvzvB9g/Pn0WhRMCUo6pOsfLPSnwXbGnXR8iw4EJ8LTLFPiGFqeUsfxPrFuQocbA7+xxBopdayU2BF7uFAjrBOXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l+fS9M8c++zEsvBc36JLFzPb3uDv6t9Glnc16maDOaE=;
 b=bumy4/Iq6dgnDcyLyQvdFUlgzioEagvxwZjyqKXFB1ODxSPn0BS5vQhLg5azMmJoYHdgRlv35pUnVwLI6BKrsp2E4bnHDOcPjOTntFVh/XIF6N0tPqFC/j2oPBgnNCj4bu+US1gJOLFldGDkS0zTdXkD8ILWxYMUDPYX/1LLkb4Lhwz9dVQg2uPlUgpi2FgNBPHhSTUxdbzdYsb7/z/UVdpq5sR7att+pCLCr3Dc6ZFuSiSIHggwaVYpMqg8DIEwfIv6F3FZr2WQyX6ubemrSfEP7A7eg+Qqkl66tZRVJM9M/nt24lT0+aXkse6b3FDV8dGh0RvGpCy2RNX8xo8yew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AS1PR04MB735270.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 06:14:07 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:14:07 +0000
From: wei.fang@oss.nxp.com
To: xiaoning.wang@nxp.com,
	claudiu.manoil@nxp.com,
	vladimir.oltean@nxp.com,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	chleroy@kernel.org,
	richardcochran@gmail.com,
	andrew+netdev@lunn.ch
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 net-next 10/14] net: enetc: add kernel-doc for ntmp_delete_entry_by_id()
Date: Fri, 11 Dec 2026 14:18:12 +0800
Message-Id: <20261211061817.597311-11-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211061817.597311-1-wei.fang@oss.nxp.com>
References: <20261211061817.597311-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0050.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::19)
 To VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AS1PR04MB735270:EE_
X-MS-PublicTrafficType: Email
client-request-id: da001ffd-efce-4e3d-b1f1-6cc0bc4b385a
request-id: 0806d1b9-7b88-45b9-262f-08df574df678
X-MS-Office365-Filtering-Correlation-Id: 0806d1b9-7b88-45b9-262f-08df574df678
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|19092799006|23010399003|921020|56012099006|261102123227099003|261009223027099003|261021123027099003|261021121427099003|10067099003|261026121527099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	MWAxDUWtYBL9CZ8daAAy5v1RLJW2KZ6O/Vhr+myzhHyMJk7/H6hgrYBkhhrwrJzZ/4mRhIKaNgqtAEBmesGQwhIu9D0tyv5gB69Ge6+wdLXblEd7ojqy0QYT5AISMnwbhiwgCliRG52vxD2XcWOEZX6Rx3HgTmNMupKJQY0RmbYnF278u4HDHLHJ6+Kcn72Tvhvn5j3pCXU2amFELnwP2dP/7h0kilyq40xZimURMOh8Nq4zKjK1A3+Yt/Kp+VRcf4fZ6e8SSimPTkKheXb1Mi4yMIkw8Ae2GNvMUd1d0Jcsvyrq6gqBdEwcFil6kv3uuq5Kix46Ignvvuwa9Zd2OWCGoGZ6Y3twp5xQp7ahVQCnS93dzqPqQbCRdo8ymgSOPn3zz91PmDlM4Cy24bf60XdiasBmHrzDrg0n6uGR9UlY1+OQvfvktFe9FmJyxRgWsf7JPwTBPEWdTPDkO9sKsX4i8s1xRHxYgN4TOX0Glg8ED5wP8kArbXWdU/lWy4nvGRwSYPovEn4IHZ1gQZ0BEsH6fZGOijrogLiEp9uOwH379LN8b3LRe+l4xg5j1Q2cH6msVGtsC/VJ8FsoEKiqUJ7DgPvNNRXMdwZLym08wuksCLDcXH15anYCIpnjSY1xsZYwGPWEKnJ2ETwrVCQ3TOwPtoB6TeUJLjj+BxY1dOab1TlAQ2VPT6Er9PEhc0/rxg5PFyRHgbiqYxJG50/vvw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(19092799006)(23010399003)(921020)(56012099006)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003)(10067099003)(261026121527099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?eyYaI9bSfb191MzZJlk8ceXaMiOU2sEcDS1pMERxRPIi5OXT1Myj4Olmu4mp?=
 =?us-ascii?Q?0RDqh24eNXjwqqVtvHE/Ho3Wa9OXAcbtpkEsUjw05HjweNqoxURODHeJfA9q?=
 =?us-ascii?Q?fN6iVGsQClQPqDzGdYotrwAD/FJAjTJXN/yCAmZNs4pSCa5mzi9Tvv2ZQ/OZ?=
 =?us-ascii?Q?tlJwag/m7BJNqBxj9Pi8L1Cuv9W74IexO9OOPM0ZQY1RmJX+xc3YsZxYi0kF?=
 =?us-ascii?Q?dbSak6WhhVyVthLYjWGQRXKl/h1qDT6ciAwGPj6Bu+WObkO793hBzAwawxtC?=
 =?us-ascii?Q?Xmo2mxLOF57CaagccW2zW9x85TgtMTHiHWdUVjfoY8sWKJnIeuhUdNb++2I2?=
 =?us-ascii?Q?JPb91vXKyIbcJekVHUuaQw/T3UA6CHH0GAZHW7jBsJ0HRgj3ICow0CrHOibV?=
 =?us-ascii?Q?Mx7o0hAKV7v0fKIHGSvsIb4kwYgd4EOFlymYDllOQVK2sL6nWb9mlG0iFHaK?=
 =?us-ascii?Q?Vly1HXHkJIvyJJh1+qy3pMGQ7A+7KAAnjUBpPxLdB6ETJWTELnmCNzKj8Enw?=
 =?us-ascii?Q?gdnPO/GCnhIMeWGP4UXGWZeMYRteagvJjEFaEmtwyku3taEWD+5ujm09JdPt?=
 =?us-ascii?Q?Ab4OZgHXrLPiB2omreHExZ2lBps+lewUzWrMVQTOLQc9fm75Sf3xryiYwznA?=
 =?us-ascii?Q?RUhHYJofsvrAV61EHNMciWlSAh7CPb/8K1Bdvqz7y17A2YPtuXsHxBys5zuN?=
 =?us-ascii?Q?GYHudfZHar66Is477YqdBLCz1nxf16S1HaKvI/8IQpjb4suf1VRnEFePdoKD?=
 =?us-ascii?Q?hP+Hk53cDSex6qcmJqWq3AH/i1NmXtJUUrzhX27x2nUPT+7kA5FxWXWecDH7?=
 =?us-ascii?Q?qmg1UvJ9skdDVQfn8+oMtj0fdc4oQrfuHnzy3ZGfi4DYCD7LVQEB95BaqGpc?=
 =?us-ascii?Q?KZfGduOcN642KVsoYHMfelVtqEj/57/zHsNrFbi1cokiUTraqIF/ilm+KtzG?=
 =?us-ascii?Q?9J0AESID9MLdgDrQ1ngdZUxYF8cATXbn1cCVbo2bCjisnpwOyAcG16LRdTFU?=
 =?us-ascii?Q?fGXi8hqrG4oqCpWjCEgRFXZRdVP29gdKRmrTxK3bWYRX7mD6AnxdtSMn4TA2?=
 =?us-ascii?Q?at4++fzVms9J96kxls91lYjJ3KGaIbqfnHud9UeKI4XcFnqEH9HwTRv335p7?=
 =?us-ascii?Q?1d2ySiwmy/TjLLjvgH423B61CUGa5jiuYSqEjiRB9gAuTcb0+ODYgm2zjGdj?=
 =?us-ascii?Q?uptrLTVtXI9zi0ik3EDl3uff1s4VYent7rrnQ8XpvCsVmyjKMdOeOAzQLBYZ?=
 =?us-ascii?Q?LO+hvZVZ+DpS+mS9+2VhSJWTDFXI85utf6/VLA8xa4PJpiruhP2j0iQz/Kms?=
 =?us-ascii?Q?Zwq+cfqSPk8eNBQrgzyus7efoc0Z//7T6VuNHV8nSZubdl3wQWR2JECaX87/?=
 =?us-ascii?Q?NjjDXScz757uGhpI8M4q8/sU4vkZjDfhmaHETkEI65eMeyMm1VY3RbDw+B+/?=
 =?us-ascii?Q?uKy7MLEKuPLYPc5uDvemHT+/HkaxvlHyEmdi7jTT1O45GAuoqYhcmxFl0Wkj?=
 =?us-ascii?Q?wWOjUDZhFOeiKFHnyOaeKDFlo12K7fuRqRGSYpt05cwlHqYDjhHGHafHHq3S?=
 =?us-ascii?Q?6AD+nfIrEXkeYkv05geA8qg1s+tjA7NL/QIufJG78msn2cCXzl91hewaLU5x?=
 =?us-ascii?Q?uCsYdOxcBY7QIZI+KLxj+k6gjDioxBZBkoVDvo5eM4aiSIJP2m0sTCSVERPO?=
 =?us-ascii?Q?K/2sWwTxSNT0giieNGqp2r+dc/gk/gMkIpSXTOJ+tf6KsxbB1U74ThO9NS7w?=
 =?us-ascii?Q?z9JXz8M5DJyVhf+XpTISVlsTeNO5waH2+APuZ+PgBDJgWuFW09Qa?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0806d1b9-7b88-45b9-262f-08df574df678
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:14:07.0225
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pEtZpw10d8ytnHXGLuQr4lG6Asrx0vb31qxO2i+PHJ4mPoeO4SvlAGWJqd6Zp4P7LhRl85am2UnNjHYte8VXgv6I+g08pC2F4bldcRnWik/lEJT/yh3tYETccX18KFw0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR04MB735270

From: Wei Fang <wei.fang@nxp.com>

The other generic by-ID helpers already have kernel-doc, while
ntmp_delete_entry_by_id() does not. Add its kernel-doc to keep the
documentation of these helpers consistent.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 0f539ce5136b5..2a78ae59fb490 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -710,6 +710,16 @@ static int ntmp_add_entry_by_id(struct ntmp_user *user, int tbl_id,
 	return err;
 }
 
+/**
+ * ntmp_delete_entry_by_id - delete an entry of a table by its entry ID
+ * @user: target ntmp_user struct
+ * @tbl_id: ID of the target table
+ * @entry_id: the entry ID to delete
+ * @req_len: length of the request data buffer
+ * @resp_len: length of the response data buffer
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
-- 
2.34.1

