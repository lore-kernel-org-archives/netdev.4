Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732123;
	b=T6NwPxJ1/nvCBMzon3GjlymtdcHjVuLle81OkOlz68mymtMs8MDvLO+kWHhYMORkZssW
	 bfeSFcjCs+AJXGjB21yTq9G894aeF1nRBPfv9Zqkq+PVjMsHgAntVY1DVy3AS98itziTa
	 oZ2jDSoc4g4IOgbVgEUcz1/D67tUj0RvDVrbDWEHf1nGmC5pMXgsGnFYHOXygxjRN3DGC
	 1dQiqXCQOpX0PQuN9VvFI3uIJz9Bpe4uxxPIojxBMZSTviH4qW3hMLepMfbYRH+9G/clH
	 Z65I9B5BN8kS5yw6o0aPfrWAQFNbzs6dVtv4pgwLPujhPUYEwQOVgAFvoUbFLgWmxrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=yFSV5d/zLcTNB1o80z5J4ktMOM1FdgMGo46TmwjMIZo=;
	b=tT4cVWsTktLi0ykGttYYZepQPE8N4K4kWojTcv+bhlZiYn7yQyWPhnzAA6WUMklkGjup
	 yatBN1LRbj7uO5GX3M6eZG6Tky65PggpQJKeH4YdnXn4TvrH/dZaCpzySLTTqyPvLYNkt
	 XUTv7nr61HbFzdfoxlA56Guls0BLsns6ZTA7OZ4YkUpKpm3M0GuRSUlen41d6dPO8QtuQ
	 3/b6Zh5J4P7Gc0FnBeZ/s1+xj5t/ca7IuJg9jx0UCMBURMA8Xff9Q3w5GhOlcfd2c+GUf
	 VRnuyffO0DrmH0ZWh7Ex9bbJelIT1KG21fXYl7hTtWCpO+e9gsr9h+DDrasGlSVs2Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMVwFORt;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9780606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9780606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMVwFORt
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86621a2b50bso2156249a34.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797732122; x=1798336922; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yFSV5d/zLcTNB1o80z5J4ktMOM1FdgMGo46TmwjMIZo=;
        b=XMVwFORtpGv+erxRnUv1V3kHNpyNhiHXWarLM32r5WOjymNdX0dLLGNf6wy/hfAzFt
         M1Qv0AI7tokA4Qnb5V3EBIXLh5NKmKXKgKBqTQl5a8WE8N2KS/u+Ao54KGAvld7/JtiF
         PgDqnknwGiyBaWpl74E04zAV0mFsbR68ldRB1vcbT3ON6+AgqqTf3/0MsCw0xl7RBc56
         zQYuW72X6K4JKGKLj1qruuL0kxy3TJtsS9G8w0pfdYAB5nrljgNUj76DCtQmjRw3if50
         v/FUSTFUpG5/IocOJf0X4edYOSoGWQXWKNrUXPezw6TYeaLZ5K1lNtzZurIwtNrw1pwz
         xKeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797732122; x=1798336922;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yFSV5d/zLcTNB1o80z5J4ktMOM1FdgMGo46TmwjMIZo=;
        b=W2Uf3yLhVESLxeR5x0mpobsmnoVYHGnzF2sXf6av6x9S9TyjgJKVWB2mpmH9Zukno6
         ysVYjOrCqFpELe2a5ain+i7XtuTAJXm/O9/QP1Ycmr52R62joLOP5draZ6LlV5C/itQJ
         IlvUQ8OaBlKlHthV1bx3j0zQgCRinypoTc5U32Virup7zUx02DDF3/3c6qeQtVhiaQhf
         TiqDdXdu8d2Ygos+yOW7eiKOu40Rnz5DuwYeI6sEo0Ay07yKmTnZHVp+k9UCOgQZ33ug
         e3gkVoLBPdLhkBxA9R69HIX5kvjbwzfDfrbJcsh1vX9KHg8XK52/1uLD3kbOiA1RO0QH
         psyQ==
X-Gm-Message-State: AB4q+uFSIV8BUsKwwA9REsUe+MakfkUE5ofEdTiMFiLrup2y1Ngryp2b
	NsEz2YgaswjtEB+Q6dqtlZLPuMus6IU8bt36NC2/vndnF8d+tpT7+xs+CYsnM4YM/R9dAQ==
X-Gm-Gg: AZFdTZcYRO2jhVzbW75sP9xJ4eqicR8wPA4sl5dFWdWL8tZTom2Dyzand0GljeIcDIa
	lEGoyPNf0n+D9JE8mLw9oGO1WPKpjy0q2S42JazH4eAQdITuAk/Qp1NO8qoS28VqRs96b93zRBF
	NvvFiSHRMJhP5C4fUwYCQvTYsXu7yOpDT7iKEtcCXy1DTgqRaJVcf236zJMMXyioPE6XMXPi8tg
	OoQBl5C3lUGvFjAMcA1N5ZDrm4fd1WxmYZ4J4Y4WVtDLOrwwPncXXRkeAYA/QUKo0+J35Jhj0lP
	jcNCTPjjxYEsf/jsVoWtzc9qaxXbHIOw8zWZUMLQ8u/VwJbt4GpIicD/R7EIwXsxrHDQTXi2SPM
	kyqUkZzcALVJfHcsshL6yKFHgdRhfYiyEaiwNzFWBkYL5y87hgtAT+PPvaJwoG2IrWwq1W0r/pi
	n6oI1DLwosc1QNvAOj+HShL+8cz50l+fbMsfQ2CC2OCU9d7StA+4L0mCuBCvs7o6Dmr19MoMvl9
	JqUWmMSgMSKve5GGXpQh646hNKXMMwtm9wiGBpJmKej549dcS4D4D7unEnShgvvngdh6Bmq7AyC
	mWvhRg/v4Lk2QSbaJoGE00qfOZ8B22zKXuddcGGv5afdtxvxCtDkUxw5tVV8aHPI/8Zfzr1+xT2
	05EMuG8PZ6y6eO+FyrDFf0QSe1yRClkJOtWElIOW0Ov4Pafh46Hd/56wV+jZ86YxyB18z408Efx
	Wc2xM5PoqMF4aiQV5k6gRLLNlsmy0iUjvh1zPUNFsAQuY980sv4jZkWUPv2Q4nrMKR28f22DW45
	d1WpVB1LX4lIe/3kU7lBq7D+Q==
X-Received: by 2002:a05:6830:2705:b0:866:5d64:1a2d with SMTP id 46e09a7af769-8665d641baamr151813a34.9.1797732121542;
        Sat, 19 Dec 2026 18:02:01 -0800 (PST)
Received: from runnervmee2he.i13gsuybkcjexc1tqbznd1h0sf.gx.internal.cloudapp.net ([20.98.158.89])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab918sm3507750a34.6.2026.12.19.18.02.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:02:01 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v3 net] net/ncsi: fix use-after-free in generic netlink query path
Date: Sun, 20 Dec 2026 02:02:00 +0000
Message-ID: <20261220020141.5001-1-ylh440104@gmail.com>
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
 net/ncsi/ncsi-netlink.c  | 52 +++++++++++++++++++++++++------------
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
+	goto out;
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
