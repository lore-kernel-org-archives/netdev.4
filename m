Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568082;
	b=XQmsKDe3NFCmm9vmzwOYI1Zt3O1EKR/5J0OxzML/dx/j43QB0VXBCge6III/amvV+LUP
	 H31ci5+PbyR5t7/WlWAddekBbgOVQpOlTWXgPwo86ExvnhMAHpNBduly/20wYsfI5yzb8
	 KmlAWEjSRO/oVxXs27Bk4KbjR920Ys/zuYJCWAFysjiuPeX3okWEQsEwxSY/rogXzg3to
	 6Pj4NR04dVlT7j27cRDDTSZ0EczZ3xd+03TEg/bLZva7/Mj7GBwf0D8ZEHyYDNwFa++mU
	 9XpP0ibO2XKxMYrwgCXRcue9Z/o3TK4byb7WxvdUsRFBv6YIn4kqhxK+tQ7/9DeXTKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568082;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QZmMQgX8ShjscX6A7iS+XVt0YIRA9svPAxHE8QJOgpI=;
	b=5Hx8TmWJ1WBWX8tS5G/wawWUE4gLcgP/F8VQyGHuHuXcV4KLmJ2Zs24nL7k1oI97lerP
	 s+i6Sc57V+dXeDNQtpZUL8bPXiMYXNMav98NHHSrtAh+wbw3PXJF5f/oBSSAZA7Q1Cyhx
	 iONLIEcJ3Sq6AqvGux9IE4IUdtktRgEifJep09jdy8PDOgrdHPoeVtLo1SlON61GR5mDC
	 y+d8ZtA2Ur5/HVjRddGGSP+Rm4MbhhU4yfZT00uavhRE50lWII8wN4Xx8pcJyVU2mWrlm
	 Uv9vh0Q0yr6uM6yaHT9gJ1bsJQDU8K2pavcY3KijKAPBDndNRgnt50vJE5u/6MP9Oiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=EgY2uKxd;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8102606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8102606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=EgY2uKxd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797568070; bh=QZmMQgX8ShjscX6A7iS+XVt0YIRA9svPAxHE8QJOgpI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EgY2uKxdegGR3mqNYgpKUF9LaUwEvlFa7dNqkK6baiVp4UJKBIiQD/2aNwkZCBmgA
	 b6ladvAGnh070IVfgiDpsLdnTsdJ0VC2LbVEsbcLft7YPEoyj+ir8u2pNIKEfRCLio
	 2tucIa/PTJ0WfWwFaMQbtT1YP6gSfmqV0PJ6Uo7M=
Received: from LAPTOP-A8STVENV ([39.170.111.4])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 6EA25646; Fri, 18 Dec 2026 12:27:42 +0800
X-QQ-mid: xmsmtpt1797568068tpyx7mf3r
Message-ID: <tencent_7B97D97CE5AEAEBD28118A7375A5DB5BC907@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9XXowwx26wj0SlH0GSETgIw7TDCbbbJiHdF6+vzQaSymlMN4CdWv
	 wHdtsBAr6CDL3GocF/8j+AS35HqZe4PTeDCcvvivwKN2V5xeChv5UFYDTFz8N/Sh3yRVfTepBYrW
	 lPdUtWJ4qHAQXfE8tA7Fi3ieiRIV0/jUsskDy2NN9pRt5/0dLH2bVQUilB88zCQpiVBHRn2DbxV7
	 L+wBQtiGZI9Ls5L/6RFWPCDaja0R7WMbzUfh5c05SU3COUVweBpazYOj9rk8E/p7caDYxujPiHYm
	 i5e+ptButcdllSY9KZKKk/s7YZWUQDwC6WA5n9zjc5g0716YpzNggHP/ISMy4mFvI5DCwn9DscDg
	 Uz/mb9Xbh0u23/fgeSJMl3EK6wSnpiEgrzN7JXAkjinlKUx0lGOMJRFGvpQS3daMcHpUiDaOih4Y
	 1r7OD/7J/ifOY4TPHxfEc/ARBPCWk8ur82tXZnqxlkXYsssFhaVTQvreVgpim7qeYfK1pVut9hT6
	 e59EShHYyo/jInJaKdeq2vF44kog9nvGX1HBtlNi8nw9mttuPLIWFt95x/+CUj4f8UId0RV01Iye
	 J9vrqsEk+klltYCv07M405AlSZCe6RmW/PnIygoIJM+GWPZ/6Jnr8jeCcbEJuUvv83Uv+bQAXrgg
	 SROJGltEiYR0t3aSywmGli5LlyiiJlSKigyBZb31jjx3Dc+QMYc+nUts7zcFUUJREtbbdWpOWGRC
	 tWO0aazBLccahqiXXyRu9yv0/tYXtKqxNzmyTZht+WqaRjvIOrLa3CIHlW2VwtK/AFxPZHpe56zd
	 xBwlAXcrQJ46krEFr73z0CL5zJFNzLMhpY1kk91lik/erygNaNc6CDTuLTZtjVwBPXMKg/d7zygn
	 ZwbQSTjuDN6pW1T9oXjs7S8dB80v2loj0RCpxUjpRjSwblJFj6l5kOPXjLGuTO97k0CIzmz1BmQH
	 C9Lm8NnHHqfD5+t1IxFgGgQtUtCt8CSdTUMpbzbzDT0Ype97mtKBYR+2TeHZR203C/dQe/nxLGnn
	 o3AHI0QKmKH/zQvX+gQDfEhIqlY78BFrrQmxb+/UKYe1eSftXIY1fEsixgQAs=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Yuwei Chen <2522445001@qq.com>
To: netdev@vger.kernel.org
Cc: horms@kernel.org,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 1/2] net: ti: icssg-prueth: fix device node leak in
 prueth_netdev_init()
Date: Fri, 18 Dec 2026 12:27:39 +0800
X-OQ-MSGID: <20261218042740.1099-2-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261218042740.1099-1-2522445001@qq.com>
References: <20261218042740.1099-1-2522445001@qq.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

prueth_netdev_init() looks up the PHY node by calling=0D
of_parse_phandle() but never drops the reference to the OF node.=0D
=0D
A fixed-link port stores the port node in the same pointer. That=0D
pointer is not a reference the driver owns. Take one with=0D
of_node_get() so of_node_put() is valid on the error path and in=0D
prueth_netdev_exit(). Drop a parsed phy-handle before replacing it.=0D
=0D
Discovered by a static analysis scan, then confirmed by reading the=0D
driver source. The issue was not triggered at runtime. The change was=0D
not tested on real hardware.=0D
=0D
Fixes: 128d5874c082 ("net: ti: icssg-prueth: Add ICSSG ethernet driver")=0D
Fixes: e654b85a693e ("net: ti: icssg-prueth: Add ICSSG Ethernet driver for =
AM65x SR1.0 platforms")=0D
Cc: stable@vger.kernel.org=0D
Signed-off-by: Yuwei Chen <2522445001@qq.com>=0D
---=0D
v2:=0D
- Split the fixed PHY unregister into the next patch, as requested.=0D
=0D
v1: https://lore.kernel.org/netdev/20261128165947.320-1-2522445001@qq.com/=
=0D
=0D
 drivers/net/ethernet/ti/icssg/icssg_common.c     | 2 ++=0D
 drivers/net/ethernet/ti/icssg/icssg_prueth.c     | 6 +++++-=0D
 drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c | 6 +++++-=0D
 3 files changed, 12 insertions(+), 2 deletions(-)=0D
=0D
diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/eth=
ernet/ti/icssg/icssg_common.c=0D
index 4a7d1a6f470b..5149493a0bf7 100644=0D
--- a/drivers/net/ethernet/ti/icssg/icssg_common.c=0D
+++ b/drivers/net/ethernet/ti/icssg/icssg_common.c=0D
@@ -1752,6 +1752,8 @@ void prueth_netdev_exit(struct prueth *prueth,=0D
 	if (of_phy_is_fixed_link(emac->phy_node))=0D
 		of_phy_deregister_fixed_link(emac->phy_node);=0D
 =0D
+	of_node_put(emac->phy_node);=0D
+=0D
 	netif_napi_del(&emac->napi_rx);=0D
 =0D
 	pruss_release_mem_region(prueth->pruss, &emac->dram);=0D
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.c b/drivers/net/eth=
ernet/ti/icssg/icssg_prueth.c=0D
index c9659a3d40dc..f483535ba130 100644=0D
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth.c=0D
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.c=0D
@@ -1717,13 +1717,16 @@ static int prueth_netdev_init(struct prueth *prueth=
,=0D
 		ret =3D -ENODEV;=0D
 		goto free;=0D
 	} else if (of_phy_is_fixed_link(eth_node)) {=0D
+		of_node_put(emac->phy_node);=0D
+		emac->phy_node =3D NULL;=0D
+=0D
 		ret =3D of_phy_register_fixed_link(eth_node);=0D
 		if (ret) {=0D
 			dev_err_probe(prueth->dev, ret, "failed to register fixed-link phy\n");=
=0D
 			goto free;=0D
 		}=0D
 =0D
-		emac->phy_node =3D eth_node;=0D
+		emac->phy_node =3D of_node_get(eth_node);=0D
 	}=0D
 =0D
 	ret =3D of_get_phy_mode(eth_node, &emac->phy_if);=0D
@@ -1791,6 +1794,7 @@ static int prueth_netdev_init(struct prueth *prueth,=
=0D
 	return 0;=0D
 =0D
 free:=0D
+	of_node_put(emac->phy_node);=0D
 	pruss_release_mem_region(prueth->pruss, &emac->dram);=0D
 free_ndev:=0D
 	emac->ndev =3D NULL;=0D
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c b/drivers/net=
/ethernet/ti/icssg/icssg_prueth_sr1.c=0D
index 7aab221fead0..1ea69cdfa36e 100644=0D
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c=0D
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c=0D
@@ -811,13 +811,16 @@ static int prueth_netdev_init(struct prueth *prueth,=
=0D
 		ret =3D -ENODEV;=0D
 		goto free;=0D
 	} else if (of_phy_is_fixed_link(eth_node)) {=0D
+		of_node_put(emac->phy_node);=0D
+		emac->phy_node =3D NULL;=0D
+=0D
 		ret =3D of_phy_register_fixed_link(eth_node);=0D
 		if (ret) {=0D
 			dev_err_probe(prueth->dev, ret, "failed to register fixed-link phy\n");=
=0D
 			goto free;=0D
 		}=0D
 =0D
-		emac->phy_node =3D eth_node;=0D
+		emac->phy_node =3D of_node_get(eth_node);=0D
 	}=0D
 =0D
 	ret =3D of_get_phy_mode(eth_node, &emac->phy_if);=0D
@@ -877,6 +880,7 @@ static int prueth_netdev_init(struct prueth *prueth,=0D
 	return 0;=0D
 =0D
 free:=0D
+	of_node_put(emac->phy_node);=0D
 	pruss_release_mem_region(prueth->pruss, &emac->dram);=0D
 free_ndev:=0D
 	emac->ndev =3D NULL;=0D
=0D
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc=0D
-- =0D
2.53.0.windows.2=0D

