Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882989;
	b=huiqpLIXhgFqEw2XMb1gy575cMdZcE5vE3xq4nYalmNNBNwu6gWfZ0KUlxRFAxXbShPG
	 MGAl/yFUWQO5R51xuJqR2Gc6PsTXOjnM0sCcq7ylo1Iv9twc90yksBehbmPo3ZQEK7MhK
	 Qqjz1oeAEGB2uTk9cMwMnWtK3R75IWoHpsjpgzFvBw7AMRB9uVTQ8QrwG1OOjGFbVQ7Xy
	 Y3m84UlHHXAIaif1rVhCiRNfd7qVAkr6sPdr8STAXEBYaDNwODCxhId4hYmX669t2OprD
	 zSa01pfDy9OWuMTM+BnKb1RWT3aqM3akwTgLTzSPYJrWp8fnYplL4PodGSXxWYC3b/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1rkATQZDC+vuoVXr1z1lkdsXpB6rLM/YtyZXJo8/2jE=;
	b=1S2IEGx0kqsHh3t9Ccs5x9WGItwgRw2NV8erHsZpdTz+F5sqYIwNX9+m3cHzDnJLaTCf
	 8z1LjCsGTvErVT61k+RMB9Ust10PsBJ7J+xYUgoX3Q+XeoqTpSFqtzw91DcWdHpfbMurL
	 isvYfZOL25oTObLqzqJoJPfVDd9ZEqBLt5+r2gSO7P+20yBiAlhMxUM8xHbXkUSPX2xSS
	 Dks3L5UAFvABm0E5ByiTw/d7CbZntTMYCKCwV89YtgVCZetVts7E+A+cQP3QFqgiXB7SP
	 25hbvhZRFrV1aqNF+oddJqn5kOJXHcAU56ExECodXwjgzXEP0sigPfbppyRC5nYapzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CNepO65R;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0771606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0771606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CNepO65R
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1063180b3a.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 22:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882988; x=1797487788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1rkATQZDC+vuoVXr1z1lkdsXpB6rLM/YtyZXJo8/2jE=;
        b=CNepO65RCyhXgsPfeYiirYyrApLkc07EaO2VtAn7SdzIQVUNdnO6gHTZT7ZU2pV1Sh
         lCBczwLK1S21qiNoiObXx2V218p06kRoBpgl5+gxNjSXIj8UOFOwGNzGYNLXBW/7OiIu
         1ZoegTgT9TQITMqojODMRDZ38tut9NNNPhpLNsSn9UNMsEDuLeLUVmgGzlxAw/IhW8Zx
         bPN2a1TH0fyXmJSiLqFiZQg/ESlY6zZ+8mpO2za46YH6IKgVfiGY6EY1TXqqjLArZoOl
         BBaGPYV6cEsGjxOQ7OC2aHWmMHKcUN3z6knERlM203ndrB0wSUqqF65GRVFmQQdXDuhN
         YMBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882988; x=1797487788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1rkATQZDC+vuoVXr1z1lkdsXpB6rLM/YtyZXJo8/2jE=;
        b=sAIlxKVodFkMgUVx9hLFP/tLmCw/CjrZqGQ36HH9yG5Oc6xJC3yJQVn3tT76SOJSqc
         U5SbEYr/fKRqLenT64ZdvVPlr8fJWPFuuv1woMdqgKIpiImVuqpzfcGzB+A/hs7RykWE
         6vZWBPbsJnaY0VGeHn9F7+prxKs+0QzGiuD/k+XsZ86WQ6OARjpMfNP3M2UbxfaTLgd6
         08xDjVfzF3tHlMxbqSXm72cYW5lWI9PLkiiaUHYZz39uCH0yDtB2TW+uQ1xeZEh2/uD6
         rNVq9aP9zeH58EowO1sQl/A8J4m1d54o/FHeymBCsYyYAPqEW/d9i+jtzbyn734hpbjN
         ki4g==
X-Forwarded-Encrypted: i=1; AL+hErFr3EqPYmYIqOsCn9fd0lXX6T2u2defZ2rmrO8cJET/HI3BF2ZPAweo/RfnO31zmT+F3t3YHss=@vger.kernel.org
X-Gm-Message-State: AB4q+uGV2h6Mpr26n1g+BJqJlvAhl9SIxmJlZToNGPnjlZ/XJTam9uxt
	HFSOA8XdOdqAB7nUrNDcrukm7hnc+2tTmr1U8koPvS2opz9MhseDbNUS
X-Gm-Gg: AZFdTZeSx+U2nJPlAEKfW+/mNJurTDkt624GB8muToIitn0OkoTjtROm3jxqrUxDazt
	fR2LbgsOSVo2NeOWlhqLCwTPn93SBbGSIMYvSiUwVz/FJLsnimeQOT4nAwVTi+Mp+ZajdJ/RBkU
	hQxuHaSGX0sQca1TYsdveK6Wr/E7rDxJZ2n7KgJZXVJxwC5hhaSv0jpYOCNYZxAW1tH+7XzYiz6
	a9iic0JIEfGsttq1kZsPlhD68cFfBT/hrBlJ/ox6U9VwfLEMPHandUocE4NdU4zk8EtG9xbwBYc
	B9S3/OAjFC5LrYbHYTHF9FSqS+2a3KOM2CD2EBCJjroHSp+m7FrtyD3Bj0/bRo7Cm4NQqjvETd6
	yMnLJOkxE+Xlfn5nb4opgvHKnaJNLW83h5xgTvrCvsvHs4cpkJT0Kob86byO/PgK+Hmn4mD04mp
	p8U85pJP6TEU1Kc237E2JeIc7jjOJwxXA7c4HZspkkGiAVCJsc+ILtHhHsxDIxf586QnRof8DMo
	jDeMpVKucWBQogs8D7pm0x1gP5/L59kvB8WgcHIKQc9I+IOwl63C/oT66QVgQb5KI2n61/XqFvW
	CznQDgYXIBQPaBAnjla2tgNAbXc1DK2URNtYCb03NYfHFcZZkLyep0sEYTLyE3JdF7iOoW/ptfU
	iQszBs0PWSFutxte/HJBk1Ikh13x8iaRMrT/WdPJqk/lwYtY=
X-Received: by 2002:a05:6a00:1414:b0:8e0:b06a:bf2e with SMTP id d2e1a72fcca58-8e50059d0b8mr5821868b3a.52.1796882988095;
        Wed, 09 Dec 2026 22:09:48 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm3035705b3a.0.2026.12.09.22.09.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:47 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Wei Fang <wei.fang@nxp.com>,
	Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 1/3] net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
Date: Thu, 10 Dec 2026 14:09:34 +0800
Message-Id: <20261210060936.3482778-2-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210060936.3482778-1-shunsheng1218@gmail.com>
References: <20261210060936.3482778-1-shunsheng1218@gmail.com>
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

Guarding PTP register accesses in atomic contexts such as
fec_pps_interrupt() and fec_ptp_pps_perout() cannot use the sleeping
fep->ptp_clk_mutex.

Remove fep->ptp_clk_mutex and protect fep->ptp_clk_on with
fep->tmreg_lock instead, initializing fep->tmreg_lock in fec_probe()
before fec_enet_clk_enable() runs.

Keep clk_prepare_enable(fep->clk_ptp) and
clk_disable_unprepare(fep->clk_ptp) outside fep->tmreg_lock so sleeping
clock calls are never made in atomic context: set ptp_clk_on only after
all clocks in fec_enet_clk_enable(ndev, true) succeed, and clear it
before disabling clk_ptp and the other clocks in
fec_enet_clk_enable(ndev, false).  Clock enable/disable calls are
already serialized by single-threaded fec_probe() and the RTNL lock in
open/close and suspend/resume.

Suggested-by: Wei Fang <wei.fang@nxp.com>
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Changes in v3:
- Use the existing unlock label in fec_ptp_enable() per Wei Fang's review.
- Set fep->ptp_clk_on = true only after all clocks in
  fec_enet_clk_enable(ndev, true) succeed, and gate clk_ptp before
  clk_enet_out/clk_ref/clk_2x_txclk on disable.

Compile-tested standalone with W=1 on x86_64 and arm64 (0 warnings);
checkpatch --strict 0/0/0.  Assisted by AI (Claude/Gemini); reviewed by
the author.

 drivers/net/ethernet/freescale/fec.h      |  1 -
 drivers/net/ethernet/freescale/fec_main.c | 32 +++++++++----------
 drivers/net/ethernet/freescale/fec_ptp.c  | 38 ++++++++---------------
 3 files changed, 28 insertions(+), 43 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec.h b/drivers/net/ethernet/freescale/fec.h
index 8831da37326b2..23b2b0ccd6034 100644
--- a/drivers/net/ethernet/freescale/fec.h
+++ b/drivers/net/ethernet/freescale/fec.h
@@ -600,7 +600,6 @@ struct fec_enet_private {
 	struct clk *clk_2x_txclk;
 
 	bool ptp_clk_on;
-	struct mutex ptp_clk_mutex;
 	unsigned int num_tx_queues;
 	unsigned int num_rx_queues;
 
diff --git a/drivers/net/ethernet/freescale/fec_main.c b/drivers/net/ethernet/freescale/fec_main.c
index f7636f23d1ebb..64814d9a0fde4 100644
--- a/drivers/net/ethernet/freescale/fec_main.c
+++ b/drivers/net/ethernet/freescale/fec_main.c
@@ -2892,6 +2892,7 @@ static void fec_enet_phy_reset_after_clk_enable(struct net_device *ndev)
 static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 {
 	struct fec_enet_private *fep = netdev_priv(ndev);
+	unsigned long flags;
 	int ret;
 
 	if (enable) {
@@ -2900,15 +2901,9 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 			return ret;
 
 		if (fep->clk_ptp) {
-			mutex_lock(&fep->ptp_clk_mutex);
 			ret = clk_prepare_enable(fep->clk_ptp);
-			if (ret) {
-				mutex_unlock(&fep->ptp_clk_mutex);
+			if (ret)
 				goto failed_clk_ptp;
-			} else {
-				fep->ptp_clk_on = true;
-			}
-			mutex_unlock(&fep->ptp_clk_mutex);
 		}
 
 		ret = clk_prepare_enable(fep->clk_ref);
@@ -2919,15 +2914,22 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 		if (ret)
 			goto failed_clk_2x_txclk;
 
+		if (fep->clk_ptp) {
+			spin_lock_irqsave(&fep->tmreg_lock, flags);
+			fep->ptp_clk_on = true;
+			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		}
+
 		fec_enet_phy_reset_after_clk_enable(ndev);
 	} else {
-		clk_disable_unprepare(fep->clk_enet_out);
 		if (fep->clk_ptp) {
-			mutex_lock(&fep->ptp_clk_mutex);
-			clk_disable_unprepare(fep->clk_ptp);
+			spin_lock_irqsave(&fep->tmreg_lock, flags);
 			fep->ptp_clk_on = false;
-			mutex_unlock(&fep->ptp_clk_mutex);
+			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+
+			clk_disable_unprepare(fep->clk_ptp);
 		}
+		clk_disable_unprepare(fep->clk_enet_out);
 		clk_disable_unprepare(fep->clk_ref);
 		clk_disable_unprepare(fep->clk_2x_txclk);
 	}
@@ -2938,12 +2940,8 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 	if (fep->clk_ref)
 		clk_disable_unprepare(fep->clk_ref);
 failed_clk_ref:
-	if (fep->clk_ptp) {
-		mutex_lock(&fep->ptp_clk_mutex);
+	if (fep->clk_ptp)
 		clk_disable_unprepare(fep->clk_ptp);
-		fep->ptp_clk_on = false;
-		mutex_unlock(&fep->ptp_clk_mutex);
-	}
 failed_clk_ptp:
 	clk_disable_unprepare(fep->clk_enet_out);
 
@@ -5322,7 +5320,7 @@ fec_probe(struct platform_device *pdev)
 	}
 
 	fep->ptp_clk_on = false;
-	mutex_init(&fep->ptp_clk_mutex);
+	spin_lock_init(&fep->tmreg_lock);
 
 	/* clk_ref is optional, depends on board */
 	fep->clk_ref = devm_clk_get_optional(&pdev->dev, "enet_clk_ref");
diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 0574a1a187020..2e634d3effddb 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -445,16 +445,14 @@ static int fec_ptp_gettime(struct ptp_clock_info *ptp, struct timespec64 *ts)
 	u64 ns;
 	unsigned long flags;
 
-	mutex_lock(&fep->ptp_clk_mutex);
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
 	/* Check the ptp clock */
 	if (!fep->ptp_clk_on) {
-		mutex_unlock(&fep->ptp_clk_mutex);
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 		return -EINVAL;
 	}
-	spin_lock_irqsave(&fep->tmreg_lock, flags);
 	ns = timecounter_read(&fep->tc);
 	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
-	mutex_unlock(&fep->ptp_clk_mutex);
 
 	*ts = ns_to_timespec64(ns);
 
@@ -479,13 +477,6 @@ static int fec_ptp_settime(struct ptp_clock_info *ptp,
 	unsigned long flags;
 	u32 counter;
 
-	mutex_lock(&fep->ptp_clk_mutex);
-	/* Check the ptp clock */
-	if (!fep->ptp_clk_on) {
-		mutex_unlock(&fep->ptp_clk_mutex);
-		return -EINVAL;
-	}
-
 	ns = timespec64_to_ns(ts);
 	/* Get the timer value based on timestamp.
 	 * Update the counter with the masked value.
@@ -493,10 +484,14 @@ static int fec_ptp_settime(struct ptp_clock_info *ptp,
 	counter = ns & fep->cc.mask;
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	/* Check the ptp clock */
+	if (!fep->ptp_clk_on) {
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EINVAL;
+	}
 	writel(counter, fep->hwp + FEC_ATIME);
 	timecounter_init(&fep->tc, &fep->cc, ns);
 	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
-	mutex_unlock(&fep->ptp_clk_mutex);
 	return 0;
 }
 
@@ -566,13 +561,12 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 			start_time.tv_nsec = rq->perout.start.nsec;
 			perout_stime = timespec64_to_ns(&start_time);
 
-			mutex_lock(&fep->ptp_clk_mutex);
+			spin_lock_irqsave(&fep->tmreg_lock, flags);
 			if (!fep->ptp_clk_on) {
 				dev_err(&fep->pdev->dev, "Error: PTP clock is closed!\n");
-				mutex_unlock(&fep->ptp_clk_mutex);
-				return -EOPNOTSUPP;
+				ret = -EOPNOTSUPP;
+				goto unlock;
 			}
-			spin_lock_irqsave(&fep->tmreg_lock, flags);
 
 			if (fep->pps_enable) {
 				dev_err(&fep->pdev->dev, "PPS is running");
@@ -604,7 +598,6 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 
 unlock:
 			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
-			mutex_unlock(&fep->ptp_clk_mutex);
 
 			if (ret)
 				return ret;
@@ -681,13 +674,10 @@ static void fec_time_keep(struct work_struct *work)
 	struct fec_enet_private *fep = container_of(dwork, struct fec_enet_private, time_keep);
 	unsigned long flags;
 
-	mutex_lock(&fep->ptp_clk_mutex);
-	if (fep->ptp_clk_on) {
-		spin_lock_irqsave(&fep->tmreg_lock, flags);
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	if (fep->ptp_clk_on)
 		timecounter_read(&fep->tc);
-		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
-	}
-	mutex_unlock(&fep->ptp_clk_mutex);
+	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 
 	schedule_delayed_work(&fep->time_keep, HZ);
 }
@@ -771,8 +761,6 @@ int fec_ptp_init(struct platform_device *pdev, int irq_idx)
 	}
 	fep->ptp_inc = NSEC_PER_SEC / fep->cycle_speed;
 
-	spin_lock_init(&fep->tmreg_lock);
-
 	fec_ptp_start_cyclecounter(ndev);
 
 	INIT_DELAYED_WORK(&fep->time_keep, fec_time_keep);
-- 
2.34.1

