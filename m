Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094781;
	b=MN9/LewpNnZ6A0zg8bU+D+o2Ngmu8XTaVmeom9a80RKcNnXZeWNblYXwIS31EYfc2N8Y
	 X9KokRI3JXzZHzNAU0UZl4O1yh8ztp6ynbXr7WS04RgYPeD90wQEJsY836GYIa3el8rIx
	 41DiRHwgVwJMveApLxcsq2eahPK8+36FpuZI1OIMWpEhHGoP+xOI0v000GZS9Gg8WUOOp
	 f3ecS4Do7/9rgsf/U0FsRwsqNTebpfiWJbLjjR4rgphBrnNWt4JctaxJ56jZ5wdd5XcqH
	 BfpiJ2i7WDPH07w7qpQyhs0Qwct9fgtaJcLtTnB6oMGP4UmrguECK2oFBEEeA9d0YaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=g9oWkyruR5//GCBiPS8diRcEk/KxwCgB5z3XMan5CSo=;
	b=XMPIpgutD8LEYhDlzcKmDQf2cbEf/tvz1EmAx2pp2bEudnWyvgCKarWc12GNJjAURkrl
	 KOBq+EfG3NHhujVdM/oU0d7lA0iXuj7CD3VfN419XZ8q4dU9C+804o96GEbAhgYnI7iDH
	 IncUyTXxHS8CiTdQwfWUCBK63PNlyeJ0nsZTXIrKcCUCfOipDTXOe03E9UXZ+IsLyjnT7
	 pKVw0Jba3Wj6nNAMuJi7sIZXINPAYdo19XJ8Qp2FQ6RVtm094tzMiF7Sos1HYfrox1lav
	 4aDX5bN2PxJwitpN9a9CEnHUE/NjC583qdGh4xEfWXIk1sgWBmBFr3jnElmnG75lfdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=FeeVcOPB;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDAE606A339
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDAE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=FeeVcOPB
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c516a192844so258094266b.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797094779; x=1797699579; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g9oWkyruR5//GCBiPS8diRcEk/KxwCgB5z3XMan5CSo=;
        b=FeeVcOPBsIM8aLQ67t0N4R2LresBQ+xi4pvlt1tFyJK0DgJ85d/AQ7PbEp2ywryVCT
         KIeHHAG/xNtWC8p2lzaZVpm1OWMcuWvdYD59FALxN2nen3DjXYYAj3XT2LYkRkjygD7U
         Ipzwe8YsrH+/VS3MMQS1OzU5SGFubzOt/QC7uCFzV51+lZ07qJ+6dUNVUC0DFhbwqwUl
         kySJ5dkG2Vw7o5v7FnPUDlouEisXl5qd7Ak+luIxeAq19/EY0kBMOsoKXGt3JL2osFcp
         r5u9GKNiTndkVJEriJKdvpseYE8mFd6JfKb483X55ehaS5oM0oYVJZ2eOcoNVg3Ios3c
         V7dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094779; x=1797699579;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g9oWkyruR5//GCBiPS8diRcEk/KxwCgB5z3XMan5CSo=;
        b=M0VwgN8edeiV5dpLe5BX7lWuoWfScICpB2Dz01ys7TrJSJTWbtiSYlFUWhxxkd2FP0
         1tJboF6hWNU0X/wp3nzuF450wW4xaLOugeY4KzEMb3PhGG5Cl58Xj5o7Fqqs/Sz2a5pi
         OJ6/jklGdhW4FnEZQeeCj3uz3MnloYCkI4tMgmLKxIp/OPVzboFpEzr7icQm7tO3sYYb
         KAFIz5l8CQ3oi4LJzLV9eQmNVTOYK5Htc9u8gJchZqeSodfVh1mWyGhwwM5BqBAloClr
         rzxp/Ntoi70fXC4C5PQ50b/vqoSJ2cH0WMT83ipK66kwe19uNrXwrQbDaPbm+64PaS2S
         NX4A==
X-Gm-Message-State: AB4q+uExVcwj/8tfM1tvUeiLDAbnKPMp6jz0PYuDCYJxpluH7C8K9vcg
	HCaWECh7do+slU5VVhtYfFq83mMkyzGrx7jtdQc9e5BA4KaXY/U9jgHb4v53xwbJjg==
X-Gm-Gg: AZFdTZeodF9as6TiAo1YAeUoXw8Pcw88EnXqbNl0p4V4GrMKHnT6rvGb6BTWCS66/mC
	abIKSzBG8P71hkVkUMu7gWzCEOU1xCjS0aBTMAzM/uxCw5aK41r9uwczIkRgdSWq8xtPPQ/aW26
	7gLyy570hJN3ZKB5itweEPha80SEyMEe2ZtI2t9lvmJgP5RonQfcyvwWFZFZky5oUp7posUaxXw
	LsJjBxqiBEj6Ra5uENY5Inl5LS1dO0y+WEP8ED6vmFjHqpNU57wV4h5wtlKlH8+aEuh87WplZY1
	Fi8dyYk/m8JOuzqpwdi9CU3EZzoFMCHRvSTkOAZ/90drI5r5Lx0viN97eI32noX5kgCDc72UYzD
	GnEPuP0dLBPS/yW1Zl3/oUp1/BqXDygUWL0ZFIHcxRJ1aaLrnIvcGLUdwzE0/hJbuB9Sw++aCRY
	qu/kxlkAvsUz1xlyZChuRkq5y0uq4nl6nwisxjVo5B+KyXO6nL4O2DmTZPKuFjRjvonLl8B1w4A
	vSWqQA5Rkr3zIcKOjI2gf0DQkdNebDOBDXInImpGloy4cDHGQooPfOTIj2r57YZf+0irqjYu6nA
	cl/6ky1usA84Iepwiyxm4W9CvJqcINh5yY5BhwlKqn9WdIfZ8QRAVrd6noV1U3JaeK8twESGTF7
	TJLKHby7Fztx2rtop3rdD1KxI/Qq4L7oy3RzhwqgKiG02Fg+1v0Y/E78R5tc/yGfq8fPsCdEE9y
	uS7NFko7xHGklxLEHHPgKxSaNt1Zwy8LfnTUgJn43rbg2CX29te6yzQo9hJGrKKwt0rw5CBXjK0
	uxONL72JoE+3izFGKjKagSTsKimShmFzw68STOhUO8pltBlbO1dA3R95cObo9q1No60ddkkRAtn
	BFlRzf+ls0T4pGp3K9dnmeVCp/YV2dmX
X-Received: by 2002:a17:907:b420:b0:c52:50e2:2028 with SMTP id a640c23a62f3a-c55eddd1caemr132870766b.44.1797094779198;
        Sat, 12 Dec 2026 08:59:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0985528sm205751366b.44.2026.12.12.08.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:59:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: netdev@vger.kernel.org,
	cake@lists.bufferbloat.net,
	=?UTF-8?q?Jonas=20K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Victor Nogueira <victor@mojatatu.com>
Subject: [PATCH net-next v3 2/3] net/sched: sch_cake: dither the flow quantum from a per-tin generator
Date: Sat, 12 Dec 2026 17:59:35 +0100
Message-ID: <20261212165936.4080290-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212165936.4080290-1-julius@bairaktaris.de>
References: <20261212165936.4080290-1-julius@bairaktaris.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CAKE adds a random 16-bit value to every flow quantum it hands out, so
that the scaled quantum does not accumulate a rounding error. That is a
get_random_u16() each time a flow's deficit is refilled or a sparse flow
is activated, about once per full-sized packet of a bulk flow, while the
dithering needs no more than a uniform value.

Draw the value from a prandom state in the tin instead, seeded from
get_random_u64() when the qdisc is created. The tin is only touched
under the qdisc lock, so the state needs no locking of its own.

On a Xeon Gold 6209U forwarding TCP through an i40e NIC into one CAKE,
with 128 flows on 32 queues, get_random_u16() took 12-13 % of the busy
cycles in Jonas Köppeler's measurement (Link).

Link: https://lore.kernel.org/all/4b9f8cc5-e30e-4392-a8fe-ab45924e7a2c@tu-berlin.de/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v3:
- Message: the AX3600 figures of v2, taken on OpenWrt's 6.18 kernel,
  are replaced by Jonas Köppeler's profile; on the AX3600 with
  cake_mq the series as a whole shows no difference beyond the spread
  between runs (cover).

 net/sched/sch_cake.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index 54e23da383bbe..d126d628be932 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -60,6 +60,7 @@
 #include <linux/init.h>
 #include <linux/skbuff.h>
 #include <linux/jhash.h>
+#include <linux/prandom.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
 #include <linux/reciprocal_div.h>
@@ -156,6 +157,7 @@ struct cake_tin_data {
 	u16	overflow_idx[CAKE_QUEUES];
 	struct cake_host hosts[CAKE_QUEUES]; /* for triple isolation */
 	u16	flow_quantum;
+	struct rnd_state dither;
 
 	struct cobalt_params cparams;
 	u32	drop_overlimit;
@@ -703,11 +705,12 @@ static u16 cake_get_flow_quantum(struct cake_tin_data *q,
 		host_load = max(host_load,
 				q->hosts[flow->dsthost].dsthost_bulk_flow_count);
 
-	/* The get_random_u16() is a way to apply dithering to avoid
-	 * accumulating roundoff errors
+	/* The random addend is a way to apply dithering to avoid
+	 * accumulating roundoff errors. It only has to be uniform, so it
+	 * comes from the tin's own generator rather than the system's.
 	 */
 	return (q->flow_quantum * quantum_div[host_load] +
-		get_random_u16()) >> 16;
+		(u16)prandom_u32_state(&q->dither)) >> 16;
 }
 
 static u32 cake_hash(struct cake_tin_data *q, const struct sk_buff *skb,
@@ -2939,6 +2942,7 @@ static int cake_init(struct Qdisc *sch, struct nlattr *opt,
 		INIT_LIST_HEAD(&b->new_flows);
 		INIT_LIST_HEAD(&b->old_flows);
 		INIT_LIST_HEAD(&b->decaying_flows);
+		prandom_seed_state(&b->dither, get_random_u64());
 		b->sparse_flow_count = 0;
 		b->bulk_flow_count = 0;
 		b->decaying_flow_count = 0;
-- 
2.53.0

