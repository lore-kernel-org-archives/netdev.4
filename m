Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795885196;
	b=yjNnzJn4BFSVdLZM1nHvJiJatlo1pmQvOcfPpj1uxnR+lu2jaJhnK7ehflZsclUfKYPS
	 OLYfT4jaoaYoJ6eu9azt5w8PVs4L9g2LYjboWQRXtB0uyf4u8R1oIYpV7fxpfKiQhAqaA
	 uCihE74jhEncOXp9eTk5sKJZRHpAWFF7JPJ22/ODx7+lxi5ojtlqEPtVMVbACxuGuYJ/a
	 yaP4P8LGTopHZuTQg3oNWY2XOPKr4zQsgpZ8rHF+p9e1wSZbIdTs1YE48ufPhWOki9IXD
	 R+bhgcVbfZtH7xduxUdM27oN/u7GCMcqI3zSOuJN55Rl4N62lnO2pxiMp3j8ieVMt9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795885196;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6CvpDyoG4+5GBDn1b6ku7vP7LRAeR3KUM2uNUIgg1iA=;
	b=Vs6etB/mRnNKHd8GOMMhfrGL6ryKPg2A0cJCb4yuBtpQwQ/f42i2l8aKb1Sst/Xx+ZVK
	 Sv6R/n3dGDeQwkDGo7rWf9rD/TayMtHWLoolRs1Y7aUpU8gmz6hfbjzN+sSUMMwgL+kkI
	 y3PSq1CM+eCEIHEUtTCgHJUPd4roZKeFWFNkf8cI3/xqAf/gWNJqcR/B9ng7cnK8BbkoA
	 TgnpUiLXXALiLSuHmKs5fxB8/jgEhjEJfFigIiWgAHesjpUyriEAjEz/PpVXrGCHsfb40
	 V8yiuMvlZU5HPc0PFpXWqkxfO/ZsH8l33tSiKRslAPWgT29zo1jnzjTRmYuEp/27nig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=bH2WAgqj;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF99606A31C
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 16:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF99606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=bH2WAgqj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795885190; bh=6CvpDyoG4+5GBDn1b6ku7vP7LRAeR3KUM2uNUIgg1iA=;
	h=From:To:Cc:Subject:Date;
	b=bH2WAgqjpi5pQ1yt36j1Mj4ETKjKKuSbHNIc1laOEixRkZFQtf9Oc8sXjBWdiUla+
	 FbIvQ5SUi7AC9Zz7ULyCdEZ8aQKAGjBE1WT1wEH7rBWiR6W7GNuYZ5nVWFX+cFzOeF
	 zOAvxfksu6VuFqViFr8N5SVgBqzolaoFfP3VI+Fo=
Received: from LAPTOP-A8STVENV ([117.147.100.214])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id EEFAB4E8; Sun, 29 Nov 2026 00:59:47 +0800
X-QQ-mid: xmsmtpt1795885187tl2xyfc7h
Message-ID: <tencent_CC61965B59BD6B3C2A8B8259BDE2F6511205@qq.com>
X-QQ-XMAILINFO: NpXsOR072E/6/i9iG9kDWHaJ+epvP7/k3sARJsJtrDdIvxpFen0hAIjCVLvRGC
	 sZzzMVTT2l0M0CZF97r2mzAyJpmGjzA6Cl9ywJSyPTFtpibXjiUpwn4Xa5NkSzi6lnLgi+rkWfKb
	 +nDEMCcpkqQpTvFCN1kXxhvYN+7PiGlWjYGa4/rRdfAHn5Ix8LhQpCnCRGooEWWQmIBfLKKFk8lc
	 7nGQEIbeGSNvLr0WG5/OGkdBy7NRGRrXxiw4JZy2MJl1lNdaFNzny3poYKlUkWyAxHZ4dT4eP7Mp
	 LzXiU10tGLZB3WqRWQ/eA/3wEWMlfSXSS6/uZt603xpp4v0tHpp/2L9gdE9k/xWJiDxzxEIFLD/q
	 NXK6QW2r/xUSCwjDAebPgPPeths5RGpiIeG0HU/+rHHqDCNJsgHUs1g1IL6pbiY4sNWqQwGpcYGo
	 SAfUIQD1qb6l5aOtTShOLAqtlzSPYSjUkKgMcYdnwrpDy//V3hsvqtdjln+4jervtKfIEMjKCTON
	 tRcHGSIni/jroILofosrjHN2VGSnxm/n5lweMoBHfavzYITmXBsBIGc3griAdomUgtunhYkkMxGY
	 D40FDx7HYsanGfqpBKgg9ofXX21JNsXF6GpvmLwJ7wTrUZx2H/4xATQhFJuNPY8aMFWUi2c5qub7
	 lMAWgeUiEW2NVuwow38+MGeL8mmupDTTb+xlRIeem7ffgDTjoEAOMbDuFvcUHMDnG+Rqgao6tHez
	 jjnYlrW5pO44Bhzmg0no2d0yZ/sHFpcSr6hUvDwlk8tQCXUljW+mZOOrw5LmviNPzGYV17gXL4Pe
	 Aw4dB/BB4yeljsRfcmNVu2hlI1Gh0XUH7ZL1EW5q1cVFFsQY7r3XnJVsMsZwFK89VQvOmhr1bd+Z
	 zvWsghWwU8mgOZcX6/cYTrd6thBbuZ8KNvNvSUeEZdOytEBywUAZLbGVIpn5fnR+hMUnYohaGbF6
	 GMhkL7ixgVRt62MP5hKHLLxGLbq+cnRFQx7Busdl/NqeVCAoyqN1w9snNljLzgvsKYuNkQp9Y=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Yuwei Chen <2522445001@qq.com>
To: netdev@vger.kernel.org
Cc: MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net] net: ti: icssg-prueth: fix device node leak in prueth_netdev_init()
Date: Sun, 29 Nov 2026 00:59:47 +0800
X-OQ-MSGID: <20261128165947.320-1-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

prueth_netdev_init() looks up the PHY node by calling
of_parse_phandle() but never drops the reference to the OF node.
Let's fix it.

Fixes: 128d5874c082 ("net: ti: icssg-prueth: Add ICSSG ethernet driver")
Fixes: e654b85a693e ("net: ti: icssg-prueth: Add ICSSG Ethernet driver for AM65x SR1.0 platforms")
Cc: stable@vger.kernel.org
Signed-off-by: Yuwei Chen <2522445001@qq.com>
---
 drivers/net/ethernet/ti/icssg/icssg_common.c     | 2 ++
 drivers/net/ethernet/ti/icssg/icssg_prueth.c     | 8 +++++++-
 drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c | 8 +++++++-
 3 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/ethernet/ti/icssg/icssg_common.c
index 4a7d1a6f470b..5149493a0bf7 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_common.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_common.c
@@ -1752,6 +1752,8 @@ void prueth_netdev_exit(struct prueth *prueth,
 	if (of_phy_is_fixed_link(emac->phy_node))
 		of_phy_deregister_fixed_link(emac->phy_node);
 
+	of_node_put(emac->phy_node);
+
 	netif_napi_del(&emac->napi_rx);
 
 	pruss_release_mem_region(prueth->pruss, &emac->dram);
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.c b/drivers/net/ethernet/ti/icssg/icssg_prueth.c
index c9659a3d40dc..f483535ba130 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.c
@@ -1717,13 +1717,16 @@ static int prueth_netdev_init(struct prueth *prueth,
 		ret = -ENODEV;
 		goto free;
 	} else if (of_phy_is_fixed_link(eth_node)) {
+		of_node_put(emac->phy_node);
+		emac->phy_node = NULL;
+
 		ret = of_phy_register_fixed_link(eth_node);
 		if (ret) {
 			dev_err_probe(prueth->dev, ret, "failed to register fixed-link phy\n");
 			goto free;
 		}
 
-		emac->phy_node = eth_node;
+		emac->phy_node = of_node_get(eth_node);
 	}
 
 	ret = of_get_phy_mode(eth_node, &emac->phy_if);
@@ -1791,6 +1794,9 @@ static int prueth_netdev_init(struct prueth *prueth,
 	return 0;
 
 free:
+	if (of_phy_is_fixed_link(emac->phy_node))
+		of_phy_deregister_fixed_link(emac->phy_node);
+	of_node_put(emac->phy_node);
 	pruss_release_mem_region(prueth->pruss, &emac->dram);
 free_ndev:
 	emac->ndev = NULL;
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c b/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c
index 7aab221fead0..1ea69cdfa36e 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c
@@ -811,13 +811,16 @@ static int prueth_netdev_init(struct prueth *prueth,
 		ret = -ENODEV;
 		goto free;
 	} else if (of_phy_is_fixed_link(eth_node)) {
+		of_node_put(emac->phy_node);
+		emac->phy_node = NULL;
+
 		ret = of_phy_register_fixed_link(eth_node);
 		if (ret) {
 			dev_err_probe(prueth->dev, ret, "failed to register fixed-link phy\n");
 			goto free;
 		}
 
-		emac->phy_node = eth_node;
+		emac->phy_node = of_node_get(eth_node);
 	}
 
 	ret = of_get_phy_mode(eth_node, &emac->phy_if);
@@ -877,6 +880,9 @@ static int prueth_netdev_init(struct prueth *prueth,
 	return 0;
 
 free:
+	if (of_phy_is_fixed_link(emac->phy_node))
+		of_phy_deregister_fixed_link(emac->phy_node);
+	of_node_put(emac->phy_node);
 	pruss_release_mem_region(prueth->pruss, &emac->dram);
 free_ndev:
 	emac->ndev = NULL;

base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
-- 
2.53.0.windows.2

