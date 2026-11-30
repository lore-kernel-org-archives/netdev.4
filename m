Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063923;
	b=xPzFaDax4mePaw6n0EyHJ72+N6yqCsNllyYyagUmt0sRzJYI6tPcoxLVQLjzmvf6Mrls
	 uA/FLk320ZZwYqWn4zMCkORrSIPx/+xcAiRLggBBy4SqrQD7hnU9sQBnztMmhKFlty3FI
	 ikvhOW4XEhCnrPw/OXnf5LRNUGUSMlUME1VtuDs6wjuYH0DwiQt3SN2M22HL7PlLemVyA
	 vHV5zEIQs4w6DQQLo0dAmSBah1mUOoyWWN7G+mbjZykP4xb6n2/iUjjO9g8TRyV6ILDQD
	 8Fi/xKd7I9IXe+N3udOlDPTBO1xSXuWx6dajaWdeBMWqGAlQOJDa7at9mtHxebvZqZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vQelcEuqyW64SaLRt+Djkwur9e0G+0Ni2ap/WcXwC4w=;
	b=vSFXyyF91LBF7wEiCOsumG2n+rI9eo9p2Pgx8ztwdEML2Lczy7MMpuooo3ChFcGvx9xH
	 4c7aYgqXTJ9c2NRGvxCkIRmiTQy0I8Oagj9CpM/9OD8rdhUnvoJVUlI15OTl0irnoYcTG
	 354oxxYphXGZpjN4c3iRFVKmFDDvcXOP4KcTb7VUHOSkAQ1PoFuhXws+ZGnfeLzGjj3qs
	 x7auaHR+wfUYwdUXvCN1ROLSRmoEu2shHbgjdxgrkJb5NJNQzmouKNHbSlXBKl7cyKw1h
	 mcUwm/zvLNo3ek+F1lMQf/PK0JZYWjiC1xB0jJfHxim5ropRbJBfLPRKHasZLPYZD2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=FYP8ef4W;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A89606A32A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A89606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=FYP8ef4W
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5364042eecfso130512891cf.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796063921; x=1796668721; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vQelcEuqyW64SaLRt+Djkwur9e0G+0Ni2ap/WcXwC4w=;
        b=FYP8ef4Wy3MNXPQmo0uMebEzI3M0yKaH9Vp5rCqx0Vuq+dq9M7VelEPYp3m1LxR0uY
         DOUfr++y7c64XqQc1nvyqkB731CJBJZsO0ni2xVDj1cvjRgJGIu2ojwNwygPInsSRRsm
         z81QuBkM/dwGnTS1Co5xzMv3rh0cGiBvk2CfA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063921; x=1796668721;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vQelcEuqyW64SaLRt+Djkwur9e0G+0Ni2ap/WcXwC4w=;
        b=IWzKBar/+gTWxsbJNMzBvHHpFJPpHTwdePXQMgX0Qn8/ZyjZp3Bsxqv4RtRPo+rEjd
         r8BPxlo/bRv1SmNd551ftYNy/c24fu11HW3b0Mpfq6nWsb3fCYEJrCzCeiqvL1D0tx8x
         gY2G9heIsFKhPh1zZ9rK2WlfrxqcdoldlEf4GaapqAh02lUiShSTosd1dzbFKiF6KWtx
         0NKDuPkYymSPtEeduRoY+2GKZewfeYdKsCr8Zp39Du3trNaEVMyGKVBphTZxkChWoY82
         NLZ3fUSGExGn/tRtNaQNTJQBwx0VlO8FK+17SicPxUcVsYDuINzjv96PuOOR6CJjdnxV
         AXRw==
X-Gm-Message-State: APuU4Z+R82SVTHxxOdjgoIk/zxSxx/UZx32Mg8qhsyb+rv4H49RnmFJZ
	9w1fVmxAWh8CxObAWvyp1317/85N1wXhUC2dH6TdfJLfCAa32/YoZfr4yhmqFAYagfEwKcqMPT1
	zVp4vpQ==
X-Gm-Gg: AZFdTZdThr36ZQ3tTUEHPQTQMOFzX6szE+TCOm4grlqtEdDtY1rkgRe56UEjizR0eW2
	rANj0TqcjrqGbnw4vzlybeRtQH/dJJpZ0aitf1QbSrdG3oWMXs7hElSqJAf4dux8LUFgRj+4+Nc
	gkqUsf/hd/Lvj26QosOi4zu7qBkcYVFUGzp+ItQLmzcAnZVdqVqev0xsqoktGWTa5LE/wA1mrvb
	FBYL8pGiOJcUzr+elk3TxvRr0MKHBsHWMJN2fhrw5iuUJzMb3NZ24+bn5uUeB+Z0f/cKhTC4h2r
	rTKQ+CpUqducJHVb3n9GpDZOJRJk7WDlrHmPa9tBdWZmoYYeYuUmr8yQVx/i6UTUnWLNIH5CgP6
	/uwaC9z55o74Su8nTyrasyg+UltsAO2EVrU9E4RMzLSmiUoiCGq56kvmqB6O3gF5ZC/Z23f/TZM
	FkrW2Rd6eDJIZdHK4UjYsFk6i8im2OZJ6mR2wvexRL9x88GEFR5NpSCk+20TDni28lg2XRq/hBQ
	yoTIxdHH/5DwXvyVrszO1Ex/OwsoFObqngRDPvU9RLmgHZtOxzQt2OgVGWkS/+M+VSCtQ++xQ4U
	nRZJj4D+9JN2LxrfPUG+Jf6A8pfrNcXyzawyMQB8IDpwGlOndTZO9WhTiOl8uqAFTbjDQvvQ+K4
	n2whkNjUjI2FimRTZhxeeFC2djbj9o5WJDPY4Hct2Sxj92UQgnCde5qPBnQMXNZ7F/crRp2R3YY
	nJqG8jGNFQzUA=
X-Received: by 2002:a05:620a:4686:b0:93e:dcb4:c73e with SMTP id af79cd13be357-949ba826df2mr6667919185a.5.1796063921611;
        Mon, 30 Nov 2026 10:38:41 -0800 (PST)
Received: from majuu.waya ([184.147.180.207])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca846322sm2444717785a.34.2026.11.30.10.38.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:38:41 -0800 (PST)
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
Subject: [PATCH net-next v15 2/4] net/sched: cake: use a dedicated split-GSO list iterator
Date: Mon, 30 Nov 2026 13:38:23 -0500
Message-Id: <20261130183825.229246-3-jhs@mojatatu.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130183825.229246-1-jhs@mojatatu.com>
References: <20261130183825.229246-1-jhs@mojatatu.com>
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

