Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631422;
	b=XS/EE5KQC2T3HqFM4Az6hO5U1NE5CtGa12817bhxs7DcAcW4DHVBcQ2HNNOnXCirVwPU
	 Wab0yOYxMHYkgiPb/LaaWWHnDFHhGohE1uRerYpiU3G7+X9sc7QfAKiSu7qcQ+yn6TtiO
	 O/1lCHRztLz13/0laSQt5beKUEaiFL0NWAhPdPxZUmKrX64d0NrB7rVcGEHBxx0l22tN5
	 9t/Xfo/pcT2XVvpqqsWiBF7G2JwIr1BSN7LRZkzfYYa+XOYojmqs8BjobE8/P8Yw1jyZc
	 lkOXEOx+jD5+SRBZCsDDQwlb5SGwRQeD4aDEAcpIOOKzxCtuAiyUxdAErQV2QVKj7Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=a9aCR/UWgqRFr2aq7lVmL3UHszjCxgAKY/DL+JJ0+Zw=;
	b=mq5Nzydzb4jCSmXJsjIjw8lQ338PCqrv09vsj5NHmHjbeAmNc5oeNWrs+lbxc+KT78t9
	 o8uMt4YV0153u/YpHX9Ellvxp0bYxFIZCieKU6V4cTB/ruL2xiBQge5i6HgV6ri5sKBeO
	 LOura3nMvvcKF0oh+wtIP8l2uLw9UvnzE3sWEjx1BffEL2nwr2/ScMhL1N5H/QzPV97cy
	 9fzjMcqsKX6ROiWRdCqtNtJnXLS8C/wE1+XdPXyGrqvmR9DR7RYbT0cList67CtkEdRDp
	 +e4uROniANMn11lC+w7vOk+74ujUw3IOrhhWZjOBOvCViBqsX7GicHc/YAma0p8BiUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFYTP+lT;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D714606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 11:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D714606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFYTP+lT
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7470ce351so66391825ad.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 03:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798631421; x=1799236221; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a9aCR/UWgqRFr2aq7lVmL3UHszjCxgAKY/DL+JJ0+Zw=;
        b=WFYTP+lT+onLLh3sykM35/11RW/fm/t0oizQc0VEbGPoVN9SQ/TxTTk7d0DJAS9m1t
         uXZT1GRZeW44tXLxrRXEZ2vBlnXJYyciuZavmoqUPTUGfdQROK6sOlyFUJNzpdliYfki
         /sf/ckrD1vkfP2TMvTYIj+s68wUOUgih7UW2/9jqdAw4kM5ossEXlP6egZ9KLzVdDQau
         jBJCuAuTAGlAmfVRKgdEp+xu9BABZn3dk0fXhkEnCkuR+tQ4iAor+7S3HUsDEaKpDZwC
         3glXVyk6mLd6yFA481jFykYe7V4W5OTqfctYe/wRGH1iPWKgQw3v9G/iA1lrl3a296H1
         cJPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798631421; x=1799236221;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a9aCR/UWgqRFr2aq7lVmL3UHszjCxgAKY/DL+JJ0+Zw=;
        b=umCbnjBcEm2O3VRcXlyXDXFqXbAgMK/bZgz1EBjjVaJVMctMOTPDjNpoJPdjr41i8O
         hyxgPQqkX/ojrayNpm34raQJFtTZidwqarvUZcmw07C8P5NVZ3OVtq0GmBNtq+d+AI4o
         +0mt2OHQg6hE9MNb5KrB55zCftvWnLJvOOuNVTrorrmA6leBuafs9nSA6IwbeGGfLdck
         2oMuF/CDNPuIYQ/FDiB6GcgMlLPNgS/15StTnYy3a0nFkkHTZiHR26j35esZ5W8Kt2w1
         DDIZ8zFLs9KPlfO03tBDfNytEiHRHvytIkI/ZABJ/kRd3Q8/pT+eFZQGM0T9UGAMOl44
         eQGQ==
X-Forwarded-Encrypted: i=1; AL+hErGt9JL8/wWrPgsJTFEcIRhUjBtgxCEbDl67+LMXoY+3E6SEXjszW0PenwrwI+Grw/PuT+6yw0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uF807eOAH6SJVbD4WbpUN3QW4p9ZHwoQMkO4hztJtr+UUXKQxyH
	U01q7RK4v+lvhJwYRfbjjeVgSz4OVZ71NbsOxxDIoe57O6zQn3mNT6i0SL9sKNnOfKs=
X-Gm-Gg: AZFdTZdXUNiGxA+ClHyOfVs3RuGkxoAvWlG0hsIUuD/6cebCC+JNCcRFBVXyf32uz+X
	lzbeuxi8ddLGZCPIs0iCaRiXwFE3P7kVMd+WfSkPi92aRs9J99FegXnTwG3rdzSIOWysqUpkTHH
	4yVLLqD+FLVkP3ZbIj3zqA/Ms8+27DTxrCJyQ2efyNhXT497IHk2zvL8i8qZRUuDseinfcWsZ5K
	h7QFksRrg4XRZ83CcC2TlHrXa0cul8z8rDpA0F3EwGFSQ+jftDT/AqubvchL1amlSU7DE9siqPX
	9lb9x/60CKrWzVtjnpqBWj76uIiskzI55ISaqFbmqIun4oZSz7CtR0x1gz0S9H9mjJ6uc3g+I6C
	/IivlcDdBF2EFzVQ9z0+50lENZmjBONwJEOTLsngRoVCzgPUZLyvak+8EIp2heyvPMI/3ASp9It
	QGySdTkbn8DOcYxQg3vVOnn48CcJEiVkWiovTwYGrma9u3/pLEernDaz8vnqrkaYuhYjslM7Fge
	lglMnyFhReU6AZrGodkI6aN/qIgKniywJZcuKE7Nrb5097/Xb+Hatu/VZ558bKo2ao51Tb+yOGs
	Un4IRJWqWZ0H3UhL6c71YarWEqUoRMKJkBYYrnFToKud2nyhSNabnGCmLJ2WA3QC7fvod87TahH
	bSA==
X-Received: by 2002:a17:903:943:b0:2f5:317:6712 with SMTP id d9443c01a7336-2f77210dabemr228153045ad.7.1798631420963;
        Wed, 30 Dec 2026 03:50:20 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm219714565ad.70.2026.12.30.03.50.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:50:20 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
Subject: [PATCH net v3] net/sched: cls_u32: fix hnode lifetime in u32_change
Date: Wed, 30 Dec 2026 11:49:42 +0000
Message-ID: <53228d822e114ac9ae349eb9a4271c74@kernelpatch.local>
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

u32_change() can drop RTNL while loading an action module. A
concurrent RTM_DELTFILTER can then remove the hnode that u32_change()
is using, leaving the error cleanup with a stale pointer.

Non-root hnodes are removable through u32_delete(), so pin them before
any path that can reach erridr and drop the reference on success and
failure. Root hnodes cannot be removed through u32_delete(), but only
the current tcf_proto's root is protected by the caller's tcf_proto
reference. Reject root hnodes owned by another tcf_proto during hash
table lookup.

The issue was identified during code review and reproduced in QEMU
with a test-only delay in module loading. During the window, deleting
the hnode exposed the stale-pointer access in u32_change(). With this
change, the concurrent hnode deletion is rejected with -EBUSY and the
foreign root lookup fails with -EINVAL.

Fixes: e7614370d6f0 ("net_sched: use idr to allocate u32 filter handles")
Signed-off-by: zhuorao yang <alex000young@gmail.com>
---
Changes in v3:
- Reject root hnodes owned by another tcf_proto.
- Keep the non-root hnode reference and balance it on all paths.
- Update the commit message and include the QEMU reproduction details.
- Link to v2: https://lore.kernel.org/all/35c80f3904444a06a38170d715c25878@ke=
rnelpatch.local/
- Link to v1: https://lore.kernel.org/all/20261201075058.64049-1-alex000young=
@gmail.com/

 net/sched/cls_u32.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
index 2c1dd926f6c0c..358c6b6601c8a 100644
--- a/net/sched/cls_u32.c
+++ b/net/sched/cls_u32.c
@@ -304,7 +304,7 @@ static void *u32_get(struct tcf_proto *tp, u32 handle)
 	else
 		ht =3D u32_lookup_ht(tp_c, TC_U32_HTID(handle));
=20
-	if (!ht)
+	if (!ht || (ht->is_root && ht !=3D rtnl_dereference(tp->root)))
 		return NULL;
=20
 	if (TC_U32_KEY(handle) =3D=3D 0)
@@ -903,6 +903,7 @@ static int u32_change(struct net *net, struct sk_buff *in=
_skb,
 	struct nlattr *tb[TCA_U32_MAX + 1];
 	u32 htid, userflags =3D 0;
 	size_t sel_size;
+	bool pin_ht =3D false;
 	int err;
=20
 	if (!opt) {
@@ -1043,7 +1044,8 @@ static int u32_change(struct net *net, struct sk_buff *=
in_skb,
 			htid =3D ht->handle;
 		} else {
 			ht =3D u32_lookup_ht(tp->data, TC_U32_HTID(htid));
-			if (!ht) {
+			if (!ht ||
+			    (ht->is_root && ht !=3D rtnl_dereference(tp->root))) {
 				NL_SET_ERR_MSG_MOD(extack, "Specified hash table not found");
 				return -EINVAL;
 			}
@@ -1119,6 +1121,14 @@ static int u32_change(struct net *net, struct sk_buff =
*in_skb,
 			return u32_kid_extack(err, extack);
 	}
=20
+	/* Non-root hash tables can be removed by RTM_DELTFILTER while
+	 * u32_set_parms() drops RTNL to load an action module.
+	 */
+	if (!ht->is_root) {
+		refcount_inc(&ht->refcnt);
+		pin_ht =3D true;
+	}
+
 	if (tb[TCA_U32_SEL] =3D=3D NULL) {
 		NL_SET_ERR_MSG_MOD(extack, "Selector not specified");
 		err =3D -EINVAL;
@@ -1213,6 +1223,8 @@ static int u32_change(struct net *net, struct sk_buff *=
in_skb,
 		rcu_assign_pointer(*ins, n);
 		tp_c->knodes++;
 		*arg =3D n;
+		if (pin_ht)
+			refcount_dec(&ht->refcnt);
 		return 0;
 	}
=20
@@ -1235,6 +1247,8 @@ static int u32_change(struct net *net, struct sk_buff *=
in_skb,
 	kfree(n);
 erridr:
 	idr_remove(&ht->handle_idr, handle);
+	if (pin_ht)
+		refcount_dec(&ht->refcnt);
 	return err;
 }
=20
--=20
2.56.0
