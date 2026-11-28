Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795885198;
	b=CXQfK9dkXUc2DhTJ8MaAdaexgBlNv+ScPfyIFua6YWaifxQI6IcEuEfbUlkizDjkCgBq
	 CsFh8XXT/wF53sfAcUhYPQPRH7W2sAfhGXret5Qz/vYlFqO+SnrnmQW55JscWFP0ECk/9
	 OpWfqM1cdum5jcQ2mVFtOjH0u6xiDIl4F+PCEryorkhdZ/g59ttvdk7K9Wv+6L4SUWdjB
	 T3V0EnWIUlMLKIMROW/Q3niTQ+dNb94qdgOORBaElbZyh6zceNgtvvlo8wx4i7MKpRjeO
	 Jny7UaRCsxlVWXER9DrMmqyOCmS3oChAjaOAH6LN9djBwbY0FoJjfygS+cDOcVP+1bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795885198;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Subject:Date:X-OQ-MSGID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V0At7TxW56jpUHk6q2u8ztTT1IF/4fovvNmD9fs+aa8=;
	b=hb9t+aWYIkYWPEtS09mfIYkTCe5SQItCzPuBmxifLn67qEKjtuiK0ojtXyi00BuAfgbI
	 biS/mv51+YUImVzkezFlQSXo6Ys+YpPvR27Tr9uNUc499JZdg09bjxpZi7Lr4Dq1A4BYb
	 Weg4q+UBX88RzrBdhIhhjK99IMiA1rek7bMQbktfgAQlopdmBeckgSFsaLDn3XuDnTh37
	 aTNwzbRozh5k3K3dpaaBc25rvp3lsThlRl0gumVq+C89X8D5PzLE9GOs3kqfC76ZHjtWF
	 SLK9oXbyYxYk/K31MxvOU+rEripHKshGwK6iDDSk/l4/qn4Ry2sOW/n2KHjJfJS6Mmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="eQ/Qu6lU";
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0ED1606A324
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 16:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0ED1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=eQ/Qu6lU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795885193; bh=V0At7TxW56jpUHk6q2u8ztTT1IF/4fovvNmD9fs+aa8=;
	h=From:To:Subject:Date;
	b=eQ/Qu6lU8tj8Xnzeqlhmq1NeA5qXLTqD6HRT9aPAgwV5F60/P+xy/5uS9xoCRlPQ/
	 D/w+BpCXbYLR3/RgEHpFMEbPmF13AP2vviwDhAvxTAZoyoKYC+owh3iq6MBaKgVIOh
	 ZbqqfZbl6GK5KxKUC6W/bUDT43wXQUmSK84rXqlQ=
Received: from LAPTOP-A8STVENV ([117.147.100.214])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id EF2B9C03; Sun, 29 Nov 2026 00:59:50 +0800
X-QQ-mid: xmsmtpt1795885191tegz601m7
Message-ID: <tencent_CA5A487ACC322AD77549468D51A8AB7BDC0A@qq.com>
X-QQ-XMAILINFO: Oe8iJ2SlZYdbTvuIRYGhno6WwEddRyWyqM0ad30w2jS1e0bSk3kfEfTF6h40Hu
	 ys3vMQtFr7tG2o+XVaGDGsHpmQOLqfMXHO2Abk8VcQiFuVK6zbJbq0WtcaMNGoSJxqSG3N3cashI
	 6vCtFUCdSLVYSGgiicDIz/4bozkol0ArDXIGIxa9oo2YJYaVK1X7RUQtsvKyjr58pTKAdTr+8tMd
	 znkzNNi2d+k/hL3G3abRhlxdpoiOwoWogduvjq/N4O+uUZKocQw+vhrQAmmZHGGKJK1GzqkCzZyF
	 Rtu/uWVKxffeNPngqUjD9H4i7mzt6USEl+G5FjQYyGLtbhUFOYtoDKHbhBcsucq4jOOQqu/d85nF
	 ZQHf+cjYBVP1RISgX4gPt+cdji+BDm+odT/Eg66TPrsPn8gkdavhHTx1DU07/QvpvnJXVsueUf/t
	 Z/3vLEPzd6xDWrEDnXy4RAmyzaE1Tc6YuzNZH4jeqJsdgF+wzk3KjKW4oSElMTv5asShPLmp5mMS
	 S+fp98Z3THdiy8i/5BT9OYtZDYjSZlTs6S4OeCLFCpH81fMu0nhOlSjSLPNg4ryartktdWsC421A
	 cpPYmF62mGY4duV9zNYRf5jp5pw8epvWtl+5x9k489cHd0paHtDvdXVeGrFFWXG9eEUYv23LQzFC
	 iOPUu7W17yqY3e1gyS+uG6OYg+1n/zFHqYS/CUyn7DwLakW49fJ68jiMMZInJZL96YH+HpbYaeoK
	 BfK2QGr2MSeoAZsL2oR/K2IXBd1A6KYwQ5Awr8R9C5l0yaifMcYqb4wcb3UXVzfWXS7en5lfmbDk
	 bltNbngVDkDGfSuyVl8tCbuTTZHbHOoN8riTtdeVjDjD28FTKNrHBNo446rkUJOEJgpEldipRebz
	 e5QlbxyATk+Trivn/ky9CVv+qm86khdZuOjlj3/8ZJEfPIbOEtGBA+ANZhGnfopuUSCtkQ6F22St
	 DqC8P3S/300tOA+cuHkQ/ICAM2NwwDgB8ZSqSEVWwgHRYLkq5z9r4eHxmG/9In2FZn9OX++6c=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Yuwei Chen <2522445001@qq.com>
To: netdev@vger.kernel.org
Subject: [PATCH net] net: ti: netcp: fix device node leak in init_slave()
Date: Sun, 29 Nov 2026 00:59:50 +0800
X-OQ-MSGID: <20261128165950.329-1-2522445001@qq.com>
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

init_slave() looks up the PHY node by calling of_parse_phandle()
but never drops the reference to the OF node.
Let's fix it.

Fixes: 0cead3a6a1ab ("net: netcp: ethss: get phy-handle only if link interface is MAC-to-PHY")
Cc: stable@vger.kernel.org
Signed-off-by: Yuwei Chen <2522445001@qq.com>
---
 drivers/net/ethernet/ti/netcp_ethss.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/ti/netcp_ethss.c b/drivers/net/ethernet/ti/netcp_ethss.c
index ff1fa0a21312..43be44e51fbb 100644
--- a/drivers/net/ethernet/ti/netcp_ethss.c
+++ b/drivers/net/ethernet/ti/netcp_ethss.c
@@ -3042,6 +3042,7 @@ static int init_slave(struct gbe_priv *gbe_dev, struct gbe_slave *slave,
 	} else {
 		dev_err(gbe_dev->dev, "unknown ethss(0x%x)\n",
 			gbe_dev->ss_version);
+		of_node_put(slave->phy_node);
 		return -EINVAL;
 	}
 
@@ -3208,6 +3209,7 @@ static void free_secondary_ports(struct gbe_priv *gbe_dev)
 
 		if (slave->phy)
 			phy_disconnect(slave->phy);
+		of_node_put(slave->phy_node);
 		list_del(&slave->slave_list);
 	}
 	if (gbe_dev->dummy_ndev)
@@ -3780,6 +3782,7 @@ static int gbe_release(void *intf_priv)
 
 	gbe_intf->ndev->ethtool_ops = NULL;
 	list_del(&gbe_intf->gbe_intf_list);
+	of_node_put(gbe_intf->slave->phy_node);
 	devm_kfree(gbe_intf->dev, gbe_intf->slave);
 	devm_kfree(gbe_intf->dev, gbe_intf);
 	return 0;

base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
-- 
2.53.0.windows.2

