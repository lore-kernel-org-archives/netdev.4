Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145118;
	b=gCGGCXlWZeTqiVD0Q2FCLehzfpIkmO7QyFw7BtpZvvs3oueAplkd7fxrEr5krjGGKKFI
	 j41bYP538/ekgluPR3zimxhXrnRpEKF7bNC3tdbYJhE77idsHyfu6CRPAbMu5STc7kYIO
	 qoIlI4/RP8SvrutlloyIEqQj+y/7WWQF4/66jevF/EX4ID9+eJ9rKNU/yjz0MCk++lMid
	 yv8yKFjD26dolj0SHHjacJeelR6pBRA3gudy9mK+LzYE/x0mDSJvAHx9DBIi2e0TG978W
	 ZKsIpVVG4zvnFYCBpzGj5CTjuJeIJ7e2x8aUuD4sSqnQKfyhbDh7aHYsmZ+NIyt9PBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MslYzo3DeDkIZ7WedXYbz6/mdpAs33NV9aabV/YyJPo=;
	b=IKpkUDlfoekIG4gNEZYKgKGRW9iLNkJzBWOHzoZhz3n/vtrFPCfQ7dlKsi0cIB1MWtIP
	 /5iye6PT8K4LIokDnOfxzil0Lg5KgK6b/1c4Drt99Bp2v2Nyp8QTDV4FO91n5OwkXOpcM
	 FHXKRT3H56z9V30ug8+rLhdZOon+ZYK4rYpAXYkHVIFB+zk0vU7I73KdGD4f/UDHRloP/
	 0HcClg7xh9Uz2YZ00jiyZB6Cu775GTZdwRsps8YPcwIyFtNa9jD+mbA8dVLoWMrYxBgwz
	 fn5TPCqrjO5kKPhaObsHNLdn4838IAPqY/Ddd8d/QjtbG8LKaok1rMWrjfeQLwXG+mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=pIrVlZXq;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1AD606A322
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 20:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA1AD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=pIrVlZXq
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-924bb787515so26312206d6.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798145116; x=1798749916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MslYzo3DeDkIZ7WedXYbz6/mdpAs33NV9aabV/YyJPo=;
        b=pIrVlZXqaVlEtXbfIIn7A/v+SRhqgAujSH1UB+ojTf1DL2jeWk0zAf/my2xceIjd+A
         5sDayxfH1UKe6+sQ8cPsP48Pw4va7j2ems6qgnlaF8OKNXVOlpgJ+dur6mn8wq6cVP2n
         wKb6kBpXooNNHsE6rx3qYa06+b3h+pZnzgIjI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145116; x=1798749916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MslYzo3DeDkIZ7WedXYbz6/mdpAs33NV9aabV/YyJPo=;
        b=dmVUnnYVLEBrNQl8Wh3cvvUNtTY3DEg3TxUxMsO9ycx7xzj9MYFf+s9LPyVYQhwQnG
         RPLDZHNS2Zc0rbUn/6cupHszlaKphBX+nLquW/r2XV+jrvybHPC6TY+7+getgH1BBpcy
         J0pz0HBYLH9PKkSDeQQpxiD6WgbLY5A2UVTjOtPHPyBwADeZGf4RI5Dcd6UiQIXwq6fU
         KD7qftAxpJFsjJhJit6PnZnjX/Tzhd8OyNdrreaeO+l9tXVoz8pbSqgVEQVk7yZe+W++
         IQZlMChggb5BHjd9rlb+jjYgqkeegW+M15FLYPvsiJ6JctNHbUMJn5CGLBvM/rn7+9UQ
         Jz6w==
X-Gm-Message-State: AB4q+uFlBX2lCglAgVIB+4CvOVBR9piEdwZKogeu6N24YO8pxAWRTk0q
	6qM/iFUnshekhOmDJF8dr3VO0WbZx9zP8VxKJTj3Q8h8bejAxyEilBRaLE5xc5lRGgnoup9VMuC
	Fm5vv9Q==
X-Gm-Gg: AZFdTZe40uH7yQnf1671KCIpM0AAjx9tepYo2ITbmRwpE8xHINACSKjx7uUXqS2AP4D
	rUD2v7EgB00afOFN4VpcclpB+eSNLjLpriHjJkVXfQObPc1HRJ/Fyh/6trdh7AVv7eCPRoi9BTj
	SiWzuxzMGnw5ipY5oQDL35Xxv6pSFvRrg1e8tXJhPnAtBp/B4EjfaqV6wm9GhZNE2vhMRMX/WWs
	OY+EJ74QzeGMY2yQSpiOXZDQv9wDgvrPk8KIgjg89Y+jAtfZs2qOHiJQYxiccrXv3WJs32rxtxv
	328LJAjfRJwT6GWB3BNELzlYBE8Ks8S7IsGIuvt5kPuaKkudnrQDCCzvvnq7mJk4XQHGkntAdMZ
	rytvHDBUkDy4q5sRtde1BWcEWH6HD16QURrP8aEEDUh5g+ugcyvoStmT9atom2+OIrVBymEvVf+
	kTvDtOVyKX1pr4onUjFB/PiMDQDRK23dtgVW/XZ71MrDqapB595x0UXLRL0VJpFcFnAdVCQZYq/
	kmIhwIZycZeW/z+MRixMeYMMmc8RMlthV4n0e5psdn7E7+QyVb8GqPEweJI9SnqGpI5dZ6esi8C
	jseBrPcuA/TWgDuoNboDbPkCXocwzXYtDw+eMya4+aBygziVtvdUFT1HhoN97TJFIpmUd3atk/2
	OppXH9cXKJoMn+0hiC76IpzFFX9yR/wJOFfp0y64oV91ctRyorNnTE6TNt4bkF2cyr7GEkxGeEU
	HtJ5ffYN6LbygFVaF6PCN3QmXms5gW1tjwAFmNlKNsuw==
X-Received: by 2002:ad4:5deb:0:b0:926:55a2:b9cd with SMTP id 6a1803df08f44-92655a2ba9cmr102069006d6.50.1798145116569;
        Thu, 24 Dec 2026 12:45:16 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm9567666d6.11.2026.12.24.12.45.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:45:15 -0800 (PST)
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
Subject: [PATCH net 1/2] net/sched: sch_sfq: serialise perturbation rehash with reset
Date: Thu, 24 Dec 2026 15:44:56 -0500
Message-ID: <SER-QDTR.v1.r0.20261224151213-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-QDTR.v1.r0.20261224151213@mojatatu.com>
References: <SER-QDTR.v1.r0.20261224151213@mojatatu.com>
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

