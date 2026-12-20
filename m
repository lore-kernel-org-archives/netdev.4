Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732209;
	b=ySapb7gaFtJa0p2m17cS20cq/mtIvoYRgxr1ILNYMFdcDHc+9VfK0+3q7pTVNT1CpsED
	 Z8q30/APtYPVeJrE0ZqBbl1m5XltbDiepNqu52npJ3ezXSDbr6AHgeflq4+unQxJSrwi9
	 x4/36csqD2gJXAoAk64mrlCVY2hVuWX7QvFRzw7psvhKCRAMsAU5ds0fMe9nNN90O/9ri
	 79hGkBPRjs+Lkbxy+h3TmtkZ4Q/wPyvopWU23e4ElnVn+kTg84Gh96FwD7RqAIFf3ZRpo
	 iaQxZ1VZrPBd7AI7nKwZnubHb+rp7+3UeyccHlIq4yuqhX+cGIM4EWIBovkCiDscy5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=h1nKJNO9oAtfAUgakM9KYTloniGWAsnEqwCMRmo+AhE=;
	b=UAd/tkN4MzxGBV2qHJjRY15Wcd/h/tHZy1DB8ziey89PgT+eKJg6J+5KQ75JO4lPFX3V
	 jT5MxG4APlD7e08ehNh7kbWbLCWgbjvjrfjJ5+LHJEpz2EysAddWo2n230R9nBubnccxO
	 DVBQ5z3a3OfEmA+KzX2UwuUz/fp2hZDFV+DX6Jzj7LRBALxhWEd8wlCV+HSg9wbH/oAeN
	 Yo9BE5K0YW9u+Q8fwZKpNdFaDREe1hZNmCgfcDFZwPJTcLvv07rBscfeRJG+AnXXMDCNl
	 QBUydABAj0kHBRLl4IUJgyRWDI0+5T2KvNkNV4iWesfhsJDKESZmryncPVNnrOzn39w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAUoXeow;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946F7606A338
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 946F7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAUoXeow
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-5848dfa44b7so887980b6e.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797732207; x=1798337007; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=h1nKJNO9oAtfAUgakM9KYTloniGWAsnEqwCMRmo+AhE=;
        b=gAUoXeowXOlXCXloUCj40uem/Flo4lhfQtiM6yQutwvQfCq5jHf42XAS3TLwVtJp6X
         z8obcwzBZrwLdnR17QBRS7T/bhiXTWxZEOaKdfv1CzZf45yjHY9addekF76DjxwY7ZKg
         XZxP60naxpHH+E9xRSkXT6lTDD0wQvMfO2FBKwNI5xLy59EffmA/Me/g8QSr0HuqEVxk
         8gOFjGy7uDFJG7m1FP8Q4/Yr6VKGb4KSAfwzoV96eYs0wVxMJrQeAJRSoqKp6cbh3tOm
         IUK6VMIt3KSFtIl0nzQWFFFE9eEy2TOPIYrMKNPBGTVGPkzGS3yrxCX0rcYrGZ4YvNYJ
         35Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797732207; x=1798337007;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h1nKJNO9oAtfAUgakM9KYTloniGWAsnEqwCMRmo+AhE=;
        b=v5lSl1PTnM7Tl4s8W5DRXHT5jA+U2+0Jr6QkACXO1H+AJdkIRGgfF0dIlDXGnflv5s
         eW4GPl79nhTeJ9eS3wb5gcwyAQ/P5+nAMZ6DKrRD3bOmi/RfwTNbB9oC9ovG3J4HyUY5
         n938pxhexvTSNf0x261bRgI0ETSwYMOAgODm3RVDvG7hYfxAK+nlIkDdNPtooNessFYj
         J/xRmp2lv5WPh7nisnice8JSc+v5w6cvQF4GblGlAPiOZePw0UN4txyrWSvix1yFvXH+
         iv8L2U4ZY6LDrUUVi02Pln0jBja6uoxOCxXFlTYkH30EhBa9FpuRQKVepEddRUpHcped
         08Eg==
X-Gm-Message-State: AB4q+uHIL8raeuMMn2QziyK1M2CC89X58xQCXQZOwMGnPF+Th0QlvVBr
	Nkn9ltxxbRqdfsbjootGX0+VHykRv3TMhqtmumMbS7/c7heSt0Gh8m7U0K48J5QfSGuYig==
X-Gm-Gg: AZFdTZdLRxstsh+KVlOn9+//6+w3i0JMw30TCxRNFJzieQrIj/EyKBiamO5MRfY13jP
	iulpo0V0PQaePCLLlMhvVa0e4mXTpjWyGmzkLG12RiKdiobKl5MhxVQzfIV2IifiLW7jZktzOkQ
	GFU/dVqcCR2XFdtHj3wlQy3Vy8eZo1rvPERFgxVaxjaWGDWKst1WXkAljSyCM5XoY+AgWgHZ8Ib
	1mqtz5meW9W8M4QWHiLky+G71ilHQWYYV6czlwoFn6kpag/YUMQF3f7npcNvUr9at3Oa0LaY1E2
	RcgKrBkahgyk/mFfPntef2oSTbWmwE2ldHZJU1SKtTwt+KhuR5xt7pVZAg2QiVHm5QOXXU8c3A7
	qKLXfG+LFfsoxDBv2EaHFper3xebbBbUQQ8qZ8UUn0ybVn4mHwWgDsluQouvDcSYxnGtdtGB19A
	ytSyhgxIPUkY44GV4FbePAe0dnVVG5IsJPxPuB2dxVuQykYxVX+cT5A8AW3IU2jfvhsnbmGAayz
	wtYYzAzXvBHxlxJIWLQbv5ce/0SJTCZzCE5fV4t2ONNIsnRSosUFZSNeMP4xHIleda1Cc/6At3H
	jRHKxyNGh5ZBTnFP8HklVQZJKHHrYBCYetkE4drkdLijTYelpjrq78TPaNwdf82olNvbxy7c94u
	EUp4yk3VZ5xT7rxEGK8fFyfiHBJ1isTTcI65fS0lGu9SCM3hytAeSw0QWHPKjt0chgpiQlRhqVd
	ZCFZCv7aDxoHBZGfXU+Udlpa4VCIYEa/wtTlA2lB/wT+umwfyKfZJGIrzZVlRGG/qHHBULcKAkO
	cPmLoFf2kLhH8Oe/GDMjnxKG2EmEg==
X-Received: by 2002:a05:6808:1b8b:b0:4f4:3790:65fd with SMTP id 5614622812f47-58541f98efemr2766413b6e.29.1797732207408;
        Sat, 19 Dec 2026 18:03:27 -0800 (PST)
Received: from runnervmee2he.skc5kvuxoe2uvnez4ieuyklrac.gx.internal.cloudapp.net ([172.134.250.199])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad3d7sm2145001b6e.3.2026.12.19.18.03.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:03:27 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v4 net] net/ncsi: fix use-after-free in generic netlink query path
Date: Sun, 20 Dec 2026 02:03:26 +0000
Message-ID: <20261220020301.6001-1-ylh440104@gmail.com>
To: netdev@vger.kernel.org
Cc: Samuel Mendoza-Jonas <sam@mendozajonas.com>,
 Paul Fertser <fercerpav@gmail.com>, David S. Miller <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Markus Elfring <Markus.Elfring@web.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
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

	dev =3D dev_get_by_index(net, ifindex);
	...
	nd =3D ncsi_find_dev(dev);
	ndp =3D nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
	dev_put(dev);
	return ndp;

The handlers then use ndp (and the packages/channels behind it) while a
concurrent ncsi_unregister_dev() can remove the object from ncsi_dev_list
and free it with kfree(), which leads to a use-after-free read.

NCSI_CMD_PKG_INFO has .flags =3D 0, so the query can be issued by any local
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
Changes in v4:
 - fix a remaining "goto out" in ncsi_pkg_info_all_nl() to use the
   renamed put_ndp label (compile fix for v3)

Changes in v3:
 - add function context to the diff hunk headers
 - move the error code assignments into the failure branches
 - rename the cleanup label from out to put_ndp
 - extend the Cc list per scripts/get_maintainer.pl

Changes in v2:
 - use goto chains for the reference cleanup in the error paths of
   ncsi_pkg_info_nl(), ncsi_pkg_info_all_nl(), ncsi_set_interface_nl()
   and ncsi_set_channel_mask_nl() (suggested by Markus Elfring)

 net/ncsi/internal.h      |  7 +++++++
 net/ncsi/ncsi-manage.c   | 37 +++++++++++++++++++++++-------
 net/ncsi/ncsi-netlink.c  | 52 ++++++++++++++++++++--------------
 3 files changed, 96 insertions(+), 31 deletions(-)

--- a/net/ncsi/internal.h
+++ b/net/ncsi/internal.h
@@ -6,6 +6,9 @@
 #ifndef __NCSI_INTERNAL_H__
 #define __NCSI_INTERNAL_H__
=20
+#include <linux/kref.h>
+#include <linux/rcupdate.h>
+
 enum {
 	NCSI_CAP_BASE		=3D 0,
 	NCSI_CAP_GENERIC	=3D 0,
@@ -202,6 +205,7 @@ struct ncsi_channel_stats {
 };
=20
 struct ncsi_dev_priv;
+void ncsi_dev_priv_put(struct ncsi_dev_priv *ndp);
 struct ncsi_package;
=20
 #define NCSI_PACKAGE_SHIFT	5
@@ -317,11 +321,14 @@ struct vlan_vid {
=20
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
@@ -1537,6 +1537,9 @@ static void ncsi_dev_work(struct work_st
 			struct ncsi_dev_priv, work);
 	struct ncsi_dev *nd =3D &ndp->ndev;
=20
+	if (READ_ONCE(ndp->flags) & NCSI_DEV_UNREGISTERED)
+		return;
+
 	switch (nd->state & ncsi_dev_state_major) {
 	case ncsi_dev_state_probe:
 		ncsi_probe_channel(ndp);
@@ -1772,6 +1775,7 @@ struct ncsi_dev *ncsi_register_dev(struc
 		return NULL;
=20
 	nd =3D &ndp->ndev;
+	kref_init(&ndp->ref);
 	nd->state =3D ncsi_dev_state_registered;
 	nd->dev =3D dev;
 	nd->handler =3D handler;
@@ -1875,6 +1879,10 @@ int ncsi_reset_dev(struct ncsi_dev *nd)
=20
 	spin_lock_irqsave(&ndp->lock, flags);
=20
+	if (ndp->flags & NCSI_DEV_UNREGISTERED) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		return -ENODEV;
+	}
 	if (!(ndp->flags & NCSI_DEV_RESET)) {
 		/* Haven't been called yet, check states */
 		switch (nd->state & ncsi_dev_state_major) {
@@ -1952,23 +1960,44 @@ int ncsi_reset_dev(struct ncsi_dev *nd)
 	return 0;
 }
=20
-void ncsi_unregister_dev(struct ncsi_dev *nd)
+static void ncsi_dev_priv_release(struct kref *ref)
 {
-	struct ncsi_dev_priv *ndp =3D TO_NCSI_DEV_PRIV(nd);
+	struct ncsi_dev_priv *ndp =3D container_of(ref, struct ncsi_dev_priv, ref);
 	struct ncsi_package *np, *tmp;
-	unsigned long flags;
-
-	dev_remove_pack(&ndp->ptype);
+	struct ncsi_request *nr;
+	int i;
=20
+	for (i =3D 0; i < ARRAY_SIZE(ndp->requests); i++) {
+		nr =3D &ndp->requests[i];
+		if (nr->enabled) {
+			nr->enabled =3D false;
+			timer_delete_sync(&nr->timer);
+		}
+	}
+	disable_work_sync(&ndp->work);
 	list_for_each_entry_safe(np, tmp, &ndp->packages, node)
 		ncsi_remove_package(np);
+	kfree_rcu(ndp, rcu);
+}
=20
+void ncsi_dev_priv_put(struct ncsi_dev_priv *ndp)
+{
+	kref_put(&ndp->ref, ncsi_dev_priv_release);
+}
+
+void ncsi_unregister_dev(struct ncsi_dev *nd)
+{
+	struct ncsi_dev_priv *ndp =3D TO_NCSI_DEV_PRIV(nd);
+	unsigned long flags;
+
+	dev_remove_pack(&ndp->ptype);
+	spin_lock_irqsave(&ndp->lock, flags);
+	ndp->flags |=3D NCSI_DEV_UNREGISTERED;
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
@@ -47,8 +47,12 @@ static struct ncsi_dev_priv *ndp_from_if
 		return NULL;
 	}
=20
+	rcu_read_lock();
 	nd =3D ncsi_find_dev(dev);
 	ndp =3D nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
+	if (ndp && !kref_get_unless_zero(&ndp->ref))
+		ndp =3D NULL;
+	rcu_read_unlock();
=20
 	dev_put(dev);
 	return ndp;
@@ -175,38 +179,44 @@ static int ncsi_pkg_info_nl(struct sk_bu
 		return -ENODEV;
=20
 	skb =3D genlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
-	if (!skb)
-		return -ENOMEM;
+	if (!skb) {
+		rc =3D -ENOMEM;
+		goto put_ndp;
+	}
=20
 	hdr =3D genlmsg_put(skb, info->snd_portid, info->snd_seq,
 			  &ncsi_genl_family, 0, NCSI_CMD_PKG_INFO);
 	if (!hdr) {
-		kfree_skb(skb);
-		return -EMSGSIZE;
+		rc =3D -EMSGSIZE;
+		goto out_free;
 	}
=20
 	package_id =3D nla_get_u32(info->attrs[NCSI_ATTR_PACKAGE_ID]);
=20
 	attr =3D nla_nest_start_noflag(skb, NCSI_ATTR_PACKAGE_LIST);
 	if (!attr) {
-		kfree_skb(skb);
-		return -EMSGSIZE;
+		rc =3D -EMSGSIZE;
+		goto out_free;
 	}
-	rc =3D ncsi_write_package_info(skb, ndp, package_id);
=20
+	rc =3D ncsi_write_package_info(skb, ndp, package_id);
 	if (rc) {
 		nla_nest_cancel(skb, attr);
-		goto err;
+		goto out_free;
 	}
=20
 	nla_nest_end(skb, attr);
=20
 	genlmsg_end(skb, hdr);
-	return genlmsg_reply(skb, info);
+	rc =3D genlmsg_reply(skb, info);
=20
-err:
-	kfree_skb(skb);
+put_ndp:
+	ncsi_dev_priv_put(ndp);
 	return rc;
+
+out_free:
+	kfree_skb(skb);
+	goto put_ndp;
 }
=20
 static int ncsi_pkg_info_all_nl(struct sk_buff *skb,
@@ -240,9 +250,10 @@ static int ncsi_pkg_info_all_nl(struct s
 		if (np->id =3D=3D package_id)
 			package =3D np;
=20
-	if (!package)
-		return 0; /* done */
-
+	if (!package) {
+		rc =3D 0;
+		goto put_ndp;
+	}
 	hdr =3D genlmsg_put(skb, NETLINK_CB(cb->skb).portid, cb->nlh->nlmsg_seq,
 			  &ncsi_genl_family, NLM_F_MULTI,  NCSI_CMD_PKG_INFO);
 	if (!hdr) {
@@ -265,10 +276,13 @@ static int ncsi_pkg_info_all_nl(struct s
 	genlmsg_end(skb, hdr);
=20
 	cb->args[0] =3D package_id + 1;
+	rc =3D skb->len;
+	goto put_ndp;
=20
-	return skb->len;
 err:
 	genlmsg_cancel(skb, hdr);
+put_ndp:
+	ncsi_dev_priv_put(ndp);
 	return rc;
 }
=20
@@ -279,6 +293,7 @@ static int ncsi_set_interface_nl(struct
 	u32 package_id, channel_id;
 	struct ncsi_dev_priv *ndp;
 	unsigned long flags;
+	int rc;
=20
 	if (!info || !info->attrs)
 		return -EINVAL;
@@ -302,7 +317,8 @@ static int ncsi_set_interface_nl(struct
 			package =3D np;
 	if (!package) {
 		/* The user has set a package that does not exist */
-		return -ERANGE;
+		rc =3D -ERANGE;
+		goto put_ndp;
 	}
=20
 	channel =3D NULL;
@@ -317,7 +333,8 @@ static int ncsi_set_interface_nl(struct
 			netdev_info(ndp->ndev.dev,
 				    "NCSI: Channel %u does not exist!\n",
 				    channel_id);
-			return -ERANGE;
+			rc =3D -ERANGE;
+			goto put_ndp;
 		}
 	}
=20
@@ -350,7 +367,10 @@ static int ncsi_set_interface_nl(struct
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
=20
-	return 0;
+	rc =3D 0;
+put_ndp:
+	ncsi_dev_priv_put(ndp);
+	return rc;
 }
=20
 static int ncsi_clear_interface_nl(struct sk_buff *msg, struct genl_info *in=
fo)
@@ -389,6 +409,7 @@ static int ncsi_clear_interface_nl(struc
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
=20
+	ncsi_dev_priv_put(ndp);
 	return 0;
 }
=20
@@ -479,6 +500,7 @@ out_netlink:
 				      info->nlhdr,
 				      ret);
 	}
+	ncsi_dev_priv_put(ndp);
 out:
 	return ret;
 }
@@ -639,6 +661,7 @@ static int ncsi_set_package_mask_nl(stru
 			ncsi_reset_dev(&ndp->ndev);
 	}
=20
+	ncsi_dev_priv_put(ndp);
 	return rc;
 }
=20
@@ -650,6 +673,7 @@ static int ncsi_set_channel_mask_nl(stru
 	u32 package_id, channel_id;
 	struct ncsi_dev_priv *ndp;
 	unsigned long flags;
+	int rc;
=20
 	if (!info || !info->attrs)
 		return -EINVAL;
@@ -675,9 +699,10 @@ static int ncsi_set_channel_mask_nl(stru
 			package =3D np;
 			break;
 		}
-	if (!package)
-		return -ERANGE;
-
+	if (!package) {
+		rc =3D -ERANGE;
+		goto put_ndp;
+	}
 	spin_lock_irqsave(&package->lock, flags);
=20
 	channel =3D NULL;
@@ -690,7 +715,8 @@ static int ncsi_set_channel_mask_nl(stru
 			}
 		if (!channel) {
 			spin_unlock_irqrestore(&package->lock, flags);
-			return -ERANGE;
+			rc =3D -ERANGE;
+			goto put_ndp;
 		}
 		netdev_dbg(ndp->ndev.dev,
 			   "NCSI: Channel %u set as preferred channel\n",
@@ -721,7 +747,10 @@ static int ncsi_set_channel_mask_nl(stru
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
=20
-	return 0;
+	rc =3D 0;
+put_ndp:
+	ncsi_dev_priv_put(ndp);
+	return rc;
 }
=20
 static const struct genl_small_ops ncsi_ops[] =3D {
