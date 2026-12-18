Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612801;
	b=5cFW54OqrXr0nF/0kEExMtxd4BxD/y/HU2ilAPNdEp1kyqIA8NIi2Yst1VNKcmW9HKqI
	 fwNVvcNK5CW2Xzy/c0wdbyao/LqzyCcB5gOnRjoYDW7HT3L7yBIar+fiZ4x7xqSRD9yd7
	 Baf34l3nIaWKLRG4oAsEUewfUBm1pdjJ13mTO+pYSp9V8NurBdcozIRPPO+cSzIlljwdP
	 54nLJHma+kMe6+OxC08p/4hqVomvMxOUxp9+2eDxYXuDO7uez4Fj6bCbqHu/f7MKjj+sh
	 8C9kbOX+hdoAmCbRRf/hYIwOpR/38+gHScssxcRva3Ka6DE/HMR6tUc2yEGNrrJRYBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612801;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=SKPG6+aQ1KweUl23jlVceuqYBAb/FAbVeLGGz+vf56o=;
	b=GW2JmrqgOt7Q+lXGfwIoJQNOYdWfRQKb5QlURFKqlCgymdGgkUdZkXwh/NwWHTb9DjAw
	 xckiv38MT3BVVxr6sh4fQmsE0zJTtu7FFzpsWHJ2xGuXxkqrXO7n4IZgQNYSjKjyK4RUP
	 QmpjfmOy7TzxbvSb/zpkpnI1vQELuD3dNvtYa8h7qmRmSZzpEM+OkIjsZG8kTYfaPspeZ
	 v6y1xvnViiYkE6hoo5sY0FI27sSEep2mAvmZpMVLtCXvN71KU4c1PJtKf8wxIRbXPb5Aq
	 w8v+4U2a5ImXPA4xvOtt0VsI3olX+gKPrNNR3kLwnNtI/l88Icc2q9nlYghlYQBjmhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=niYQIUK0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.53
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azolkn19012053.outbound.protection.outlook.com [52.103.10.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBEE606A339
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBEE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=niYQIUK0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t64Y/aRPiz2LOhW0PkF4suAOq7yXPBWsHNrf27I7h2zJ+2cKtJoGfA2LDugyk8OJdX6ZSbMBiVX5+MKTq+TYp4zCxjHfwdSPobNZBtL7A9hX/ZtjR97kouUrkpMqY+cw+ptiW/JU7ZItWakOQmB1GeRJIbCQs7A/T0aJn5bwzNhKdKSYG6h98qhFcYArpzMx8ccW1dCRE8giqJlpdgmzFVYXruKTJpvpBeYn5FrSjiQFB5Lp7/UwdqRBFbAtuX6R5Ura5i3Ly13rr2yV0R+Jodd1GZ8NNG23DoYqz5f/Cg/I4rcMVRl0jumEtYhDgbPXoPExf/+0pmVic+7pBv4cUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=SKPG6+aQ1KweUl23jlVceuqYBAb/FAbVeLGGz+vf56o=;
 b=IT2+D7UAoBC14EV87IWZ5e0osIs6uuAdmMHJJo5EnGq4WWK3Kp+9r5vNZC1j5yk7YzuOKrn3arv1u11a99rxSnUDQXi6kupEf3kF7Z0WbqQFRj4yqCozw8oyycfxBg2idZPt5I2ERW6P2oI8SS3QfOi0ZPi+4yVJ1Xhtwu6E1rctIu3EpCrww5wH9bsCQNPxrl9TGKqnClqRKZqwhl42GIQrO/GzkbU4p6AsiEu5BnRVyEl0M8QFUw6ghEst0XHkJ8hu9vp9ASuEHs1VyrICiwRLpkc78dtoBnxAWlAlg3bptzUNuUjlD8IwyvOdls4WJ1i16LS3hXAc277TEUTjPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SKPG6+aQ1KweUl23jlVceuqYBAb/FAbVeLGGz+vf56o=;
 b=niYQIUK0wQdInEQDDevz8Z+nZhg6evxi/P05a7oGzfbrqybA9eqcbGFBOplex5lVwWD44bec700eXtCahZqgaRXB7b5RmloCVmb00DXaX7cRH08GnNy2TJUDP5c8bK9dNwd/ODk2NvzqdxuCtXGNvbArcdFBMgp7QQnAk+D8TfZTOgCeeRQFM+hnSoxWifMz/krSFk5FG4FFs/+SstqmZqj0II6D3g/XDuZpw3DupEY5Ngpp5wm9JcHBC24ZpgmVBkGLNDEzLaCXCLDtNdFz27OCHt04zZO6yK65He/P0+8XgFtli3NJi2fevQqT7Xz4bGUDPj5HAGXW7/tdawn2aw==
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846) by SJ0PR05MB7609.namprd05.prod.outlook.com
 (2603:10b6:a03:2ab::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 16:53:18 +0000
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb]) by LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb%8]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 16:53:18 +0000
From: Roi L <roeilev321_@outlook.com>
To: netdev@vger.kernel.org
Cc: Roi L <roeilev321_@outlook.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Hyunjung Ko <hj351016@gmail.com>
Subject: [PATCH net-next v2] net: ethernet: enc28j60: use eth_mac_addr in set_mac_address
Date: Fri, 18 Dec 2026 18:52:55 +0200
Message-ID:
 <LV4PPF63A47B47A22FF1607BE124B335C62DD5C2@LV4PPF63A47B47A.namprd05.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <LV4PPF63A47B47ABF2C1A42583781CEB9C0DD5C2@LV4PPF63A47B47A.namprd05.prod.outlook.com>
References: <LV4PPF63A47B47ABF2C1A42583781CEB9C0DD5C2@LV4PPF63A47B47A.namprd05.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0014.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:5::8)
 To LV4PPF63A47B47A.namprd05.prod.outlook.com (2603:10b6:40f:fc02::846)
X-Microsoft-Original-Message-ID:
 <20261218165257.5263-1-roeilev321_@outlook.com>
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
X-MS-TrafficTypeDiagnostic: LV4PPF63A47B47A:EE_|SJ0PR05MB7609:EE_
X-MS-Office365-Filtering-Correlation-Id: e9c2925b-21a2-4bf8-be96-08df5d276a3d
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|41001999006|19110799012|8060799015|25010399006|51005399006|24021099003|15080799012|23021999003|260925184616899003|26104999009|440099028|3412199025|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?pJaz1EzTsIjdciIIhxbVGbcdtZDxq14eyQk7H88SWxpqirNZftemr6iqkASc?=
 =?us-ascii?Q?5gKWhZqUXixz6gqDxiqF46MVYKuTYen+/mvK+9EnZ0DceVLds6uwy/G36IQH?=
 =?us-ascii?Q?2cwnnap5+/rr7flg4QtCxa6EpFIUU4pn5BnuGzpsVR3Ts3ySuia7G3v9vZkU?=
 =?us-ascii?Q?OM9+cqiW+NKZyv+5353HR7z1gmJIK+v6ZqOTwXGkjnni/LEfCEv6/wuaxI83?=
 =?us-ascii?Q?Yu+UHfIceOBeGnj+4cKaDVr9pgiXePD1stZwP/528GLRVgtbfY2pnJ/5MVyY?=
 =?us-ascii?Q?KjM3UYJtXCkD/m2k+qhluawtj3e4Zdl+9gePvjiiXzy8Bsj9g8k7GdcpkMCW?=
 =?us-ascii?Q?RU08G6hDFMtN3G40zOu88G5g9K59VItvLgq1TcEbmePjBGyu9ZM2bbQKUhM0?=
 =?us-ascii?Q?Fj15a1f5fcFmmxyWTJYvW1zVwcuym49LsnY6Vk/DQkQemkICwoDRMf+/8Gbj?=
 =?us-ascii?Q?98S1HknxvTJCxiCFw8mCvlxWvy9yFIXx6mkT4b0Pm393JmKTUQHVHk0BPUP6?=
 =?us-ascii?Q?WD97XRSsAwFr/wcRoP8s6edrFpgKwPbq8OSayHZN1tQj+zAE9s0xTdLWaIaz?=
 =?us-ascii?Q?VRj/XAiBFZtzpRYuiNbnlqgRLi9AhSjE+VGt+nkE7DOY69H3mcJBnhY/1zLr?=
 =?us-ascii?Q?2eWKCiVmB0YzaYsIFFAcOl3viCmks0nnPhacIvS9jzePWmgSDAN+XCeA1MYk?=
 =?us-ascii?Q?cob8sAAMgsj1hUk4xJFuTgyb6Zrc87pdOi0Tw9tJVGnSUhyD0ej3AXpnlBXt?=
 =?us-ascii?Q?5xO54xtfNpRa9m/NbzTgg2l5cIsMXzkLZUzmo7QsMqwboatjDDzqzyaSFW0o?=
 =?us-ascii?Q?1syhx5M535bjQQYNk74uEW3x2Q2FFOhvLN+7NAjQpuDtTEGHU35KzoADr+Ch?=
 =?us-ascii?Q?aj1IuSr24TXTtFyweiQmkaCBV88NolcHWmUpOU1sS1Ad6LNLz+WBZn80YPaE?=
 =?us-ascii?Q?OsnVbuT1KSygP6Yk8kmfe7wmfUgP6mXBXacZLpxbW1ds/kd5QpiZAryhqaUo?=
 =?us-ascii?Q?3m8b?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?sfHXwlngQPMBhMSRJBSMjYYcH3hX24hm55TsLXz9hB9M/JaLS74bxdrjTBDy?=
 =?us-ascii?Q?hBWWrPDOOlMLwFxqTwGgRm1HC1T1gMA10CSMu5bYoi9sB33tTYfJUswpFJik?=
 =?us-ascii?Q?RZsvn4BsujRAX5kqpBN01HLA8We60wgKJFIhTdovIUGiLxOJRHnab38C6Rj3?=
 =?us-ascii?Q?SY83uvx1JawcF+CD0xZsgOAaOeZ4n/N0qpUtUXWRPprTJ/QwCLBLJH42xjN5?=
 =?us-ascii?Q?4FZkky5Zzksc2XKa2iEtUsu2PO64W+7VMuqhVmOrsmURjJmpbIShje50akRn?=
 =?us-ascii?Q?IzXWm47f3eHy+rYejGW85JXHNimABK+Lc0NADtGcBs+o1U5K/6wbbyt6do8M?=
 =?us-ascii?Q?HDmqXrhVJpnudiz6YCbiCKpSIvlq/928ZK3Mwf4Bimz1AjQ5bPxp1s0UOP9a?=
 =?us-ascii?Q?idOw+dUgQhsl7v0pEGs966Owq86LcOWRoJ1HG8scXxOZLYI1YBybm3fgUpg/?=
 =?us-ascii?Q?pzt4vD4w4/B2+aHOQwAbpVwhAZR3em54TTi/ulZ9OZ4xism2JlPSoo4ga8hZ?=
 =?us-ascii?Q?qvKMNlPLZ6IngRWYWnCbPAYWXVAbN635YrQORCVGH/H1MIcfjqqhew7p82E1?=
 =?us-ascii?Q?0WuKbRtdSlJoVOkeDjLDxBWgpvo0LC5eG8kW4BAoOFmWRg6vYeohbQban4Sr?=
 =?us-ascii?Q?C6O9WLKdL4CPLkEzD1wlrA/KTKUSVdUk6ezlXZuDH0liBtm9OBr51kEyn2uf?=
 =?us-ascii?Q?gmYGeS1PM2FJkGKTMtmlfmqbpFPXvQGtcjhX0ry9V6fHASGFpScwO3s7uJRM?=
 =?us-ascii?Q?GC8CfdldyZdm0TCeu4q2nqe53lXyPLEDaMhkdScS+orZeCmXTa3w1KtOS7QV?=
 =?us-ascii?Q?7nW7Px9XImy6CLK43pBrutx0ijG2QpHbKmwZ9pu2sQKt6g4mFa3Uh11mMFIL?=
 =?us-ascii?Q?6M3cpWZ1eqavQ7mdmr+E7SxJyF+Nq3SwozmoNwcaDWGFXCOZTAGpPALmzbBl?=
 =?us-ascii?Q?BZ/LbwxvL6FNkcDExqQuTrcI0lZssEiUl+jbc6OBy1DX6ASmkw7m1sVX3L8x?=
 =?us-ascii?Q?yy9SqKfGHPeesS9a9A4zUtPljxBtsneW371IC6qg+d7gZP5sI9N9/K67qBcG?=
 =?us-ascii?Q?xPVFi13s49vTW61Bv3VE1SBCqs9HbiRH4OoU7EkaxyZWPvFLIDRRTKGVvJdb?=
 =?us-ascii?Q?8jxEpvQG3OqTId6GQqj3wuSNmiisB+aL3agzzWsRV6I3yDLJVUAFDBRHw00W?=
 =?us-ascii?Q?Vz1gk1gJNviXsT+wremtZFtQM2cD7waQ+tzI/5gMWmX8NXZZ6EdH9yiEh+cF?=
 =?us-ascii?Q?0GtaYQo3VoNn2m4891XyHimgWYMK+t24DRPtjfXnZkWQwVdAyK91hZxQRMz8?=
 =?us-ascii?Q?mVPJI9cu5GuaJL1MwfY5hgmWk2jPe+TYSKtyUv8Wvlv6WZm3SNdtmg79TiZb?=
 =?us-ascii?Q?Hl0EEHbooTpv5HFwc0p8KxI6RrlwvGmTsZom1kdepCiwO815dapT+n9gvH6/?=
 =?us-ascii?Q?fV440GaOUwrNNStf/b5MmK1LetZQF169?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e9c2925b-21a2-4bf8-be96-08df5d276a3d
X-MS-Exchange-CrossTenant-AuthSource: LV4PPF63A47B47A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:53:18.1272
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR05MB7609

Actually use eth_mac_addr as it's a wraparound of both operations of checking the
address via eth_prepare_mac_addr_change and setting the hardware address
via eth_commit_mac_addr_change.

Signed-off-by: Roi L <roeilev321_@outlook.com>
---
 drivers/net/ethernet/microchip/enc28j60.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/microchip/enc28j60.c b/drivers/net/ethernet/microchip/enc28j60.c
index 5266912fbfa4..f9ecb590aa70 100644
--- a/drivers/net/ethernet/microchip/enc28j60.c
+++ b/drivers/net/ethernet/microchip/enc28j60.c
@@ -509,14 +509,11 @@ static int enc28j60_set_hw_macaddr(struct net_device *ndev)
  */
 static int enc28j60_set_mac_address(struct net_device *dev, void *addr)
 {
-	struct sockaddr *address = addr;
-
-	if (netif_running(dev))
-		return -EBUSY;
-	if (!is_valid_ether_addr(address->sa_data))
-		return -EADDRNOTAVAIL;
+	int ret;
 
-	eth_hw_addr_set(dev, address->sa_data);
+	ret = eth_mac_addr(dev, addr);
+	if (ret)
+		return ret;
 	return enc28j60_set_hw_macaddr(dev);
 }
 
-- 
2.56.1

