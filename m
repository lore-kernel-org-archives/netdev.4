Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585710;
	b=13M8lbS4sYsr1DTyS6VpKUzjiaKxFhaWRFozVETMKWmb+AIGE/+n3M6zlIcwZ1MD7X65
	 wByXg9kfdy7nmh+mrqxWXcv4bRLKYnV0rpRftL6xLBRCwQ5HHXO5bzVQSAhz3nOS8OMX8
	 03Z58G6MEVG54SVybveFAYRaFW5zJX6HTzHbuFET51XAAiCEy7GjEfOStX1I+FdY/+2+H
	 Y+mMV9OJvXgH3zz1w0u+OLXEiESzLfSSYhK42e1OTHCv09BuBsX/g5FyFk48zmKz4JjHy
	 AdgtkOQiU1Oncz9xuOFAxxZkEk2Qg2bRI/DBYh7okiRtitLfs1YL4UfQdwOLdtsoiFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=oVUiQ6hvRlKn9pNEHTqfMpQ9SSQuELSCh3CZD/T2HII=;
	b=VAqlvldW8i2zZQ99M1rkuXSDb5lE5G1cZMXPVFm7wFmpM1tqAZAfBrlxeZ1zjJ6FNK/o
	 RWNv5pa7iII8dy4F27pZaJLwN78EWHQmFbVMc7QFJbMhTaP9YZ27yw4hoqpNtxrNnl3ac
	 9U3oJ3dX4aIlaXe9RrdnlZl+RYmQGznvQ2ZBSfBJxV6eixxeWRBn3Ajoz77R7dZ6IcSr4
	 UzJrPMRaFL4xGBTaCXfrNf19nKluO9BRr7bWcZvNfmRoAJpDJ6fMyF8E9UO9N/bx7Tz+Q
	 GnLUwTodMRUcjNL5n9VrhGTtdBCU/Ber74MsTfBTo2SHLkRVXkdsD+78PLHDKPIOUoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YhuSAZ6m;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D446A606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D446A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YhuSAZ6m
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a18d15c4cso2673198eec.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797585709; x=1798190509; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oVUiQ6hvRlKn9pNEHTqfMpQ9SSQuELSCh3CZD/T2HII=;
        b=YhuSAZ6mhtPCTGOE2cyUyvS6/knZrolKXTR6IGch2Ipi764uib/cqP+hzq3X6vbaJE
         zZVLFLr4RykbhIL/8Pp2BdV6t7ehFByttGEG0cHTBEbkKVFowfV6il/NdyrF8R4fmUh9
         /0MzGQwf5o1fjn9Fl6DUZJjd5RPakOhSe9YUUfl1gmwGk12SG3H2nTG8+zkiG+KHNAHo
         k2PZCVwqSl6IaPwUBtnVuxWIbpyCnBaYcmhXt5vbsK7J+y+G0kTUURHtM7dQjp6IKHco
         CTUXWlI7Ur54IJwCVHIqdyNg21a/TXHWnVnUai5n1wRWKYyNWVxZyc+dDiM41muDssAr
         cVhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585709; x=1798190509;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oVUiQ6hvRlKn9pNEHTqfMpQ9SSQuELSCh3CZD/T2HII=;
        b=GBY1bJR37wLbM6Ckoeb9TqeczAwtsBNeHWrHzLwtOvWd3AB/+ZBFSRQ4FnHYwcWbGk
         RG6FWsllq0s79INbzBbi+D/KHOPkpwr48y+wMuWmbOp8YrGhe+ED7I/PXOrtcT716IWh
         CRUL+lLCNsM+UXFMPiqYSjllDvEPP0UoILGrqPiTHVJMFoo0kmPxX5TImoxD0DWvmH6k
         fNUcHAj9Q7vePJptAq2OvPf+2BSxb5s19DaCaqZ9SPBOP/ncVR2qCdz0yRj9KsWDdrK/
         8r6lwdDHjXfRBKbk1z1cuhB91/abDdSIW7xP+pfguLh5rkaF90QhgZ7kycpqyDrcpSW2
         SBOQ==
X-Gm-Message-State: AB4q+uFXwBzFKdQvE8NjM/Nkp5s29M8tJnyY7H4gcKpHhg9CvNpdwrXY
	P4nTJhXrog9lq8yl1rYqodVYISWXVm9EiLqVOhsvS+grjb6YO1U4dcSOUe62GIuu7H0=
X-Gm-Gg: AZFdTZcTX1/Yi6ylk7ivtjrxuf/vLAExxeqfx5jrAShT2Z1AZzXu0DtZC/ik4lZl8Kn
	YG5nyZS9IiuHKACXuX99sOkewnT32+7xlu6TCjJvBWTagv4J600U0lDatzt0UkO32fADWZFKjJw
	VAul2L477aiMQvfccmJgPrt/ad1YDDY+02+MC+Fck7eW9Y4I3TnAfCbqRT/mnWA7TOHjtJH6U4Z
	FstRSUEOT/8zHZq9R2BOOxVLL72FCNPk/3S66AvKvQo2H3br9CjEtGrjQjWdboNXKNUUm6kaqw2
	BbqiUvFV0c3dGqtP6CjoCk04fMGhqeUAypWTdWPi3uFB3dcMQ+sijfpTBZUQTSQlH0COkffHuNI
	Lt4zQHsQU27I3j6Ayk31BFpUGqwRpXQFlG2eq48eDBbr1/inxGvu5c+1AGaeWOdXj11oeY0yXUT
	7zZ7aS7mGLuVqPUaMA2IX0x8LKXBoSf1j0DrUWBaNGUpsOamubl+oMYCIZZaYMEbH7pDxUvs6qK
	m8t37OLzcPBCmrFLrDtcpNBcakBXs6zBiqYeCeQTzIBxa50c78X/jqPOoUSNg9OuficEJ9OQJhx
	4uEpEZk+auIDmqodQJf771lCV61p83FRc5YsSfdceEpWfNJ5td0Y+5PkQRzYZdZoyB/WJubutYs
	YRf7w1gGu5uG/tLJvcsZU61AlzeAKFnc8/4v021MVVHNn6LPPEA9VZY7Ga8btX7RDFvBC6SKrES
	EeeXADy96DXjcBow8UOEELbl6PYSoqLjXZQeEO9igruToYpwV13+lz0b/dxZFVTQ+pHxr2maIBv
	gRQOIhtYORsAVmlKcR8c8hB0Ln3BqCX29VEghNMLG0xC4Lf
X-Received: by 2002:a05:7300:80c7:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-38a84dd8ce3mr1912375eec.32.1797585708677;
        Fri, 18 Dec 2026 01:21:48 -0800 (PST)
Received: from runnervmee2he.bq5y5o1wsmce3f1q0ufmkssz3d.dx.internal.cloudapp.net ([52.225.35.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm29838912eec.27.2026.12.18.01.21.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:21:48 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH net] net/ncsi: fix use-after-free in generic netlink query path
Date: Fri, 18 Dec 2026 09:21:47 +0000
Message-ID: <20261218092124.1001-1-ylh440104@gmail.com>
To: netdev@vger.kernel.org
Cc: Samuel Mendoza-Jonas <sam@mendozajonas.com>,
 Paul Fertser <fercerpav@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The NCSI generic netlink handlers obtain a struct ncsi_dev_priv pointer
from ndp_from_ifindex(), which drops the net_device reference and returns
the pointer without taking a reference of its own:

	dev = dev_get_by_index(net, ifindex);
	...
	nd = ncsi_find_dev(dev);
	ndp = nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
	dev_put(dev);
	return ndp;

The handlers then use ndp (and the packages/channels behind it) while a
concurrent ncsi_unregister_dev() can remove the object from ncsi_dev_list
and free it with kfree(), which leads to a use-after-free read.

NCSI_CMD_PKG_INFO has .flags = 0, so the query can be issued by any local
user. The teardown comes from a driver removal path (for example
ftgmac100 remove or probe rollback). With KASAN enabled and a test driver
that unregisters the NCSI device concurrently, the following is observed:

  BUG: KASAN: use-after-free in ncsi_write_package_info+0xc62/0xdf0
  Read of size 4 at addr ffff8881037d80a8 by task ncsi_unpriv_pro/457
  CPU: 1 UID: 65534 PID: 457 Comm: ncsi_unpriv_pro ...
  Kernel panic - not syncing: Fatal exception

Fix this by giving struct ncsi_dev_priv a reference count and freeing it
with kfree_rcu() once the last user is gone:

 - ndp_from_ifindex() takes a reference while holding rcu_read_lock() and
   uses kref_get_unless_zero(), bailing out if unregistration already
   removed the object;
 - all netlink handlers release the reference on every exit path;
 - ncsi_unregister_dev() sets NCSI_DEV_UNREGISTERED before list_del_rcu()
   so a handler that still holds a reference cannot re-arm the work or
   the reset path after unregistration has started;
 - the release path cancels pending request timers, disables the work,
   removes the packages and finally kfree_rcu()s the object.

Fixes: 955dc68cb9b2 ("net/ncsi: Add generic netlink family")
Signed-off-by: Yang Luohan <ylh440104@gmail.com>
---
Tested with KASAN=y on commit 09a36f381 (v7.4-rc6 based mainline) in
QEMU/KVM:
 - unpatched: KASAN use-after-free in ncsi_write_package_info from a
   UID 65534 query thread concurrent with device unregistration, then
   panic;
 - patched: the same script completes with no KASAN report.

 net/ncsi/internal.h     |  7 +++++++
 net/ncsi/ncsi-manage.c  | 37 +++++++++++++++++++++++-------
 net/ncsi/ncsi-netlink.c | 29 +++++++++++++++++++-----
 3 files changed, 73 insertions(+), 15 deletions(-)

--- a/net/ncsi/internal.h
+++ b/net/ncsi/internal.h
@@ -6,6 +6,9 @@
 #ifndef __NCSI_INTERNAL_H__
 #define __NCSI_INTERNAL_H__
 
+#include <linux/kref.h>
+#include <linux/rcupdate.h>
+
 enum {
 	NCSI_CAP_BASE		= 0,
 	NCSI_CAP_GENERIC	= 0,
@@ -202,6 +205,7 @@
 };
 
 struct ncsi_dev_priv;
+void ncsi_dev_priv_put(struct ncsi_dev_priv *ndp);
 struct ncsi_package;
 
 #define NCSI_PACKAGE_SHIFT	5
@@ -317,11 +321,14 @@
 
 struct ncsi_dev_priv {
 	struct ncsi_dev     ndev;            /* Associated NCSI device     */
+	struct kref         ref;             /* Reference count            */
+	struct rcu_head     rcu;             /* Deferred free              */
 	unsigned int        flags;           /* NCSI device flags          */
 #define NCSI_DEV_PROBED		1            /* Finalized NCSI topology    */
 #define NCSI_DEV_HWA		2            /* Enabled HW arbitration     */
 #define NCSI_DEV_RESHUFFLE	4
 #define NCSI_DEV_RESET		8            /* Reset state of NC          */
+#define NCSI_DEV_UNREGISTERED	16           /* Device is being unregistered */
 	unsigned int        gma_flag;        /* OEM GMA flag               */
 	struct sockaddr_storage pending_mac; /* MAC address received from GMA */
 	spinlock_t          lock;            /* Protect the NCSI device    */
--- a/net/ncsi/ncsi-manage.c
+++ b/net/ncsi/ncsi-manage.c
@@ -1537,6 +1537,9 @@
 			struct ncsi_dev_priv, work);
 	struct ncsi_dev *nd = &ndp->ndev;
 
+	if (READ_ONCE(ndp->flags) & NCSI_DEV_UNREGISTERED)
+		return;
+
 	switch (nd->state & ncsi_dev_state_major) {
 	case ncsi_dev_state_probe:
 		ncsi_probe_channel(ndp);
@@ -1772,6 +1775,7 @@
 		return NULL;
 
 	nd = &ndp->ndev;
+	kref_init(&ndp->ref);
 	nd->state = ncsi_dev_state_registered;
 	nd->dev = dev;
 	nd->handler = handler;
@@ -1875,6 +1879,10 @@
 
 	spin_lock_irqsave(&ndp->lock, flags);
 
+	if (ndp->flags & NCSI_DEV_UNREGISTERED) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		return -ENODEV;
+	}
 	if (!(ndp->flags & NCSI_DEV_RESET)) {
 		/* Haven't been called yet, check states */
 		switch (nd->state & ncsi_dev_state_major) {
@@ -1952,23 +1960,44 @@
 	return 0;
 }
 
-void ncsi_unregister_dev(struct ncsi_dev *nd)
+static void ncsi_dev_priv_release(struct kref *ref)
 {
-	struct ncsi_dev_priv *ndp = TO_NCSI_DEV_PRIV(nd);
+	struct ncsi_dev_priv *ndp = container_of(ref, struct ncsi_dev_priv, ref);
 	struct ncsi_package *np, *tmp;
-	unsigned long flags;
-
-	dev_remove_pack(&ndp->ptype);
+	struct ncsi_request *nr;
+	int i;
 
+	for (i = 0; i < ARRAY_SIZE(ndp->requests); i++) {
+		nr = &ndp->requests[i];
+		if (nr->enabled) {
+			nr->enabled = false;
+			timer_delete_sync(&nr->timer);
+		}
+	}
+	disable_work_sync(&ndp->work);
 	list_for_each_entry_safe(np, tmp, &ndp->packages, node)
 		ncsi_remove_package(np);
+	kfree_rcu(ndp, rcu);
+}
 
+void ncsi_dev_priv_put(struct ncsi_dev_priv *ndp)
+{
+	kref_put(&ndp->ref, ncsi_dev_priv_release);
+}
+
+void ncsi_unregister_dev(struct ncsi_dev *nd)
+{
+	struct ncsi_dev_priv *ndp = TO_NCSI_DEV_PRIV(nd);
+	unsigned long flags;
+
+	dev_remove_pack(&ndp->ptype);
+	spin_lock_irqsave(&ndp->lock, flags);
+	ndp->flags |= NCSI_DEV_UNREGISTERED;
+	spin_unlock_irqrestore(&ndp->lock, flags);
 	spin_lock_irqsave(&ncsi_dev_lock, flags);
 	list_del_rcu(&ndp->node);
 	spin_unlock_irqrestore(&ncsi_dev_lock, flags);
-
 	disable_work_sync(&ndp->work);
-
-	kfree(ndp);
+	ncsi_dev_priv_put(ndp);
 }
 EXPORT_SYMBOL_GPL(ncsi_unregister_dev);
--- a/net/ncsi/ncsi-netlink.c
+++ b/net/ncsi/ncsi-netlink.c
@@ -47,8 +47,12 @@
 		return NULL;
 	}
 
+	rcu_read_lock();
 	nd = ncsi_find_dev(dev);
 	ndp = nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
+	if (ndp && !kref_get_unless_zero(&ndp->ref))
+		ndp = NULL;
+	rcu_read_unlock();
 
 	dev_put(dev);
 	return ndp;
@@ -175,13 +179,15 @@
 		return -ENODEV;
 
 	skb = genlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
-	if (!skb)
+	if (!skb) {
+		ncsi_dev_priv_put(ndp);
 		return -ENOMEM;
-
+	}
 	hdr = genlmsg_put(skb, info->snd_portid, info->snd_seq,
 			  &ncsi_genl_family, 0, NCSI_CMD_PKG_INFO);
 	if (!hdr) {
 		kfree_skb(skb);
+		ncsi_dev_priv_put(ndp);
 		return -EMSGSIZE;
 	}
 
@@ -190,6 +196,7 @@
 	attr = nla_nest_start_noflag(skb, NCSI_ATTR_PACKAGE_LIST);
 	if (!attr) {
 		kfree_skb(skb);
+		ncsi_dev_priv_put(ndp);
 		return -EMSGSIZE;
 	}
 	rc = ncsi_write_package_info(skb, ndp, package_id);
@@ -202,10 +209,13 @@
 	nla_nest_end(skb, attr);
 
 	genlmsg_end(skb, hdr);
-	return genlmsg_reply(skb, info);
+	rc = genlmsg_reply(skb, info);
+	ncsi_dev_priv_put(ndp);
+	return rc;
 
 err:
 	kfree_skb(skb);
+	ncsi_dev_priv_put(ndp);
 	return rc;
 }
 
@@ -240,9 +250,10 @@
 		if (np->id == package_id)
 			package = np;
 
-	if (!package)
+	if (!package) {
+		ncsi_dev_priv_put(ndp);
 		return 0; /* done */
-
+	}
 	hdr = genlmsg_put(skb, NETLINK_CB(cb->skb).portid, cb->nlh->nlmsg_seq,
 			  &ncsi_genl_family, NLM_F_MULTI,  NCSI_CMD_PKG_INFO);
 	if (!hdr) {
@@ -266,9 +277,11 @@
 
 	cb->args[0] = package_id + 1;
 
+	ncsi_dev_priv_put(ndp);
 	return skb->len;
 err:
 	genlmsg_cancel(skb, hdr);
+	ncsi_dev_priv_put(ndp);
 	return rc;
 }
 
@@ -302,6 +315,7 @@
 			package = np;
 	if (!package) {
 		/* The user has set a package that does not exist */
+		ncsi_dev_priv_put(ndp);
 		return -ERANGE;
 	}
 
@@ -317,6 +331,7 @@
 			netdev_info(ndp->ndev.dev,
 				    "NCSI: Channel %u does not exist!\n",
 				    channel_id);
+			ncsi_dev_priv_put(ndp);
 			return -ERANGE;
 		}
 	}
@@ -350,6 +365,7 @@
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
 
+	ncsi_dev_priv_put(ndp);
 	return 0;
 }
 
@@ -389,6 +405,7 @@
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
 
+	ncsi_dev_priv_put(ndp);
 	return 0;
 }
 
@@ -479,6 +496,7 @@
 				      info->nlhdr,
 				      ret);
 	}
+	ncsi_dev_priv_put(ndp);
 out:
 	return ret;
 }
@@ -639,6 +657,7 @@
 			ncsi_reset_dev(&ndp->ndev);
 	}
 
+	ncsi_dev_priv_put(ndp);
 	return rc;
 }
 
@@ -675,9 +694,10 @@
 			package = np;
 			break;
 		}
-	if (!package)
+	if (!package) {
+		ncsi_dev_priv_put(ndp);
 		return -ERANGE;
-
+	}
 	spin_lock_irqsave(&package->lock, flags);
 
 	channel = NULL;
@@ -690,6 +710,7 @@
 			}
 		if (!channel) {
 			spin_unlock_irqrestore(&package->lock, flags);
+			ncsi_dev_priv_put(ndp);
 			return -ERANGE;
 		}
 		netdev_dbg(ndp->ndev.dev,
@@ -721,6 +742,7 @@
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
 
+	ncsi_dev_priv_put(ndp);
 	return 0;
 }
 
