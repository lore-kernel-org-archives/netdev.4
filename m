Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236647;
	b=E7OwdFAORclQ36HY8vrKDMqJGVeFH20hLGPoTRIrs27ahyN3DkgmhabprG1+0c8zozky
	 NU4Sa1mHHC//SDaqIif9JUh4Jk7J0SFaqvhyaLLvk8wIDdAOfl+xB0jVLpNxCDb0zvp1q
	 aiSc4yHtLBCgPKxI+VIMMIGSpM5RRWw8uU9uYS8gDipUSUOGMmSEqhQAlPpOqUcBCW4LX
	 TeXPZ7CZotgcJOAEuq1Yo6g/eAVsExzS0rQHNY+iiIfvk4J5UmXEI092zTBLOu+mWLT24
	 eiIbMLepF87iPd8A7fVn+jiky40w+0saXT8CKOwcGj9SyfYNCDNUXeme4pHUTUU/Y5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:
	 Message-ID:In-Reply-To:References:To:Cc:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HmWj5pdBzO+WrBJzDYdsJac4IDvNnN0HISfcCrLpQaM=;
	b=Lgy29ZHOh+kTHD16CSHt6AIrs6AThh387u1q4nU8VarWdbouf6DeOMpB7KOXF21YEJix
	 FvZxXc2MxnIZzKeL9iN2J3nDdLnDpbUkWpDEhD0djmCV5QE17DJ0NdUZfxHtikqYE0BdK
	 G8wJDPKCcLFue037iSbXHcKgNWixFbD5OQOspAZrNMgEonM7NJR9aqWSFnxs+aUc80icJ
	 Tq+LPMSVCzWmne4aKqz2HiMivKfp0xlclW6rRWbmJm689xvIgi2uWAq3hYz48QvcDydzT
	 NDPRp31SND133WQkeqezK2RS6DQh1SFUUJ1b8ujf9kSFj1rIUmB4Fg1iwcEQHMO8wow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LU1B9ZWO;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0744F606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 08:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0744F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LU1B9ZWO
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso197948a12.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 00:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797236645; x=1797841445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:cc:to
         :references:in-reply-to:message-id:subject:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HmWj5pdBzO+WrBJzDYdsJac4IDvNnN0HISfcCrLpQaM=;
        b=LU1B9ZWON3FhWnaOTb9U5VuKH+AJkHy2NUub0YNwz0mpH/aFgVdC63TCQi81p+EUQd
         ohhEtl2oZVIovxO78Na9uqSfkf7eGs5/OnQWPcI5N2ckG6/eQLzyp3FfSLWfvD1ymDtG
         rK5+8qYoOm8Q+wJ/hh7Xe6qLuMKIGvrKhtw9hkh4DjkuQhY79Nk82+NtRK73/KRqD2CU
         gFd0hu7+3rzHEvf3SK6HpNDgjktaquo9OUNFWXPxHtUEiWWaRwtVnQMWN0ZGMA0DYTCJ
         bgZ0QX0nvdkvNHIQ9xRYlTs00tF3YVZp6gUKebNdZBBvdSPpHR7+T8F+YGz+t/xDONaS
         ayRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236645; x=1797841445;
        h=content-transfer-encoding:content-type:mime-version:date:cc:to
         :references:in-reply-to:message-id:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HmWj5pdBzO+WrBJzDYdsJac4IDvNnN0HISfcCrLpQaM=;
        b=myiqVcIJUe/4efN15Qc/TWXnTPEKwCm8mlNuCEiKRdXtaqKnZt+dE9r385ucF+tshb
         b3VNRmf0OLQQL6nBph8X9tqlNwgaIvcfKIlAWEjgjmOHHN6GzwTq+zvBhiahe87q/oVR
         DSwRxhctgRbZlInP5vnd4RF1S5NoN/MNPMnlaizpwl04kKBtcSI+vSPFvul2rfAIm55r
         PurYIijN+eVFMSsshQn/gNuTrEQxj2d6a0c1TMClV7M2NbEg7PM+DyQVefVKhWc5OU5Q
         W/k8JTi8Z3G+U/XLPjpDJVbFwoDQPPY0JECHGgTMmw3xRv6tK7/AKLT5LBpNb+FxmvuG
         847g==
X-Gm-Message-State: AB4q+uFKR/G+iOFH2rlqpmwcDCfXr6v/WKn6yiRmtsChyMZwQEoQDhEc
	HumPC5+SAImCEeRU3rivVzLaYtokW5EJ6jkVB3zqWUDqfXn90Kq+RMmRZcOGCDmx7IM=
X-Gm-Gg: AZFdTZdDCEGsHm3wNNpJymK981XCmqWVIPARkPttt6+DmqCB1EC0ft7sOAkPdgvtjVC
	86gv1u7odPXFTpC4xs/w5/EKrKtgoeJmnZiU8wsHBen93VRySI8VRJYkpWk2FxaKb+KN/lXhhGk
	4dXL8ToiQw2ROLMVsk3XJKv/A05YIrA3AN+l3p7QHYFusLsh1TjLPh3Mfd4QheA7KckknAUsj9X
	YuO5frnnKT5ynaRtquNtpx6U4f1Tnej4zeT46etBRe4X8Yuvvs8VmkGEgiB+DF4BRCZedGf341h
	vVku3JwuxT8I3kIxxJF3eOxNiWX4kJ+2u4FEyXvC4YCpx9JoFbslvPTtzgvZtSTqFuoYK4YVABJ
	FN1UKTYwYe7gWHwsXX9ITQbNXY2msthMWABOmgx3Y4fY0mOVDzBNI7717DUUlroUqFvegOVzatC
	e4Z37Gs7CeFtMPmlN9ztz1J/c+6EcePkNA/nmecPL3U8ORbJCqp0sHPAYX9uzhUrR0zdvsgw0Ln
	o/BR9KP4c6OvYzInmJoEljNXdFLZx2NkIT5kQLvNlstVZAkOj8jwMMJFmrzMhjHLAzLWTD+5Dhc
	9EwGomBHBidCxQnXdXmsjl3hjTx/9CsqbxY8QgGFwKM5Nd4OWBrA59ib0tb6Zff9JTMqivIovGk
	uGlu+vMFA
X-Received: by 2002:a17:90b:2d84:b0:3b5:728d:2d1f with SMTP id 98e67ed59e1d1-3b8e06a8092mr4346511a91.35.1797236645223;
        Mon, 14 Dec 2026 00:24:05 -0800 (PST)
Received: from patch.eml (awork078051.netvigator.com. [203.198.250.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf003da1sm16274753a91.6.2026.12.14.00.23.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:24:04 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
Subject: [PATCH net v6 1/1] nfc: digital: fix use-after-free in unregister
Message-ID: <20261214154000.318158-1-xuyuqiabc@gmail.com>
In-Reply-To: <cover.1797233951.git.xuyuqiabc@gmail.com>
References: <cover.1797233951.git.xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org, oe-linux-nfc@lists.linux.dev
Cc: David Heidelberg <david@ixit.cz>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 stable@vger.kernel.org, Vega <vega@nebusec.ai>, Ren Wei <weir@nebusec.ai>,
 xuyq21@lenovo.com, Mark Greer <mgreer@animalcreek.com>, Uwe =?utf-8?q?Klein?=
 =?utf-8?q?e-K=C3=B6nig?= (The Capable Hub) <u.kleine-koenig@baylibre.com>,
 Ian Ray <ian.ray@gehealthcare.com>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Thierry Escande <thierry.escande@linux.intel.com>,
 Samuel Ortiz <sameo@linux.intel.com>
Date: Mon, 14 Dec 2026 15:40:00 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

nfc_digital_unregister_device() cancels its own workqueue items and
then frees every queued digital_cmd. A command already submitted to
the driver remains the argument of the async completion.
digital_send_cmd_complete() can still assign cmd->resp after that
object has been freed, which is a use-after-free.

Abort or quiesce the in-flight driver command before reclaiming the
queue, and drain the completion work the driver may schedule from it. Once
the nfc device is shutting down, do not queue or submit another
command: finishing the aborted one would otherwise hand the next
queued command to the driver while it is being freed.

Cancelling cmd_complete_work does not run it, so a response the driver
already reported can be left without a consumer. Free cmd->resp in the
cleanup loop, and free cmd->req for a command that is still queued and
was never handed to the driver, which is the only case where the stack
still owns it.

Port100 and nfcsim invoke the digital completion from a private work
item, so flush that work before abort returns. trf7970a completes from
a delayed timeout work and from its IRQ thread. Suppress the timeout
before invoking the callback, so a timeout handler that is already
running cannot complete the same command again. The
ignore_timeout store in trf7970a_send_upstream() is what protects the
abort path; trf7970a_shutdown() sets the flag itself. It also completes
a command that abort_cmd() left pending, including one abandoned in
RF_OFF/PWR_OFF after abort plus dev_down, and clears cb_arg after each
completion. That keeps the digital queue from staying blocked across
suspend and stops remove from leaking the command's skbs. Clear the
driver's command state when send_cmd() or tg_listen() submission fails,
so a stale cb_arg cannot be mistaken for an in-flight command at
shutdown, and return from the success path instead of falling into that
cleanup. Preserve the original state across that completion so
RF_OFF/PWR_OFF do not take an extra runtime-PM put. Cancel the timeout
work synchronously after shutdown and before unregister, so a running
handler is drained while the command and device are still alive.
trf7970a_issue_eof() must return after completing the command on an
error: otherwise it issues the next command, re-arms the timeout, and
can complete the same digital_cmd twice. trf7970a_shutdown() must also
set ignore_timeout unconditionally, including when it is called in
RF_OFF or PWR_OFF: a timeout handler that is already running would
otherwise move the state back to IDLE and let a new command arm the
timeout again after remove has synchronized it. st95hf's IRQ thread can
observe that remove already ran and must not call back into the freed
command.

An MD listen is completed by the cb_arg handling in shutdown, which
then switches the RF off before power_down(); otherwise power_down()
sees a state other than RF_OFF and returns -EBUSY. This version adds no
MD handling to abort_cmd(): the LISTENING branch keeps only the earlier
removal of the redundant cancel_delayed_work()/ignore_timeout store, and
remove() calls shutdown() before unregister, so abort_cmd() only ever
sees PWR_OFF there. A stop-poll during an MD listen still waits for the
command timeout, as before this series. Suspend does change, because the
same shutdown path now completes the listen instead of leaving the chip
powered. Stable backports should keep that state handling with the rest
of the series.

shutting_down is read under cmd_lock but written under the device lock,
so mark the accesses with READ_ONCE() and WRITE_ONCE(). Document that
abort_cmd() must leave no completion callback running after the command
is freed, either in abort_cmd() itself or through the driver's removal
serialization.

Fixes: 59ee2361c924 ("NFC Digital: Implement driver commands mechanism")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Assisted-by: LLM
Signed-off-by: Yuqi Xu <xuyuqiabc@gmail.com>
Reviewed-by: Ren Wei <weir@nebusec.ai>
---
 drivers/nfc/nfcsim.c      |   8 ++-
 drivers/nfc/port100.c     |   7 +++
 drivers/nfc/st95hf/core.c |  13 +++--
 drivers/nfc/trf7970a.c    | 104 +++++++++++++++++++++++++++++++-------
 include/net/nfc/digital.h |  10 +++-
 net/nfc/core.c            |   4 +-
 net/nfc/digital_core.c    |  33 +++++++++++-
 7 files changed, 152 insertions(+), 27 deletions(-)

diff --git a/drivers/nfc/nfcsim.c b/drivers/nfc/nfcsim.c
index f8e5c4da3b13d..52d1fbf8e5325 100644
--- a/drivers/nfc/nfcsim.c
+++ b/drivers/nfc/nfcsim.c
@@ -239,9 +239,15 @@ static int nfcsim_send(struct nfc_digital_dev *ddev, struct sk_buff *skb,
 
 static void nfcsim_abort_cmd(struct nfc_digital_dev *ddev)
 {
-	const struct nfcsim *dev = nfc_digital_get_drvdata(ddev);
+	struct nfcsim *dev = nfc_digital_get_drvdata(ddev);
 
 	nfcsim_link_recv_cancel(dev->link_in);
+	/*
+	 * recv_work blocks in the link wait and then calls the digital
+	 * completion. Wake it and wait so the callback cannot run after
+	 * abort_cmd() returns.
+	 */
+	flush_work(&dev->recv_work);
 }
 
 static int nfcsim_switch_rf(struct nfc_digital_dev *ddev, bool on)
diff --git a/drivers/nfc/port100.c b/drivers/nfc/port100.c
index d1873d7af3a8e..30933a80dbb6b 100644
--- a/drivers/nfc/port100.c
+++ b/drivers/nfc/port100.c
@@ -968,6 +968,13 @@ static void port100_abort_cmd(struct nfc_digital_dev *ddev)
 
 	/* cancel the urb request */
 	usb_kill_urb(dev->in_urb);
+
+	/*
+	 * The URB completion handler only queues cmd_complete_work, which
+	 * is what calls back into the digital stack. Run it before
+	 * returning so that callback cannot outlive abort_cmd().
+	 */
+	flush_work(&dev->cmd_complete_work);
 }
 
 static struct sk_buff *port100_alloc_skb(const struct port100 *dev, unsigned int size)
diff --git a/drivers/nfc/st95hf/core.c b/drivers/nfc/st95hf/core.c
index dcc9e53815cae..e9131d521d0c9 100644
--- a/drivers/nfc/st95hf/core.c
+++ b/drivers/nfc/st95hf/core.c
@@ -856,9 +856,16 @@ static irqreturn_t st95hf_irq_thread_handler(int irq, void  *st95hfcontext)
 	kfree_skb(skb_resp);
 	wtx = false;
 	cb_arg->rats = false;
-	skb_resp = ERR_PTR(result);
-	/* call of callback with error */
-	cb_arg->complete_cb(stcontext->ddev, cb_arg->cb_usrarg, skb_resp);
+	/*
+	 * remove() frees the digital command before dropping rm_lock.
+	 * The completion argument is then gone; do not write it.
+	 */
+	if (!stcontext->nfcdev_free) {
+		skb_resp = ERR_PTR(result);
+		/* call of callback with error */
+		cb_arg->complete_cb(stcontext->ddev, cb_arg->cb_usrarg,
+				    skb_resp);
+	}
 	/* up the semaphore before returning */
 	up(&stcontext->exchange_lock);
 	mutex_unlock(&stcontext->rm_lock);
diff --git a/drivers/nfc/trf7970a.c b/drivers/nfc/trf7970a.c
index 001748d91ec1c..c5dabfc987a48 100644
--- a/drivers/nfc/trf7970a.c
+++ b/drivers/nfc/trf7970a.c
@@ -649,9 +649,18 @@ static int trf7970a_mode_detect(struct trf7970a *trf, u8 *rf_tech)
 
 static void trf7970a_send_upstream(struct trf7970a *trf)
 {
+	if (!trf->cb_arg)
+		return;
+
 	dev_kfree_skb_any(trf->tx_skb);
 	trf->tx_skb = NULL;
 
+	/*
+	 * A timeout handler may already be running and waiting for trf->lock.
+	 * It must not deliver another completion after this one.
+	 */
+	trf->ignore_timeout = true;
+
 	if (trf->rx_skb && !IS_ERR(trf->rx_skb) && !trf->aborting)
 		print_hex_dump_debug("trf7970a rx data: ", DUMP_PREFIX_NONE,
 				     16, 1, trf->rx_skb->data, trf->rx_skb->len,
@@ -673,10 +682,14 @@ static void trf7970a_send_upstream(struct trf7970a *trf)
 	trf->cb(trf->ddev, trf->cb_arg, trf->rx_skb);
 
 	trf->rx_skb = NULL;
+	trf->cb_arg = NULL;
 }
 
 static void trf7970a_send_err_upstream(struct trf7970a *trf, int errno)
 {
+	if (!trf->cb_arg)
+		return;
+
 	dev_dbg(trf->dev, "Error - state: %d, errno: %d\n", trf->state, errno);
 
 	cancel_delayed_work(&trf->timeout_work);
@@ -687,6 +700,16 @@ static void trf7970a_send_err_upstream(struct trf7970a *trf, int errno)
 	trf7970a_send_upstream(trf);
 }
 
+static void trf7970a_clear_pending_cmd(struct trf7970a *trf)
+{
+	kfree_skb(trf->rx_skb);
+	trf->rx_skb = NULL;
+	/* tx_skb is the core-owned req; the caller frees it on error. */
+	trf->tx_skb = NULL;
+	trf->cb = NULL;
+	trf->cb_arg = NULL;
+}
+
 static int trf7970a_transmit(struct trf7970a *trf, struct sk_buff *skb,
 			     unsigned int len, const u8 *prefix,
 			     unsigned int prefix_len)
@@ -1030,12 +1053,16 @@ static void trf7970a_issue_eof(struct trf7970a *trf)
 	dev_dbg(trf->dev, "Issuing EOF\n");
 
 	ret = trf7970a_cmd(trf, TRF7970A_CMD_FIFO_RESET);
-	if (ret)
+	if (ret) {
 		trf7970a_send_err_upstream(trf, ret);
+		return;
+	}
 
 	ret = trf7970a_cmd(trf, TRF7970A_CMD_EOF);
-	if (ret)
+	if (ret) {
 		trf7970a_send_err_upstream(trf, ret);
+		return;
+	}
 
 	trf->state = TRF7970A_ST_WAIT_FOR_RX_DATA;
 
@@ -1512,6 +1539,8 @@ static int trf7970a_send_cmd(struct nfc_digital_dev *ddev,
 	struct trf7970a *trf = nfc_digital_get_drvdata(ddev);
 	u8 prefix[5];
 	unsigned int len;
+	bool rx_allocated = false;
+	bool cmd_started = false;
 	int ret;
 	u8 status;
 
@@ -1546,6 +1575,7 @@ static int trf7970a_send_cmd(struct nfc_digital_dev *ddev,
 			ret = -ENOMEM;
 			goto out_err;
 		}
+		rx_allocated = true;
 	}
 
 	if (trf->state == TRF7970A_ST_IDLE_RX_BLOCKED) {
@@ -1568,6 +1598,7 @@ static int trf7970a_send_cmd(struct nfc_digital_dev *ddev,
 	trf->cb_arg = arg;
 	trf->timeout = timeout;
 	trf->ignore_timeout = false;
+	cmd_started = true;
 
 	len = skb->len;
 
@@ -1599,12 +1630,19 @@ static int trf7970a_send_cmd(struct nfc_digital_dev *ddev,
 		goto out_err;
 
 	ret = trf7970a_transmit(trf, skb, len, prefix, sizeof(prefix));
-	if (ret) {
+	if (ret)
+		goto out_err;
+
+	mutex_unlock(&trf->lock);
+	return 0;
+
+out_err:
+	if (cmd_started) {
+		trf7970a_clear_pending_cmd(trf);
+	} else if (rx_allocated) {
 		kfree_skb(trf->rx_skb);
 		trf->rx_skb = NULL;
 	}
-
-out_err:
 	mutex_unlock(&trf->lock);
 	return ret;
 }
@@ -1767,6 +1805,8 @@ static int _trf7970a_tg_listen(struct nfc_digital_dev *ddev, u16 timeout,
 			       bool mode_detect)
 {
 	struct trf7970a *trf = nfc_digital_get_drvdata(ddev);
+	bool rx_allocated = false;
+	bool cmd_started = false;
 	int ret;
 
 	mutex_lock(&trf->lock);
@@ -1793,6 +1833,7 @@ static int _trf7970a_tg_listen(struct nfc_digital_dev *ddev, u16 timeout,
 		ret = -ENOMEM;
 		goto out_err;
 	}
+	rx_allocated = true;
 
 	ret = trf7970a_write(trf, TRF7970A_RX_SPECIAL_SETTINGS,
 			     TRF7970A_RX_SPECIAL_SETTINGS_HBT |
@@ -1826,6 +1867,7 @@ static int _trf7970a_tg_listen(struct nfc_digital_dev *ddev, u16 timeout,
 	trf->cb_arg = arg;
 	trf->timeout = timeout;
 	trf->ignore_timeout = false;
+	cmd_started = true;
 
 	ret = trf7970a_cmd(trf, TRF7970A_CMD_ENABLE_RX);
 	if (ret)
@@ -1836,7 +1878,16 @@ static int _trf7970a_tg_listen(struct nfc_digital_dev *ddev, u16 timeout,
 
 	schedule_delayed_work(&trf->timeout_work, msecs_to_jiffies(timeout));
 
+	mutex_unlock(&trf->lock);
+	return 0;
+
 out_err:
+	if (cmd_started) {
+		trf7970a_clear_pending_cmd(trf);
+	} else if (rx_allocated) {
+		kfree_skb(trf->rx_skb);
+		trf->rx_skb = NULL;
+	}
 	mutex_unlock(&trf->lock);
 	return ret;
 }
@@ -1903,7 +1954,6 @@ static void trf7970a_abort_cmd(struct nfc_digital_dev *ddev)
 		trf->aborting = true;
 		break;
 	case TRF7970A_ST_LISTENING:
-		trf->ignore_timeout = !cancel_delayed_work(&trf->timeout_work);
 		trf7970a_send_err_upstream(trf, -ECANCELED);
 		dev_dbg(trf->dev, "Abort process complete\n");
 		break;
@@ -2011,21 +2061,30 @@ static int trf7970a_startup(struct trf7970a *trf)
 
 static void trf7970a_shutdown(struct trf7970a *trf)
 {
-	switch (trf->state) {
-	case TRF7970A_ST_WAIT_FOR_TX_FIFO:
-	case TRF7970A_ST_WAIT_FOR_RX_DATA:
-	case TRF7970A_ST_WAIT_FOR_RX_DATA_CONT:
-	case TRF7970A_ST_WAIT_TO_ISSUE_EOF:
-	case TRF7970A_ST_LISTENING:
+	enum trf7970a_state saved_state = trf->state;
+
+	/*
+	 * A timeout handler may already be running and waiting for trf->lock.
+	 * It must not resurrect the device after shutdown, for example by
+	 * moving PWR_OFF back to IDLE and letting another command arm the
+	 * timeout again.
+	 */
+	trf->ignore_timeout = true;
+
+	/*
+	 * Complete a command that abort_cmd() left pending, including one
+	 * abandoned in RF_OFF/PWR_OFF after abort plus dev_down.  Otherwise
+	 * the digital queue stays blocked across suspend, and remove leaks
+	 * the command's skbs.
+	 */
+	if (trf->cb_arg)
 		trf7970a_send_err_upstream(trf, -ECANCELED);
-		fallthrough;
-	case TRF7970A_ST_IDLE:
-	case TRF7970A_ST_IDLE_RX_BLOCKED:
+
+	if (saved_state == TRF7970A_ST_RF_OFF ||
+	    saved_state == TRF7970A_ST_PWR_OFF)
+		trf->state = saved_state;
+	else
 		trf7970a_switch_rf_off(trf);
-		break;
-	default:
-		break;
-	}
 
 	pm_runtime_disable(trf->dev);
 	pm_runtime_set_suspended(trf->dev);
@@ -2229,6 +2288,13 @@ static void trf7970a_remove(struct spi_device *spi)
 
 	mutex_unlock(&trf->lock);
 
+	/*
+	 * shutdown() leaves the chip powered off, so no IRQ or command path
+	 * can arm the timeout again.  Wait for a handler that was already
+	 * running before unregister frees the commands it may complete.
+	 */
+	cancel_delayed_work_sync(&trf->timeout_work);
+
 	nfc_digital_unregister_device(trf->ddev);
 	nfc_digital_free_device(trf->ddev);
 
diff --git a/include/net/nfc/digital.h b/include/net/nfc/digital.h
index bb3e8fdc06929..ca6b96571a514 100644
--- a/include/net/nfc/digital.h
+++ b/include/net/nfc/digital.h
@@ -131,7 +131,15 @@ typedef void (*nfc_digital_cmd_complete_t)(struct nfc_digital_dev *ddev,
  * @switch_rf: Turns device radio on or off. The stack does not call explicitly
  *	switch_rf to turn the radio on. A call to in|tg_configure_hw must turn
  *	the device radio on.
- * @abort_cmd: Discard the last sent command.
+ * @abort_cmd: Discard the last sent command. When called from
+ *	nfc_digital_unregister_device(), the command is freed after this
+ *	returns, so the driver must ensure that no completion callback for
+ *	that command can run afterwards. The driver may do this in
+ *	abort_cmd() itself, or by serializing removal before calling
+ *	nfc_digital_unregister_device() (for example, by shutting the
+ *	device down and flushing its completion paths). Any completion
+ *	path started before that point must have finished before the
+ *	command is freed.
  *
  * Notes: Asynchronous functions have a timeout parameter. It is the driver
  *	responsibility to call the digital stack back through the
diff --git a/net/nfc/core.c b/net/nfc/core.c
index f521669293f05..af2c9bd1fadb8 100644
--- a/net/nfc/core.c
+++ b/net/nfc/core.c
@@ -1133,7 +1133,7 @@ int nfc_register_device(struct nfc_dev *dev)
 			dev->rfkill = NULL;
 		}
 	}
-	dev->shutting_down = false;
+	WRITE_ONCE(dev->shutting_down, false);
 	device_unlock(&dev->dev);
 
 	rc = nfc_genl_device_added(dev);
@@ -1167,7 +1167,7 @@ void nfc_unregister_rfkill(struct nfc_dev *dev)
 		rfk = dev->rfkill;
 		dev->rfkill = NULL;
 	}
-	dev->shutting_down = true;
+	WRITE_ONCE(dev->shutting_down, true);
 	device_unlock(&dev->dev);
 
 	if (rfk) {
diff --git a/net/nfc/digital_core.c b/net/nfc/digital_core.c
index 18236221d8988..cf36b19af25fa 100644
--- a/net/nfc/digital_core.c
+++ b/net/nfc/digital_core.c
@@ -162,7 +162,11 @@ static void digital_wq_cmd(struct work_struct *work)
 
 	cmd = list_first_entry_or_null(&ddev->cmd_queue, struct digital_cmd,
 				       queue);
-	if (!cmd || cmd->pending) {
+	/*
+	 * Unregister has already handed an in-flight command to the driver
+	 * and will free whatever is still queued. Do not submit another one.
+	 */
+	if (READ_ONCE(ddev->nfc_dev->shutting_down) || !cmd || cmd->pending) {
 		mutex_unlock(&ddev->cmd_lock);
 		return;
 	}
@@ -244,6 +248,11 @@ int digital_send_cmd(struct nfc_digital_dev *ddev, u8 cmd_type,
 	INIT_LIST_HEAD(&cmd->queue);
 
 	mutex_lock(&ddev->cmd_lock);
+	if (READ_ONCE(ddev->nfc_dev->shutting_down)) {
+		mutex_unlock(&ddev->cmd_lock);
+		kfree(cmd);
+		return -ENODEV;
+	}
 	list_add_tail(&cmd->queue, &ddev->cmd_queue);
 	mutex_unlock(&ddev->cmd_lock);
 
@@ -846,9 +855,31 @@ void nfc_digital_unregister_device(struct nfc_digital_dev *ddev)
 	cancel_work_sync(&ddev->cmd_work);
 	cancel_work_sync(&ddev->cmd_complete_work);
 
+	/*
+	 * A command with pending set has been given to the driver as the
+	 * completion argument, so freeing it here would let a late
+	 * digital_send_cmd_complete() write cmd->resp into freed memory.
+	 * abort_cmd() drops that exchange; the driver may schedule
+	 * cmd_complete_work before it returns, so drain both works again.
+	 */
+	digital_abort_cmd(ddev);
+	cancel_work_sync(&ddev->cmd_complete_work);
+	cancel_work_sync(&ddev->cmd_work);
+
 	list_for_each_entry_safe(cmd, n, &ddev->cmd_queue, queue) {
 		list_del(&cmd->queue);
 
+		/*
+		 * A command that was never submitted still owns its request.
+		 * A command whose completion work was cancelled above may
+		 * have a response that nobody consumed.
+		 */
+		if (!cmd->pending)
+			kfree_skb(cmd->req);
+
+		if (!IS_ERR_OR_NULL(cmd->resp))
+			kfree_skb(cmd->resp);
+
 		/* Call the command callback if any and pass it a ENODEV error.
 		 * This gives a chance to the command issuer to free any
 		 * allocated buffer.
-- 
2.56.1


