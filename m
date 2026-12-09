Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785673;
	b=cMo6uvjmhxhfVQxtPdbmN2MjsXHoHdV9hZjK55azJS9Ag20FWv4lOGwoWFzTn8ROd00d
	 VSq2Z+kPLb5nW0yMxVLzKHCAmsaR6Ezud0SxGjQnwT+By5m7zQ38ni86aR3lh1jjCk9GB
	 oOaF90VM9ejz997ipUY2HlKZETN4vPWrekef7l6IsBmly7toslns6MpxFBmLHusGR8le4
	 TWoor+za2FmjYgBFKtXTSgRh8gBxtUPEQ7g3jNeGCg8DOcZZjqcd6+mvMcn/uGNx2hJ/7
	 N4u5nCpppVnmm6n/MHbqLGjd5hArfiysynMo5v7SaU2VNmjvtcIKkVIcmSjt5HetMiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Pws61o4jDhM2k4/v9pV/tZosT/BYt79+QAgzXQVJjqg=;
	b=x79BpdJTGpiPHwDiKxyWGYambesX0mehFzzWP+9v21VCvFxZ3s18v2dbMwWdwZxDEd4y
	 8OVs0LOioT+wEFTZvVPZbLDTnYRNgPkFf42b2xcUpGaJAkTdOcZTk0QmuMPr04Oxd/VS+
	 thtUG63jeIB6aLwC89lTkbWRSvqCLIfR8bAboBQ7OwxfkMXIDtTD3V5JtyBPsEWyu5Xad
	 +wcAWGJ0YDzqJEkCVDtoVgmy2+HXFaktYdukctkJ8g+j6mDroGvFEzwJlazlPEmp2T3XE
	 jjkzFJeJ2F3uVpQCRjZlONP3Lgj6RYqZRXIxPXBYAD6Q+76sA7oTFMOfc8VmH0DLMxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RLk9urIv;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99EF6606A68D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99EF6606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RLk9urIv
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso455985a91.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785672; x=1797390472; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pws61o4jDhM2k4/v9pV/tZosT/BYt79+QAgzXQVJjqg=;
        b=RLk9urIv4rr+VYfF97cuSoHsZap2KbRWWX6FoDEHRIXfhMRJEM7+OHgMTlISjBjC5a
         6CGNkhKtPfAFKNI1UFQjQ0xthtFSnIE9+wkMfkcs4qaxnTJ+8FUEFZVB8d45j5jdGl6/
         op5XkSXmVq9SIpI0ccdn31NJ0MEPIuaodxkImpEEI/7v9Y5JNve3YVy/Qj6QIkkFoIDK
         qoe+aQswFJLU+VfDbVpGkepXrQNMB5V25ml5+upmKQpWvNAJLOSa0ulXRqzBxLGxtABF
         NkhwKr3YGnP7m9L8FeGUwzH8qb3joktNkCoqLAaXRt5io3As2HTV8Z8yzXCuUfk3JqU4
         wsLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785672; x=1797390472;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pws61o4jDhM2k4/v9pV/tZosT/BYt79+QAgzXQVJjqg=;
        b=wzdRXT/oeO1zrcuV9YN3Dxgvy77GSciSmjoWM7ct3H7hb2doaBGRcuWTUWIh6G6LyZ
         YMBtZ5NUO8hHtmB+9xkvHPCP+7RdulCHHCAP2r+I1s7/8vih09YEJraAoJusJayCMvim
         wX/o95hAUlUxtSrEPklB+8kOqikr2Yzt3KvFxLW+nnMJH6EcDiSMinnwSUX2l0L0XFAp
         hLrnqyVVL68L7FIABIJtKmHtOa+8JA7QvSuKEB4KDicIDWIWcjd0kYKSYpJYU8l16JC/
         kk23+nZCEo5QJf0MV0ZNMBK3oVjiClVHmCRQreQiZYPR4UM82ysoGEBwP6aXkgHyYExi
         AGSg==
X-Forwarded-Encrypted: i=1; AL+hErHLA/q1IYLHKUlE/rUEPxgvMNSoMPrWxW4I4/QlpdCzWwV/kOLoIfclHFlqsrj9gzdsS40lB88=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKYzM26oW/dY9y3/do9AlCSJ5MqEV+cuOME24GPb1ZK00nEYDG
	Ve1Du54hkVPbdZhdTEbJpWYHna550GrocWjn70n3EIqrmNYBP134qOKYYP9tubdL6N2RR3fg+uJ
	+wxE+gw==
X-Received: from pjbsz8.prod.google.com ([2002:a17:90b:2d48:b0:3b8:484f:eafd])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:57eb:b0:3b4:f23:43f8
 with SMTP id 98e67ed59e1d1-3b86f39b84bmr1770836a91.20.1796785671935; Tue, 08
 Dec 2026 19:07:51 -0800 (PST)
Date: Wed,  9 Dec 2026 12:07:21 +0900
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
Message-ID: <20261209030745.2198852-7-kuniyu@google.com>
Subject: [PATCH v3 net-next 06/10] tcp: Factorise tcp_plb_rehash().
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
2.56.1.987.g2ec0ab4260-goog

