Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796204783;
	b=CtlAeD5whU0rL/mrvmXOgxQTcOArhgTrshdXZjcjNLyEBffC7la4GFVnVeLGlL3Cu10N
	 6tTZlLIfipgQCG7cWQSig31tgqgB2q2QkxSmhjXZ2tOhdz0vpTeqCHawPStak9sexoQe+
	 BxmEjMFa1xImdkoX98J/iJ5l5u33ZBZ8mVMdXFFPWoSrYgF68DAsnJuV0fu5v519is/as
	 PkpbOE39yd3BQnpS0T7xsRf/KtBZMc70k/VZQ9GiNZUouvKnDlsoRxhJhEJgTQMTlNORJ
	 +vCZfv4BSMc104f5UthFVHqtNdbKClsMJyYnW2czW7R8ctC5/rmyZ1KFiFRTrpqRn7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204783;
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
	bh=Q15ej8hxyGjH7Lnxvir+bANvNev3LeCUSQE6ogc8Wx8=;
	b=KHLCZBTFzCid2EdxDb7FQlrLz2WizqccbhTLwCF85p7jwLedfYQSH5Aci8OKbUO3YRcX
	 ac8bfwAD54dsgffxCJCYqQe/DHgrdZkep42TJ1qsmrMQJK2HPbnYoIqhP4JDRX1tIfz10
	 e8xrW9Z94NeNtI922yOmlIN315ZTD/gF+kYcZNINqwxRnNlUij/Rxmsx1cZDZNswqujyX
	 6rsH+YOspl+8xhb66UfUga2/7O19UqpJIRAcK/6l7tmgpJKMsGhIAqRHVAjAKFX2RseHD
	 Hk5jEiZtFlCfB/ExDXfSmiQPx+xmEDVUXIsZPA0Fs3MK8cm5ASwOGCgzHpYW/JGkdlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=VGPvtvYs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.25
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013025.outbound.protection.outlook.com [40.107.159.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1636E606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1636E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=VGPvtvYs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LfTwAkGdVAWL0nN14r4Bv8AbaWUGr2jy2z14m2rPSFLBkhIWkagthgrHnRCpFtPfhuwuJ99VIRD+8K8yWS4U7UKi2T9e32Vr9fhtpRSA5M4xD7/1ERiyNYby0y96XFB4TxvHor6R+b2RozZ+AThVxP27vEBA6Wdg45aP+TF0YtRBKXQbH8DPd+YGi2mZWaVN8hHrOR0NW2Xol277jJr8xiOhwKwUwCfrdY/drqZrEcz7IP2j2eEG4Sxa/4BeNxWPHr+3GZLD1N0dl7lx+Y767mi/L3vItQ2URQJ+mv/lTDarr3SVhMxkefOOVG0D0svmgLPebIh3M14KuMSz3WI4CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q15ej8hxyGjH7Lnxvir+bANvNev3LeCUSQE6ogc8Wx8=;
 b=vql5vmtttn9rG74BAwPUS0tuvzwDFyGRXMDyTZFwK0tI6Rr3RBYRIgiWNZps1IBOUWGrG5ePMP1SYtBjO2jIO2yM4xKUPAtOj9LUlWpCeYp6vTwd9DDAWtdd4w+SDk9H396Hbs7+lXKvXzlLq9kR9wQJT52Dw6fLwo1EU7wmDKEglKr8X5BEiP3e69q1NECuJnwAimm1Z8cSoX8MiHKTiOeB31ydcGWFaQUcM+Lg37NzvTL0sii7iXTs5OQdoy+bTCDUELqImSiMMmtZXpG8PheNRh3U9HIRAs0KQkVcck0RdoyR10YL+WKNw9Bx0ldhexNx4iTT742mFE+qsFrrew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q15ej8hxyGjH7Lnxvir+bANvNev3LeCUSQE6ogc8Wx8=;
 b=VGPvtvYseMOqqMnJD4QNZQGY5fHGfaIiLwZiQ/0ST+6hMNflTwtJG1JaEFqgERhb1ZOQOZs9DXJvyuIHcH0mdA/1DmLlyOhR+jwz0BMXX9q8/2Ekf7nzVtqjd23LIRb5JaDItr5DKlY1RTdJ7AQhT1/+Mxg9mWDTYlbhr4xV8ubb6RsOqxoXxqgCaFYcOxMXtGPDuD2cnB8soRlcz5JX25NC5hX0EzZkHvKIQQLuHwpo8rfr9E0rvpnYfrj9th9qf2b1NKcpvlCjpQ0QLLMYxG79GlsJlcUeFsfZrBvazclR9OE+L47KA2YrbgPm3COOP60LDbDz4GyjyPEEUn9DLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by FRWP189MB3327.EURP189.PROD.OUTLOOK.COM (2603:10a6:d10:178::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:46:18 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 09:46:18 +0000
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
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Andrew Stellman <astellman@stellman-greene.com>
Subject: [PATCH net] tipc: reject service-range connection messages sent to a datagram server
Date: Wed,  2 Dec 2026 16:45:41 +0700
Message-ID: <20261202094607.219027-1-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0022.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::14) To AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AM7P189MB1137:EE_|FRWP189MB3327:EE_
X-MS-Office365-Filtering-Correlation-Id: 376e7db6-b7d0-492d-44b5-08df50591d0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|7416014|376014|366016|1800799024|23010399003|10067099003|11063799006|56012099006|261021121427099003|261009223027099003|261102123227099003|261022075727099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	b9uebfL+O1Ho4CEQGA9EEatQz5M8bkopMxg1rtseR+JlAcbM/UsNdTAg+4v/p/lX2tBmhQRRxPwFsde/5u2BiaT4sNVpbnD25Nl7pXYxW5OjKnq4duhoYcqUy5NTYA6dfTyDgpxoN04aCc3E5+8MQ058BCpMxXCTcZlf10VjpQo0u7muYUC86wpJEdONqhJ/hfzxpCw7tX/iYyD993Z08uG3iq8nIMMUs3IoXvUYTSwZUxNPcbC4vVvHYwaLubHdC45BN8Qi2CXoPzOOmTx+6vb7dJDBM8wPGL015qvE+tYunoQyYmiBvWThztnbgmdSBiTQ32yzE9RNQGGUodn4f6yWk+0ITQpZfJp66d4uwbi24GDLdD5iMLXXhqzxZiNENGUWPA6JgbQ291DA42TszB6TxfOArzw1VyuxdC0mIF4GzxSAaRQVhBf3clcXxFq/CKl9Jh+tE0Qc4RRee7vpyktMzS5lSiI6t4nmTgJ0ZXSE0XlXOYqnzjZq/7s3bBkolDiFhHh8e+7oNnYNGCwNfB584YXo7lBb7aRmyfjKJq3ZrrDAijN2Tn4pWlb/vxwiG5UNERlfjOQK9YF8b1F3u2sMEzYbKpMpxh9Y9mlLpJ55aV9UMMw9vtfsUGO54tHm
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM7P189MB1137.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(376014)(366016)(1800799024)(23010399003)(10067099003)(11063799006)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(261022075727099003)(18002099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ax65EY368M0X/ZO1Dx4P8Og6f7i0LKs8fB3pN2rL8cwKzcpXk/AWrWa/5CDd?=
 =?us-ascii?Q?AN5pTseKWVazKhB2Ji8fO74eGd8mEQyUjj3FWROWDA2+ghlsbT5YSVG7dzx0?=
 =?us-ascii?Q?jbTDRj8XHiVeTDoo5dZE0saAE/CgpkPli7L7rteIyJv3aQR9p4s6E2SrFKY/?=
 =?us-ascii?Q?36U4juhjpMZ6QWTmTHbqJs9WbvidFPKmwA3tG3X62PMl1vc5vZgztwU6gtfJ?=
 =?us-ascii?Q?e29jCuSw6eMYj+AhJfwyx317TvzsXedScXJnXj27LPGLVpIIsiF/9/eWOsFd?=
 =?us-ascii?Q?QIdDVfB6dPKrdeiHgMIO689DWuoHeASdaLnZ/XozmOtTY3iAtYMZ+w3IuhxP?=
 =?us-ascii?Q?1oxPzSYww9OqBhr2V+oaUr8ybM3hydEETLfE0MLTHrlX+hW1QxXwrtKz01xC?=
 =?us-ascii?Q?YAzaMBQYllT4YVttj/hd9gTrswr7ftoafwDLO4haaBUjszJ074KObFwk2Kji?=
 =?us-ascii?Q?I92hjqR0TEtbhBMa5cZbHcG+KaN+Es4P94SZTstbj80Fn8y/dywFQ8s/V049?=
 =?us-ascii?Q?Mbmr/EV5qQw8hQxh8UiX9duvYFo8O5v0tVFc3fXETHak+OZYQiWxCGL1Jg1f?=
 =?us-ascii?Q?shEPPrtPBgcmsWkTEkqs+XzkTgwgdtlXh26hle+uVpnEVgH1UILBCqnZZgb+?=
 =?us-ascii?Q?Sx2mXqsVl1Ny72zkzXrEX0bDx8ET2RWbrY4iWHelE+j/qh47ai+LI693Gmbl?=
 =?us-ascii?Q?aFodQfqpB1Lzo7pZGb9mA2cFLcB9+MKFNyYPJ+LZbVEljtDZBIxrhRgTR9f9?=
 =?us-ascii?Q?4ZX387X8psuTYPLhUmDSMus0lXs1J0wy7zTbBvhyPkmxHMsc2pR4odtcp03I?=
 =?us-ascii?Q?TivoMkfnfyz6xY5fqvz5+OxTlmepwvm92v87loZds2v00WJqkQm2ES2ZnahI?=
 =?us-ascii?Q?Mos2Pe5Wca6CqUwp0SBON5ywzjvx4D5R1P9SFt+QtNnkP00Eqnj388EnOe+B?=
 =?us-ascii?Q?NqWfUo9MI7qT1H1pu5KkZ4Svf/Tsinfc2DwJT5vVh/gwtO/IqDfc9wkR9Xkt?=
 =?us-ascii?Q?bs8uAsT7H9YMt8DdsOA9mM+vqcotCllZr+gsSawVAHdcBBenYW3Mkc7i3LqA?=
 =?us-ascii?Q?VrqRO0ZcYpU/k0mE+/bobPzcU5Ae7+veo/zW4Ka/zq4dMhv4j3y0BL5PirUm?=
 =?us-ascii?Q?6FQJwg3IcGudP/612nZq5jG9G50E9JktQy+V8NCTWd/ruqXG0ACb60SPJyze?=
 =?us-ascii?Q?GjSH8StD723AOGpm9yTUoA7OlFTBYDARHc1xSHDhvk2eYwraOrJeRT4TPXEu?=
 =?us-ascii?Q?Dy4jWsyuageZq5qnkVzdapAcMCoiDgtBELc0o5+eton9iDX9SWr5nIOgl3vW?=
 =?us-ascii?Q?7/59AYeIVgBe6D7ij385jXPJEFl8Z/7gMvz3KX8c0iNrLoWUxTrhdNZdTUge?=
 =?us-ascii?Q?AlN7iUSzGpTHuEdYZ9qYztHJb7W0+oJwxySQlJZUrZWvc7wYFbxqR/rTfniY?=
 =?us-ascii?Q?zjykaTQuf32SxSUBsgtsY9BDTgcpL8mEaeCHNY+MMWZdO0Wd7F3vmCp4uja/?=
 =?us-ascii?Q?4N8MWNG4FVfLrxSn5RJ25Hgy9MZxk/L0FRNJrw8RduVDkYweHTzsYnY3xloM?=
 =?us-ascii?Q?bxbFvRhvM6fJIPSx4nd3EmtxKtbsMvK2EPUe/0t0mjypouy1bzzcSrBbiIEy?=
 =?us-ascii?Q?wOcO3qB5BbBKRV3zU5L99/uHhLje2eQzAuMbFnKdbjtuCtYQmKsaCheGY51L?=
 =?us-ascii?Q?Qe80wLUsEsqus4tFR64vu2KYlPcsTUz9dKhAgK4e2lyQWXdumQruoQSl1hE2?=
 =?us-ascii?Q?SmGIB4SGpLzXeXtu4d90cMho6ERvmFIM1d62ql1DwH4hcDo9axwzLLf2V0i4?=
X-MS-Exchange-AntiSpam-MessageData-1: zybDvdchUQ0CF/QDpsNey+zSKAGzveZWMFM=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 376e7db6-b7d0-492d-44b5-08df50591d0d
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:46:18.0514
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zeq/mQdB6oUDwc+sDSWjR5atgLa2aBp2In/toYzW3nMBT00+6HqDCgbem1e52AJpcPd5VJ77sa15rmXizf0oRrbIOIPzHR2HwgTFDTvgVzc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWP189MB3327

For connection-oriented messaging, the address types that can be used are
service addresses or socket addresses on the client side, and service
addresses or service ranges on the server side.

However, the current implementation allows a client to send a SYN or an
implicit connection message using a service range. It also allows a server
socket that is neither SOCK_STREAM nor SOCK_SEQPACKET to receive a SYN or
an implicit connection message. This violates the TIPC protocol
specification.

Fix this by:
- returning -EINVAL when a client uses a service range to establish a
connection.
- sending a reject message (TIPC_ERR_NO_PORT) when the server socket
is neither SOCK_STREAM nor SOCK_SEQPACKET.

Fixes: b97bf3fd8f6a ("[TIPC] Initial merge")
Reported-by: Andrew Stellman <astellman@stellman-greene.com>
Closes: https://lore.kernel.org/netdev/20261129001748.78733-1-bugs@stellman-greene.com/
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
---
 net/tipc/socket.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/tipc/socket.c b/net/tipc/socket.c
index c607563bb35a..1366c6a49d79 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -1458,6 +1458,8 @@ static int __tipc_sendmsg(struct socket *sock, struct msghdr *m, size_t dlen)
 			return -EISCONN;
 		if (tsk->published)
 			return -EOPNOTSUPP;
+		if (atype == TIPC_SERVICE_RANGE)
+			return -EINVAL;
 		if (atype == TIPC_SERVICE_ADDR)
 			tsk->conn_addrtype = atype;
 		msg_set_syn(hdr, 1);
@@ -2377,6 +2379,7 @@ static void tipc_sk_filter_rcv(struct sock *sk, struct sk_buff *skb,
 		hdr = buf_msg(skb);
 		limit = rcvbuf_limit(sk, skb);
 		if ((sk_conn && !tipc_sk_filter_connect(tsk, skb, xmitq)) ||
+		    (!sk_conn && msg_is_syn(hdr) && mtyp != TIPC_MCAST_MSG) ||
 		    (!sk_conn && msg_connected(hdr)) ||
 		    (!grp && msg_in_group(hdr)))
 			err = TIPC_ERR_NO_PORT;
-- 
2.53.0

