Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060903;
	b=CYHPX8fddv2xPWTmMVXmurGn+MxQX0f2BT1aBrp//9Vh1nKL2xo7VU1pV6FWQf7ZSrs7
	 D0dukMgGGtfuuhdP+y1LC9JkYC2iMN7lsXanQrx3ppyCuyS2VwPOA09U0fz5felzpenbw
	 8s3/2uWoBFNcWOEb/+eTI7+Iz1mb3fvE5q+ptjGkmy3uz1ndIYNAGR43O0mXcYvS/4bjr
	 YbHftbeYgRQtnQ+Q0zcrzilETIU3j2DPvBFZjZ68SDMZLxB+y9JdeZoqYd62SoNdIP3FV
	 GEvYm/rGlEH5VhMCMM3IaD34wVWl5TJ9VK07geoFDE4ZdiX9PW7YYpRyOs9xuNNY5Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060903;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=jLhs6PEKaNdvr0AAwNKDW0NHMzRdrmsaefl9VhhkdSs=;
	b=m2HkTy4som9CYg4GGBZgXJGjSScK9gUL/SorNgE9rvMHtWruBantE7IHjk61cEk1uHrU
	 vFriXREKNL+47Gr5Jam8YNrFaRrns2u0gZj/y6sel6mRSoYTwinC6imzzFWUU2X2FphF3
	 R1QR3pCT/gIDryB8bGcjb2uwaelm3OA6sgVbtz6yb0CAsaF5/Kj9YmZAZMyhWv7fQvsU+
	 BXLYFY0W9OiXSYO0kAvLrTW7/jNSmyfPfbExBn7nPiPLDukJ84g07zDOeas/dWFfiOHEx
	 Dqtnm4BPR5UsbfmgBPLpXHDoD5MivAiL2aiBoQXOvuR8yVsr3OK4U0dzu9bvJ8QrI6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=fyXhaaUa;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52ED2606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 07:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52ED2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=fyXhaaUa
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ac398f4;
	Sat, 12 Dec 2026 15:34:58 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: netdev@vger.kernel.org
Cc: sukhdeeps@marvell.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com
Subject: [PATCH net] net: atlantic: initialize poll_sync before registering PTP clock
Date: Sat, 12 Dec 2026 15:34:56 +0800
Message-ID: <20261212073457.3132142-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2692d2f3003a1kunm0376557f10b940
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGUpJVh9DSBkfGE9NS0NOTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=fyXhaaUabKs93vvepiAO9p9ZSZqHRcSZS5UtHaK2a1N8Tl5m4mOPOiGgnn+qmlWtOzykdl3GKeXfPv8/5NyxdFSThvtzjLs/UojmO6GkcrjslWp8OKj/sTZmmou/OUZG/pakDfgABdxGxvg50EUBzum13ygyTyijOyCog2Mv0X0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=jLhs6PEKaNdvr0AAwNKDW0NHMzRdrmsaefl9VhhkdSs=;
	h=date:mime-version:subject:message-id:from;

aq_ptp_init() publishes /dev/ptpN with ptp_clock_register() and only
afterwards runs INIT_DELAYED_WORK() on aq_ptp->poll_sync.  aq_ptp is
kzalloc'ed, so in between the two calls poll_sync is an all-zero
delayed_work, and nothing serializes the two steps against the PTP
chardev: ptp_clock_register() returns only after cdev_device_add() has
made the device node usable, and the EXTTS enable path takes only the
per-clock pincfg_mux.

An ioctl(PTP_EXTTS_REQUEST) issued in that window reaches
aq_ptp_extts_pin_configure(), which calls cancel_delayed_work_sync()
and schedule_delayed_work() on the zeroed work.  That trips the
unconditional WARN_ON_ONCE() checks in __queue_delayed_work()
(timer->function != delayed_work_timer_fn, !list_empty(&work->entry))
and the WARN_ON(!work->func) in __flush_work(), plus, with
CONFIG_DEBUG_OBJECTS_TIMERS=y, an ODEBUG assert_init warning on the
uninitialized timer.  On kernels without debugobjects the queued timer
is silently dropped by __mod_timer() (by inspection) because
timer->function is NULL, so each ioctl in the window leaves a WARN with
a stack trace from the driver's own ->enable callback:

  ODEBUG: assert_init not available (active state 0) object: ...
  WARNING: lib/debugobjects.c:629 at debug_print_object+0xd1/0x120, CPU#1: repro/103
  Call Trace:
   <TASK>
   debug_object_assert_init+0x1c2/0x250
   __timer_delete+0x6d/0x130
   try_to_grab_pending+0x48/0x3f0
   cancel_delayed_work_sync+0x19/0xa0
   aq_ptp_gpio_feature_enable+0x46b/0x4e0 [atlantic]
   </TASK>

  WARNING: kernel/workqueue.c:4409 at __flush_work+0x6be/0x6e0, CPU#1: repro/103
  Call Trace:
   <TASK>
   cancel_delayed_work_sync+0x81/0xa0
   aq_ptp_gpio_feature_enable+0x46b/0x4e0 [atlantic]
   </TASK>

  WARNING: kernel/workqueue.c:2606 at __queue_delayed_work+0x1d8/0x1f0, CPU#1: repro/103
  Call Trace:
   <TASK>
   queue_delayed_work_on+0x80/0x90
   aq_ptp_gpio_feature_enable+0x4a4/0x4e0 [atlantic]
   ptp_ioctl+0x8a7/0xef0
   </TASK>

  WARNING: kernel/workqueue.c:2608 at __queue_delayed_work+0x1cf/0x1f0, CPU#1: repro/103

Move INIT_DELAYED_WORK() to before ptp_clock_register() so the work is
fully initialized before the clock device is usable.  The sync1588 work
can also run before aq_ptp->ptp_clock is assigned, and after
aq_ptp_unregister() has cleared it (which the old order already
allowed), so guard the ptp_clock_event() call in aq_ptp_check_sync1588()
with a NULL check; the event is dropped instead of dereferencing a NULL
clock.

Found by static analysis of the PTP setup ordering in this driver.

Fixes: 9c477032f7d0 ("net: aquantia: add support for PIN funcs")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/ethernet/aquantia/atlantic/aq_ptp.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

Tested on a forensic kernel (Linux 7.3.0, x86_64, KASAN + LOCKDEP +
CONFIG_DEBUG_OBJECTS_TIMERS=y) with an emulated PCI device bound to the
unmodified atlantic module.  The registration window was widened to 3 s
with an out-of-tree kprobe module to make the race deterministic; the
natural window width was not measured.  With the unpatched module, an
ioctl(PTP_EXTTS_REQUEST) issued inside the window produced the warnings
above in 3/3 runs; the workqueue WARNs are unconditional and do not need
the debug options.  In a separate run with this patch applied,
aq_ptp_init() completed, the same in-window ioctl returned 0, and no
workqueue or ODEBUG warning appeared.  No request was sent after
initialization completed, so normal PTP operation after probe was not
exercised.  On master only git am and checkpatch were run.
A reproducer package is available on request.

diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_ptp.c b/drivers/net/ethernet/aquantia/atlantic/aq_ptp.c
index 558ac9237f75..2af26eec4c2d 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_ptp.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_ptp.c
@@ -1468,6 +1468,8 @@ int aq_ptp_init(struct aq_nic_s *aq_nic, unsigned int idx_ptp_vec)
 	spin_lock_init(&aq_ptp->ptp_ring_lock);
 	mutex_init(&aq_ptp->ptp_filter_lock);
 
+	INIT_DELAYED_WORK(&aq_ptp->poll_sync, &aq_ptp_poll_sync_work_cb);
+
 	aq_ptp_offset_init(aq_ptp, &mbox.info.ptp_offset);
 	aq_ptp->ptp_info = aq_ptp_clock;
 	aq_ptp_gpio_init(&aq_ptp->ptp_info, &mbox.info);
@@ -1500,7 +1502,6 @@ int aq_ptp_init(struct aq_nic_s *aq_nic, unsigned int idx_ptp_vec)
 	if (a2_ptp)
 		aq_nic->aq_hw_ops->enable_ptp(aq_nic->aq_hw, aq_ptp->ptp_clock_sel, 1);
 
-	INIT_DELAYED_WORK(&aq_ptp->poll_sync, &aq_ptp_poll_sync_work_cb);
 	aq_ptp->eth_type_filter.location =
 		aq_nic_reserve_filter(aq_nic, aq_rx_filter_ethertype);
 
@@ -1660,7 +1661,9 @@ static int aq_ptp_check_sync1588(struct aq_ptp_s *aq_ptp)
 			ptp_event.timestamp = time;
 
 			ptp_event.type = PTP_CLOCK_EXTTS;
-			ptp_clock_event(aq_ptp->ptp_clock, &ptp_event);
+			if (aq_ptp->ptp_clock)
+				ptp_clock_event(aq_ptp->ptp_clock,
+						&ptp_event);
 		}
 
 		aq_ptp->last_sync1588_ts = sync_ts;
-- 
2.43.0

