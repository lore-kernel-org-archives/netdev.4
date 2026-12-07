Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613311;
	b=LwfrGMajoAZviBY6JB2j8Ntv41NR2o0Gryhhhhxn6snyzeJV9Wy8voF76O/qL/+5pJnC
	 I9ukE5AHB4cIci4zchjDQo0Vwh8VFcyf4u7aS5XvPFnelEEOzv1RSRSBR1NBX1ZaHiU5H
	 H5iyQrqYdfUeETRMjYVOP1Vz8nYuePO8rXt+zDRGTPvVEH9dIXvoCebluOOn2NQo/XSwD
	 nRxPaq3cNr0hR8wwpI1x3OncOocEBNkdVgBsmLtIrEnqy8XK0MSeSX62eZOrQ12rL0PLC
	 EvZKYi1Cp9I79bVtwYmCSeEDuF6GxG3121hY8kNoV0+fBTb+3QLiK/V060PgymKExdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RdBmyddLZk/iKOFCp5kQk7A4WhucxuB4YNKQho5fpOw=;
	b=zjRGCwhbwp881leV07/tde6xbe+/MLduzRAE1g3EOq6QKk79BXixBjbXjhgE4C9Pxcav
	 cD8dTKfs1+lb6yJTm4UbLuEflEsDAfT9m117ZgD36hYiqcEYIOCwoPQETNN/QlcpO7o/j
	 g0kt0sJaklYt9xuSIKr9AGSfkdAQIh+sm5OyOqA8ZdfHeNJdzbmjJrIciG7lZQNQq4QNH
	 hOdLwJCqBpMw/RDJ5oI598oLSOfYvT9harxNZKEu2FyjaBKVmMa3oRooYf+TWcLJralpc
	 Gf/Cl9GDtAPYvwfayK9Nj7NYoZw5VA0UoBpyPQnzgPESyTMh8zN8bgKJAme+Rp7FRyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DulTkm7q;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9486D606A326
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9486D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DulTkm7q
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f09a37f41dso29469735ad.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 19:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796613311; x=1797218111; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RdBmyddLZk/iKOFCp5kQk7A4WhucxuB4YNKQho5fpOw=;
        b=DulTkm7qVCk4fFVR5adG0CmKynhbOs8/bGWUc4oQbX3cXEYgNdp7hrv0qe9dTUU5GI
         Bs0Y5W1kOLMMd9xoHLK5oSiXw6VQnPi7JenAtelDsMt8OlqvL9ftbMhEyJOsfe56jQd7
         z0Qo3y2ljKmNweYQpjdEjuciIj0T/QtogBhmyhZmKmrVTdRLgjvVUSC3P/AvvVZSPKzO
         KYfXpJZkLwO+NeTEP5U1unpDo9FyfcXm41En/DpD9mB/YU32O3HgaxDpKN6Q+d8/z0v4
         qlEo4XIKMRB2yUB1n5CBqhiUnagEMEu4cmE7DjSn2Nabw/UAEwj8/Ko8ttBPScIgep7e
         iIAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613311; x=1797218111;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RdBmyddLZk/iKOFCp5kQk7A4WhucxuB4YNKQho5fpOw=;
        b=sNkvX1JVOtaG+jll2Bl6y503/VvnUQspTnv9VpQbrCgHksV1hVE7eBRvBc1E7aVrFX
         999XS+R7wIRsN6V3Q02RZb3fRXOD/lYSI8sVTsVvUeNmSqN9WoBKqeOCNYXvBakkwr3o
         V4qHLvATxOtkD2WQZM7/huHFZ6D1WarbhR44JfhviImJ1cnr4aBNHkstnemodvg6WsQw
         qIevK5qKaflw0vceM+6T+NP5fW4voI/S33fXitSNxWPY/aeG2F3TBpeRDxiAvHRijGj/
         UDtL78RrFiRFxJrtaK1bp8uBVdILjy/qFzamUjb2FONWS44XuRFjqExrMXguM5eSlzrC
         zEXA==
X-Forwarded-Encrypted: i=1; AL+hErGIrCRsAxSaCw2O5EF+8Tk7HseWeX3g6EthIYV1RKupdZrLnodnc0/mwYQuePyFtWNKSugHelw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqVUAVSpnx7S42GHhRP+CDIwUvJUHmSRYH0YZ7TXM8tnY2F7Jg
	T6pW7NOdgIoBjqlqzgM7Q2iz3slg9vUCRqFrJeWfwr17GxhjTHhWFeQHgrfqkE9Y+YPRmdRVooj
	P1afvAw==
X-Received: from plcs21.prod.google.com ([2002:a17:903:30d5:b0:2f0:2f04:d740])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:f54d:b0:2ef:dd60:39c2
 with SMTP id d9443c01a7336-2f1ba1660c4mr95430655ad.29.1796613310684; Sun, 06
 Dec 2026 19:15:10 -0800 (PST)
Date: Mon,  7 Dec 2026 12:14:33 +0900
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
Message-ID: <20261207031505.1813000-6-kuniyu@google.com>
Subject: [PATCH v2 net-next 05/10] tcp: Rename tcp_plb_check_rehash() to tcp_plb_check_rehash_ecn().
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The current PLB requires ECN signals.

We will introduce Generic PLB, which does not use ECN.

Let's rename tcp_plb_check_rehash() to tcp_plb_check_rehash_ecn().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 include/net/tcp.h    | 2 +-
 net/ipv4/tcp_dctcp.c | 4 ++--
 net/ipv4/tcp_plb.c   | 4 ++--
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/include/net/tcp.h b/include/net/tcp.h
index bcff640c16a1..7e53293ed3c8 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -2736,7 +2736,7 @@ extern void tcp_rack_reo_timeout(struct sock *sk);
 #define TCP_PLB_SCALE 8
 
 void tcp_plb_update_state(struct sock *sk, const int cong_ratio);
-void tcp_plb_check_rehash(struct sock *sk);
+void tcp_plb_check_rehash_ecn(struct sock *sk);
 void tcp_plb_update_state_upon_rto(struct sock *sk);
 
 static inline void tcp_warn_once(const struct sock *sk, bool cond, const char *str)
diff --git a/net/ipv4/tcp_dctcp.c b/net/ipv4/tcp_dctcp.c
index bbfff24ed5f0..37653a8765c9 100644
--- a/net/ipv4/tcp_dctcp.c
+++ b/net/ipv4/tcp_dctcp.c
@@ -144,7 +144,7 @@ __bpf_kfunc static void dctcp_update_alpha(struct sock *sk, u32 flags)
 			if (delivered_ce > 0)
 				ce_ratio = (delivered_ce << TCP_PLB_SCALE) / delivered;
 			tcp_plb_update_state(sk, (int)ce_ratio);
-			tcp_plb_check_rehash(sk);
+			tcp_plb_check_rehash_ecn(sk);
 		}
 
 		/* alpha = (1 - g) * alpha + g * F */
@@ -208,7 +208,7 @@ __bpf_kfunc static void dctcp_cwnd_event(struct sock *sk, enum tcp_ca_event ev)
 
 __bpf_kfunc static void dctcp_cwnd_event_tx_start(struct sock *sk)
 {
-	tcp_plb_check_rehash(sk); /* Maybe rehash when inflight is 0 */
+	tcp_plb_check_rehash_ecn(sk); /* Maybe rehash when inflight is 0 */
 }
 
 static size_t dctcp_get_info(struct sock *sk, u32 ext, int *attr,
diff --git a/net/ipv4/tcp_plb.c b/net/ipv4/tcp_plb.c
index 3fdcdcf3cfe8..37c7b6be8763 100644
--- a/net/ipv4/tcp_plb.c
+++ b/net/ipv4/tcp_plb.c
@@ -44,7 +44,7 @@ EXPORT_SYMBOL_GPL(tcp_plb_update_state);
 /* Check whether recent congestion has been persistent enough to warrant
  * a load balancing decision that switches the connection to another path.
  */
-void tcp_plb_check_rehash(struct sock *sk)
+void tcp_plb_check_rehash_ecn(struct sock *sk)
 {
 	bool forced_rehash = false, idle_rehash = false;
 	struct tcp_sock *tp = tcp_sk(sk);
@@ -86,7 +86,7 @@ void tcp_plb_check_rehash(struct sock *sk)
 	WRITE_ONCE(tp->plb_rehash, tp->plb_rehash + 1);
 	NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPPLBREHASH);
 }
-EXPORT_SYMBOL_GPL(tcp_plb_check_rehash);
+EXPORT_SYMBOL_GPL(tcp_plb_check_rehash_ecn);
 
 /* Upon RTO, disallow load balancing for a while, to avoid having load
  * balancing decisions switch traffic to a black-holed path that was
-- 
2.56.1.915.g69d5ec7298-goog

