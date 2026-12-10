Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882158;
	b=LCacGw3QRsc1mJ9gxfgAWOhiy6NISgdl26akS/ag1mxEWbK6tKHIQSGxWkHvdwpxC7Uw
	 oZ1fLYCHGOu5AvsKvW6ET28DUfT/xu0X66dLqpQum3j+RSyWKgnArt5JzhHMekLod41RD
	 sDovXDX9GM0GzzthnWiRokO9Zd7PO+5SWAl7r4rXXyaIpYyciltcWdnblQC/FJiGJe2NI
	 LHYRnh8N5/GNpusnjTeqR4aSCK3YLH8A/NAJ1GYHWSy2tgKngFExmL+rEm1/J4nPqYxRV
	 YIcCxfl/A+uNPVbVaVBX4IRs1wOZeAsv9d+jintQu5NncA958fWB7KPt9gFP0QwhdpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=P9Po9eQZ5KlYg12gFWNt25DLNcOqk7oQ6Mu+TC3PyFM=;
	b=hGFFOTgwN81mU2XEZEoM3/ght+WDVN78D8TAlQgaTQj79L7QZR56UYDSa5hZBfn0EzWZ
	 SQ5fjfl/eBUIrzBBTHYBcHd+TYwpZ4mKCmy6BOFUi+Smrw0+0jZJEhBbnKbu4U7ZsbjIE
	 jWFAOuI8f5ttsKEgfrERhCVtO+rnw0PH+AQStpAcF/LCHX42jbyFUfcqL1curD3beFlzZ
	 syguEJv9ulY5KHlotVliBSgsCb47+00rxxq/iwKLxkLbbvbBLodbCUw6a6uqk1O/pthky
	 S5bho0cAuk7v3mfuHhUiyYqCgV0I7vu71ToVGWBlI19sbZIxTeTy848dFCmLBlzEEYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="EwlBp5/B";
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED424606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 05:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED424606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=EwlBp5/B
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f03f54a003so193326e0c.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 21:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796882157; x=1797486957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P9Po9eQZ5KlYg12gFWNt25DLNcOqk7oQ6Mu+TC3PyFM=;
        b=EwlBp5/Bmnmop1pTtAoC3zuHOsjTK8nKmGdCk9Y08WE53Cb9OLrFTf0P4D+X+/jUR7
         2dExs+e7vNPaQ/oLaggPj3GMR7hRQLWE7GBEN6AshooCWE/aNljfEgmEJMz7srKtEJoI
         vqSSnhRy+ucYaNoYP1XzDoJUgTSQX9PuvnzfY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882157; x=1797486957;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9Po9eQZ5KlYg12gFWNt25DLNcOqk7oQ6Mu+TC3PyFM=;
        b=Qg7DbOYuqmqupzELRd4iDMAkoZL6G0Zg9VutcrBaebjfxuR/EQamstSqpcynbXDMfd
         Zi/oS4G0OW7O8Ifo1FwvEtmuGjNtSPQwoCjdXfc8McoWnXWdS83lFGjse3wUx+ls3gnY
         oKZ93WiaU6hAYSVFUTaAkufRmJc1cY64OAasWVX7/TXu0KXi6o89F6jp8yuvAk52svMx
         ZX/UsZgu+anT5gyJEQQ6yZfkFS5pzDYWHWqk05e1ZRaUZowGb9rqSxpTV+GhYa13ZztN
         zl6y91oKCf6Bt4tQhLZQm0XvABVFf4sc02qVC9v9B2nhsRM/atP4cCuF2mRJI6gcFOvJ
         pHeQ==
X-Gm-Message-State: AB4q+uEKdSvt89KKhAks+xy+7weasG/94LqMM/j6i1iml4lCQBN4MuYS
	x7OzuifPGlvPgR59Dq4F/jMbj6m8SnRMNZ/kA1H5hxdADOltm49ryRlixRQjXuOlN7k5SaeFJx9
	Kvlgi1w==
X-Gm-Gg: AZFdTZcyoaphDIHJ7OWci3CMRpLd3gHVxdvB4ItLo4S9TZpBHdjbAfqFZGhOBZPlX5e
	qbITdCAadlciwMs2O5xe+6j1e/yt8KovGg7v07hCNU/ZcTfrDrBCaYYxcRY6OaTZKF61QJjye2Q
	rtOjzRq2OVoN0yELziZWa9UhTqdEeai8J5427v6OJ60eJRz0n3rB0lGw9y0okQK7YTdRguLREIt
	c6nxRGjCyRBUdk7DfjiqCdgPvqx/RQ0Hwu/wtIti9gy3KuMmHwlOT64R55jEuS497HwfT8hfDO8
	9QwU6dBV1+uSngsXzvcLiwQNq/HNh191nzKHkck84PlDS5o9Wm/x9APAhP2aCHZkoNwncGPwVNE
	WWJbBJlznWZ0tP/KaOekmaXvpMgtNV/8RKJDLcEuxrihNGZnjmyOicxzhhlmBY9LVzywsT2LQ5v
	0XM/h4kLdXzX2dXlNpmLGDFRkWiaSmJMrDoe5QQ8mmiVVCBqJPeef5HNkUZULGosqfksoCGJQr9
	R3xo3hdCenlICTFRlS//a6NQqIn7HcDC+oEBJMGRKUIznDOH4p6X8lg9D1QWFIhapva5eEMBw8W
	ORbuvNC6IZP35rraGBH9Mg56d58hH/ibmrFImcFN0xs51XKei+F8h75znxDVAM75pU+PG+jhwbR
	vfojenwpF3DZDtsLh0SQLSq3CYfrN+djGV9feqk/WKZr6k6EQsuLTNBLGnQdu+jwmVcPG/rSJ4k
	2UYdzRG5daLX0PC9sJCK+D6wzT2SYoQKVn2ZKWgdv+51kOd7o0YtUh4EF8sv3bXxg=
X-Received: by 2002:a05:6122:7d4:b0:5f0:3a4c:dc24 with SMTP id 71dfb90a1353d-5f05339ae6dmr2564230e0c.21.1796882156907;
        Wed, 09 Dec 2026 21:55:56 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0530ad2dbsm1582187e0c.17.2026.12.09.21.55.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:55:56 -0800 (PST)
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
Subject: [PATCH net-next v17 2/4] net/sched: cake: use a dedicated split-GSO list iterator
Date: Thu, 10 Dec 2026 00:55:17 -0500
Message-ID: <QDISC-BA27.v17.r0.20261210000809-2@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <QDISC-BA27.v17.r0.20261210000809@mojatatu.com>
References: <QDISC-BA27.v17.r0.20261210000809@mojatatu.com>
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
index 2eed13ece6c8..43b82c2b21ed 100644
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

