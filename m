Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163288;
	b=xeLbXrwEo26xRc7HUkRs3lIvc6M1oLMWwr9IM0rjZSqI1xU7NnBlfgyrBcwukzfp+mPj
	 Tbi/evlQAwvPc/t1daR2clVpez4bD3YSYisLP21t0N4zdDMg3BtETO9REBuPS8vTiXiSH
	 vtfuxoQqH8zHWffifDLEFsYprpmlkbjToTy9ApAee/ssR76vMpmEp+ZtDy6V4A9mkIJ2t
	 bComUfY9RwTwfcG0+IAhlx6YOFXCvoeO284zky2feL3QnkmjLxmtjPKn+tO0EqnlDMbpE
	 M2n4ARipdq3Jf7SU7cNFVWfJt4RvuioqNR539AZLwmdxZTWeGAh39EqJ/cRywPKaoMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=P9Po9eQZ5KlYg12gFWNt25DLNcOqk7oQ6Mu+TC3PyFM=;
	b=g6MpquEPbrydr3ZZ5iTjAU/fJbNVcbDOlu5oFi4QtPwbuHXyEUPEhF9OpqlrpBRh8glw
	 hGM2lPxRbZAFzCTFd1HDZQMu1D1KOWecFEEx6HZKlgoAMkAtA17V0b4qXpnwGOPxnl9Ch
	 jNXijYYZttfu0VuZeNy6BbRA9xcbZ8feTrLnwnlm9tzjnsIR1AhdQ+dzutr5EoCQJgaDt
	 10wMwiRqtqWqmi44Z/0iGL/6gGw9QehEO8/awS7vt/CdFakw9ZvSr6av5Xy+bCapvxLrZ
	 KsPKZM0WeKMpkFcIPYgPlqAK4tHPPP5qe2la2FRpdDN9jOukH3KFr3g49pslIAa7yLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=JHcWUdBh;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CC9606A32D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 12:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18CC9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=JHcWUdBh
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55eb0cae896so6456561cf.3
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 04:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797163286; x=1797768086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P9Po9eQZ5KlYg12gFWNt25DLNcOqk7oQ6Mu+TC3PyFM=;
        b=JHcWUdBhu4O+xcnkZWq7zW6enuATkP74EQWkdkJUcsc97Xle2exROVtHqv0hpEhXRK
         nuHM5m87ASaxPi5powpzlBBLihNeWH9bXdKQHvVfdi/Bfh2L+cA24To5GvEw+VzyvsbI
         exLcezF0HJiWQi0+kzWVJO8XITa0Qb6oaLZLM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797163286; x=1797768086;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9Po9eQZ5KlYg12gFWNt25DLNcOqk7oQ6Mu+TC3PyFM=;
        b=VXpRp+QeJjyy2Ffmd+RIgbA+BrR5UklIhYySTcCiJfHYhl+w6hwagloGDlwyIIGQaI
         tx/FZDuX4OanITiLy0/SHUOMyZs8TfJ4JtrCmRCNF6QT+n8o4hmu/GZ7zJUnc3fgOkac
         LmdHf3tje48V2FMrlqkopvhnZhGyvWNb0wRtnuGYbII/zaArgOtEgG+4/AYl5g0mUjJw
         h7DXXoP44/HXVXQqUy6fXYuHmXxhQ18hiaSiYbEQfU9wN+UYMtmJAgabwDGzk12mjOSZ
         bIPp3COoSMc9hzc6FU9u4IJUT4HY/3AxRW6vjD4QxsHP9g5keGca6c5yB88S14SU1e+o
         xoPg==
X-Gm-Message-State: APuU4Z+mvrf5qBpSvSdTesNCoN1G+KWomA9CHNPEEaCuCn6brYwolwCq
	zV3D+6TWzyYe/Jqjti3euQrttMB5COlV71hLSdVvDoRgO0HIbQypwqDxy7ON9H/JVTL/JN7EMeU
	0bKRdgA==
X-Gm-Gg: AZFdTZd6Dz4EL8V90jp9w1o2W+M676fwt/hckw6Mxqb9tLR2fZWS4T/9CIsVjmCa6Dt
	lAc25l9v2yDv7GRmbI5ENMB68NXSMJaxhPf2OAP3ApAS6O9NvC+uaq3xqZmR2vG414Xvq0dqsB2
	d2Hbghqt2ASj4LvyCbRGCjBZdh3NUx5xCxyt6BVa0sKGLkfNlkP+po1maVSN3zy9/jSGjXDyXEP
	/5d4X87l6pEWGB/0Fpt83ezpH9LK4Mb61Q/n76MB+7rVZWiIr/OvWLSZMnYW8JQJ4+aV1RVeem1
	jPLfmiutho/4CLF/k6YvO5XQ7fJa7Q/ron9ro2cC6qwHbsS57mhISS1Si1R6thEHlAMB+iWnmoE
	2cm2ssB5cWTEJQLEH3c9pU0QJNW7q45o7YiIj76DvpFCLrEGMwXXdjDtjM+h/E6fOLEnws0ZSu0
	+Xw8XoB4pUcfmm9LVhNaEhB4AKbTRBCbtFObvGD/wrvfZf9wVwICahGfnm/VyX9rLlkn6Bl2DVb
	NL8Vs2M4imKB+Kqknw5+G06rxfPORDQwh+mSTsVclKC329FlSZEgzO09kigUOqgdxNHu8ZuN1+t
	ka/5ZMJUh/hQceEMNxFFSCOvrWSOkW0NyJZRXWYaNv2OmmcIjXIsJ18oQ/Qvi8ps2vwQfelrm1r
	sUQ686tvepVtoaniVzwDo/7yCWYodX6JVJUUyTqYskntq1GKgMZ5a1B4RZvr7y+sE7y0eda8/7H
	RViuztjo/OYXasQW+ITtsAe6ffbNkbBqUSjrxuVZX/2dbXewk/IwVDTcrCrM0/fCs=
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-55eab4d1f0amr59691951cf.3.1797163286360;
        Sun, 13 Dec 2026 04:01:26 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd62944sm14359521cf.19.2026.12.13.04.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:01:25 -0800 (PST)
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
Subject: [PATCH net-next v18 2/4] net/sched: cake: use a dedicated split-GSO list iterator
Date: Sun, 13 Dec 2026 07:00:51 -0500
Message-ID: <QDISC-BA27.v18.r0.20261213053114-2@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <QDISC-BA27.v18.r0.20261213053114@mojatatu.com>
References: <QDISC-BA27.v18.r0.20261213053114@mojatatu.com>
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

