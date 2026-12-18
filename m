Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797595138;
	b=Gdv+nCslc53mgPWGVS5JN2wNJ3Zc4vm3i5tWMqrDdRA2gBxqNTBQsXTHL8r7bBk68rbR
	 GbOC3rT2dePKh+JbXWg/s42Ulp3eS8pgQJKqWaRcr9yVwUvnoMjIl8KFNFkLOsbyI3uFU
	 zjAXgBDVq5iANrePLC3jt5BtqFBOdrYBrOIYZCD8VmxaFHudq2zQa7i/6oxr7tZS5KOan
	 bgQy7IKU2lEGe91+CalkLz27iD0vmPNEMo8yoeSUZWb1CQTRRdX2aLzxlJQLK53pfWfcv
	 LdEDndd4tnoBW1MYjODxC9Apt0VdvmBKuvinAJi6RHd1/d6qKRQo5YdnGmOhiA7hs9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595138;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=3Kt+GQ3/CfcmTr4CZWeTGFtSSbgZuKhlNP5g/JlqKwE=;
	b=agcVDhCAXWcS3LTbClfjyf/n7dt4kGcCz/iw4p5S5YALIxdvG6b10W8c/QpTVwfZbGtU
	 HwtxEDxjolwmhx0zNqavCDseW5Bd2F16euaKr0Hwt1fQa0kf+VULg9CaruIlkQ7xpBNwx
	 reGzTbWKY9X8nsOVIdM5nKjxEfYsGOLVin2iGV0RColpok3lOyoRBlBUzDkuXaNlCyKAR
	 F/cAG0CAaLMK1rQdZwlfg5cV1Zeauc5z6bTYMhru+ZShATmFXDEjmS8GlrH2jzHn+P3kA
	 I4tyHG7iiSnV859VfL/kxnUR28et/dqiEh884OZIcNY5sP6CPSOodUH1zJgQJBovPNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=GfyE4xqj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.67
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19011067.outbound.protection.outlook.com [52.103.23.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283CD606A685
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 283CD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=GfyE4xqj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ETkFoiuTHgzH+UfYV2hnDV7Lv5M+oH2D2tBZuWoxhsV+7xRPSNDRDILfhlwn2yNS/Br9l4uAUEmDXRmQg6qv2rJfD8wpoeK6vVE97Tj8TN6aBcqSavZ4ijikCo8Qy42OD79zdBO//KMoqg8Tz4tPziPDHA6FEHoA552rBb1WiB5SmY8bj+KugKwb3byYmSQyv8u0SE1R2rz3GAdjn3lpxgD/vRMfbRL8ANEujhXTQgtGBnBfekck5yd+8we+oTMfNwmwtTzQgSvjIq9YTsfBtLe8f9x/3sPvss6nx1E6tR8W4Q94Vd/nJz89oFJTJbwj7ptt3BJ6BLJDxB6BAnY0EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=3Kt+GQ3/CfcmTr4CZWeTGFtSSbgZuKhlNP5g/JlqKwE=;
 b=u+h0lrilkwpl5WXp1SBYOItsTUfKRyWY5bSrHI/MZieCWEMlYKoO/M6y6mqrKA6gGcpPXdWVDtqimNKxdJJY0PjeqdKo4HUopozycGHwMMarc5B5INo+X2ZYR+KddCnCWS5MZrnstg/WqzLNjcZIGNz2sCbXhUivxLaEdkA4jZZU7n7k6FMrjMb63QWtCML2j2mPlGmNzDCOIiMdYl1k9a6nYlmjCXASUy2fdsxLi8XkOlTzKjOlFb+8UdWDRpHHRjpR4ffAD1vUE7/vYXJWRU9N7Nui5HnNwrJGTFy/U51uR6eIkKBhN26S0LHLD664Gu1wQB7+MjJ+CMUHlrJQzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3Kt+GQ3/CfcmTr4CZWeTGFtSSbgZuKhlNP5g/JlqKwE=;
 b=GfyE4xqj0PhDxoDzgyZPHN151fhbmdBd68Z8wYHpLR71PgUZjPt3ndtJ/jkZmUD+izKyd0OlTVI0GWEu1nzEb/5A/xXvPuifvtwNeaXJoKBFjHQtQ2jaxXhLSIE4WCRIlqkIAcgKN1YOyr2wjZa1qR7uhLumhHlGWj1mv7H3qEu9DPEL5Z+b951Em5gOQ9cyn6YdLbS0qTj9nbAlH911mFUxGfipKr9/utYwVJyf5XwtZiJ0MwEQawuw41JDy9X6mxVyJZOXUGpJzLCx91KIl2YTcnhZFp0FpCyIZLQZizZAc0eVPwe9fpfjJn6BUkTAtaYZRHJtrbuyGskI8iGQTw==
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846) by LV2PR05MB999320.namprd05.prod.outlook.com
 (2603:10b6:408:419::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:58:55 +0000
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb]) by LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb%8]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 11:58:55 +0000
From: Roi L <roeilev321_@outlook.com>
To: netdev@vger.kernel.org
Cc: Roi L <roeilev321_@outlook.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Hyunjung Ko <hj351016@gmail.com>
Subject: [PATCH net-next] net: ethernet: enc28j60: use eth_prepare_mac_addr_change in set_mac_address
Date: Fri, 18 Dec 2026 13:58:43 +0200
Message-ID:
 <LV4PPF63A47B47ABF2C1A42583781CEB9C0DD5C2@LV4PPF63A47B47A.namprd05.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0028.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::10) To LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846)
X-Microsoft-Original-Message-ID:
 <20261218115845.24205-1-roeilev321_@outlook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV4PPF63A47B47A:EE_|LV2PR05MB999320:EE_
X-MS-Office365-Filtering-Correlation-Id: 42d27b2b-d295-4594-0e07-08df5cfe4a58
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|8060799015|16041099003|260925184616899003|4140399003|25010399006|15080799012|24021099003|12121999013|5072599009|23021999003|5062599005|41001999006|53005399003|40105399003|26104999009|440099028|3412199025|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?VAlGxv///woZ07BQIdMHYxrG+6RQwgB7MA7g/kYWmJF9w5mhAy/0xmy4L3eH?=
 =?us-ascii?Q?Q5WpSfelIvRHvzUqgeJhZQukNUdpqOeQIkj9Sp4qzjkaass27/38PBCu9Dap?=
 =?us-ascii?Q?vggruir5bUTnZw0xJv3IIZtxilzlQCvRJp6XjSZCt7WqZIl3/7FseEJu/o8k?=
 =?us-ascii?Q?COHD9RCx4JMIbfsGrd4OMoaDOrH92+WUp9/FLiOaDk8QNpYlw9km7dNGu7u3?=
 =?us-ascii?Q?oD9ir0TUiNjtP691vYsGdr1xGACvnl65NIE4L9zof0jIi7X+T9P6Bx5NFtJ+?=
 =?us-ascii?Q?BipHKTrLlZ/vFmT9YwrePR9vraF4CyxkTZaiDGkroVQfKQrx6v9EQpURwUSy?=
 =?us-ascii?Q?m0QD6j+UjdP8D/+9X3WllukhGoN8dkrd52oMyGXy/ozQVBGQnjZ43bJssOiH?=
 =?us-ascii?Q?lZM0+8NI4fzZVfyFgwQPKCk/SF5tz9vo2x4rb8JJ6fRj8lzqLMUGJ2FKz3uZ?=
 =?us-ascii?Q?eFnB84mybggHfn3eIVsahEt3T8mu3y7BM8QYfexM31YVjqYDqFWvd0JO3oap?=
 =?us-ascii?Q?tgBz8O/txxzHWGP9DKm8oA4Y1zhjqw/tlGeF0WGmbdYNWKa6NWIv3qJJQoTF?=
 =?us-ascii?Q?JFY8hXdRhM7w9bsZ2JUcVRLPQUTSLUwCDu6GnECikf2nb1sDDm32YXDjzTUE?=
 =?us-ascii?Q?hkP7BGc4PzQMGfFLdeSefgFJiTi0LzsR7uLIm3hqA2VLwmqQOJji8mBOvjas?=
 =?us-ascii?Q?QjWwP4IsuRL+9F3NaqdTOtaAWpxQR4JfxmYqNE8LVM/HHvhIMdE68fEaFcO1?=
 =?us-ascii?Q?lLNdxT2M7/nWU/vLqE2HPw2ss89tJXwsqdJbbc8MUk1oNguZSU0V7klJEt/s?=
 =?us-ascii?Q?UP2TWfZjGX6NTdScYea6p57fIM0MK/vOdsEA6HoD9SK4XOz7zUzJQVVolVda?=
 =?us-ascii?Q?QlOgZ6FKpw+p98otchvMXjhpuebzxc9gb4GCqZBf8sDJCN6n5kDJym/3motl?=
 =?us-ascii?Q?K4N6eW66Op/LMa4J7EDZUArY1FY4sO/TtrZw4bC7+VUc4tLWqdrg5Q8LDOHP?=
 =?us-ascii?Q?ZjstirQZ3z0/WvEe5F5Nk9eq37YD8mJhpjIgIgZf00xRlu9RAkMwtR0sxOA0?=
 =?us-ascii?Q?+Z6NVPDyf5qBEQEPUnbx04PH1ASs1g=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tc/uu4ciHkwYjXw0hte2Kpe/C7hyMsemhSWKnZP+QFbuUMbTcLpeJzZsHUK2?=
 =?us-ascii?Q?qdI6gW+vOo71sA68dqkMyjCZS9QKEXVK/gcXyHXjNvkr7VSPI7ykDAFLt75L?=
 =?us-ascii?Q?lS4JcMElnmSEfPJ7Md9ucPLmAzM0Rmj+aJs/tVzk2+wSQT1foxhBEgFMS7ca?=
 =?us-ascii?Q?4xZhluW63G592JoBOOqMTJvQhINhvd+iNDqLz16ysW8pbzK6IfwWNqiteKWp?=
 =?us-ascii?Q?4yEKwNx/Xtr2A3Ki7hR0GDh5c1f94EFO/wqjY72MoSQxZHVnPRzuusYHxaMc?=
 =?us-ascii?Q?YJzmVXyoWnTobDsgjG8FTW9xceOm6BJhCi5WaR1zqGlgTjroQ+lzlBJ9Dn9r?=
 =?us-ascii?Q?iKK5DkurRxsDqXQ205msAyM2BxYHyHbGJhn6D+rQpgYI6eix0sQYBUWxeOW1?=
 =?us-ascii?Q?RrlLw1XKnD2FwHbRivvRHqPfupVHyEaa8s4mrSKOjkm9FrVqs0tRbIiAonRG?=
 =?us-ascii?Q?GJbgpmAAJOdsvj1R+AxveRfrhIRkFc7gOsomMQP+7hZTQIhl2nLQGCKQ8axK?=
 =?us-ascii?Q?MLHH06Ttl3Tu8dPssvQ9UioiQW6nOrwJrAW73kYVdDzeVb6oRdYG7jhlOimm?=
 =?us-ascii?Q?ldxV2CCr//sMhazyXFQ6gPiBmUUPRAPTAJcqiTaZeAYr6A8do2yWBZ8RDU5v?=
 =?us-ascii?Q?CJdtWB02O17vGYCpe3KRvkyZeigOqJJZ/Y4BmUW68f27by13rwhUFnc+J86Z?=
 =?us-ascii?Q?8FFjldKLtKBJ7ZQ040OwWzjvDRVu06WbGokMc0vpVjtOQ9hCnBkMAH0GMXCl?=
 =?us-ascii?Q?XkoAI3CPm3JRF+cE5Ag60pW8McTl7b3y0K0mn5jxRVDXas9xDqV+WG1QqMsG?=
 =?us-ascii?Q?q0Yakdecdi0kstteOGhuy3RCGFkamk7oDhDl+yyNdTAGWrJ09jtPQL0/Z4je?=
 =?us-ascii?Q?UTNtn/eiyCMzkVeFYfA3YpMjvkDf5HmKKbzgbAgGhJwJFm6PwBp+ymvwghmc?=
 =?us-ascii?Q?Bmf+VWVXq1mYg8RaSr+eZKp/iqMf4AHC2g1m7lSpAazASoCI5xssKAN1pZdn?=
 =?us-ascii?Q?EJfJAHr/q7NoutWGLqUAUhyDXi/tU6IjcjiisXfRUaQrTsQOSpZ/uB1LSbhW?=
 =?us-ascii?Q?6c8emCL/5yCkFLs7Cn6DNpur9MypFt4SFysjo8rAzz06IEgT0LW3EqNGlWFn?=
 =?us-ascii?Q?ZxUhy7MSjuSSXxKOvCBj+4zZ2xDA1LfZtLug5YJgpwjXV/Bk6DStYrd+51O4?=
 =?us-ascii?Q?aFpDv/fUoPnM85+Oc0+xSCH8QUyh8PmIIGJijRp0LbQQCOyLcBf+Tj7/+z4C?=
 =?us-ascii?Q?QwDXMQLLmhvtJmgSkXHO271Bxb9nU580IjxWNk6LK1pH4w6dAVWU9yyGTuLA?=
 =?us-ascii?Q?PSAVf/UxJVWgP8QtBCJcWioECR6TEbhuzIaTEz3OSfWNt/BQeple69fsE9VK?=
 =?us-ascii?Q?UMRIWyIM3VXxzLc7BOHv0HKmnV+CWxCY1Yxj+TP0mE1bftwndwV29DFBLft/?=
 =?us-ascii?Q?QSeZBdbzykaFZ9G8Jfx0HqhxIvgcLm/4?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 42d27b2b-d295-4594-0e07-08df5cfe4a58
X-MS-Exchange-CrossTenant-AuthSource: LV4PPF63A47B47A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:58:55.3209
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR05MB999320

use eth_prepare_mac_addr_change helper instead of the checks done in
enc28j60_set_mac_address. It also adds an additional check on the
IFF_LIVE_ADDR_CHANGE flag, which currently the driver does not.

Signed-off-by: Roi L <roeilev321_@outlook.com>
---
 drivers/net/ethernet/microchip/enc28j60.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/microchip/enc28j60.c b/drivers/net/ethernet/microchip/enc28j60.c
index 5266912fbfa4..d9d029500a3c 100644
--- a/drivers/net/ethernet/microchip/enc28j60.c
+++ b/drivers/net/ethernet/microchip/enc28j60.c
@@ -510,11 +510,11 @@ static int enc28j60_set_hw_macaddr(struct net_device *ndev)
 static int enc28j60_set_mac_address(struct net_device *dev, void *addr)
 {
 	struct sockaddr *address = addr;
+	int ret;
 
-	if (netif_running(dev))
-		return -EBUSY;
-	if (!is_valid_ether_addr(address->sa_data))
-		return -EADDRNOTAVAIL;
+	ret = eth_prepare_mac_addr_change(dev, addr);
+	if (ret)
+		return ret;
 
 	eth_hw_addr_set(dev, address->sa_data);
 	return enc28j60_set_hw_macaddr(dev);
-- 
2.56.1

