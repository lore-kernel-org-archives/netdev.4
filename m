Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457445;
	b=Vo3it1ZoI1K4FxAcU7d4vXqYHSF7JYjP3xpm0cHQdxjxu8kWnqXAQ0IFzreSbbA4GnOj
	 JeS+W8UEN0sURFlyNsWf7+XTebtTNaog13eZm5pkYReXSUjLGyMUEFI919ufOxbeN6cYz
	 sngOat+NkqTqfvXgKuEe9QY352uh2spwz1EpKk7wjGtwYRcLfDg5nHg/ckHyrNdjQnGne
	 A040FyUv+e4IYzJ658boi70EqwksdbwVjCQGrIy3qbgfOvj3NBg9cWo3yoE0Hv1H4i+tQ
	 keFc65rCfHRJoBi249gNQ9udjWCNBJU87SxUiSnuqrwHmPIgDyVKManSbzDDKzjUQLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JH3lpkge+Rj0x0+/08nkGvlyNZr6545IXVUZiwHO+rc=;
	b=kB/4AbqvjG02GqeIrRmqblTBUnMShYhrAf77tviedszrE78uXiOSBHH8rKvHB2igfLoT
	 mNiFddacSaCHqd01HKq6s6YId5ejKZjmwVcmFMUIAJKUBaKRIbDQI7fdk1KoSWxRyO/7s
	 DIsjdURcLCBVLRCIsMPTV57Ogw++SO8Jd+rrmmbq2yDUqCVyJqM7XiP1GZhv32tMdNBa+
	 n5d2qrONxUt6v9XlCmLqR7luG3ks0OknFLVAi3zZnBS12lvhoeAWbykcIkNOz8zQdMb6P
	 HLOYeLnYgcdZz5XV6wVuNZW/Tmo9rMttcWo+n3YyGOF83WT2wJZzivhORF9U77gHj9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6oEd4sR;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD80606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD80606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6oEd4sR
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eff4679153so4426510f8f.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 03:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798457443; x=1799062243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JH3lpkge+Rj0x0+/08nkGvlyNZr6545IXVUZiwHO+rc=;
        b=F6oEd4sRRctLXgsHOlVKm9k2lf0eApmKrY7EcRr721x5SzOjf2Elvlk+JIfrQV75d1
         97anKCNgTWtnjF7LPo0PXjOF8Lh95ynUDYlP+P6wmByddnYkjwYAeeENvlncBhFT0ATj
         znVZIajgKgbJW4nVihuxt8IWWMMdGyaxuRjIGezYbQWUTgGsOra1FBoRfSQl7/02olri
         U8vjDAyCM2Qv5TeHXYYvuQ6A5PSKG0Fn5yjz4id7sRpPQs29PmulgADsHHVcJ6M+4YZZ
         QFk4nHGKlpn1E4tMX0AY3FpwvrDZ5mqS6awKrShuF92hF9asf3TIUsE5ZMdugNzLlHEI
         Otkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457443; x=1799062243;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JH3lpkge+Rj0x0+/08nkGvlyNZr6545IXVUZiwHO+rc=;
        b=iYUG0fPBPoXXMAagUNPPXOWNnnjV+9BkkqVKMGDdWgLjB805Tjh5Q1DQuRx5TxfhQ1
         k7hDi/YOD4cg30GGHGCR2VNGYFrBfBgRa5BsNYgze7doSYOshHeqNNbVPVow7EKu20p5
         woHQOHkKaUJK+IYa67t0MojF7XuVCPdJP8mhu9FxcT4gVbKV5dRP2ImlLYukCabak1SO
         JQeJPwE4ITgJ9Otijafkc/OZ5r5Fur3k94lmMqsR9N6ySipkG6PmszDVGlk8ITHiCmad
         OWCuHyBMZo+4WynaqeKizLAi9dVDqoBA9Wu4P4Zc4I9HeU92E92T4vITzu2LpeQRuUc8
         KYXw==
X-Forwarded-Encrypted: i=1; AL+hErGUQicwaroB+Q0vYOTqfkazmBL8YKwEH4W31if2stcpshpW0IBs13sJ/8HpQUJgSMwshyME1JM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/5oLeVZ/W1yoaQEWNtKN4FJ7BV3byl8OFc20PdE1cybbAi2Lp
	W02D2+Nc2u0FmUYqJZtsTFqz8dVwjSRFW+17DUyuO0n6lxTKck+GsK0x
X-Gm-Gg: AZFdTZeKk7kzMuNv8NzJeRIU3ZV6G9cytlgPgoTON2ms726LHj2Iaebsty7x/6RUZJC
	Txs7G2NC6Fzwl573Gfk1iqSDc6GYpDg3DAFedVxxCA+vfxYrpS33j3UC3T0Xi47D6Wh8Tu/GAd5
	fkEXKhDRxkyqP2QNhU3L/g1troSFhZdoXvjGwIV0yUFubL24IxhmMBmnrA7nyKh1DZIP/3gRAh7
	10ki+zWGt47Kwy8/MOR6xF5TLCQburk/mY793a2UAM3DakCkdQk4qmHlTccYGE64Eh41IGXqgQn
	ic2xWkuZL9Bg0JZTyME8jBgqQMqDc1C12XQ+gKnaIBco0HLbdOy90v6k7ovJLAedRjQkRnOKl9w
	b5S5IHeZ9tjMz87WsauFiJdrtdeFh5xtOef8M9Xl3U/g0nWfLJnPOwIRQhNjuSX5E+0E4D7GPCf
	vHAvvGoYKh0zj6ykeaZrOPtBNFz8iLfcRTgPZj3PZ4PR+Ot3VQDdrAeX6ZY9A3k3G7CNlo2iPA7
	N7OiYv3we3y/szO+LxThL46WAEMzEDO0U9BewjHfdhtcAAcppRE5P4BLaNWaoj3qklC5KiRlTdo
	Zz8FA/47n7yGiNcMCUvTjTeBIQNNRU4tAmtn9iGwxJ57b/8L
X-Received: by 2002:a05:6000:2886:b0:4f1:5806:86b0 with SMTP id ffacd0b85a97d-4f158068718mr14083388f8f.16.1798457442708;
        Mon, 28 Dec 2026 03:30:42 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm44308062f8f.47.2026.12.28.03.30.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:30:42 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mythili Prabhu <mysuryan@cisco.com>,
	Vijay Subramanian <vijaynsu@cisco.com>
Cc: victor@mojatatu.com,
	=?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH net v3 1/2] net/sched: pie: serialize the reset with the timer
Date: Mon, 28 Dec 2026 14:28:54 +0300
Message-ID: <20261228113014.252835-1-omermetekaya0@gmail.com>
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

pie_reset() can run without the root lock when the qdisc is destroyed,
while the adaptation timer is only stopped later in pie_destroy(). The
timer can run during the reset and, for example, divide by avg_dq_rate
while it is being cleared.

Checking the refcount is not enough, as a child of a destroyed parent is
reset while its refcount is still 1. Protect the variables with a private
lock instead.

Read the backlog with READ_ONCE(), as qdisc_reset() clears it outside of
the new lock.

Fixes: d4b36210c2e6 ("net: pkt_sched: PIE AQM scheme")
Suggested-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
v3: use a private lock instead of the refcount check (Victor)
    Tested with CONFIG_PROVE_LOCKING, also as a child of prio.
v2: split into one patch per qdisc

 net/sched/sch_pie.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/sched/sch_pie.c b/net/sched/sch_pie.c
index 6b1ac5c543f8..21fc4e4ef6c2 100644
--- a/net/sched/sch_pie.c
+++ b/net/sched/sch_pie.c
@@ -28,6 +28,7 @@ struct pie_sched_data {
 	struct pie_stats stats;
 	struct timer_list adapt_timer;
 	struct Qdisc *sch;
+	spinlock_t reset_lock;	/* serializes pie_reset() with the timer */
 };
 
 bool pie_drop_early(struct Qdisc *sch, struct pie_params *params,
@@ -431,7 +432,10 @@ static void pie_timer(struct timer_list *t)
 	rcu_read_lock();
 	root_lock = qdisc_lock(qdisc_root_sleeping(sch));
 	spin_lock(root_lock);
-	pie_calculate_probability(&q->params, &q->vars, sch->qstats.backlog);
+	spin_lock(&q->reset_lock);
+	pie_calculate_probability(&q->params, &q->vars,
+				  READ_ONCE(sch->qstats.backlog));
+	spin_unlock(&q->reset_lock);
 
 	/* reset the timer to fire after 'tupdate'. tupdate is in jiffies. */
 	if (q->params.tupdate)
@@ -450,6 +454,7 @@ static int pie_init(struct Qdisc *sch, struct nlattr *opt,
 	sch->limit = q->params.limit;
 
 	q->sch = sch;
+	spin_lock_init(&q->reset_lock);
 	timer_setup(&q->adapt_timer, pie_timer, 0);
 
 	if (opt) {
@@ -537,7 +542,10 @@ static void pie_reset(struct Qdisc *sch)
 	struct pie_sched_data *q = qdisc_priv(sch);
 
 	qdisc_reset_queue(sch);
+
+	spin_lock_bh(&q->reset_lock);
 	pie_vars_reset(&q->vars);
+	spin_unlock_bh(&q->reset_lock);
 }
 
 static void pie_destroy(struct Qdisc *sch)
-- 
2.98.0

