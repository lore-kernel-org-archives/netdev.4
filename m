Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062954;
	b=VRkSWIfBU+L61ueDOWYSXThTC6ZTDqN9vJFgEHSJvLgTaiemiB3hRgHqnOmhcnqpW9PB
	 6SaZotF/OhWDnMmj/zak5zCkC9bBq4AhkMrh8/NazCXrazYKKA0WXJGuCoSEO1gB31kZX
	 8MKX8XObpKYdNWx3TrYXc8tEy636I8sqB/1zjF3G2oK57gdzhsVPLZgGkHVqvtLROLUI/
	 R+geO3LCU/4Ua7CIfSeNXR/dU+Ifw08MW9wjBXXX1YpefDHSedo6Kq63bKagDkAYHfZ3c
	 Qoy9gDQ8qxJTa0enWQ/+jmBVD5gAGF76Ozxb+l50QBxvUPS3KnXT0uJ31Wvk6FkxfCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+9jrBzOU76ZlhsBfrMS1wDLeBrjo4c3Q23qLU9iotFY=;
	b=N1MAnIaM/QEjth1Re9pDGHfb+QG8tcyoU3NwJlcBUJlp/XdcVeTkw1AAJ0edHe+D8J7t
	 E6IbWirICv3+WtQcRWiorZsfFYo78vtLabR4foy/OMjmQRF5DQUUBgH7uSpcP5lVrAXL9
	 bdL1z+9egLhB2K2xQNAcPx4moMaFgC20QfasYa+x3JjwbH0yM254Z2reSWGPRWVjguqKT
	 01J3/YfB24PdXhq+6KUBAmOFssrsytQ8W8v8wV005LZACE/rUa8KOyCG7+h2L8JpfAarO
	 vjNb/4qPzxhi3IthQQ9z6JDDDZSwwrmjXOduafUvllCGSTdpMfGNIlvVvZ0V6poebOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=gXThcto9;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7105606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7105606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=gXThcto9
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b59dfe466bso3676440c88.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796062953; x=1796667753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+9jrBzOU76ZlhsBfrMS1wDLeBrjo4c3Q23qLU9iotFY=;
        b=gXThcto9f2DyRXkF4YpAgGT5jaek73068IR1keTEVX39l0cTQlfzEOmd/DkE4gxIpN
         Z9oQLmyiUW1etoT4lC1r4LHHt3vnNaMRpNz9b96EIldjyeMP+7Nz1KpkAoyduugRkuT1
         EEgkMxu1s76d72siW4hChMpkUzmwXl2zzZF5L5KMeUWsUMafHdK3SMFWVBohsy/jiX0G
         qVg63WZmToB3hm0cPHC4OsumdBnzxa45Jlu2XkpLbGbw7QoLYolBh8bJmspatedT2RWo
         14XNyNiD7o1AMk0kRAfggvP/N5zJihrsno3IgISSZJ+nYmRvPLCOi4H6oiIUd3QayAJW
         z2Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062953; x=1796667753;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+9jrBzOU76ZlhsBfrMS1wDLeBrjo4c3Q23qLU9iotFY=;
        b=Zf4r7z87/GpyX7c+V0085MWatKeDveIh4Pxk+GGj0j1wWwjASIEVmE7ra+8axyQ0g2
         gjZ9gcY1BXynSJsTp/IrMg8ZDhrvjFiicbd/cJ5nFZWdseyt0P6tBcdRTQdZoD9+a+Cb
         dm0FFzNO7+HtSC6tPoJjqW+fXiTFpWE0ZTE8ZU4ldghZRwHZqvEhZ6FYkT1GdyygLTQ4
         CiA/pSb1nHbCDOmF6q0Eaxv/rlAx2A9jsHkWQkKL0bb4IjvYGEB+L7y66ygJEuBpkgNC
         +SD1z1OUhXV4MmYGNAd1gh1qWcrMKnKCLuh3LrrNKiWWTl6zkGdJinF9kGM6bt90u65l
         qQmg==
X-Forwarded-Encrypted: i=1; AL+hErG/JG3sCazLy1V1ZUIYpwc3sQmilh5ETiNOtDNIWUFSjlnqTuFB4eQY+cb6T9E+thoCab2/SXc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aXi4K92jCo6ntOOwKYzQovjRTnfAxZZnVVXYBAe79MTMMCSE4
	nZ+uwtP7rRRmogPm1JotSGdfJkv7qLtNHLVEDHTlmj3YGDglnEWmvpu3E9CDl4/k3t4uBVyT4Ev
	Mrmv03DM=
X-Gm-Gg: AZFdTZdD19XoccxFu/40j4990TV9HeH0HzAD2ETn8a6Gb4n2KfFS6iypjsBR0yxB43a
	WhOz6ylg29jtSG/TD/z4bBRdHEFSUPJhWVj7lGkNt2iq7IykPyyiXvsJPIMEQghyt/m8yni97dP
	EKiJLRyQ9KMC5b1xjkZL1WDlIjN+FAGI3KerIImsQg1Lb2L5N4lneOjiivQTdHFfe/Djwmvj0/C
	9cT12yInJWiwrYqDTYCwFGelz1iP1Mccd7G93LKD4TxKyYqNu1nbJnP3oOyx1dg5awmUnF6jqAY
	gUvgVr8gxQXe3OofsgSWg4Dw4tXivzG/gnyG80l7bJlZefvBW+pkz/zb1ygBwB60nhEeA6fjgCE
	/F5dFRkvTjw6DVv0ER+TzDfiXxbvWJT9G7yH90uXXo8qCPZrWTv7xV4DbhilGhSDT+Iu+7sNBft
	hMp+UR7wUKk1/eHVdsC3HeGJnWKxtMij0jxMDrdDlu/k+npBZ6skLsdRCQ+khoaLoVF8BxnvTbt
	3xfzPMDyHom4Nu7EHTqTwP7SQHZxyNtrWWN8SqqabpsxGSvSEU07b+pLpGW2R9lVVzEXFyKVwpn
	eXnmxCQrJuB9vM6BUnMewkCOE5aGBicFx42ZjaRzkmv7LBxkrGvt9Q2OCd0gQ1ItTN8fZUmtvlR
	WnkJKf75EvH8EBQXk0z7VKzztFw==
X-Received: by 2002:a05:701a:c9ca:20b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1b5568fbf33mr29961204c88.26.1796062952641;
        Mon, 30 Nov 2026 10:22:32 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:69ad:25af:f892:8dbd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm79805376c88.8.2026.11.30.10.22.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 10:22:32 -0800 (PST)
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
Subject: [PATCH 6.1.y] net/sched: codel: bound the dropping loop per dequeue call
Date: Mon, 30 Nov 2026 13:22:18 -0500
Message-ID: <20261130182220.37645-3-artem@trailofbits.com>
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
[ Backport to 6.1.y: context adjusted in codel_dequeue(); 6.1.y lacks
  the upstream WRITE_ONCE() annotations of the codel state. The added
  code is unchanged. ]
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
---
Hi,

This is the 6.1.y backport Sasha asked for. It fixes CVE-2026-98427.
The diff is the same as the 6.18.y one.

Compile-tested on 6.1.193 (sch_codel, sch_fq_codel and mac80211).

I used an LLM to help prepare this backport and reviewed the result.

Thanks,
Artem Dinaburg

 include/net/codel.h      |    5 +++++
 include/net/codel_impl.h |   16 +++++++++++++++-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/include/net/codel.h b/include/net/codel.h
index 5fed2f16cb8d..5542bb18f377 100644
--- a/include/net/codel.h
+++ b/include/net/codel.h
@@ -140,6 +140,11 @@ struct codel_vars {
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
index b2c359c6dd1b..4d5e471472f6 100644
--- a/include/net/codel_impl.h
+++ b/include/net/codel_impl.h
@@ -93,12 +93,17 @@ static void codel_Newton_step(struct codel_vars *vars)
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
@@ -154,6 +159,7 @@ static struct sk_buff *codel_dequeue(void *ctx,
 				     codel_skb_dequeue_t dequeue_func)
 {
 	struct sk_buff *skb = dequeue_func(vars, ctx);
+	unsigned int drops = 0;
 	codel_time_t now;
 	bool drop;
 
@@ -180,6 +186,14 @@ static struct sk_buff *codel_dequeue(void *ctx,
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
