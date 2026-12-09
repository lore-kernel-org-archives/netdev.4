Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785535;
	b=se9E0SRDMvyVkZPnNc3jlTu8GKQleN/N7oaDcw1UV5AxcVa9PKEP8l5Wh86c0HeapGa7
	 PQVsm6xUVfK+RDJSqKYZrpB6w/+/0zZjTi8luVXMHc5IAZTX9yszeIuGopxHbBqUkC5DU
	 GMK8T/+7EOeElfPuel+kFx7v+DuJnn9aAyw4Wm4wX66iTucXp+QXccmy3EALckSAl17GA
	 KOiT2K3As8kaGeJuj39PVgqD/x9xMs1v5rs4aXgRgWn2KBkZF0IwFBbcoSoXFtTnOwo8P
	 z6W2K76llsALYMQ25PXmGdPT4upM4KGzpuLQzHVyG4mgc6LQ7uQ6Jy7pM6vegYBBXag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XnGy5sd/3c06ruDaeGcKd42hM297TiSZVdZmmWKS/Bg=;
	b=CbtluIjdYBMrIpmTRyQaN52yf2N3WPIVf8x93dSXbGxXpzrirm3yO/HH/rDKPZCJ/zPo
	 GtWxAffTHhVABsI18Cf153loLIhpq0A3p7femkcjbEfv2Q2V9caY8eunfprUI0bgd4JwM
	 kFvdWG82iFEUWlnVYphg23lJp1ciBgBP86phiwj+CMm17PYJMQIJH7XZCHRW+LvPVWJ3j
	 oEbznu2F0dnxVD3Bg6Xxo1j0Fz7Nt0oAxsOzSsGVogkp7AHBzY97amLdgiPMaynJXccQm
	 urRPLR33U1IpRP1wSf90qIBs4ozN16sbYlosc8w9oRhR0ven44Xb1qOg4iL5o5sg1IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="l/JctF95";
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46AE606A333
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46AE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l/JctF95
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495af07676so88710185a.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785534; x=1797390334; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XnGy5sd/3c06ruDaeGcKd42hM297TiSZVdZmmWKS/Bg=;
        b=l/JctF95E4oWqFwAQMMjEFvO7hEuleOVkA1hTUKPC5ESUWFiexn3Gj7yDJZsewW7C0
         4LlM1o8WELgRX/1pUPotGOg1gKf64+aH0/XJ8mcWA5VZtghIrVtZzlcqYEXaiEfhDZkZ
         ZzVxJMvQ60KFf8fIwJwXOG3hSOsZ2j55w1qKFSvvpLszWM1oCZbsu1U7gU0+N8eHS5Tu
         veoimJHBeXsLGxR4hofsg3sja4ng9ZTInCSrrsGPfNdNnXpL5C+1xz35e/EtCYgW0uo2
         9dqIFmTb4uVwSK0GCBGVvtiZgrL1NJmN1F1v8T0SZ3ijKv3e3+G2c8eGMa0gJ5FQUCEG
         Magw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785534; x=1797390334;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XnGy5sd/3c06ruDaeGcKd42hM297TiSZVdZmmWKS/Bg=;
        b=MpXBQnMSbg7pyRsiew5yNIkzAnMqT4vvG5xyoEL/hT9QJLvVi3Lw8Q/YYjXOqWA28z
         8vlA6fVOYDuvf7kSCxHOaJaSI4ds827a+0hyam6AEd5Emx+5Qor1k0cjuTXYYIY/HNTc
         H0mpZZhhbNeuduVdpRY6eTTzihEM34TucFpjk8g0eieXh6kaidnXsc6PFd4EtymPmso/
         lNx0Kz9AHGn6O1njWg4FCl2FEcpDP+yJRsu/cMJMG7zTx6vlXWg4C5JYVN8/bFDU06ZC
         XxvpV8RYFWCS1tt4oT9Re90jo2YQKLguGDCKfowsZkAFrXNKTTpZCMhrVIgyTDTrE4sK
         wBpQ==
X-Gm-Message-State: APuU4Z/bdc4mADspj+tPOD4EpBmDi+3hkCHWovJJLkHieaE0hojZ0Dm5
	4L919EFa20RQPRcBt2Sa+uwN3J2Wa9EMex/XKfkbRWWYnrYE1MyWOqVYYMpqSCnTIVrl5vLC5Rm
	6vOACDVB5mA==
X-Received: from qkf21.prod.google.com ([2002:a05:620a:a215:b0:945:ea5e:43b2])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:19a7:b0:949:90a3:3ccb
 with SMTP id af79cd13be357-94ac2e9c651mr263854585a.61.1796785533708; Tue, 08
 Dec 2026 19:05:33 -0800 (PST)
Date: Wed,  9 Dec 2026 03:05:21 +0000
In-Reply-To: <20261209030522.1257086-1-jmoroni@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209030522.1257086-3-jmoroni@google.com>
Subject: [PATCH iwl-net 2/3] RDMA/irdma: Wait for reset completion before
 releasing memory
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
	tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, jay.bhat@intel.com, 
	joshua.a.hay@intel.com, madhu.chittim@intel.com, mustafa.ismail@intel.com, 
	Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"

Once a reset is pending, irdma rejects every CQP command, but the
hardware keeps running until the reset actually happens. Destroy
verbs issued in that window are problematic because:

- irdma_dereg_mr() fails with an error code. If this occurs during
  process exit or device removal, it results in an IB core warning
  and any pinned pages are leaked.
- QP, CQ and SRQ destroy ignore the failure and free queue memory
  that the hardware may still be using.

Fix this by waiting for the AFTER_RESET event from idpf whenever a
destroy related CQP command fails due to a reset, and then return
success.

If the event does not arrive within 30 seconds, or before the core
device is removed, the command fails as before.

The wait only applies for idpf. ice and i40e do not send the event
and are unchanged but will be fixed in a subsequent commit.

Tested on an idpf VF (GEN3 HW), with resets requested through a debug
hook that simulates a CQP timeout. Destroys returned 0, and five
resets with 8 GiB of registered memory left nothing pinned. With a
peer writing into an MR across the reset, nothing was written after
ibv_dereg_mr() returned in 10/10 runs. Without this change, writes
continued for ~23 ms in 3/3 runs. A dma-buf MR gave the same result
for deregistration and for a revoke by a test exporter (5/5 each).

Fixes: d5edd33364a5 ("RDMA/irdma: Add GEN3 core driver support")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/infiniband/hw/irdma/hw.c         |  2 +
 drivers/infiniband/hw/irdma/ig3rdma_if.c |  6 ++
 drivers/infiniband/hw/irdma/main.h       |  5 ++
 drivers/infiniband/hw/irdma/utils.c      | 74 +++++++++++++++++++++++-
 4 files changed, 85 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/irdma/hw.c b/drivers/infiniband/hw/irdma/hw.c
index 1d57b3c9f490..bc829ee716bb 100644
--- a/drivers/infiniband/hw/irdma/hw.c
+++ b/drivers/infiniband/hw/irdma/hw.c
@@ -2022,6 +2022,8 @@ int irdma_ctrl_init_hw(struct irdma_pci_f *rf)
 {
 	struct irdma_sc_dev *dev = &rf->sc_dev;
 	int status;
+
+	init_completion(&rf->reset_comp);
 	do {
 		status = irdma_setup_init_state(rf);
 		if (status)
diff --git a/drivers/infiniband/hw/irdma/ig3rdma_if.c b/drivers/infiniband/hw/irdma/ig3rdma_if.c
index b3e49e5bef10..f7f91c8fd82a 100644
--- a/drivers/infiniband/hw/irdma/ig3rdma_if.c
+++ b/drivers/infiniband/hw/irdma/ig3rdma_if.c
@@ -13,6 +13,8 @@ static void ig3rdma_idc_core_event_handler(struct iidc_rdma_core_dev_info *cdev_
 	if (*event->type & BIT(IIDC_RDMA_EVENT_WARN_RESET)) {
 		rf->reset = true;
 		rf->sc_dev.vchnl_up = false;
+	} else if (*event->type & BIT(IIDC_RDMA_EVENT_AFTER_RESET)) {
+		irdma_hw_reset_done(rf);
 	}
 }
 
@@ -182,6 +184,9 @@ static int ig3rdma_core_probe(struct auxiliary_device *aux_dev,
 	if (err)
 		goto err_cfg_rf;
 
+	/* idpf supports "reset done" notification */
+	rf->hw_reset_wait = true;
+
 	err = irdma_ctrl_init_hw(rf);
 	if (err)
 		goto err_ctrl_init;
@@ -211,6 +216,7 @@ static void ig3rdma_core_remove(struct auxiliary_device *aux_dev)
 	struct iidc_rdma_core_dev_info *cdev_info = idc_adev->cdev_info;
 	struct irdma_pci_f *rf = auxiliary_get_drvdata(aux_dev);
 
+	complete_all(&rf->reset_comp);
 	idpf_idc_vport_dev_ctrl(cdev_info, false);
 	irdma_ctrl_deinit_hw(rf);
 	ig3rdma_decfg_rf(rf);
diff --git a/drivers/infiniband/hw/irdma/main.h b/drivers/infiniband/hw/irdma/main.h
index 8c17a201c1fd..45cc2eda58d0 100644
--- a/drivers/infiniband/hw/irdma/main.h
+++ b/drivers/infiniband/hw/irdma/main.h
@@ -84,6 +84,7 @@ extern struct iidc_rdma_core_auxiliary_drv ig3rdma_core_auxiliary_drv;
 #define IRDMA_EVENT_TIMEOUT_MS		5000
 #define IRDMA_VCHNL_EVENT_TIMEOUT	100000
 #define IRDMA_RST_TIMEOUT_HZ		4
+#define IRDMA_HW_RESET_WAIT_MS		30000
 
 #define	IRDMA_NO_QSET	0xffff
 
@@ -343,6 +344,9 @@ struct irdma_pci_f {
 	struct irdma_device *iwdev;
 	DECLARE_HASHTABLE(ah_hash_tbl, 8);
 	struct mutex ah_tbl_lock; /* protect AH hash table access */
+	struct completion reset_comp;
+	bool hw_reset_done;
+	bool hw_reset_wait; /* destroys wait for hw_reset_done */
 };
 
 struct irdma_device {
@@ -517,6 +521,7 @@ bool irdma_cqp_crit_err(struct irdma_sc_dev *dev, u8 cqp_cmd,
 			u16 maj_err_code, u16 min_err_code);
 int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 			struct irdma_cqp_request *cqp_request);
+void irdma_hw_reset_done(struct irdma_pci_f *rf);
 
 int irdma_modify_qp(struct ib_qp *ibqp, struct ib_qp_attr *attr, int attr_mask,
 		    struct ib_udata *udata);
diff --git a/drivers/infiniband/hw/irdma/utils.c b/drivers/infiniband/hw/irdma/utils.c
index 3efc4125bb59..5c5a03950a41 100644
--- a/drivers/infiniband/hw/irdma/utils.c
+++ b/drivers/infiniband/hw/irdma/utils.c
@@ -736,6 +736,64 @@ bool irdma_cqp_crit_err(struct irdma_sc_dev *dev, u8 cqp_cmd,
 	return true;
 }
 
+/**
+ * irdma_hw_reset_done - Signal that the hardware has been reset
+ * @rf: RDMA PCI function
+ *
+ * Called once the LAN driver reports that the reset took effect. Hardware DMA
+ * is guaranteed to be stopped at this point, so it is safe to release objects
+ * without issuing any CQP command.
+ */
+void irdma_hw_reset_done(struct irdma_pci_f *rf)
+{
+	WRITE_ONCE(rf->hw_reset_done, true);
+	complete_all(&rf->reset_comp);
+}
+
+/**
+ * irdma_wait_hw_reset - wait for a pending reset to stop the hardware
+ * @rf: RDMA PCI function
+ *
+ * rf->reset only means that a reset was requested or announced (the hardware
+ * may still be running). Wait for the LAN driver to report that the reset took
+ * effect, but only if the LAN driver supports the notification.
+ *
+ * Return: true if the hardware was reset, false if it is not known.
+ */
+static bool irdma_wait_hw_reset(struct irdma_pci_f *rf)
+{
+	unsigned long timeout = msecs_to_jiffies(IRDMA_HW_RESET_WAIT_MS);
+
+	if (rf->hw_reset_wait &&
+	    !wait_for_completion_timeout(&rf->reset_comp, timeout)) {
+		dev_warn(&rf->pcidev->dev,
+			 "timed out waiting for device reset\n");
+		/* Do not make every later destroy wait this long again */
+		complete_all(&rf->reset_comp);
+	}
+
+	return READ_ONCE(rf->hw_reset_done);
+}
+
+/**
+ * irdma_cqp_op_is_destroy - check whether a command destroys an object
+ * @cqp_cmd: CQP command
+ *
+ * Return: true if the command frees an object with memory subject to HW DMA.
+ */
+static bool irdma_cqp_op_is_destroy(u8 cqp_cmd)
+{
+	switch (cqp_cmd) {
+	case IRDMA_OP_QP_DESTROY:
+	case IRDMA_OP_CQ_DESTROY:
+	case IRDMA_OP_SRQ_DESTROY:
+	case IRDMA_OP_DEALLOC_STAG:
+		return true;
+	default:
+		return false;
+	}
+}
+
 /**
  * irdma_handle_cqp_op - process cqp command
  * @rf: RDMA PCI function
@@ -746,11 +804,15 @@ int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 {
 	struct irdma_sc_dev *dev = &rf->sc_dev;
 	struct cqp_cmds_info *info = &cqp_request->info;
+	bool wait_reset = cqp_request->waiting &&
+			  irdma_cqp_op_is_destroy(info->cqp_cmd);
 	int status;
 	bool put_cqp_request = true;
 
-	if (rf->reset)
-		return -EBUSY;
+	if (rf->reset) {
+		status = -EBUSY;
+		goto reset;
+	}
 
 	irdma_get_cqp_request(cqp_request);
 	status = irdma_process_cqp_cmd(dev, info);
@@ -779,6 +841,14 @@ int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 	if (put_cqp_request)
 		irdma_put_cqp_request(&rf->cqp, cqp_request);
 
+reset:
+	/* A destroy that fails because of a reset is not needed once the reset
+	 * is done. Wait for that so that the caller does not release memory the
+	 * HW may still be using.
+	 */
+	if (wait_reset && rf->reset && irdma_wait_hw_reset(rf))
+		return 0;
+
 	return status;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

