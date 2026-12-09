Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785672;
	b=tTcD9a42Q9PpGiPx5/Xb5XkxVrK320yPpriWQbdbTHyB01Sz+ZZuQrSaJH1swFZzBCbL
	 tbJUXryzlbPAD9stmHBKzrTea4KqiZcjwEcC0c4HppA3ouNQm76mC7SiTpaINFor8Potv
	 nzAWcUEjH2z8/7D2Ebci8zMFy97rF8W2b9ZAgTxv4zsnWtOp1DFv2MZNBSbJAVC8RdSNP
	 zgg3L5e68a6wkGtwAzuzkh4OMGj96H4btVT11GPmZyeLwtnO7Ba+mspN1kXh3KJGF1tIP
	 8IXE70BZu2AfZ4OWGXgrRrWKWkrsfbol8V/AGtIbSrjJcLLmlnXPl/SdWL1ql65ssyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xOq0JNxuoBmLj+BmoEx2q0od6wi/1kT+MjRstxCrpYA=;
	b=EwhcZLXz9bwgZLstDb1nvGeegwXyHqaK25PuNxygDfGAw1PiAuvrlUOITC78LV51MsSB
	 kXmV0NLf7jK/XHZxRNh+CxjqQsAXW5ZKNJ2TWytznGvq69OfhvAofENzKq5PqXC2JrHC9
	 7trz6oXAQOZYhJcdtRYosq8BGS8t9K0+a9/gxfkmR24BRT8FwtCuIcqHjH9dRunDr0QjO
	 g/xOvc01uEVcuE5/fOiSDAVDaqhoBPbwefo3O97cuQ9BaRApFmxjvvOhjieyEpAYZlhlo
	 7bz8Y55jyj57bFDH3kRZ0JeDF93h9H1wRVaXCni/aSDoXSyrSWshNDW/zM86JV7DAXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z2OdF98T;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03540606A69B
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03540606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z2OdF98T
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso1273904b3a.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785671; x=1797390471; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOq0JNxuoBmLj+BmoEx2q0od6wi/1kT+MjRstxCrpYA=;
        b=Z2OdF98T3XM6aYmsWhk/phH8il3JBWLqlbZPoRkG+hGY1IuViRlx4yB2qOI34Gc/48
         YaxCKK8I71TtCeez26zWFf0spe8SEjzR/3i/djfNM2ghz6hPeMe932gBlcq+y3YMeTpu
         UH231YDfWDaj/yHWU77/VTxSYbhZPY/+6RWk8+3/84nwN2alekZ9WcsTNWkGSA7xF06O
         C/o7OZS+QpzuMmgeSacl/FFZOfMevEANbYaevdxCdEkjKRnwKCMcNpBDUbFlLdMFvCub
         IGEdAfas8UP24X+/Krz4Qbi5VPZs1uWWSyY9LjIf5Wen18Ct1cQRQJLu1RAJ/c3E0Jxy
         HuPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785671; x=1797390471;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOq0JNxuoBmLj+BmoEx2q0od6wi/1kT+MjRstxCrpYA=;
        b=ev27sZW0lD0VAwbEgnx81kg896Jb3Q0CTVpolYmHfTc9/G+eSkJNLSwR6U9i/xRQfI
         MsE0XttKW7AitnY0DzA0Bmgt78Kot0YWJs9JpTChRa8gPjtpGwb7wcQx6H73j+rg6eq/
         oP4Uvlyt21zeIbfVG6ataTVVcvPoFJvsJcV7FmhkHKyTDh/nYDP1vX2KrIxGMQ2qUoue
         HIVR3K3w6uNnHgUUHy4YRJSOSAGGewjxyVZfbLnwl4Ca9MhaqQKGl81mJe4B6DMaXVla
         pNiBQbDG4oEXP5j45f2gNXWDzHiPs51Nw2NpFppzOm550ekcSmsTV+2Vr9iBocf56+5c
         ejXA==
X-Forwarded-Encrypted: i=1; AL+hErGzj0GEWvlhgbOUn6NUPD+4zU/7MjG6guJVqYukbMJx6DI1eHp++nkAuNjSzwRwIss3fK0WrHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8MepvLIdlx/F+1OiqVtDxIOANltN9b4583KCowmVQRbZRunn8
	4c0iyfuXwPQR+/unUlDTtBb2h1FfRlS/EYTdKmzqOrraeyuGN/VfNYTzlhpBYOU5K+iCnRsjMYO
	OASVunA==
X-Received: from pgac14.prod.google.com ([2002:a05:6a02:294e:b0:ce1:6561:f5ea])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:50cf:b0:3ac:8741:e2ec
 with SMTP id 98e67ed59e1d1-3b84bd62f46mr3727215a91.1.1796785671261; Tue, 08
 Dec 2026 19:07:51 -0800 (PST)
Date: Wed,  9 Dec 2026 12:07:20 +0900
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
Message-ID: <20261209030745.2198852-6-kuniyu@google.com>
Subject: [PATCH v3 net-next 05/10] tcp: Rename tcp_plb_check_rehash() to tcp_plb_check_rehash_ecn().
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
2.56.1.987.g2ec0ab4260-goog

