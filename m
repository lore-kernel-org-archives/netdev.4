Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620705;
	b=cKhoNw1CPHfyQzYtEds/dk2FA+1q3Nw78FpaZSezU37ZRqr6qmPevywHpFYO8+SRGemQ
	 o4pXSzrd1vixYvplnADbeohhvPToXdXFGNVlZfWSPY3c7B6QikG1HKw1SOzhQb3IDTpq8
	 6K7D0MjYVfaHC4Nk3jziNeNUWj7KKv1fwtMgmIUbVBd84497ODDp8/a2Ek4tI7UKU9yj3
	 oZ+KQ3yKroUSWTXo1skEq1/uMOOnJ6I2MKKoc1yYp1WAM5jajBX0ER87lCV+CBQlKiI7m
	 MUylJf4FBLHDgr9RITxBg7S9mJTPU58+SOZgFJqWtf9CzDwuguMSSpKU9zln3QM1kpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G/cw7G9J54sL6DsPaTOs8s8TFqzwPblsJRAmzcq3Sxk=;
	b=PCVlkadS8EFboFY5N0xvQ9J5Mv4YZNbCosGMLxspnu/oWtzDDR5wsmFwDJgOjq+gPdOS
	 OZzpdg8eRiulq5mUipfjSnGv/Wq4QmBmlDEz6Ra0/yErN9oAQp1HAK2HBUcZ//MSV0G2K
	 QLe7Y25BcSVoRZMdj2N51tSNdqPrrebE/xQZnxsDDRLHbOIp3J8eP4NGrJBQ+HoKINVyA
	 uUnRFBFyCoaVgccPN8OdVnVGE01VJEwTrV3tnHXVgxCFqriXaQFaRYv5xACr5jrpxPsrS
	 y/+hoC42/iKIAUQMz3rK6yzVmvvgN2k3Zi93xwR2LxuwrirlIuSB6dHTLw6mW8gMfWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNPwmDoG;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58543606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58543606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNPwmDoG
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso3441850a91.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620705; x=1799225505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G/cw7G9J54sL6DsPaTOs8s8TFqzwPblsJRAmzcq3Sxk=;
        b=BNPwmDoGWIxTzA8+P3SsFAlyseaptmCBrqjkfnPCZVVKm51jAbDocN5foWrIpxMsRn
         ISalIWTZEZSHovjYU5dJhNQqy0KF4uosk2rjtd04eqNgYYQDTTSJQlFXUKZcC748gPwc
         Ze5s113O6eXkZ/oHffUruLTD5n0YMym8xP6WGbydYIWXAqj01pz4pvJHZBH/iRuCXWE1
         vXOMRbSqlWzOZMK7pJPics5xzjCXCdDjUQmtI5xHtc29mpfU1gFEtsvCnvXmPsD0RCUL
         e30cNohadEPD3XbEEk99T9RH6MZNIcmOwfuIR0FQYPV5IdDECMG7n3FIuaJz5Ov0UYjw
         QR9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620705; x=1799225505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G/cw7G9J54sL6DsPaTOs8s8TFqzwPblsJRAmzcq3Sxk=;
        b=QF/SsGN97w3yP0KiKMnHC3MXghUoEJvGQrz1eRIuz+F0P9aex1mPS0wJK8L9pyRd3F
         uBr4cu3I3zUFyoJJOVkys89R48AiSqYgGXYiRaeie4H/gvogbTE80b/kwtXZ4RLcrKu7
         ts9kR1lv1EQ0r5szsCiOGd/eGvSQqb+nVsjrpPB+/DshxaXMjTsPgGEJ8BkEFLnxqLRD
         8hVOw9P2qR0mGWu81wJWLQEmfWvtJwHU/QEnEawm/OEcsvhK0Jk4Nz86zDFU83MNBgSr
         +5rEsVaRi9BNHlVqtGs+PmB5AKeFGupA/eWAeNyuHUVnN/t5teX6Acm8Ri6cvgBDyoGt
         ApRQ==
X-Gm-Message-State: AB4q+uEIMxMW+Wf6BG3aabH9LHdSH508lGmrsiyBjOrm6ba/gSXmSki9
	xlKk3TzoEXuPgSEZEvfjZGEqyEb3i18TRT+njyXxhBq8k6sgLkpsBk43OIlF/gEUEtQ=
X-Gm-Gg: AZFdTZd4V3BNH0WFS7ulZFQwG0i/KHgX00UCeNt7h8iPADvSw4OApJLQe6i7CQUhLVR
	QfTNDFQzyDgQCIdwk1xc1TojtzZ9W9MfAvmz9+VnXLC6ADfduXNMuiHHM1bPFb7UR4hQYqwYmi4
	+9Nqbva0JdOk8nbkoaEWHhhF+kpLIN/QIhQpupF12e0JldrSNqMTYYnp1jLIyAkCWkBp4oh01JX
	0AayjDmGFa8nG/3CCBHbspbbIPUWxF6jvoGjUWRyiQLAmhMzVGgGm0Edw+EEJOycXTTbvljSNEF
	9IzsI5CpskrLHV82AGNwuSZ4Knc2fOZ5AulsdUbqUm6ByJ0k5A6yBXyh9yxsnHbuCEznQea6OZ8
	M+AvjmxTzjH78J1u7RPeq3lhnzEAWDm5RZuzK7ofA9myuwxcn7Yp73iB65/2M9KIoO7zeENNnxI
	GX94Iak7ZcQKW1Fs/GAxv9PDYtQiPRdGXaNW/ZPXmd1hHsKlGQAPpVWIhHviOyekpE8demg1+eg
	585HsNWGcoUjVgtBrQBD5aJZJit8zf5XL1qeYxBDTT0es8U+tsGXpeTwbn93zx1ITup0JqKEItt
	9zZF0Bp2PJH5u/u7has+MYk/jJ/QTEaz3156g3K5rYHppp9kh6RRtfclsleyxCYinc+9uMk1PPX
	OQg==
X-Received: by 2002:a17:90a:741:b0:3b9:c8da:d017 with SMTP id 98e67ed59e1d1-3bceeef754bmr450419a91.24.1798620704641;
        Wed, 30 Dec 2026 00:51:44 -0800 (PST)
Received: from localhost.localdomain ([223.160.195.90])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6df083f4sm29265529a91.0.2026.12.30.00.51.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:51:44 -0800 (PST)
From: Jack Wang <163wangjack@gmail.com>
To: netdev@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Jesus Sanchez-Palencia <jesus.sanchez-palencia@intel.com>
Subject: [PATCH net 2/2] net/sched: cbs: avoid watchdog busy-loop on non-positive idleslope
Date: Wed, 30 Dec 2026 16:51:23 +0800
Message-ID: <20261230085123.11166-3-163wangjack@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230085123.11166-1-163wangjack@gmail.com>
References: <20261230085123.11166-1-163wangjack@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A negative idleslope returns a negative delay and arms an expired
watchdog, causing a NET_TX_SOFTIRQ busy-loop. With idleslope == 0,
now + delay overflows s64 and stalls backlogged packets on a KTIME_MAX
timer.

Snapshot q->idleslope once, return S64_MAX for slope <= 0, and skip the
watchdog on S64_MAX or overflow. Kick __netif_schedule() in cbs_change()
so stalled software queues resume when a positive idleslope is set.

Fixes: 585d763af09c ("net/sched: Introduce Credit Based Shaper (CBS) qdisc")
Signed-off-by: Jack Wang <163wangjack@gmail.com>
---
 net/sched/sch_cbs.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index 7172bd406ae0..354646d48413 100644
--- a/net/sched/sch_cbs.c
+++ b/net/sched/sch_cbs.c
@@ -153,7 +153,7 @@ static s64 timediff_to_credits(s64 timediff, s64 slope)
 
 static s64 delay_from_credits(s64 credits, s64 slope)
 {
-	if (unlikely(slope == 0))
+	if (unlikely(slope <= 0))
 		return S64_MAX;
 
 	return div64_s64(-credits * NSEC_PER_SEC, slope);
@@ -197,16 +197,22 @@ static struct sk_buff *cbs_dequeue_soft(struct Qdisc *sch)
 		return NULL;
 	}
 	if (q->credits < 0) {
-		credits = timediff_to_credits(now - q->last, q->idleslope);
+		s64 idleslope = READ_ONCE(q->idleslope);
+
+		credits = timediff_to_credits(now - q->last, idleslope);
 
 		credits = q->credits + credits;
 		q->credits = min_t(s64, credits, q->hicredit);
 
 		if (q->credits < 0) {
 			s64 delay;
+			s64 expires;
 
-			delay = delay_from_credits(q->credits, q->idleslope);
-			qdisc_watchdog_schedule_ns(&q->watchdog, now + delay);
+			delay = delay_from_credits(q->credits, idleslope);
+			if (delay != S64_MAX &&
+			    !check_add_overflow(now, delay, &expires))
+				qdisc_watchdog_schedule_ns(&q->watchdog,
+							   expires);
 
 			q->last = now;
 
@@ -418,6 +424,14 @@ static int cbs_change(struct Qdisc *sch, struct nlattr *opt,
 	WRITE_ONCE(q->sendslope, (s64)qopt->sendslope * BYTES_PER_KBIT);
 	WRITE_ONCE(q->offload, qopt->offload);
 
+	if (!q->offload && q->idleslope > 0 && READ_ONCE(sch->q.qlen) > 0) {
+		rcu_read_lock();
+		if (!test_bit(__QDISC_STATE_DEACTIVATED,
+			      &qdisc_root_sleeping(sch)->state))
+			__netif_schedule(qdisc_root(sch));
+		rcu_read_unlock();
+	}
+
 	return 0;
 }
 
-- 
2.50.1 (Apple Git-155)

