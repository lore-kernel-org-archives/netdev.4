Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510086;
	b=bbKxZCbJonFddghguOTqT8kUWCFjoA7FGqrvLxWTzb9+bx0tjtCGMgCsVhPVZ1SHMBP3
	 1SA+QJvx0ycE1w+DvghMXcndG89HWv3J5hYF+L/cVgTxO4Lzl2UpnmS9AE1KBlQZN7LBi
	 xNx5fvSmwpY9DwYgkB+JLQSVOJyPTCql7h4tbAljzq428A+ii3nQPB8UT7b4oMclCLt8o
	 HexL5OjjvCmGvt14Za2aQ+1ZD1pj79JR+psIq9drGRm0AUAME8P83vfkALVtGwHiwg5EM
	 vt58cRQFOxq90x5DGTtWU8Dps4pK/EB2yBqLHFCz9w4XIAb4vKZ7ib86UWsrYL+viVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510086;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Mime-Version:
	 X-Original-From:X-Mailer:X-Lms-Return-Path:Cc:Subject:Received:
	 Content-Type:To:Date:Content-Transfer-Encoding:From:Message-Id;
	bh=GAyKZF1Ek2RFMpYXCzie3evB12O8ckA+6dKsjF2EQnA=;
	b=W8e3j6P3W/rhRitPr/0vtjpgaKCNiLXQOzhmLBiJNv77yQ0hU6Dr3JlUqHyDHRKeSu+3
	 SA29INBa3t0LJc5wws3guzoAFSyL/aKbxQHYoqMIZVeSiphbYiZ13J/KyS7LcApFlKjuM
	 56GTubYxDPdRizNp8tup4XPAt3QFYT5xP3pHHqtxgSGz/+cGBoBxHngr6EATuY+o9oATl
	 9lsi9fgUxVYzmXrwdnax2yr4S1SzFDyLRoBb0yK+oYziD84Ef6fCxwpaDXHsoxfAgUXlO
	 YQVSmdLlyVcZ5F6G0R/UCuRNgEIaWUp1Xc8tpZfemlJTHaug6z3OfkgQny/mt3lEdOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.5
Received: from out28-5.mail.aliyun.com (out28-5.mail.aliyun.com [115.124.28.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCCB606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 02:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCCB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00728886-0.00272402-0.989987;FP=11444962843968456183|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=haoruiqiang@kaihong.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kY3DIkp_1798510073;
Received: from localhost(mailfrom:haoruiqiang@kaihong.com fp:SMTPD_---.kY3DIkp_1798510073 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 10:07:54 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Ruiqiang Hao <haoruiqiang@kaihong.com>
X-Mailer: git-send-email 2.43.0
X-Lms-Return-Path: <lba+26b3315f7+58f23d+redhat.com+haoruiqiang@kaihong.com>
Cc: "Kuniyuki Iwashima" <kuniyu@google.com>, 
	"David S . Miller" <davem@davemloft.net>, 
	"Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, 
	"Willem de Bruijn" <willemb@google.com>, 
	"Simon Horman" <horms@kernel.org>, "Tim Fuechsel" <t.fuechsel@gmx.de>, 
	"Lukas Prause" <lukas.prause@ikt.uni-hannover.de>, 
	"Ruiqiang Hao" <haoruiqiang@kaihong.com>
Subject: [PATCH v2] tcp: roccet: fix pre-init path and initial pacing
Received: from ubuntu24-dev.. ([111.204.253.98]) by smtp.feishu.cn with ESMTPS; Tue, 29 Dec 2026 10:07:50 +0800
Content-Type: text/plain; charset=UTF-8
To: "Eric Dumazet" <edumazet@kernel.org>, 
	"Neal Cardwell" <ncardwell@google.com>, <netdev@vger.kernel.org>
Date: Tue, 29 Dec 2026 10:07:47 +0800
Content-Transfer-Encoding: 7bit
From: "Ruiqiang Hao" <haoruiqiang@kaihong.com>
Message-Id: <20261229020747.2605965-1-haoruiqiang@kaihong.com>

roccet_control() can run before roccet_init() has initialized the private
area.  On active open the SYN-ACK is processed by tcp_ack() before
tcp_finish_connect() runs tcp_init_transfer(), so the control path sees
zeroed state and trips the curr_min_rtt == 0 warning:

    TCP ROCCET: Recorded curr_min_rtt is 0

Put the pre-init check in tcp_cong_control() before invoking
->cong_control(), rather than adding a ROCCET-local check.  This also
protects other ->cong_control users such as BBR from running on zeroed
state.

The early return must not leave sk_pacing_rate uninitialized.  ROCCET
enables SK_PACING_NEEDED in roccet_init(), but never sets sk_pacing_rate
there; core TCP skips its generic pacing update for ->cong_control.
Initialize the rate in roccet_init() from the initial cwnd and mss, with
a 1 ms RTT fallback when tp->srtt_us is zero.

Other ROCCET callbacks can also run before ->init():
- ->pkts_acked records RTT samples that roccet_reset() later replaces;
- ->set_state(TCP_CA_Open) and ->ssthresh see the zeroed LAUNCH state;
- ->set_state(TCP_CA_Loss) calls roccet_reset();
- ->cwnd_event_tx_start has a slow-start-after-idle branch that can
  rewrite snd_ssthresh, snd_cwnd and ca->state without checking
  epoch_start.

Only ->cong_control drives the per-ACK state machine and updates the
pacing rate, so it is the callback that must not run before ->init().

Reproducer:

    setsockopt(fd, IPPROTO_TCP, TCP_CONGESTION, "roccet", 6);
    connect(fd, loopback, ...);
    transfer data

Before: dmesg logs "TCP ROCCET: Recorded curr_min_rtt is 0" once.
After: the message is gone and the first data flight is paced.

Fixes: 819d59638796 ("tcp: Add TCP ROCCET congestion control module.")
Signed-off-by: Ruiqiang Hao <haoruiqiang@kaihong.com>
---
v1 -> v2:
- Put the pre-init check in tcp_cong_control() instead of adding a
  ROCCET-local icsk_ca_initialized check.
- Initialize sk_pacing_rate in roccet_init() to avoid an unpaced
  first data flight.  Use a 1 ms fallback RTT when tp->srtt_us is zero.
- Update commit log.

Link to v1: https://lore.kernel.org/all/20261215054147.3563120-1-haoruiqiang@kaihong.com/

 net/ipv4/tcp_input.c  |  7 +++++++
 net/ipv4/tcp_roccet.c | 15 +++++++++++++--
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index ac236ec958a8..60e6af3a43f7 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -3909,6 +3909,13 @@ static void tcp_cong_control(struct sock *sk, u32 ack, u32 acked_sacked,
 	const struct inet_connection_sock *icsk = inet_csk(sk);
 
 	if (icsk->icsk_ca_ops->cong_control) {
+		/*
+		 * The private area is zeroed until ->init() runs.  ACKs can
+		 * reach this path before that, for example the SYN-ACK before
+		 * tcp_finish_connect().
+		 */
+		if (!icsk->icsk_ca_initialized)
+			return;
 		icsk->icsk_ca_ops->cong_control(sk, ack, flag, rs);
 		return;
 	}
diff --git a/net/ipv4/tcp_roccet.c b/net/ipv4/tcp_roccet.c
index 0366da7cb678..cdf7d16e3fd3 100644
--- a/net/ipv4/tcp_roccet.c
+++ b/net/ipv4/tcp_roccet.c
@@ -241,6 +241,8 @@ static void param_precompute(void)
 	do_div(cube_factor, bic_scale * 10);
 }
 
+static void roccet_update_pacing_rate(struct sock *sk);
+
 static void roccet_reset(struct sock *sk, struct roccettcp *ca)
 {
 	/* Save previous state for parameters that should not be reset */
@@ -294,6 +296,11 @@ static void roccet_init(struct sock *sk)
 	if (initial_ssthresh)
 		WRITE_ONCE(tcp_sk(sk)->snd_ssthresh, initial_ssthresh);
 
+	/* The control path does not run before ->init() has finished, so the
+	 * pacing rate for the first flight has to be set here.
+	 */
+	roccet_update_pacing_rate(sk);
+
 	cmpxchg(&sk->sk_pacing_status, SK_PACING_NONE, SK_PACING_NEEDED);
 }
 
@@ -1248,6 +1255,7 @@ static void roccet_update_pacing_rate(struct sock *sk)
 {
 	struct roccettcp *ca = inet_csk_ca(sk);
 	struct tcp_sock *tp = tcp_sk(sk);
+	u32 srtt_us;
 	u64 rate;
 
 	/* set sk_pacing_rate to 200 % of current rate (mss * cwnd / srtt) */
@@ -1276,8 +1284,11 @@ static void roccet_update_pacing_rate(struct sock *sk)
 
 	rate *= max(tcp_snd_cwnd(tp), tp->packets_out);
 
-	if (likely(tp->srtt_us))
-		do_div(rate, tp->srtt_us);
+	/* Fall back to a nominal RTT if no sample is available yet, like
+	 * bbr_init_pacing_rate_from_rtt() does.
+	 */
+	srtt_us = tp->srtt_us ? tp->srtt_us : USEC_PER_MSEC << 3;
+	do_div(rate, srtt_us);
 
 	/* WRITE_ONCE() is needed because sch_fq fetches sk_pacing_rate
 	 * without any lock. We want to make sure compiler won't store
-- 
2.43.0
