Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829973;
	b=EuIAcsmoZg6y/K0aj3Ra6XXTJCxKHU6hrKjn1znlBVXTG6iSiLA3oqe36i/CLj6aLF7V
	 5vu+l7tFU7zI1Xljtl/gcPc3nCVNzRYnHTlS5juNyTnrulgVA6a1d04ALCJt901FZQlex
	 cZfh0T2hw9/8LoxvoYHxjDQ5PhyGS+4JN85CjuLakKex+/kJcuSw0DiYJgphspsfpzLfD
	 Ty2vUTNZiCeIr0Vuc6lqGc3vWbNco2K5t1uZJdn7GZwXXfPKRlAD3NiSJ+QFHhl+v3qDr
	 dyGS+1HDf94xgz2N5YmnYnKO8cx+mbkYWnf/JFDdm8QhrO7gkJeCpAp1J9BKFRsVKiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829973;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=altwY265X9JGk3i/BPwzULDDa8xvUR++3mzO7JBxGJE=;
	b=nfa+2rQQ8pI7bcjUluCPoD2VzUrMPkRzmdLSkfloFn/vXkl+Os9XXlhVYwUFT/FKyHPX
	 Q7W2nxUrDPE0VfF3T4kqIbK1NjF5aNmqEJEUWT5KGJQCjCAtJbr2CzORXFtvTWjER0zH0
	 Y5EKkfBbqMeRQUOIpPfFFr5EP6TN1qKpa1is6tAcMMdW6qjCb42o2r270xkE2b9EEECyx
	 1W8b/LxuPWcsdB5e63Yn3qubyY99lzh+K3mzx7DyGV0Js0op/+iuEtgTdUO2JBUgNWElN
	 gaOfAJnjeJ74Squ5dMjrHVkTzR3Qa5LOqjobioZ19LV+nInu4DuhLUZnenp0f8FCPJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AB1606A332
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69AB1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S18;
	Mon, 21 Dec 2026 13:12:47 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: netdev@vger.kernel.org
Cc: David S. Miller <davem@davemloft.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH] net: ti: cpts: use ordered writel()/readl() inside PTP
 timestamp bracket
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992659.3852368.2268221009196513587@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S18
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF1UZrW8KF13Kw4xJFy3twb_yoW8AF1kpr
	4kAFyYg34xZw4Utws2q3W0qrsxt3Z8Ka47Cr4xCayfWa98try5W3Z5CFn8JF4UtryDCF4Y
	vr4rA3s3Aas8J3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmEb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52
	x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E
	4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGV
	WUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_
	Ar0_tr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7
	xG6r1j6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4U
	JVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IU56KuUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `cpts_write32`/`cpts_read32` (`writel_relaxed`/`readl_relaxed`) with `writel`/`readl` inside the `ptp_read_system_prets`/`postts` bracket of `cpts_update_cur_time()` (`drivers/net/ethernet/ti/cpts.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/net/ethernet/ti/cpts.c:200`

```c
	unsigned long flags;

	reinit_completion(&cpts->ts_push_complete);

	/* use spin_lock_irqsave() here as it has to run very fast */
	spin_lock_irqsave(&cpts->lock, flags);
	ptp_read_system_prets(sts);
	cpts_write32(cpts, TS_PUSH, ts_push);
	cpts_read32(cpts, ts_push);
	ptp_read_system_postts(sts);
	spin_unlock_irqrestore(&cpts->lock, flags);

	if (cpts->irq_poll && cpts_fifo_read(cpts, match) && match != -1)
```

Analysis:
relaxed-MMIO bracketing defect in `drivers/net/ethernet/ti/cpts.c:200-203` (`cpts_update_cur_time`).

Verification:
Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/net/ethernet/ti/cpts.c b/drivers/net/ethernet/ti/cpts.c
--- a/drivers/net/ethernet/ti/cpts.c
+++ b/drivers/net/ethernet/ti/cpts.c
@@ -198,8 +198,8 @@
 	/* use spin_lock_irqsave() here as it has to run very fast */
 	spin_lock_irqsave(&cpts->lock, flags);
 	ptp_read_system_prets(sts);
-	cpts_write32(cpts, TS_PUSH, ts_push);
-	cpts_read32(cpts, ts_push);
+	writel(TS_PUSH, &cpts->reg->ts_push);
+	(void)readl(&cpts->reg->ts_push);
 	ptp_read_system_postts(sts);
 	spin_unlock_irqrestore(&cpts->lock, flags);

