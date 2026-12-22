Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904596;
	b=l3ynXG/gFh21Otizl2CfSUuff+SsqUc8ATz4+Zo5I6IT5FpYzxGUZzcRj1Ab7NUQQWti
	 hXvFNBKTrydm4ioi2srRbQ/nL0Y1XrcJiMmXAoZR+fqhTuOPsEuUoDo34oX2bACkDLBLy
	 ny3ZGaa70gsPW++vyOP0BMKcJKFoE+9zV0jOooJopvlSWNF3J93Oj0F29TQVhC8/Bi+uW
	 eHMFz1MOMTOuO5oWJvNovGXmjwhTup7R7aa15FQUmOgi1j3QuIwFHRt59gh+JBnS+05w9
	 CRFmnCRzd2YEZALfTGN48onFsgJaW6jB3e8Ma11Ltmh+/OXyffHDIUw4tFiHe4fbaeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zdl4DJeYyIxsua2c2vLZvLhSemASX+BKmdl5yrd2Ooc=;
	b=syQNzBoaYTofoNg8eSlWur/xxGe5l8grhNv046z7vBGIkVJrsx8/exu5rf2vzTTJBxvL
	 tISNMRBtO5uU7Eg5rklWfOdkJZTc10GJK8/4Vnnn1vxDodWK4/+48zwezRqtaHgdcHny1
	 7cRimcSGI36gnszgubjlec4JYlFI/NB18MLz70qRsW2EesIJIaocpm6mZHRJ96pEIXd7Z
	 X4Av9Z+3wI6XU6Fajuva/heBfQRnabOzu2QHk2w8awUgGqZMmvBEkq0Kj/+GUoy59G3D+
	 mUE0/2fymhpM3xbMy3i1S+/LKPZCkPUdZi5NFbgLi9jBeUiPnpg5ox3phLeZINyeBeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SDXjy/Ke";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEF2606A337
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEF2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SDXjy/Ke
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3869f03af6aso389047eec.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904595; x=1798509395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zdl4DJeYyIxsua2c2vLZvLhSemASX+BKmdl5yrd2Ooc=;
        b=SDXjy/KejOoJ1GMh7uAFI8L4RqpAdJJDFvW4E4f+GtWTpSj+6soeOaoC8OdBKF0n1c
         zIr5yS2mku7mHeh8yXrLL4K/k1sPNRK31Zz8jew99dGtLkDUAQy5os0i0E6FoiKp5Nc1
         L84+GNRxP25NiAOpihQtZ6lB7aCTNCANeiPKNe6BaVamIahplcqqhyLbjFNbCEBHAw5j
         nKhQ7cemDBmLyH8sa18X5oIDlakBFwEzV4tFEsSqLlVf9bDMbmyU0bu1MDb8q6qwMqoT
         Gz6KTCYxf7j1NYv98f0hnQZpeZ+7i/o99Af7KjOeY3SleQgj5UCXw2QD0ClojpLyZWu+
         n1Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904595; x=1798509395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zdl4DJeYyIxsua2c2vLZvLhSemASX+BKmdl5yrd2Ooc=;
        b=e+4Ndn/HnZYt8VohBk7FHbkOLNGHQu97Ko/IcdHp8Viigjv0+9da/gtmqb2rsuTY97
         coex4sCXhrHAOrLug8A+wsBG0U13so053k4TBSfklChZqvLmuccNalQ37FaH2yx/LS9m
         8iFM8i/sCR2T2XPeHI34Pnh/3rJBGE/J0D2pZVA/NMmwJCWcEX9RKIygRfdoKxEOPRS2
         8nnLq/Q008Q8xIsrCOUMpe26gn8MxTVINVou2eJc5JtoSi2ys/eomuskbrqQ9ZbjMieg
         6i+OG1gar2e5h+hof6aXHA7gLx7wIDAR/l120xXirGi0cAbXTgPPgENFHlHskUD3AfKX
         4aqw==
X-Forwarded-Encrypted: i=1; AL+hErEoY6nK1yD7M13Glgl3CjwstVrGtqpGrVljUBDzF7/BdIvP1SzeFaEvLq7ktbOPpqDEIfi1IHM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLX5gP3fKDGyLcGot5HOir9Ty2ZRRD3cgCZge2aJokWPHMdgjR
	uHDzD3PYMxYwLmRGnvv1DLApDfRe1JVuf60PU5paLRlhR9VQUfi6zfNZ
X-Gm-Gg: AZFdTZcILNMcx8CeT/mR5D4zWLcsqsB6OqtV45Yy9OWTr2BHwKWjO2NpoHnXKZBjDov
	KUk9z8EOeSmFi+In/wcmfueiZirjC6UtunufB2D6CWgM/w5Yt2d7EFNe3R1Et7v4u5bxooWBy9o
	r3fmikdmbtEi2J5DYpJLj3GFjr/YVOqDvvZBfHhnuIw8wDtwI68rdwoyKLNmbE4TCU4RGZh59Y1
	ENEpax2X3n2Ls9gexuVyQFuC9ghCJoz5JOJ3Maf6CXsr69qFa3oa9uC0q8M8epsmKq0gsg4U6ED
	YX1jHSp6vx/Ct4HX8Q/kwXusJF5RQA5RfSFAj2yyL3r3b9d0VcnRqRa3qSSFWR9hI82csxd6oiq
	tPRMgyh+uyz8/Wui04EivJ7AzA/VcEkHzPCqVWRJq1IpjaLeU2Wdedi3utSHXvq74t+n7OLskaj
	rsqCzxdJlxu2Bj4R/TpU7DAODaKj8aeQ46Aka3FsylUDuAbRICMCiK7mczm2fcLf6Se25Gk1nBc
	zUKAiit8BIDKn6iHczn7cALng8UXtSzi4hag8h4SGK8rT+bhEuMsKVTtZfVZGPdUjuHK1vowZpc
	rTyte7T/eZZ/xNbVYJ+H6wFaZojG0X+Vd1cPJeiCz2Ul13sOxYiXGE42zr3pszOPTTKrgiUNY+E
	iyNASPgBXNy6ti+HLdJV1FpoB4U7FNjIqk00VkA9PTV3Qb92Hjok721TNJ5vtcvfDVrPh
X-Received: by 2002:a05:7300:b597:b0:38a:adc5:4053 with SMTP id 5a478bee46e88-38b27a7cd2dmr738831eec.12.1797904594672;
        Mon, 21 Dec 2026 17:56:34 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm30703302eec.9.2026.12.21.17.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:56:34 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v5 1/3] net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
Date: Tue, 22 Dec 2026 09:56:22 +0800
Message-Id: <20261222015624.1526804-2-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222015624.1526804-1-shunsheng1218@gmail.com>
References: <20261222015624.1526804-1-shunsheng1218@gmail.com>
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

Tag this conversion for stable backporting as the prerequisite for the
following atomic PTP clock-gating fix.

This revisits commit b353b241f1eb ("net: fec: Use a spinlock to guard
`fep->ptp_clk_on`"), reverted by commit 01b825f997ac ("Revert "net: fec:
Use a spinlock to guard `fep->ptp_clk_on`"").
Unlike that attempt, initialize tmreg_lock in fec_probe() before its
first use and keep clk_prepare_enable() and clk_disable_unprepare()
outside the spinlock.

Suggested-by: Wei Fang <wei.fang@nxp.com>
Cc: stable@vger.kernel.org
Reviewed-by: Wei Fang <wei.fang@nxp.com>
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
 drivers/net/ethernet/freescale/fec.h      |  1 -
 drivers/net/ethernet/freescale/fec_main.c | 32 +++++++++----------
 drivers/net/ethernet/freescale/fec_ptp.c  | 38 ++++++++---------------
 3 files changed, 28 insertions(+), 43 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec.h b/drivers/net/ethernet/freescale/fec.h
index 8831da3732..23b2b0ccd6 100644
--- a/drivers/net/ethernet/freescale/fec.h
+++ b/drivers/net/ethernet/freescale/fec.h
@@ -600,7 +600,6 @@ struct fec_enet_private {
 	struct clk *clk_2x_txclk;
 
 	bool ptp_clk_on;
-	struct mutex ptp_clk_mutex;
 	unsigned int num_tx_queues;
 	unsigned int num_rx_queues;
 
diff --git a/drivers/net/ethernet/freescale/fec_main.c b/drivers/net/ethernet/freescale/fec_main.c
index 2d1478a2b0..804bad7fb1 100644
--- a/drivers/net/ethernet/freescale/fec_main.c
+++ b/drivers/net/ethernet/freescale/fec_main.c
@@ -2897,6 +2897,7 @@ static void fec_enet_phy_reset_after_clk_enable(struct net_device *ndev)
 static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 {
 	struct fec_enet_private *fep = netdev_priv(ndev);
+	unsigned long flags;
 	int ret;
 
 	if (enable) {
@@ -2905,15 +2906,9 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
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
@@ -2924,15 +2919,22 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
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
@@ -2943,12 +2945,8 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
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
 
@@ -5327,7 +5325,7 @@ fec_probe(struct platform_device *pdev)
 	}
 
 	fep->ptp_clk_on = false;
-	mutex_init(&fep->ptp_clk_mutex);
+	spin_lock_init(&fep->tmreg_lock);
 
 	/* clk_ref is optional, depends on board */
 	fep->clk_ref = devm_clk_get_optional(&pdev->dev, "enet_clk_ref");
diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 0574a1a187..2e634d3eff 100644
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
2.43.0

