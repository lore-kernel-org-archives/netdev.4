Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613312;
	b=Nq1IcOHgn17m0pKmGcyKhn0pWzCM2d5BMCB00LDykMLc8Sp6RO5dBngujDRx9BgpJ/Tz
	 nEPWHS+qTRmqj3IN/8aystBgdKvsh/yMyitC2/XUIDFP5Ym817TKy+7fOq54VACcPbph3
	 LIn9G6loqtrPGXS+43pujhKOvkv2q77Acr+K1rqqS17D0mhXT/twY0M8RUUwB3pxXbDju
	 a4Lvh51W1JRU+iGSWSSx9UP/mVxz1GBTPCFEJlqbqGit1P8qdWaz+WWrHgJz7yLoyYeru
	 vl0OLMlm/k0OBuZNAykYVL8x4gHBBikYBkMwYNwbVfxJjRXMUFMafwsrt/oonDGmz6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QUCOp8GFiF3jyRcGn+ZfUyr4c6pn6L/R8yy+9h0Oe6w=;
	b=tTBjnnLoOzhWUhaf+hFwai9qbuO4/e7jSw0BfRWWltjyXfDLq3SesNY8e8oAWcf4vuFl
	 pl8SJl/XDu/KopPmLeA/dqrzjshMAiOj3iMWjbWbldHUBC4i3mh4L+pSVQ5igpivJYbeL
	 Jwtx3HMGo/8/DVLgWuKylrnuiP5ZWIUP4gn02XICGMdrSeqpRLcXrSVuarSolgnigDn/4
	 oBa02JyFM8sPfow2uEgASbDth6rAJ9IEfQfKadO6HdN4HGjH6rrwvt2JqmaajZX8nrwin
	 kg7aIVbZMqHnBnxTncw2dMasJc6vXkHMuKYgVyLoU+rp2w+7GGw754osB2S9hQ9Y0Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FSBvFRGl;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBE2606A337
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BBE2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FSBvFRGl
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e1b177df04so378286b3a.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 19:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796613311; x=1797218111; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QUCOp8GFiF3jyRcGn+ZfUyr4c6pn6L/R8yy+9h0Oe6w=;
        b=FSBvFRGlFfD7Qd4q1zdkYg4s02Y7L6Tl/MZbr8sERw1ti1CW8t9KdlF2D/gzQ4PPv4
         IEYfeGYYDmMcXzenYLACu3DzEQdluFM+3n80mIdUsVcHknKgYiavgZv6L+rBO+A/lPdG
         If9Z37wYZ/2n368Odu75+p27KtQ/s006pEW9GsFRgwYd1Wm+SfjPMf//uNc1nWSYCZOl
         RqxvFijvUQkh9VWrtbQkhkiISuIfat66vTrANnZVlScVGRopNtcH+gyWUNXucBd7VEL5
         /65ZnLwGEjd7//SzPbwTYF/yc2tIrJlyJHwwhaoCN7eYfhV1zU7R48F4GGWE4dO9OGJh
         yFeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613311; x=1797218111;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QUCOp8GFiF3jyRcGn+ZfUyr4c6pn6L/R8yy+9h0Oe6w=;
        b=1vMROjm2GiOhO1Pqjr21746YgVe9d8n/U+EIIHUcKuQT6Byhnh5Sc3RGcY1RjacxUo
         R8t+1IrPHY0XmHMtZKhcc9e6E5sKDIZvi3+wEQQEAiYOtgTbp+vKteUx5YxcxOjYwYG8
         8LNFyGxp414EQ1pWSyrHrJJH2OCkVyfKiK61dg/LC5euHH9QgQEo4BIksVS/+/0x/KEX
         ndUfv1WGyp3xy1eAyVzJZWD7WYXfq78xVjVS1AvJrh9SJQFUmzw+knmKfRltDdVGz/BR
         TsNeky/bE7GPMVFw2kpGRC2iuKL9EqZr3yB/SaqLSuEWAyie4xzDOfrM1gZNCsTUovrG
         xevw==
X-Forwarded-Encrypted: i=1; AL+hErGS284xKRXkwcxKcSCaf4b4gRDAkv4MthsL1m7XJDbbVkWWN2AdQOmpPKqO/BS0+mWQgnWvnL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgRX4SflbrCl0j0A3UN8yECYMbH+IMS6OIshHpZTaeIvXXwJG/
	faZ3AweNlA8iDetujoa245kfR6+I0wBsTzpeSD0CLNaGk/xw8NG/mNMjMXUPajHzx4y9D0nmcFJ
	SzsaQWA==
X-Received: from pjbbg10.prod.google.com ([2002:a17:90b:d8a:b0:3b4:1ab3:1458])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4a8b:b0:3b5:d94a:fdeb
 with SMTP id 98e67ed59e1d1-3b5e054f80amr7034968a91.6.1796613311370; Sun, 06
 Dec 2026 19:15:11 -0800 (PST)
Date: Mon,  7 Dec 2026 12:14:34 +0900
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
Message-ID: <20261207031505.1813000-7-kuniyu@google.com>
Subject: [PATCH v2 net-next 06/10] tcp: Factorise tcp_plb_rehash().
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

We will introduces Generic PLB.

It will share some code with tcp_plb_check_rehash_ecn() to
perform rehash, update plb_pause_until, and increment stats.

Let's factorise the common part as tcp_plb_rehash().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 net/ipv4/tcp_plb.c | 46 +++++++++++++++++++++++++++-------------------
 1 file changed, 27 insertions(+), 19 deletions(-)

diff --git a/net/ipv4/tcp_plb.c b/net/ipv4/tcp_plb.c
index 37c7b6be8763..59e4fe3bfaf1 100644
--- a/net/ipv4/tcp_plb.c
+++ b/net/ipv4/tcp_plb.c
@@ -41,30 +41,12 @@ void tcp_plb_update_state(struct sock *sk, const int cong_ratio)
 }
 EXPORT_SYMBOL_GPL(tcp_plb_update_state);
 
-/* Check whether recent congestion has been persistent enough to warrant
- * a load balancing decision that switches the connection to another path.
- */
-void tcp_plb_check_rehash_ecn(struct sock *sk)
+static void tcp_plb_rehash(struct sock *sk)
 {
-	bool forced_rehash = false, idle_rehash = false;
 	struct tcp_sock *tp = tcp_sk(sk);
 	struct net *net = sock_net(sk);
 	u32 max_suspend;
 
-	if (!READ_ONCE(net->ipv4.sysctl_tcp_plb_enabled))
-		return;
-
-	forced_rehash = tp->plb_consec_cong_rounds >=
-			READ_ONCE(net->ipv4.sysctl_tcp_plb_rehash_rounds);
-	/* If sender goes idle then we check whether to rehash. */
-	idle_rehash = READ_ONCE(net->ipv4.sysctl_tcp_plb_idle_rehash_rounds) &&
-		      !tcp_sk(sk)->packets_out &&
-		      tp->plb_consec_cong_rounds >=
-		      READ_ONCE(net->ipv4.sysctl_tcp_plb_idle_rehash_rounds);
-
-	if (!forced_rehash && !idle_rehash)
-		return;
-
 	/* Note that tcp_jiffies32 can wrap; we detect wraps by checking for
 	 * cases where the max suspension end is before the actual suspension
 	 * end. We clear tp->plb_pause_until to 0 to indicate there is no recent
@@ -86,6 +68,32 @@ void tcp_plb_check_rehash_ecn(struct sock *sk)
 	WRITE_ONCE(tp->plb_rehash, tp->plb_rehash + 1);
 	NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPPLBREHASH);
 }
+
+/* Check whether recent congestion has been persistent enough to warrant
+ * a load balancing decision that switches the connection to another path.
+ */
+void tcp_plb_check_rehash_ecn(struct sock *sk)
+{
+	bool forced_rehash = false, idle_rehash = false;
+	struct tcp_sock *tp = tcp_sk(sk);
+	struct net *net = sock_net(sk);
+
+	if (!READ_ONCE(net->ipv4.sysctl_tcp_plb_enabled))
+		return;
+
+	forced_rehash = tp->plb_consec_cong_rounds >=
+			READ_ONCE(net->ipv4.sysctl_tcp_plb_rehash_rounds);
+	/* If sender goes idle then we check whether to rehash. */
+	idle_rehash = READ_ONCE(net->ipv4.sysctl_tcp_plb_idle_rehash_rounds) &&
+		      !tp->packets_out &&
+		      tp->plb_consec_cong_rounds >=
+		      READ_ONCE(net->ipv4.sysctl_tcp_plb_idle_rehash_rounds);
+
+	if (!forced_rehash && !idle_rehash)
+		return;
+
+	tcp_plb_rehash(sk);
+}
 EXPORT_SYMBOL_GPL(tcp_plb_check_rehash_ecn);
 
 /* Upon RTO, disallow load balancing for a while, to avoid having load
-- 
2.56.1.915.g69d5ec7298-goog

