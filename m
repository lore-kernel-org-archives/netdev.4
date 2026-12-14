Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267187;
	b=0d/0nEQMjWSaEyec3SI+yrfwXkkdWS0Us/cOVCQOvd43UrBKTKqGLG4kUFl4D1e0Wzvb
	 rqw7HONl5eGCaC+UJNmEowtJXAtuf8Ur94NT0aGuoPvjW+oAhXcNWTnUfb/mE7R7E1Gej
	 OyhjscVD2tgDFl04aGoL9pQTI37eD1V5SVPtcr1WfhzFFJon6DXlHNLklMzfZ75AZ/xKO
	 EqozFkwSk5pc/M8KI0pDZPWjF9Bh+TRaNlmNCIX9Y/P3aRfEUWeiuARScz8KBKLA5Hctu
	 qMDmsDqOBqpC1JQ7G8r2fdLZD3dvGEq7COSTxmtTRaVNhH+34knLwUy2uA9Yc3T8sgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267187;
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
	bh=jYTOl+hgeliPJP4dKkU7sRIuX8djzRyR+9SMSu7AXiI=;
	b=QenEw6a9PsZQ6Ad7uZ1LxEJxGgYxYhZg9D1egc30Z2DtcaazLJ3gAYPGwy2DkIM3pXzX
	 wKckL4gYZJxmH5FkeQ9N5oMxQCSgrKk390Ne+NDxvGpByzj2RkY3v+gYUygBJK/JMVMZv
	 UgdlFm7uJd33LWyJlXpYjPmnCknWUeMT/9JFJHeIyRk+eIIcbVjJ4MqNi8ITddFLD0WsP
	 3LmG8u4mLjWA+jArM8g+c10oe+bD/73pKWObZGVVt0SY/OOSVhx+BShWh1MwTxRh1rUvs
	 covAYbhdM4/2t09lnOX3njqFZ17dnQfVq0MqzZAAKUfQLOQBj0b+yzXp357ssEqlxAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=QotuaHUw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.32
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010032.outbound.protection.outlook.com [52.101.84.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482AA606A329
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 482AA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=QotuaHUw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CmvlET928lWSE0iIaL+z6trJJSZebpXhhA4+ul2fDS6iAfxrcl3RCbM2C6KNdc4Ie9BzZmZxlnAa9i8c29HvhqsnrpmWq7gNxH+MNyAwm6ugFRA7PIzNp4eG5s5dyq/V85FcifZBR35/g1yifoJkQXDhzmUT+CpmAEWXGM9AR5iMbD23Bkgyg7oyVKm5KrqZmqhJBNrsYvg1mzQWu5SLcRweesK6vWKIbmme6SvPX+l2Ivy3QPF9a0WWkIy5fBbf0e5DNZhij0cxdjYGIu4w2b+CcOh2XqwDYYSZbc+DEiN2+XtZZlkcffXPTqJJJl61AfFxgm9T59z4q7R8ODYx7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jYTOl+hgeliPJP4dKkU7sRIuX8djzRyR+9SMSu7AXiI=;
 b=X4aJKqp8csTQjdGI0GyZz74x7xL4zZbzQbiIpx8SaBXzyblu2x00vVAWictDyxq7NSi9kX2qJtW8ZL+m0dJgOJBws/h03EfDGBosfcPaWn3wauDAY82fb5onBF1bK1AcxRs0PuPmoYclJhHHSpUPP6cIk8XSU4dby/deduQl8CLXqCltjbfWLUMq6A2RiVd1iot4Cl9WSzhs0rWJ0vLzRX3UWQlNwqAknbJ4D8q2RX+bdOgLdMn1kT7ZIeddJRpnDHJTpIqLOuNlltgsBPfoeCCQaYMAK4fV1i8AKLgbGmFOO4caUAx2+RriSvgzF2/oTTH3yRw2UhXWJ59LAdq5JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jYTOl+hgeliPJP4dKkU7sRIuX8djzRyR+9SMSu7AXiI=;
 b=QotuaHUwHpwggE7AHhkAVBMTKfU8tzY0F+Ve38Pe+4/XxxYKt22rXsGSnAusAamiozS+Pi549R96bwjAAjV9YcxNpGqh79+cvMYGRaVRcuIz9+s4Ph+0EGYjY1FoS03uxZ5GlAKbHwTGOg0uB5lG/WP/o9wQCUEkUxSAdi9LRgsgweVF2EopzbY6stp0NCwdASW/t8OV++yhF/18g+suDv61N9IAPPTmKhJDcY8JeibYhduF7nuOYC1V4UjQ5cudR3ThZ5ZRYrmfN5UMzSCRj3jLVlT+HWT2lzYms/o0v+h3cfYHyGh8tq2OvdTOw34eBZJJvIok+OW7fT/vLPoeYg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB019273.eurprd04.prod.outlook.com
 (2603:10a6:290:d3::17) by GV1PR04MB9135.eurprd04.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 16:53:03 +0000
Received: from MI9PR04MB019273.eurprd04.prod.outlook.com
 ([fe80::263c:943a:dcb0:29d8]) by MI9PR04MB019273.eurprd04.prod.outlook.com
 ([fe80::263c:943a:dcb0:29d8%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 16:53:03 +0000
From: Ioana Ciornei <ioana.ciornei@nxp.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: chleroy@kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH net 2/3] dpaa2-eth: determine the needed headroom after skb_unclone_full()
Date: Mon, 14 Dec 2026 18:52:45 +0200
Message-Id: <20261214165246.4117056-3-ioana.ciornei@nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
References: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM9P193CA0019.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:20b:21e::24) To MI9PR04MB019273.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI9PR04MB019273:EE_|GV1PR04MB9135:EE_
X-MS-PublicTrafficType: Email
client-request-id: 497863d6-a108-413a-a4a6-995610465f37
request-id: a2f78e11-14c6-4d22-9d36-08df5a02b7ce
X-MS-Office365-Filtering-Correlation-Id: a2f78e11-14c6-4d22-9d36-08df5a02b7ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|56012099006|11063799006|261009223027099003|18002099003|22082099003|261022075727099003|261022105027099003|261028144727099003|261102123227099003|261021123027099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	HXgUuvMjGEElBSjx0IzB9KHbHDpU32HyKJ+DdzffYGeNK1suZ6GP/5510zbg6ScxfK879ACs9+gZ8hzo6V5cs7GlU3RJjn5fPts4SS7PFM5ErJntxPgtTxi8I5Z697REbDdP7SsUZhTj5QIGzPdJGmfCHSH67+PNgpL9j/RW9k0AiDJtBY5ry4VEaak7oxJcinIX7RtAd4aRTcoAUHI1MXuwF/O7wz5WMIQarvEkumOERmzru4rAc6ZOW5gt4u+fqMebkUUfPvYNtX2Hsm4Zqzt7HPF9EbRpyNecbbsLrDSp7R6tkVbvHEUwZuah4bqR6RN2tkvsnttKXEBUIQ2D8bskdCDZoWJaP+4w7THxyf23jKSc0isVsVEeJvJGsEYXeWEJ7dAz4z3UAX07IPqe22IVGK6rOIyE6/jSGlW+txD60alvpVBu5XBkBt7S1v+2c7gZxlylKdcSazRQLeQe28iMBG/8UrsIV+hRHDTHYfsV/4MMCyCAbMGO3LIm5vZJ3W3ZyuQXPw0vuHfc4gwo9eQCIab2Z3ioGJNq9IU7PgDWfo1aEunAW/etBSJ8DNzRxUks1u4dLWEkuSZVTavgnfH+NGtF9gIo3vDTTcYs5k3yBOyboX/2HbKoP3JK1HuHCmrDVEmM0bOAfWztnHVcJS8EKuflOICBr+HtPquwzSY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?iWiYWw/hJwQiZpZP9upCp5luPdfIr7D2nNr2LA3TEuQ8TqDiYz8jhPsSiwWo?=
 =?us-ascii?Q?m073mv0PQSSDTE8W0E9m3cK/8tRW5PMwv6jF9wEgN3GAuHsygQP0cmyfhG0P?=
 =?us-ascii?Q?K+SJpAW+LA+0GE9pG+i2CDavLWuxDk6DbwHN32+WeXYlIf1PF7RJbD8ZLCmn?=
 =?us-ascii?Q?MUHGbMtSt7wYPzXXqGJmC7zreopB5+bXOBCL/LpAZ6jwRXPuOVnF/g9bktZ2?=
 =?us-ascii?Q?eLU0ILESByb0mn2TypjNR+KNvcxmUyYvucqHDL6HYJ2nCweRLGllOalE1iyp?=
 =?us-ascii?Q?LgjMEAzB7YUTM7OpBWIpy6MeIBLb9qErr+iY5q66nyVDqdmacOBqdGGd9ZKK?=
 =?us-ascii?Q?+mpOv+GJTEPSYKBeQAO9WqX+PdhKBmyDSrHWBK0pCXUkfIqLTmUBYBakX2ft?=
 =?us-ascii?Q?qANvBCzbPWX6ZGmJjW/VO/Nwq4jT+HRh5L0BojM+XxuiNc9Nh+nOezPNPtYB?=
 =?us-ascii?Q?kg9YZlGPG8Pyc83UPuHbfFtakgfBU+HAFrM8Q7ljlmKvu25ZksJqJbJCKOJ7?=
 =?us-ascii?Q?NqC/cigPTmf5oYCikGTUmQhIkWwIK/iftp644RXSc6SGoGMPt0DzSpWtlqB5?=
 =?us-ascii?Q?lFqP6D58NOJHlGSopcN2y8MLJPJSgM0hGeAGcV4UrpGmq4TikhHXdsSieofr?=
 =?us-ascii?Q?QplgkN5Ft34Tdhb7ZW43llcorDc6qnnSzdEq25EPMso/5uhdtN505TMbCZ8Z?=
 =?us-ascii?Q?N8bv7NKMUySYgqJvH8BFOezri/LLAAHU1kqzU2NaMp7BGJ/1eM51Bwj8wQuO?=
 =?us-ascii?Q?ZI4pj54XDGmoDpOJ40fJcdxBiIFflziLA3WOpfDQS0Poa2aSvFjYIBjfFSak?=
 =?us-ascii?Q?iAwG9jdx9B6N6cYUVWq7c5Vap6ilo9JoTzKoSRJd2esKGo0ooGxgg/zdi8uv?=
 =?us-ascii?Q?L8wptoiHDH3TFnszy4RM303uXs+THWnMjvaq66E74g8uctpy2zRwvKoqNqhe?=
 =?us-ascii?Q?E6nHRmSixHPMtaWuh4y9SsDIf0fG9e4pAfIJRLiWamf3fs5T2AWhX9VjcbBK?=
 =?us-ascii?Q?T5GUsuPBwFKu5jdoDU/lDx7Oo/13R1eH4FK/DZKjPQX/3KVByDc9+YkHd+L2?=
 =?us-ascii?Q?bdoHnvK1ZojExPdiLYyiXsfOv3JOutLZ1BFrRvDw4gHxSt5PfQVitys25Bvo?=
 =?us-ascii?Q?Fw8GcCuojYs3hSOJ1BW4wIsNgrqfRGlp5cjygl4gPevj0fnVf8Qj8WbaiAuO?=
 =?us-ascii?Q?Ii3IRr5ai38oSaooYDwv9Q8ukRBrjRKzIURBsywhjzGY6RyzJ420O3W8BE5J?=
 =?us-ascii?Q?nNDEBTGFQ3Qcu88M7N+pzcVJNDNp5JWSHAlqp1iOAo1MszwXsO8NVvmiwaMu?=
 =?us-ascii?Q?DLhRbsj/Zz/BW/ggjCmSbWOiLz+A8r2vd56MD4momlNjMyNGO2hUTo4/PQQf?=
 =?us-ascii?Q?KuHsQwUxnolaXuuietK6gQLABufzwBcb8l2hDRUN210GQrkIoR6vtv88OIw5?=
 =?us-ascii?Q?Vs88mnVgTTM85axmsGA+dOKa/QuCCKWBSagGV3mP2KP7M8F2bxsrmScH04FU?=
 =?us-ascii?Q?NCEYrsZRCeiB4lkSBt4VH+ldc/gorD4onQ+qjbSZTONQvt0282obhwclpxsB?=
 =?us-ascii?Q?N91Pj2jkYOp68p8JOvi9BfnyyZCDq97qnU12fZTX1TRrjAuhWF79yXwzrIrt?=
 =?us-ascii?Q?FRfBwbBPyQyhfmqYqujabQX0P1Kv22ZTpqES88habk7PimkVrm+uJM16S44W?=
 =?us-ascii?Q?H+tTvkC4SWQpXwb7OfOFVfs85keOkfEFpl9Y9rs6ylAhQVyhdlQf5m6r+jUz?=
 =?us-ascii?Q?XL5aR1T1qA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2f78e11-14c6-4d22-9d36-08df5a02b7ce
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB019273.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:53:03.0603
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ihWv/eF2E7RcXCcVnNy705dyJekLUqnyp9rNvTHWsQJTWUSwy2thUJ8ZvVTFeGY5gCK7o7rRke/iKHaImDa19g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB9135

The headroom required on Tx depends on the skb: none for a non-linear
skb, which is sent as a S/G frame, and up to 256 bytes for a linear skb
which requests a hardware Tx timestamp.

__dpaa2_eth_tx() computes this value before calling skb_unclone_full(),
which turns a cloned non-linear skb into a linear one. In this case,
the headroom is checked against a stale value of 0 and the S/G fallback
is skipped. Then, dpaa2_eth_build_single_fd() fails with -ENOMEM and
the frame is dropped.

This can be seen with hardware timestamped TCP traffic, since TCP
transmits clones of non-linear skbs which have less than 256 bytes of
headroom.

The ordering problem was introduced by the blamed commit, but it only
became visible with commit 859f998ec5c7 ("staging: fsl-dpaa2/eth: Add
support for hardware timestamping"), which added the 128 bytes hardware
annotation area to the headroom required for timestamped frames. Before
that, a linear skb only needed 64 bytes of headroom, which any skb
coming from the stack has.

Fix this by determining the needed headroom only after
skb_unclone_full().

Fixes: 18c21467b216 ("staging: fsl-dpaa2/eth: Compute needed headroom per frame")
Signed-off-by: Ioana Ciornei <ioana.ciornei@nxp.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index bb3c55d84d89..4bafd95a6f8e 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -1413,8 +1413,6 @@ static netdev_tx_t __dpaa2_eth_tx(struct sk_buff *skb,
 	percpu_extras = this_cpu_ptr(priv->percpu_extras);
 	fd = (this_cpu_ptr(priv->fd))->array;
 
-	needed_headroom = dpaa2_eth_needed_headroom(skb);
-
 	/* We'll be holding a back-reference to the skb until Tx Confirmation;
 	 * we don't want that overwritten by a concurrent Tx with a cloned skb.
 	 */
@@ -1425,6 +1423,8 @@ static netdev_tx_t __dpaa2_eth_tx(struct sk_buff *skb,
 		return NETDEV_TX_OK;
 	}
 
+	needed_headroom = dpaa2_eth_needed_headroom(skb);
+
 	/* Setup the FD fields */
 
 	if (skb_is_gso(skb)) {
-- 
2.25.1

