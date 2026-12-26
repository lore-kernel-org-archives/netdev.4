Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305919;
	b=nn8adWC/6KHsF4LM/MW3OsQUWDJHBd0LMmS+rbBfpXEopEkHIgyJX/Cakgi7s3zVw7sA
	 Ka41jC/XHUEVHQuIMDftHWevsXotckZNxZGQZ7FguhQZyudvRt3Mxg5SNvD2on9bfPV8g
	 NwKjwnQXvqx/b9jW9U2+49ksPIWHFfsbTHf51gknnXaXpfImSr4xdodwPmzx4BmJ3gdTz
	 d/eug12W9LS8uYsdxfHFqtowGs+AX8bni1dERuGPSmWnoWkH0D/wLVrKwqHBQCdP8mBVh
	 snYaFchjJLga+GUZf21BT+Y8KTzDvn60z2qgJnJf37oJdKsQ8n/WXbQRNWwp9tufwhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305919;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cUtfvMJePTH/ngug2Hgj8v5NFC9w81sNMQoVR6BSTsY=;
	b=PwrzM3118reFQCQ9Tf+JR6KHJVdZoybuFilY2si9FFFqryY+OzVTE9nZyWq8ux/l7eG4
	 RnV8UZxwNzQdGTIh5CJ4zTBSx5QhJ8yHQzSCIoidTwZBWIc1gWVcbtmAxZpLf7fQet7f8
	 a+4jaAxkZ3Bgpiq9b07T4Rwvh7L3Aznpy9ambmQr/N+KzP8f9FLKF3+unhfRzFcs1IXPK
	 30xKug4LWue8lzRioevquTjs4V9LnUH+XKXd5LQX3R6YXtn1oj7CMRH3g/3EBsXc1/eH6
	 rCp0nAaYwEYpTnVKVK9ELqW+BbM5QK9pVyKXwlahxqIR3H7ZqtMdqhRgh6Wtejkg16g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mCtRitBX;
	arc=none smtp.remote-ip=109.224.244.29
Received: from mail-24429.protonmail.ch (mail-24429.protonmail.ch [109.224.244.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61FF8606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 17:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61FF8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mCtRitBX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798305917; x=1798565117;
	bh=cUtfvMJePTH/ngug2Hgj8v5NFC9w81sNMQoVR6BSTsY=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=mCtRitBXvEszRzQihX82EbAAI5AJ91CAbFouiw998FL45aswLe9GIOC2pPNOFbfu7
	 h96l9tDl2ldEQm4aewy5zEdexS9dLojs1ZjIS7AZGQfrLvjcsjyna8g463uMZM0wIK
	 I+D/9eM1kLiEVF70D2zO54Uewdv/RS5KCQ2KwuBEQXzOH2uQPiGfm3n0pOBziVhjCp
	 HwBWC8cE2/X8SqUvBoWO+n2zvVh6w16euYM+pbJFmPysCTnbFxwgsp3yF1ymovX2Qm
	 4JJ0FXWnhlO/I5vI1XThIeQ3Or9VcNQIFg11MAUQMBchMPbuUPo97y1C4lzYxJqUvG
	 sXABwTVuwoMmw==
Date: Sat, 26 Dec 2026 17:25:11 +0000
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, Jamal Hadi Salim <jhs@mojatatu.com>, "jiri@resnulli.us" <jiri@resnulli.us>
From: nasm <kernelresearch@proton.me>
Subject: [PATCH] net/sched: reject re-grafting existing qdiscs onto another TX queue
Message-ID: <7A-L0Vts7lD_c6_kIqAQGoW8RGKzQuxep8SUXWWuK09qoRSjTYP5xUEJ1MXu4r2g5pjlQlepGd_voPVshvTt4YrIlkDbPXfRDnI679Hiw5s=@proton.me>
Feedback-ID: 178696397:user:proton
X-Pm-Message-ID: 365ceb517a2b7327699750d7ad81c65afe1eae45
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

qdisc_alloc() initializes a qdisc's dev_queue, and the generic
handle-based re-graft path does not update that association:
qdisc_graft() sets the new depth, and class graft operations such as
mq_graft() or drr_graft_class() replace the child pointer without moving
it.

__tc_modify_qdisc() finds an existing qdisc by handle through
qdisc_lookup(), which searches dev->qdisc_hash for non-root qdiscs. A
qdisc that is detached from its parent remains in that hash until it is
destroyed, and it can outlive its original parent when other references
are held, without any deletion marking in mainline. The only association
checked before re-grafting it is numeric: q->parent =3D=3D tcm->tcm_parent.

Consequently, if a retained child qdisc's numeric parent handle and
classid are recreated on another TX queue, re-grafting the child by
handle onto that class passes the numeric parent check. Its dev_queue
still points to the old TX queue. The graft reference is transferred to
the new class; releasing temporary references does not repair the stale
association.

For non-MQROOT qdiscs such as sch_drr, sch_tree_lock() resolves
dev_queue->qdisc_sleeping and locks that root's spinlock. Once the child
is linked into a different TX queue's tree, control-plane class deletion
takes the old queue's root lock while packet enqueue/dequeue traverses
the child under the new queue's root lock. drr_delete_class() purges the
child queue, removes the class from clhash, unlocks and immediately frees
struct drr_class with kfree(), racing drr_enqueue()/drr_dequeue() accesses
to the same class and producing use-after-free reports.

An attacker with CAP_NET_ADMIN in a user namespace can reach
this path.

Re-grafting an existing qdisc to another TX queue cannot be done safely
without updating its dev_queue and synchronizing the move. Reject it in
__tc_modify_qdisc() when q->dev_queue differs from the TX queue selected
by the target parent (cl_ops->select_queue if implemented, else
p->dev_queue, else txq0). Factor that lookup into qdisc_select_dev_queue()
and use it in create_n_graft2() as well so new and re-grafted qdiscs share
one queue-selection rule. Re-grafting an existing qdisc within its
selected queue, such as re-attaching to the same mq class on the same TX
queue, is unaffected.

Fixes: 6ec1c69a8f64 ("net_sched: add classful multiqueue dummy scheduler")
Signed-off-by: Alexis GUERIN (nasm) <kernelresearch@proton.me>
Reviewed-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 net/sched/sch_api.c | 27 ++++++++++++++++-----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
index c3ea91560b90..e73ecdbd80af 100644
--- a/net/sched/sch_api.c
+++ b/net/sched/sch_api.c
@@ -1669,6 +1669,17 @@ static bool req_change(struct nlmsghdr *n)
 =09=09!(n->nlmsg_flags & NLM_F_EXCL));
 }
=20
+static struct netdev_queue *qdisc_select_dev_queue(struct net_device *dev,
+=09=09=09=09=09=09   struct Qdisc *p,
+=09=09=09=09=09=09   struct tcmsg *tcm)
+{
+=09if (p && p->ops->cl_ops && p->ops->cl_ops->select_queue)
+=09=09return p->ops->cl_ops->select_queue(p, tcm);
+=09if (p)
+=09=09return p->dev_queue;
+=09return netdev_get_tx_queue(dev, 0);
+}
+
 static int __tc_modify_qdisc(struct sk_buff *skb, struct nlmsghdr *n,
 =09=09=09     struct netlink_ext_ack *extack,
 =09=09=09     struct net_device *dev,
@@ -1749,6 +1760,11 @@ static int __tc_modify_qdisc(struct sk_buff *skb, st=
ruct nlmsghdr *n,
 =09=09=09=09=09NL_SET_ERR_MSG(extack, "Ingress cannot graft directly");
 =09=09=09=09=09return -EINVAL;
 =09=09=09=09}
+=09=09=09=09if (q->dev_queue !=3D qdisc_select_dev_queue(dev, p, tcm)) {
+=09=09=09=09=09NL_SET_ERR_MSG(extack,
+=09=09=09=09=09=09       "Cannot move an existing qdisc to a different TX =
queue");
+=09=09=09=09=09return -EINVAL;
+=09=09=09=09}
 =09=09=09=09qdisc_refcount_inc(q);
 =09=09=09=09goto graft;
 =09=09=09} else {
@@ -1832,16 +1848,7 @@ static int __tc_modify_qdisc(struct sk_buff *skb, st=
ruct nlmsghdr *n,
 =09=09=09err =3D -ENOENT;
 =09=09}
 =09} else {
-=09=09struct netdev_queue *dev_queue;
-
-=09=09if (p && p->ops->cl_ops && p->ops->cl_ops->select_queue)
-=09=09=09dev_queue =3D p->ops->cl_ops->select_queue(p, tcm);
-=09=09else if (p)
-=09=09=09dev_queue =3D p->dev_queue;
-=09=09else
-=09=09=09dev_queue =3D netdev_get_tx_queue(dev, 0);
-
-=09=09q =3D qdisc_create(dev, dev_queue, p,
+=09=09q =3D qdisc_create(dev, qdisc_select_dev_queue(dev, p, tcm), p,
 =09=09=09=09 tcm->tcm_parent, tcm->tcm_handle,
 =09=09=09=09 tca, &err, extack);
 =09}
--=20
2.43.0


