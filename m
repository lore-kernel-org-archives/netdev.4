Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573196;
	b=nM7vT1VU9+TWfe4jW0OfnMw6B2JsSR5MqQGVp2fK0WRK7jCce9+lVx8AZb28/qOTK0Ba
	 IjQuWGGyPLWVaTHwCLzedVztI07NMnK+6onsva5edV9TKiG3QiYWfwXvSobkTeFozNKeZ
	 3JFEXZtoIWEql0hLogtjVq9cLqAi4zm95YK05CISqg8Dqp6g7u6p0KbBwwylfFTDHYU+3
	 RGebEd72nd6rBVcGLssFh7CASF39a9gt42xP4QKgZb1/DsJ3lLle2VV00pIpkDSC6teZc
	 pfwZNw8boxVR51llg+uS8kMsT+ER7Ux0y+mSOdW6Ixmd8zNvDj/ULmdnKVELuBlbPAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573196;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=0yHK2D129kW2HMOzXb85jsF2ebjY1s4aJPMgfxFjXb4=;
	b=REhsoXOtWJphepO4Sg3TANlhHkfN8lUusYKaqZktbCqLzPjEzsc2bXJDPtKSN0Yj40Mu
	 ovwbnCTNE/6qkTJNIZLkTWyp7Qw3NyIc1RM1Z98/8v0umae9PRzVCBrqGtIzvqFaJuvEL
	 X1ZXPecsKIY5e2qzZjVM2o0YNmMq7Z4F84JTtixBJDNinFJAtn4pa0wGKkiQxcVsd4kPI
	 MhMS+ta4B5H/jV6tnKNwAGeUslrSsaMyjQsST6LWO3EMg1US3uzThx5mk298Em4Z17b6n
	 cA3NtTa8Wxq1TrTFgv6Y4hyxyLV7HUVopeJ//VM3/gW/nQWGaeqPjHTTdIlj2aEmAuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Vls/ZFXL";
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47DD7606A32F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 05:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47DD7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Vls/ZFXL
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b9818deaafso471567a91.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:53:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573195; x=1798177995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0yHK2D129kW2HMOzXb85jsF2ebjY1s4aJPMgfxFjXb4=;
        b=zPy4/ugkNcIwkiqI50UhYjggCl6yS5cbl8UatS37/zecwCj95T9V4Fo1iJIQjgIhe/
         Mq0QnQ6bUtOL9FuUGZN5f9RdIPAI5QyjAd5ouY8D/1jpl9z+O9Uk3aRolIGjW9lAQjDY
         /6OFSLUPQjkPfXNzTEsFgRFR2kYgl7mpsBKpNOGEyO6dLYHsPm9BCSiayC6sis/DDRuZ
         DZ/Ihzz/sqzmGKHa9sYe+7qReknqud4/wFQwAB7EaTZPh2Yi6OkEl/sGON4VFh+h7oks
         tEPTZgeI150azh6g5kSxC7EdRCJHA+T7LDjMdTmyX2Hh4rEWoVBvAgn6j/j4jksPqgr1
         MbVw==
X-Gm-Message-State: AB4q+uH4tfc/wXf02OLPjIiezWMklhmbmTdsD8AOmqXVhX8o+D80/50h
	89/r/qtsIQvhw/cdpP1lb62HK9us+MUmSyhNMvWlD6pSd2NAIvWtLm984/HdLYk6hV2AMdrHsuT
	onVV8VnHSBFfH/i2XrOC163+v746Gi6o+KGLXumGSLrFtQAShN4ssXn9FraTWtIX+7M5sNXty0B
	MRwn49Is+4a0d2KTab7UKpSQq18om23mPHfOAlOaD3yS9Pkb+oZPDlQv7c7WXmLtAe5TjR+oQwD
	JzUwDKgEA==
X-Gm-Gg: AZFdTZe2qB55vyQ0wqNb2aJcMbh59NNtXNo6CZEmeBg9pTEVT+XRuU35i9/dMzucQnr
	M9J9hh8hhWvPVkxDQActHtThrGdf7FJ0PsdAmMx+dmKLLBzHsbYw8t35HNoj0zpHbiVtkByFPJq
	Z1MYSfzhac00aCBZKYleMgPpFBfpDsvleLvNzM//m8fuZIcfNWCGPAX3j3vmAUTXm1AL+8FKyx1
	GrQuJRqPqxFTcW7FE6HtsE3zGR7cwsGaxqYba7isJWK1QCn29BoOWEDEb5tOvtDp2+E2zgeJ7DL
	DNq9/PU0Sw+CnZH4CAMSfCWxRqcpdWynqueZj14LHgs91o6rZqsnjCpoCsYvj0gcA/I4Lg8z8q4
	w346aVyvD/O8p8F7oM+lIrAdGRcjorpBFdGYyH4ssPNEmGbEdt/1inqnuIA6uMZV/TjVJrZgzW1
	c0V9kddsHVc4k1YShLlv0wYcUmLntDjiWbFOpYUFhZesyZ
X-Received: by 2002:a17:90b:5246:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b96fe84cf7mr3438323a91.3.1797573194613;
        Thu, 17 Dec 2026 21:53:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b95d843d56sm2418752a91.4.2026.12.17.21.53.14
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:53:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0ac2d8225so14724325ad.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797573193; x=1798177993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0yHK2D129kW2HMOzXb85jsF2ebjY1s4aJPMgfxFjXb4=;
        b=Vls/ZFXLtY7woERaIXb01CbTiyePXf3ss3uENWuf6SOGx+UkwsU8G70Qjz2JR6DaJa
         QTXFVn4a4xM5k1ChffdriWRXUQD2f/7Sxg4LO+hFuWMooWsc+/DyJjCBD/6Ku/GCOALq
         1sGh3Jj7/H2S2nETCiWIWdSuvqAMGiHeHU6iY=
X-Received: by 2002:a17:902:f64b:b0:2f1:ac49:7e28 with SMTP id d9443c01a7336-2f548ed3edemr40342205ad.43.1797573192832;
        Thu, 17 Dec 2026 21:53:12 -0800 (PST)
X-Received: by 2002:a17:902:f64b:b0:2f1:ac49:7e28 with SMTP id d9443c01a7336-2f548ed3edemr40342015ad.43.1797573192283;
        Thu, 17 Dec 2026 21:53:12 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc439bsm90780925ad.57.2026.12.17.21.53.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:53:11 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net-next v2 7/8] bnge: split bnge_open_core() into phases
Date: Fri, 18 Dec 2026 11:22:24 +0530
Message-ID: <20261218055227.1230321-8-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261218055227.1230321-1-vikas.gupta@broadcom.com>
References: <20261218055227.1230321-1-vikas.gupta@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

bnge_open_core() builds and publishes the memory of the layout,
programs the hardware and enables the interface in one function.
The following patches need to run these steps on their own, for
example to build a new configuration on the side before switching to
it.

Split the function along those lines:

  - bnge_nq0_suspend() and bnge_nq0_resume(): take NQ0's IRQ and
    worker out of play while the open NQs are rebuilt, and hand NQ0
    back if the bring-up fails. They were open-coded in
    bnge_open_core().
  - bnge_apply_hw_settings(): program the hardware through HWRM. This
    is the old bnge_init_chip(), renamed.
  - bnge_enable_interface(): enable NAPI, update the PHY settings,
    enable interrupts and the TX queues and start the timer.
  - bnge_open_hw(): everything after the memory is published: the
    NAPI instances, the IRQs, bnge_apply_hw_settings() and
    bnge_enable_interface(). It allocates no layout memory; it can
    still fail in the firmware, the IRQ requests, the real queue count
    and the filter setup, and it releases the NAPI instances and IRQs
    again on failure.

bnge_open_core() now runs the FUNC_DRV_IF_CHANGE handshake, builds the
memory with bnge_dev_mem_build(), publishes it with NQ0 suspended and
calls bnge_open_hw(). bnge_enable_interface() also hands NQ0 from its
worker to NAPI with bnge_nq0_wq_to_napi(), as before.

The split is not a pure move. Two things change:

  - The warning printed when the PHY update fails no longer shows the
    return value.
  - bnge_nq0_suspend() no longer clears every pending sp_event bit.
    It clears only the statistics and PHY retry bits, which the
    bring-up restarts, and bnge_enable_interface() queues the
    service worker for the link events that are left. Later patches
    run these helpers on a running interface, where the service
    worker ignores events while the interface is closed, so wiping
    them would lose link events, including the speed and
    configuration changes that refresh the ethtool link settings.

Link events that arrive while the interface is down are replayed by the
service worker after open. If the PHY update in bnge_enable_interface()
fails and a retry is pending, rewriting eth_link_info from the link
state would drop the settings the user asked for. bnge_sp_task()
therefore leaves eth_link_info alone while a PHY retry is pending. The
retry ends in bnge_sp_task(), under the netdev lock, so a link event
that was held back during the retry window is refreshed in that same
pass. The timer only queues the retry.

Host memory is still allocated in bnge_apply_hw_settings(): the L2
filters set up there can fail with -ENOMEM, and the error is passed
up as before.

Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  | 189 +++++++++++-------
 .../net/ethernet/broadcom/bnge/bnge_vnic.c    |   3 +-
 2 files changed, 117 insertions(+), 75 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
index 5add7de050e4..d7ffa31b9457 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
@@ -277,14 +277,8 @@ static void bnge_timer(struct timer_list *t)
 	    !test_bit(BNGE_STATE_OPEN, &bd->state))
 		return;
 
-	if (READ_ONCE(bd->link_info.phy_retry)) {
-		if (time_after(jiffies, READ_ONCE(bd->link_info.phy_retry_expires))) {
-			WRITE_ONCE(bd->link_info.phy_retry, false);
-			netdev_warn(bn->netdev, "failed to update PHY settings after maximum retries.\n");
-		} else {
-			bnge_queue_sp_work(bn, BNGE_UPDATE_PHY_SP_EVENT);
-		}
-	}
+	if (READ_ONCE(bd->link_info.phy_retry))
+		bnge_queue_sp_work(bn, BNGE_UPDATE_PHY_SP_EVENT);
 
 	if (BNGE_LINK_IS_UP(bd) && bn->stats_coal_ticks)
 		bnge_queue_sp_work(bn, BNGE_PERIODIC_STATS_SP_EVENT);
@@ -402,11 +396,16 @@ static void bnge_sp_task(struct work_struct *work)
 		bnge_accumulate_all_stats(bd);
 	}
 
-	if (test_and_clear_bit(BNGE_UPDATE_PHY_SP_EVENT, &bn->sp_event)) {
-		int rc;
-
-		rc = bnge_update_phy_setting(bn);
-		if (rc) {
+	if (test_and_clear_bit(BNGE_UPDATE_PHY_SP_EVENT, &bn->sp_event) &&
+	    READ_ONCE(bd->link_info.phy_retry)) {
+		/* End the retry here so the pending link events below can be
+		 * processed under the same netdev lock.
+		 */
+		if (time_after(jiffies, READ_ONCE(bd->link_info.phy_retry_expires))) {
+			WRITE_ONCE(bd->link_info.phy_retry, false);
+			netdev_warn(bn->netdev,
+				    "failed to update PHY settings after maximum retries\n");
+		} else if (bnge_update_phy_setting(bn)) {
 			netdev_warn(bn->netdev, "update PHY settings retry failed\n");
 		} else {
 			WRITE_ONCE(bd->link_info.phy_retry, false);
@@ -432,8 +431,16 @@ static void bnge_sp_task(struct work_struct *work)
 			netdev_err(bn->netdev, "SP task cannot update link (rc: %d)\n",
 				   rc);
 
-		if (speed_chng || cfg_chng)
-			bnge_init_ethtool_link_settings(bn);
+		if (speed_chng || cfg_chng) {
+			/* Keep the requested settings until the PHY retry
+			 * completes, then refresh them: put the event back.
+			 */
+			if (READ_ONCE(bd->link_info.phy_retry))
+				set_bit(BNGE_LINK_CFG_CHANGE_SP_EVENT,
+					&bn->sp_event);
+			else
+				bnge_init_ethtool_link_settings(bn);
+		}
 	}
 
 	if (test_and_clear_bit(BNGE_RX_NTP_FLTR_SP_EVENT, &bn->sp_event))
@@ -2716,7 +2723,7 @@ static int bnge_set_tpa(struct bnge_net *bn, bool set_tpa)
 	return 0;
 }
 
-static int bnge_init_chip(struct bnge_net *bn)
+static int bnge_apply_hw_settings(struct bnge_net *bn)
 {
 	struct bnge_vnic_info *vnic = &bn->vnic_info[BNGE_VNIC_DEFAULT];
 	struct bnge_dev *bd = bn->bd;
@@ -3160,42 +3167,74 @@ static void bnge_nq0_wq_to_napi(struct bnge_net *bn)
 	enable_irq(bnge_nq0_vector(bn));
 }
 
-static int bnge_open_core(struct bnge_net *bn)
+/* Take NQ0's IRQ and worker out of play while the open NQs are rebuilt.
+ * Undo with bnge_nq0_wq_to_napi() once NAPI is up, or with
+ * bnge_nq0_resume() if the bring-up fails.
+ */
+static void bnge_nq0_suspend(struct bnge_net *bn)
 {
-	struct bnge_nq_ring_info *nqr0 = &bn->bnq_array[0]->nq_ring;
-	struct bnge_dev *bd = bn->bd;
-	struct bnge_dev_mem dm = {};
-	unsigned int vector0;
-	int i, rc;
+	disable_irq(bnge_nq0_vector(bn));
+	cancel_work_sync(&bn->nq0_work);
 
-	vector0 = bd->irq_tbl[nqr0->ring_struct.map_idx].vector;
+	/* Bring-up restarts stats polling and retries the PHY update. Keep
+	 * pending firmware link events for the service worker.
+	 */
+	clear_bit(BNGE_PERIODIC_STATS_SP_EVENT, &bn->sp_event);
+	clear_bit(BNGE_UPDATE_PHY_SP_EVENT, &bn->sp_event);
+}
 
-	netif_carrier_off(bn->netdev);
+/* Failed bring-up: hand NQ0 back to nq0_work. */
+static void bnge_nq0_resume(struct bnge_net *bn)
+{
+	/* Drop CQ notifications left by the failed bring-up; re-arms NQ0 */
+	bnge_nq0_poll(bn);
+	enable_irq(bnge_nq0_vector(bn));
+}
 
-	rc = bnge_hwrm_if_change(bd, true);
-	if (rc) {
-		netdev_err(bn->netdev, "bnge_hwrm_if_change err: %d\n", rc);
-		return rc;
-	}
+static void bnge_enable_interface(struct bnge_net *bn)
+{
+	struct bnge_dev *bd = bn->bd;
 
-	bnge_get_ring_layout(bd, &dm.lay);
-	rc = bnge_dev_mem_build(bn, &dm);
-	if (rc) {
-		netdev_err(bn->netdev, "bnge_dev_mem_build err: %d\n", rc);
-		goto err_if_change;
+	bnge_enable_napi(bn);
+
+	if (bnge_update_phy_setting(bn)) {
+		netdev_warn(bn->netdev, "failed to update PHY settings\n");
+		WRITE_ONCE(bd->link_info.phy_retry_expires, jiffies + 5 * HZ);
+		WRITE_ONCE(bd->link_info.phy_retry, true);
+	} else {
+		WRITE_ONCE(bd->link_info.phy_retry, false);
 	}
 
-	disable_irq(vector0);
-	cancel_work_sync(&bn->nq0_work);
+	set_bit(BNGE_STATE_OPEN, &bd->state);
+	set_bit(BNGE_STATE_STATS_ENABLE, &bn->state);
 
-	/* Clear sp_event bits left by events seen while down. Nothing can set
-	 * them here: NQ0's IRQ is off, nq0_work is cancelled and the timer is
-	 * stopped. Link state is read again at the end of open.
-	 */
-	WRITE_ONCE(bn->sp_event, 0);
+	bnge_enable_int(bn);
+	bnge_nq0_wq_to_napi(bn);
 
-	/* NQ0 is quiet now, so it can take the CQs and stats of channel 0. */
-	bnge_dev_mem_publish(bn, &dm);
+	bnge_tx_enable(bn);
+
+	mod_timer(&bn->timer, jiffies + bn->current_interval);
+
+	/* Poll link status and check for SFP+ module status */
+	bnge_get_port_module_status(bn);
+
+	bnge_hwrm_realloc_rss_ctx_vnic(bn);
+	bnge_cfg_usr_fltrs(bn);
+	/* The service worker may have left events pending while down. */
+	if (READ_ONCE(bn->sp_event))
+		__bnge_queue_sp_work(bn);
+}
+
+/* The part of the bring-up that needs the published memory: the NAPI contexts,
+ * the IRQs and the firmware rings, VNICs and filters. No layout memory is
+ * allocated here. What can still fail is the firmware, the IRQ requests, the
+ * real queue count and the small filter allocations. On failure the NAPI
+ * contexts and IRQs are released again, and the caller frees the memory.
+ */
+static int bnge_open_hw(struct bnge_net *bn)
+{
+	struct bnge_dev *bd = bn->bd;
+	int i, rc;
 
 	/* Direct recycling ties a page pool to the NAPI of its NQ. The rings
 	 * were built before they were published to the NQs, so it starts here.
@@ -3214,51 +3253,53 @@ static int bnge_open_core(struct bnge_net *bn)
 		goto err_del_napi;
 	}
 
-	rc = bnge_init_chip(bn);
+	rc = bnge_apply_hw_settings(bn);
 	if (rc) {
-		netdev_err(bn->netdev, "bnge_init_chip err: %d\n", rc);
+		netdev_err(bn->netdev, "bnge_apply_hw_settings err: %d\n", rc);
 		goto err_free_irq;
 	}
 
-	bnge_enable_napi(bn);
-
-	rc = bnge_update_phy_setting(bn);
-	if (rc) {
-		netdev_warn(bn->netdev, "failed to update PHY settings (rc: %d)\n",
-			    rc);
-		WRITE_ONCE(bd->link_info.phy_retry_expires, jiffies + 5 * HZ);
-		WRITE_ONCE(bd->link_info.phy_retry, true);
-	} else {
-		WRITE_ONCE(bd->link_info.phy_retry, false);
-	}
+	bnge_enable_interface(bn);
+	return 0;
 
-	set_bit(BNGE_STATE_OPEN, &bd->state);
-	set_bit(BNGE_STATE_STATS_ENABLE, &bn->state);
+err_free_irq:
+	bnge_free_irq(bn);
+err_del_napi:
+	bnge_del_napi(bn);
+	return rc;
+}
 
-	bnge_enable_int(bn);
-	bnge_nq0_wq_to_napi(bn);
+static int bnge_open_core(struct bnge_net *bn)
+{
+	struct bnge_dev *bd = bn->bd;
+	struct bnge_dev_mem dm = {};
+	int rc;
 
-	bnge_tx_enable(bn);
+	netif_carrier_off(bn->netdev);
 
-	mod_timer(&bn->timer, jiffies + bn->current_interval);
+	rc = bnge_hwrm_if_change(bd, true);
+	if (rc) {
+		netdev_err(bn->netdev, "bnge_hwrm_if_change err: %d\n", rc);
+		return rc;
+	}
 
-	/* Poll link status and check for SFP+ module status */
-	bnge_get_port_module_status(bn);
+	bnge_get_ring_layout(bd, &dm.lay);
+	rc = bnge_dev_mem_build(bn, &dm);
+	if (rc) {
+		netdev_err(bn->netdev, "bnge_dev_mem_build err: %d\n", rc);
+		goto err_if_change;
+	}
 
-	bnge_hwrm_realloc_rss_ctx_vnic(bn);
-	bnge_cfg_usr_fltrs(bn);
+	bnge_nq0_suspend(bn);
+	bnge_dev_mem_publish(bn, &dm);
 
-	return 0;
+	rc = bnge_open_hw(bn);
+	if (!rc)
+		return 0;
 
-err_free_irq:
-	bnge_free_irq(bn);
-err_del_napi:
-	bnge_del_napi(bn);
 	bnge_dev_mem_unpublish(bn, &dm);
 	bnge_dev_mem_free(bn, &dm);
-	/* Drop CQ notifications left by the failed bring-up; re-arms NQ0 */
-	bnge_nq0_poll(bn);
-	enable_irq(vector0);
+	bnge_nq0_resume(bn);
 err_if_change:
 	bnge_hwrm_if_change(bd, false);
 	return rc;
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
index a18a2be118cd..e10eed09a582 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
@@ -131,7 +131,8 @@ static int bnge_alloc_and_setup_vnic(struct bnge_net *bn,
 	}
 
 	/* If bnge_setup_vnic() fails, the VNIC allocated above is not freed
-	 * here; the caller (bnge_init_chip) unwinds via its err_out path.
+	 * here; the caller (bnge_apply_hw_settings) unwinds via its err_out
+	 * path.
 	 */
 	return bnge_setup_vnic(bn, vnic);
 }
-- 
2.52.0

