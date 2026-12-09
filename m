Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785533;
	b=AjsmB9doCa0OOAsqSgo4sQzIU1u7tvOu+YX3+A2SdvSffztbNvNJuIghweyDNazpObjc
	 GZcHLcOG+DusxU0oxVB1fo40l1qjMGEPw2uKp7Fl0ccok1YLE/JeHiSba6xXDW58g/MwD
	 DDkf9H4XNdoq/wY9sBPIapmJD+btsv82OYXBDlfpAWH5LmDWsa60B852FWMGcL0mqtNk5
	 1ZQsiXW8hBfwvlxz5HYsU4MJROifrqvGdVbj+k/tXl8Sl5SGtxGT/6L2luU+U5iBWHWfX
	 3h8aNEPY6DCp/SM/8l4Hx1Yndod8qlt0e6twQy2sGdWRN4E8UQcpqerzVxxlfL92Rhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=CIbHd1eOLjBky8PBztT1h1K4fAyNo2mJV6fB/T2vhJI=;
	b=XdHmLNZRcsZ4EJPAxAIaB993ZUrVHo5FjUSsazGNGK9lRkSvKRWpW1Z006O3qpS8FEIT
	 qb+IItjHX1l5P7M1tLQFNdOJTka6+x/loEYW1Kyw1/1g5DU2wT59mLnwimtQz2Apknu8r
	 /TDMx4WsTsGSZcoRaaf1k/8Pti7W9TyqoYI/3p7PPGSNoJY4ti+u+0ngrqua1AD3jionc
	 uelD+QMrBMZ8MIi6qKkaAC13/46gf6+WlhHUfgtFuxiKYcFo5etBMDUSx48ju1cnxGRq1
	 cLmFAGXc1cd0PczHDNEOGM3L97RNEkE9HjETdmTh6AX9KxVWTbj1RiKZQ4gD1wvWOUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=puEy7WSL;
	arc=none smtp.remote-ip=209.85.128.197
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB43606A336
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AB43606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=puEy7WSL
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b155f4eb8eso9200047b3.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785531; x=1797390331; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CIbHd1eOLjBky8PBztT1h1K4fAyNo2mJV6fB/T2vhJI=;
        b=puEy7WSLepNUQMO6+19aUBQKiOadFnNNUqsXuy3GN1gSaoi+P/bIdvkZKhTAezwwOI
         NHOP8wFzpnm2EAznGPd2zcuh38z1esRWimQhmcFG73V+IomHzfoz9AeGqWQddJ0pcNSM
         S5/if14FcNMgo6Ul2JlbAxEmPtzB6Mk9VumZj6Ja2B5xL37svjfLGFNtIwQtHLseKqjF
         21hpoYcVwgf3RVYQzlkGJ50lRfeGwBFGkIhQzIf4gmk/utSf5eGCcUtjyeGsT1MDDUxP
         9goKLspgRtZ89ALn/GaCi6BiR5xrtP2jfNgH2tgGOzwQrAd+DMZ5ciuKJgQi8TLdB6cW
         bX3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785531; x=1797390331;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CIbHd1eOLjBky8PBztT1h1K4fAyNo2mJV6fB/T2vhJI=;
        b=Do7rE0ohp9Y28YfdavEMRv27TcFaiF0fMydqaH0h9qMl76nmZyTdbBfH2tPR0UrDxI
         mPd4aTHvCQbgmqGvBgDVKhMJtQhMHxKlJM42RBvQouZm+WbQWcdBqnM1GjUgodtbv3JO
         Z3L24+cfXsr4W41OJM3zLM6KZhrOwVAO9lF+h52G2gTDkXS+OqgxwjME3DnLISYPO+qY
         BEslu4McDuuiHxF51eNfXORFjQs4V0To5GeQ0IPOibuCPw6B6vFwV0Ifvp5JPm3iEXIw
         qxGJAd4SKXOgivkk4y11AXC3bNm7en6HR8kzc9/FP1ZnuUBpY7jK4aFs3vLQqgo/wWj7
         NeoA==
X-Gm-Message-State: AB4q+uGCgjPS0BFROdNqvXIZxX9wu3PvI0DvNNJTg/PRd18bNzCwe/4H
	x6vAumFMxduF91yMMp3oVOOBMTIReByxf4KuCFl5nQUNhujkgsfwBA5I5kU5Og5z5Kq1l4MNcP4
	FW+R8K13cnw==
X-Received: from ywtt20.prod.google.com ([2002:a05:690c:a594:b0:8b4:d8f1:cc81])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:690c:60c6:b0:8b4:da4e:ef2f
 with SMTP id 00721157ae682-8b735aa1493mr4253677b3.30.1796785531081; Tue, 08
 Dec 2026 19:05:31 -0800 (PST)
Date: Wed,  9 Dec 2026 03:05:20 +0000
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
Message-ID: <20261209030522.1257086-2-jmoroni@google.com>
Subject: [PATCH iwl-net 1/3] idpf: reset the device before removing the RDMA
 aux devices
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

On a driver-initiated reset (for example, an IRDMA CQP timeout),
the IDPF driver removes the RDMA aux device before it actually
triggers the HW reset. However, by this point, the IRDMA driver's
reset state has already been latched, which causes all CQP commands
to be dropped. As a result, the destroy calls made during RDMA device
removal free their memory without telling the hardware, which is still
running. This can lead to DMA-after-free.

Fix this by triggering the reset and waiting for it to complete, then
notifying IRDMA with a new "AFTER_RESET" event before the core is
deinitialized, which is where the RDMA aux devices are removed.

If the device never reports a completed reset, the reset task now gives
up before the core is deinitialized, so the core and the RDMA aux
devices are left in place and no AFTER_RESET event is sent. They are
intentionally left in place since the HW has not been confirmed to
be in reset, so removing them would potentially release memory that
may still be in use. IDPF_HR_FUNC_RESET stays set in that case, so
the driver keeps treating a reset as in progress.

Tested on an idpf VF (GEN3 HW) together with the irdma change that
waits for the event. In 3/3 test cases, the new event was emitted
about 3 seconds after the reset was requested. Prior to this change,
the aux device was removed ~2 seconds _before_ the reset was even
requested.

Fixes: bf86a012e676 ("idpf: implement remaining IDC RDMA core callbacks and handlers")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf.h     |  3 ++-
 drivers/net/ethernet/intel/idpf/idpf_idc.c |  5 +++--
 drivers/net/ethernet/intel/idpf/idpf_lib.c | 22 +++++++++++++++-------
 include/linux/net/intel/iidc_rdma.h        |  1 +
 4 files changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf.h b/drivers/net/ethernet/intel/idpf/idpf.h
index 98adaed4d3a2..311393e7a993 100644
--- a/drivers/net/ethernet/intel/idpf/idpf.h
+++ b/drivers/net/ethernet/intel/idpf/idpf.h
@@ -1027,7 +1027,8 @@ int idpf_idc_init_aux_core_dev(struct idpf_adapter *adapter,
 			       enum iidc_function_type ftype);
 void idpf_idc_deinit_core_aux_device(struct idpf_adapter *adapter);
 void idpf_idc_deinit_vport_aux_device(struct iidc_rdma_vport_dev_info *vdev_info);
-void idpf_idc_issue_reset_event(struct iidc_rdma_core_dev_info *cdev_info);
+void idpf_idc_issue_reset_event(struct iidc_rdma_core_dev_info *cdev_info,
+				enum iidc_rdma_event_type event_type);
 void idpf_idc_vdev_mtu_event(struct iidc_rdma_vport_dev_info *vdev_info,
 			     enum iidc_rdma_event_type event_type);
 
diff --git a/drivers/net/ethernet/intel/idpf/idpf_idc.c b/drivers/net/ethernet/intel/idpf/idpf_idc.c
index 9d3c55854477..7016b6548784 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_idc.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_idc.c
@@ -261,10 +261,11 @@ static void idpf_unplug_aux_dev(struct auxiliary_device *adev)
 /**
  * idpf_idc_issue_reset_event - Function to handle reset IDC event
  * @cdev_info: IDC core device info pointer
+ * @event_type: Reset event type.
  */
-void idpf_idc_issue_reset_event(struct iidc_rdma_core_dev_info *cdev_info)
+void idpf_idc_issue_reset_event(struct iidc_rdma_core_dev_info *cdev_info,
+				enum iidc_rdma_event_type event_type)
 {
-	enum iidc_rdma_event_type event_type = IIDC_RDMA_EVENT_WARN_RESET;
 	struct iidc_rdma_core_auxiliary_drv *iadrv;
 	struct iidc_rdma_event event = { };
 	struct auxiliary_device *adev;
diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index f0ebc0f18620..795e1f15cfa5 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1939,15 +1939,16 @@ static void idpf_init_hard_reset(struct idpf_adapter *adapter)
 	/* Prepare for reset */
 	if (test_bit(IDPF_HR_DRV_LOAD, adapter->flags)) {
 		reg_ops->trigger_reset(adapter, IDPF_HR_DRV_LOAD);
-	} else if (test_and_clear_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
-		bool is_reset = idpf_is_reset_detected(adapter);
-
-		idpf_idc_issue_reset_event(adapter->cdev_info);
+	} else if (test_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
+		/* Notify the RDMA driver that a reset is pending. It will be
+		 * notified again after the reset completes before the aux devs
+		 * are removed.
+		 */
+		idpf_idc_issue_reset_event(adapter->cdev_info,
+					   IIDC_RDMA_EVENT_WARN_RESET);
 
-		idpf_vc_core_deinit(adapter);
-		if (!is_reset)
+		if (!idpf_is_reset_detected(adapter))
 			reg_ops->trigger_reset(adapter, IDPF_HR_FUNC_RESET);
-		idpf_deinit_dflt_mbx(adapter);
 	} else {
 		dev_err(dev, "Unhandled hard reset cause\n");
 		err = -EBADRQC;
@@ -1962,6 +1963,13 @@ static void idpf_init_hard_reset(struct idpf_adapter *adapter)
 		goto unlock_mutex;
 	}
 
+	if (test_and_clear_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
+		idpf_idc_issue_reset_event(adapter->cdev_info,
+					   IIDC_RDMA_EVENT_AFTER_RESET);
+		idpf_vc_core_deinit(adapter);
+		idpf_deinit_dflt_mbx(adapter);
+	}
+
 	/* Reset is complete and so start building the driver resources again */
 	err = idpf_init_dflt_mbx(adapter);
 	if (err) {
diff --git a/include/linux/net/intel/iidc_rdma.h b/include/linux/net/intel/iidc_rdma.h
index 8baad1082042..3a85005c3af4 100644
--- a/include/linux/net/intel/iidc_rdma.h
+++ b/include/linux/net/intel/iidc_rdma.h
@@ -18,6 +18,7 @@ enum iidc_rdma_event_type {
 	IIDC_RDMA_EVENT_AFTER_TC_CHANGE,
 	IIDC_RDMA_EVENT_WARN_RESET,
 	IIDC_RDMA_EVENT_CRIT_ERR,
+	IIDC_RDMA_EVENT_AFTER_RESET,
 	IIDC_RDMA_EVENT_NBITS		/* must be last */
 };
 
-- 
2.56.1.987.g2ec0ab4260-goog

