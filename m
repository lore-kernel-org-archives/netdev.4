Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163638;
	b=cepwgO4fN4+W11NPMJtDoz5f8KigGNQdhSBSxqMDjbQ+WRZUTIhj57qdQZS6q/aqWEmP
	 LhPOtvxk9qzyuxQRQp/NkpfGqGXebqXIPZ0uI8JZtyUb+5AzUTqeDTFAauZ1MOunLBKnC
	 WEc1ME/Z721Y36TOsEhjdiUdX72jMW54pl3Cmkg1rD0BTSvOxkZxXoePNNgCqzy71wpQ7
	 9mz7yjJYhGDQ1paKNYCTvf7ccGDZVUzrmtnmXQaT65iPJuAWiA+xy4ADsr8eKAdMbIWvB
	 Cf2eqtZlqsCqJOzRXV4luGFMVtmq7Y0u9DyCP9iHEUkzInv5CNjocaWkNJnTC9KNkcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=0rFxFPvH8Ca1Xr3HXcCmsQD7z1hlGhPgFBTVJ8mvvLU=;
	b=T9yqS+PTNdmnZhbS6slndPv6Lkl4oTwS6hnfgUjw6xh/XgYRrqNbBbz/PHET8LELEoOZ
	 aQDXN48kdvNSTZ0qi2cuxuRpAeH184p010vlGw5mZ2pA+sKLhxeBxt+id9aK7O2NMZGhQ
	 O8ToMCfL4+qS6StanWIag+Wo6T9HU/Kld4EyvCjQIyK55NNJv/w5zsLo3lpUUgKhlbTLU
	 Undzqq0HorYk4bsZFnlaZ2Jt+NB4YwX8GrNhEcusvFk5B6flkRIajwaTipuB2l4NigLfe
	 t2Wm4wGqhWJf7eVM72agYgd1zhqU1tguBR7HKGMC+jA8i8XM1dAFDXh28dbPKkj1WNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlsQrrpY;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECF7606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 01:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ECF7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlsQrrpY
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d1f92f073so735865eec.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 17:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798163637; x=1798768437; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0rFxFPvH8Ca1Xr3HXcCmsQD7z1hlGhPgFBTVJ8mvvLU=;
        b=ZlsQrrpYs9CwzaxKwJp5MPM9Lhl0nQLHJls+8zpzwd9/N2/wI6DTzWDpJjHmjZrrSj
         hksMztIeU+TOKdtO6IRUyr6owj5hDkMI0fBYUp3Fg+T+vwXpa6a5olj8dkRSM5F7ONWJ
         WonqGPQ690nWp7oAFrYG27jP9ihHjUf+HZRcdEoHsnILMr9t2U3VwtFDoi7vwifABzJt
         7q1xTk8G6eLqKLQQjFRrZGqboq4F/5B75YdggjmxNrj6hywhhtPWwh8sYTO5tafjTfJL
         teWUtdBck1yWY54ZnTHA03KsPKhHa+t4qZAk5FX3PcTQF6rTAwbBZt1zlCzPtqe9iFYM
         0uTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798163637; x=1798768437;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0rFxFPvH8Ca1Xr3HXcCmsQD7z1hlGhPgFBTVJ8mvvLU=;
        b=XMAvaD37nZaAI1niVM6EU8xTlABMCtLhnZG8qUUYoS11GsC1lZI2XZA3WvWRH+/l7j
         zOgBImdJAP/tngPD9VqsgXaZqej+cJtGsyMYGzhZKfNbytmA/I6OoY0gYk0z5Nu/AG0X
         W7IOdRraVSAk7rkZrf8Ux5J2fTcURFoIst26bpXS9Ti1D97dYLWNiu8f3zKxL4NUiM9m
         1AeOyFHT2O/IsQ4OQS3tMnaXoPSmzTo6hKdYVERUwqRYpTYj+tgtlFA9aJGBC+qKvQR6
         QVrVCTS+GGCC7xLA2hAhLbHy7Fj7zOm7B5O+d/c5FjD0Gn+wf8ggyJe4+essdN6zoLg5
         c43w==
X-Gm-Message-State: AB4q+uHMEJM2UWdlxtIzPvJahiQSY3wpurH4LoAsDHzGYxvtV+vMocst
	V4VpS/jRcho6bkHggZcmR39S3rIN4+PBDbPbvuI3qevQOdA30rV2V/3DrkUDWRVWt4eYAA==
X-Gm-Gg: AZFdTZcDuDQZk0Zx2rfS6u/huX1C7B3DhlvN4PogaAFvTfaIbjujJ7slDPiMrJ9Qaz/
	/6JJiHmr9gUFJB+XiT/38eveK1h8KfTDvZa10l6YMSzasYjjknSRyd3L+Us6wTw/triONVi3MJJ
	MLmgAJrzMMd7ls3Djb9gL94/clJG8OZYKSa3NeV+kLrjI2QrEKDgTBkvzObW0JAh4oRKjejBNTa
	2fB7eShgY55N8d5A6c/bPAkpDwLWKoBsE9T7bLjAPBbbycKJTNHz1cOZmCeP+B5cZWcvvIloKzg
	25cW8BEJ4myR7POMHB8RFyc1w1uZfwC4bebMDJDsQnxH7hoxJDfajELgzS6202exAWIsX9wtxTt
	aLWUlHWrPtBEGkKDcTrBkLnnKiU1bE4cbi4jsKkf23vOY7MTlZU6qNLyzT4csJL6psCMoOguuug
	XYUikKkuiTyweCJbkkSu0zdC0cCxYuv+2XaHD86CW7qiusGVKe+8rcAApL4SbKpSWTokg7fTkM1
	2xRHzOMFfLogsitwRW+5K6AirsF+HPu5AObno/hpXc1pGDKXuNrMfHuZqQhjVLuEHJHr5uAU3Z+
	jK+n93pDi4cUUclCWEKK3KOjDF72iB27lXTOtYwSfZJMdGNggOyFbkjTtEHZqHfkPX/2sasJ8oc
	XkOroXkFmnPWCeWtx2efy3ZmOH/KR1jKfxLMN5v1I50Kc0Q19/569mL9Zb6dgFbM3KussiDvTBQ
	WvjRWnn3NjnjputZhGlaJW9MsMy5tbq2oiBHScAwihWYK8gt88XmH3fM9y1Si04EbK/u6LkqBxc
	rS235v7rlYZuXEFC4SS3jFBavyQKjxOShgscU/PLsGKi4+Rdg==
X-Received: by 2002:a05:7300:dc05:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38b145b4eacmr15421478eec.0.1798163636898;
        Thu, 24 Dec 2026 17:53:56 -0800 (PST)
Received: from runnervmee2he.ykpjs2xbt34uxgulnpvtw1u53f.yx.internal.cloudapp.net ([128.24.163.101])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm9626388eec.27.2026.12.24.17.53.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:53:56 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v5 net] net/ncsi: fix use-after-free in generic netlink query path
Date: Fri, 25 Dec 2026 01:53:55 +0000
Message-ID: <20261225015331.7001-1-ylh440104@gmail.com>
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
Changes in v5:
 - assign the error codes at error labels instead of duplicating the
   assignments in each error branch (suggested by Markus Elfring)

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
 net/ncsi/ncsi-netlink.c  | 68 ++++++++++++++++++++++++++--------------
 3 files changed, 112 insertions(+), 43 deletions(-)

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
-	if (!hdr) {
-		kfree_skb(skb);
-		return -EMSGSIZE;
-	}
+	if (!hdr)
+		goto err_msg;
=20
 	package_id =3D nla_get_u32(info->attrs[NCSI_ATTR_PACKAGE_ID]);
=20
 	attr =3D nla_nest_start_noflag(skb, NCSI_ATTR_PACKAGE_LIST);
-	if (!attr) {
-		kfree_skb(skb);
-		return -EMSGSIZE;
-	}
-	rc =3D ncsi_write_package_info(skb, ndp, package_id);
+	if (!attr)
+		goto err_msg;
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
+
+err_msg:
+	rc =3D -EMSGSIZE;
+	goto out_free;
 }
=20
 static int ncsi_pkg_info_all_nl(struct sk_buff *skb,
@@ -240,21 +250,18 @@ static int ncsi_pkg_info_all_nl(struct s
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
-	if (!hdr) {
-		rc =3D -EMSGSIZE;
-		goto err;
-	}
+	if (!hdr)
+		goto err_msg;
=20
 	attr =3D nla_nest_start_noflag(skb, NCSI_ATTR_PACKAGE_LIST);
-	if (!attr) {
-		rc =3D -EMSGSIZE;
-		goto err;
-	}
+	if (!attr)
+		goto err_msg;
 	rc =3D ncsi_write_package_info(skb, ndp, package->id);
 	if (rc) {
 		nla_nest_cancel(skb, attr);
@@ -265,10 +272,15 @@ static int ncsi_pkg_info_all_nl(struct s
 	genlmsg_end(skb, hdr);
=20
 	cb->args[0] =3D package_id + 1;
+	rc =3D skb->len;
+	goto put_ndp;
=20
-	return skb->len;
+err_msg:
+	rc =3D -EMSGSIZE;
 err:
 	genlmsg_cancel(skb, hdr);
+put_ndp:
+	ncsi_dev_priv_put(ndp);
 	return rc;
 }
=20
@@ -279,6 +291,7 @@ static int ncsi_set_interface_nl(struct
 	u32 package_id, channel_id;
 	struct ncsi_dev_priv *ndp;
 	unsigned long flags;
+	int rc;
=20
 	if (!info || !info->attrs)
 		return -EINVAL;
@@ -302,7 +315,7 @@ static int ncsi_set_interface_nl(struct
 			package =3D np;
 	if (!package) {
 		/* The user has set a package that does not exist */
-		return -ERANGE;
+		goto err_range;
 	}
=20
 	channel =3D NULL;
@@ -317,7 +330,7 @@ static int ncsi_set_interface_nl(struct
 			netdev_info(ndp->ndev.dev,
 				    "NCSI: Channel %u does not exist!\n",
 				    channel_id);
-			return -ERANGE;
+			goto err_range;
 		}
 	}
=20
@@ -350,7 +363,15 @@ static int ncsi_set_interface_nl(struct
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
=20
-	return 0;
+	rc =3D 0;
+	goto put_ndp;
+
+err_range:
+	rc =3D -ERANGE;
+
+put_ndp:
+	ncsi_dev_priv_put(ndp);
+	return rc;
 }
=20
 static int ncsi_clear_interface_nl(struct sk_buff *msg, struct genl_info *in=
fo)
@@ -389,6 +410,7 @@ static int ncsi_clear_interface_nl(struc
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
=20
+	ncsi_dev_priv_put(ndp);
 	return 0;
 }
=20
@@ -479,6 +501,7 @@ out_netlink:
 				      info->nlhdr,
 				      ret);
 	}
+	ncsi_dev_priv_put(ndp);
 out:
 	return ret;
 }
@@ -639,6 +662,7 @@ static int ncsi_set_package_mask_nl(stru
 			ncsi_reset_dev(&ndp->ndev);
 	}
=20
+	ncsi_dev_priv_put(ndp);
 	return rc;
 }
=20
@@ -650,6 +674,7 @@ static int ncsi_set_channel_mask_nl(stru
 	u32 package_id, channel_id;
 	struct ncsi_dev_priv *ndp;
 	unsigned long flags;
+	int rc;
=20
 	if (!info || !info->attrs)
 		return -EINVAL;
@@ -675,9 +700,9 @@ static int ncsi_set_channel_mask_nl(stru
 			package =3D np;
 			break;
 		}
-	if (!package)
-		return -ERANGE;
-
+	if (!package) {
+		goto err_range;
+	}
 	spin_lock_irqsave(&package->lock, flags);
=20
 	channel =3D NULL;
@@ -690,7 +715,7 @@ static int ncsi_set_channel_mask_nl(stru
 			}
 		if (!channel) {
 			spin_unlock_irqrestore(&package->lock, flags);
-			return -ERANGE;
+			goto err_range;
 		}
 		netdev_dbg(ndp->ndev.dev,
 			   "NCSI: Channel %u set as preferred channel\n",
@@ -721,7 +746,15 @@ static int ncsi_set_channel_mask_nl(stru
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
=20
-	return 0;
+	rc =3D 0;
+	goto put_ndp;
+
+err_range:
+	rc =3D -ERANGE;
+
+put_ndp:
+	ncsi_dev_priv_put(ndp);
+	return rc;
 }
=20
 static const struct genl_small_ops ncsi_ops[] =3D {
