Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062950;
	b=3i3by1iM7ArdUhbKuR1PbA0Y6atj2tYwnEu5LvXxUDqEInKDVYZ17LQcZyhhwBFvyMj5
	 vr9IB1HsC3/x+7rFOlBfpZzMa6Hf1fd/Kpbw0DllZ70aVOPDkEKbdjHw2pq37/3khsVr/
	 W1TQnJSHRnnzKAtVqXhu2e3hMSU0CiT6rAsNd6fo3opAylOdcMcWvVpj1QScpB0GjbliY
	 26HLh2s+pISpvmDxa2hghzkEZ7tPKI9dBv6jiIdMTtYJpXdrwQyTqBImLh5HO8KH8A5Bg
	 MLoSNKeYiHvM9KeuvVgfSrhyMmruU2l0fFIVNPLtWfZo+sWqaQl5wRIpMHLhKjb8t8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9F53mNhRRjlkVgZtm+YwehurHqn1mZ5UNeOOtKNqSOE=;
	b=cQcPIw+/pVydk+fgse0lkKvQ8215TqbJZawGVKnmKxUZK0k9vGS34N4qmQ0+jLMaggV/
	 Gz96DXwppUcRPZk8dsUNZrPY827cU9i88QOm/ZaUiK8Fd6HcbQYlUpK9GVTsqMiej70r/
	 u63tOEufiBYYuDx2UpMSgIr/cE9dXqO5IzS4hZVeFW67zmltBlm3WQdjuv1QmtuK6YHB5
	 +aI4gyuZ3/HG6AEuEVuwdMphd1PXgVhah7vHDx96zL8q4NZCEeNzCql7dNxK0+avKUnnP
	 CsahJpX87LeEuuPPC/1DBwnUINTmsUuWRAQxiRsvLh6Y8+Idt5EVlvF0lgwTLCFnqmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b="cO7i59/N";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F35606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F35606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=cO7i59/N
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b589050416so4353153c88.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796062949; x=1796667749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9F53mNhRRjlkVgZtm+YwehurHqn1mZ5UNeOOtKNqSOE=;
        b=cO7i59/N0Rh1YSDYMAPOMI+I71ZomvkVK3HfzYBNc9c2nNI8mq5P6deCuWQHGhM1RZ
         HgxemgzR/WWHfzTxNqmryVsgZNbP6UEe1nPmObf5EqI72oKPBOe0F4VG0E2mLYJI/8rX
         NP3uU3RPK90ohkcj3F0Q1INBR+g66dOk/1ZW4YD9yrc45cAJMd+hjlzICF18TkHl0jtm
         Xf+F7dXZ+oBk+HVSVRQrunTROCixhZ1w1CF8VT6dVPx8NUE2A/MtQjK1KWvLhT5heqKi
         zUTO3jnVYIAFb4CVj6qh5Ikuz/YXjJ6lVVsJdam8c89svv7gZUTPO3jkXUbGJgDqiZHF
         0p5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062949; x=1796667749;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9F53mNhRRjlkVgZtm+YwehurHqn1mZ5UNeOOtKNqSOE=;
        b=ue9WX8KTQNzaSsElL17MZTOfznp9id42+oonMytLvbLKbTW06uuFrcdAWIAuMGBBfb
         d7qRCL0bGSJwGh2DTLy4tFEW5YC/HH1GWfP0dIl+Mq2mUGopqzMHXGrylSk4YJeAALif
         cgSG+LrY+vnNxC0UHVYn8e9gwiM8qREVxHkdaHd2qz4/eOD6zsINx/spOnWsBWw01SBD
         xs3+SuWi57NZsDS3JcLNNaaY/uTfoZ4Wdss7bZbPcoV3hx1BatUlDUIaezPKY7HpPpuN
         K26iY+hPNkdKznwiYLmdTK3zERkQt44jeiY8CctSTvRltm33jsVnlEfAFA3I40hdLS6G
         lTKw==
X-Forwarded-Encrypted: i=1; AL+hErEbOhP3vYSxXX9DAuBPhGJPh+G/V1GjtfVhput/Z1pOscajRNnKRApx/bvFt7iSbaHChD2N8BM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7/nvnogBaX++MlWAk21v/U6422Ur+NlEKRgrnbN1+c/aUkhlf
	ROtQxqk0A1gu86wJ19Yy6Isi3+kk9df8Hw+EnZFxihyLjoP/uxQtCbWzChnkHofuyjj/4pgRpTA
	1T724ZD8=
X-Gm-Gg: AZFdTZfhlm0F4Zlyb2kte3bAW4kSvu/zETAUXi61Ort8QmS2N/rVXmF5aaIuObcaQif
	AXB1/2iTIppwbY/+8OFKwagLFbeXM/ii+vwu09x2Q5MSxyUYVO5kVlckJkrhPXtAygSh8hCbCz5
	uGGMABZdSCF/0vNhpkxHmT2ziztu/8QV+mIdZjr9LJsTpHrtKnYAL3v+bG7XbN73hyPPRV64Efn
	sEsce/mWTNT3fj/CStP8Lbn8qWHFMOKaNXQ5AYFFlQ0jcXzepjfzCj1Q/ogsbxlRwoqFvdFw0j+
	SxbGIrQUIee5ovecgx1kXTGnupzRv37yjn5SHO7lK1Q3F9PVG50f26GEl6ggbEqRP82txYNIT9S
	TvZEdxvL3Qji1/DbNmB+6NIqyYL82SbfxwJDieqA+l7kRYhaeO98FRxhUmCt2UUk7x4hykp6IL+
	cwsZ87JYNMz/sUP00Y/L5krm4YjwSbhrWGWC9kxkD097llmsfBPlIyK/4bNliLnPvRuWtvVymw6
	I+yQJLrnjMAhciwYXTiA6Xhz66ZmBEpz23349N6ctR8DYBQdhUrXvMYsseD7YPFeE0SLnmvt9sr
	sTxLykNgMUIPP0YdYs4T3U8lqjkP5AqvT+C2Vh2sb3BE+y8nD5f+Us38lgve21N055mxZFbgXi0
	4+n2/JhJr4pyyRMa3mOVJSruZ9A==
X-Received: by 2002:a05:701a:cc83:10b0:1b5:94b9:2c90 with SMTP id a92af1059eb24-1b594b92dffmr11781363c88.27.1796062948628;
        Mon, 30 Nov 2026 10:22:28 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:69ad:25af:f892:8dbd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm79805376c88.8.2026.11.30.10.22.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 10:22:28 -0800 (PST)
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
Subject: [PATCH 6.12.y] net/sched: codel: bound the dropping loop per dequeue call
Date: Mon, 30 Nov 2026 13:22:16 -0500
Message-ID: <20261130182220.37645-1-artem@trailofbits.com>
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
[ Backport to 6.12.y: context adjusted in codel_dequeue(); 6.12.y lacks
  the upstream WRITE_ONCE() annotations of the codel state. The added
  code is unchanged. ]
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
---
Hi,

This is the 6.12.y backport Sasha asked for. It fixes CVE-2026-98427.
The diff is the same as the 6.18.y one.

Compile-tested on 6.12.119 (sch_codel, sch_fq_codel and mac80211).

I used an LLM to help prepare this backport and reviewed the result.

Thanks,
Artem Dinaburg

 include/net/codel.h      |    5 +++++
 include/net/codel_impl.h |   16 +++++++++++++++-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/include/net/codel.h b/include/net/codel.h
index aa80f744826c..183d43c2bd43 100644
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
