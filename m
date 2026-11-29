Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943214;
	b=vcN+BX7NcMp9iyBQ7MC7GNSusQ1CJVYInlzFkHUyyX5esXq1sugiXf67fAtLDAMadS7T
	 R6tga+ZXF/Y+X+WHS3TtoWfXBTjQs4eSzlKA8z73Cwehck5nKgIiCV5me/aWdPuOPD3g3
	 6ZbY70lCvF/sKrfqVI3F7yixN655BKnzacjxXRI+It2NwQhXaUbLTmYVeMW9lr/kFUsnx
	 9jd/TWz5uVjD6enY2A126HewHOIqpLN9ckOWbVwkKIwlHopPDgdKQ7GRlluTV40qDePti
	 C4qN/Z84li5RRmKCvlcdP9kzJz4hdMQZWswCNjFZoHBUZ0S7644qYUdjX7YKz+IATsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vQelcEuqyW64SaLRt+Djkwur9e0G+0Ni2ap/WcXwC4w=;
	b=t8Grl6u9wbt8y8+dKbO9fm24GiLOoS5K52mYczeo+sDufR89yiiHtCowzLuxMB9XKmVM
	 QWOjWCjFhTPbf4aGYLX4E2cB51vcEhkN1aqpc75AZjPRdUnu0a9f66TBzmyntHyf8TZMU
	 OvCmXTDN9o+d8c9u/zGzsnT1ofRVVU125eFZCi/fbVfJ6xlsHAGUN31igVAnfoki7QXKK
	 JnQduAHTqe95cHDCkoT7TIRla+oKQU2TDc5ZrY8eEKlcJ94fbq+0kl5HqDfUcQmwTnhXa
	 SzprotXcauGk8tnR5lGGjoiR2vdSyrlXOGaN0zbXoCUmDc3dBDch5mw2HFjGZNW7hSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=vUQQonzW;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D63D606A68F
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 09:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D63D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=vUQQonzW
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-53634b8328eso90317761cf.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 01:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1795943206; x=1796548006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vQelcEuqyW64SaLRt+Djkwur9e0G+0Ni2ap/WcXwC4w=;
        b=vUQQonzWUtM/l62G4YeIKIB/cY0wms0BLR7YeCqLmFEmjboSxBfyALCZpeHJx6nxkU
         dNdpjjD6ghlqYSKCUPBk7OhAyXOxfkqz3mgrhhUPO4omym64+Abr6pwzhWIUs+J7SCtL
         Glb/zdKDjvxS5v26uXOdmbcjrIHIf48nHXSHc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943206; x=1796548006;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vQelcEuqyW64SaLRt+Djkwur9e0G+0Ni2ap/WcXwC4w=;
        b=UO4gXeGsWGjXnr7gkKcEyBwHaHg4MeNmLfrZrTNMRTGaZ/pwGS3mz0LOBk7+ixpC5T
         RvZrG+bB9SBdGeV/vxxMKvaDg23DzYRExgYYeup8x3AvADvbfivifamID6gmQEntKJD1
         sURBuODMI8gmPh7m5qeoZw+Df+rhTURWP9IXUhZoZrA5oHn+ER78LrP6jGn6fkYamHkR
         k2spaFiPU8aNTAOJ7UBu6NaSq4dfiR1oRz1XgLN7hzkJnzMRpvBKChS6X0RboUvcH7l4
         RZLP8X0zN5CP890mroBe8IzIGJLMUzqp+sX0pJreGxSEB+WdaNHGfVDs7TdyQk0+Q7Pr
         i6MQ==
X-Gm-Message-State: APuU4Z9Pcw2+k+wCnHHEYBR02mof/oshXfODpN+M60Z3Zqg4wgozyQpO
	MPo+3lqgvHKagVaEb5TdWpvRguP2cgwvDXh/6WdWgzZ4nVDL4EAfCsdHz4MmBfTUL2rYPhBOwoW
	UJ5w=
X-Gm-Gg: AZFdTZea5nGy46V36ckrtDNAJM2c6zPs47dIFQnw/+wKCJ8p3ZWhiWPzdLkwOucKcgi
	vATx4ZIsvR2PaBxJi4sGoB97l45UU9iGZNQY/gyzQQUx7wnk4dPkZS4DMC51Gzxa4GdWZ+FbdNm
	wEvRaakc9N0PF0aisvk095N+LEcrAJ3xkqrfQLYa8wYKXe3y1mTI67hUpNQWnTyjn2/uncouOp7
	8tJSGQ/PCYrmCbxyK18sMI4BqFQ3PFDhHM5Pt0Btcn8Je/qiqjzMqVFwwD0JPuOA8Zmju+sMe7i
	5TkXa36BrRCqk7qSXsqS5gowG4nNk7ABWRUWPMo/xdMlvj5gmdIvsLZc6o9bRjv9fpZemGUzyyF
	M7jc/DUFWVa0khlhuP9wxDo4uF+E/ARhE7K1HnJchFvt4B1tD92eNS4iyMRZNGd77RiqXIF94kw
	8QQjMB1/xIM6o9+Am1FlDUpzY95OzhIUwuSoISXNnDNLKdTdTeIu6QPY62sGptCvdBK5p8UbCAT
	2vCCj/p/7D178dCvWer8zv4lgSvNTxucQg+o3LM11YrPCK230d6cc/X+D86m3t1rd5xJINlYZw6
	UpxbRxj63Ixu0l5uBzZ1B0cB4fF6aJxHNRcFObOorQa7o4A3xvNYS6MWELdaCeJVs9LKVRrihVA
	l0gSAXE+PxJlHvikaQbCi67/ZHnkm0HQ/QQ10jDYpreWcaDq9hUh2MM8wI6aQDszKkTbCMlletC
	QY
X-Received: by 2002:ac8:5d08:0:b0:55c:d707:5994 with SMTP id d75a77b69052e-55d76a5700amr554417851cf.32.1795943205977;
        Sun, 29 Nov 2026 01:06:45 -0800 (PST)
Received: from mbili.tail33bf8.ts.net ([64.203.83.2])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349cdfbasm265266006d6.17.2026.11.29.01.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:06:45 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	cake@lists.bufferbloat.net,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next v14 2/4] net/sched: cake: use a dedicated split-GSO list iterator
Date: Sun, 29 Nov 2026 04:06:35 -0500
Message-Id: <QDISC-BA27.v14.r0.20261128181551-2@mojatatu.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <QDISC-BA27.v14.r0.20261128181551@mojatatu.com>
References: <QDISC-BA27.v14.r0.20261128181551@mojatatu.com>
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

skb_list_walk_safe(segs, segs, nskb) reuses the list head as the walk
cursor, so segs no longer names the segment list once the walk finishes.
Use a separate seg cursor to keep the head and the walker distinct. No
behaviour change.

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Acked-by: Toke Høiland-Jørgensen <toke@toke.dk>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 net/sched/sch_cake.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index 2480ee4b9575..2bc0dac9123a 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -1816,7 +1816,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		WRITE_ONCE(b->max_skblen, len);
 
 	if (qdisc_pkt_segs(skb) > 1 && q->config->rate_flags & CAKE_FLAG_SPLIT_GSO) {
-		struct sk_buff *segs, *nskb;
+		struct sk_buff *segs, *nskb, *seg;
 		netdev_features_t features = netif_skb_features(skb);
 		unsigned int slen = 0, numsegs = 0;
 
@@ -1824,19 +1824,19 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		if (IS_ERR_OR_NULL(segs))
 			return qdisc_drop(skb, sch, to_free);
 
-		skb_list_walk_safe(segs, segs, nskb) {
-			skb_mark_not_on_list(segs);
-			qdisc_skb_cb(segs)->pkt_len = segs->len;
-			qdisc_skb_cb(segs)->pkt_segs = 1;
-			cobalt_set_enqueue_time(segs, now);
-			get_cobalt_cb(segs)->adjusted_len = cake_overhead(q,
-									  segs);
-			flow_queue_add(flow, segs);
+		skb_list_walk_safe(segs, seg, nskb) {
+			skb_mark_not_on_list(seg);
+			qdisc_skb_cb(seg)->pkt_len = seg->len;
+			qdisc_skb_cb(seg)->pkt_segs = 1;
+			cobalt_set_enqueue_time(seg, now);
+			get_cobalt_cb(seg)->adjusted_len = cake_overhead(q,
+									 seg);
+			flow_queue_add(flow, seg);
 
 			qdisc_qlen_inc(sch);
 			numsegs++;
-			slen += segs->len;
-			q->buffer_used += segs->truesize;
+			q->buffer_used += seg->truesize;
+			slen += seg->len;
 			WRITE_ONCE(b->packets, b->packets + 1);
 		}
 
-- 
2.43.0

