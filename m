Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829968;
	b=ox23FGOKsUVAbLt9mR7zD498CDDU8pcFtNJA6goxZwaoz8PaYM6lzjbOXtDi1wpuHMMI
	 YcC008d6ydoVyUQcScfghPFLpoF/rwP7Yy/yCJQyl9MZSr+FLzQJ6DLD70mElthaMANYS
	 RH4sjqvH7GRKLpizQi4N5FZzgagZXx3Q6IFLfGSedqLUJLZYBovlkuAvKmfV0swDtHrZ9
	 MqFxqx+fb2tPEMx3fYcgRaa5X8RE4go6TuP+edsdc2w6bMQWvyVuN1528fQkkGfxHEvJg
	 6agye3lnw5vsX0qmNzSPhplFarCisjGUqz4/ti2Bz2GOJkTmB5Xv6VotdaHFrP9t5uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829968;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=sJvrHzw5QPKaV20giZhigjCJPEKrJv5AvjDA3fXXqus=;
	b=PBNK2jWTSbpKv4EbCWx51l9nUWys1rzQQzcMT5qSi/CRczAnG1aaTEtR5pMlooUU+SI8
	 B3RewD8d9gg7lxTTB3g2eZzu25PUBiFzFbvIas4GpfQhc3RbD2WhEd2A9hvUec+mCqAtF
	 IFxDgX711dILb3+a8IH67IPCZJbKDOjwPNLIqrmCagWY269DHXHbViCK63Kueb/8fWlPs
	 ank3L+8ciNzHAFLsnYX2vlwtB2WTTsIeA6tSJW470ALoQSgt0XLEDJfZI34Txev7O8dKg
	 QY4a31Ih/pMgLc2IdH7msqVte4lK10ONFaZzBfmIDPrYKRXKkp+fBRgkNhRSIvb6/8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B28606A699
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B28606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S17;
	Mon, 21 Dec 2026 13:12:44 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Russell King <linux@armlinux.org.uk>,
 Marcin Wojtas <marcin.s.wojtas@gmail.com>
Cc: netdev@vger.kernel.org
Subject: [PATCH] net: mvpp2: read back MVPP22_TAI_TCFCR0 before
 ptp_read_system_postts()
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992659.3852368.2484438268951692411@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S17
X-Coremail-Antispam: 1UD129KBjvJXoW7tFy3tF1xAFykWF47GFWDCFg_yoW8CFyfpa
	9FvF9Fvr18tr1jq3W8Ja10v34aq3ZayrZxKr1xZr9a939xCF95Xrs7Ka1UAFW7trWqqFW5
	AF10v3ZrAFn8X37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52
	x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2Iq
	xVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r
	1Y6r17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Ar0_tr1lIxAIcVC0I7IYx2IY
	6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU5-vKUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Add `(void)readl(base + MVPP22_TAI_TCFCR0)` after `mvpp2_tai_modify()` and before `ptp_read_system_postts(sts)` in `mvpp22_tai_gettimex64()` (`drivers/net/ethernet/marvell/mvpp2/mvpp2_tai.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/net/ethernet/marvell/mvpp2/mvpp2_tai.c:252`

```c
	spin_lock_irqsave(&tai->lock, flags);
	/* XXX: the only way to read the PTP time is for the CPU to trigger
	 * an event. However, there is no way to distinguish between the CPU
	 * triggered event, and an external event on PTP_EVENT_REQ. So this
	 * is incompatible with external use of PTP_EVENT_REQ.
	 */
	ptp_read_system_prets(sts);
	mvpp2_tai_modify(base + MVPP22_TAI_TCFCR0,
			 TCFCR0_TCF_MASK | TCFCR0_TCF_TRIGGER,
			 TCFCR0_TCF_CAPTURE | TCFCR0_TCF_TRIGGER);
	ptp_read_system_postts(sts);
	mvpp2_tai_modify(base + MVPP22_TAI_TCFCR0, TCFCR0_TCF_MASK,
			 TCFCR0_TCF_NOP);
```

Analysis:
posted-MMIO-write bracketing defect in `drivers/net/ethernet/marvell/mvpp2/mvpp2_tai.c:252-256`.

Verification:
Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/net/ethernet/marvell/mvpp2/mvpp2_tai.c b/drivers/net/ethernet/marvell/mvpp2/mvpp2_tai.c
--- a/drivers/net/ethernet/marvell/mvpp2/mvpp2_tai.c
+++ b/drivers/net/ethernet/marvell/mvpp2/mvpp2_tai.c
@@ -253,6 +253,7 @@
 	mvpp2_tai_modify(base + MVPP22_TAI_TCFCR0,
 			 TCFCR0_TCF_MASK | TCFCR0_TCF_TRIGGER,
 			 TCFCR0_TCF_CAPTURE | TCFCR0_TCF_TRIGGER);
+	(void)readl(base + MVPP22_TAI_TCFCR0);
 	ptp_read_system_postts(sts);
 	mvpp2_tai_modify(base + MVPP22_TAI_TCFCR0, TCFCR0_TCF_MASK,
 			 TCFCR0_TCF_NOP);

