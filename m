Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330669;
	b=m8nNH2PBv9oek2Uq4rPzwiTofQJTfQ3mxYQZcLW05r+LOY5wqUlrIdImtsFsucFPbZjO
	 BFF35gk3FXS1nszj/AXYfUKiwp+JYSYaCg4M9z3supx5KsfiOFBouFWeu709sY/e2Gjny
	 WzWN/Yuc7IvbZcfTTTCUhYF16g96kIijblhORtxJNMHYsWaEUZP2z85FkG0F2wPkSpUjR
	 pJ2pJt5M6zKEXRIXY7H6tRXOlo+OlN6DmAOiHNgIUwvfwDbKe2W1wDgNRs+RDtKaOKek4
	 ZgOdkPOBNsCZShvwv+/dZ7NF0BAK5SYjXQm/Tqe3ZBLjIqK2L5h4kB+Cz7xg7xkItbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XO7Qw6kHUV9bfbI9RI19BbpKlYeBkzrynp+HxslCt+U=;
	b=OXXbA9q/aJy4fide7csOResQXh/vca8KwrSN4tu9oExlPOOighXZAcvI5XlOVhNlEV+b
	 RCXWKKKqE9eh3XzBdEVDSQyAlUUf3cnqJi2RNblVPY7IqrQafov4P0smKiKuI3UWzcuKe
	 JOWcz9rq4SE0auiRTk97NWyXPxSjmlHPBBr05N31R2RlM5hmZufSeHw5Gexw+AZEiFR62
	 NU06BUG5oWkqHLh92ztAY8YFvpuaklTLr3w36IOyGfuhNXaMdY9LYZ2NnGATclXH75U02
	 5a0HZLhts4xOUhlr7R3B61nzInw07WNiycroiS9agavC9/taZO/XxV9/v1PcBy2ioaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=fx101BtP;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB06606A33C
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB06606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=fx101BtP
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c95320a9fso67268085a.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797330668; x=1797935468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XO7Qw6kHUV9bfbI9RI19BbpKlYeBkzrynp+HxslCt+U=;
        b=fx101BtPTOEgT3qGEo9wihCMrv5CxDMxNrD1GVW6SGVVhPi5I1M1F29A/BR5RMa+qx
         JrWUkVtM5v32MLcxBuL9WIRJDKhU/yL5seBShu2zAHmtp6zFzEis7ffMKudX17UEEiDO
         sbOg87CsXlLerzGd4TRCTT/ChbrW2gXqV/V6Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330668; x=1797935468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XO7Qw6kHUV9bfbI9RI19BbpKlYeBkzrynp+HxslCt+U=;
        b=Ix4JyzVbdcm1hhQvAdObtEpzP0Ve7aBis7uJYO1eSddE/UB/JcXe1ub79TMM1Hhlwl
         5Hc7fJZu94Tp6nbxeckjEkXnCNtyNVgde4Y7BJCQvL0PQE5iTf3OUXg619hdML3anM3M
         96IR562FcYLpoisEAly9XtI4bXwQs7pfsGp6eXvAZM9Xv8jtEvibbsBBQrk+vlBre2ys
         fH23gudwOzFn2upHm5VAngekfjIqsgvXmnuyluXv3TQju0aNGT6kpNogxeVshl3bTJWG
         uQLMh2MauHOBSSy34wwCWverX/OlKWjhI3iHJoZ/br3DiXvOTIYhHhr+ExvX4GS16In1
         LVKg==
X-Gm-Message-State: APuU4Z93OjGEt1H4zHj61lhmakoCodglDmqjLhVNtS6gKR9n1QJVavlJ
	nmVDVplWXnxYEe7jmBuKQSc4+Suofbfj0I766mWVtnTgQD4coHfutUcJ1/RO2Y9uXJMuePv3L3j
	TDVvdbA==
X-Gm-Gg: AZFdTZe+yroHN5ji7JWPrEd6AWDcBnQZvENb/Eti8+Va35jVfncqncSZk07yqN1ZFcb
	b4k7auQIWsk5zTb0qkYSLNS6Hd/1Pajvj7A/EEAXsZJmiwetX8gOFF83FG3+7KFnNe6fkYZESL9
	gFU+0WUy/uQgWz86nw7dR4rzrLr9o1pWZ+aqfz9O83jWjOk8hQ4+HpV8R7Uq9R/C3yaE72Qp487
	DAKzsxy+KGLdXsndpbs/cDLebDr4RRfBskfqCs9dXfbkAv99t/xX8V11myiYImGDrUn9ikZijlK
	S2mQS22RN8ORz1jY2/cNwoleoQqpWYkwxFbxJm56glwa5CEg38bThya9WikAGps68lK3g/nZ6ko
	QcMHUQkeTaPQ/45K+RwGdWINuqIhshfEDpeh2W5kSik8ZlJc6OCK6GKMgFtTWuh/pnshN8fHn1m
	sS0h26eLIhvEwJAvAFNvFikR2ZFKf8FegtqPzhtuH0UaV5jxtrUycA6UxJOnqqOFemRoVlHvDda
	IQ2aaNk/vULvhwmo4Bp+38VhcEjOS6suFwjaq9LmlBcFi91jD/E5iImz0dR45yusBtQipJKcfvu
	tln3aNOFfsUrPnFPxuf37MxuAihGw0D1faIZaV3eEBtH4cLpkwq9KEOYaeVWghe3aD9vkE3h/HP
	rkeM2cQ87TA+1V31nDNR9BV1/SR2urH6GHtVZ0TAbsNd2vx4rgqcObhMVAqtyJVTw99p2C15RLh
	8=
X-Received: by 2002:a05:620a:c44:b0:94c:9f1a:ccbf with SMTP id af79cd13be357-94cae950c61mr293136285a.34.1797330668365;
        Tue, 15 Dec 2026 02:31:08 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2f21fdbsm84361185a.33.2026.12.15.02.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:31:05 -0800 (PST)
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
Subject: [PATCH net-next v2 2/8] net/sched: unbind class filters only after a successful delete
Date: Tue, 15 Dec 2026 05:30:22 -0500
Message-ID: <SER-FAOP.v2.r0.20261215052557-2@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v2.r0.20261215052557@mojatatu.com>
References: <SER-FAOP.v2.r0.20261215052557@mojatatu.com>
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
v1 -> v2:
  - Report the class delete as successful once the class is actually gone;
    the notification send is best-effort, so a failed notification no longer
    makes a completed delete look like a failed request. (Mirror image of the
    bug this patch fixes: state changed, error returned.)
 net/sched/sch_api.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
index f36c41224bcc..68c6d8e1b776 100644
--- a/net/sched/sch_api.c
+++ b/net/sched/sch_api.c
@@ -2133,12 +2133,14 @@ static int tclass_del_notify(struct net *net,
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
 
@@ -2160,10 +2162,12 @@ static int tclass_del_notify(struct net *net,
 		kfree_skb(skb);
 		return err;
 	}
+	*deleted = true;
 
 	err = rtnetlink_maybe_send(skb, net, portid, RTNLGRP_TC,
 				   n->nlmsg_flags & NLM_F_ECHO);
-	return err;
+	/* The delete is done; the notification is best-effort. */
+	return *deleted ? 0 : err;
 }
 
 #ifdef CONFIG_NET_CLS
@@ -2342,11 +2346,16 @@ static int __tc_ctl_tclass(struct sk_buff *skb, struct nlmsghdr *n,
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

