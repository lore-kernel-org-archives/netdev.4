Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922485;
	b=Udl+kXXp7W887Paz38elSMYg0cHZBy6QcHJ4UJdPX8ZCgY0Wiyqzr/FZWaSxgIWCL6DF
	 iV5iPdKGmjspJn40gjj4liLgsPgI0Jd38le3r36F5pQ3CR1UHvvhrucUvQQprg8qDi7/d
	 kp/jIozpTthqEbCCGsityGTNEEx6NJHidlW6s6CkHl/Njn5ajcIS1J4aOlCr3TFvwD+eq
	 8+KXSroKi1h0DuVPeMAPKy37leWgwf9Kd4DFZoxuNpALUe0Jg9JTsmUDtmivN/8D68j2+
	 cqJl3Gt9S7NBFcW/lI8IB+TAOcn64M1DE95BcVMYkhvcQxBjjrTO3KgMCmbC+cQXbkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o0hpHyf1FDW+G21vv+q0P/F82cRF/Ay2hst5fgrlWPA=;
	b=egqnr4B6dEGItcB+EBe6x2TlvXW083WQu2pk+sNWxzayhP+gk3nWLQcNDvzvutp21Yu6
	 wloskaFta/DOZ/3HFH8Chb9xrFwXj048wVb0RGvJGzFOQeoh5YEg0YZmDltg11pIgMXZs
	 /pUkSuFqXAB/gDFmhclDIOYD3UQZGUQJV6pbUhuytn8mTfcPIZxezgKJNPk5kTyUWF5Iy
	 tx2Wyb39bFhnsnSo8cP4/KjNcZAYga9dlWqugXlQgBjgEksgrQvEekqcmP5AeG9Ti4I6Z
	 Md2b4NRzbEoxR8H0pt5vdzZi2F7TVl4aXfk0nWP47Ihg7FBbVxkAgyuECRduCwPECeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzq6s0jk;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD699606A329
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD699606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzq6s0jk
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d60183f9so163634c88.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922484; x=1797527284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o0hpHyf1FDW+G21vv+q0P/F82cRF/Ay2hst5fgrlWPA=;
        b=dzq6s0jk7DdVYxeU/JGz6jORjFYV8q9iF6+uWikQlXkaglPwtrl6jeiw2gcppPBiRA
         hePvCDthpugMSStMopmFjlaM2+ECBCYDW3ELjzv0rM+g6yGRi+qu1EOFITzt5of0lhmB
         LU8hKVA7dFMLLDmZxGvXiR47mlUZaA6Cfejn4Zg4A9LB9tBp8/4XK1HA+wFK/I/HBSFW
         7rLfl8SMsMuvXntpcsXyOvJHISWP00m3WWj68t399KXn1iklFkfoFGx2vY6U1n/mo1aq
         KUMaXFNsOAXWqgSZZJvoGwSzVEEwP94HjdhUkymrskkF1sEnBw9nb5l01vzQxETdBtLK
         CLZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922484; x=1797527284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o0hpHyf1FDW+G21vv+q0P/F82cRF/Ay2hst5fgrlWPA=;
        b=vaIR2MhSaCncdki/XV0CR1ENcJLij8Sg601KN7sfsuEvBDqEEWp0KTsEeim31JjDhk
         fxGhTvyb1+sTe+kNq25W+1ZEEwncLISj/OXzB2IL4QfLaP9PDSxAcIbRUYm7Sl9COFI8
         OL1H1KgidJgyqHaRfl4kKuZKBXd5jUaJlVPxXKML77HG+EcdE/djlaj68vKUU+uiZhxd
         lClV33+J/wVsKVBKeM+6FitrY54EyVb9fszkdMnl0MTFwwa9uQnCIZgqrkE7f7IDLT7a
         R5K/KC0vTAq/1gKCKQVQ1mVPGQB921Jd0BlKBPBiLyRKd0CvjKL2qU7McZGjMmwmM7jw
         Kvew==
X-Gm-Message-State: AB4q+uFRWKJfM8LWlMbDZC2pOZEWyWpgEYaps6HqkiBMqqOKEGYOOyL6
	K4OrFosg2FiON8Vphc74EsViVRFQRM01eGDcY2KN5Eca5t08JoPiXWVAKIRB1h2gdK4=
X-Gm-Gg: AZFdTZcye5h5xjHI1HiePygJqUr4UVEXYBNsIcAK03v+M9JN+Up/33LIlrJMfD5IJd7
	fE7e7V5/VJTeLAxuyIiS4u70HIuY+V8D3LjFMueCDI74JDKcY2Wr/JGSR2xgq0YYUGHeiTx08gZ
	gS1TERQNsmpT+FPLvAUp+NzxbLxYdL/WdurKy+yv8ip4jLt3JPvCMDemeQ2F7wdflIYvTB1PyB4
	q5Xm/r7DDvHPRMirIuONLt2VGCfgP/X9xFRJ7rqT4seF8UqG0RZ5UWXgGRaq/FNF9fnTDMBS7Ud
	BANQ6NBg00SDvMlvXIG8f8YhMUd7TG6DUXlisPak/UI4aPGR5UkiIoTq3w15j6x505tuiNB1F36
	GmyoHuNVPqFqdj88XpkzSdTWNu+TrdvtYjrieBVH9nYq7tb9IzcWpEICXeyvqpHBUS1VUqUp9hm
	uvCmq956PdBoQJAoaepARsnnStZ9N8FZJpf/DjpBpH3ptuCfG8te7dZ+Pv6Q649crASPz8xRbWP
	pW2EEmB8o4QnBbIynH47cgiyy7osz3xQ2/SJUf8Qhhycc2JrcwoRX/de8YN8Bz8x67CUJNRhOSV
	oujjQW3JizQL8xvtzjklQ4LYkFZYcO+AZb61e6JZO/JSa88exwUZmCRVekUsGIMpG2HFsCuUILZ
	BYTN/BNp5VkIir9Ji5a1BTGua7DhqB4k4DyCnkXGZ4A3LVS5bZQAAivK0+dUdRzbG+qlwESUB0/
	0h1bC4MQ6Hhc+kYCtC3VWYLi/oBxNIWW/rD4ZQHUg=
X-Received: by 2002:a05:693c:26c3:b0:386:240c:19dd with SMTP id 5a478bee46e88-389bc32f03emr5859883eec.9.1796922483748;
        Thu, 10 Dec 2026 09:08:03 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm19996419eec.25.2026.12.10.09.08.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 09:08:02 -0800 (PST)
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
	jiri@resnulli.us,
	arkadiusz.kubalewski@intel.com
Subject: [PATCH net v9 1/8] ptp: ocp: serialize SMA routing across sysfs, PTP and DPLL
Date: Thu, 10 Dec 2026 09:07:51 -0800
Message-ID: <20261210170758.5783-2-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210170758.5783-1-ahmadexp@gmail.com>
References: <20261210170758.5783-1-ahmadexp@gmail.com>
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

Connector direction, enable state and routing are shared by sysfs,
PTP pin verification and DPLL. Individual register writes are
protected by the MMIO spinlock, but that does not serialize a route
change or a sysfs or DPLL reader's view of direction and registers.

Use a mutex in those SMA accessors and keep the spinlock inside the
register accessors. Initialize the mutex before resources can use
it and destroy it after the DPLL, sysfs and PTP callbacks have
been removed. The debugfs summary is not a whole-card snapshot.

Code review identified the locking gap. The missing SMA mutex
destruction was identified in the review forwarded by Simon Horman.
An out-of-tree host test uses the driver callbacks, controlled sysfs
and DPLL interleaving and modeled registers. No card was tested.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Link: https://patchwork.kernel.org/comment/27445092/
Link: https://patchwork.kernel.org/comment/27445189/
Link: https://patchwork.kernel.org/comment/27456767/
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
