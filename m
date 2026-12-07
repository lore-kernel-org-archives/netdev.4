Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644161;
	b=4UKkLTb1dW8km+t2TPFSH82heG22GEYsv2Q+7lcBkX8DAATZtjgiNJxFymeIWOK0wQLB
	 jjDIKxe19MgL6AZf7/D64xIyFhIYRMDcGkaznNDJBlTVgI2bTdC8Wt3rX1bfqF5HXL3lr
	 xm54sMaVXUEwDyC0Rw6JNjkZ8HrozB43mlOj6oT05FZ+TNXkVkqaL65ngPHqWMSTh+bLI
	 +MGrIZwbv8NWxlOUjRNd2wJiOOEBAEBhH2g+rxGpI0/2SGbBmYoMIBgd2sjQVtSLwE8wG
	 lZr7Oi6bVE+UxPGwuBYQcauCKGJeJjCebdFo2z6mdkbgfEI2ANgiitnFM1rCyZdAgXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hLuaaQetuh8AsVVbL2meHYHRDtcK4Yepbwyfu9c8nGo=;
	b=3JPIBhOwVWJJRaEzSa0nQAFA2FTl0Nnsn3vzqdIHgr73zLjNDnTQQnDK/KQKmknB6d+l
	 jQYyno2Uvs2pDRzDIOjMWhiniwU+Lc1HQLF2uKGMsnZv/pnzYrt5oChOqpg9zf7x0pPl0
	 q4g8eWq+O1r67faC8cNbTK/pHyDX3cckJyn+GBY51Ddayw1R1LYKm9DIrobDlySQYI11P
	 tUdzMV6soqtPCWKvw/LYkftJzBnT6L4sxvr3zYwi2mv6slA4nnEGEi0kJ3z0tslEzme4z
	 4nGE34t8pRZAWAVPuhzhVwZo2FfiCSN4XVoyJjTX7SSeM9oBxUeuWc7ogf5Hd6IpNGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+GyjViP;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDBA606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 11:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FDBA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+GyjViP
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b6b22be970so1234937b3a.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 03:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644160; x=1797248960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hLuaaQetuh8AsVVbL2meHYHRDtcK4Yepbwyfu9c8nGo=;
        b=s+GyjViP7s3Z4LryI1dVf5Lzf9zqdNzO7AfqAaYtUygsrMnHYgPVbWkRcITj8ITiwJ
         ya+zTNOfFUEuvtBSrZMDAuRo/VRZwzV1K0qOK++r+Ais3wH95aPGtAzOxbMcz4E/kuLL
         v/5i6Kh2em2uTCmVIwF968tmXPUA8l401PgDOHTlDw9fVOMDjffwOIXqN76qmyvee21F
         l8yM7L1mJr4oacw58zZcHKF973C2aJJ3akBM0R4gV4JG3/C7cabhI1FlxzYk3HpoHDer
         ddOU2Pkl2hpcnVqR51RvEq0XlXMsbigaF96GjrrrCkAWianr7Zp9uLBa8GcidYruAgND
         2LrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644160; x=1797248960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hLuaaQetuh8AsVVbL2meHYHRDtcK4Yepbwyfu9c8nGo=;
        b=0m4p/cExWlETQ1qGLEoyNMjTkAPen5qG9nHlIqgwr5WdtxxknTJu9SvZIge1hXWvJ9
         x+GG8mc7JEUVtNRdJvF6IC5bsl3DR2JT4ge8TojxWO65/YsN+qh/JukO9uI8Yvmin6yG
         TsmmOGZTrRrRjK/85XSON2Rde9Sq/03hVqc37GkmFXljGV9hzL0WXu9t7IY9jvzhsp64
         lEsI3oh6Drz6fHzLi5L+Pb9qAFLtKQ+9pHB5YOB2VHXvFQlHmtPN8bVAPzFedrNv5Sm+
         e9UIf0usGRrzMzpqk3Eki9hmPcDmSiIxPZHsE6kkgHlh4zqasBzY2i94WbUyomFDxDzQ
         Yt2Q==
X-Forwarded-Encrypted: i=1; AL+hErHZDZczstOdXmb50eKeRo2US473InHi20LrXR/fnT7SLhhM6hgEiPS8lAaf+ujluGjfLd4Q7lA=@vger.kernel.org
X-Gm-Message-State: APuU4Z81XvQT/iAsXbEcY4pAqhdEB6MmD7cxrJbIJidi7es52B2gSq8W
	kF0th2qTVbdvREbYfUoWQ3g72a8gFDZ60TIT+WLDFuiFs7xJmibMKs72
X-Gm-Gg: AZFdTZeDSvpjw0olJ69geOYrBPPrk2DN3wCTkKi5CFq8+rDiKXcfdQLr/XoPOY1B3QZ
	MilSKbPlgVC/egZSzEY2SL95CR+zoRzF9UKORqdf+G3r1z75MVu7DM8IrLH2CtJX+4wgCEhMidg
	H/kaqf/VencuTIbajQhkV7TOJ3r6JgD2obZPTNBr2nihWZD2t9IzGu4YOf0ziZPe7mvDAFAQboN
	3AqiBAXkRsnYqBn+w/JIYRNFyNG9Wm8vij6fVvY2RnANz6zB8Mcc4x6esJk9ER036mCQvjQQcQO
	YIT4gyjaPpDlKHFqq7HHq+FGFyjwgY5g+ZmFY3eT/8kJpMmGFrb2gTsR4iUd3vRw0lpBCehDeJB
	0npEiTCSRFv55/2XTvR0kx93LxBFPoK/RuyWNpWQqamZ90y8gqTB4BV7bWv8Hy6BC6gtl7MGHQq
	SoWHK4aVkyhnvWs1O3OCiFg5EV8pGcRpn32B216cM31wDHfYRLHRwQXjENuznjC9FSDxWDgkZTN
	uS4W2oqrF1oDubMU+pfTk+wR3v7wl6/rjSskWpw/vU1LNL+RAp/d3ZK8M1Zuahk1p3C29o8L3Mh
	kaoHTsfm++IQ15DcMx9IBy2l2JxcQ8MQ0IxyPw/0ElrMohcnw+i9Jh2OzyL7L1S2Vq1CWZazkF1
	eOrjKRnQXghnGGhKqUsgiJTHyahdZTQlzimYujIVxPKxSr1k=
X-Received: by 2002:a05:6a00:2d21:b0:89e:ba55:119a with SMTP id d2e1a72fcca58-8de2e5ccef8mr10135513b3a.47.1796644159573;
        Mon, 07 Dec 2026 03:49:19 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm1588496b3a.26.2026.12.07.03.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:49:19 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/3] net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
Date: Mon,  7 Dec 2026 19:49:04 +0800
Message-Id: <20261207114906.2893788-2-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207114906.2893788-1-shunsheng1218@gmail.com>
References: <20261207114906.2893788-1-shunsheng1218@gmail.com>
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
clock calls are never made in atomic context: set ptp_clk_on after
enabling the clock, and clear it before disabling.  Clock
enable/disable calls are already serialized by single-threaded
fec_probe() and the RTNL lock in open/close and suspend/resume.

Suggested-by: Wei Fang <wei.fang@nxp.com>
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested individually with W=1 on x86_64 and arm64; applies cleanly
to net and net-next.  No physical i.MX FEC hardware is available;
verified in x86_64 QEMU (KASAN + lockdep) with fec_ptp.c under concurrent
hardirq, hrtimer, and /dev/ptp0 clock-gating stress (0 warnings).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/net/ethernet/freescale/fec.h      |  1 -
 drivers/net/ethernet/freescale/fec_main.c | 29 +++++++++---------
 drivers/net/ethernet/freescale/fec_ptp.c  | 36 ++++++++---------------
 3 files changed, 27 insertions(+), 39 deletions(-)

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
index f7636f23d1ebb..f4152a94cea41 100644
--- a/drivers/net/ethernet/freescale/fec_main.c
+++ b/drivers/net/ethernet/freescale/fec_main.c
@@ -2892,6 +2892,7 @@ static void fec_enet_phy_reset_after_clk_enable(struct net_device *ndev)
 static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 {
 	struct fec_enet_private *fep = netdev_priv(ndev);
+	unsigned long flags;
 	int ret;
 
 	if (enable) {
@@ -2900,15 +2901,13 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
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
+
+			spin_lock_irqsave(&fep->tmreg_lock, flags);
+			fep->ptp_clk_on = true;
+			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 		}
 
 		ret = clk_prepare_enable(fep->clk_ref);
@@ -2923,10 +2922,11 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 	} else {
 		clk_disable_unprepare(fep->clk_enet_out);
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
 		clk_disable_unprepare(fep->clk_ref);
 		clk_disable_unprepare(fep->clk_2x_txclk);
@@ -2939,10 +2939,11 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 		clk_disable_unprepare(fep->clk_ref);
 failed_clk_ref:
 	if (fep->clk_ptp) {
-		mutex_lock(&fep->ptp_clk_mutex);
-		clk_disable_unprepare(fep->clk_ptp);
+		spin_lock_irqsave(&fep->tmreg_lock, flags);
 		fep->ptp_clk_on = false;
-		mutex_unlock(&fep->ptp_clk_mutex);
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+
+		clk_disable_unprepare(fep->clk_ptp);
 	}
 failed_clk_ptp:
 	clk_disable_unprepare(fep->clk_enet_out);
@@ -5322,7 +5323,7 @@ fec_probe(struct platform_device *pdev)
 	}
 
 	fep->ptp_clk_on = false;
-	mutex_init(&fep->ptp_clk_mutex);
+	spin_lock_init(&fep->tmreg_lock);
 
 	/* clk_ref is optional, depends on board */
 	fep->clk_ref = devm_clk_get_optional(&pdev->dev, "enet_clk_ref");
diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 0574a1a187020..860f4b6955229 100644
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
+				spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 				dev_err(&fep->pdev->dev, "Error: PTP clock is closed!\n");
-				mutex_unlock(&fep->ptp_clk_mutex);
 				return -EOPNOTSUPP;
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

