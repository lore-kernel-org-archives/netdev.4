Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562165;
	b=Z2SEETmFuOgQ7aKWzFGanoe9wqq1edjR6OWhvNsa+rcR77TyvifxRxOvxORmUrxVc6Zo
	 +iZyGOFkGURO4F5V9Q9z1rjn0cLmU5PpXRdlSzfEVaS52nsvq3w1jc8UwbkbmMckGdhDl
	 jFK8dIskftuWpWo+pLO5YOCkWeJEaEv4aZfVI+hP5+FslFyKsQ1YH2db+5rOgXizjPHy9
	 2jI1ISzpv4BbAn+f3T33QXd7Xz54BJW9pedghWrzXamDFRfepVEzuuSP72ETXo/LfQI5N
	 1TMkjk9z7kTLWs+qsLgMmR7STCL1cngtKUgM0ScHwvrpVVauUBrEgrmCyOX/r0qtY/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=m+qpL1xt7CSOpRo3GXcQh6IAIqDI95h4HUp/zuVRrdQ=;
	b=M8DinRwm7vOjAYPYv6STwCrQjPDCJXTAP4canRxu6/37xoqoEc96R0Ez5zVvEdHE/Zog
	 VFZ5E93p4m2Ir+V3+VOJoYCSDRGwhSMPy2/7ZtppE5dmPR2hSssQ9wre1Lhao4j0bfBzf
	 rxu2SZ5dj0DOyT07mUs3EbUGmA8WlxS9f+QD1krrfE18XjsUUg/yqRNmG8cokMAQzSaWw
	 QF64tgi1nEzkzXvqmUYMxfiP5I93uyeudR2kQtsC9vvqL+4FQYHFEAFji9W9ZlSyRso/r
	 ttPCbRFuGiieJv3vnacKjHD5W8n0GFFuBfYYjFRmekDCt+p1ShwpNHb1bZuW6/6oJLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="bWgX/51P";
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB14606A68B
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB14606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bWgX/51P
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b95f6de924so1575241a91.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797562164; x=1798166964; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m+qpL1xt7CSOpRo3GXcQh6IAIqDI95h4HUp/zuVRrdQ=;
        b=bWgX/51PG+AAghVq158VRBPsl8sdk1WDZspdf6tXDjSzP9e4OGH4Liu0B70EoW0o2O
         nNLiMiI8IW6158QfqO6rRt1AIsDAFH1bs3Bx9ppukYXI7Cikf+25Dx+65uT41SIVEr2I
         udeiGPR2r2O0dpIMa1avd+YcR73oRhMbhx1RWFtg5EULfcJnbeWWce/ml+c15/FOwqG4
         mOMJZjCtJFQsXmuvBZc+PMTF3C07lFs4bPKrZdteYtibdeSlTpNcxYBQnsbSe10MsJXv
         nLQ0mJQl5V733v3cfRHEY6SiVnvAJ6q8evcsQuFwNtEP7sy4+H18A7COovsVYkdEtmj6
         VG7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562164; x=1798166964;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+qpL1xt7CSOpRo3GXcQh6IAIqDI95h4HUp/zuVRrdQ=;
        b=Rj10rbTdRrB3wTD4z7MfUc+7WFNcajc9V8cZmSzsXv5p0QQ5+dhxhZGfvw2Uy2ZG0c
         TI7pBHz+9JIeOpuBEa9QQ5Arqm/hq1Dj9Vl+gcrnxoOzRruDyLE3oVkCroGMXiktYHkr
         mI21XACKGNrNDGCPh+NhpuUw2YUngyDMpXTK4s0YZMBYTiEeQZKypC4WSBinsu0ZGmEj
         jw5k1WjAreyNBX1mfPvEQVcTq3PHHACbl5rQMY19PphJ95cjoSxNBB7gBu55x4uSxvP/
         XTBad0BqRhLyO/ZgMYrZaOK72eEBO3/wPpy2Id1BK27PYLWh7lSvgQyYjMhVxDVeqIJg
         Wp/A==
X-Forwarded-Encrypted: i=1; AL+hErGoq7RyT6bPNc1qv0JWdORiLX8rlpnBQMyitohUB5a/AiKcu4CVK/lzUeprctLmVauejhQTEUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOUZRxz+LXcobJ2wKlwrKYS19HvljIqmgzU69vR6MCqOTAKBjC
	rUMmUEjscCM01mHhee8rZ+b9SC9NHbcDlOLKtCnQc9EtcjWH3BnMu/+fdh6ZWrAWgkgL3upXWNv
	pSV+ceQ==
X-Received: from pjk5.prod.google.com ([2002:a17:90b:5585:b0:3b5:28a:10c4])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4c05:b0:3b9:568f:61b8
 with SMTP id 98e67ed59e1d1-3b98f6aa1c1mr606990a91.43.1797562164325; Thu, 17
 Dec 2026 18:49:24 -0800 (PST)
Date: Fri, 18 Dec 2026 11:48:33 +0900
In-Reply-To: <20261218024919.1313996-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218024919.1313996-1-kuniyu@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218024919.1313996-5-kuniyu@google.com>
Subject: [PATCH v2 net-next 4/6] tcp: Define priority for reuseport attributes.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kalash Nainwal <kalash@nexthop.ai>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

inet_lhash2_lookup() / inet6_lhash2_lookup() calls compute_score()
to calculate scores for listeners in lhash2 to choose the best one.

However, compute_score() does not define clear priority for each
attribute.

For example, the score is incremented when address family matches
or sk->sk_incoming_cpu matches.

Also, even though sk->sk_incoming_cpu is a best-effort attribute
and should have lower priority than sk->sk_bound_dev_if,
sk->sk_incoming_cpu will win in the following case:

  sk1: AF_INET6 (v4-mapped), bound to a device, cpu mismatch -> score 2
  sk2: AF_INET, no device, sk_incoming_cpu match             -> score 3

Let's define the clear priority for each attribute.

The priority is sk->sk_bound_dev_if, sk->sk_family, and
sk->sk_incoming_cpu.

The next patch will sort listeners in lhash2 by score in the
descending order.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
v2: Describe listener selection change
---
 include/net/sock_reuseport.h |  6 ++++++
 net/ipv4/inet_hashtables.c   | 41 ++++++++++++++++++++++++------------
 net/ipv6/inet6_hashtables.c  | 37 ++++++++++++++++++++------------
 3 files changed, 57 insertions(+), 27 deletions(-)

diff --git a/include/net/sock_reuseport.h b/include/net/sock_reuseport.h
index 6e4faf3ee76f..5fe60bb1c47a 100644
--- a/include/net/sock_reuseport.h
+++ b/include/net/sock_reuseport.h
@@ -29,6 +29,12 @@ struct sock_reuseport {
 	struct sock		*socks[] __counted_by(max_socks);
 };
 
+enum reuseport_score {
+	REUSEPORT_SCORE_CPU		= BIT(1), /* sk_incoming_cpu is best-effort. */
+	REUSEPORT_SCORE_IPV4		= BIT(2),
+	REUSEPORT_SCORE_IFINDEX		= BIT(3),
+};
+
 extern int reuseport_alloc(struct sock *sk, bool bind_inany);
 extern int reuseport_add_sock(struct sock *sk, struct sock *sk2,
 			      bool bind_inany);
diff --git a/net/ipv4/inet_hashtables.c b/net/ipv4/inet_hashtables.c
index 59507d78b42f..95b577224c6e 100644
--- a/net/ipv4/inet_hashtables.c
+++ b/net/ipv4/inet_hashtables.c
@@ -353,22 +353,35 @@ static inline int compute_score(struct sock *sk, const struct net *net,
 				const unsigned short hnum, const __be32 daddr,
 				const int dif, const int sdif)
 {
-	int score = -1;
+	int ifindex, score;
 
-	if (net_eq(sock_net(sk), net) && READ_ONCE(sk->sk_num) == hnum &&
-			!ipv6_only_sock(sk)) {
-		if (sk->sk_rcv_saddr != daddr)
-			return -1;
+	if (!net_eq(sock_net(sk), net))
+		return -1;
 
-		if (!inet_sk_bound_dev_eq(net, sk->sk_bound_dev_if, dif, sdif))
-			return -1;
-		score =  sk->sk_bound_dev_if ? 2 : 1;
+	if (READ_ONCE(sk->sk_num) != hnum)
+		return -1;
+
+	if (ipv6_only_sock(sk))
+		return -1;
+
+	if (sk->sk_rcv_saddr != daddr)
+		return -1;
+
+	ifindex = READ_ONCE(sk->sk_bound_dev_if);
+	if (!inet_sk_bound_dev_eq(net, ifindex, dif, sdif))
+		return -1;
+
+	score = 0;
+
+	if (ifindex)
+		score |= REUSEPORT_SCORE_IFINDEX;
+
+	if (sk->sk_family == AF_INET)
+		score |= REUSEPORT_SCORE_IPV4;
+
+	if (READ_ONCE(sk->sk_incoming_cpu) == raw_smp_processor_id())
+		score |= REUSEPORT_SCORE_CPU;
 
-		if (sk->sk_family == PF_INET)
-			score++;
-		if (READ_ONCE(sk->sk_incoming_cpu) == raw_smp_processor_id())
-			score++;
-	}
 	return score;
 }
 
@@ -422,7 +435,7 @@ static struct sock *inet_lhash2_lookup(const struct net *net,
 {
 	struct sock *sk, *result = NULL;
 	struct hlist_nulls_node *node;
-	int score, hiscore = 0;
+	int score, hiscore = -1;
 
 	sk_nulls_for_each_rcu(sk, node, &ilb2->nulls_head) {
 		score = compute_score(sk, net, hnum, daddr, dif, sdif);
diff --git a/net/ipv6/inet6_hashtables.c b/net/ipv6/inet6_hashtables.c
index 1eea584d80df..a6311a2e7379 100644
--- a/net/ipv6/inet6_hashtables.c
+++ b/net/ipv6/inet6_hashtables.c
@@ -130,21 +130,32 @@ static inline int compute_score(struct sock *sk, const struct net *net,
 				const struct in6_addr *daddr,
 				const int dif, const int sdif)
 {
-	int score = -1;
+	int ifindex, score;
 
-	if (net_eq(sock_net(sk), net) &&
-	    READ_ONCE(inet_sk(sk)->inet_num) == hnum &&
-	    sk->sk_family == PF_INET6) {
-		if (!ipv6_addr_equal(&sk->sk_v6_rcv_saddr, daddr))
-			return -1;
+	if (!net_eq(sock_net(sk), net))
+		return -1;
 
-		if (!inet_sk_bound_dev_eq(net, sk->sk_bound_dev_if, dif, sdif))
-			return -1;
+	if (READ_ONCE(sk->sk_num) != hnum)
+		return -1;
+
+	if (sk->sk_family != PF_INET6)
+		return -1;
+
+	if (!ipv6_addr_equal(&sk->sk_v6_rcv_saddr, daddr))
+		return -1;
+
+	ifindex = READ_ONCE(sk->sk_bound_dev_if);
+	if (!inet_sk_bound_dev_eq(net, ifindex, dif, sdif))
+		return -1;
+
+	score = 0;
+
+	if (ifindex)
+		score |= REUSEPORT_SCORE_IFINDEX;
+
+	if (READ_ONCE(sk->sk_incoming_cpu) == raw_smp_processor_id())
+		score |= REUSEPORT_SCORE_CPU;
 
-		score =  sk->sk_bound_dev_if ? 2 : 1;
-		if (READ_ONCE(sk->sk_incoming_cpu) == raw_smp_processor_id())
-			score++;
-	}
 	return score;
 }
 
@@ -193,7 +204,7 @@ static struct sock *inet6_lhash2_lookup(const struct net *net,
 {
 	struct sock *sk, *result = NULL;
 	struct hlist_nulls_node *node;
-	int score, hiscore = 0;
+	int score, hiscore = -1;
 
 	sk_nulls_for_each_rcu(sk, node, &ilb2->nulls_head) {
 		score = compute_score(sk, net, hnum, daddr, dif, sdif);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

