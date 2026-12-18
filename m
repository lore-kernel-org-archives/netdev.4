Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559072;
	b=TWXQ5sRn3AacpbfbSSEIwz47/0JYTcCdSvvAhiCpkmlY4vd1XNh9ZeisAaoLluWQ9HJ4
	 1/cGqL8NjDNYQAQ2O/OsV4wpEuXgL7WZn6HlaOzbluPcPLc1yIyZ2NlIn9h3A6chNbnMT
	 tu2Sjad0LT/uKxQkB9d0ULeHdAmUpSxc9YVsslWS/qq10FNcmj6goECDhlD1DSE3h4d6s
	 P9Xtq+8Bg0ejvnYsLw0qsJC5aSGUNDH46X8AXTzp7M8FTm1+EBvm+7/8Bi3j0OuvxaqhT
	 faCOF9bZLghqMKn58RWY11hEIe8LaJkXpgftKIo/cFRQVLEjIYQGoUwNXCIj/3k5UNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LKpabB4qvE1q9CSfU+GDLqHT2yw0Bw95OYW7IV9gBus=;
	b=lQEwIJ2jB0KM97/Xl4KxdILv2AIt+QnLPhUDnBFqBJYqu5CcrC2udv1ixrVSmCJLr6K5
	 SzKkoAJmRqVJVGH98wMu6ODlvl7P4P89p0KobAzy4nL/5l/1DOUbGZgQMHxO/Y0YwKa59
	 6EgXxgJU355RwaQQlCKec8lP0+95gKb1+huLIHFJ0NaYcG34KeXCHa5E8Yw25y8fv5xNW
	 /WGHO4LFHnx9MvB4hQiievbL7z9JHuj4+0vh9+UKPWylHi3l/Ew5o3WQF2sNThcoSzQSP
	 lvA3D/hT8OZm4AHYiwGza+fFkfaHFdUu8JQ8++e0WKAvXqWOq9MGLIF3O+ZuwNOw/gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEHkVUIm;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B500606A33E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B500606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEHkVUIm
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0634667aaso767605ad.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797559068; x=1798163868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LKpabB4qvE1q9CSfU+GDLqHT2yw0Bw95OYW7IV9gBus=;
        b=hEHkVUIm7v1qwJ3s7bUwKfXPCs6hchyBxL0F/gvUaiU+2e4vICA5oOhC8lay0SCDTc
         kVR0zz2ri1tLAxkL035ImmkKp81l203H/v5MUPGOKCl4zZ1N6QIhhV4XpEk7XdpQmYI4
         We+zbd3X+dcMsOrnR8JV1XVl0CL0xX38K8yZ+9pfbC3M21uZXht/KmrIeDb095csmEDA
         QrLfwrPtqODQHBQnTqqnZ5V907dWu1zeZe4th+7gYYMgZv6ZOKXLcEu3dvpW4f4JTp76
         RFy2Rg19MSA8yOcT0mj5Ol2SKlfchx+DQCznBoJu4KSvIrpsleJd4JleZ4iO8YWef3Fq
         B9hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559068; x=1798163868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LKpabB4qvE1q9CSfU+GDLqHT2yw0Bw95OYW7IV9gBus=;
        b=fVdpo8gBcs809JeRJSu4XKXcbMNVg8gCTyKl9dbFgFjTQ70KweODdFeHFXt6pPphk+
         1HzAKT14/hajjQG45WEuSYGEmgsl6o57SW8zJnwAP6K7/jXR4UlgHLjm02mUGk7RILsH
         qhJv532EL9cMd54hvhv7woUDNrrucuGaDks59OGf81eF9Z2cnkRYOfBQdhOof05O35rG
         czML1CCw61Hy/SvFgDwUH9IZlTrYUJ+W+rcEjj/VF+NB7ooPOOLqOEVM42/yUzbXXZkO
         mWux7ZUjRHfqEYo3idBmvG1BGusdvYAi92NrxdMPRzYzqkm4BT+KcTrOaT/Gz1WsWcrJ
         hR8Q==
X-Gm-Message-State: AB4q+uFJXA2yiqpQAhg0+cz0dCigwjNBWI0TD9YIjZhhJMpfX8ja85hS
	sytdj3Fiv3nAlW42a7Lg93QRQ2W7Tljji4febU3Pzq1BC9j2K/Aq3q5F
X-Gm-Gg: AZFdTZdgNn4R+nNIaY+EgO5k9BB5Bs7gDIZ2VVs3+potrtLlEnlKsotR082VM8IoaOO
	wsT5TqaV4MsWHaJB6BrSBnw0vsdaIUVFWrJ5zYfdjwpEvKNwQaHOwoVoP1hMuESGmGOFPLMtg0q
	emNG1ribbBoQIx8hkQ5cx0ItkF/KZYKzRQWwTsDFvVhDMXGVtcajvDZ4nDRfhSw7DuNvfYZd9Uy
	u8YI3dIHL7DZD04bzD45GGkUnwnHGkwHY9MIM3VEpqA0McXwTTlZvJGsOq2HKAUexSgW+/aywPX
	7V3erzTmRNZ3IJEXzdvL62/NoWvFfnM7yBKPsmmZzwdlxN5bSApxkYZXsCr4M9yhQcOOgf1vBLX
	uOus4qRvTvO36eF73dq8eqHDC+gDSGDo/LtXn+In44rR6l+cE3XeMqYzpYJp5EsvWsQrpbQ+DWM
	oYn8o64sJkp0BZWj4O00UdY2zYUzQQZxXYM5RXIX3mnURDrhcVQamIUSJi7/GQJC3RwCbHjWsyP
	ehqIe4G6IH91VyxMU/8f8X7YcgYU1R7S8imjKvUFF6qTp9x69Qcrg7g9y9CH3YJUfvp4uwDVzrz
	MOc2LQVEVYSAnG0MMIh5HTP3AbzTWhXzjKSFA5Z0TiohE6g8khf1HkkfQlREtFrjCS0sDOOoAW7
	BGKMhy4VNKmdMQYsghcfWzm5aezpAD6I4cJOkRDKXTNLFha8JXBNbuz9XHDJTszvWeFMn
X-Received: by 2002:a17:902:fc8f:b0:2f0:a586:81da with SMTP id d9443c01a7336-2f53b163790mr37800275ad.0.1797559068162;
        Thu, 17 Dec 2026 17:57:48 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ba4d97sm84465715ad.52.2026.12.17.17.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:57:47 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: usb: usbnet: preserve EVENT_UNPLUG and close disconnect teardown races
Date: Fri, 18 Dec 2026 09:57:42 +0800
Message-Id: <20261218015742.2804569-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Commit 04e906839a05 ("usbnet: fix cyclical race on disconnect with work
queue") introduced EVENT_UNPLUG (usbnet_going_away()) and a two-pass
work/timer cancellation sequence in usbnet_stop(), but several disconnect
gaps remain:

usbnet_stop() still does dev->flags = 0 right before cancelling work and
timers, which clears EVENT_UNPLUG set by usbnet_disconnect() and lets
concurrent callbacks re-queue kevent or bh_work. In addition,
usbnet_start_xmit() does not check usbnet_going_away() under
dev->txq.lock, intr_complete() still runs ->status() and resubmits
dev->interrupt after EVENT_UNPLUG is set, and rx_submit(), rx_complete(),
and tx_complete() can schedule bh_work or arm dev->delay while the
interface is closing or unplugging.

Teardown also misses pending URBs and work for FLAG_AVOID_UNLINK_URBS
drivers (which skip usbnet_terminate_urbs() in usbnet_stop(), or may
already be down when unplugged), and usbnet_disconnect() kills
dev->interrupt only after ->unbind(), leaving ->status() callbacks
able to race with subdriver work cancellation and private data teardown
whenever the status endpoint is not already flushed before disconnect
(such as two-interface CDC drivers unbinding the data interface first or
drivers using soft_unbind).

Preserve EVENT_UNPLUG atomically via set_mask_bits() in usbnet_stop(),
reject new opens and drop TX submissions under dev->txq.lock once
going away, bail out of intr_complete() before ->status() and before
resubmitting when going away, and gate error retries/throttling on
EVENT_DEV_OPEN and !usbnet_going_away(). On disconnect, terminate URBs in
usbnet_stop() when unplugging (or under rtnl_lock() before
unregister_netdevice() if already down), and kill dev->interrupt and
drain delay, bh_work, and kevent before invoking ->unbind().

Found by code inspection with AI assistance and verified in QEMU.

Fixes: 04e906839a05 ("usbnet: fix cyclical race on disconnect with work queue")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Tested in QEMU over dummy_hcd with KASAN, lockdep, DEBUG_OBJECTS, and a
full-disconnect-tail usb_submit_urb() kprobe across multi-threaded TX +
unplug, TX error injection, reopen cycles, FLAG_AVOID_UNLINK_URBS
down-state unplug, and a synthetic status/work/ep0-shutdown unbind test
using USB_CDC_NOTIFY_RESPONSE_AVAILABLE under both soft_unbind=0 and
soft_unbind=1 (upstream sierra_net does not set soft_unbind=1; no
physical USB Ethernet or Sierra hardware tested).

 drivers/net/usb/usbnet.c | 48 ++++++++++++++++++++++++++++++++++------
 1 file changed, 41 insertions(+), 7 deletions(-)

diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
index 5f39e54cca87a..6036e7973fd8c 100644
--- a/drivers/net/usb/usbnet.c
+++ b/drivers/net/usb/usbnet.c
@@ -20,7 +20,9 @@
 #include <linux/module.h>
 #include <linux/hex.h>
 #include <linux/init.h>
+#include <linux/bitops.h>
 #include <linux/netdevice.h>
+#include <linux/rtnetlink.h>
 #include <linux/etherdevice.h>
 #include <linux/ctype.h>
 #include <linux/ethtool.h>
@@ -193,6 +195,9 @@ static void intr_complete(struct urb *urb)
 	struct usbnet	*dev = urb->context;
 	int		status = urb->status;
 
+	if (usbnet_going_away(dev))
+		return;
+
 	switch (status) {
 	/* success */
 	case 0:
@@ -214,6 +219,9 @@ static void intr_complete(struct urb *urb)
 		break;
 	}
 
+	if (usbnet_going_away(dev))
+		return;
+
 	status = usb_submit_urb(urb, GFP_ATOMIC);
 	if (status != 0)
 		netif_err(dev, timer, dev->net,
@@ -553,7 +561,9 @@ static int rx_submit(struct usbnet *dev, struct urb *urb, gfp_t flags)
 		default:
 			netif_dbg(dev, rx_err, dev->net,
 				  "rx submit, %d\n", retval);
-			queue_work(system_bh_wq, &dev->bh_work);
+			if (test_bit(EVENT_DEV_OPEN, &dev->flags) &&
+			    !usbnet_going_away(dev))
+				queue_work(system_bh_wq, &dev->bh_work);
 			break;
 		case 0:
 			__usbnet_queue_skb(&dev->rxq, skb, rx_start);
@@ -643,7 +653,9 @@ static void rx_complete(struct urb *urb)
 	case -ETIME:
 	case -EILSEQ:
 		dev->net->stats.rx_errors++;
-		if (!timer_pending(&dev->delay)) {
+		if (test_bit(EVENT_DEV_OPEN, &dev->flags) &&
+		    !usbnet_going_away(dev) &&
+		    !timer_pending(&dev->delay)) {
 			mod_timer(&dev->delay, jiffies + THROTTLE_JIFFIES);
 			netif_dbg(dev, link, dev->net,
 				  "rx throttle %d\n", urb_status);
@@ -862,7 +874,7 @@ int usbnet_stop(struct net_device *net)
 				   info->description);
 	}
 
-	if (!(info->flags & FLAG_AVOID_UNLINK_URBS))
+	if (!(info->flags & FLAG_AVOID_UNLINK_URBS) || usbnet_going_away(dev))
 		usbnet_terminate_urbs(dev);
 
 	usbnet_status_stop(dev);
@@ -872,7 +884,7 @@ int usbnet_stop(struct net_device *net)
 	mpn = !test_and_clear_bit(EVENT_NO_RUNTIME_PM, &dev->flags);
 
 	/* deferred work (timer, softirq, task) must also stop */
-	dev->flags = 0;
+	set_mask_bits(&dev->flags, ~BIT(EVENT_UNPLUG), 0);
 	timer_delete_sync(&dev->delay);
 	cancel_work_sync(&dev->bh_work);
 	cancel_work_sync(&dev->kevent);
@@ -911,6 +923,9 @@ int usbnet_open(struct net_device *net)
 	int			retval;
 	const struct driver_info *info = dev->driver_info;
 
+	if (usbnet_going_away(dev))
+		return -ENODEV;
+
 	if ((retval = usb_autopm_get_interface(dev->intf)) < 0) {
 		netif_info(dev, ifup, dev->net,
 			   "resumption fail (%d) usbnet usb-%s-%s, %s\n",
@@ -1343,7 +1358,9 @@ static void tx_complete(struct urb *urb)
 		case -ETIME:
 		case -EILSEQ:
 			usb_mark_last_busy(dev->udev);
-			if (!timer_pending(&dev->delay)) {
+			if (test_bit(EVENT_DEV_OPEN, &dev->flags) &&
+			    !usbnet_going_away(dev) &&
+			    !timer_pending(&dev->delay)) {
 				mod_timer(&dev->delay,
 					  jiffies + THROTTLE_JIFFIES);
 				netif_dbg(dev, link, dev->net,
@@ -1493,6 +1510,10 @@ netdev_tx_t usbnet_start_xmit(struct sk_buff *skb, struct net_device *net)
 	}
 
 	spin_lock_irqsave(&dev->txq.lock, flags);
+	if (usbnet_going_away(dev)) {
+		spin_unlock_irqrestore(&dev->txq.lock, flags);
+		goto drop;
+	}
 	retval = usb_autopm_get_interface_async(dev->intf);
 	if (retval < 0) {
 		spin_unlock_irqrestore(&dev->txq.lock, flags);
@@ -1696,8 +1717,18 @@ void usbnet_disconnect(struct usb_interface *intf)
 		   dev->driver_info->description);
 
 	net = dev->net;
-	unregister_netdev(net);
 
+	rtnl_lock();
+	netif_device_detach(net);
+	if (!netif_running(net))
+		usbnet_terminate_urbs(dev);
+	unregister_netdevice(net);
+	rtnl_unlock();
+
+	usb_kill_urb(dev->interrupt);
+
+	timer_delete_sync(&dev->delay);
+	cancel_work_sync(&dev->bh_work);
 	cancel_work_sync(&dev->kevent);
 
 	while ((urb = usb_get_from_anchor(&dev->deferred))) {
@@ -1706,10 +1737,13 @@ void usbnet_disconnect(struct usb_interface *intf)
 		usb_free_urb(urb);
 	}
 
+	usbnet_purge_paused_rxq(dev);
+
 	if (dev->driver_info->unbind)
 		dev->driver_info->unbind(dev, intf);
 
-	usb_kill_urb(dev->interrupt);
+	cancel_work_sync(&dev->kevent);
+
 	usb_free_urb(dev->interrupt);
 	kfree(dev->padding_pkt);
 
-- 
2.34.1

