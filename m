Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070526;
	b=s+5Rlu7DLfGWTOefT0QwT4gDWbimpJH36wXI8EANrZ2Sc/GQlQ9sa9mc1Rh1woQ9dpyy
	 c8eYD8IOn0BvmqLaai5U4Aqx/QRzDnLUfCLDuJsb1//8T7KM3chLK3dlQEH8jLtBpd1bt
	 B+uZkaWpTyX/sYhHBnkOz67P+gC4aqrfeXxquKJ92MAtK2+MPL/O1iAiwzg6LWLdTZaCj
	 oG6wxktdmtkhOOL1IKCgET+B7qmcQinU5T6mnS0LxnfiuX9l5C1Jc1JSyXi5paiUKmBuc
	 pjvHu92M2iPYSenfFC9eVqb2kZ+B/pIPgPsfHj7AlXOiP6LxCUmtS0SrMhq8/ecu0fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rYcdouVp58cu0vw3zcH/Lu/LGua6uklMzCbGUA975f0=;
	b=mU8ZRDd+NDGA3X2+itLe2jEFAkdwoJ8wBYbPztye4+AyWAlK3d/SQu4mREBoJ9qDwehM
	 YR/y8G+5tCAa5CYiItI/wGT6CrPT5jAEYS3gZeyOdVJS+gEiXvQ6w1BafRS525Yg1ICQF
	 H+8//27N82X+jX/y4VS3WfpkO6SvTevtRSqqy0vQIqx1tX5+bBySY43lXqwumLsT0eVJb
	 y135Bss2A2s2Vdtf9ih0dCGs/KE07eVOBFe8/YqvGXznEAD+Cdtb1M7/B9oPSHbu3at19
	 icSzuJG6n68ni0ZP0TMR1cZ83PYK5IunpLmCwD2d0OXZzonRNHHUuVP2ipyZgdSrzMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOjzmZfo;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0506B606A33E
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 10:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0506B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOjzmZfo
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b61b418e97so2418940c88.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 02:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070525; x=1797675325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rYcdouVp58cu0vw3zcH/Lu/LGua6uklMzCbGUA975f0=;
        b=zOjzmZfoMEGEPPf+6PTw1PZCyYwYc13yNcuhk3cDCSpJZtegOck7qiENZoQPPNjHmp
         c8hNNugUf47WWwqXNC87+9/KjhqLH2B8rqzZ3kYhA9+L53WvD6jhxx7trB4uBFAHMRPt
         20gMQ/THQb8qtpeoAe+AXdJO1WDtSj46gZNq9sdw2lUVtnTJrTdNr0X6ecssh9mJkoGA
         FHfUgjhcfReUJVU9KlNxgnLBq4scaSwEuib5QLzIMH37cnDcqChtaYPfS+WQRnYCri6Z
         GSuiVvyQDpX8tCaw4gcd+9GMPO3dLGx2tdr7KSuNOk4F/g/+XnRAhxcKuk9Z9PTME+Cy
         xEDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070525; x=1797675325;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rYcdouVp58cu0vw3zcH/Lu/LGua6uklMzCbGUA975f0=;
        b=QC2HJl+l6x5KKmdnzB3ocwzO0gxP8wPnCtG920Zc2h/XiYAvHYvb6Qt1KoP6RK2ss8
         oKWrLxekDh+0J50VCCFu3gdhlObPeo0A8X9GVKkZfYFANOIV68rnj6FXOTM5u4R7Idcr
         ou98PSe8M6Po8KP6Ihhnubsezt82Ho9TGnswpmFrPsNdvsFEomS1VXU5DwdFKM2C/zuN
         3aRBeIA6vBYqot3zxd6TdMR9kdq05DJjsdc5BISQB519Zt/indhVE8SwYP2d0qpUJBx1
         TIgcBJM5h8ruuZ72w0OfO/nAtQN74e2UzOHP8lQDCLpbmFO+eTHNGZr9sQDC5QTMU6j2
         jgaQ==
X-Forwarded-Encrypted: i=1; AL+hErE1WhuSIBFYhqrLJfCi7uNCLjvclY/UUNG72VZurJon8+w2M2xuG9AMfZS7zU1gHA5fBq3uGXw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4JylJrj1lMXMgKS590a7NYFNmJtKXv2W8Ly9PvzXBMrf/jrI1
	KhIJhvk1GtYNCJ7sJQLu1u8Mwf4n1zX3p+2DsciAinC0Oiui/jA1odRQ
X-Gm-Gg: AZFdTZfXntukknjQRWjmJCRRvz3IdHn2EUhPSXQ54/n7LU/emRChTUXTsxMLYGl0pT3
	fq8P1U7PekyfmlDsp5XDGYJ6txBH6d4ubSlt8bi3gLrUai/JFbw4bAsfkQNDrN8CQlumr+2HXcP
	Sye9H87oPFYD4jyOGuVUVPOv8tKUMf7C5weJfeIvvYHeWxmHFV5kWrkcYIWxtbBIUtlKewDcetk
	BMKuUfgkeH3kAfsOYHh72KaKrBR/FYMfdRcXXrSPn1/UEPWzQTcNSh5nSeG1IIFoun/r6g5l8oh
	8qZUm/rSQpcP1ZxZv7MObmeFzMe8cMUy+jZ+JgOQflFzus+7yW4p9l7D9uCcrpfKUPChNJPt5FS
	D/3H1WcYgA6JXw2vcxS6vrvxBKA57s5ketkEDlzaye9wPQB4rgvduXwe2JsVQiZhbFBkJpgJyja
	4AfzOOanvalVz2ol941KbMSn0DZ9JEYdz7cdbR4NCvp9VhiKJCgyNtCiX3aBF/LMjMYVYHycJ37
	adqi+zbvt99oPBZGx6rQaiwdOZF6WAjjHAge6gRGNXladypBNax5Yo7Xc/s/ZqZlrUGhoxYvaED
	DUpaPGA8DEELr1tVxRDQVw/OyKqWXI9YrTaAdWaH
X-Received: by 2002:a05:701a:cc51:10b0:1b6:18db:1664 with SMTP id a92af1059eb24-1b62532c2dfmr278839c88.27.1797070524983;
        Sat, 12 Dec 2026 02:15:24 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.236])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622160283sm4887948c88.14.2026.12.12.02.15.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:15:24 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	M Chetan Kumar <m.chetan.kumar@intel.com>,
	netdev@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] net: wwan: iosm: Use raw spinlock for task queue
Date: Sat, 12 Dec 2026 18:15:11 +0800
Message-ID: <20261212101511.82121-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Five hrtimer callbacks post work to the IOSM task queue:

  ipc_imem_startup_timer_cb()
  ipc_imem_td_update_timer_cb()
  ipc_imem_fast_update_timer_cb()
  ipc_imem_td_alloc_timer_cb()
  ipc_imem_adb_timer_cb()

hrtimer callbacks run in hardirq context on PREEMPT_RT.  They call
ipc_task_queue_send_task() with wait=false, which reaches
ipc_task_queue_add_task() and takes q_lock with
spin_lock_irqsave().  q_lock is a plain spinlock_t, which is a sleeping
lock on PREEMPT_RT.

Use a raw spinlock.  The critical section only updates the queue index
and element and is short.  The hrtimer callers use asynchronous posts,
so none of the reported paths waits for completion inside the timer
callback.  Existing synchronous callers remain in sleepable contexts.

Fixes: 3b575260cb86 ("net: iosm: bottom half")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/net/wwan/iosm/iosm_ipc_task_queue.c | 6 +++---
 drivers/net/wwan/iosm/iosm_ipc_task_queue.h | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wwan/iosm/iosm_ipc_task_queue.c b/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
index 069075481825..70f12252160c 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
+++ b/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
@@ -92,7 +92,7 @@ ipc_task_queue_add_task(struct iosm_imem *ipc_imem,
 	/* tasklet send may be called from both interrupt or thread
 	 * context, therefore protect queue operation by spinlock
 	 */
-	spin_lock_irqsave(&ipc_task->q_lock, flags);
+	raw_spin_lock_irqsave(&ipc_task->q_lock, flags);
 
 	pos = ipc_task->q_wpos;
 	nextpos = (pos + 1) % IPC_THREAD_QUEUE_SIZE;
@@ -121,7 +121,7 @@ ipc_task_queue_add_task(struct iosm_imem *ipc_imem,
 		result = 0;
 	}
 
-	spin_unlock_irqrestore(&ipc_task->q_lock, flags);
+	raw_spin_unlock_irqrestore(&ipc_task->q_lock, flags);
 
 	if (result == 0) {
 		tasklet_schedule(ipc_tasklet);
@@ -180,7 +180,7 @@ int ipc_task_init(struct ipc_task *ipc_task)
 	/* Initialize the spinlock needed to protect the message queue of the
 	 * ipc_task
 	 */
-	spin_lock_init(&ipc_queue->q_lock);
+	raw_spin_lock_init(&ipc_queue->q_lock);
 
 	tasklet_init(ipc_task->ipc_tasklet, ipc_task_queue_handler,
 		     (unsigned long)ipc_queue);
diff --git a/drivers/net/wwan/iosm/iosm_ipc_task_queue.h b/drivers/net/wwan/iosm/iosm_ipc_task_queue.h
index df6e9cd925a9..2413773575a0 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_task_queue.h
+++ b/drivers/net/wwan/iosm/iosm_ipc_task_queue.h
@@ -44,7 +44,7 @@ struct ipc_task_queue_args {
  * @q_wpos:     First free element of the input queue.
  */
 struct ipc_task_queue {
-	spinlock_t q_lock; /* for atomic operation on queue */
+	raw_spinlock_t q_lock; /* for atomic operation on queue */
 	struct ipc_task_queue_args args[IPC_THREAD_QUEUE_SIZE];
 	unsigned int q_rpos;
 	unsigned int q_wpos;
-- 
2.43.0

