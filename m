Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491289;
	b=UMItqYuL2UFtDYIQSnIwT8GcVm8u9zxKxmma8R+KE8fXa40NbqYSo1AmB77M+cCtTanm
	 Y0LxpU5EvBepNiiH6q+J69PnB+v7M1Kl+N17MDGwJywUqSBk+xAoWmFKERc23q1qRD1OD
	 c1ndrTQDBjDVxiEqL9lccl0mFSlbTjf3fKkTdlTniaccTwECWh6yPSK/wpu7rWzJgmEew
	 uynHltQAwIQi/PrWj51w5zqyOyaEaux3dEKwGjTyDTlTQ9BlwhYvbb1j5H8SSGyt0jz37
	 yeAb97dKRc7AUE5Z2iOXaPAUJHlYXfP5JI6hJIGoCLnxBXlpN1yV9hzs4lOcGHtVsYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vQelcEuqyW64SaLRt+Djkwur9e0G+0Ni2ap/WcXwC4w=;
	b=T1215Mtc4JOQ9HNujMt0RdLHBE/J3vd9L/q6oLOFDSAoX/v0tQPOz9XW+ibijWmIWtfq
	 7iIOQDmjlAxgDicgxk48qyR0wENiTamJ7C8ThetMU/Mb8T6OU1g0MBjFUvEsf+YkFSoel
	 ij+PPDytWAcvUO5X5dllKK0ELDiYbP0fsp7WMvsIcyPaAMHSMqfN9QCCbpJJu3disKh6c
	 6h723UY2rsfO9/0UZ1tqnjrnRiBrQF7yH6DCdJ4lL/w9CFVbbgJU9Z6p7mFpTGuJwVoWi
	 kKBM1rIb07oHx55OQ8anLulCAxHbDoABIs7weQ9sZPy0aQfet5kwAlV72IG9SjZDMaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=P35F6XTc;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C159C606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C159C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=P35F6XTc
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f0207f83a3so995076e0c.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796491288; x=1797096088; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vQelcEuqyW64SaLRt+Djkwur9e0G+0Ni2ap/WcXwC4w=;
        b=P35F6XTcdO0jWATPUySLpk8gJtDY515EZB6oABjMC6jHm7avxFiqLs9W5lW0o9zZRI
         vkMtHXHfa4BLWrJINg6P0lWacFwKXcjJaSfu4FQNcWKHmDsKfIxpNiK6vNX71KTjiNn5
         TqZdKB1YqtsIq2yDzyKbUCm9enJbLq1vNXcjw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491288; x=1797096088;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vQelcEuqyW64SaLRt+Djkwur9e0G+0Ni2ap/WcXwC4w=;
        b=1NZKdwK9PomgA45ID7k8VJ0IMl8xUoZKSVHzXK3qcd1zeU6Eqode1jsa6OJo6srUQA
         6gONm2s3YmYiNIcEkHOwBrqUCZsmMealsPsouqfdPNKAaikXzI4RFlJ4C59q1deNwzCO
         6EraTjQ75FoB7UB6zsAWql3dhQaS2yiZG7SWaOSYrtNcJZGgB7WCUELxK+P8oOD7qJBh
         q6H4A1WoRc0mfozwSvDIvqy6nKWKbJ3U/hWOLE6i8et5UeZktRrEIweYENT4GEjScc/g
         eWERI6NCoEApcxkYzNq6pcUAN43g29KnARs80psK0L06IPHuczX56fxbn9+iMOYcV1fH
         Hm5Q==
X-Gm-Message-State: AB4q+uEI8xB93Igjlpl0RDr01Vq/kDXMXOvszh2F7IHWyQaDqVMj/iM8
	6w/L9xezF8X0DAxymWBfm2uqoAZ1aU7kFFXdbpchHKmVJicN6C7CUL5eIZgD/SYiZPYqmVLYk/M
	4ueQSFAY6
X-Gm-Gg: AZFdTZe0I1UzGV3+qHRjXR/Ovv+OJj8cND32N8a4GHFTAeZynFPmfT/+za4++MfBuwp
	R9aGQHJO/H0ciB43uUz1P6QdXpZiEKjf7L+Ya9OoETuwchTysQmxcKHBlc29VocgQ4nFqiTRa6O
	bzdixSIbI+AMZi/xpD4d4XvVproHjrEfT/qpdJoNx/uRoTln9mHYmna7sxWb9Lm2fLLYCPvrDlp
	7s9pNU9DBf3MXZwsDdF/K2oobdvWCrOR4AlXrr0LbCHFMTnETXP56oSs3bhzOiILNOsJRTmEUV1
	DgjP2vn/tRsO1PW40XOXXph0YY6EdBjahtymN6j0MGUe9QxyfXJWErhXeGmETHi+MvkcUFJKImf
	/ygHlmR7J2cD/OXKxu1mLNQ0D8eY8907FeuhvaNSp+jMP1RbFaWQYuA/mJ6BRHXWmu3haKfzem3
	+BU5ardiJVBtnrbs3i2bH24JFKpZFAkgYZARMPLXr5I9KozL1pGjp0WcWBmaNGxMfNRcwtW8I63
	RMQ+zq2j1YgMtXvosvTBiPnkx2wSTbSCp0qUAhSlGW+Frf+3WTyze+01e5fDSkF3jm6tnBDY7jK
	YYjZaI8kzWVVCo/mJRXXlhIrXZd3UXAoravAz0n1GH2HnsEyaFZzm/O8Bh61o7xe6qknVJml7Jt
	XksqEWNcxYZEnkvCKgCRnlvCIBKJTtdTiCwpfB4tk0pywky550D9Sj/VPrVfjrPlo9WcehsV2
X-Received: by 2002:a05:6122:e468:b0:5ea:e18b:678 with SMTP id 71dfb90a1353d-5f01cfaa23cmr3698999e0c.6.1796491287757;
        Sat, 05 Dec 2026 09:21:27 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.23.9])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3ecd41sm3852997e0c.12.2026.12.05.09.21.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:21:27 -0800 (PST)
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
	Jussi Kivilinna <jussi.kivilinna@mbnet.fi>,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next v16 2/4] net/sched: cake: use a dedicated split-GSO list iterator
Date: Sat,  5 Dec 2026 12:20:17 -0500
Message-ID: <QDISC-BA27.v16.r0.20261205113823-2@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <QDISC-BA27.v16.r0.20261205113823@mojatatu.com>
References: <QDISC-BA27.v16.r0.20261205113823@mojatatu.com>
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

