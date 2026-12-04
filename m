Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410620;
	b=l0lokL2BuYD6yCrw8MSbh7j4XCOiccv9bZNW3XQesuN19OqHG5BxYFKStXBC05LfIWnb
	 Tjj/L7RTVeEUkD8EZYkHj4uSLaDh+kTALkUO6WT4YU2JcVUuviQn1yg62IsWKLG4efBoZ
	 ubsSNG81zyl3mHuavuzMkMPlsN778mhXxJ0L/C/3pnb4i+/2jFK3lhBnI95cycre3HmcF
	 vC+SwTdxSXaFaTBApvXaXFm2+GkXdpVrOlM84DaBByWTwMt254q/D/QXwraLGNSqPg734
	 fbAG3WDDuPl1SKTgy2hUVyhlpUqhzMebasRVRbb8JuICtuPpsre4Ak6nP/c3S/mbx7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Jz7goQh1YgpZSDcVZReCtkBPmOVOByfHvj1liRiIvoc=;
	b=NjF0lGVxstgURi2zAftBNx8HDBcH1H5eiOUhk9ZXkaVrlJYhR7c+TtWZbSEtqqU34YFD
	 NhyycEzcBZbk+rMcJ4zSYsk40Ry+oTQTrkZ5FcFcZiCY4kO4BL/1ptwPITEk/xEW+OoYI
	 YYNnsTTKxxgVdqBxh+Uv33ymmcyJuc3yOz1QZurJ0Z73GCDRedbQti/ShxuAaQcRQfSLL
	 3Vt3oPQmqZEDqcPhd05jirv5X6+asw9Evrd44rSKDrUN6eH7eBeN9Mtr/Q0Qy1PMTVWml
	 w/saFXaqahzHNwBmE9SS2cVzePqWNm+93ukFPwX7wzFaEW+56AqiVQtbA4Gja3smHRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QpdWJh36;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3274B606A33D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3274B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QpdWJh36
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso1419046a12.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410618; x=1797015418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jz7goQh1YgpZSDcVZReCtkBPmOVOByfHvj1liRiIvoc=;
        b=QpdWJh36AtbEiVsu5FnIFDSYLZ46Ekw5dv7HhoKhMWienLwiSHy9MzQUn4L1xshYu4
         qZBaGRJHyv3AmMTFP1raJjSW57v6mh2I5OobnvUZxu0f38SDtqPpnDCAXQlhXmb8Nph8
         RddTt3Q6MTh7r7tObdbhhntt8hCXXf6UbTqdluvkE57BKiY6lIhsfXkOEJKsPW1mPSX3
         SVDMcTh691Mmcw/snQOiQmt43/oemvAUkjkH55LKjiBwTLHYRhGvnuYfejL/ozAd0911
         5/r/wZ6Ri0ZryL1qb1rKIReJdr3b/c8JGRMaNUT8sHuHlI/sbnPNLFMyxGtd47S13ejz
         NHDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410618; x=1797015418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jz7goQh1YgpZSDcVZReCtkBPmOVOByfHvj1liRiIvoc=;
        b=zmLz66E7UBNJUBIICediUD9FwEBUuSgFP3uRq4YVGidQJb2BE1W/GR1VdOU5wdUH0X
         cl0jDE49t1dj7KKSVf3dfhx2N1R/XY3lSWP2g1F7TObtO4VHs930g8qXKrNA8qXGK022
         S7+UXV9w9xJql9Czcex5eCM63kNKL5FVh2HqzNI8p5otaP9J1+ORfq4RRYQCYLiOxbhC
         E1/m4ridRg/vwzxpq2YyS7E2BiWr74Wmp+GtjyaXwqOoQ+bxSd89vEvJZvHhyg1S61ve
         XzF6gNEZ0JoPtAqQmcjpy0Xbv/hd+ibkPID/BtZnVfITzaCHkcWy6e7xQy8I/omxo6t9
         riQw==
X-Gm-Message-State: APuU4Z/pjoLkw1ytZ5WK99a238SIu6RSsG8djNaPaez7R7tX9hh6AkIr
	Gd1Zc6LIDa8XowlNsFakofkSCPtZRudswsB3eWcl0ME/nmHHjN8AR4f/MxrKmNKGz0k=
X-Gm-Gg: AZFdTZcW93FGZf1UPnAjrt5/OQuTRbJTPYec65sG9ZV1uotmwtbw3ogOXp6pRwoB29N
	3NjfWrv2IabPA42QMFs3hXqQbdYM5V3stkrkF1ll7yQZnmv3KgfLE0HpjJxtT2G7p5cDdASpJ0W
	vaMMvj4dhw29cUXnMOccaKd4j/bSZFk0fx8SRxnEaN3ixykc4eiWLGtNjHQMOTo30OFAQa003G1
	/DkFqFh5RQKf5ppq4lAhRWT3acDKmtN8tzEMXg1lQ2ibZZPlohpa1XqbTHccTlcCII3VOKsnOTv
	nWN9MJvCWlvq2rZAL703OhVBUJlhcW5KWPuTsaDY9+f/zmb+pAxzeEfCB7XQodFX5gcmZAsZfif
	/glMaiYanYZa9pAzc3KSKN5XnekSKMs8bqrFX/YR1V0XZaWpxhJkxsfb8ZmGol5zvW3hQQHh5H5
	QCfrfscn7y0tAqsSxo42wNnTVgRT+1csR1sOTI9OAsUGvT8igs2DJTHjN89IbgPjFvzaoDVFvkZ
	RR+ZEY+Spq5BjFRhKq5X7a8XvgvnZKfr50vj4bjezxWmKV9+RnFvF9mAWVS8RBanGRmaobjfAHL
	m8u1p92w8eD6I21Te81f0dU1o+RoLgyHEB1KUluQ+bgrQ8wa+IkIw/eRoW3dRArofQBg8uY=
X-Received: by 2002:a05:6402:4598:b0:6bb:7b26:d07d with SMTP id 4fb4d7f45d1cf-6bcc0c29a95mr1792998a12.15.1796410618208;
        Fri, 04 Dec 2026 10:56:58 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00d2b2sm1197070a12.35.2026.12.04.10.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:56:58 -0800 (PST)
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
	Matt Carlson <mcarlson@broadcom.com>
Subject: [PATCH net 2/6] tg3: gate reset work across device teardown
Date: Fri,  4 Dec 2026 19:54:46 +0100
Message-ID: <20261204185640.2332668-3-linmag7@gmail.com>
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

Reset producers can queue work after teardown has canceled it. The
worker can then access suspended hardware or run after free_netdev().

Close the scheduling gate before draining the work. Reopen it after a
successful start or resume, and disable it permanently on removal and
shutdown. A boolean accommodates repeated stops and failed starts. Skip
self-cancellation on reset failure.

A driver audit with Codex found the race. A modified BCM5718 kernel
delayed watchdog work for three seconds. Close and PCI unbind each
canceled a pending reset. An earlier diagnostic injected -EIO during
reinitialization and exercised the worker's own close. The suspend and
post-free outcomes are inferred.

With all six patches on a BCM5718, ring_reconfig.py passed channels and
skipped reconfig_tx_stall (no combined channels). Changing ring sizes
resets the PHY on this 5717-class ASIC. The ringparam traffic check
timed out at 1 RX / 31 TX with a nominal five-second startup window.
Peer reachability took 8.7 seconds at that depth in a separate run. TCP
then passed in both directions.

Fixes: db2199737990 ("tg3: Schedule at most one tg3_reset_task run")
Cc: Matt Carlson <mcarlson@broadcom.com>
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 drivers/net/ethernet/broadcom/tg3.c | 70 ++++++++++++++++++++++-------
 drivers/net/ethernet/broadcom/tg3.h |  3 ++
 2 files changed, 57 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/tg3.c b/drivers/net/ethernet/broadcom/tg3.c
index 86ef8e438988..1cd7fc92aa96 100644
--- a/drivers/net/ethernet/broadcom/tg3.c
+++ b/drivers/net/ethernet/broadcom/tg3.c
@@ -7237,17 +7237,52 @@ static int tg3_poll_work(struct tg3_napi *tnapi, int work_done, int budget)
 
 static inline void tg3_reset_task_schedule(struct tg3 *tp)
 {
-	if (!test_and_set_bit(TG3_FLAG_RESET_TASK_PENDING, tp->tg3_flags))
+	guard(spinlock_irqsave)(&tp->reset_lock);
+	if (tp->reset_enabled &&
+	    !test_and_set_bit(TG3_FLAG_RESET_TASK_PENDING, tp->tg3_flags))
 		schedule_delayed_work(&tp->reset_task, 0);
 }
 
-static inline void tg3_reset_task_cancel(struct tg3 *tp)
+static void tg3_reset_task_retry(struct tg3 *tp)
 {
-	if (test_and_clear_bit(TG3_FLAG_RESET_TASK_PENDING, tp->tg3_flags))
+	guard(spinlock_irqsave)(&tp->reset_lock);
+	if (tp->reset_enabled)
+		schedule_delayed_work(&tp->reset_task, 1);
+}
+
+static void tg3_reset_task_cancel(struct tg3 *tp)
+{
+	ASSERT_RTNL();
+	scoped_guard(spinlock_irqsave, &tp->reset_lock)
+		tp->reset_enabled = false;
+
+	/* A failed reset closes the device from its own callback. */
+	if (current_work() == &tp->reset_task.work)
+		cancel_delayed_work(&tp->reset_task);
+	else
 		cancel_delayed_work_sync(&tp->reset_task);
+
+	guard(spinlock_irqsave)(&tp->reset_lock);
+	tg3_flag_clear(tp, RESET_TASK_PENDING);
 	tg3_flag_clear(tp, TX_RECOVERY_PENDING);
 }
 
+static void tg3_reset_task_enable(struct tg3 *tp)
+{
+	ASSERT_RTNL();
+	guard(spinlock_irqsave)(&tp->reset_lock);
+	if (!tp->reset_stopping)
+		tp->reset_enabled = true;
+}
+
+static void tg3_reset_task_stop(struct tg3 *tp)
+{
+	ASSERT_RTNL();
+	scoped_guard(spinlock_irqsave, &tp->reset_lock)
+		tp->reset_stopping = true;
+	tg3_reset_task_cancel(tp);
+}
+
 static int tg3_poll_msix(struct napi_struct *napi, int budget)
 {
 	struct tg3_napi *tnapi = container_of(napi, struct tg3_napi, napi);
@@ -11267,12 +11302,13 @@ static void tg3_reset_task(struct work_struct *work)
 
 	/* Close and suspend can cancel this work while holding RTNL. */
 	if (!rtnl_trylock()) {
-		schedule_delayed_work(&tp->reset_task, 1);
+		tg3_reset_task_retry(tp);
 		return;
 	}
 	tg3_full_lock(tp, 0);
 
-	if (tp->pcierr_recovery || !netif_running(tp->dev) ||
+	if (!tp->reset_enabled || tp->pcierr_recovery ||
+	    !netif_running(tp->dev) ||
 	    tp->pdev->error_state != pci_channel_io_normal) {
 		tg3_flag_clear(tp, RESET_TASK_PENDING);
 		tg3_full_unlock(tp);
@@ -11302,10 +11338,6 @@ static void tg3_reset_task(struct work_struct *work)
 		tg3_full_unlock(tp);
 		tp->irq_sync = 0;
 		tg3_napi_enable(tp);
-		/* Clear this flag so that tg3_reset_task_cancel() will not
-		 * call cancel_delayed_work_sync() and wait forever.
-		 */
-		tg3_flag_clear(tp, RESET_TASK_PENDING);
 		netdev_unlock(tp->dev);
 		dev_close(tp->dev);
 		goto out;
@@ -11727,6 +11759,8 @@ static int tg3_start(struct tg3 *tp, bool reset_phy, bool test_irq,
 		}
 	}
 
+	tg3_reset_task_enable(tp);
+
 	tg3_phy_start(tp);
 
 	tg3_hwmon_open(tp);
@@ -17833,6 +17867,7 @@ static int tg3_init_one(struct pci_dev *pdev,
 #endif
 	spin_lock_init(&tp->lock);
 	spin_lock_init(&tp->indirect_lock);
+	spin_lock_init(&tp->reset_lock);
 	INIT_DELAYED_WORK(&tp->reset_task, tg3_reset_task);
 
 	tp->regs = pci_ioremap_bar(pdev, BAR_0);
@@ -18156,12 +18191,14 @@ static void tg3_remove_one(struct pci_dev *pdev)
 	if (dev) {
 		struct tg3 *tp = netdev_priv(dev);
 
+		rtnl_lock();
+		tg3_reset_task_stop(tp);
+		rtnl_unlock();
+
 		tg3_ptp_fini(tp);
 
 		release_firmware(tp->fw);
 
-		tg3_reset_task_cancel(tp);
-
 		if (tg3_flag(tp, USE_PHYLIB)) {
 			tg3_phy_fini(tp);
 			tg3_mdio_fini(tp);
@@ -18241,6 +18278,8 @@ static int tg3_resume(struct device *device)
 	if (err)
 		goto out;
 
+	tg3_reset_task_enable(tp);
+
 	tg3_timer_start(tp);
 
 	tg3_netif_start(tp);
@@ -18285,9 +18324,8 @@ static void tg3_shutdown(struct pci_dev *pdev)
 	struct net_device *dev = pci_get_drvdata(pdev);
 	struct tg3 *tp = netdev_priv(dev);
 
-	tg3_reset_task_cancel(tp);
-
 	rtnl_lock();
+	tg3_reset_task_stop(tp);
 
 	netif_device_detach(dev);
 
@@ -18336,10 +18374,8 @@ static pci_ers_result_t tg3_io_error_detected(struct pci_dev *pdev,
 
 	netdev_info(netdev, "PCI I/O error detected\n");
 
-	/* Want to make sure that the reset task doesn't run */
-	tg3_reset_task_cancel(tp);
-
 	rtnl_lock();
+	tg3_reset_task_cancel(tp);
 
 	/* Could be second call or maybe we don't have netdev yet */
 	if (!netdev || tp->pcierr_recovery || !netif_running(netdev))
@@ -18462,6 +18498,8 @@ static void tg3_io_resume(struct pci_dev *pdev)
 
 	netif_device_attach(netdev);
 
+	tg3_reset_task_enable(tp);
+
 	tg3_timer_start(tp);
 
 	tg3_netif_start(tp);
diff --git a/drivers/net/ethernet/broadcom/tg3.h b/drivers/net/ethernet/broadcom/tg3.h
index e5716a969e00..c0f2cbab1b53 100644
--- a/drivers/net/ethernet/broadcom/tg3.h
+++ b/drivers/net/ethernet/broadcom/tg3.h
@@ -3373,6 +3373,9 @@ struct tg3 {
 	struct tg3_hw_stats		*hw_stats;
 	dma_addr_t			stats_mapping;
 	struct delayed_work		reset_task;
+	/* Serialize reset publication against gate transitions. */
+	spinlock_t			reset_lock;
+	bool				reset_enabled, reset_stopping;
 	struct sk_buff			*tx_tstamp_skb;
 	u64				pre_tx_ts;
 
-- 
2.43.0

