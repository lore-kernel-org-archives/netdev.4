Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012397;
	b=qKgv2+b5Jxpg1YQOFp2G8zWJqITTvJs4zWY4B3HFWrRUeqtpEoapbnPT4lBMxeFjJdOf
	 f2h7veReyMaVVqdfNcFEK5x9uo+3mtNR5XTaef4nmQa+uD2FVzR1iXE0A8N5+7oLdjTbr
	 4xPayCAU9AkcTcVlJICveQcBlHbmiQeIGBdN4zNavW4jgsjqSBnJf2SVURlEPS6W5VOTt
	 TOffL/F9xgg+gLSLl43KTEqBuL7FIA+zCdHlBrCNBQn1pJgs9n5fQLplzxsKRr3LHtK73
	 gwuhIBbOIICHmTs+1PAThnikMC+xuKtBxAgBXH3fszRalOEd2Sj6NVRE8h3I7GO9fZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=9Jn6YOXuC7QtYOadVhUKapESEXHvI0CIdOv2i8a8CXI=;
	b=iptYgXVALRNGXHUEZjrdSx6OO7NF9bH0VZtyVIjdSyT3cp207oD1BmQIdObp8KefUvRK
	 GfNmHq3Egnc6v3k6T4ceVMN8w/UzkJprZUohaXZHEagnRDz1ihJ5Xv0GUtgMsYixoJsLm
	 j9rKOyjAAm5X2dh3AffWi/eu1v5K2JeZA6nwOwz+09aBg7jD80wwKkSVL2JdoeuuESzyv
	 vbfmZmTxMjzrwFx7WxJHP/QHP+UBzB+IKbxxn3mEVTlGP9PVuOKhbUhYkF1tHAIlK0umZ
	 EJ58IpX4JBJHUGh2fI1qZuPB/Gt6ECIbdEIJeV3SxN91r/N9NNAmuADKmfidqVxUh8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3PcvTpd;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDD7606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BDD7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3PcvTpd
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so1095409a91.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012396; x=1798617196; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Jn6YOXuC7QtYOadVhUKapESEXHvI0CIdOv2i8a8CXI=;
        b=q3PcvTpdEYaeaWFoiHD4FSpL0n94KCpEwsHULDphfNC+F/gjcbH83oF+RQntqxis/g
         Q+guQXePwIFwJuVSXqih/LgNK7MY/XcI0qjuep+PskEq/mMAV+K5SrJOS9omtQSthiyE
         r626xzE6rRHbZK+LZXj2ugWuyuZnsfXpplVXgYAdnjXlcL4FZeknlLi+HQ6Yt5UuR04O
         tJCAuZ1+rl9sOgeIATXusPwRb/JVRDQOL8RcV5aaHB+dJ6Y8mc6iBPFEeGGwEyk201ir
         HpGD+G+SUwdrJlr/y+nJB11cH7tlMkHNa3Suv3Gguodo6aifJY5v4/qmk3LfrAlfXiMq
         Gs5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012396; x=1798617196;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Jn6YOXuC7QtYOadVhUKapESEXHvI0CIdOv2i8a8CXI=;
        b=fZUTru9k1NDnLniCJJfWB47AqjHUjnpbS/WXiq/jq0a0sSij6X/NGVz8HOGa0qXPVY
         MrRkFnD9WX0CenxqOHg1zJTvm9sfma9ScXS4NAu0+FdiNImLHO2KHEZ1LbCsQh+m9Nkw
         sSpQCmgoFB2ys6m2QBnTdeouR/x30dzdvZE9vGB9RQM9fzvrQm6vCWHIAitVo8+yk6uI
         LSOE82Cc60oPEE4sW+l5Eu2ZR2A+n2XdLBkRlNq6bHaxG8pTReN3CV27brIsMSuUCzV8
         9wyei9KcoTJKHvscbM7VpjDIaSiDHM+rZNFTJbGXKGgoQoD3QXi/+IBS6mumeg2FyTSL
         UREw==
X-Forwarded-Encrypted: i=1; AL+hErGEkRAkIiCwNSticc3bCa/7Nwf3/dn9AG/mTZGE1ney9OYzxKihmZWpkMSEY33QVIDc16mNGdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbAnrA0+9uvl18uK3uOLj82oxzbBbSkbPV2yIszgfZBUvrtiaX
	IDA6VcS+5rxyGwpk1hHoUZRpg7YX0/obCO5cuYgGqePy57jfbB+Rcc52
X-Gm-Gg: AZFdTZfH3CUOF9ZaFzQuh8QzXCwFVdWxZEYqtFBfvWKsEPKa8gvyO4e+3kObSGSGEKW
	hdDZE01fhaQigzwacHzPxAK9tlrZ2TOlmFITF+OYa8DA6hpnFjGPVKubSQHw7eyUouSOH/qh+5e
	uH35snqsITkvqYhjNQyCAw5CNO7dk9L5L9AZrJ68UP4YYnrMcq94V+cOQ8FmDePvVO6TaBjuFvN
	i0I50uHtypLe9LcCO+FDMk6jbGmotKKs2Lj5efo6nNj6p1ogT4lx9X0E6/RerEhwajbWmyUW1zp
	IvUlbV/TUNw/gCubI21o6CcsjpXnB1FHFXYr+C2r249RoowmG8Lv7E2315izDrXqdaTCDJN2Ddg
	lSJHX/mZ7Q1S58pEzXRTBzIk7UA+oX7OT0nu6535WKPPBZzGsKQJSQfksdi6FIKSwOk6kkFMnzc
	QhehTy9/He9bwItVibU87soxl9jSEFcjcPop2s80RPsjK6gT//2FP3b5WavS70/OkIgM/K3JoO8
	EjsHCbulnMuL0DOHMfXBV934P6MISxLN7pdt1Xn4t8IZ14TT15jtO/4wZ7t5fYVya4kmHxXPn5Z
	Yhc2opePnabst/8UBWCL9Z/VeCDx+b66o2KzWh4u5PSmbxPcZXUeD7ofXCikbw==
X-Received: by 2002:a17:90b:2641:b0:3bb:8bdf:e30c with SMTP id 98e67ed59e1d1-3bbbb48d88emr4151580a91.14.1798012395883;
        Tue, 22 Dec 2026 23:53:15 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623bcfasm10136410b3a.18.2026.12.22.23.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:53:15 -0800 (PST)
Subject: [PATCH net] net: smc91x: do not rely on jiffies in
 SMC_WAIT_MMU_BUSY()
From: Alex Guo <alexguo1023@gmail.com>
To: Nicolas Pitre <nico@fluxnic.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Linus Torvalds <torvalds@ppc970.osdl.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:53:10 +0000
Message-ID: <179801239067.3134561.8037707108889034808@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

SMC_WAIT_MMU_BUSY() spins while the MMU busy bit is set and bounds the
loop only with a jiffies deadline. The macro is used in smc_rcv() and
smc_tx(), which run from the hard interrupt handler smc_interrupt() with
the device spinlock held and interrupts disabled.

On a single CPU system, which is the usual setup for boards carrying
this chip, jiffies cannot advance while interrupts are disabled. If the
MMU stays busy because the chip misbehaves or goes away, the timeout
that the comment says is there to avoid deadlocking the system never
expires and the CPU spins forever with interrupts off.

Poll with read_poll_timeout_atomic() instead, which counts the elapsed
time with udelay(). The 20 ms timeout matches the longest wait of the
old two jiffies deadline at HZ=100.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    - smc_interrupt() drivers/net/ethernet/smsc/smc91x.c:1193 (hard IRQ,
      spin_lock(&lp->lock) with IRQs off)
      -> smc_rcv() :399 (SMC_WAIT_MMU_BUSY at :435/:463/:485)
      -> smc_tx() :695 (SMC_WAIT_MMU_BUSY at :738/:742)
      -> SMC_WAIT_MMU_BUSY() :221-233, whose only exit while MC_BUSY stays set
         is time_after(jiffies, jiffies + 2).
    - Also reachable through the netpoll controller with IRQs disabled.
    - Trigger: MC_BUSY stuck (faulty, removed or misbehaving chip) on a CPU
      that is the only one advancing jiffies (UP ARM/SH boards: PXA, SA1100,
      OMAP1, i.MX, .). Result: hard lockup. Rare.
    
    Similar fixes:
    - c92d6089d8ad net: cadence: macb: Fix a possible deadlock in macb_halt_tx.
      (jiffies-bounded poll with IRQs off on a UP board; replaced by
      read_poll_timeout_atomic())
    - edccdd1eb947 net/mlx5e: IPsec, fix ASO poll timeout with read_poll_timeout_atomic()
      (jiffies-based poll loop replaced by read_poll_timeout_atomic())
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/smsc/smc91x.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/smsc/smc91x.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/smsc/smc91x.c b/drivers/net/ethernet/smsc/smc91x.c
index d16c178d1034..8fa8952a0ee6 100644
--- a/drivers/net/ethernet/smsc/smc91x.c
+++ b/drivers/net/ethernet/smsc/smc91x.c
@@ -59,6 +59,7 @@ static const char version[] =
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
 #include <linux/interrupt.h>
+#include <linux/iopoll.h>
 #include <linux/irq.h>
 #include <linux/errno.h>
 #include <linux/ioport.h>
@@ -216,20 +217,19 @@ static inline void PRINT_PKT(u_char *buf, int length) { }
 /*
  * Wait while MMU is busy.  This is usually in the order of a few nanosecs
  * if at all, but let's avoid deadlocking the system if the hardware
- * decides to go south.
+ * decides to go south.  This runs with interrupts disabled, so the
+ * timeout must not rely on jiffies.
  */
+#define SMC_MMU_BUSY_TIMEOUT_US	20000
+
 #define SMC_WAIT_MMU_BUSY(lp) do {					\
-	if (unlikely(SMC_GET_MMU_CMD(lp) & MC_BUSY)) {		\
-		unsigned long timeout = jiffies + 2;			\
-		while (SMC_GET_MMU_CMD(lp) & MC_BUSY) {		\
-			if (time_after(jiffies, timeout)) {		\
-				netdev_dbg(dev, "timeout %s line %d\n",	\
-					   __FILE__, __LINE__);		\
-				break;					\
-			}						\
-			cpu_relax();					\
-		}							\
-	}								\
+	unsigned int smc_mmu_cmd;					\
+									\
+	if (read_poll_timeout_atomic(SMC_GET_MMU_CMD, smc_mmu_cmd,	\
+				     !(smc_mmu_cmd & MC_BUSY), 1,	\
+				     SMC_MMU_BUSY_TIMEOUT_US, false, lp)) \
+		netdev_dbg(dev, "timeout %s line %d\n",		\
+			   __FILE__, __LINE__);				\
 } while (0)
 
 
-- 
2.43.0

