Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529472;
	b=lWrSayoA36KqyanvNkuCoHB9ctkIGVzDxKVOs3URxMTJJYCOi1OtyIFxP5FpyIzRtpYT
	 94SWbkvoZfyApKwj59PzO3MK/LBJxdfj1sxDQDGOEqi7DI48F3uKaW7fAAmnjJt6RLHhm
	 DO606RYzyL5aoKsyilFvsJPbmJ3QUut3X7UQ9kCFAYx8xud7Fr9t9nu/CP0xt1WulYERI
	 g/1o9LqMwW7va6Fh+JqmjyqohzjdlNl7Mb118sR5t5ONboFo746BaJMwPfR7uPzreJ/5A
	 ssB0KM7CWKpCI7IAxCJ/dpsMGOd4JBzyPyCMqLg2BBhdSkll6KSFKAQfrvYEmg/vEtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=s8It3n+FAS79sfX7MwtRlgCZNR8IZAUDREVMO0U3m1Q=;
	b=ZL0vNjhGbzmbe5x752tP53PXFy3MWI+HbnI5pmzPLWyNov6guzyglRTmZ0pqzHa1C+pm
	 pwEjbF08Ado+c+gZLVoeSKUhQgA0+sWKhMnmy4o46iKuhnvehk5AYVP5ODcmNQDMJvwJu
	 VHHJkRYdd7ELZaWafoy69M1WvbrNAR0plukU5myMfjy0Mdwh2DhPzAKudI25WD0HOei96
	 Wx5Uu6byCgjQuzgL5FyReEO4JWFjqMhwQjoUUcACZo9IZbb4yNcqaqBXLUJYoSmjqdRCV
	 Ka/m+PpcJAkn9TrGsWR1ozQ9URTbUmddRUkK0nBwi5nI903FhB4AAvDgPY4eD2c7xzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=le3Sd1K4;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26600606A338
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26600606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=le3Sd1K4
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94b067cc4bdso137121485a.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797529471; x=1798134271; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s8It3n+FAS79sfX7MwtRlgCZNR8IZAUDREVMO0U3m1Q=;
        b=le3Sd1K43DvMBNBSTW1Q8oQJxPyesEXhDuxtjGXQ/1gw6mU51iNK6FUXZvZP2NHnLz
         8S7egG1ycyal5Dplgw4nMMJSwkFL175hVjhgXAe4BpotUy3IWUgKdY9C6aeRW24C/5Yy
         uSIE1wEWRg9JxAR9uZcyHUrqBiKMn4ripwnkQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529471; x=1798134271;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s8It3n+FAS79sfX7MwtRlgCZNR8IZAUDREVMO0U3m1Q=;
        b=UYtsE/pegYBgjbhLsu0U/KU7oLfbt/0/jwMtCY/Kbhrn64wauTW6WVt+dAtTnrOsaV
         f6ZMhwlatzTuHzPBDN5MSjyosoBJEQqov+W0iQAjWNKNtRd7YW0RLLdtgm/0GHbxdMTp
         zfJRi9+87Cfh+IPwQmBt36Mmt2WwdAXSuFwS0JIf9RrEtxxwROX5o6OBKeQFA7MPKlk5
         zGPrj9OAN/8DU9htAg9AE+VE+BkBslOu7c7PJEPrdq7WDucKeMnp2tid4UA2fKgqe+iC
         pbcGRRjQi2psXoSDIkDdsAQDh6z0VAwN4gWuE/KmcmKqtJBpjQ46LwRahsN92HAqLBGg
         O56g==
X-Gm-Message-State: AB4q+uG5gjrBo9j1wV6csViEGwsl+qEIR2W3I/9r0l5pTNwotSl3ipTF
	g75+CA/xOaxQVTXXRMr71UGw02FnmAiXqV+Bw6B7qWPUvvwxnxfnSf8JHFnacyomK11eDYXOWGD
	iUnz0SA==
X-Gm-Gg: AZFdTZfk0oxrRJFQHAdJ4qxd7BZVkKBAmrLWUgvxVmu/K3ELG3s1D14345Qec5S24K5
	EJwzssnSU6DPEAnTRcnNUeWNMn9B4iR8JlCB/netNnsRRKmd5J1Ru4JBd3Jym+xpumEfrV+YXm1
	dZIxaviIDXnsb5uubmPSmfOECCQME4cuUyG/HnvofGAsluWj+oREbdpW9I0jxM5epUoTcCz5nO7
	JN8g3ZpGReRmfud3cp+svhhoL5CX2X3gwelcarfIKQ108kXAz4w+sqXtMm9gFVxmB+/T3TMlBgy
	O8rM9t8pWUl+JWFVvdhYf9ub1AnnTzTWDhR+D3yJogpWziEPE8nBFdgH1IwxbNUPWwz7CQsoWNr
	CI6qoCJwaoNBusDNrEvwLuRqaywFGeIF1bP3ssyDuXJZezsikFYvL8g9Rot0366YMk5E1BLLPex
	aaCazr/qbs4Hq09MBFNHI4jL1Eee1JurWnIJwmlr+FRmwmwYlSeA4Wdt5FvVN+htpSqqdlxfVxZ
	3U5yIMLyAUSTH5xuN2w32c35aI70+WkyXt+03qkYO3H0IjTVfUngJ8tVs+FlbQCFRRcSNOsADzP
	QmoOTUwW8J+N+E85jg5OZhIHNgVg6I9M++UOAaMdiDwQKI112HvBiO0zlGwhxobxNhQ9tqUhF2T
	VOtUZVIfiFxfJS7jjzHkVt/Kgi/WDwfz/61T+z2o03luaNATQ/Gmg0wxUXm66ORfeti+tZGAq5B
	AxwLj3Gp7yDRvUgopYpo/2bJa8KTv5UA3QJ5qOySiLhA==
X-Received: by 2002:a05:620a:a495:b0:949:7acd:3c37 with SMTP id af79cd13be357-94f13462773mr358935185a.66.1797529471175;
        Thu, 17 Dec 2026 09:44:31 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554674sm461717185a.16.2026.12.17.09.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:44:30 -0800 (PST)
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
Subject: [PATCH net-next v19 2/4] net/sched: cake: use a dedicated split-GSO list iterator
Date: Thu, 17 Dec 2026 12:43:54 -0500
Message-ID: <QDISC-BA27.v19.r0.20261217123841-2@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <QDISC-BA27.v19.r0.20261217123841@mojatatu.com>
References: <QDISC-BA27.v19.r0.20261217123841@mojatatu.com>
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

