Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893168;
	b=BrAwqLH2LXH22D5Xkpm+uHUoxLYh77lecP7AJ/nlh9s81z3dU88Q8tCW58+U8ALWj4gx
	 tA/inxXFgdadXv4gNc3PjNJg6I69aqRKouyK8iKyF0ATQJD1zmAFxCByPm80J7eiBhZA+
	 btILi0ITNRpxdmoTdF19ZZMcaDV3i9y+MO+iYRNRmQ45uYulxzPdy3zX3bdszT2ch2qBr
	 N5kDApCC60hWuh4ETutXdFtEmPu2+xfa3DeEqNgxT21VaXwiOXClI1rHmiwdm2IzV1JRW
	 RorkHPGIQqy+vyiVjvmQjqd7iY/yeSw0HZWL6rlIud3al/RnuZ9Rwyk0CZfj8WVWG/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=41Q5dmSNxqQEQPwXjL9vxhe4l+6D0Xf1ahiSVjbhpb0=;
	b=1wmwrv4mmcs67C5zSgFB/poWy+NHTee+mJOe7lnUyNd3UTAMLMpTJki9aGDb4zXDUZLn
	 6v6LFiKQXy5Cd39XnAb47y57ZnHzh+Vf2eDOt6q/jb9qNhvzAsrmW8iIatnvKUuu/MJSJ
	 MQwDPBKIii6++M6BztkqBJMMoAUzOySuiSDCo2x1jCot3s7L81i0eKtyVD4MpwUZcEH+D
	 ZS9dXL1XFxju0RSo4awtTN+dhQmaoYySuJ1gKJ9HFB0J3B6frRoIrsChjpts44gOnETuf
	 wTk5KoVJNeES4N45qNCTFR7ztKFMYeFgKMZP7YgQ5QWSimLsZRxZq+LuP1unN7l/erQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="ZfcF/T/F";
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBFB606A691
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EBFB606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ZfcF/T/F
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f02470d653so109407e0c.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796893167; x=1797497967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=41Q5dmSNxqQEQPwXjL9vxhe4l+6D0Xf1ahiSVjbhpb0=;
        b=ZfcF/T/F+96AvXO/sscmqzEte2LHr/l/C5iTI71d4j5L8S4/Q6ZQsX5Qj6fzTdQjEC
         wDUM0gniwPjCehrd6lJpPve8rWYDPXZSZ70t2bMxhViZfdxEfvWloVhudGVtZNkHqOLP
         /z6Grkea3ga1o7unrjEJyE7al6ITgJ/mEc1Co=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893167; x=1797497967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=41Q5dmSNxqQEQPwXjL9vxhe4l+6D0Xf1ahiSVjbhpb0=;
        b=PrYi3p1ScdRnZihgiREH/Y9VefU0YPWq60oDIRunwXQEbR1Az1EnYRQOjQwkBDq07x
         K1BnYqwEgsr/4nfYBplqYEFreYnBt69IeFHcSQJcP1K6ofI5ifIGGixFRf5oa/Ld6sAd
         FIKhWciO99Hd0S56E3C678l5IqTIIIWAe5Fk37YqxRRiZy2hBXG5HGJmU5C++LWBol3a
         DOr6btIt+MC83QMp7noF/JKoHebN1SmlkFscVzkDuus26agZ0K7eRrU8SXcmuKEL32Eq
         CO7sMVLNUjRKR+bJacXWNc3GLorLsmzLVpKlIv8+lRPuRmxiTeuo4LQW0UZ1wLdwZEWR
         af9A==
X-Gm-Message-State: AB4q+uFdg4ttOBPiplQYSp3bPmueae7rCuex7jvJjyBEAG9zCtcbM0i5
	tzySl2wx8CTs1L9ZUh1hOYaUXCYD3+QUtsQOtK6WCIcNZLDmISROe76J3SfQKDRjdZwVTPgXpBe
	+eDO3oA==
X-Gm-Gg: AZFdTZcMnl/wxxykavJguMcBXZNAXka6U+zMRr2UT9oh8AYQZLR+wG2dMudzafnB2lB
	/Br8NOeWPRsWRk30eicG4mMYnNKTKEy7pYd9gSvjq1LJpXKK3VnDbOWjPTE01hgcdqGX4uRvTRj
	fWTG6J8x2XCBVY0sIG4NLLhYdwuC7OS8qimKtO3348vqiHqZXHO6AdSWZgCzSj2/b3+mkKEDjJJ
	JdfM1pSlUE0moUwUHYgPOfkVIyiIQRdhXG186CyP84ui8ih6Yd+eEZTzt32VkxGSksOdZZ/ml8f
	gEtToldj9Mz35qmVEJuB9dw436gPdSyBoeGyxZWbfc3aLiFgccm9yrcg5bXAPDu2+cRGgig2tN/
	1BtreQUHfjaBfkqjcLGHb5/MRhM1YJWS5L2ZOv1opS6b5heGVXYl2RN0oubjFInJ4fHWZ5FMf5X
	0FNH07gtzDh7JkowXFmjLTvUEeLlp8ArnnjL1RUsaxbCd0t81G18jzN0D3Kz/4PCo3axTypJM2v
	H4bpRN1yACBCIMysaQP0VZv8Va2RSUUvrMeH2HUdxIcLKvpx+vAf2QfPzZuXri0q769d9Wpc/ZI
	FnKa0s1mOZw70KZs8axoMK2LOSJBHocvCPw1vO1po/jV2Pep899ohWUHjxJBnILUKQBZLsa6Ut4
	QqwwYmyfhljMD3gRje3fX9+PLLn7BPGn8EXKGKBA4WqaIk771ijocWQehanYB3gKOVD0u8FiUZB
	Wj8DsKpuNk9GKJRDH6m1cC/N3KIdYyKClwQg7I7rImGKoWxQsGiBz43aaXhJYptYeZZtjSaQWEh
	8w3k1PHjInk
X-Received: by 2002:a05:6122:32cb:b0:5f0:4e65:6b14 with SMTP id 71dfb90a1353d-5f05329e018mr2353581e0c.5.1796893167500;
        Thu, 10 Dec 2026 00:59:27 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f052e28b27sm1837441e0c.0.2026.12.10.00.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:59:26 -0800 (PST)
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
Subject: [PATCH net-next 2/8 repost1] net/sched: unbind class filters only after a successful delete
Date: Thu, 10 Dec 2026 03:58:37 -0500
Message-ID: <SER-FAOP.v1.r1.20261210035509-2@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v1.r1.20261210035509@mojatatu.com>
References: <SER-FAOP.v1.r1.20261210035509@mojatatu.com>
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

