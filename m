Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613310;
	b=jTxlLqIBZYvVmAWPvzXKy6mjYNH83A7RaBFe9sum0AqScwHRucxBc4NKDAntIajOBCN6
	 AkaZuW1XZ5erUL6P5g+3tHtRloknmLzlZ/1VoAtnULwUD7OKHo2qno/y975VSUC7uZEWm
	 w0gBmMJhmTsVaM1g84hF6rGEHW13Vyu915n4BMXigm1XKgNTO78iLbgyy6jEWnrkEgpSh
	 KhEcQQBjlhAwlTykDzyKKkz0h9hJJ2HRDYlS3klaamNxpWjZ7Dg5zfzSQyW0VsShYjPM+
	 ZQliQNOPf+uGwxq1mLzxQ3uqo+Z5d0FWl9eaknTzgxton3K7Qc8ansaUxhldeC+EEJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6Zx2S6pU++QsMR4Z0vsHepSY9VgzX62aQotGxBpIetY=;
	b=4Z8iQ0SkBrRPkpCsnmmQYgd87wXKWaIOqD8twDJaYdAoWN4L5J2MWWeteiBBdTxtvwXz
	 GLh2ggdEXSWUsFrpavbg7jFfHzcXj0o1odNknot6THpVaMWeBJPm4h6VsStRT/GF9sTc6
	 /yby8qdcW6zuEeZJy/LFx9PfJZzETSRAedCq5pgk7114Sd3fhQEImC0YVJcUSiESZCi++
	 /T3IW75KunZmtoKkFuZlbcnqlQLXRGbeSRP9404ZXU4PDdQhKdwNLlrJsvNRM3rPHF3WN
	 PcQphs5bhA2RD04JUnEe89C+VCT5K96rNSQIGkI5ltfgRe+2W4U6l8WjvFtjqeTYEyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AmPvLy7S;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572DC606A33E
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572DC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AmPvLy7S
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f052777c7cso42274695ad.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 19:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796613309; x=1797218109; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Zx2S6pU++QsMR4Z0vsHepSY9VgzX62aQotGxBpIetY=;
        b=AmPvLy7SSbsKzrs6yZYaLqg1yYimcNNtWVvyiadvlOqLm73saet/V+s4UrFCY87814
         iUO0icU+t+jLdkL7rKq5Vy7OyF8kpnkQTrEROog+aagtAH6fYg7Bv1OE8AL9FcreGiv0
         Qt6xaSbg72Q1k0XSbvXAKXslAc2SyLRhed/An3VDPcgubOYZEJdKDMVR1uRcy4Ng/BrZ
         RpfrcGVbY9hbQ4GqWXJjNSdJNitDRFY2DLCmLbp6pFkNzyWUD/X7w/LUABsccudLCawO
         swuTHb1rPW93BocLBsBs8Gr1YZ73io/+aaXBZxZy+Dr6LYaUJ6p8WUG1nWVA80998GZb
         XtmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613309; x=1797218109;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Zx2S6pU++QsMR4Z0vsHepSY9VgzX62aQotGxBpIetY=;
        b=Spr8++V+1Iq4Yu9JAULows/m5H1mhNz8nV8W/dKbiKy7OfdnuaAFTpbGnPvUOPGW9Y
         jtXGsgnVf+y1Ak+7HUGvW4JtJRerO6QG/qqoXDUXEK8JT7zhaIMDCUbmEnSH2y829ugO
         IIQAzeLF7U8OPw36tiYe1VghIchr8VrDOqJz2WUCO2PRUNadEUcaQQ655CZ+mFl3jCaB
         gu0PQLik1sM8L15GJug7vkdxV4b8MKBtIg+wjuTcTw9zo4AFra0ZWJ/sHD/5VIWhgBLA
         BgXiTlQspUGUeA1PROMLWmPdF1arDhVWTRllOEfr2bHd7od29ErqlPl0A0BFE7j7Yes0
         3Y9w==
X-Forwarded-Encrypted: i=1; AL+hErE9wo6o8s14vBilm1FZ0lcIbA4M7tN0U0K/jUfLY3hNbYnsejJBfoa9g4KrEYIBU5DkpPYdwiU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6pqUPmC9oFfglg/0K5OBvR2c6IPNZYXpM9pWsa3ef50EfhgcS
	W3p+bAKK4GWrWaunXbUkVQF7iYM8WSj46rG1DkFStMe8QSdv90Emetz72/6V6p5PGwR4ZeYp4Ko
	TWJSlXg==
X-Received: from plek14.prod.google.com ([2002:a17:903:450e:b0:2ef:cfc6:320b])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:f641:b0:2ef:dbee:373e
 with SMTP id d9443c01a7336-2f1b9e6802fmr83793595ad.6.1796613309340; Sun, 06
 Dec 2026 19:15:09 -0800 (PST)
Date: Mon,  7 Dec 2026 12:14:31 +0900
In-Reply-To: <20261207031505.1813000-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207031505.1813000-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207031505.1813000-4-kuniyu@google.com>
Subject: [PATCH v2 net-next 03/10] tcp: Move struct tcp_plb_state to struct tcp_sock.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Currently, PLB is only used by DCTCP, but we will generalise
it for other CCs.

struct tcp_plb_state is 5 bytes and moving it to tcp_sock
creates a hole after the struct without __packed.

Let's inline consec_cong_rounds and pause_until to tcp_sock.

plb_consec_cong_rounds uses 8 bits because compilers had to
generate inefficient RMW for consec_cong_rounds:5 to preserve
unused:3.

Note that dctcp_init() no longer clears plb_pause_until so that
an active RTO pause is preserved across handshake SYN RTOs and
CC changes.  tcp_disconnect() clears both fields.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
v2: s/pause_until/plb_pause_until/ comment in tcp_plb_check_rehash()
---
 .../networking/net_cachelines/tcp_sock.rst    |  2 +
 include/linux/tcp.h                           |  4 ++
 include/net/tcp.h                             | 20 ++-------
 net/ipv4/tcp.c                                |  2 +
 net/ipv4/tcp_dctcp.c                          | 18 ++++----
 net/ipv4/tcp_plb.c                            | 42 ++++++++++---------
 6 files changed, 40 insertions(+), 48 deletions(-)

diff --git a/Documentation/networking/net_cachelines/tcp_sock.rst b/Documentation/networking/net_cachelines/tcp_sock.rst
index 78f74eb76990..6eb058478665 100644
--- a/Documentation/networking/net_cachelines/tcp_sock.rst
+++ b/Documentation/networking/net_cachelines/tcp_sock.rst
@@ -158,6 +158,8 @@ u32                           bpf_tcp_ops_flags       read_mostly         read_m
 u8                            bpf_sock_ops_cb_flags
 u8:1                          bpf_chg_cc_inprogress
 u16                           timeout_rehash
+u8                            plb_consec_cong_rounds
+u32                           plb_pause_until
 u32                           rcv_ooopack
 u32                           rcv_rtt_last_tsecr
 struct                        rcv_rtt_est                                 read_write          tcp_rcv_space_adjust,tcp_rcv_established
diff --git a/include/linux/tcp.h b/include/linux/tcp.h
index 3d6eb6c8681d..3f275ac8e512 100644
--- a/include/linux/tcp.h
+++ b/include/linux/tcp.h
@@ -506,6 +506,10 @@ struct tcp_sock {
 
 	u16 timeout_rehash;	/* Timeout-triggered rehash attempts */
 
+	/* State for PLB (Protective Load Balancing) for a single TCP connection. */
+	u8	plb_consec_cong_rounds; /* consecutive congested rounds */
+	u32	plb_pause_until; /* jiffies32 when PLB can resume rerouting */
+
 	u32 rcv_ooopack; /* Received out-of-order packets, for tcpinfo */
 
 /* TCP-specific MTU probe information. */
diff --git a/include/net/tcp.h b/include/net/tcp.h
index 68a60268d19d..bcff640c16a1 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -2735,23 +2735,9 @@ extern void tcp_rack_reo_timeout(struct sock *sk);
  */
 #define TCP_PLB_SCALE 8
 
-/* State for PLB (Protective Load Balancing) for a single TCP connection. */
-struct tcp_plb_state {
-	u8	consec_cong_rounds:5, /* consecutive congested rounds */
-		unused:3;
-	u32	pause_until; /* jiffies32 when PLB can resume rerouting */
-};
-
-static inline void tcp_plb_init(const struct sock *sk,
-				struct tcp_plb_state *plb)
-{
-	plb->consec_cong_rounds = 0;
-	plb->pause_until = 0;
-}
-void tcp_plb_update_state(const struct sock *sk, struct tcp_plb_state *plb,
-			  const int cong_ratio);
-void tcp_plb_check_rehash(struct sock *sk, struct tcp_plb_state *plb);
-void tcp_plb_update_state_upon_rto(struct sock *sk, struct tcp_plb_state *plb);
+void tcp_plb_update_state(struct sock *sk, const int cong_ratio);
+void tcp_plb_check_rehash(struct sock *sk);
+void tcp_plb_update_state_upon_rto(struct sock *sk);
 
 static inline void tcp_warn_once(const struct sock *sk, bool cond, const char *str)
 {
diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 58767b3b1b9a..002eaca58c46 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -3488,6 +3488,8 @@ int tcp_disconnect(struct sock *sk, int flags)
 	tp->tlp_high_seq = 0;
 	tp->last_oow_ack_time = 0;
 	tp->plb_rehash = 0;
+	tp->plb_consec_cong_rounds = 0;
+	tp->plb_pause_until = 0;
 	/* There's a bubble in the pipe until at least the first ACK. */
 	tp->app_limited = ~0U;
 	tp->rate_app_limited = 1;
diff --git a/net/ipv4/tcp_dctcp.c b/net/ipv4/tcp_dctcp.c
index 5b457f68a581..bc3724d1da90 100644
--- a/net/ipv4/tcp_dctcp.c
+++ b/net/ipv4/tcp_dctcp.c
@@ -54,7 +54,6 @@ struct dctcp {
 	u32 next_seq;
 	u32 ce_state;
 	u32 loss_cwnd;
-	struct tcp_plb_state plb;
 };
 
 static unsigned int dctcp_shift_g __read_mostly = 4; /* g = 1/2^4 */
@@ -88,7 +87,7 @@ static void dctcp_reset(const struct tcp_sock *tp, struct dctcp *ca)
 
 __bpf_kfunc static void dctcp_init(struct sock *sk)
 {
-	const struct tcp_sock *tp = tcp_sk(sk);
+	struct tcp_sock *tp = tcp_sk(sk);
 
 	if (tcp_ecn_mode_any(tp) ||
 	    (sk->sk_state == TCP_LISTEN ||
@@ -103,8 +102,7 @@ __bpf_kfunc static void dctcp_init(struct sock *sk)
 		ca->ce_state = 0;
 
 		dctcp_reset(tp, ca);
-		tcp_plb_init(sk, &ca->plb);
-
+		tp->plb_consec_cong_rounds = 0;
 		return;
 	}
 
@@ -126,8 +124,8 @@ __bpf_kfunc static u32 dctcp_ssthresh(struct sock *sk)
 
 __bpf_kfunc static void dctcp_update_alpha(struct sock *sk, u32 flags)
 {
-	const struct tcp_sock *tp = tcp_sk(sk);
 	struct dctcp *ca = inet_csk_ca(sk);
+	struct tcp_sock *tp = tcp_sk(sk);
 
 	/* Expired RTT */
 	if (!before(tp->snd_una, ca->next_seq)) {
@@ -145,8 +143,8 @@ __bpf_kfunc static void dctcp_update_alpha(struct sock *sk, u32 flags)
 			 */
 			if (delivered_ce > 0)
 				ce_ratio = (delivered_ce << TCP_PLB_SCALE) / delivered;
-			tcp_plb_update_state(sk, &ca->plb, (int)ce_ratio);
-			tcp_plb_check_rehash(sk, &ca->plb);
+			tcp_plb_update_state(sk, (int)ce_ratio);
+			tcp_plb_check_rehash(sk);
 		}
 
 		/* alpha = (1 - g) * alpha + g * F */
@@ -200,7 +198,7 @@ __bpf_kfunc static void dctcp_cwnd_event(struct sock *sk, enum tcp_ca_event ev)
 		dctcp_ece_ack_update(sk, ev, &ca->prior_rcv_nxt, &ca->ce_state);
 		break;
 	case CA_EVENT_LOSS:
-		tcp_plb_update_state_upon_rto(sk, &ca->plb);
+		tcp_plb_update_state_upon_rto(sk);
 		dctcp_react_to_loss(sk);
 		break;
 	default:
@@ -211,9 +209,7 @@ __bpf_kfunc static void dctcp_cwnd_event(struct sock *sk, enum tcp_ca_event ev)
 
 __bpf_kfunc static void dctcp_cwnd_event_tx_start(struct sock *sk)
 {
-	struct dctcp *ca = inet_csk_ca(sk);
-
-	tcp_plb_check_rehash(sk, &ca->plb); /* Maybe rehash when inflight is 0 */
+	tcp_plb_check_rehash(sk); /* Maybe rehash when inflight is 0 */
 }
 
 static size_t dctcp_get_info(struct sock *sk, u32 ext, int *attr,
diff --git a/net/ipv4/tcp_plb.c b/net/ipv4/tcp_plb.c
index d101a424c444..bc1854bbf833 100644
--- a/net/ipv4/tcp_plb.c
+++ b/net/ipv4/tcp_plb.c
@@ -23,9 +23,9 @@
 #include <net/tcp.h>
 
 /* Called once per round-trip to update PLB state for a connection. */
-void tcp_plb_update_state(const struct sock *sk, struct tcp_plb_state *plb,
-			  const int cong_ratio)
+void tcp_plb_update_state(struct sock *sk, const int cong_ratio)
 {
+	struct tcp_sock *tp = tcp_sk(sk);
 	struct net *net = sock_net(sk);
 
 	if (!READ_ONCE(net->ipv4.sysctl_tcp_plb_enabled))
@@ -33,10 +33,10 @@ void tcp_plb_update_state(const struct sock *sk, struct tcp_plb_state *plb,
 
 	if (cong_ratio >= 0) {
 		if (cong_ratio < READ_ONCE(net->ipv4.sysctl_tcp_plb_cong_thresh))
-			plb->consec_cong_rounds = 0;
-		else if (plb->consec_cong_rounds <
+			tp->plb_consec_cong_rounds = 0;
+		else if (tp->plb_consec_cong_rounds <
 			 READ_ONCE(net->ipv4.sysctl_tcp_plb_rehash_rounds))
-			plb->consec_cong_rounds++;
+			tp->plb_consec_cong_rounds++;
 	}
 }
 EXPORT_SYMBOL_GPL(tcp_plb_update_state);
@@ -44,21 +44,22 @@ EXPORT_SYMBOL_GPL(tcp_plb_update_state);
 /* Check whether recent congestion has been persistent enough to warrant
  * a load balancing decision that switches the connection to another path.
  */
-void tcp_plb_check_rehash(struct sock *sk, struct tcp_plb_state *plb)
+void tcp_plb_check_rehash(struct sock *sk)
 {
+	bool forced_rehash = false, idle_rehash = false;
+	struct tcp_sock *tp = tcp_sk(sk);
 	struct net *net = sock_net(sk);
 	u32 max_suspend;
-	bool forced_rehash = false, idle_rehash = false;
 
 	if (!READ_ONCE(net->ipv4.sysctl_tcp_plb_enabled))
 		return;
 
-	forced_rehash = plb->consec_cong_rounds >=
+	forced_rehash = tp->plb_consec_cong_rounds >=
 			READ_ONCE(net->ipv4.sysctl_tcp_plb_rehash_rounds);
 	/* If sender goes idle then we check whether to rehash. */
 	idle_rehash = READ_ONCE(net->ipv4.sysctl_tcp_plb_idle_rehash_rounds) &&
 		      !tcp_sk(sk)->packets_out &&
-		      plb->consec_cong_rounds >=
+		      tp->plb_consec_cong_rounds >=
 		      READ_ONCE(net->ipv4.sysctl_tcp_plb_idle_rehash_rounds);
 
 	if (!forced_rehash && !idle_rehash)
@@ -66,23 +67,23 @@ void tcp_plb_check_rehash(struct sock *sk, struct tcp_plb_state *plb)
 
 	/* Note that tcp_jiffies32 can wrap; we detect wraps by checking for
 	 * cases where the max suspension end is before the actual suspension
-	 * end. We clear pause_until to 0 to indicate there is no recent
+	 * end. We clear tp->plb_pause_until to 0 to indicate there is no recent
 	 * RTO event that constrains PLB rehashing.
 	 */
 	max_suspend = 2 * READ_ONCE(net->ipv4.sysctl_tcp_plb_suspend_rto_sec) * HZ;
-	if (plb->pause_until &&
-	    (!before(tcp_jiffies32, plb->pause_until) ||
-	     before(tcp_jiffies32 + max_suspend, plb->pause_until)))
-		plb->pause_until = 0;
+	if (tp->plb_pause_until &&
+	    (!before(tcp_jiffies32, tp->plb_pause_until) ||
+	     before(tcp_jiffies32 + max_suspend, tp->plb_pause_until)))
+		tp->plb_pause_until = 0;
 
-	if (plb->pause_until)
+	if (tp->plb_pause_until)
 		return;
 
 	if (!__sk_rethink_txhash_reset_dst(sk))
 		return;
 
-	plb->consec_cong_rounds = 0;
-	WRITE_ONCE(tcp_sk(sk)->plb_rehash, tcp_sk(sk)->plb_rehash + 1);
+	tp->plb_consec_cong_rounds = 0;
+	WRITE_ONCE(tp->plb_rehash, tp->plb_rehash + 1);
 	NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPPLBREHASH);
 }
 EXPORT_SYMBOL_GPL(tcp_plb_check_rehash);
@@ -91,8 +92,9 @@ EXPORT_SYMBOL_GPL(tcp_plb_check_rehash);
  * balancing decisions switch traffic to a black-holed path that was
  * previously avoided with a sk_rethink_txhash() call at RTO time.
  */
-void tcp_plb_update_state_upon_rto(struct sock *sk, struct tcp_plb_state *plb)
+void tcp_plb_update_state_upon_rto(struct sock *sk)
 {
+	struct tcp_sock *tp = tcp_sk(sk);
 	struct net *net = sock_net(sk);
 	u32 pause;
 
@@ -102,13 +104,13 @@ void tcp_plb_update_state_upon_rto(struct sock *sk, struct tcp_plb_state *plb)
 	pause = READ_ONCE(net->ipv4.sysctl_tcp_plb_suspend_rto_sec) * HZ;
 	if (pause) {
 		pause += get_random_u32_below(pause);
-		plb->pause_until = tcp_jiffies32 + pause;
+		tp->plb_pause_until = tcp_jiffies32 + pause;
 	}
 
 	/* Reset PLB state upon RTO, since an RTO causes a sk_rethink_txhash() call
 	 * that may switch this connection to a path with completely different
 	 * congestion characteristics.
 	 */
-	plb->consec_cong_rounds = 0;
+	tp->plb_consec_cong_rounds = 0;
 }
 EXPORT_SYMBOL_GPL(tcp_plb_update_state_upon_rto);
-- 
2.56.1.915.g69d5ec7298-goog

