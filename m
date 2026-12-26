Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798277497;
	b=zhRwyKDFrOeICFbG5yelzPbnZIbWfCs8qfAe3cmmkcIcUcLdKy7leHqutm+vObgZcLTj
	 4QlfRJ2GJdn99Qfm2nwWUtmh42u7RGBpIxZdCVE9m1/9Us7truAB35J+KzpFdc2qGII6u
	 aqDUvM+YWy1TqtmXJ03POngB9oMqKeOHb3so5N9335u37o65E/d27HXs6BZ0FF1QgRtlB
	 7udM0XGmhOvJIShzusyCoQxgMwO6MYxPRuF/BkKJQpD5sJ1MiMYUJsTS5Zf1M3rk09XAG
	 KqpKN0n/B7rn2JhJiC4kSjJdyN5mqEM2O9w9IADcjb3NpevWOTCmeNH5TzlOlLSUYHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=yNlWp+W92LBYeDvvP/9SE0rNWLlVppMkywlkAC4QwHM=;
	b=0RHHE+msD6krERYPxEnhwH1sUpqZ6IMgvr/zoMEsC6LoylQg6HqjUb7ESfVmYF/849Ov
	 iKg6BWREtUmt5SmhmnlHsIS+hAv+Qww4hB2OoRqGM6SE9lPPp06hit0B4hoE/w1TyKi9H
	 2YI4F0/agdzEgykIl6Pp8lBCZfgnlkjqBSoVj/i374mnwchmm4WYE9TzFxCqRZ9bV5/71
	 15fStv32TcHG1tEh69YtAqO9NACh+PjTf6z3Tf2fgaHashRjc9l89wJeJ79oBc7rZ0kY6
	 8RWWaIbuE5CyMdR8ZY/Hoh7HBal7aV+/MX0lnacFzVnDssmTD8010WF2AlI8xoAgO2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibgdaoia;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D14B9606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 09:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D14B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibgdaoia
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-923e1902276so32437036d6.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 01:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798277496; x=1798882296; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yNlWp+W92LBYeDvvP/9SE0rNWLlVppMkywlkAC4QwHM=;
        b=ibgdaoiaqqsqE6YKvHbFZVJhAhRiaARiO4qvgWNcWL2Hch42SpiRJ2zZUWD6aFKJy5
         y92B9vIsKcdUCP9mUuifKYbsBRZs0+NwfNep/rzZ4zDlF+1m8wc+l1RvClGhg4IEfJl2
         eIxCZABj9NKgmQFf6SeShac7JYCjGvQMm3s4HTscb63yyyEtcxswZVUJ1gmjWYwbneBV
         qD6TiIB3LPfpPJm4lHgcKJOgk2190OXDMgQDGYT3cPzX7z2Xigm81cClaJEoGGbcVhqg
         o0A9NhxxrdoY3zW2gJJxqMaHXHH87FJ2g2S82WqMRcoyRzqSLxbd9SXXRHS3B53g/C78
         7uug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798277496; x=1798882296;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yNlWp+W92LBYeDvvP/9SE0rNWLlVppMkywlkAC4QwHM=;
        b=r6695OnMiRqC3HNrg10DuLan++1B47b+1Upld6IVoaEiD9MYtgkSvLEVb0+HuV4T49
         KCzangXBOSGPZcM0q6OKsQbGBkt+9tY7eM5gZQ9ZrKSLlaAdY5noqw14xNmQ6igE/i1W
         81aCnGC2XuRfw5Cc8v+QIq/Lna137DOvg4raFyuedcvMDs7Fuky6dN71eNVVBqWLw/9q
         X6jeVZwhTCNhPpjABe8F8E3N3/dn9qFgs4RUzFoqXNTuwMXgJxutP1Hw4e0J8gii89bH
         fUr6GqMub7MEjEdkMip1VpDhiNQ42l2khpX/LcImyexcrVCBdRsL/r0UKh8XmePjsX4S
         iSmA==
X-Gm-Message-State: AB4q+uEoVu+fd84ckS7qmpYQ9K52bmBhYm2ZiEv0cao9GYCFLyqv16q4
	y0CaUmn2y3zlZEltaNUQAKyH7tt9if8tjere5cOJtXIAQYLbTzHC/sMxfoZweEqXR4w=
X-Gm-Gg: AZFdTZcEUI/HhqyHV4u522Uw4SMjpZAfpqUF8sMmp62oxq6vNOg/tj0fq0iFYj0O1oC
	lcVIY8O+o42lA+Q6dhfGRPwo0BeoAEVDMWNYhvs1N5+5HAG5aBT4JAIe7T3Ap4G2yWEupNG8v5H
	a9AUccNaYJsmQ6FiUwKxaKs52Hgdh6VlvcxQ8DBEfOZ0OxV5mgPmA19davrNcEAsLvZecQEadaQ
	qWZodwsgePDeBQM8UQVV3xSJJMJ2zVdd2CUfv3T9qiO+8Th0RN9b/ag/fMCO09roOT+7Cegkd8x
	prKBtsxrFziwehOeClyxjzM7+ceUusOMJGiRiOJG3YFN7/DP1xmLyhYnYJwZjen7A14EKsyvz5r
	70klkTeVYpM75gdKqfpGEs3vNGqCJnfMzQt1Et9gtSNN4DoE2EYP3qgD8n4WVRNZeLMkSTudlHY
	hoNr2/bUZx89vRmWHLSFtXrggT7It53SuJyLQPxtHwcjYn5UaNJ3UADJIiXD7j8CAKLS7C4o2nV
	WURJuGAScpWtIHk2jjd8Emv8Zm1F3HxY9zxdPrvsbDoFi1iSTcqEygtc9vypUlPpR1kL/UV9EAB
	hoPgpNWscHRHAEGFmU2Agti7YaD9xcRmO1uWnIhb0oDBY0xyj7PDYJ1qTGY+3IrbhTNwfnU28b6
	oHa4YYtV+oYuuh6FBk373EkUlYCII8ZfBhlLaG2JZql+udb6dQyoxUYDJ+oNcjPUodeTc1OatrI
	DJ4nRsEz1nT7523JtZk/d/btBrcRNgD8OM8u6Sw6CiyWLNIBnHmiQFeB+Tl6KbSqCftf1YrbcRL
	/BOsSBE2xPUvfmbHn3mbx+iFXsM5g==
X-Received: by 2002:a05:6214:cc1:b0:926:4a0a:95e2 with SMTP id 6a1803df08f44-9264a0a98d9mr233455046d6.40.1798277495708;
        Sat, 26 Dec 2026 01:31:35 -0800 (PST)
Received: from runnervmee2he.24ksso3nzlwule32c0nxyyz4ad.cx.internal.cloudapp.net ([172.200.165.150])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92660890250sm45367886d6.7.2026.12.26.01.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:31:35 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v6 net] net/ncsi: fix use-after-free in generic netlink query path
Date: Sat, 26 Dec 2026 09:31:34 +0000
Message-ID: <20261226093115.7002-1-ylh440104@gmail.com>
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
Changes in v6:
 - let the error code assignment in ncsi_pkg_info_nl() fall through
   into the skb free label instead of adding a backward jump
   (suggested by Markus Elfring)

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
 net/ncsi/ncsi-netlink.c  | 66 ++++++++++++++++++++++++++-------------
 3 files changed, 110 insertions(+), 43 deletions(-)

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
@@ -175,38 +179,42 @@ static int ncsi_pkg_info_nl(struct sk_bu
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
+err_msg:
+	rc =3D -EMSGSIZE;
+out_free:
+	kfree_skb(skb);
+	goto put_ndp;
 }
=20
 static int ncsi_pkg_info_all_nl(struct sk_buff *skb,
@@ -240,21 +248,18 @@ static int ncsi_pkg_info_all_nl(struct s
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
@@ -265,10 +270,15 @@ static int ncsi_pkg_info_all_nl(struct s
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
@@ -279,6 +289,7 @@ static int ncsi_set_interface_nl(struct
 	u32 package_id, channel_id;
 	struct ncsi_dev_priv *ndp;
 	unsigned long flags;
+	int rc;
=20
 	if (!info || !info->attrs)
 		return -EINVAL;
@@ -302,7 +313,7 @@ static int ncsi_set_interface_nl(struct
 			package =3D np;
 	if (!package) {
 		/* The user has set a package that does not exist */
-		return -ERANGE;
+		goto err_range;
 	}
=20
 	channel =3D NULL;
@@ -317,7 +328,7 @@ static int ncsi_set_interface_nl(struct
 			netdev_info(ndp->ndev.dev,
 				    "NCSI: Channel %u does not exist!\n",
 				    channel_id);
-			return -ERANGE;
+			goto err_range;
 		}
 	}
=20
@@ -350,7 +361,15 @@ static int ncsi_set_interface_nl(struct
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
@@ -389,6 +408,7 @@ static int ncsi_clear_interface_nl(struc
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
=20
+	ncsi_dev_priv_put(ndp);
 	return 0;
 }
=20
@@ -479,6 +499,7 @@ out_netlink:
 				      info->nlhdr,
 				      ret);
 	}
+	ncsi_dev_priv_put(ndp);
 out:
 	return ret;
 }
@@ -639,6 +660,7 @@ static int ncsi_set_package_mask_nl(stru
 			ncsi_reset_dev(&ndp->ndev);
 	}
=20
+	ncsi_dev_priv_put(ndp);
 	return rc;
 }
=20
@@ -650,6 +672,7 @@ static int ncsi_set_channel_mask_nl(stru
 	u32 package_id, channel_id;
 	struct ncsi_dev_priv *ndp;
 	unsigned long flags;
+	int rc;
=20
 	if (!info || !info->attrs)
 		return -EINVAL;
@@ -675,9 +698,9 @@ static int ncsi_set_channel_mask_nl(stru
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
@@ -690,7 +713,7 @@ static int ncsi_set_channel_mask_nl(stru
 			}
 		if (!channel) {
 			spin_unlock_irqrestore(&package->lock, flags);
-			return -ERANGE;
+			goto err_range;
 		}
 		netdev_dbg(ndp->ndev.dev,
 			   "NCSI: Channel %u set as preferred channel\n",
@@ -721,7 +744,15 @@ static int ncsi_set_channel_mask_nl(stru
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
