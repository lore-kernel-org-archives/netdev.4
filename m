Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647042;
	b=xY/5h6WMGV5xm5TfstPYQUxZz2BJ2vgZ0caBylIk+sp4s54vYJOSeN1gfy9fWEY0eXHV
	 2lpRbhlG2qZ3KZVVbiA48s4RzdZlu2aTy3i45ql8ezM+YQxXg9Qn57XsuNUqqtv1oWVxm
	 8tpccZldgUxxQQQLeQKbDIDK38xqLrUiQh9TzPQwDu9U6Bs6EtuNrN5r3JHVbLeTTESFx
	 mH05ZmJDBQkAoeIbo1/V/6GyLEoHAUJNzSDoezV3DRM8dm7TQd6QrwjxeV2xx/WzJ8hzP
	 ali3OCMfgR4lZNeua12rLAqZu/dfQt2G5Shw9OqVKL3R1Nyf/lGTYWu2befJa3wHhLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Y23/7JjnY7Drct0m+09XLrRPpH+nJprZI2w19sDZzzA=;
	b=Y60BC8JIHAkIwDX+mhA4kQ5Np4x2VwJZnoLks8dSboeKMXCtm4DRvLxcKfrTGqwc7Y0K
	 nodDX6nYNTh8rJiJohoyKtyzXI7qK6CxWY7Ys4mTo7RUs+HsnJ52x+xdvIMFObu6CbNDp
	 Qc22fIHxHfuO0/BIlIJqWhIIAsjXh0zUWgb9gKT0QsMEseK7re8V2Fr8Xo5BY16Jcs5nk
	 LuqOxN5cbi6scX9qcekuzHoIJ8s43kG9BWKE4HT+020mJjO4DU82NWEbWsymx5H5ovXwq
	 JNrjUwEHA1Ec6eLMsU6pNxbQSTYV7Fcbfk367xiuih80yCz71agSJIVZ0FHr2qFmS8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9BUDl9n;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3B6606A693
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 16:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A3B6606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9BUDl9n
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd84544573so48874205e9.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647040; x=1799251840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y23/7JjnY7Drct0m+09XLrRPpH+nJprZI2w19sDZzzA=;
        b=t9BUDl9ne6JhB5KfeYxzIb4r9O/TLyRNcG8VZRQWTE5VWWFtO5x5TdA7jiW9KhmHL2
         G8Wkhz49OLv5vfPg86PII2c8xpb3z0e+8uVsvF1LYjoQafnYxFoqYvDGeLFUx0Tut897
         FA8VQqVHIXvO77WxqgDAvesqnhNX4QSqyeRiEF9HYljJmULDvNVC04s2UEJYdPbAy4pT
         4XgTRoz8fx+nE0ceUSb4Fd8TXnI23G1lhtx+QN7gvlQ68iy9KIlSGmoyicDRBIfLLRzR
         TEqPKC9rSTnkkdCoa1wQO7UqYhasSQ8jm2b9i+yQFUKHd+FG+GFqBUphVexkggWzxols
         kjEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647040; x=1799251840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y23/7JjnY7Drct0m+09XLrRPpH+nJprZI2w19sDZzzA=;
        b=que+uy+0yDQ1z+7/+bz5W0/p36Do3JqOlECSKuK3bgGfMvpTVgHE+zDu648vh0imy9
         bOYGEoYq9OogNI9s08gMgVdmhCv0m0j8ZI8JSCh5kduFNYGlGB6w9qWBNkv4gZ0DvAIf
         vdSnYjit+5Jxoz+Zry8aFt/gXJUiB7yVe0s45SgH6yC87m30FXaV5N37nie504WSesS+
         p4VC14szRdpS4OJyzGB3cbLswJeRvdfOEW+4lD6CSCHgAHXAYtKqkJmiz1MzGX57qtkh
         mwNfP065fjbnGvTcbEQwaJffha5rRkxCmNESkskFOLhxg3bjdJ1euNkrDQ101BZagBga
         vVVw==
X-Gm-Message-State: AB4q+uHx8osZrwjlhkPzdTT+jFz2jPt3JXkc5QaHp82kGR6yyIZ/Uc12
	vmQt3lMGoJ7fznyKY/E6pvbkfNjehVX3kIH7SeK+i4XeW3CjldEnaGPHgkRcBljp1FI=
X-Gm-Gg: AZFdTZdgNf1VHrHaiP6DecdCza8IbeAAV/4+rPraox+3pnms0NDDZBuLUuWaIgFo6QL
	WjetNC/6emhcvB+663kL7596oNTZzdPi1qTZ1fH2dRZRGbqrImdj9t7Zi5AJ2liUELv7hGI9qqn
	elgnQN2xIAqnlyp35tevb/9IUu4mYKwi9jCMSKlc4+Ep7h13jt3ETrqWJS80u3tZxmfXl9+LhLn
	aIiLHO9lcoR2fX2Hm+Ox6iegkQQur6Dn4q2IbkQpUiDWz6Fc49K4gBXIqPiI0HdUD9IHsKJjyP2
	YC5E7U2tujmU95ZoHNgNXUYnhSzlWEjBLMbAvKjPFjS59m1FM4kVVLi1na42oy4dxAtio3ac6Kd
	4s6d33X5OPLp/b8Exa8qo52Pl065xblbqZpjXLhuSxfLvuKsHqLaKlk7PPZGLcDmg1KdMhwZL80
	bIJodoETmE8z1FZ3Vl7wlDz4OseYAjBnMzPz9VuBThtZXUyyXvuC3fPUw7YtmmxkKHhebYBBUE+
	O1TjfCDLCdIUBIxqzoHKOviheXqJG3tQE6aIa90oz1XKwYKJTC6q38tbuTJNV5JYvM3ghuntRXN
	naAS8nPw25xsFrGB4Rd0N1UefguF5VI/K228XoRyPljmfr1xXiYyu2yITid4A3qoUG7lxemVGbl
	Fxd+9aNS3hIjhzcUDos4XuYJsCir4QSKYpEfa0bipgo2+kpUNx2Kb0hpvmwrITOsTy4Ku/I5y5m
	Xt
X-Received: by 2002:a05:600c:a00c:b0:4bd:97e8:ff39 with SMTP id 5b1f17b1804b1-4bdcf8b88bfmr431489235e9.27.1798647040008;
        Wed, 30 Dec 2026 08:10:40 -0800 (PST)
Received: from kali ([95.86.72.2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm65682924f8f.37.2026.12.30.08.10.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:10:39 -0800 (PST)
From: Naveh Medalion <naveh.me123@gmail.com>
To: krzk@kernel.org,
	kuba@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lkp@intel.com,
	syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com,
	Naveh Medalion <naveh.me123@gmail.com>
Subject: [PATCH net v8] nfc: nci: stop queuing work when unregistering device
Date: Wed, 30 Dec 2026 18:10:02 +0200
Message-ID: <20261230161002.46874-1-naveh.me123@gmail.com>
X-Mailer: git-send-email 2.53.0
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

syzbot hit a "pwq busy" warning in destroy_workqueue() when removing an
NCI device in nci_unregister_device().

After commit 4527025d440c ("nfc: nci: fix circular locking dependency in
nci_close_device"), concurrent callers in nci_send_cmd(), nci_send_data(),
nci_recv_frame(), nci_rsp_packet(), nci_core_conn_credits_ntf_packet(),
nci_hci_data_received_cb(), or expiring cmd_timer/data_timer can race
with destroy_workqueue() and insert new work after drain_workqueue()
completes, triggering the pwq_busy() warning. In addition, nci_cmd_work()
and nci_tx_work() running during teardown can re-arm cmd_timer and
data_timer, leaving pending timers when nci_free_device() frees ndev.

Use timer_shutdown_sync() on cmd_timer and data_timer and
disable_work_sync() on rx_work, hci_dev->msg_rx_work, cmd_work, and
tx_work in nci_unregister_device() after nci_close_device() completes.
This permanently prevents any further timer re-arming or work queuing
without touching the workqueues. Purge any remaining skbs from the
queues and wake up any late request waiter with nci_req_cancel() before
destroying the workqueues, and purge the queues again in
nci_hci_deallocate() and nci_free_device().

Reported-by: syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c2d417f06523d8133c6a
Fixes: 4527025d440c ("nfc: nci: fix circular locking dependency in nci_close_device")
Signed-off-by: Naveh Medalion <naveh.me123@gmail.com>
---
Changes in v8:
- Replace the NCI_DESTROYING flag and per-callsite spinlock checks with
  timer_shutdown_sync() and disable_work_sync() in nci_unregister_device(),
  cancel any late request waiter via nci_req_cancel(), and purge any
  late-queued skbs in nci_unregister_device(), nci_hci_deallocate(), and
  nci_free_device().

Changes in v7:
- Avoid nesting tx_q.lock inside cmd_q.lock in nci_unregister_device() to
  prevent lockdep recursive locking warnings across sk_buff_head queues.
- Guard queuing rx_work in nci_recv_frame() and nci_data_timer() under
  ndev->rx_q.lock, and guard scheduling hci_dev->msg_rx_work under
  ndev->hci_dev->msg_rx_queue.lock in nci_hci_data_received_cb().
- Synchronously cancel rx_work and hci_dev->msg_rx_work and purge all
  remaining skb queues in nci_unregister_device().

Changes in v6:
- Check NCI_DESTROYING under ndev->tx_q.lock before updating cur_conn_id
  and enqueuing skbs in nci_send_data() and nci_queue_tx_data_frags(),
  freeing the skb(s) and returning -ENODEV on teardown.

Changes in v5:
- Guard the data path (nci_send_data(), nci_core_conn_credits_ntf_packet(),
  nci_data_timer(), and nci_tx_work()) with NCI_DESTROYING under
  ndev->tx_q.lock, and cancel/purge data_timer, tx_work, and tx_q in
  nci_unregister_device().
- Fix whitespace and blank line formatting issues in core.c and rsp.c.
- Fix Closes: URL and sender name consistency.

Changes in v4:
- Fix indentation of nci_send_frame() in nci_cmd_work().

Changes in v3:
- Replace early NCI_UNREG/NCI_UP checks with a dedicated NCI_DESTROYING
  flag serialized under ndev->cmd_q.lock after nci_close_device(), so
  nfcmrvl firmware downloads and device reset during close are not blocked.
- Also guard queuing cmd_work in nci_rsp_packet() and re-arming cmd_timer
  in nci_cmd_work() under ndev->cmd_q.lock.
- Purge ndev->cmd_q after cancel_work_sync() in nci_unregister_device() to
  avoid leaking queued command skbs.
---
 net/nfc/nci/core.c | 20 ++++++++++++++++++++
 net/nfc/nci/hci.c  |  4 ++++
 2 files changed, 24 insertions(+)

diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
index 73e3a9647..f9dbfdbfb 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -1233,6 +1233,10 @@ EXPORT_SYMBOL(nci_allocate_device);
  */
 void nci_free_device(struct nci_dev *ndev)
 {
+	skb_queue_purge(&ndev->cmd_q);
+	skb_queue_purge(&ndev->tx_q);
+	skb_queue_purge(&ndev->rx_q);
+
 	nfc_free_device(ndev->nfc_dev);
 	nci_hci_deallocate(ndev);
 
@@ -1329,6 +1333,22 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	nci_close_device(ndev);
 
+	timer_shutdown_sync(&ndev->cmd_timer);
+	timer_shutdown_sync(&ndev->data_timer);
+	disable_work_sync(&ndev->rx_work);
+	if (ndev->hci_dev) {
+		disable_work_sync(&ndev->hci_dev->msg_rx_work);
+		skb_queue_purge(&ndev->hci_dev->msg_rx_queue);
+		skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);
+	}
+	disable_work_sync(&ndev->cmd_work);
+	disable_work_sync(&ndev->tx_work);
+
+	skb_queue_purge(&ndev->cmd_q);
+	skb_queue_purge(&ndev->tx_q);
+	skb_queue_purge(&ndev->rx_q);
+	nci_req_cancel(ndev, -ENODEV);
+
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
 	destroy_workqueue(ndev->tx_wq);
diff --git a/net/nfc/nci/hci.c b/net/nfc/nci/hci.c
index c03e8a0bd..bba546f31 100644
--- a/net/nfc/nci/hci.c
+++ b/net/nfc/nci/hci.c
@@ -801,5 +801,9 @@ struct nci_hci_dev *nci_hci_allocate(struct nci_dev *ndev)
 
 void nci_hci_deallocate(struct nci_dev *ndev)
 {
+	if (ndev->hci_dev) {
+		skb_queue_purge(&ndev->hci_dev->msg_rx_queue);
+		skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);
+	}
 	kfree(ndev->hci_dev);
 }
-- 
2.53.0

