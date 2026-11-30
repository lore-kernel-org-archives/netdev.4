Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062956;
	b=Y6jbXjdrIthxs8cz1gqbYhDWd1dUZ79q1+SkurAMF03dM8fVA5bmPt9bf+h8BbBjzdLf
	 kO/rDy7ffis/1WgJXnn8ccxetULh/PE+IAu6svGFFHN/PKLqD27Jnw5atVjyIQo+sYgns
	 TEEcSv9yBZgC+pSoJLC0TOSB1ELYMRA9dTMVVrjF6SNxKCdIkpNuAcyk/Up1dpySj0vaw
	 GIM0KDECSoOorS7IAJ2OuUpqhs/M8f7gY6Tf3WnArI5LKscNUtqB5hjOQJFwhDbDFvSHB
	 OUfc5sw3ivGXp0xAihe40/iBjMpuUNsxKAD2KWO+Ysh72EcbfnYkfm7rDNsE5wVh04A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pIMbneMIQxM0n37iTIPd1vpX4aQWkx+6/dkmApN+eiE=;
	b=3uclppbN5q38iOh1ODdgIP27SDHOtWfxUylZslXZeHtMWZAeq4gz5LZX5V8wlZg9Q4/0
	 Fg5zissQXRXPWidh98YGPuhK3Eb6KI1hl8NKstHEslsivqxI6hMH3ZzzUGRmsT+0N3U/0
	 9T9CToHOzqlSeA1MUARMK+IM/BpZbp9IVfU9wVfS7oYhZ/scyG2lW2FgvL+ora+qAVE7k
	 TnnopDzdu4vR2lgzfzZSokgKR8mUM3MEe1h/j7LebgDo6d7egyCJbcST+rVVE6b0bgyPN
	 2T/X1jrSv5QEtjHf47o/vh6nZixZqL9SIAolpSyoOY9bxzwPsHb3Cd58ntQUBlYX/Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b="RVBq/FrM";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BB9606A333
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BB9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=RVBq/FrM
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5786e099cso10603035c88.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796062955; x=1796667755; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pIMbneMIQxM0n37iTIPd1vpX4aQWkx+6/dkmApN+eiE=;
        b=RVBq/FrM4G7MpIJ0b6L5nJSOF7MRi/AjhPTib3PUAD/Xh+8p8dW3CFtKyVtyDWVWDL
         ERDAHWjj5r+myzpYjfF1I2T2Rsei/VlM2coVDLVYkBdrPlJ/WlKu2AwUdGwuuKrOb5/+
         5C+lozAxYkbQE78QlamLVoKgHxemuVOcyPmY47q7mKAhEKsUK/oG/3+kEDAPZd+MaAm6
         NFam0F1QAiMUs9QpKeSb4jCaJXa9QuWTgmXUqPRjIzzcFmLNyl3t2AIYDrfFaq6Ya5xF
         GssldYzbkO0e6W2TDW+InzzZAEzmZ5+eE8JKgF0Kx8QoXWInPAElaZeXCzyC2CgzwCQp
         1QCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062955; x=1796667755;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pIMbneMIQxM0n37iTIPd1vpX4aQWkx+6/dkmApN+eiE=;
        b=s3ryeR33jYO2mY3nGChdVzDIn4CrYcDT1m7A+QYU9Br3+FTN/psErnT6HRa2/3O4u6
         rcxxIbmVeHarpBc47kuvdlYThoZBcgoaaclcHjRpwaYOlpsF+hvON25QeXeox/5j5nZV
         bYKP3KdbKU+hG/Iap1nB8zTHPlCHi+CdrSDdjl7+joDOjdChh5Aq4bmcHheTVLW67g67
         w7+5GOmoRUAFehjVbj+u2p5ELjCseQ/NPVIhMxCeczpspdhzS34lmHLUF7sqvbGA84aF
         /up3AzMRMkEMiUtKyUCOeiPoU7s41c1iz4NaeuhTmxVDJDseZMHD9Uq9KF6wp5qIFYao
         iFGA==
X-Forwarded-Encrypted: i=1; AL+hErFR/umLtCOPc2MQB+kDJKDHNwc31eVtacvCS0Av7iHS5zshejDv6vy2NBTjwwmpFP1kMOYtRQc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mydToaYpCLaA3XOen8m+mnJa1YnfXXjDNHYKCflZvUH2LYLIq
	I6cfZIlNE9p0j/i0OZV60r5uWDUjZGnJs51wjKxmqn8eswBJg7UNexsuTYHlp9y6qiM=
X-Gm-Gg: AZFdTZfUk3QwHbvAAsfjRIuvGaW6Y6VmieIXQBv9ACMnAS2V3dTVLyZckdpymJ3QKCl
	4+dlQPfTkVngdp6RslW5PphA8eGN+7DRHbz2lF01LNNeUaGWN7QOyGimeEmk4vk+thB+Ab3Sn4C
	irqJoe7Ed6IHGFwLRYy3UCe+PCTOVm8r+6XM4tgZBWIP+Oqe22pbeuAv8yt61mBhkdYXT91vz8M
	hWfz4sKcnRAdqL+WFOcJUdV/lYqdC698K7NHpTVywrWqwsF8vRmaqd67qCCPSoxSLELIzX6Swv+
	rW7xghSRZzApz3qCx093sg4BWQLDm1LUaBU6DQVVLcfsT//3GmVyAomFoSRP+il7TpbUFIgpRqF
	khtw4nM/BCytlajT5Rro58pJKlofNQbCWOI0wnE+NYX+P8zZV04854jdkgF68f7OJeh9guiDBvi
	7939qaYsOFpIKGCVIuFyA+yESfwXc/fEwv+/ZXBTJ+IajNatNlmqn76y5gmzxpIg9SqttzUH5zm
	JY6ZPDILv42BgXoUr5Nip8Ka64P2B6rdS5fCVn/n8eZnpxEprcWKOzoB0bTThgKzAqobFRvCopu
	GxAOBS3i18JwM5cG1IqAloyTDGSbcK/T1gqsNc2dGVQHOu6wBUnN8RtFIHGIGaWRV7Lk6BNiwuj
	ytixKB9QqgFHUNSoNhU/8skVUmQ==
X-Received: by 2002:a05:7023:a8b:b0:1b0:430d:d81c with SMTP id a92af1059eb24-1b5568feb77mr33680349c88.25.1796062954512;
        Mon, 30 Nov 2026 10:22:34 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:69ad:25af:f892:8dbd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm79805376c88.8.2026.11.30.10.22.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 10:22:34 -0800 (PST)
From: Artem Dinaburg <artem@trailofbits.com>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	jhs@mojatatu.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	toke@toke.dk,
	victor@mojatatu.com
Subject: [PATCH 5.15.y] net/sched: codel: bound the dropping loop per dequeue call
Date: Mon, 30 Nov 2026 13:22:19 -0500
Message-ID: <20261130182220.37645-4-artem@trailofbits.com>
In-Reply-To: <2026-11-26-1-daily-reply-0010@kernel.org>
References: <2026-11-26-1-daily-reply-0010@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Sat, 12 Sep 2026 14:08:30 -0400

[ Upstream commit 7f4a5ec6258fd7c92633ec4b0493fc51166d9398 ]

The CoDel control law schedules the next drop one interval/sqrt(count)
after the previous drop, using the configured interval
(codel_params.interval). For very small intervals the scheduled step
rounds down to zero, so the dropping loop in codel_dequeue() never
advances and drains the entire backlog under the qdisc lock in one
call - an unprivileged user can trigger a soft lockup this way.

Fix in the shared codel code used by both codel and fq_codel:

1. Make the control-law step at least 1 tick so the dropping loop
   always moves forward.

2. Cap the dropping loop at CODEL_MAX_DROPS_PER_DEQUEUE (256) drops
   per codel_dequeue() call, resyncing drop_next to now when the cap
   is hit: the catch-up owed to the loop grows with the idle gap and
   the backlog, which no interval threshold can bound. This is a
   deliberate behaviour change after long idle gaps.

The cap applies to fq_codel (4b549a2ef4be) and the mac80211 TXQ path
(fixed interval, cap only).

The target sojourn delay (codel_params.target) is not validated: it
does not feed the control law, so a sub-tick value is aggressive
rather than deadlock-prone.

Conditions to recreate the bug:
  - tc qdisc add dev lo root handle 1: tbf rate 1kbit burst 2kb limit 1000000
  - tc qdisc add dev lo parent 1:1 handle 10: codel interval 2us target 1ms noecn limit 1000000 (same for fq_codel)
  - unpatched kernel: tc accepts it; a UDP flood under the 1kbit tbf
    soft-lockups (watchdog: BUG: soft lockup) while one
    codel_dequeue() call drops the backlog under the qdisc lock
  - patched kernel: same setup, at most 256 drops per dequeue call,
    no soft lockup

Testing: claim reproducer and interval 2us/3us variants run clean;
tdc qdisc category passes (see the selftests patch).

Fixes: 76e3cc126bb2 ("codel: Controlled Delay AQM")
Reported-by: Vega <vega@nebusec.ai>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Tested-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
Reviewed-by: Toke Høiland-Jørgensen <toke@toke.dk>
Link: https://patch.msgid.link/QDISC-1L5H.v1.20260912080102@mojatatu.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ Backport to 5.15.y: context adjusted in codel_dequeue(); 5.15.y lacks
  the upstream WRITE_ONCE() annotations of the codel state. The added
  code is unchanged. ]
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
---
Hi,

This is the 5.15.y backport Sasha asked for. It fixes CVE-2026-98427.
The diff is the same as the 6.18.y one apart from line offsets.

Compile-tested on 5.15.226 (sch_codel, sch_fq_codel and mac80211).

I used an LLM to help prepare this backport and reviewed the result.

Thanks,
Artem Dinaburg

 include/net/codel.h      |    5 +++++
 include/net/codel_impl.h |   16 +++++++++++++++-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/include/net/codel.h b/include/net/codel.h
index a6e428f80135..025e1c6abec1 100644
--- a/include/net/codel.h
+++ b/include/net/codel.h
@@ -137,6 +137,11 @@ struct codel_vars {
 /* needed shift to get a Q0.32 number from rec_inv_sqrt */
 #define REC_INV_SQRT_SHIFT (32 - REC_INV_SQRT_BITS)
 
+/* Cap on drops per codel_dequeue() call: the loop's work depends on the
+ * idle gap and backlog, both outside our control; resync when exceeded.
+ */
+#define CODEL_MAX_DROPS_PER_DEQUEUE 256
+
 /**
  * struct codel_stats - contains codel shared variables and stats
  * @maxpacket:	largest packet we've seen so far
diff --git a/include/net/codel_impl.h b/include/net/codel_impl.h
index f7615981d39e..6e9c91b8c56f 100644
--- a/include/net/codel_impl.h
+++ b/include/net/codel_impl.h
@@ -89,12 +89,17 @@ static void codel_Newton_step(struct codel_vars *vars)
  * CoDel control_law is t + interval/sqrt(count)
  * We maintain in rec_inv_sqrt the reciprocal value of sqrt(count) to avoid
  * both sqrt() and divide operation.
+ *
+ * Clamp the increment to at least 1 tick: a very small interval (or a
+ * large count) can truncate it to zero, stalling the dropping loop.
  */
 static codel_time_t codel_control_law(codel_time_t t,
 				      codel_time_t interval,
 				      u32 rec_inv_sqrt)
 {
-	return t + reciprocal_scale(interval, rec_inv_sqrt << REC_INV_SQRT_SHIFT);
+	return t + max_t(u32, 1,
+			 reciprocal_scale(interval,
+					  rec_inv_sqrt << REC_INV_SQRT_SHIFT));
 }
 
 static bool codel_should_drop(const struct sk_buff *skb,
@@ -150,6 +155,7 @@ static struct sk_buff *codel_dequeue(void *ctx,
 				     codel_skb_dequeue_t dequeue_func)
 {
 	struct sk_buff *skb = dequeue_func(vars, ctx);
+	unsigned int drops = 0;
 	codel_time_t now;
 	bool drop;
 
@@ -176,6 +182,14 @@ static struct sk_buff *codel_dequeue(void *ctx,
 			 */
 			while (vars->dropping &&
 			       codel_time_after_eq(now, vars->drop_next)) {
+				if (++drops > CODEL_MAX_DROPS_PER_DEQUEUE) {
+					/* fell far behind the schedule */
+					WRITE_ONCE(vars->drop_next,
+						   codel_control_law(now,
+								     params->interval,
+								     vars->rec_inv_sqrt));
+					break;
+				}
 				vars->count++; /* dont care of possible wrap
 						* since there is no more divide
 						*/
