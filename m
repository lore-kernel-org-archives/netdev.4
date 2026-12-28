Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485239;
	b=MiTankgCaoR/CwT4Ji2zL6Nb/cEgGPH0Cl8lptG70QURc6abUaVW7wutZVcp7ABiI5mM
	 aSCHsEK6Fw+OSmBJDKjzj/RRv9zVd4RGaWTOOPwRWSZP3SIgf7T6k+tQzFv/SUMXtBpAe
	 4HwuxmlTno/vvnD9CMgt7dcnOMKikd9a/t6nU7Wm8ugC0jBZLOnRF2EaIvTnl2k/sh47v
	 u/OfYK7z6/tJBNWA/E5DDbdnI9lXgvIfQe9rUZDef5Li/9wk/4+fhdf6EGoM6oBBnpf4h
	 QqgYAnxSmj9rDkFpE7MVBRCU7TuqW8CxFsDuBoFGoEe3SMKyL8kw1myTgjuTXAnoNVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WoEQSlKsEJsK7zKVifSzcfUgUpZnvkuZyDYBr8SIokc=;
	b=G5Rn4spJcp6/haFFpQiufX9aUoLvgisTpJ6XZ5JdRRkQWfv7Dzr00aYT+lC3TVIxu46Q
	 H+IGJ00Bz3KggYuJDWF0iRERSavKmko5xEuSthTO/CjN6u/iFa5LJxV33nkVpTlIfyyov
	 ohc5rmyc8zKrwt31lrb/rBUj8EzTIIXT4TfzeIC0E0m5rYxDqfZiMBXvpAabtudv1c/fw
	 p5HZh60FiJ3VadsGpLAGeOp58+sFjkuntliUscpB2/HY6lsNcqSUNgm7JeySBftrIOcSb
	 ifq1lG96MDlZac1dEidJlSTkJPoZj49OklmIBns5joPGhD2ceB1gnQI9bqbPYREFjKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6pdzVg2;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A719606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A719606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6pdzVg2
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso7357005e9.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798485237; x=1799090037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WoEQSlKsEJsK7zKVifSzcfUgUpZnvkuZyDYBr8SIokc=;
        b=Z6pdzVg25OMO3J6FK5rfQs+sbHZ+zr7qXFLf4HmYk6XPNVtLApwhOR5fkYmdsuyl0h
         8CAu60EZFzqGDRa/S4v7WKaO/nFfxUEuFgIAWgvzbhEkICdH4sKUTEX5FzSgmiDTKBc0
         ll4pnjdq3w60LMN8DKdRklTlUEYHQiuxoU+fF4bWO4lDbTXddW7u6mZwwLQsBbbRwnD9
         /e217t4POQddlfTLHyEoCcNGc6ulvnLogPK+pdXK/aBDGMexFqCTB+oaRjLvd8jkFYkm
         ZaVSRMY6yZXCnIEDC8/FFqAmc+gTNaQB0OYudE2K5tnp5IWZz2lLE63lHEaXXxk5+4l8
         JATg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485237; x=1799090037;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WoEQSlKsEJsK7zKVifSzcfUgUpZnvkuZyDYBr8SIokc=;
        b=kYjZMggsb15C2yWkLMLrZcI6AU3UaLZsvEM4bkqh9qkj8d6i3kMgC3hNC9DVzh/JmA
         j4RBbdr5JuAIKgsVxtIHlI7z+pWOzVWzQ+gOsP2m+p3oFRm/v9iXZKmQ7Dq6JTSSQynt
         JQiQNilrlKkjfabV3gtPZ+Y9v6cuaVWfx7V7IL9PJnWY7RgKb0af4885r+F8nWchFFAH
         Tyum9XA3DSq3u+718VpS43FZ5CKDshHEl5Kb7y+jbecXM18689ySrbYLWVhENzplJ6nP
         Q92hzyvVvsAVElilo+jVaqgzV+76bvbIl7ng/BcmWVnLdDiJ4qaIwIEhmNS41PAnp0Aj
         8TOQ==
X-Forwarded-Encrypted: i=1; AL+hErEFDnfKy7iuF3pZgIu6zwMG9+Zyw+MzKgaeSvvDlaC7Cx6GoMFEaqdDH/8FoxzM4yI8InUnPbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJE04mUGmRq54eZHdFNe36xCzIqyUctb53564gY6wCXGjAtEnx
	VEXeeIsNqUG76l8UkezgLbJKIR3xur4cRbrsBtc2/v8aqdGxu0rhizPX
X-Gm-Gg: AZFdTZchIDXwzqBZhD063qqFTC5nrXjhVo81I9iTzMPYnBdmH4mjxYDMAJh5J0JTa1a
	JrHH4kXVOdp4yXDtFbwMUvoxQGBMMNOxILegzNZtntRr5PlEtR8MB7l1pUUfjvoq1LkJ9NF91WM
	MDwp/7Q5HnF2CM/nQ8SwZ/nYjpZHhdVCmwaCNjlLCzFbno6Ar1UX4c5Jhq3+iY/Pxr12Rkq+Eih
	kduoEmEt5q9QdkmD3eDVMbZxx457FtE6rjJ++9RkRpBanpstGLGFYj2JhJBRmK1KfCFhi1/Tkj1
	4vQPYiT/CSj4PGH3Puy7vVlDLQdhbPqEDbOqq5blz3Hkkh7vwjAUmg91D+JOYMJ/EyPwiQZ/FUs
	g7fxfYY0204s7N6hWd3gQbmwkk3ORQ0446O6hzjZU1XLmHT7QW3tJdBOOz15P2JbzWiUuhKV+6O
	7cZ5/oMvBcQszENPUVHJQ2izch0oI76Pg9L0HM5OLanbCw2QVL7cWlwNrF3GZWNgJ3BVMGzrsiJ
	rk5BnGfMx7X4lgBsce9ExxRgV01mTPsV3r58qia69bgAFKZ92mdgtWPPxMBLnMY3y4eOR2JQvg5
	2wApsbk2aGwt2LaEuorh+0le9js/E2Y4NHEiwKvKo6HH0xv0
X-Received: by 2002:a05:600c:4049:b0:4bd:d10f:ff0b with SMTP id 5b1f17b1804b1-4bdd1100130mr223530045e9.32.1798485237415;
        Mon, 28 Dec 2026 11:13:57 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm619294485e9.11.2026.12.28.11.13.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:13:56 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>
Cc: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH net] net/sched: sfq: serialize the reset with the timer
Date: Mon, 28 Dec 2026 22:10:36 +0300
Message-ID: <20261228191049.371949-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

sfq_reset() can run without the root lock when the qdisc is destroyed,
while the perturbation timer is only stopped later in sfq_destroy(). Since
commit 47e8dbb6e763 ("net/sched: do not reset queues in graft operations"),
packets can still be queued at that point. sfq_rehash() then moves them
between the slots while sfq_reset() dequeues them:

  BUG: KASAN: slab-use-after-free in sfq_dequeue

Protect the slots with a private lock.
Found by the Sashiko. Reproduced with KASAN by widening the race window.
Fixes: 47e8dbb6e763 ("net/sched: do not reset queues in graft operations")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 net/sched/sch_sfq.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/sched/sch_sfq.c b/net/sched/sch_sfq.c
index 8bbcfc9e85d9..f4febcecbbd5 100644
--- a/net/sched/sch_sfq.c
+++ b/net/sched/sch_sfq.c
@@ -135,6 +135,7 @@ struct sfq_sched_data {
 	unsigned int	quantum;	/* Allotment per round: MUST BE >= MTU */
 	struct timer_list perturb_timer;
 	struct Qdisc	*sch;
+	spinlock_t	reset_lock;	/* serializes sfq_reset() with the timer */
 };
 
 /*
@@ -519,10 +520,13 @@ sfq_dequeue(struct Qdisc *sch)
 static void
 sfq_reset(struct Qdisc *sch)
 {
+	struct sfq_sched_data *q = qdisc_priv(sch);
 	struct sk_buff *skb;
 
+	spin_lock_bh(&q->reset_lock);
 	while ((skb = sfq_dequeue(sch)) != NULL)
 		rtnl_kfree_skbs(skb, skb);
+	spin_unlock_bh(&q->reset_lock);
 }
 
 /*
@@ -614,8 +618,10 @@ static void sfq_perturbation(struct timer_list *t)
 	root_lock = qdisc_lock(qdisc_root_sleeping(sch));
 	spin_lock(root_lock);
 	q->perturbation = nkey;
+	spin_lock(&q->reset_lock);
 	if (!q->filter_list && q->tail)
 		sfq_rehash(sch);
+	spin_unlock(&q->reset_lock);
 	spin_unlock(root_lock);
 
 	/* q->perturb_period can change under us from
@@ -787,6 +793,7 @@ static int sfq_init(struct Qdisc *sch, struct nlattr *opt,
 	int err;
 
 	q->sch = sch;
+	spin_lock_init(&q->reset_lock);
 	timer_setup(&q->perturb_timer, sfq_perturbation, TIMER_DEFERRABLE);
 
 	err = tcf_block_get(&q->block, &q->filter_list, sch, extack);
-- 
2.98.0

