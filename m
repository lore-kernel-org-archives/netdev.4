Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303455;
	b=jcdmAkC0LULzMzuBb8gw6xuOb03xwC5LmeiLN8nzjFRTmWM5Iq2eCIKdI6HXr1zDXx6K
	 Fcfegv7wTzn1X16XeJp+02m2Nuncy8r2lMurYItAj8QBuE7WPGtXHR8MHKKNTmlMiHN3a
	 8CtLACY7awQfKUlHT1QvxSlxHZGaCgkHmBRu3Qe8VTEMn6I9chWacjHZREGkYbC4u5wUD
	 JdQqLgSZY9n0iIL2nhMVmOFP7AscleDnsoF+xagiXLNujFm+NwICJA23MpFWj8CofM36k
	 rhvf50PM3ZP7lOYkl8PJ1EDl91rocD4l62Ii7hIBWj1zXTk/EWqvpDkwSDBC5bHUfTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303455;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VmgdW/Q9tXdQ/LUgYG9rdp/qFyUuk3SWKRAEkE6HYZU=;
	b=xE869Ma44K10ZylKaUEkWD9EjKuE3nxbYRZa1drM1u2WEfpTK2isyrtRlWJTBXLheyey
	 OOCG1mZRcmZYVXtO0QUnEvtXrW1sxvFn2Hrv7ifPOBgU95nmRzRvFmZ+WtOouCPeg4SL1
	 uJIClEt9C1klj5aJ5sWduTs9Vu3mXFz5q6fx6P3zU0sz9UtBh6E/CEKLPhUjrJS4h+ulo
	 Q6erN7t8ReqnokiBuQUEL0/IRKJOxvDF+AcXGqc4NrtMKdUrsWTOxO3JwZH1St0Kg+r44
	 +ke91UYk9sSgJrcj72OcigSwcoGtaHLMBwbBxntlbihBFPQTQUZUtZ5FaLByfgYhaMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=usRqqqky;
	arc=none smtp.remote-ip=43.163.128.44
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.44])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9962606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9962606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=usRqqqky
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797303445;
	bh=VmgdW/Q9tXdQ/LUgYG9rdp/qFyUuk3SWKRAEkE6HYZU=;
	h=From:To:Cc:Subject:Date;
	b=usRqqqkyc29yWia2tyb0GC/RRNFkNDUl+6DASPLYNw9DKuIbABT6z1g7QldZ3s1Zt
	 tdPzv6znSyP3md1Wct60dA+EpYYcYAD6m7nLIHLO90LeYZ9NB+xEmQ7vPsM0scZdkF
	 kzPH8WbOw/Vptfda9LXwI5Xbz/TmHwZmnwU/iUIY=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id E560321B; Tue, 15 Dec 2026 10:57:22 +0800
X-QQ-mid: xmsmtpt1797303442tkjrmbcoz
Message-ID: <tencent_FF1AD88B8EA2A839361ACF43DCF40F23A406@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3JuIT5FgKsdHACbG/l3v1n3jAnQFQ14MH8xaHJQjaYj3Fqe09Cq42
	 s73YBvIXiydrP2mmveqvYQk5WxV/DP/CzUB+XSS5A+ZuiWByrjCym6hTO4Zy0RGCqP3GKW3XDLt8
	 tsxu2zuYT6D3zLKdLPfbKfjbjAzrSZyEJvdCZZHxb1pT9GA8I5BwMi0c09DmuSxtBGFkXI/hOIQJ
	 CDGzhRWTatzSONdKh4OzCoQr2Rs2sI6TfINwtVl1lX+PfAHpUt4NsWCOAIYgkAf0l10BtrOf5luC
	 HHgPH5fl4aFryvPd5ZW+f9YfMBetooW4AvU5AC80Ym5ZwnLvS1vSzjFY3IBp8lKJZKqXdURwbtsW
	 C+xPeM2018gEks5FxeTIgHRR4d7yUV7nlrPWycKCEF1sHmfeIbqvozeu2SMBo3bdduxnjyXD1InY
	 4hIXcqhYTcQ2TJrtHNAlCs+DC5jxPCNUoYBnNq6GrVsk30Yki7hAuc9OlCjImIZPjxovaLfUG7hw
	 9BbCdU/Uc/rx4gMqFCLcnzXb9WKHn2xatyOgYcAyaJmG6IIjZVBdgYtsYvZqNe16oaSG0ZzdH+/t
	 WCR8vueyCrTx7v7aPcsZ4tYpSyhJhsu8YQYtziOA0Wl6gsqfHO/1smrpeS620Awe2hJa2Sd30B1W
	 MnTfkfpyFRJGbaJjY6r+9QscRrUuKVj87hstl9skrmeeFwO2M7weVULUzzxcWDoWh7N6n356V/Rp
	 7gKNH2gPUJh0rQsW8dVsRGpmF3VMdIjOQiUcvPc+O7cJ4CUMoo9FytFdLKJAZwuTaxL8DKpZF0dj
	 X7qkze0AXO3LiYEuuL+jM8z/ig7vxVjzY0tJLTi/wceVBxHBQWJDZb3M1tJlcCIYLPawVpLDo19Y
	 wZcWxX5PD63ZuDJ5CjCL8EeZqYd90nyUELn+EJp/FbPgfiuUJrCn2qy5MtYmhWMw1VkHAWIlafUw
	 zlFwLQKBXM93ptIkIYPRsuwx16LmUy0Ci/zdz9wIunDpvpW+09mEGB/maB5tW7i4jalBtME1qM7a
	 wMs1rvl0t4cKhExZytHS1IdRs+rI9Vb+8T6QDChiQZCiWgKbOk7fL02VODaRXILrAjVZKxDPOjs3
	 EgbRouQ7qWDtc0FSq1e2xbBKoiMnrm2ZRa9TgG
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: andrew+netdev@lunn.ch,
	netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	yuanfuxie@stu.pku.edu.cn,
	chenglingfei@foxmail.com,
	netdev-bot+sashiko@kernel.org
Subject: [PATCH net v2] net: ns83820: drain RX tasklet and refill work on stop
Date: Tue, 15 Dec 2026 02:57:20 +0000
X-OQ-MSGID: <20261215025720.2225478-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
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

ns83820_stop() frees RX buffers without draining rx_tasklet or
tq_refill.  Since queue_refill() refills the ring even when RX is down,
a late refill can leak buffers and DMA mappings or trigger BUG_ON()
on the next open.  During removal, these callbacks can also access
unmapped MMIO or freed netdev state.

Drain both in ns83820_stop() before RX cleanup, after clearing
rx_info.up and synchronizing the IRQ.  Kill the tasklet before
cancelling the work, since it can queue refill work.  Also kill the
tasklet after free_irq() in ns83820_remove_one(), as the shared IRQ
can still schedule it while the interface is down.

Found by code inspection.  Synthetic validation used KASAN on Linux
7.4-rc6 under QEMU with an emulated e1000 as a substitute device.  A
helper replaced the callback of the driver's own tq_refill work with a
delayed wrapper that invokes the original queue_refill().  Using the
same helper, unbind triggered the UAF in all three unpatched runs and
none of the three patched runs.

Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Link: https://lore.kernel.org/r/tencent_2CB61F7E483CB00A1D59D15D6C241E8A3807@qq.com
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
 drivers/net/ethernet/natsemi/ns83820.c | 4 ++++
 1 file changed, 4 insertions(+)

Changes in v2
- Drain the RX tasklet and refill work in ns83820_stop(), after RX is
  disabled and the IRQ is synchronized, before ns83820_cleanup_rx().
- Keep the tasklet kill after free_irq() in ns83820_remove_one().
- Explain how the helper uses the driver's own work item, omit the
  instrumented stack trace and update the validation results.

Previous version
https://lore.kernel.org/r/tencent_2CB61F7E483CB00A1D59D15D6C241E8A3807@qq.com

Test baseline was 292ac9b693fa (Linux 7.4-rc6).  The patched driver module
was rebuilt for the test. The RX tasklet MMIO path, natural timing and
physical DP83820 hardware were not tested.

A reproducer is available privately.

diff --git a/drivers/net/ethernet/natsemi/ns83820.c b/drivers/net/ethernet/natsemi/ns83820.c
index cdbf82affa7b..bb80ece8ff82 100644
--- a/drivers/net/ethernet/natsemi/ns83820.c
+++ b/drivers/net/ethernet/natsemi/ns83820.c
@@ -1533,6 +1533,9 @@ static int ns83820_stop(struct net_device *ndev)
 	dev->rx_info.up = 0;
 	synchronize_irq(dev->pci_dev->irq);
 
+	tasklet_kill(&dev->rx_tasklet);
+	cancel_work_sync(&dev->tq_refill);
+
 	ns83820_do_reset(dev, CR_RST);
 
 	synchronize_irq(dev->pci_dev->irq);
@@ -2209,6 +2212,7 @@ static void ns83820_remove_one(struct pci_dev *pci_dev)
 
 	unregister_netdev(ndev);
 	free_irq(dev->pci_dev->irq, ndev);
+	tasklet_kill(&dev->rx_tasklet);
 	iounmap(dev->base);
 	dma_free_coherent(&dev->pci_dev->dev, 4 * DESC_SIZE * NR_TX_DESC,
 			  dev->tx_descs, dev->tx_phy_descs);
-- 
2.43.0

