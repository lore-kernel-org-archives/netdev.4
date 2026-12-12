Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076449;
	b=JP1kqoGXRjv9bwPeAMPFSHkws+tnPEp0lOiN75gHXjN5SdJTl5heEMgZ9oB+SW1LI0Jm
	 Gcy09aoRmTr97zmOUqGqxHckFRRwBsiubcRg2Z/TFAxY2aiw8dxoXoCEjgT91V9XgUIrd
	 2mdVlbenqnH+K7bj9bLvc0FA1kDRUTHKOfKXNB2nVlTVH9EKGYhhdzJvslbHQfSk1uDVX
	 8MPJfCFZH8uHIkkjlvKaUJWSeEQM5hjGbninel9vGCZUDoXcQVjwnEY9uou0oszg8t+Ph
	 m7WvgMq94xZbwxJ1KczmBORCNX9Da1aOBHbWlUAW+2oH63PnTfzj15iecMLFv/GCQ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076449;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZfDiqOmV8hukDPDU1R4zxYMJE724ed0sgRsLqUJWS3Q=;
	b=ERO/4PlZ+T1MrqULaMGbg15mUiqIoehuspaHl1Q26nkchddaNstyTXqp4Qjkzm2VRK9/
	 7BvY3+G9kMJipvJ3ZGXMMjLUG38+sYy+0w/Ch1dXVKhfwkxlAUUt4HdIhEbwn+ED4q8/H
	 jLtKpkiqkZFBZP0Iq0ZdLkBcS9jBStmRe77ESjgkM3Qzym9EST2marcPUQMbqGtq0IuyC
	 uIos5/OAeH6EZVFUqKLjWAz7PF1j6kwjvxszDU8QuTkXhpXoVlKjj5d/6b0hQT4rfLva6
	 tLnzJeiIr6lwTA1rgRkMVLIPVuQnH2ktZk0YX7S2c9fYL5/+2ACaHnyraUjufaCQStg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=gpezwopO;
	arc=none smtp.remote-ip=203.205.221.233
Received: from out203-205-221-233.mail.qq.com (out203-205-221-233.mail.qq.com [203.205.221.233])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CF9606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 11:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22CF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=gpezwopO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797076443;
	bh=ZfDiqOmV8hukDPDU1R4zxYMJE724ed0sgRsLqUJWS3Q=;
	h=From:To:Cc:Subject:Date;
	b=gpezwopOaQJOz3pxc10cqhrjsMCLH5wDUuw3vAqQjDAWTacb+6EJsVuMHLS7JeP/B
	 i6C07IyFCYcwo6LSYfpMSZbQARQHf9s0HWtsRMo0lbWnBVpPYaivKbL0PODboQ7gEf
	 1e2+lr1oCSC61EaSMNav9JyqHDznimmbszAZ8FDU=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id D8087C31; Sat, 12 Dec 2026 19:54:00 +0800
X-QQ-mid: xmsmtpt1797076440tgobrpl2q
Message-ID: <tencent_2CB61F7E483CB00A1D59D15D6C241E8A3807@qq.com>
X-QQ-XMAILINFO: NtJ3KPVhtqcif0IVpTeMQyDx6I0VRC4fOXMGEZ3Z0jeCJ8jneavATvbPhabQ1Q
	 LmHbo9MCd2EPUYRmTy+ey+5SYgRQOeMXLxe/00tq9sr93TGztBmWZG0V/VsBB1GOYSkweyy78iaw
	 l5MtgQGRnDGqdT+yj70RZSgkC/0Vjfg3pnUB8hUQ0DDeAcgNtCusx7HR9hf5hqZWMofvWRz8cFuh
	 CgAOEJTjnhQ9e1VcUHO83xwYDY0WgH1J2LJPbcaIgYF9GjwEcuJoF/XOe9Saax7haN7sxJ008vlk
	 XJTgmPYB40mqhtGDhbm0lR6BM6EITFJ+xtkG2I9Ymkz/M1iZBUb1qlCbaldwH7Aa5UzYewYN6JjF
	 SPwebPUnWgfLiMWddtabbWvOBcPYQJSXQVe+KIZ7omgXGMFn+cixwWCsVvJRjTDdJrRIYF/IxZF8
	 LpsRwv4ebiEVqOtNmkfWjZF1Gur3cuWNGgvPykAavSorQtGYsyVekmIJmpoKodZEqFjkTz78LlO9
	 uTXlDVZq7e4G3fvMOcX65J3FWaXFP0oS6HUIWehsFHLtZJ6RY0uTJEME+C3XYq4USdycIH0/qTjZ
	 G1Qu+PldmE+b99yUo8A2FwGKGogxmJWjr/CP0xvXL1si3lHxo2J84k12R/c5SAxRHoOw2Ow/+iJe
	 j2OLlgMicsqIYQObJLjAFvsbljhJqFu4JPcCBQ8MXH81MyPUwOKRrg8te+kGcweRe7AExSdflsC7
	 UmKM7N5dQci5Vl30ODxZt+TM6BMOf4gFY8dR3lGs1q17Tc6esiObcpCvo7S8ZYTtZ6Oo+Xu3gtHH
	 Rt1h/AY5bZwBCSZkNbJe3cTu5Vmo+IAuToz/3RViSVT3Fj00+wQIBc/LA6as9ffpYt7ETUYK4wxy
	 TROORG+0uVB7qRO9jd+gRbMT6GwtzAwj8SuXkOkMGlT0RhpNHfFsnKySXlBpF1DAiySeg2WU/9PP
	 uri2mdkr4GJeopNOotrTe/9leG9JAG1nZ5fmS2ekUD5zysokDU8artxnIiEkGzMsRMRrpAyR44+v
	 4vtPHUv2nBy+63NmyLvmZaQNqgYbz9N3G3b29HT1J+lgGtR95V7J9/m6duuNF+vrYhHUFiV5FuFC
	 AvT5OgDA1VpzS7IvJvdmyjvzBocuE1+CooVXcy
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>
Subject: [PATCH net] net: ns83820: drain RX tasklet and refill work on remove
Date: Sat, 12 Dec 2026 11:53:57 +0000
X-OQ-MSGID: <20261212115357.2092842-1-chenglingfei@foxmail.com>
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

ns83820_remove_one() unmaps MMIO and frees the netdev without draining
rx_tasklet and tq_refill. A pending tasklet can access the unmapped device,
and refill work can access freed private state.

Kill the RX tasklet before cancelling refill work so the tasklet cannot
enqueue new work after cancellation.

Found by static analysis and validated with KASAN on Linux 7.4-rc6
under QEMU using an emulated e1000 as a substitute device. A helper
altered PCI/RX state and manually queued refill work with a delayed
callback. The UAF occurred in three unpatched runs and was absent
in the patched run with the same helper.

BUG: KASAN: slab-use-after-free in queue_refill+0x23/0x1c0 [ns83820]
Read of size 8 at addr ffff8880111a90d0 by task kworker/1:1/40
Call Trace:
 __asan_load8+0x94/0x100
 queue_refill+0x23/0x1c0 [ns83820]
 delayed_refill+0x70/0xc0 [ns83820_trigger]
 process_one_work+0xbd6/0x1040
 worker_thread+0x3da/0x800
 kthread+0x297/0x300
Allocated by task 83 on cpu 0:
 alloc_netdev_mqs+0x11a/0xec0
 ns83820_init_one+0xf1/0xdc0 [ns83820]
Freed by task 12 on cpu 0:
 kfree+0x165/0x700
 netdev_release+0x67/0x80
 device_release+0x8b/0x180

Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
 drivers/net/ethernet/natsemi/ns83820.c |    2 ++
 1 file changed, 2 insertions(+)

Test baseline: 292ac9b693fa (Linux 7.4-rc6).

Validation covered synthetic refill-work teardown only. The RX tasklet
path, natural timing and physical DP83820 hardware were not tested.

A reproducer is available privately.

diff --git a/drivers/net/ethernet/natsemi/ns83820.c b/drivers/net/ethernet/natsemi/ns83820.c
--- a/drivers/net/ethernet/natsemi/ns83820.c
+++ b/drivers/net/ethernet/natsemi/ns83820.c
@@ -2209,6 +2209,8 @@
 
 	unregister_netdev(ndev);
 	free_irq(dev->pci_dev->irq, ndev);
+	tasklet_kill(&dev->rx_tasklet);
+	cancel_work_sync(&dev->tq_refill);
 	iounmap(dev->base);
 	dma_free_coherent(&dev->pci_dev->dev, 4 * DESC_SIZE * NR_TX_DESC,
 			  dev->tx_descs, dev->tx_phy_descs);
-- 
2.43.0

