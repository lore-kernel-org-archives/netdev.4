Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785671;
	b=iU4AffCk2n9SVnt3dtGD/2cdoPbyN3jFGYEqZ3b3faB6UH71dAlwhlMxFVGtkbtmFhg0
	 72lmlFv3707VMERMK+soGRkcznvT/IIawrT6NhgseEU3hcrV03pIS4a6TUAKU0w+DgbyL
	 L2CwLexAx44k1XI4dvgVtgI9gwO0loLiO/1tddJdLI68ztbhILsCntC4SuWQtUDs+bvAa
	 a2oUiLtPq9/pPuiBOd+z+8ZKy6pM1seXAwkc7Un42jv4/momrdlOnR2heHXBA70M6y+7R
	 bQD6AQDSFY0ekdkMKPwOQfOdsdR0YcaE2+RoOVUZHoAkh4bA14vD0Dvi+fFsEOz+0xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/cL/N1Lc4DrMZ/yuHTy4E/OdowHvKEYujfQzpfTUio8=;
	b=Y51ui/MW8qL9/2wYw2urO1/0NtOqsFc5m3yimh3uw7IUgcEpVre8E9osiTDMi1lzQo+R
	 k6EXZB+l8ODuPUr4Euc22hwZxmE08iggvyM8BX0gyFCBgRLdlpOD5K44CLv2qrL0d8pr8
	 ypMELlqwgllmv01+7QJKkp9O65VcE/gJyBaYOhvuUZXu6FRB4CLptbkZLW+XWAJXEBOiu
	 0ymF9S5qtyEc0+rNyQR8//UNglPJtd5dY8wg2ClYb8PLS8TaOVCrrhooHDuX8tZ37Ww+N
	 Qp6W+saTS1HJyqHid3AUxLPK9pgXoWCBZLp2maelLQf7VrC7Ej+2dUteb6tTzlMkXRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EZ6N8E0e;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C287606A33A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C287606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EZ6N8E0e
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so192703a12.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785670; x=1797390470; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/cL/N1Lc4DrMZ/yuHTy4E/OdowHvKEYujfQzpfTUio8=;
        b=EZ6N8E0eUXk+xhbuW1lumVep58yEbzoKM/s7ami5X53Wf8n7rcIZZM2ogafeR0VRrY
         kIxfMqgiHufKI+StYpV+XFUlpMYJ1BfDNZUFjdHx1P7Taqg7kamAIvv+ozB2eSlRyyaF
         i2d8fzCXSVDH0gHZqcX1As2BshUh9FO67vdSQ+6epWbudD2XYFviXtplx27bt+HLAY5F
         8dLZbGFj+7DjBftKaT0CF2Ddk+tzu7EuQhKaJWoJz0gcvY6lNxglBuBQSa2QDtw4ZYMf
         6l1pB+6l1D6K+qlQYGDYGdAdr0mtbxTONB5zAZ7ppcnFJqJ30vVLqkaS/xzlLUfQhmA/
         3JsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785670; x=1797390470;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/cL/N1Lc4DrMZ/yuHTy4E/OdowHvKEYujfQzpfTUio8=;
        b=v5/Fgz8wjERh3kRZlvmqt4gcLdQJ9i1U6UG0Vgqzc75IOSkhyriYACt4inNgmOlcqj
         MunHxWE3xNISOcwc3ZE4FEuspR15JlCUNYU2i0sQfvgRXNp/simhY9Hb6Mk+cHqQhb2n
         s3CzJM/Dq8m0XmM+QXM2mC/ciGaSfAeGEaAOVgDRltjZu7rx0QL2cEzTcsC3+RaMC7Jy
         aUIHowjaWc7E/v/mDsn58lfl+4BxmaDkstYhv9IjmUNziSdxuLwL+YpdpFJ13sh/RrUZ
         jNk+jPrY/JhxKN6mk89EMGWpx0cXquftTQ/nA9p4GDo8j+hX9XGMUNtileMklcK8dTpT
         B1NA==
X-Forwarded-Encrypted: i=1; AL+hErFaWLo7aVhKT8hlW2xQxaSAvqaW/bAbEU3w0IJ1X9J4whpv7H43YOf2VTF0Go9d/gDzW6Lwq30=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OJEfAmooMYYkHJryMddBdKIwZbZ6yvYZi5fOSlPTGnWLyE0fF
	Nvw2fSiHPxZN2wpm0Sk8WNMOxVIlDW8DAX6pnWsI0qfxIcv8kB3YyfANVjtJ7TLLfgkM2JbECeN
	LTFRyTA==
X-Received: from pgcle10-n1.prod.google.com ([2002:a05:6a02:8b8a:10b0:ce1:696b:2d75])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:c90a:b0:3f8:443c:4cda
 with SMTP id adf61e73a8af0-41c5bcce923mr1493318637.49.1796785669811; Tue, 08
 Dec 2026 19:07:49 -0800 (PST)
Date: Wed,  9 Dec 2026 12:07:18 +0900
In-Reply-To: <20261209030745.2198852-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209030745.2198852-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209030745.2198852-4-kuniyu@google.com>
Subject: [PATCH v3 net-next 03/10] tcp: Move struct tcp_plb_state to struct tcp_sock.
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
2.56.1.987.g2ec0ab4260-goog

