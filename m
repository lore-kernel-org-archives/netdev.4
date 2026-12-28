Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477312;
	b=L7dBnPHCQwJ8a1qFwPlk0vBz0MG8zPyS4b7bZx7yKdZFMz5b7R9EoFrTxC9RxtBUsZUq
	 K22NgumHAe4Ey2V2JexaoP8VdRr7DJ0J5RwQkZgydBCHqr1hAcfH9RuoePAaKN2ga5LUX
	 SfYKWvIBFChToI3KG4St2w30KlsGYZEDeNOMHezpRRhyJviW88XOxEp93haw0wSSGWa2U
	 AmG2l9rhn75NCyaGgOjiqRp6QPcH1MMIEq1/VlEeWbyrG9eVupl+JXpxm8CyW9UabjTBZ
	 rexdNvdUvZ8XUGvXrh1lbZeYxzf8ZJaWs+N30BEfnugtEzW0mIXM735GP+28Mq/8jIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:Received:Received:Received:Received:
	 Received:Received:Received:From:X-Google-Nh-Sender:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=j/emUMjprbdgP0Uf34KdAFMTHOLakmK2xBQ+4cd8OzY=;
	b=hp5KqM9ACZUBviVK8WzVOfFX80pKclI5rmwlKtN2+9rfGgCiIoW9zt/4+CuyzgBf7K0a
	 6jrewNrCyKRXdtwsFw5hsXTTXsSrTHe3HEHv4gwF+o/NMNvtfbEzWM906BQfDLb+Kr2sG
	 hc2LaCSZ2GDbH6yliLwL6X1ZDHPUC9XI/rPhdGSUXPBMCsm3w0JflQ6Ort114I7rU9/RY
	 lsmUiSGs6jaWbYR8Hqp8LF6iPTKcQWkghRR6zP/KwJ8NCfoLg5OIn/6GW5TyAQHLSedzJ
	 Ea54aMdkxiLZ4YQRmbcihp47G4NkH5sBT0r0g9atcDh8psyTVsPaOTbV3ocV7LoeruQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmAyFLFD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E013606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 17:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E013606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmAyFLFD
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5608e3fb864so63739541cf.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:01:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477310; cv=none;
        d=google.com; s=arc-20260327;
        b=fcrc00nFpUuQoKsY5Z4ZKPo+OexKvkUDNQ0175+BwvUP5hb5NQeD9h01DrAVBSUQ1L
         x0I9aRE7ySmVBINfmC4Qi+W3THzkzuQZ8qkhtU+O+JAYnWyzJrvz1VOyJONRcuzkzrjk
         RU05svBiogA0aDxBCEJexIdElewygVgN+EzJdi5RloycSQW8wyB5wuieUfkTXfzR9Ee4
         2KzjxhtMxINj8xsa7Nxx2/SarkQAIZpAc+0+8QyXwDIeNSgOoUhyZjbLPZrc5824zgHL
         cpGzPSKxFjUNOK474W3L3C9SfoYthPpzC12H421QMMBHDwAw1uvFbm4jq5KYVtIjLPPG
         DxBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=j/emUMjprbdgP0Uf34KdAFMTHOLakmK2xBQ+4cd8OzY=;
        fh=t7yQSFwKFYt8lwN5SV7L+HqpIzXMG+C7FnqBpx5HThY=;
        b=A0mVimO6iB4i8SbmAOw5C2NVK5S366r60oLG0Dc6Vhqd2SWT0v4ot5EBPFWBKpslMV
         XMYdSbrXyD58w3PYSdybqRHrKf9HMpZ1D6HM0FFx0K6VADlnKxs2u3p4TEQTRvEjkDDm
         zHIt47Mnn/7YbXKT1T8b3UDDQ7lrQe3U4sK6V7oEjZcLMD+0iuh0ZmpmqMP1CFGkV1vc
         hnwveqDQGo5nR1ou9DznyrKvBQkJP3S5DSgA8NcUcR7k0mNZcxDK88m8/0DPf82IMJV2
         NwIqmsq7CNXG4ZxRpX62n/IXfqzqwRQQOCNQqruwS+iZnK7BK3Sz+UfnSKT3Auj513CA
         N9qA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477310; x=1799082110; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j/emUMjprbdgP0Uf34KdAFMTHOLakmK2xBQ+4cd8OzY=;
        b=QmAyFLFDmn8F1PyQ4vZB38ibzr99FxiZBEusKtyyc6Yig0uxAR6gDZLQBvt4fBKm6A
         NVadxl6JIrj9e2fDkZRgv6jbBMO9hBejO+OwtVoYBjpAZ8LqzA/Ede96HO0dKwvHEEbX
         QBRnU+RM2LPIdwtQ/odD1uJRfobasT+jOcU3dolqBq5GC+Gc9ZZ/FqYbN++jv/8BbFkD
         5iRvMHwhY0pFTKgZhXzm++IS4g2I2rtjeyi+jCeMGgZjsnQok0XyOpahnQ/Wr7rX9eOQ
         JKYYgYOQlNjZmxlepZHLpoMVrF/KqYNsucqqsyNP2zgMqnOLfjAIkebNSOmTSfH1rTkg
         k+cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477310; x=1799082110;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j/emUMjprbdgP0Uf34KdAFMTHOLakmK2xBQ+4cd8OzY=;
        b=2TsOiLtMXhfzYt0Gt7Fmi0z9QBRt1k2ERKR5DXceDWbpxQReluJAJ4HfiPYTS20YoP
         38OaoBEOQEuF6L0NVDWDi9CZbO+2XSDh2YnkooS7OJiVPksrXx2ZX9Hk7e9wufQK8gWb
         AEDrX8bVletxNIkyHpmuGBUZnmTraSplgdysT8FqqSIbDDrQDIspA1lkvylsUAydpvsg
         jcYb5mpVyZYlwqawvbefPM+u0ubiU1XVTL9ohWD7tfd7j1osBBlyeGNktHMfOlGbFr9I
         Ig8DuoExybJBTw4/+pFqP5anDWMHwRRjQOBRM29NfGIw4Qbxm8KFZ0Uv0S9P1EAwrh2P
         3C5A==
X-Forwarded-Encrypted: i=1; AL+hErG0oh7sbdtGREfevWoKCkdfsJfYP19wt5tgExRK16cBcoFwgSYia4Mn1hzTZPJxj43gDyJo3vI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGByh/FBhO70H7isiUFQPVT0ApwzGQjV7ljv16+F7ic8L3AfpeV
	0mz0LOML1BMijsAx3GE+S8xkuLQXvvEsUQMZWXfcI6a0Qg32ZOKU1GTqOIGxXpuZtwwVdFlLL8L
	7sAOwWDZ6wdvbStVH5NklDL8B7t++B1eDc9KZC59qBQ==
X-Gm-Gg: AZFdTZfys31mIfwt6k/8Rq58jjgfD6x25gP3mb34kJCWOzSqMhg4+RxPhtAKiDNMmAI
	xh0LiBY79bSCcSelWjDxBPPzghsicr9x8Eg15oYDwV6bP+g2uhKvluQfZP7ZTtsn56lK5saU+/g
	pQyJGkTfnl2MKHjAMftYH3k+B/2iOewRdND87SpBvv0gZXLu95/zrIPp/v7Yi9TVHMe8mVJuJr7
	XL+U6GN3EIELL2ZNz0xgrR09Rw0QwxemT/JFCTSSOw2vFoyfhjtvRSzcJQ4NHzvK6TSFNrT1fwf
	E+68rppj/81F9i9cc+UHu66BSXrOl1Th9/tgrVO06xO0DVSDd9xmM7u/H8aBKiS6WYnd/emQBUz
	Nyl/Yj7JlXSZOnk+FpJC75pdOw7ti/G6+38tMcR7c0ZUu8dzRlok0pVXbKgmqXjOo/xzLE3Um3x
	vgo0k=
X-Received: by 2002:a05:620a:c43:b0:958:d361:defd with SMTP id
 af79cd13be357-958d361e5aamr2554553485a.80.1798477309335; Mon, 28 Dec 2026
 09:01:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 12:01:47 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:57:18 -0500
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:42:26 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:41:07 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:39:02 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:18:25 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:13:35 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:02:45 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 09:06:21 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 08:55:42 -0500
From: liu1298662399@gmail.com
X-Google-Nh-Sender: AW_J_Uq_ng7uMHkxgJqP_rkNfXpjoLeNsjeSHdKx6WtA-cTEkVg02CwVl22ERGFY2HdwBtKAOUnxDbrMyBseRuuaRZjjPnySCwi4B9rab6PT_hUhwRam0veOs_hbDnLWPUP5fgL0DUKyQh405heopaS8fD2MBSgbF-MTJeLx4s_BZDqq5mRNKwS2hTgHuTjaP9LRYhyvgxzGZjdl1pJ8KkXyMjU6YhxANCeQKJIyWStkgz94mLe51tdF5yRbI-S8W9ojRw
Date: Mon, 28 Dec 2026 12:01:47 -0500
X-Gm-Features: Aa3M54oJLE65C3-F0s9E0dgwbzE8EmZeFEgyYL5s5owkmztKDh0RdfVQ2glaQQs
Message-ID: <nh-34c4c517-9b38-4700-b8a7-8d6c1a65c5d9@google.com>
Subject: [PATCH 6.1.y] net: usb: ipheth: fix carrier_work UAF on disconnect
To: stable@vger.kernel.org
Cc: doruk@0sec.ai, andrew+netdev@lunn.ch, netdev@vger.kernel.org, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Doruk Tan Ozturk <doruk@0sec.ai>

[ Upstream commit fde39b8a521780391fb4e5bda2c0aa4928947f12 ]

ipheth_sndbulk_callback() re-arms the carrier-check work on any
non-zero URB status:

	else
		schedule_delayed_work(&dev->carrier_work, 0);

Nothing ties that to the interface being up, so the work can be armed
again after ipheth_close() has already drained it, and stay armed
until the netdev whose private area embeds it is freed.

On unplug with a TX URB in flight, ipheth_disconnect() drains the work
through unregister_netdev() -> ipheth_close() ->
cancel_delayed_work_sync() and only then calls ipheth_kill_urbs().
usb_kill_urb() completes the in-flight TX URB with -ENOENT, so
ipheth_sndbulk_callback() runs after the drain and re-arms
carrier_work.

The same completion also re-arms the work if the interface is only
brought down while a TX URB is in flight, and
ipheth_carrier_check_work() then keeps re-queueing itself once a
second. unregister_netdev() does not call ipheth_close() for an
already-down interface, so nothing drains it on the later unplug
either.

In both cases free_netdev() frees the netdev while carrier_work is
still pending, and ipheth_carrier_check_work() dereferences freed
memory.

Tie the work to the interface state instead of chasing the completion:
disable it in ipheth_close() and enable it in ipheth_open(), so a
schedule_delayed_work() from the URB completion is a no-op whenever
the interface is not up. disable_delayed_work_sync() also waits for a
running instance, so it fully replaces the cancel_delayed_work_sync()
it takes the place of. The work starts out disabled in ipheth_probe()
so the enable/disable counts balance from the first open.

Reproduced under KASAN on linux-next (next-20260731) with dummy_hcd and
raw-gadget standing in for the device, driving the second path above (the
interface is already down, so unregister_netdev() does not call
ipheth_close()): 15 of 15 unpatched boots report a slab-use-after-free in
__run_timers(), freed by ipheth_disconnect() and re-armed from
ipheth_sndbulk_callback() via queue_delayed_work_on(). The
same trigger on a kernel differing only by this patch reports 0 of 15,
and the carrier check still functions across open/close cycles.

The reproducer needs an attached USB device that stops draining bulk OUT,
plus a link down and unplug, driven as root. It is not a privilege
boundary crossing and no exploit primitive was developed.

Found by 0sec (https://0sec.ai).

Fixes: bb1b40c7cb86 ("usbnet: ipheth: prevent TX queue timeouts when
device not ready")
Cc: stable@vger.kernel.org
Signed-off-by: Doruk Tan Ozturk <doruk@0sec.ai>
Link: https://patch.msgid.link/20260802120602.42595-1-doruk@0sec.ai
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.6.y: serialize TX rearming with close on old workqueues ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
[ jiawen: Apply 6.6.y commit 4a3f0b22d947 to 6.1. Its lock and
  state flag replace disable_delayed_work_sync() on this branch. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: A 6.1.196 dummy_hcd/raw-gadget QEMU test reproduced
ODEBUG: free active before the fix; the warning disappeared afterwards.
The test did not observe a later use-after-free read.

 drivers/net/usb/ipheth.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/net/usb/ipheth.c b/drivers/net/usb/ipheth.c
index 17844c07305c..38bffe69aafe 100644
--- a/drivers/net/usb/ipheth.c
+++ b/drivers/net/usb/ipheth.c
@@ -96,6 +96,8 @@ struct ipheth_device {
 	u8 bulk_in;
 	u8 bulk_out;
 	struct delayed_work carrier_work;
+	spinlock_t carrier_lock; /* protects carrier_work_enabled */
+	bool carrier_work_enabled;
 	bool confirmed_pairing;
 };

@@ -216,6 +218,7 @@ static void ipheth_rcvbulk_callback(struct urb *urb)
 static void ipheth_sndbulk_callback(struct urb *urb)
 {
 	struct ipheth_device *dev;
+	unsigned long flags;
 	int status = urb->status;

 	dev = urb->context;
@@ -229,11 +232,14 @@ static void ipheth_sndbulk_callback(struct urb *urb)
 		dev_err(&dev->intf->dev, "%s: urb status: %d\n",
 		__func__, status);

-	if (status == 0)
+	if (status == 0) {
 		netif_wake_queue(dev->net);
-	else
-		// on URB error, trigger immediate poll
-		schedule_delayed_work(&dev->carrier_work, 0);
+	} else {
+		spin_lock_irqsave(&dev->carrier_lock, flags);
+		if (dev->carrier_work_enabled)
+			schedule_delayed_work(&dev->carrier_work, 0);
+		spin_unlock_irqrestore(&dev->carrier_lock, flags);
+	}
 }

 static int ipheth_carrier_set(struct ipheth_device *dev)
@@ -334,6 +340,7 @@ static int ipheth_open(struct net_device *net)
 {
 	struct ipheth_device *dev = netdev_priv(net);
 	struct usb_device *udev = dev->udev;
+	unsigned long flags;
 	int retval = 0;

 	usb_set_interface(udev, IPHETH_INTFNUM, IPHETH_ALT_INTFNUM);
@@ -346,6 +353,9 @@ static int ipheth_open(struct net_device *net)
 	if (retval)
 		return retval;

+	spin_lock_irqsave(&dev->carrier_lock, flags);
+	dev->carrier_work_enabled = true;
+	spin_unlock_irqrestore(&dev->carrier_lock, flags);
 	schedule_delayed_work(&dev->carrier_work, IPHETH_CARRIER_CHECK_TIMEOUT);
 	return retval;
 }
@@ -353,8 +363,12 @@ static int ipheth_open(struct net_device *net)
 static int ipheth_close(struct net_device *net)
 {
 	struct ipheth_device *dev = netdev_priv(net);
+	unsigned long flags;

 	netif_stop_queue(net);
+	spin_lock_irqsave(&dev->carrier_lock, flags);
+	dev->carrier_work_enabled = false;
+	spin_unlock_irqrestore(&dev->carrier_lock, flags);
 	cancel_delayed_work_sync(&dev->carrier_work);
 	return 0;
 }
@@ -482,6 +496,7 @@ static int ipheth_probe(struct usb_interface *intf,
 	if (retval)
 		goto err_get_macaddr;

+	spin_lock_init(&dev->carrier_lock);
 	INIT_DELAYED_WORK(&dev->carrier_work, ipheth_carrier_check_work);

 	retval = ipheth_alloc_urbs(dev);
