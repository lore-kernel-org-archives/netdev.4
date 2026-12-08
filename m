Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689970;
	b=fD64um7AMT/LmK1W68R8LI6gVPsdj4dJzcUtIkwaYH262gLNeEk4bUzhgBmmL+DbBWVH
	 z4wKM20iv8bftl7jryMx7gmbpAcDoGx99mA+zuce6JU4XZ+RqCP5d4QVBER+gPjC98q7q
	 TNJQdHFkOs3bZ5BurbMai4v+LfC9jZ4KD+atyrlDYniO6UKAhJ5kd2L4ByonAocpNlDXZ
	 5cHjvez9l9dDobh2vf253UxvxZ5gQ1SxClZ2GR9uc9L5heUBn+fSlhvig4vmstByGt+OK
	 CJ8TS901poa8mYe4TOx9MSx4rdAMQXutVA8Jvu1v7l/4yiP7JzNo0KuwU168dkG8LhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=65T3Mlj4/H7OjzavpBvH0KgWu9bH0QmabNsIBSmS+so=;
	b=agIEO/xI4KVnTwd7ejrbK6Y6jsFtoYeb2HC+Lv7dRcmrM7+zzV05IN4aIRTNmO64Gx+s
	 u+03Xhk6ZKj2JL2MwY6e8C6+H2s15IcL87lnpZwOtpSJaVmevBNqwLLq92S+FcZQw0so2
	 efwGW/+Hqjy5cCLJmF2VFET+p+LzZn+AmKUWFRoAFzp5uzo2FrhrVsvCg0R5mQVdo1gnf
	 5sF8veEkVVGXQM7yTpEvE4cbVkPIfvDTnZ3M0nAyan3NIv+Jj3x7842nRZEbW0izXD1Ze
	 YO9fx3icClNeaSw/80oeN8QQoUTI1bYXyqHwDnHIqcQ1GFyLx60LVuBiTx6Smc8XTlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kZ/Ltdma";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F06606A33A
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F06606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZ/Ltdma
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f12565so2824846c88.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796689965; x=1797294765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=65T3Mlj4/H7OjzavpBvH0KgWu9bH0QmabNsIBSmS+so=;
        b=kZ/LtdmaQH0CC+oQJBlFmc9GCEHweAYRutqnLwHGbYvFdObY//22weHaw6aoioQhTy
         21UQ+5LU8ncapYdZrjGEQ99QbiyjiHMoMdjbaex/avipxLEU+WdphhE8pgQAPdKQzoyo
         zAE9EZb8V5h+R4WS6Igf1EeEJLK6/OP8VyKJg9wHmI9JCzkz3+IhY0W3KoNQX9TA3Yei
         stqtMAQ/X+wTkyPuZid62rE9lVaZy97kHROtP8eHgKThbYdtslaR+QshmLPNgyHrUGor
         XrMhpBP2KhdlRNi1hk2/HKBTemY26JQlJytei6ck++CssJy5j0dwbJeAO9Wdmml9n/Dw
         KawQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689965; x=1797294765;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=65T3Mlj4/H7OjzavpBvH0KgWu9bH0QmabNsIBSmS+so=;
        b=t04x/ZgVRARTx40CIYvwk7+iZTY9MKKB89zIDvz5lUZBGxmt1lk1n0i3a9tFVIWbBq
         Kaxd/sCmJ+PU9brOBKnrgnoaw3kyCXhEw8rJ3TtPwn91uWIbbr81sY+rg++h8U513PmS
         JlH0YlI0zDgAVo027P12DdZRnpONI4bPXzba5f6zC2WCtUWXpDo5T1CZOfBCoJiL7n2q
         VvWuDe2dzj9A5AOqJpnyMhSalExf3LS1I2SnaSsH6vIN0ods/DyVH9w7AJwSU3GfaasK
         aau+0U35LxSWBY0fiBum+w1bmwFRoWV5RsSrkiEQ5JDHeQmwqgaLQ6G4vjz/N58Pa7Gj
         nU6Q==
X-Gm-Message-State: APuU4Z/ENVst/8jnc4qtI4/1KN6uoN42mMMfMa78Yhvklsox4kyr5G7A
	sKf7IsMKyeGvDazWE5UOvj6fONvGIcKVJy8VjQPFvVuEDyVenFtac4BtH1vnxDbyOQg=
X-Gm-Gg: AZFdTZduXIVAgnvS5TkbDhDHQwGs0T9sBe2rIH7ykPbgA7GPxVyNYTYUGMpLzGTqnda
	mxdrimd4tr9pW5tVpemhgru9sI7zlIhKJZ4EA/h3PpFczIWB8JodOrDoVIFaQdrBPEv2nScRN6U
	fIBFhzhvdeX3L6DiXxyhDHkI6TtaDq+YdaAxNWMXRekIm6FsOtWUCy3rORCkGSzEPQC1VUb/3yV
	q4Pj9WGOggLshPeAGDFqCRkaI+qMdwW0ocDrDkb4Kcj+6QnkURWhaQAGKcG8yeC2yHRd24RI1aE
	s+GF7CQHJH4WlxTN3A06zj8bI1SEDPHgsfL3hbAOzv0YwTFUMpaDgkfqaBHURUjzRuceAopHyjK
	K7scLvCkxvc9HQTINelFUTPYDwa3ivGO+5VnWtlK98HabdIHiyaGnv2uscaisvyN08XlSNqJ32R
	L0NusJtdaJSpwxVFSy9KOCjMgKpylXm3I3ftc9Bm79stveHFi/5G/7H/P5WLhlJj68Xl34LRGYN
	vKovpRcpqP1nSWQwsO1YheDqqVPHqW2qTmeshDQbXAb8agjmt846GGFf8YxVvZoaIRLUgLb7rMV
	5ZJjDPk6MnBYWH/4mE8zBSCPMWK39mq+2yOWJzXThEL4txACRrjbo7EfTMI/WjaLAc/VRxsvbTx
	sUh3lDnbsdmvHJA3pk4vwjNqJZruB3qbVQoRvlA+FDMWnQWR1jqmN8uzPvxHIaPnPXG2a//6XTY
	sh6mwWH77scfOJx0Xupg==
X-Received: by 2002:a05:701b:4346:b0:1b3:beea:eee5 with SMTP id a92af1059eb24-1b5d705ed11mr10151993c88.1.1796689965216;
        Mon, 07 Dec 2026 16:32:45 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm39761061c88.4.2026.12.07.16.32.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 16:32:44 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	arkadiusz.kubalewski@intel.com,
	jiri@resnulli.us
Subject: [PATCH net v8 1/8] ptp: ocp: serialize SMA routing across sysfs, PTP and DPLL
Date: Mon,  7 Dec 2026 16:32:34 -0800
Message-ID: <20261208003241.28083-2-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208003241.28083-1-ahmadexp@gmail.com>
References: <20261208003241.28083-1-ahmadexp@gmail.com>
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
protected by the MMIO spinlock, but that does not serialize the
whole route change or a reader's view of direction and registers.

Use a mutex around the SMA accessors in those paths. Keep the
spinlock inside the register accessors. Initialize the mutex before
resources can use it and destroy it after the DPLL, sysfs and PTP
callbacks have been removed.

Code review identified the locking gap. The missing SMA mutex
destruction was identified in the review forwarded by Simon Horman.
A host fixture runs the driver callbacks with a controlled interleaving
of sysfs and DPLL operations and modeled registers. No card was tested.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Link: https://patchwork.kernel.org/comment/27445092/
Link: https://patchwork.kernel.org/comment/27445189/
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 65 ++++++++++++++++++++++++++++++++-----------
 1 file changed, 48 insertions(+), 17 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index 625a85b2dc7e5..d5b5e85ddf31b 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -417,6 +417,7 @@ struct ptp_ocp {
 	u32			ts_window_adjust;
 	u64			fw_cap;
 	struct ptp_ocp_signal	signal[OCP_SIGNAL_NUM];
+	struct mutex		sma_lock; /* serializes routing and connector state */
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
