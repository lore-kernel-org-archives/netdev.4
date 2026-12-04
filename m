Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410619;
	b=pb+pq6yMExV2ES8wIiGjscfL7MxkhmYlxE/lZOW0jnpgr0l+vwgsZuz9QPOwI0w//dW/
	 VVbZneQDI67W6DBq4KDLXxsl6SBYPR0kzsT1fn+E2vr7ry61HajTPXRMzFPDgMm3xFiIb
	 J3hJNi3xH9eOwmm1aeVMfcCHThbjl7WJLsvLJsubWeh2OHfp5JMz0epQ0YpmQS653bj9c
	 VpZ8iRjMgPdBtt0sVnx8DgYEV99lX9IB0jgsT9fBouRVjSG1QTSgNaCPsLGaiXsjayPnU
	 9M2xYDwq/c1/4DIkNMGHNS4HyzvDnpkNHwQxdItWvOIW8w9wSVe5QbkSFWh8a1asa9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eZcsXTVFOknnM6ZfFgRfzF+e5HOVCosSf966U4kJIbw=;
	b=nn974rZwripKdxWODQy3xQP0atvXMb0okUoiRexsJFJOVY5/zJEaGySk2KrmkohX6HGJ
	 w/Pj7EqSYT/18aAOrEisZtRrFBTin6NZ22WU4R1hNedfxytHvdaAEf0FFIp88H/bR0F8X
	 RepK0UA8g7NFua8pVZyZfGw9g0TwUAiBKUVsFR54TI6Zx/ZXaHZbUC+dmXorXS3HX4tS/
	 2ZE4Zz4/FrmnHAUSbGEiP/CMQYiMLwISE/l12atTgVKXyZjrrYgZWd1fovodMDCVYWDwB
	 7Fc6cJJzRdU63bGSq1xDtZaZJNnYY/6S2sWoEzoPmmigVqrOEcHrfpRePmemj97U1bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SCIY4lo1;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03294606A332
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03294606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SCIY4lo1
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso1565062a12.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410617; x=1797015417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZcsXTVFOknnM6ZfFgRfzF+e5HOVCosSf966U4kJIbw=;
        b=SCIY4lo1tUwFM5BY29cXYXFkHg/s3LkjNqFNlgrzrYqOhu4PPFdF8V47VnuZdFS8YP
         lKC5MBBFGW0tGAvqcNbiEMSkuqg/geO8CUsSz4JB0mt79hjF3NAoSCjPLrw2rg4QwgkV
         Pe6fhATTn1PZZUOpy8NMzdNp6zMkBMQLNVo8fuLQKDN34Uxh+v7RvJScV94s3130Ofp4
         mOAGkvehmMo1GQ64XkRl9DdZeyVbitiCqHJok8DSA8gHA5S4gUCryZM4kSWV0ihvgx4x
         kQ3Nn+Pe5aJhq+97eqeI7NsQhFG2BoWFMDWfsXMQ6uYybre/Y7w8ZXdvL9w6czcmjlWF
         yJeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410617; x=1797015417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eZcsXTVFOknnM6ZfFgRfzF+e5HOVCosSf966U4kJIbw=;
        b=QQ8U1141hpUqYCfAIKo+O4GFAdryC0Xhj1X1rjJnkHbEpXnl91U0ZCfqQS6JuG8ENY
         0z1lrkxzG6F8uZhz50uUwC44BuvPfBaDJ7DOJJaDKJDTiZd/JhEMX/4OOY9taxMV1Y44
         FuGUYSMNETJKo8GhDePafuZZh7p9Gw0FWCOvM3czwSRwfcdyYSZ/MX3Pzd/kebM2Ppeu
         +WTKw91jOSjySGwZ811luGy2jZb4nihnaJaraB2NOv939O5hHCpLPZgsOqXQ6Ppg+nUy
         z+ewhgxcvUSiT4+JJnYahGnlQXz6rqOixOVEzG4wpGpviQe/oZ4APDCO6dLOw8IFxYWS
         2Bdw==
X-Gm-Message-State: APuU4Z8FA8fiWPBkgvAJ3EKg2VIGKwwxkiVb+lCZvDQHyVMn/rFIf85V
	eSjV1HvgzNV6uIxmZjUqOLUQ/7foM9ObPjFmEsfYZAPe5nQHgieitcRB7xYz5l72w5o=
X-Gm-Gg: AZFdTZdSY0t2O4GFL7C7VDXVHpQKGCBIJTC1OKOpEFXH8P3HWRWRkqSfVeJflVIKKED
	C6Mun+z3+qDlZTthdnYbF7JF7JCWHi2LQaoYAwaoKwDnQFOv6UYnTiR78JGZFAn3BAzEITSEdS7
	of2nf3+6vEKEYvv//8a6TJefGcuSmJaJA9aV0hPtlFbFaU5h59SBgMAdw77KLeQFhtKa3LcLr2h
	xEbPjzqnCujRo7VAiHkBagRDGwaiRWc7xRS/deRn3/2CKuNJEQVcZjUB19x19JNTj+2jtO3dTgc
	Hkqy67XW52K9iB6qUJe4cmsimgcl8dufFscdyjLEXIhr51Nh6gmlSP7SmmzU0AkSo5K1ZqThW9B
	RYuL/QihqTUuw1aGfwJWKWZNRpgmOwETDTEUauRYlx+DXsHE87Mg85+X0cOmrLRXCpYgx+sCeM8
	BFhUOzfLBDn+l8zljiPzP7gJywgM8SpLgUOM5xy++I4WGHdoW1G0SFTFMpeSiUf10nHdRvWgP1M
	2uUwBGGCOOBIjgHqgiBeNVJt7gpzP0ytttasOmOBSRIlye/O01xaKfnvKTfu34FCj83Sa4FRxCj
	gxo/R0nfkqqOnhOc60Y8VEPlZ8szWtJSBwTdd3t7PYKVUyqgkHdEixysKXLjGNFXIrqQPsk=
X-Received: by 2002:a05:6402:1f84:b0:6b7:e902:5dfd with SMTP id 4fb4d7f45d1cf-6bcc1c0e8acmr2182323a12.41.1796410617292;
        Fri, 04 Dec 2026 10:56:57 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00d2b2sm1197070a12.35.2026.12.04.10.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:56:57 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: netdev@vger.kernel.org
Cc: pavan.chebbi@broadcom.com,
	michael.chan@broadcom.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Magnus Lindholm <linmag7@gmail.com>,
	Prashant Sreedharan <prashant@broadcom.com>
Subject: [PATCH net 1/6] tg3: defer reset work when RTNL is busy
Date: Fri,  4 Dec 2026 19:54:45 +0100
Message-ID: <20261204185640.2332668-2-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204185640.2332668-1-linmag7@gmail.com>
References: <20261204185640.2332668-1-linmag7@gmail.com>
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

Close and suspend cancel reset work under RTNL. If the worker waits for
RTNL, the caller cannot finish canceling it. Use delayed work and retry
one jiffy later when rtnl_trylock() fails.

A driver audit with Codex identified the lock cycle. The reproducer
queued the worker under RTNL and canceled it before releasing RTNL. On a
BCM5718 the worker deferred and cancellation finished in ten trials. In
a separate trial, releasing RTNL let the worker reset the port. The
deadlock in the original code was inferred from the locking order.

With all six patches on a BCM5718, ring_reconfig.py passed channels and
skipped reconfig_tx_stall (no combined channels). Changing ring sizes
resets the PHY on this 5717-class ASIC. The ringparam traffic check
timed out at 1 RX / 31 TX with a nominal five-second startup window.
Peer reachability took 8.7 seconds at that depth in a separate run. TCP
then passed in both directions.

Fixes: db84bf43ef23 ("tg3: tg3_reset_task() needs to use rtnl_lock to synchronize")
Cc: Prashant Sreedharan <prashant@broadcom.com>
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 drivers/net/ethernet/broadcom/tg3.c | 16 ++++++++++------
 drivers/net/ethernet/broadcom/tg3.h |  2 +-
 2 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/tg3.c b/drivers/net/ethernet/broadcom/tg3.c
index 95827df4cf6a..86ef8e438988 100644
--- a/drivers/net/ethernet/broadcom/tg3.c
+++ b/drivers/net/ethernet/broadcom/tg3.c
@@ -7238,13 +7238,13 @@ static int tg3_poll_work(struct tg3_napi *tnapi, int work_done, int budget)
 static inline void tg3_reset_task_schedule(struct tg3 *tp)
 {
 	if (!test_and_set_bit(TG3_FLAG_RESET_TASK_PENDING, tp->tg3_flags))
-		schedule_work(&tp->reset_task);
+		schedule_delayed_work(&tp->reset_task, 0);
 }
 
 static inline void tg3_reset_task_cancel(struct tg3 *tp)
 {
 	if (test_and_clear_bit(TG3_FLAG_RESET_TASK_PENDING, tp->tg3_flags))
-		cancel_work_sync(&tp->reset_task);
+		cancel_delayed_work_sync(&tp->reset_task);
 	tg3_flag_clear(tp, TX_RECOVERY_PENDING);
 }
 
@@ -11262,10 +11262,14 @@ static int tg3_restart_hw(struct tg3 *tp, bool reset_phy)
 
 static void tg3_reset_task(struct work_struct *work)
 {
-	struct tg3 *tp = container_of(work, struct tg3, reset_task);
+	struct tg3 *tp = container_of(work, struct tg3, reset_task.work);
 	int err;
 
-	rtnl_lock();
+	/* Close and suspend can cancel this work while holding RTNL. */
+	if (!rtnl_trylock()) {
+		schedule_delayed_work(&tp->reset_task, 1);
+		return;
+	}
 	tg3_full_lock(tp, 0);
 
 	if (tp->pcierr_recovery || !netif_running(tp->dev) ||
@@ -11299,7 +11303,7 @@ static void tg3_reset_task(struct work_struct *work)
 		tp->irq_sync = 0;
 		tg3_napi_enable(tp);
 		/* Clear this flag so that tg3_reset_task_cancel() will not
-		 * call cancel_work_sync() and wait forever.
+		 * call cancel_delayed_work_sync() and wait forever.
 		 */
 		tg3_flag_clear(tp, RESET_TASK_PENDING);
 		netdev_unlock(tp->dev);
@@ -17829,7 +17833,7 @@ static int tg3_init_one(struct pci_dev *pdev,
 #endif
 	spin_lock_init(&tp->lock);
 	spin_lock_init(&tp->indirect_lock);
-	INIT_WORK(&tp->reset_task, tg3_reset_task);
+	INIT_DELAYED_WORK(&tp->reset_task, tg3_reset_task);
 
 	tp->regs = pci_ioremap_bar(pdev, BAR_0);
 	if (!tp->regs) {
diff --git a/drivers/net/ethernet/broadcom/tg3.h b/drivers/net/ethernet/broadcom/tg3.h
index a9e7f88fa26d..e5716a969e00 100644
--- a/drivers/net/ethernet/broadcom/tg3.h
+++ b/drivers/net/ethernet/broadcom/tg3.h
@@ -3372,7 +3372,7 @@ struct tg3 {
 
 	struct tg3_hw_stats		*hw_stats;
 	dma_addr_t			stats_mapping;
-	struct work_struct		reset_task;
+	struct delayed_work		reset_task;
 	struct sk_buff			*tx_tstamp_skb;
 	u64				pre_tx_ts;
 
-- 
2.43.0

