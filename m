Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812670;
	b=RfJxG8JbocIRogI4WDR6tpXF6JH42anmQzK+elB7OZV9+2BI+7Ac1FqDa9aRT/wpa7Jy
	 2smFkrzotZLnmYSTYkZ9IAaIJfCO3QH3e0RJue3c48igJQvhAIMPbP1B+IqcY9RgJMi/9
	 6yDqlU1Fs8BDhekuMS3tm5l/3wB763+Bbq2jV5a1y6qTWvl6IZpb9VpMabO9LpfgZuE27
	 aR7+TnH5dnEWNk1phWyqIdbywnzvIf9D2/ZGxoPMg7RgPJO/qFLP+yXRtROwUvPSf6rB8
	 grWrmC1H5Qn0Dhp/ks8fHaHKMlY+JnS0/ucKFuHXmX8wNfFBMGSIRDYOvdTNhH6Az3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=s8It3n+FAS79sfX7MwtRlgCZNR8IZAUDREVMO0U3m1Q=;
	b=tV64yJE6PljXYPqKUMOb9RrLi6iV5nd/Yd8L7ecQMUWjri7/KN7pHKrfc81LPB9sCcJG
	 cjnZ153uUSxwesFT9X0E8AaWpPpE7NwNNWNdruLyXZjgYCoXjp6oFuyhicNrunZt8BNt8
	 RLMxNGkCA0l+kgbACaIWpC+p2RjTUKSfjQug3AKu9DnivHPFpWHEgRWiP38uZlS86lKYJ
	 z4aWZijHUCJBHioP5wFcBJQUgPWy+2mQfBoD/iNCVYRamAyKrNRcDlGvsSq9wNsren04S
	 HfDYq02a5e1x2F7fUXBqdEqhEvtI1ohFbDWHr/7qHsaas+x7vhcN7nUugncR08kwqSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Io67RyfC;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63293606A335
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 00:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63293606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Io67RyfC
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56077e737d8so8108761cf.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797812669; x=1798417469; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s8It3n+FAS79sfX7MwtRlgCZNR8IZAUDREVMO0U3m1Q=;
        b=Io67RyfCGNLz6lhviKuRWMpTGLaCgDSYiu2Hg3Dp27IbVUX/jyaXXgu1sUVpKuYB9v
         sciKW8Zqr67i3Kl2ta9hasNGBjhoDXjfQ6BE4rSQOgDQGvgGsJYJjRmRedAc/H47Kby/
         HjYmMX0G1MtQtMKOHZPrijp7rKrJlz5v8JXJM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812669; x=1798417469;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s8It3n+FAS79sfX7MwtRlgCZNR8IZAUDREVMO0U3m1Q=;
        b=xx8hylTOq8/eKxhnjI1YY+1jkMu2Kmo2a8TJpGqthsMrm+PP/Qx2L/hjMeoEG3+v3s
         CPnHCgzjMY+8/xqZGwBgrkiympa8MUPBAmj/Lz58bN0ZUr+z1fvNFgnNruX4UqA9H1ng
         XWy9WJ9X5lGpWah3NEsoYKzcYoqnKsi2ccBd+7fQqbY9L/gxLYUAU3SA9VD0sgXhVpX9
         LbXcg6wr2GewiRaIaEE4ynbbrNaFdFYwJxforASuhKhIiUBf7HfwR+ZGKuRt2FNvb0hS
         /GCrrTlON+B58khvNzLLBG9EXeAYKrqLA3ZrRuj+TgsaI2zR5QHl7pz2zPXaPlRYpvd+
         W2zw==
X-Gm-Message-State: AB4q+uGOt7fp5+Hd7RZinl0zCVmNq0+A1QUgXLf8LhseLHF7r5lrrr8I
	Dt+ai3Wh7tyv4kmNG6Z/RSntkpQClMftw+KqoysEwEmGRgfZTyZywuRGUrmHEipFCp6jC7W4ItH
	rSa/weQ==
X-Gm-Gg: AZFdTZdBCN3ZOTvTPDAmJI/PP58TTHrjVL7AwDqlrC+WMBVKhQTqiN8P1isTDcHaqY9
	V+YCSTGAnUyz3JOBlDOfovDQW1qFJTtkTHZwByyrRdmn7MnruVIVZ2+fPpCwl7cWtSsn7bfxzjn
	sMUcz0f6W8MNBdU1a2yNuBN9cn04/plpnL8fFMOBHNSbOgIOpJeRE22MqcsCCajaIsD7eK9fd25
	0YZq9eWtvNmWvErXbYif7emVgow1jAJduoijJizIOXmPv7cZYqoEYDI6M5PuMoM9UrZiXiENwLk
	qRnBUPq/pjOvPXD9e2jaUvK9WepVwHKjo+9Y6eMQZxK4Ntu8ItLHIovK4azFIqUmlRf1rxaUi5z
	aj+SgDx8kz81VfqnGDBMTBeqZceBkNcYm0+3lgdc5B1EkEnfQT0wMpvTPNhzxAbqTp20lzj7SwZ
	GZjPeR2LXEjDQ36W+ci2TuB/5/CX4jqqp2j188s2X3zaCbS3Nze//MydqoY4kZHePjEpt219OfO
	f4j0eUT+Hi9udthtUaIN5Teg/z98ha+7EXM4K5Sx7vAsHbH+AiJpR4/CjmVCSAcyEo6qGykBfSL
	NAn3hKQ7wIGurKwoVFvj47+yvpygFTbwYglmz4ZA4W7Ggs7y9GQEWNBKFBII+hIPVcLpEKkExkV
	j2LUI2SsIgo0ukTAcrN/86DiUoDrQIVXgfbdlLZxq0DtQooeXy+/YaDFJd8bz6Qga64m7W5A0OI
	KGbGRv+KRc6Kz7WgCdEtGN2qQ6Mo30SCTtINbx+H3vEMwlhTpQ1il+Lk6A/0314cVGe6z63x0a9
	LwEHXKUn8HH
X-Received: by 2002:a05:622a:8416:20b0:560:6c03:e6b4 with SMTP id d75a77b69052e-5606c03f1e5mr69602561cf.72.1797812669465;
        Sun, 20 Dec 2026 16:24:29 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66bfb4sm50372441cf.19.2026.12.20.16.24.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:24:28 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Willem de Bruijn <willemb@google.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	cake@lists.bufferbloat.net,
	Victor Nogueira <victor@mojatatu.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next v20 2/4] net/sched: cake: use a dedicated split-GSO list iterator
Date: Sun, 20 Dec 2026 19:23:47 -0500
Message-ID: <QDISC-BA27.v20.r0.20261220192157-2@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <QDISC-BA27.v20.r0.20261220192157@mojatatu.com>
References: <QDISC-BA27.v20.r0.20261220192157@mojatatu.com>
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
index 694d1c2f0293..7b34107b0f13 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -1814,7 +1814,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		WRITE_ONCE(b->max_skblen, len);
 
 	if (qdisc_pkt_segs(skb) > 1 && q->config->rate_flags & CAKE_FLAG_SPLIT_GSO) {
-		struct sk_buff *segs, *nskb;
+		struct sk_buff *segs, *nskb, *seg;
 		netdev_features_t features = netif_skb_features(skb);
 		unsigned int slen = 0, numsegs = 0;
 
@@ -1822,19 +1822,19 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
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

