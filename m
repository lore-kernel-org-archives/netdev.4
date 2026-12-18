Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623846;
	b=AC0xcF7j/DCOZAkij1P3E8dx359U6kw+cxza8z1KwpGqKrhD3046ruDqzmlbvU9WxSEn
	 eyttlu+3dYl+4U9PK2RYPvmuIylBGZqza9CGiT6PO/ZbD1vDHESlaV/+ywqQDXlOOvITt
	 aT5gxVuVTS4kaSy9WpycgoiL+7M5Z+XxYFYtV8VnGy1Wl4ML6+n/1PZUdTFfoczsV5kfo
	 B/Ih4iPsASOmizqy4Z/Hw+vE48UmSFECVUqO5Y8VHlOeEwmOkK6jQh5YcIAmBdIarFV4Z
	 95ajhNOLrNRRwfhREncZjAd8Ie83lNbR0phF7UiQ9/TfJazA8bF3SgTWvcpiDPqKYRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=odqfkcWR0IqWFr3UZMRNZ464gXr/vhbBFDSr1Ke/WYY=;
	b=C09y1MkmTHYoHaq8R5uwFrALqe/YV6XqyJ7iUINcuytCvEpNe9LrMvXEcguDyTZWSviJ
	 jS61TpsZuvbnQQ0pNVRdcOx8Ao7poWRh+cLC3UZnh/M1S7dlxb9qQnCy/zt9K4wKv443f
	 YxHVE4mN+LqIlQ+/iu3G0/jG2/V2VrvPOADC8dzsgRimvn05826UHMy2AEL6QYYJMsiv4
	 XsSOoELXZtioZZ7zYGNsTaga8MIFVoZA3oqbdH4cIRLcR/di6RMHdrGHvOZ5cty5PbuMO
	 WtREou8SnOPB355KEPZPFeVjrmfwArVQ8dBoXbBHd/PtYPD6rlNceNZaCc05n4vTxpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mvKuxld+;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAED606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABAED606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mvKuxld+
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c521de65d01so389781066b.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797623844; x=1798228644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=odqfkcWR0IqWFr3UZMRNZ464gXr/vhbBFDSr1Ke/WYY=;
        b=mvKuxld+WfXtdSot30+vN7n9hI++ifad4gRzy4HUnwNH40InOgfSPkGkzKOoIHjAA1
         IQgRmOCACBU2mcpv/T/S5WZBprNMPFwZw9gZar/O1C27BoyRD+0mVwwi8xADYkt5mfyG
         K3FJwpdHQ2g93SCa+eHLClhOTiOHFvuiR6ztBOTaeWBz5yAvGzwV3EQNM8cRPXe7V+1P
         GQhc0Nb9S8wNCulyAVzQl842dGuqUQpHFAalQzJq7zmuXx1G+IH2vyj2nGLhnFk3vSYB
         c0mTvG8ei0eO1bJutqYgOyWHjo7QCme57QoCrChRumif6c/R7XOWe/kJduZXvWkEdVQ9
         uzLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623844; x=1798228644;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odqfkcWR0IqWFr3UZMRNZ464gXr/vhbBFDSr1Ke/WYY=;
        b=VEueUj+yw4vE50zkwqFulOW1WaF/4OwXuJbUN2W2+AcfuxHyb/4xkBX3aF5mMnWmdN
         B2G0uU+QJGSgfXc96j19lgPmFnrUq9/d3ojrUgi5RNrHYzjb0LSu6wfjinV3GKCcJDU2
         rMEM2aSLcQQC1E2SY6PdyL67De+jCKv64Jmk+t+pwhiXCMWZth6NyMMF/tanAfXJ1dLh
         q+Rik3iJuD7pbH/kqpY6PO3epcI1MZYKcbxBU5fyDfVsjsosdfcF4kRg7eZ3w04dNa0M
         0RN+3ACcg2VgKs0aMsZEfc9V3yMVmOvzichnZ3qxpsmB2fOOwjT37lKSpijAdBkhxV1z
         NJMA==
X-Gm-Message-State: AB4q+uEQ2UX+atXB1hZQqGIsYWB6KWjTrYAyLmLnkoHHZH1SbQoPx1jR
	07XxS06UroF0hyeOHoemeCyzVH0zNfL21XHEi2v1ZesxRDhagsxg3O2J6kes3/a42g==
X-Gm-Gg: AZFdTZfr8p8Z3KXD0yPRCHZdbC1K5LULNS4ZHX44gKAriHM3X8TG7+xD9jecMpWUVy+
	c2ZcODXTZ2tG7bwzzi4tYYP/IHuvLvKbCuyhOCe9+mHOimj+PvVeJu764TfUAz6y7cMo0IyE1b+
	2yGUnNdjEEJHSrAfKkx8oGhN4WR8qYCTT0LntEpXd5T7+PFdZFnlE39J1O+JuBarSlkR4CB+ftr
	ACzXC5AgKcft8IjkQl3+5XOrEktf5T8uyTZ9AMqGvpKV9H8YyMFTWVT1esRhKaBlZR28PSwDQtO
	9LxyrlSTyEfviePtrOVeELcMF9KCpN70S2rC8a+ZnoTNNUSZ22+R78lyAF9nEalqzjKwvkPYNO4
	IUVWtnnFLVRErPI+fie5Mm9B2AoK2IUhZToWBffbJ2ht/bOkEhiK1w5qAcP2Jhfo//AKKVxy+nD
	bfxEfduyFYu6OgBpZtzmoywKIf1ELWdqH5Je8qm8G24nwYamISAowWUay5V5eYHhr+TbIQuKnGq
	Zi6c6Ua9ItM0uwqk6hpqJ0y06expcs7wzS/MDR7+DaYaJJRRd11d/dWxrpbZ4aTv5boPAfTCZYv
	aQafrSVP2WSOCjjjczUfL/f0MQP24T54g/Up9+FJeTCXwGcpysx862cqqssNLeY/VsG4+slqQxp
	T8cDsE3GslG4caw696vazS2muAPtPft1/IAuSVHJsVKYCFvPMhEnntNuHdfGiHQtOepXX3g93O5
	7aiCnsehSkv+OoLi6XAkTvYAV5ee6Q/TLXC1pzithNexKoyf7OL8NScQ0hR5nWUNR6+FYcKRIHj
	L3TEPL2l8lfUqtPBEmQK+dcb/9PkFw1gui15OqakXzipgAg/pQjfSTJv8nefzpxEyrPWt77Bz4s
	rOEvmGpjWwijzPko5Z/wRX6QGG0Ock8TPPP1Q4Jkm7eAypDPRjljhzJV
X-Received: by 2002:a17:907:7b82:b0:c56:8cdc:84d1 with SMTP id a640c23a62f3a-c56a326f9f3mr514889966b.2.1797623844019;
        Fri, 18 Dec 2026 11:57:24 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c77fb58esm66110866b.47.2026.12.18.11.57.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:57:23 -0800 (PST)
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
Subject: [PATCH net-next v4 3/4] net/sched: sch_cake: dither the flow quantum from a per-tin generator
Date: Fri, 18 Dec 2026 20:57:17 +0100
Message-ID: <20261218195718.2840290-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218195718.2840290-1-julius@bairaktaris.de>
References: <20261218195718.2840290-1-julius@bairaktaris.de>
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
Changes in v4: none.

Changes in v3:
- Message: the AX3600 figures of v2, taken on OpenWrt's 6.18 kernel,
  are replaced by Jonas Köppeler's profile; on the AX3600 with
  cake_mq the series as a whole shows no difference beyond the spread
  between runs (cover).

 net/sched/sch_cake.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index aa240afac0bb3..02d8ab9fb4a8c 100644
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
@@ -2963,6 +2966,7 @@ static int cake_init(struct Qdisc *sch, struct nlattr *opt,
 		INIT_LIST_HEAD(&b->new_flows);
 		INIT_LIST_HEAD(&b->old_flows);
 		INIT_LIST_HEAD(&b->decaying_flows);
+		prandom_seed_state(&b->dither, get_random_u64());
 		b->sparse_flow_count = 0;
 		b->bulk_flow_count = 0;
 		b->decaying_flow_count = 0;
-- 
2.53.0

