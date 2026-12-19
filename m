Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690804;
	b=2pwXa3iweAsGWJN4Atz4OrYtI+x1aow26jGpFBlIDRfZDBys13EcofYVrWm6mBF4zwvz
	 VVD1kPcVTQp5+F0k0+AA9PBv0uis/kd/ZisNCTuRcN6XxDW3dmpZM4EfE0xASy4WsMYuH
	 gU8okWbQUkD8wEN48cNfcDCV2uUeZ3BKgzvSdej3+9LtVoTWzPyrxbN/EXpe9S3R9fIYv
	 OnbjEVQysaAl+MRRT9tMvuh5lfoSwgquADKAaU+GWQ0cG4AJlMvUUt2rMCfVYPVaX1rjz
	 Zjbi1LNTaPnMKW5WPrtTn3IsaWZlzbQwL550iPbph0etuUoOe9kco9+yQccwGa35afA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tC57MSNRyEP4ahyRRbK+RYwGmCtqW5tbusjMZArrebo=;
	b=JmnEs5O0WdEtGvC+a0HVoDVm0hXmZkfmPhiR6nFtIYg+skpFIS4t/ToB5Wze09staS2f
	 BIEO0kb+rPY7SvPwV+Z27KVxad0bRM11IXTLPC6WUugB/Kqq5/80modFC+1uxMlvtqPCY
	 /NlQpSgYsKLWzvIk0faWACTbzUEVAFL+ux9VdGkS3UFqGJyNo9AGXFLLny8VSNOk8ikoy
	 qu0K01l71g6nc00FwHQdjulcB4L8oBDTWGeAuygimYaZLBbdkaFN9BpwqYKjJb+pYwY/K
	 dCCgMuC7o6/KcPoHAeOuFotrWfqlMc1BTwZ+LznedZZi7Jrlockqn3nLvwLz4eN9LUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xEPcCive;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A5C606A338
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A5C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xEPcCive
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa699ce1cso183272eec.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 06:33:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690803; x=1798295603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tC57MSNRyEP4ahyRRbK+RYwGmCtqW5tbusjMZArrebo=;
        b=xEPcCiveTaWYogc0ychA1cVjnMZvEB6QhIKWQ8USNK6FsDOpqvgNjhXQ/DJ3kdqmzN
         eIbN6eLg1/mim209Tz9CmaFoU12gd2ZpAzkLI/betMZ2o0wOc1uQQeGDyypcaVQg8KRX
         APdWRUCUiyEDpzfPDkVyChgZf4vMraizuDWleCbIYsNX354+KQmB1L/Hbf4WZSPWk9iG
         Ssk+59ZEcnzhCe8PPJicGMuTjUnDJLzN/u2jx2eMPxCqIvedTHlm/T1xzxYLKxxXNa1K
         CRgh6PifuVhXePYNWKHytJnXfYk0y1cMl9irUMcAcr2S3C6vTk61JNSLbrhcET6qTHwx
         yTTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690803; x=1798295603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tC57MSNRyEP4ahyRRbK+RYwGmCtqW5tbusjMZArrebo=;
        b=DEvU6J/0fIdSWUNrcg3U2bjnaGaWh3wcSO9frTGgEniWiVkUPnIICVpgduKF1YXBUQ
         EfHHFO6Xs91SxAP2uWqZOYQtNu/sHtrw8gkOullrrioY4+fKwgB4u6Oyc0WdWpzFndpM
         WYyzUjFpK6f7D1ooGIOVBH1v0y+xikJuvci39pOY1r4oRF0wuHyPYfycjpXujtK6wuoG
         LC7AFguD4C1F2BnAeT43vN99KzXMMP0aH263XyvwGIEAiLJY91fpE3iOlkyG3ODXkZYr
         f8zUdOFYc8d4jg7jl/FZTsm4i1gHOfT2Cq+Cx+v2+3P2wFJXaqSyMPQ1iCRJY7jlKqnb
         lmoA==
X-Gm-Message-State: AB4q+uHGHPpT4rNEPR7ptoa/2OlI102gHSByS3gGZTQDe1PA5hTyQxnZ
	UlIaomgBIDlYAqnrilqw2eUrvS/M33hCoOTv1/rSaLq26UlJwt5S5I1j5UMt2zqX+VI=
X-Gm-Gg: AZFdTZcn/7+CRJ1Ws+1siVwyMAZZnKHnNSRHAsx6LsRLRuM5qeGHaDbh1e2tAtw/vJj
	j0FLH1nDu5F2n15FXWNa5BwEp9ZK1VWl5fVRvVITwd9OLOMoNoy7dQpiDVPxPKb27TX/V1peaki
	MPqjHaoPnNUFWoNv3/69qsW+CkQIHQKpso8cCPPfKib9SXibxZzJ9toQTBopSGEnv0iAVasNE3k
	FKy9YlBne+h3dQwWW56808Y+XW4XI/sX80gsS/aWkwV7cZya4vU6Fc1doSiH+0iRdLRyPQXkylR
	ffH4j7u5vQF67jiBdSjiAYtWpvMm+CpSqYQ3BcdxS73w1lHAKnyVbVMxnq6wJiSsJIw3VPf5gxr
	S2bOictVuotk6aHlZnn80I6+WPcD8FJwQzuGxg/od4ZMoenCQ/fpfZoG2//JiYTqhPGM0fSG9YA
	Rff1Xeb6Az2GtuZb4amQ4c2dYXAxblnimyeZrKIlHqxzFXJjwhsYXrttckYhYfSaslPQCH5bFRj
	lBovzHXOoSIT2g8igqsm4LkUoCxZArkYAYmcfGI65m75P6aQBC1f9BKSM0PiWYV3GBiC7osr0zA
	06xWh1JxaVPG0e+koOh9ytViOzY514o228mW3jUdmmIGK0CyttV+U+cwp/Ujk3XiA/6Gq3TWZcb
	NsGwb5Z1sQee0qSsF+DzzHOJ7v61W/NbWfGZZrzFXIDeN+XQFZPnvYNH3slGTwbYtOCD+geIwcu
	lvxj+NT/zU/RMAGClQHwS/EMcJtt/Mng0zvaedsUk=
X-Received: by 2002:a05:7300:7243:b0:387:51ce:d2df with SMTP id 5a478bee46e88-38a9a3624c8mr2589676eec.26.1797690802697;
        Sat, 19 Dec 2026 06:33:22 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm6618767c88.3.2026.12.19.06.33.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 06:33:22 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	jiri@resnulli.us,
	arkadiusz.kubalewski@intel.com
Subject: [PATCH net v10 01/12] ptp: ocp: serialize SMA routing across sysfs, PTP and DPLL
Date: Sat, 19 Dec 2026 06:33:07 -0800
Message-ID: <20261219143319.46964-2-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219143319.46964-1-ahmadexp@gmail.com>
References: <20261219143319.46964-1-ahmadexp@gmail.com>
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

PTP pin verification started using the same SMA store as sysfs when
PEROUT pin assignment was added. The PTP core's pincfg_mux serializes
its pin requests, but sysfs does not take it. DPLL subsequently added
direction and frequency operations that access the same state and
registers. The MMIO spinlock protects individual writes, not a complete
route change or a reader's view of direction and registers.

Use a mutex in those SMA accessors and keep the spinlock inside the
register accessors. Initialize the mutex before resources can use
it and destroy it after the DPLL, sysfs and PTP callbacks have
been removed. The debugfs summary is not a whole-card snapshot.

Code review identified the locking gap. The missing SMA mutex
destruction was identified in the review forwarded by Simon Horman.
An out-of-tree host test uses the driver callbacks, controlled sysfs
and DPLL interleaving and modeled registers. No card was tested.

Fixes: 1aa66a3a135a ("ptp: ocp: Program the signal generators via PTP_CLK_REQ_PEROUT")
Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Link: https://patchwork.kernel.org/comment/27445092/
Link: https://patchwork.kernel.org/comment/27445189/
Link: https://patchwork.kernel.org/comment/27456767/
Link: https://patchwork.kernel.org/comment/27470194/
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 65 ++++++++++++++++++++++++++++++++-----------
 1 file changed, 48 insertions(+), 17 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index 625a85b2dc7e5..c5eaa014190c8 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -417,6 +417,7 @@ struct ptp_ocp {
 	u32			ts_window_adjust;
 	u64			fw_cap;
 	struct ptp_ocp_signal	signal[OCP_SIGNAL_NUM];
+	struct mutex		sma_lock; /* SMA routing and connector state */
 	struct ptp_ocp_sma_connector sma[OCP_SMA_NUM];
 	const struct ocp_sma_op *sma_op;
 	struct dpll_device *dpll;
@@ -3382,18 +3383,23 @@ ptp_ocp_sma_show(struct ptp_ocp *bp, int sma_nr, char *buf,
 {
 	struct ptp_ocp_sma_connector *sma = &bp->sma[sma_nr - 1];
 	const struct ocp_selector * const *tbl;
+	ssize_t len;
 	u32 val;
 
+	mutex_lock(&bp->sma_lock);
 	tbl = bp->sma_op->tbl;
 	val = ptp_ocp_sma_get(bp, sma_nr) & SMA_SELECT_MASK;
 
 	if (sma->mode == SMA_MODE_IN) {
 		if (sma->disabled)
 			val = SMA_DISABLE;
-		return ptp_ocp_show_inputs(tbl[0], val, buf, default_in_val);
+		len = ptp_ocp_show_inputs(tbl[0], val, buf, default_in_val);
+	} else {
+		len = ptp_ocp_show_output(tbl[1], val, buf, default_out_val);
 	}
+	mutex_unlock(&bp->sma_lock);
 
-	return ptp_ocp_show_output(tbl[1], val, buf, default_out_val);
+	return len;
 }
 
 static ssize_t
@@ -3433,6 +3439,7 @@ ptp_ocp_sma_store_val(struct ptp_ocp *bp, int val, enum ptp_ocp_sma_mode mode, i
 {
 	struct ptp_ocp_sma_connector *sma = &bp->sma[sma_nr - 1];
 
+	lockdep_assert_held(&bp->sma_lock);
 	if (sma->fixed_dir && (mode != sma->mode || val & SMA_DISABLE))
 		return -EOPNOTSUPP;
 
@@ -3473,11 +3480,13 @@ ptp_ocp_sma_store(struct ptp_ocp *bp, const char *buf, int sma_nr)
 	enum ptp_ocp_sma_mode mode;
 	int val;
 
+	mutex_lock(&bp->sma_lock);
 	mode = sma->mode;
 	val = sma_parse_inputs(bp->sma_op->tbl, buf, &mode);
-	if (val < 0)
-		return val;
-	return ptp_ocp_sma_store_val(bp, val, mode, sma_nr);
+	if (val >= 0)
+		val = ptp_ocp_sma_store_val(bp, val, mode, sma_nr);
+	mutex_unlock(&bp->sma_lock);
+	return val;
 }
 
 static ssize_t
@@ -5788,6 +5797,7 @@ ptp_ocp_detach(struct ptp_ocp *bp)
 		clk_hw_unregister_fixed_rate(bp->i2c_clk);
 	if (bp->n_irqs)
 		pci_free_irq_vectors(bp->pdev);
+	mutex_destroy(&bp->sma_lock);
 	mutex_destroy(&bp->cpld_lock);
 	device_unregister(&bp->dev);
 }
@@ -5838,10 +5848,13 @@ static int ptp_ocp_dpll_direction_get(const struct dpll_pin *pin,
 				      struct netlink_ext_ack *extack)
 {
 	struct ptp_ocp_sma_connector *sma = pin_priv;
+	struct ptp_ocp *bp = priv;
 
+	mutex_lock(&bp->sma_lock);
 	*direction = sma->mode == SMA_MODE_IN ?
 				  DPLL_PIN_DIRECTION_INPUT :
 				  DPLL_PIN_DIRECTION_OUTPUT;
+	mutex_unlock(&bp->sma_lock);
 	return 0;
 }
 
@@ -5856,12 +5869,18 @@ static int ptp_ocp_dpll_direction_set(const struct dpll_pin *pin,
 	struct ptp_ocp *bp = dpll_priv;
 	enum ptp_ocp_sma_mode mode;
 	int sma_nr = (sma - bp->sma);
+	int err;
 
-	if (sma->fixed_dir)
-		return -EOPNOTSUPP;
-	mode = direction == DPLL_PIN_DIRECTION_INPUT ?
-			    SMA_MODE_IN : SMA_MODE_OUT;
-	return ptp_ocp_sma_store_val(bp, 0, mode, sma_nr + 1);
+	mutex_lock(&bp->sma_lock);
+	if (sma->fixed_dir) {
+		err = -EOPNOTSUPP;
+	} else {
+		mode = direction == DPLL_PIN_DIRECTION_INPUT ?
+				    SMA_MODE_IN : SMA_MODE_OUT;
+		err = ptp_ocp_sma_store_val(bp, 0, mode, sma_nr + 1);
+	}
+	mutex_unlock(&bp->sma_lock);
+	return err;
 }
 
 static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
@@ -5874,16 +5893,25 @@ static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
 	struct ptp_ocp *bp = dpll_priv;
 	const struct ocp_selector *tbl;
 	int sma_nr = (sma - bp->sma);
+	int err = -EINVAL;
 	int i;
 
-	if (sma->fixed_fcn)
-		return -EOPNOTSUPP;
+	mutex_lock(&bp->sma_lock);
+	if (sma->fixed_fcn) {
+		err = -EOPNOTSUPP;
+		goto unlock;
+	}
 
 	tbl = bp->sma_op->tbl[sma->mode];
-	for (i = 0; tbl[i].name; i++)
-		if (tbl[i].frequency == frequency)
-			return ptp_ocp_sma_store_val(bp, i, sma->mode, sma_nr + 1);
-	return -EINVAL;
+	for (i = 0; tbl[i].name; i++) {
+		if (tbl[i].frequency != frequency)
+			continue;
+		err = ptp_ocp_sma_store_val(bp, i, sma->mode, sma_nr + 1);
+		break;
+	}
+unlock:
+	mutex_unlock(&bp->sma_lock);
+	return err;
 }
 
 static int ptp_ocp_dpll_frequency_get(const struct dpll_pin *pin,
@@ -5899,8 +5927,10 @@ static int ptp_ocp_dpll_frequency_get(const struct dpll_pin *pin,
 	u32 val;
 	int i;
 
+	mutex_lock(&bp->sma_lock);
 	val = bp->sma_op->get(bp, sma_nr + 1);
 	tbl = bp->sma_op->tbl[sma->mode];
+	mutex_unlock(&bp->sma_lock);
 	for (i = 0; tbl[i].name; i++)
 		if (val == tbl[i].value) {
 			*frequency = tbl[i].frequency;
@@ -5977,10 +6007,11 @@ ptp_ocp_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		goto out_disable;
 
 	/* Before the first error path that calls ptp_ocp_detach(), so
-	 * mutex_destroy() runs on an initialised mutex, and before
+	 * mutex_destroy() runs on initialised mutexes, and before
 	 * ptp_ocp_register_resources(), so this sentinel cannot overwrite an
 	 * adapter number the i2c notifier stores during registration.
 	 */
+	mutex_init(&bp->sma_lock);
 	mutex_init(&bp->cpld_lock);
 	spin_lock_init(&bp->cpld_adap_lock);
 	bp->cpld_i2c_adap_nr = -1;
