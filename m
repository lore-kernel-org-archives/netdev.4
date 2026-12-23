Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015743;
	b=g7KzOy5FAg2FOntmIM2Dww7ImmDB986RyxrjpwhQ646S2IIRNBf6IzScM8TYsKh1P8GO
	 CRxlZglCWo5+A4tcHtxSKrjevgF+hjZep55iahSD7P1x0X5nGOBbisbo5iJr6dgtI3W/m
	 9Jr6LzVesDnT3vLkdor8h4Bh0haDMDiRxcroYxBqIYN2I8LLDjPTKTP6Td/SgICMIj7IF
	 xt7swt8QwvGsGryewF0aRegc++Uq1+3ANYknJ0e/q7LTSO46mGQq1rcdx52xewxf/cqEM
	 USdETpTBMljKHTGf+CMNV3CNMjLYnYvLLNBFJHga1Gxd/7Wv4e0gpkoi6TVqVgovBzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1aLlc9hlCDd+aG0pig9jb3ex90aDyBJ/XkPqIQw4WFQ=;
	b=41tAdxpT5kHk5jC9QMEnbTWwJCpGNRdmBa9ZOLms8xxOBwdwH8EhXzC4fju/qFlbJ6UH
	 AunCtJB3jK/oaMo6zD2qDy/6abKYbgKcuFb1i1Hn/GqizFK92EfoMK+XdGXlNflkqze+6
	 y7HEqVGmkbZSBHbnbICOJfKL1eZ1vEgE7YLMfmAxzLn7blpZutTft4gggWoYCqG6euPrf
	 hsdOqFR933THXBH95DbSt704EmA4NyH5bZS/t8mLXg09nj3LQapSpB0HX1lWdzh+sbKff
	 25HhGNLvKRoVh7V4XgXIHXFlr3Pz3gPkIBgER5MongSljsgGkdLrIxv6HtvAjEaVW8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFTEhC1m;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5488C606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 08:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5488C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFTEhC1m
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so1235895f8f.3
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 00:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798015742; x=1798620542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1aLlc9hlCDd+aG0pig9jb3ex90aDyBJ/XkPqIQw4WFQ=;
        b=CFTEhC1mC2hbxx2p5yjbnWrxGweUqiC6sA4t+ZtlROEkhDZIH2BkWJwfsRbmPIda82
         VRpqYJq1OhjuRQkYFJmk8nTehN9ZzcRm3elZojs4RiI1Nes51oqj//uvo1XZTKk07Vi9
         LTdYicufWsnWQ6u3WCiiViSx0LVfFYhmcmn7i8tdp0o2MSvdWdT9X00tflgAorff2gr4
         tOaESRh1GT9hEo+VEsG013bym65XSF9fuOaWNYB1IrPwRyyDT1jhopRM4wXVwrdZqFqT
         l9fYAoKUxRKqg9wo4wVveiG7oahvsv3qjqjD0sdjQMc2s+mi3KTqDzcuM1sPpMsnZfQ5
         N/oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015742; x=1798620542;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1aLlc9hlCDd+aG0pig9jb3ex90aDyBJ/XkPqIQw4WFQ=;
        b=sziJ3xuBZVHFjBhLBTKX9G15GczOzvnKYnx6ymkWN9j0kIV57IBg07iXTzfJ+J3jjA
         7VxGFWzN1OgrrIBXf/6E/8omHhLPSzpvRws1vnM3wXPp4013z6UVxqAVkhDekiI5naL+
         e7eViq+fpr4abGkfGrrkX+Pndp10qIgG2MS7BVMao2eDd0GU92L5bUiOTmZWI2Nd4FJl
         yZ7zkDfeFnWnNR5bc2SG9I3I+K3LYq3KvPAiIzvJWgRPmxQ0sDi1+qN/vy05AK1qI3Km
         71i7CdKLEa0aOlHdcNupVfPGN89Sh7HSTlwhRMKPXna0pN0SwQWkzq18p/6NCaIHPORG
         ujGw==
X-Gm-Message-State: AB4q+uH+e8pMwLsiwQ95ojmFQdN8i1aRRG2KSuTwrCsNCOSn3XcYTGHY
	FXsmIU6mxl+S3JVbFiAOyZqtld8ZzHDAPmj/+jQJ6m65e+BwWLz+FdOSNfRI7tWkF1IKtdRr
X-Gm-Gg: AZFdTZfNqmgczTfPIRZ87Ki+fosgGox3bQmW6hhq7do7FAMdNHSqbQhbmAVDZv/7xjw
	UhWrw5yPpv/AxLh6QJ56k0QOBFxgVkqEKBt83if14E+VWIxnqYGNnnCfRXUH4eM5Lctf4W2jjSE
	nmi5a2sIzRP0nV3bLyeySD8tf8m/GMYt2yFCLafpwAeIxmJZPpwesFp2r1ycxjD8fTWnQSaYsPR
	FKRCQX8wFVdQGaNL8iD/Izsympp/yiENaatTMdvUr/nqm8lneRsYBWAk8QJ6cFhfyloz6Wogyyv
	2DjmZLVutUec2rRtIBxGKO5av0QJNZmXkH6b61/IlMoL8LlOW9jrdt5iYcQIqi+dWc1VphN82UT
	puBzHc3Jpk4qz32/on/RRDygukcU7Jk3SWLRr0ueKkZMUMmDmlZWqybRBfEbgd1bocH6z6Wzg8h
	D1X05CGlL4Do3EAox6vCME8pUHsA6vkgUkvK2WLhO+a8lwCOY2OsR/d64kzLGVSXCHVGni6H9Oq
	3frAdyZMHS2CvAwb/npMxQ7Tvg2nI8k71mv9VmyTcdtFNeRpccnYPGr2umq1M/ih0wYOufbcha3
	Cb4tXzljhiixXCp6QCegV9olpUmnwbdGSiywoUxQC/zQyjojrvQ2M7wtgaxNl1N+5YLeTils4nx
	s7X2fSwntrib4mK5eVof4COXnVo/otuG69MztgWhNGuAR2Bhdz3Evww==
X-Received: by 2002:a05:6000:2ad2:b0:4ef:fa23:1526 with SMTP id ffacd0b85a97d-4f00dc04b2amr5409360f8f.42.1798015741415;
        Wed, 23 Dec 2026 00:49:01 -0800 (PST)
Received: from localhost.localdomain ([176.33.253.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm11958563f8f.47.2026.12.23.00.48.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 00:49:01 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"Wong Hoi Sing, Edison" <hswong3i@gmail.com>,
	"Hung Hing Lun, Mike" <hlhung3i@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Tobias Mueller <tobi@cryptobit.ch>
Subject: [RFC PATCH net] tcp_lp: use the RTT to detect a growing queue
Date: Wed, 23 Dec 2026 11:48:48 +0300
Message-ID: <20261223084849.55282-1-eyupcanakman@gmail.com>
X-Mailer: git-send-email 2.50.1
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

TCP-LP is meant to give way when the one-way delay grows, but most
connections never do and compete like Reno.

The delay is computed from the timestamps of both hosts, and two things
go wrong. Since commit 95a22caee396 ("tcp: randomize tcp timestamp
offsets for each connection") it also contains a random 32-bit offset,
and sowd, which stores the delay << 3 in a u32, overflows for most
offsets. The peer's timestamp is also scaled by LP_RESOL / remote_hz.
That is 0 whenever the noisy estimate of remote_hz is above 1000, and
the peer's timestamp then drops out. In one trace this hit 8947 of
13969 ACKs.

Use the RTT sample instead. It needs only the local clock, and TCP-LP
now also works without timestamps. The price is that a queue on the ACK
path counts too.

The inference period is now three times the last RTT sample, in usec.
Clear last_drop when it ends, or an old drop looks recent again once the
clock wraps.

Two more changes are then needed. Restart the average after a cut, or
the old samples cause one cut after another. Outside of CWR, Recovery
and Loss, lower ssthresh as well, since the flow otherwise goes back to
slow start.

Goodput of one TCP-LP flow in Mbit/s on a 20 Mbit/s link with 20 ms RTT,
seconds 5 to 20:

                                    before   after
  with a cubic flow, 300 ms buffer    12.2     0.3
  with a cubic flow, 25 ms buffer      7.7     5.0
  alone, 300 ms buffer                19.1    11.2
  with a cubic flow the other way     13.1     0.4

Lower is the goal in the first two rows. The first one overstates the
gain over time. After a minute the old code, like a Reno flow in its
place, is down to 1 to 2 Mbit/s, while the new code stays at about 0.5.
With less than about 30 ms of buffer TCP-LP still mostly does not give
way.

The last two rows are costs, and there are more. The first ACK of a
connection causes a cut, which ends slow start, so 1 MB at 100 ms RTT
takes 4 to 5 s instead of 1.1 s. A flow alone gets 40 to 50% of the link
at 2 or 5 Mbit/s with 20 ms RTT, at 20 Mbit/s with 2 ms RTT, and with
8 ms of jitter on a 20 ms path. At 100 Mbit/s and 20 ms RTT it got 62 to
84, where the old code got 82 to 96. With other tests running on the
same VM it got 33 to 72, and the old code 54 to 95.

Tobias Mueller reported the bug and, with the help of an LLM, found the
overflow. Reproducing it exposed the scaling error. Both were seen on an
unmodified net kernel, without error injection, in an arm64 VM.

To reproduce, chain three network namespaces with veth, offloads off. On
the middle one, r1 faces the receiver and r0 the sender:

  tc qdisc add dev r1 root tbf rate 20mbit burst 5kb limit 750000
  tc qdisc add dev r0 root netem delay 20ms limit 100000

Run "iperf3 -C lp" and "iperf3 -C cubic" together on the sender. The old
and new code were built as modules. Kernel selftests were not run, and
neither was a test on real hardware.

AI assistance: Claude Code (Claude Opus 5.6) investigated the bug and
wrote the patch, the test setup and this text. I reviewed it, and ran
the comparison in the first table row myself.

Fixes: 7c106d7e782b ("[TCP]: TCP Low Priority congestion control")
Reported-by: Tobias Mueller <tobi@cryptobit.ch>
Closes: https://lore.kernel.org/netdev/010701a247f8191c-62991c92-fc30-41b5-9657-12ad8cf037f3-000000@eu-central-1.amazonses.com/
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
Sent as RFC because of the costs. I would like to know if they are
acceptable, or if you would rather change or remove the module.

About half of the slowdown from traffic in the other direction comes
from the ssthresh change. Without it that row is 7.5, but a flow alone
then gets only 5.6.

Other slow cases for a flow alone: at 200 ms RTT it was still at 14 to
18 of 20 Mbit/s between 40 and 100 s, and a rise of the RTT from 20 to
200 ms has a similar effect. At 100 Mbit/s and 0.3 ms RTT it got 57 to
71. A connection that sends only small requests ends up with a cwnd of 2
to 5.

In CWR and Recovery the stack still overwrites the cuts of TCP-LP, as it
did before.

I also tried 48 random emulated links with 5 to 100 Mbit/s and 2 to
150 ms RTT, against one cubic or reno flow. TCP-LP got less than 20% on
22 of the 23 links with at least 30 ms of buffer, and on 1 of the 25
with less. Keeping the lowest RTT across cuts helped on some of those,
but a flow alone then often fell to a few percent of the link.

More detail for the reproduction: turn off TSO, GSO and GRO on all four
veth ends, start "iperf3 -s" on ports 5201 and 5202 of the receiver, and
run both of these at the same time:

  iperf3 -c $RECEIVER -p 5201 -t 15 -C lp
  iperf3 -c $RECEIVER -p 5202 -t 15 -C cubic

Over these 15 s the lp flow gets 13 to 15 Mbit/s with the old code and
about 0.2 with the new code. The table comes from a script on the same
setup, with "limit 62500" for the 25 ms buffer. For the last row it also
puts a tbf on r0 and moves the delay to the receiver.

The numbers are from the base commit below, except for the remote_hz
trace, the two variants (without the ssthresh change, and keeping the
lowest RTT), the 100 Mbit/s runs next to other tests, the lower ends of
57 to 71 and 2 to 5, and the run I did myself. Those are from net at
8092f60a2062, a few days older.

 net/ipv4/tcp_lp.c | 176 +++++++++++-------------------------------------------
 1 file changed, 36 insertions(+), 140 deletions(-)

diff --git a/net/ipv4/tcp_lp.c b/net/ipv4/tcp_lp.c
index 976b56644a8a..f1a9080613bb 100644
--- a/net/ipv4/tcp_lp.c
+++ b/net/ipv4/tcp_lp.c
@@ -11,14 +11,10 @@
  * the original TCP-LP implementation:
  *   o We use newReno in most core CA handling. Only add some checking
  *     within cong_avoid.
- *   o Error correcting in remote HZ, therefore remote HZ will be keeped
- *     on checking and updating.
- *   o Handling calculation of One-Way-Delay (OWD) within rtt_sample, since
- *     OWD have a similar meaning as RTT. Also correct the buggy formular.
+ *   o Use the round trip time (RTT) in place of the One-Way-Delay (OWD),
+ *     which can't be measured reliably without knowing the remote clock.
  *   o Handle reaction for Early Congestion Indication (ECI) within
  *     pkts_acked, as mentioned within pseudo code.
- *   o OWD is handled in relative format, where local time stamp will in
- *     tcp_time_stamp format.
  *
  * Original Author:
  *   Aleksandar Kuzmanovic <akuzma@northwestern.edu>
@@ -37,13 +33,8 @@
 #include <linux/module.h>
 #include <net/tcp.h>
 
-/* resolution of owd */
-#define LP_RESOL       TCP_TS_HZ
-
 /**
  * enum tcp_lp_state
- * @LP_VALID_RHZ: is remote HZ valid?
- * @LP_VALID_OWD: is OWD valid?
  * @LP_WITHIN_THR: are we within threshold?
  * @LP_WITHIN_INF: are we within inference?
  *
@@ -51,8 +42,6 @@
  * We create this set of state flag mainly for debugging.
  */
 enum tcp_lp_state {
-	LP_VALID_RHZ = (1 << 0),
-	LP_VALID_OWD = (1 << 1),
 	LP_WITHIN_THR = (1 << 3),
 	LP_WITHIN_INF = (1 << 4),
 };
@@ -60,15 +49,12 @@ enum tcp_lp_state {
 /**
  * struct lp
  * @flag: TCP-LP state flag
- * @sowd: smoothed OWD << 3
- * @owd_min: min OWD
- * @owd_max: max OWD
- * @owd_max_rsv: reserved max owd
- * @remote_hz: estimated remote HZ
- * @remote_ref_time: remote reference time
- * @local_ref_time: local reference time
- * @last_drop: time for last active drop
- * @inference: current inference
+ * @sowd: smoothed RTT in usec << 3
+ * @owd_min: min RTT in usec
+ * @owd_max: max RTT in usec
+ * @owd_max_rsv: reserved max RTT in usec
+ * @last_drop: time for last active drop in usec
+ * @inference: current inference in usec
  *
  * TCP-LP's private struct.
  * We get the idea from original TCP-LP implementation where only left those we
@@ -80,9 +66,6 @@ struct lp {
 	u32 owd_min;
 	u32 owd_max;
 	u32 owd_max_rsv;
-	u32 remote_hz;
-	u32 remote_ref_time;
-	u32 local_ref_time;
 	u32 last_drop;
 	u32 inference;
 };
@@ -103,9 +86,6 @@ static void tcp_lp_init(struct sock *sk)
 	lp->owd_min = 0xffffffff;
 	lp->owd_max = 0;
 	lp->owd_max_rsv = 0;
-	lp->remote_hz = 0;
-	lp->remote_ref_time = 0;
-	lp->local_ref_time = 0;
 	lp->last_drop = 0;
 	lp->inference = 0;
 }
@@ -128,114 +108,23 @@ static void tcp_lp_cong_avoid(struct sock *sk, u32 ack, u32 acked)
 		tcp_reno_cong_avoid(sk, ack, acked);
 }
 
-/**
- * tcp_lp_remote_hz_estimator
- * @sk: socket which needs an estimate for the remote HZs
- *
- * Estimate remote HZ.
- * We keep on updating the estimated value, where original TCP-LP
- * implementation only guest it for once and use forever.
- */
-static u32 tcp_lp_remote_hz_estimator(struct sock *sk)
-{
-	struct tcp_sock *tp = tcp_sk(sk);
-	struct lp *lp = inet_csk_ca(sk);
-	s64 rhz = lp->remote_hz << 6;	/* remote HZ << 6 */
-	s64 m = 0;
-
-	/* not yet record reference time
-	 * go away!! record it before come back!! */
-	if (lp->remote_ref_time == 0 || lp->local_ref_time == 0)
-		goto out;
-
-	/* we can't calc remote HZ with no different!! */
-	if (tp->rx_opt.rcv_tsval == lp->remote_ref_time ||
-	    tp->rx_opt.rcv_tsecr == lp->local_ref_time)
-		goto out;
-
-	m = TCP_TS_HZ *
-	    (tp->rx_opt.rcv_tsval - lp->remote_ref_time) /
-	    (tp->rx_opt.rcv_tsecr - lp->local_ref_time);
-	if (m < 0)
-		m = -m;
-
-	if (rhz > 0) {
-		m -= rhz >> 6;	/* m is now error in remote HZ est */
-		rhz += m;	/* 63/64 old + 1/64 new */
-	} else
-		rhz = m << 6;
-
- out:
-	/* record time for successful remote HZ calc */
-	if ((rhz >> 6) > 0)
-		lp->flag |= LP_VALID_RHZ;
-	else
-		lp->flag &= ~LP_VALID_RHZ;
-
-	/* record reference time stamp */
-	lp->remote_ref_time = tp->rx_opt.rcv_tsval;
-	lp->local_ref_time = tp->rx_opt.rcv_tsecr;
-
-	return rhz >> 6;
-}
-
-/**
- * tcp_lp_owd_calculator
- * @sk: socket to calculate one way delay for
- *
- * Calculate one way delay (in relative format).
- * Original implement OWD as minus of remote time difference to local time
- * difference directly. As this time difference just simply equal to RTT, when
- * the network status is stable, remote RTT will equal to local RTT, and result
- * OWD into zero.
- * It seems to be a bug and so we fixed it.
- */
-static u32 tcp_lp_owd_calculator(struct sock *sk)
-{
-	struct tcp_sock *tp = tcp_sk(sk);
-	struct lp *lp = inet_csk_ca(sk);
-	s64 owd = 0;
-
-	lp->remote_hz = tcp_lp_remote_hz_estimator(sk);
-
-	if (lp->flag & LP_VALID_RHZ) {
-		owd =
-		    tp->rx_opt.rcv_tsval * (LP_RESOL / lp->remote_hz) -
-		    tp->rx_opt.rcv_tsecr * (LP_RESOL / TCP_TS_HZ);
-		if (owd < 0)
-			owd = -owd;
-	}
-
-	if (owd > 0)
-		lp->flag |= LP_VALID_OWD;
-	else
-		lp->flag &= ~LP_VALID_OWD;
-
-	return owd;
-}
-
 /**
  * tcp_lp_rtt_sample
  * @sk: socket to add a rtt sample to
- * @rtt: round trip time, which is ignored!
+ * @rtt: round trip time in usec
  *
- * Implementation or rtt_sample.
+ * Implementation of rtt_sample.
  * Will take the following action,
- *   1. calc OWD,
- *   2. record the min/max OWD,
- *   3. calc smoothed OWD (SOWD).
+ *   1. record the min/max RTT,
+ *   2. calc smoothed RTT.
  * Most ideas come from the original TCP-LP implementation.
  */
 static void tcp_lp_rtt_sample(struct sock *sk, u32 rtt)
 {
+	s64 mowd = min(rtt, U32_MAX >> 3);	/* sowd is << 3 */
 	struct lp *lp = inet_csk_ca(sk);
-	s64 mowd = tcp_lp_owd_calculator(sk);
 
-	/* sorry that we don't have valid data */
-	if (!(lp->flag & LP_VALID_RHZ) || !(lp->flag & LP_VALID_OWD))
-		return;
-
-	/* record the next min owd */
+	/* record the next min rtt */
 	if (mowd < lp->owd_min)
 		lp->owd_min = mowd;
 
@@ -252,12 +141,12 @@ static void tcp_lp_rtt_sample(struct sock *sk, u32 rtt)
 			lp->owd_max = mowd;
 	}
 
-	/* calc for smoothed owd */
+	/* calc for smoothed rtt */
 	if (lp->sowd != 0) {
-		mowd -= lp->sowd >> 3;	/* m is now error in owd est */
-		lp->sowd += mowd;	/* owd = 7/8 owd + 1/8 new */
+		mowd -= lp->sowd >> 3;	/* m is now error in rtt est */
+		lp->sowd += mowd;	/* rtt = 7/8 rtt + 1/8 new */
 	} else
-		lp->sowd = mowd << 3;	/* take the measured time be owd */
+		lp->sowd = mowd << 3;	/* take the measured time be rtt */
 }
 
 /**
@@ -275,22 +164,22 @@ static void tcp_lp_pkts_acked(struct sock *sk, const struct ack_sample *sample)
 {
 	struct tcp_sock *tp = tcp_sk(sk);
 	struct lp *lp = inet_csk_ca(sk);
-	u32 now = tcp_time_stamp_ts(tp);
-	u32 delta;
+	u32 now = tp->tcp_mstamp;
 
-	if (sample->rtt_us > 0)
+	if (sample->rtt_us > 0) {
 		tcp_lp_rtt_sample(sk, sample->rtt_us);
 
-	/* calc inference */
-	delta = now - tp->rx_opt.rcv_tsecr;
-	if ((s32)delta > 0)
-		lp->inference = 3 * delta;
+		/* calc inference */
+		lp->inference = 3 * min_t(u32, sample->rtt_us, U32_MAX >> 3);
+	}
 
 	/* test if within inference */
-	if (lp->last_drop && (now - lp->last_drop < lp->inference))
+	if (lp->last_drop && (now - lp->last_drop < lp->inference)) {
 		lp->flag |= LP_WITHIN_INF;
-	else
+	} else {
 		lp->flag &= ~LP_WITHIN_INF;
+		lp->last_drop = 0;	/* the u32 usec clock wraps */
+	}
 
 	/* test if within threshold */
 	if (lp->sowd >> 3 <
@@ -299,8 +188,8 @@ static void tcp_lp_pkts_acked(struct sock *sk, const struct ack_sample *sample)
 	else
 		lp->flag &= ~LP_WITHIN_THR;
 
-	pr_debug("TCP-LP: %05o|%5u|%5u|%15u|%15u|%15u\n", lp->flag,
-		 tcp_snd_cwnd(tp), lp->remote_hz, lp->owd_min, lp->owd_max,
+	pr_debug("TCP-LP: %05o|%5u|%15u|%15u|%15u\n", lp->flag,
+		 tcp_snd_cwnd(tp), lp->owd_min, lp->owd_max,
 		 lp->sowd >> 3);
 
 	if (lp->flag & LP_WITHIN_THR)
@@ -313,6 +202,13 @@ static void tcp_lp_pkts_acked(struct sock *sk, const struct ack_sample *sample)
 	lp->owd_max = lp->sowd >> 2;
 	lp->owd_max_rsv = lp->sowd >> 2;
 
+	/* restart the average, it lags behind as the queue drains */
+	lp->sowd = 0;
+
+	/* do not slow start back into the queue */
+	if (inet_csk(sk)->icsk_ca_state < TCP_CA_CWR)
+		WRITE_ONCE(tp->snd_ssthresh, tcp_reno_ssthresh(sk));
+
 	/* happened within inference
 	 * drop snd_cwnd into 1 */
 	if (lp->flag & LP_WITHIN_INF)

base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.0
