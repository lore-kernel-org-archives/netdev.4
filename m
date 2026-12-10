Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890290;
	b=ZcxHiPUHIQI17Jj/SFzPPNB2QR4uSR9K2eF+oeIB8gtiv/ILof9nf2g5zazR9EKX72po
	 TTPTT+OETOT6j58iQ2KoM0+mJNcbabrVhvaN96mX2mPdaEpjhdipfJty4tp8T3RT+xWeD
	 bODs0gPtj0M1OwosKMu5KdQfwJrIHlRXdPhyq/8nPX4tdLcYmKmHzywmZ3hLcqicEpvVy
	 GVzqc4RLIE0B9KoMkQ/U2/8wSOagcBJSjpwlxKdz7eUpwBRZieP+TkA9hOJtqYrxLymZs
	 dHeNhFeeTkjgWNhSqmuX2QVMXQpReVZESs+OLUFNIKbJjuXJAwq1W+rwOqqNovJtL3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=41Q5dmSNxqQEQPwXjL9vxhe4l+6D0Xf1ahiSVjbhpb0=;
	b=uDyaJL2DelW1u723BV1nTTeHOuvsaPq2iiopGy8tFxUWMdaKficTBWfEbVjr8ZJl8CGq
	 FqrTth8qKi76TVaxHgsq1hSsSZyTmFDlM+Ec59T0Eib7QGobDbBnK6x1+FG1HiWoIT4o+
	 Pa7ys/xEFplmBhBjIGL9ffykoinyp7aq0t8FxcAkZg9lISDGvCmP+ziOLcbNLnxJe+kUW
	 NZ81jj+0AuBVajV1jQOSNUyHRJUZhTHRKWkiRogc4dD/VveUmyjsKsL3Y8edTaLM28Q1F
	 oWYv3VYMsusGWKtp7t8VO7MwMxK9hUbeO9P1JFOxai9Ls2xIOPcO+Wn2frVfNjd47Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=qB448RjC;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E107B606A330
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E107B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=qB448RjC
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f02c224215so489482e0c.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796890289; x=1797495089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=41Q5dmSNxqQEQPwXjL9vxhe4l+6D0Xf1ahiSVjbhpb0=;
        b=qB448RjC/h+x0jHq+JR4ktLJ6+kPQfh1jLdcC7Cpj1EzexpoFCGF/+Ogt7c7LMZfLl
         dHsB/xPOlCBu2a7UHR7j9Bq/YBUDAHGJZmuhuLhEs+qUviBVcwGN8BnLOEUFTmlMm/oj
         AuACNA2pJ12IAEnANMbcz3qnEBhAZ/AV2Xqzw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890289; x=1797495089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=41Q5dmSNxqQEQPwXjL9vxhe4l+6D0Xf1ahiSVjbhpb0=;
        b=fBNtbDDvK6FrFSU8XCbwzwfroXfFPiIcEBCG+L5ORuC38G+pddR7KjYq1vRn9yW1ay
         FBnLMJjK0ndcCDhJEzvMt7wAvW+thl46qaGkj2VgrgzFb4dDh/2xPx1PrVGHLOhA8WGS
         UMre9Mi4upywY2wo8E17p8IeCUD1BflJDyzC/unIZBFAPqlJgELFDp91y9ELau43ADrU
         GcqHMZNtdWhKJGqkz/J2C1CqknuUmSYLEfS1sVFjU7ld6GYMZPkSRPrH81EFqEunmVg/
         k1mvRhqP/zrDG1tJ669IrhRESGLPy9vxW7jYuudvzPfvjPSWi6LTAuhcK9LB3dlcxB5/
         0zug==
X-Gm-Message-State: AB4q+uGuamQi6KS76If+m/kCzZ2BBo8CIRT/Aopy+qoKdD1HGans6Brj
	3en/fGZ5HH9pbePmipq8xXCHUVmmVf5CW3mcS3Thd0HL+MA6D/Nod8bPZLaKIsse2V7KIoHFCJE
	6KW0x1A==
X-Gm-Gg: AZFdTZfdXHr9uJoX9fnYrYvWcEfpSA9jP6zwLJoF7iDjJKFCX1KfuPwkPvyH69t1MRp
	eFBgI5AIszPUnHAsfvf812W8u63LpmGZowI4KQvKvmQ4DgbMeRlR9XW21lgYAAuBROzjTiZjxir
	uxsXX7Ee65lssVgLRYVRsmgPQxlzFvtLgXs5vEpbH2Ig4LGrUP7mQIwgIfL7n5NzfdwQQfhlRQl
	Gu6ffkJSiKjhff1ZYgRnB03gpKMXfx/TH2DrUJZqea+Nejl1vQNYxVgRKB6mp461ioTZyL1g7Yh
	BDFHHLnDjW4+MPRnlkMMt+0TuHj4LeI5PWb1LnPZPUMhLATKTq5LrogCc6soD//jR5y+N+j9yse
	YuZd3yqG2tsR7O1A32Z4CdBK/TK3o2L/N8ZnAlCZ5Gz6juYFUNUym+kiy6eYdqFQvQBzLzOraY9
	uZXABRh6Y5RbKUdUS99680FkEbOMcwTfrStUlYw7zbijx2M72px3S0Yl1cPYPYSWHsXF/h433tc
	FhfEdWl+gP72MIRS6fgLxOMltz6194jZ3238qTphidO3bRRDJGd8dlk4Bkm9oZo1SIvqaiHn2hz
	Ht4T2Z+l694xamQHTllQRNxR8VYK9ChuUJzSrQbQ4UvB6f6HkQBr4Y9mL3lT/ODhdW8kB8WCJap
	6r9HOxncgAk3cox20U2OdkY6B4AVocNxLVYf4uwF7l/YmLvCbEKVfsXmxO+D27mlJ2gnC1hlwnh
	JBoqGno/I+RWau2fvrgXikQTn6A/fQk5qyihqbOIYCopGU2RboYZb6m8an+aT72/s=
X-Received: by 2002:a05:6122:10c6:b0:5f0:4284:c9f2 with SMTP id 71dfb90a1353d-5f05c1d2e03mr662713e0c.20.1796890288797;
        Thu, 10 Dec 2026 00:11:28 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f05304addfsm1762188e0c.8.2026.12.10.00.11.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:11:27 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shawnq1@163.com,
	victor@mojatatu.com
Subject: [PATCH net-next 2/8] net/sched: unbind class filters only after a successful delete
Date: Thu, 10 Dec 2026 03:10:57 -0500
Message-ID: <SER-FAOP.v1.r0.20261209135118-2@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v1.r0.20261209135118@mojatatu.com>
References: <SER-FAOP.v1.r0.20261209135118@mojatatu.com>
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

Reported by shaos <shawnq1@163.com> with a reproducer, which was verified
in our test environment.

The issue:
__tc_ctl_tclass() runs the reverse-binding walk after tclass_del_notify()
without checking whether the class was deleted. When the delete fails
because a filter still references the class, the binding is cleared
anyway: the filter keeps its configuration but no longer pins the class,
and an identical delete retry then succeeds.

The Fix:
Report the deletion through an out-parameter and run the walk only when
the class was actually deleted. tclass_del_notify() can also fail while
sending the notification after a successful delete, so its return value
alone does not answer the question.

Conditions to recreate the bug:
Add an HTB qdisc, a class 1:1 under it, and a basic filter attached to
that class's own filter block (parent 1:1) with classid 1:1; a filter
attached at the qdisc root is not reached by the reverse-binding walk,
which only visits class blocks. The first RTM_DELTCLASS of the class
fails with -EBUSY and the class and filter stay. Repeat the identical
delete: it now succeeds and removes the class that the filter still
referenced when the first request failed. Needs CAP_NET_ADMIN in the
qdisc's network namespace; unshare -Urn is enough.

Fixes: 07d79fc7d94e ("net_sched: add reverse binding for tc class")
Reported-by: shaos <shawnq1@163.com>
Link: https://lore.kernel.org/netdev/20261022144827.67604-1-shawnq1@163.com/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 net/sched/sch_api.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
index ed2679d35107..e08d3a896564 100644
--- a/net/sched/sch_api.c
+++ b/net/sched/sch_api.c
@@ -2138,12 +2138,14 @@ static int tclass_del_notify(struct net *net,
 			     const struct Qdisc_class_ops *cops,
 			     struct sk_buff *oskb, struct nlmsghdr *n,
 			     struct Qdisc *q, unsigned long cl,
-			     struct netlink_ext_ack *extack)
+			     struct netlink_ext_ack *extack, bool *deleted)
 {
 	u32 portid = oskb ? NETLINK_CB(oskb).portid : 0;
 	struct sk_buff *skb = NULL;
 	int err = 0;
 
+	*deleted = false;
+
 	if (!cops->delete)
 		return -EOPNOTSUPP;
 
@@ -2165,6 +2167,7 @@ static int tclass_del_notify(struct net *net,
 		kfree_skb(skb);
 		return err;
 	}
+	*deleted = true;
 
 	err = rtnetlink_maybe_send(skb, net, portid, RTNLGRP_TC,
 				   n->nlmsg_flags & NLM_F_ECHO);
@@ -2347,11 +2350,16 @@ static int __tc_ctl_tclass(struct sk_buff *skb, struct nlmsghdr *n,
 			if (n->nlmsg_flags & NLM_F_EXCL)
 				goto out;
 			break;
-		case RTM_DELTCLASS:
-			err = tclass_del_notify(net, cops, skb, n, q, cl, extack);
-			/* Unbind the class with flilters with 0 */
-			tc_bind_tclass(q, portid, clid, 0);
+		case RTM_DELTCLASS: {
+			bool deleted;
+
+			err = tclass_del_notify(net, cops, skb, n, q, cl,
+						extack, &deleted);
+			/* Unbind the filters only once the class is gone */
+			if (deleted)
+				tc_bind_tclass(q, portid, clid, 0);
 			goto out;
+		}
 		case RTM_GETTCLASS:
 			err = tclass_get_notify(net, skb, n, q, cl, extack);
 			goto out;
-- 
2.43.0

