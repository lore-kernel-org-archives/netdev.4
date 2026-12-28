Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457450;
	b=SvIu4+O6jSY6TsanuWjP0880KDMpTWR5oH1de7vYqYG8tF5sDpp5gPdeOCoIo7QCIP6X
	 aqQNTJsz71XZ0m2Uf7BdjqKK5lHXl7la2C5cCa4Jnmyeygr/NNSpC4hg7+tUfFeGiSKaV
	 nqIfiP/xpTokUoiqoFz2fC1ep60EZ+PQmZseA23UCmicoB7SIBddSay+//4WMrvZJNKgc
	 biwmJ1lW1Ze2HdzNM50LIr8Ym+Z3OE0Er/lL77gz/xclVheKzwmanx2s/QCT9INJtvGrZ
	 LVG7jmiNLAcn0cDiTaPhs2ewAGisv/EDCbUUFGXx4OMmMbc1HAsYB7cSlHMM79+Up9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Eidgclul362+pRc8LNDCImQnAuvxJdCoIFQ2FBdxEuE=;
	b=sLgTJAhrI4T6rFqPoW/IOSX+6xDBCQEoCpa0+7+lqriVSLLIiNfgdhE0KVCE3eezE/N0
	 mz9c6P/8IGKbeXzW3wyGW37PMQoA0XPfejR2JhRPowuBoL7J3n1AraFtlb4hYxW71NPvF
	 NdWFP9Q46H4H8OkhY4BvorgpQnwlOE4lP3+IkZOcfw12WKWThpYx3GQbAufhXo0EVJBkL
	 BZeuxh12uOkaGGo5CmCDKwO/vE8Pid/vUkqNGFfmwF7H6ikYvIbcuRCvkzLNM6CuBgegK
	 e3myc5TDJ5NzOEZ3Ya0mDsjghhivZF+iiAD7N8Q0NQi0XlX7d5IctgKdrfXbtULpTLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0neLPCH;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90CA606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C90CA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0neLPCH
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2854656f8f.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 03:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798457448; x=1799062248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Eidgclul362+pRc8LNDCImQnAuvxJdCoIFQ2FBdxEuE=;
        b=c0neLPCHGtTI3+b6DJJ4X+2vjuOr5ZIkp9AtZd57ZRqIvuqUGJ04uwnbP0Aqz7fYcT
         uQM8uIJGfaudanJ2kmjwx9zY5VxD+JE2OFjx1yuh4SVPX9EoSyopIkHHhnn+4Eo1oh5I
         ytumTSxGzbk8a7mVkzI3wUXccLA8/YuficFXxVkzNQ59mBLoYa1voCSxzfniUpA30n2u
         2PALaKsUH7UOcqtZxYur7EyF6tx7E4s4OmrkwaxwGEo/GecTf4yODUEnFXGS/uMkrjNl
         idynMN7vmGIyc1TIwkZLR15PidZ2yQc3h7LzqPmn02TbfVQq3uY2sSEOQwR5RCbqjipX
         RSsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457448; x=1799062248;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eidgclul362+pRc8LNDCImQnAuvxJdCoIFQ2FBdxEuE=;
        b=0mIo/W+hr6SdPOcyMq74vcri3TK7F6zGwhRn3/n00tzyVx4fBnJyphtbynMe9NAjgE
         zoKpYMJl6kdImEdDZ2sQ1z0Ay8hS9q/beSUx7waRG8vGyqlQdmUY0STLSJDCigTik9XQ
         XVuoLnaYty3a3rF2LJqz0PGFxFn5/UxDLVPLthVFavtm3XdvogLPSdjCbPgSoOrkAwUY
         E+D/a4+9YTMuQVPuiWKaMdx24UKpk+h19nqAyVXEFDihMedADw40PBysR6CZE2NWIdHm
         5HUNXVgMLLCZGH9uT1gSIzt1GuE5clrsZpXOvcwF0JiqiVBSPRcWDI8HJSo19XTs2yov
         eJMg==
X-Forwarded-Encrypted: i=1; AL+hErHZ9vOds0AiqdXaIFyakvF+LyeIrDqlr/npb3PCNwzofy67/xL1vG08bXhA4LZgxcaHcqWBHnQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsnEEtgRsoOER0eTaUV7LgW3rDjbluAy0Nb63GR8c7aaOyCTRw
	ZYx+T56zT0fgoU9RIMmnbG55osnJqKMlHURPmAHIiHXrWJO9ZVGT2d51
X-Gm-Gg: AZFdTZcTq9QsyMms/Vjd4bQ7tF2iEvPPRd55t3hmy2j83QlBELWlwZxYQ1hON6Z4ygY
	qI6+iSlIgATQKFayohCEKCvP2P8W04ZftWIjWAcCfQ37Vx6WFGKVlu9SyIscYjTVp0zud8AQbHe
	yuHfXBmObr3u39QfL0VEBFpKTrSMfwvfyHzNZ7+6Lrfe4mxloyRK9WGuGSoPXVgG1YHgSW+fogi
	r74hfo556vdlag5H01MQsiBvofXT7ZhkqqANYo7Grc1L0v999YRYoUn6TebQ3iec17lP/vHV+yS
	Eqh9yXKW2xaa84PmTwpcK3mglNJk8APzBhkHr2cF2zrbjPVwhqhBW45Kdrw1Oj2adnUW1/R7Hpd
	cWIzO4fPPNsa+FDP4sY+R0IZubYCyKjTRsnIqbg8U49jegnmT+uAu5BsCMbTsk4IFgelBkbr/wq
	GbRsZdqMcnE8WOJVkUc+LE7fXLJeiVqCi17B/9qebs1NKbEjopIBEPb+1Bp52etd+gstN94vY4M
	j54wIw41FPXlh4kpDMhXrHo44yESWFqifuyO3QgGIlRdbzRv9hf/UECVUFwX9H7DDsFlQv2rapR
	S6rtHOC49FJAqYpiKVatGzBHkUBYaZILgzoywIF2tzNJSf+a
X-Received: by 2002:a5d:5f42:0:b0:4f1:5344:3c13 with SMTP id ffacd0b85a97d-4f153443dbdmr21802198f8f.53.1798457448031;
        Mon, 28 Dec 2026 03:30:48 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm44308062f8f.47.2026.12.28.03.30.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:30:47 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>,
	"V. Saicharan" <vsaicharan1998@gmail.com>,
	Gautam Ramakrishnan <gautamramk@gmail.com>,
	Mohit Bhasi <mohitbhasi1998@gmail.com>,
	Leslie Monis <lesliemonis@gmail.com>
Cc: victor@mojatatu.com,
	=?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	syzbot+35aa3f316d1a1d6b905e@syzkaller.appspotmail.com,
	"Sachin D. Patil" <sdp.sachin@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH net v3 2/2] net/sched: fq_pie: serialize the reset with the timer
Date: Mon, 28 Dec 2026 14:28:55 +0300
Message-ID: <20261228113014.252835-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228113014.252835-1-omermetekaya0@gmail.com>
References: <20261228113014.252835-1-omermetekaya0@gmail.com>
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

fq_pie_reset() can run without the root lock when the qdisc is destroyed,
while the adaptation timer is only stopped later in fq_pie_destroy(). The
timer can run during the reset and, for example, divide by a flow's
avg_dq_rate while it is being cleared.

Checking the refcount is not enough, as a child of a destroyed parent is
reset while its refcount is still 1. Protect the flows with a private lock
instead.

Fixes: ec97ecf1ebe4 ("net: sched: add Flow Queue PIE packet scheduler")
Reported-by: syzbot+35aa3f316d1a1d6b905e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=35aa3f316d1a1d6b905e
Suggested-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
v3: use a private lock instead of the refcount check (Victor)
    Tested with CONFIG_PROVE_LOCKING, also as a child of prio.
v2: split into one patch per qdisc

 net/sched/sch_fq_pie.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
index 7b588ef6585c..e690d2cf6a41 100644
--- a/net/sched/sch_fq_pie.c
+++ b/net/sched/sch_fq_pie.c
@@ -70,6 +70,7 @@ struct fq_pie_sched_data {
 	u32 overmemory;
 	struct pie_stats stats;
 	struct timer_list adapt_timer;
+	spinlock_t reset_lock;	/* serializes fq_pie_reset() with the timer */
 };
 
 static unsigned int fq_pie_hash(const struct fq_pie_sched_data *q,
@@ -401,12 +402,14 @@ static void fq_pie_timer(struct timer_list *t)
 
 	/* Limit this expensive loop to 2048 flows per round. */
 	max_cnt = min_t(int, q->flows_cnt - q->flows_cursor, 2048);
+	spin_lock(&q->reset_lock);
 	for (i = 0; i < max_cnt; i++) {
 		pie_calculate_probability(&q->p_params,
 					  &q->flows[q->flows_cursor].vars,
 					  q->flows[q->flows_cursor].backlog);
 		q->flows_cursor++;
 	}
+	spin_unlock(&q->reset_lock);
 
 	tupdate = q->p_params.tupdate;
 	next = 0;
@@ -439,6 +442,7 @@ static int fq_pie_init(struct Qdisc *sch, struct nlattr *opt,
 
 	INIT_LIST_HEAD(&q->new_flows);
 	INIT_LIST_HEAD(&q->old_flows);
+	spin_lock_init(&q->reset_lock);
 	timer_setup(&q->adapt_timer, fq_pie_timer, 0);
 
 	if (opt) {
@@ -547,6 +551,8 @@ static void fq_pie_reset(struct Qdisc *sch)
 
 	INIT_LIST_HEAD(&q->new_flows);
 	INIT_LIST_HEAD(&q->old_flows);
+
+	spin_lock_bh(&q->reset_lock);
 	for (idx = 0; idx < q->flows_cnt; idx++) {
 		struct fq_pie_flow *flow = q->flows + idx;
 
@@ -558,6 +564,8 @@ static void fq_pie_reset(struct Qdisc *sch)
 		INIT_LIST_HEAD(&flow->flowchain);
 		pie_vars_reset(&flow->vars);
 	}
+	spin_unlock_bh(&q->reset_lock);
+
 	q->memory_usage = 0;
 }
 
-- 
2.98.0

