Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567309;
	b=RKMGiOQW92Jg24qn9WuA0d2hL56RdnvBc0bnHZpiktfu2IKFYfbqo3qb+zE5NVSQGHcs
	 HnGrXpMzCNEDAXrLdHv2i9yT3FVml3eq7ZNthxzuJQHGnqyE+KKNaPDFbu0YapjIprWDh
	 8HywAvhOyw6D/92TkdQbaf1sha2Wrbeyw9vELzodrq37FMatbTrWKiCTozkUqs+Qd9hQ4
	 CqyDb0b+mkdj0CGPcxFRWru2E0R+k9EGDnpPXiyDAGvQi321MKQPjQnI57aKYP5uEw2UK
	 bMSisF+0m69sQW+t9z3Y/FEn3JppZa33zt4z6ahaXFLRIaOAELPAm6r2zncr/b9UOSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dv2omVN07biPlyqoFkMzDKz5R+lMBzqVi6u/tWj/Ftc=;
	b=UkD2JkLqYhzlTOkOJIr1rZdDDh7wC9E40+GkG+tiDlEn2L+QFghBIOyuu7Mh9BY6D5xZ
	 ZypMqTa4CJ3wrIzRJRlza+pbELPR0FUVjRRQLmtu4NxbtGC3jpFa4Y23rpXaotMJ4jf/8
	 wP1rhGiCwqF7BetFDYbZNkC/OFg7dv3T1dpms2LNvXbCunfFws/9BI/fWgN8XFi9gvzcs
	 XxFAJzkuZWHxu3kgH+VjKp4dAguxIw79uwdKWBsXdJ/qWvEFC9pvACExQAtCglDnzDQ/f
	 LjgsiYmSXkUx4ieeFaHm8JO9+wLHj7Bqj7MwvtPwRv21VBRXAGdewUSoN399RnsWx7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=x+jvTRmG;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873C6606A687
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 18:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 873C6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=x+jvTRmG
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c649bfee7so492814385a.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 10:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798567308; x=1799172108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dv2omVN07biPlyqoFkMzDKz5R+lMBzqVi6u/tWj/Ftc=;
        b=x+jvTRmGr3sv/J/B5Qo4llC4an28CgpZEeKNtUdmX3oNfJCiGF1MSj4oDbDdeJZPLG
         2eYINC9dhKHYgvDpUNEAThwju1MrUPHrh/BggZd8hZWvAoFJfF9CpsBanA1JVvcx7A7s
         gkvYsJB1Cu4DDizy9wfWDpkZc2DqoBj16HYFQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798567308; x=1799172108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dv2omVN07biPlyqoFkMzDKz5R+lMBzqVi6u/tWj/Ftc=;
        b=OeK30M3nIl9yxxjCQBygs8uHPYutNPtvbtXKBG/N4OegnNLK6reTtUXkHLrkKttY+L
         E7ySbvVHECx1KPdtrE+7wHvmJhj0yKzT8qYgCJsEuzB9DzyNdzCnSpiSi5kwPDw4cz2F
         oYD7a4svy0NF5kqNX1ksl96jkblhRf8uXJLz33X5NRrMil5yIkaoSORc94LbauUaNC6H
         BmOKK/MvGiv16yqN0Z0FdXD53aJ/xAOcCCtKQYtbVvCiLMkBhpyj5BLlzWQpKbxcMfYV
         Km+T2j2/Yzd/EAoNvSdEQu5Vnzju2SojHg9qBqW5a35gXmXoPVMk2QFEUM7C8FcW4VEE
         j/1Q==
X-Gm-Message-State: AB4q+uFpPK8mJ0GrCQ8BsYErM0T1FdZ5eoT2rwiYkoTkuzSAWSMnSQeH
	+dSfL4idkcuxEvcCOLOQw/DDlunlENDw3fU8fqRZRkGEL/mQ3j48iu/Kr1Zdi/N3a/Kw3GWwLed
	ON1Q=
X-Gm-Gg: AZFdTZd9EePM50dBxfcqyBrU/7KkndXxdiUEBsC3OkIyeKGvcAK/SchiKNtkSHm+fRA
	S9jamX0pKwxG1cFwOs2Bd8V73neFhpw2zcNfkn/bOns9bw5pKkjKbWX1tGuNOYQ3/ij6qXw6oyC
	8D8XGVOLSrXdYduU+4+eB9LI+M2WMgpPZxocnQ9mu0Tzv4Vu0ydcdJHyNaYMw+e0V+PPLSKZ3OC
	MxaML0AjM9cCuVraxsBlE/gWcNv4nP5F0VWMNhmQg5C6v1N4u7OXeiksSz9WucVrVadw68dBDhe
	hMrN6OiNtwvJJdTZURJxK0OYJNZNjvwFps6NRhdow36GX/NhxmqtpdtG4/eNsHWnPagdNMmRdA8
	8K5xek1qcbW4MvJaGHlMbf7rH0Xr1y7dUl+PXDh08I0fLPq09dnwzVg8/x/prK66f/NNE1e4PEd
	0X75DKrTMDg2CpYxUIslsxPOT0MLerRLAcvzeTC3WvyHC5heT6et2SDtXbc+4N0I3zV5Z3+anan
	83EyohB0XBoNsiPbJo8CKgm64Df7zYwipzc92fYU/mN5AwbhMvtc4xR023oSTgUFn3TbvTZeKND
	N1Z4AU09c6w5CJrJ2dJfU5vZ5LbzY2t634FbjKCcMmkL9jC1d2u2kWuU5ihrq2VT3U9qaZ33ZR6
	48QeBRkkGb5fMqsod84cwyJzxVXKqC7epqN+hjBv5n/9Gg+hls2Rw7/L7prTUdgj5HKMDYrHuoE
	+PdSHBCz5+w09zeTMfAadi
X-Received: by 2002:a05:620a:178f:b0:95d:462a:5d0c with SMTP id af79cd13be357-95d462a60c4mr2349735485a.37.1798567308250;
        Tue, 29 Dec 2026 10:01:48 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdb9sm2352427385a.6.2026.12.29.10.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:01:47 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	stable@vger.kernel.org,
	syzbot+00f5a4ef4bcb8f4d19f1@syzkaller.appspotmail.com,
	Sashiko <sashiko-bot@kernel.org>,
	Kyle Zeng <kylebot@openai.com>
Subject: [PATCH net v2 1/2] net/sched: sch_sfq: serialise perturbation rehash with reset
Date: Tue, 29 Dec 2026 13:01:20 -0500
Message-ID: <SER-QDTR.v2.r0.20261229113907-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-QDTR.v2.r0.20261229113907@mojatatu.com>
References: <SER-QDTR.v2.r0.20261229113907@mojatatu.com>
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

This is a followup of commit 47e8dbb6e763 ("net/sched: do not reset queues
in graft operations") as reported by Sashiko.

The issue:
Since commit 47e8dbb6e763 ("net/sched: do not reset queues in graft
operations") a deleted or replaced qdisc tree keeps its packets until
__qdisc_destroy() resets it, and that reset runs without the root lock. An
sfq in that tree can still have its perturbation timer armed, so
sfq_rehash() and sfq_reset() can run at the same time on the same slot
lists, depth lists and flow ring, corrupting them and freeing skbs that are
still in use.

The Fix:
The timer cannot rely on the root lock here, since the reset holds no root
lock or a different one. Add a private lock taken around the rehash in
sfq_perturbation() and around the dequeue/free loop in sfq_reset(). The
timer still takes the root lock first, so the order is always root lock,
then perturb_lock.

Some context:
The next patch drains the replaced qdisc before unlinking it, but HTB
offload is not covered: htb_graft() unlinks the leaf before qdisc_replace()
purges it under HTB's lock, so the timer can take another txq's root lock
and only perturb_lock serialises the rehash against that reset.
sfq_change()'s limit-shrink sfq_drop() loop does not take perturb_lock;
with HTB offload it is left to the same separate fix as
htb_offload_move_qdisc().

Conditions to recreate the bug:
Boot a KASAN kernel with panic_on_warn=1 and nohz=off. Create a dummy
device, add a TBF root qdisc (rate 100kbit burst 4k limit 100m) and an SFQ
child (perturb 1 flows 1024 divisor 1024 depth 127 limit 100000), queue
40000 UDP datagrams across 1024 destination ports with sendmmsg(), then
busy-wait on the same CPU so the 1s perturb timer expires around `tc qdisc
del dev <dev> root`, and delete the root qdisc. This needs CAP_NET_ADMIN
(root, or netns-local CAP_NET_ADMIN in a user namespace).

Fixes: 47e8dbb6e763 ("net/sched: do not reset queues in graft operations")
Reported-by: syzbot+00f5a4ef4bcb8f4d19f1@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=00f5a4ef4bcb8f4d19f1
Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261030042312.74363-1-kylebot%40openai.com
Link: https://lore.kernel.org/netdev/cover.1795540952.git.kylebot@openai.com/
Link: https://lore.kernel.org/netdev/20261106161455.2412769-1-edumazet@kernel.org/
Cc: stable@vger.kernel.org
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v1 -> v2:
- Explain why the patch is still needed with the second patch: HTB
  offload is not drained by it, and only the private lock serialises the
  rehash against that reset; clarify that sfq_change()'s limit-shrink
  sfq_drop() loop does not take perturb_lock.

 net/sched/sch_sfq.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/sched/sch_sfq.c b/net/sched/sch_sfq.c
index 8bbcfc9e85d9..62241d8b242c 100644
--- a/net/sched/sch_sfq.c
+++ b/net/sched/sch_sfq.c
@@ -134,6 +134,7 @@ struct sfq_sched_data {
 	int		perturb_period;
 	unsigned int	quantum;	/* Allotment per round: MUST BE >= MTU */
 	struct timer_list perturb_timer;
+	spinlock_t	perturb_lock;	/* serialises rehash and reset */
 	struct Qdisc	*sch;
 };
 
@@ -519,10 +520,14 @@ sfq_dequeue(struct Qdisc *sch)
 static void
 sfq_reset(struct Qdisc *sch)
 {
+	struct sfq_sched_data *q = qdisc_priv(sch);
 	struct sk_buff *skb;
 
+	/* A detached sfq can be reset without its root lock held. */
+	spin_lock_bh(&q->perturb_lock);
 	while ((skb = sfq_dequeue(sch)) != NULL)
 		rtnl_kfree_skbs(skb, skb);
+	spin_unlock_bh(&q->perturb_lock);
 }
 
 /*
@@ -613,9 +618,11 @@ static void sfq_perturbation(struct timer_list *t)
 	rcu_read_lock();
 	root_lock = qdisc_lock(qdisc_root_sleeping(sch));
 	spin_lock(root_lock);
+	spin_lock(&q->perturb_lock);
 	q->perturbation = nkey;
 	if (!q->filter_list && q->tail)
 		sfq_rehash(sch);
+	spin_unlock(&q->perturb_lock);
 	spin_unlock(root_lock);
 
 	/* q->perturb_period can change under us from
@@ -787,6 +794,7 @@ static int sfq_init(struct Qdisc *sch, struct nlattr *opt,
 	int err;
 
 	q->sch = sch;
+	spin_lock_init(&q->perturb_lock);
 	timer_setup(&q->perturb_timer, sfq_perturbation, TIMER_DEFERRABLE);
 
 	err = tcf_block_get(&q->block, &q->filter_list, sch, extack);
-- 
2.43.0

