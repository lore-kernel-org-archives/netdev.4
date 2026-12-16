Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406095;
	b=N7lXoDiTw8RLtbJFcAIPNX8cIGcBN3lKu1LpDf0JJAiaEZpMrvxTlo1Qj39oB/H3K4JD
	 Wg1ZulRXYBnd93vMBfZIMMpbfi95gyn5J3lqABjajSU5UtAchfzN+Nkp6quBfOEvPPmew
	 iBscmNYWfWKQhDd+5aEnym0ax9s9J259ZoEvFWC5630TM47RWIN8cBhuiOZIpntHCxanh
	 tnBCPOsP3RZfhc9saNnhYSA5vlVEDnyZXlpKPXHhs72ZE6kOmmUCEOd78wl22PXFVcFe6
	 BQQfh+Cg9Gj/z062Dv99LX2YbNfEcFG0XNwyQI79dZbyOud9KQHaIZc3/fVJqV+BSWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Sn+f2Qp21flLhpSCGKvKqBrXcvC6e/cUF0ntrRD39RI=;
	b=1NlAcFVtSNALNrPVWDcbm+/nne+1IgIjknO6tOCvSj6aDTqhOg9h7Ni3x7K0zmq9ZnO8
	 xb4myDybxZXd3pOSeuAFfhuFEtDaNM3LE07XDwvu7XOJbiSL08h4mnpjOYGDXLKpbAEk5
	 yhkmmRYO8dI/50fZhdZcha3YakfTRGM6Oa9/BzH7AtpMqjXRMCgZVWbz/7M/ANwtWhDlN
	 N/aMvsC3xsk7Y1Js1Ip5ARTqYBW5XsY1BaTysm17pF8u1B75cK5QrljxelBDW8DGdtxSR
	 cUIwdv1GtdFvVcL+YXzTFXcSsQZ6oz34oQijkX+CCFgjkR5tCXJgIFwuE5n1gyYZSTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LdYuexWT;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6378606A334
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6378606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LdYuexWT
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce3ca4adf02so749472a12.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797406094; x=1798010894; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sn+f2Qp21flLhpSCGKvKqBrXcvC6e/cUF0ntrRD39RI=;
        b=LdYuexWT/l9LUXB17kWajzdx7uQJGR8/RtD8wfba1BxwHQFTI8txGzLWk5XKXMwH00
         kAwotbU8Tq6xU/IpSkxmqcoWMNTcWHZfJDf+ghBBDq/CFZhzCzA7AnzcQIrlO1V7AbZa
         LroUzdIahKM8phYeAHbO//5GtcY1ozjgKX9+X0Pl7eaoO6Q31vRFsc66smcMOaEwaB1V
         JVFZN/4BNIgIVwFX0iN0kUP939RNoCiISJjQ+Abryn6od1MBnp6s5JDdvyDYxElwDCWs
         dEbGhczA4ClgU41eFgYVc14PtP3Gm6d8oXmnMc2wDYMQhgCGGGRsb2MlOHDe3UFwCKML
         dpvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406094; x=1798010894;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sn+f2Qp21flLhpSCGKvKqBrXcvC6e/cUF0ntrRD39RI=;
        b=zxejXGTKWxLofOxB/mcus+8GMCrJ/+ifa1H/2KK9Ql1xxRElKxWp9tnYY9KyQRb8O4
         K4TSpxKKRNgeE4JOjfkSh2rQ6IwJV47CCaZRbCa7dVsMXEDbzJTySZA/98LD8sWAE5UD
         a4Nk3WVcXtR07DLV2D3rfcew9z8BAI5loh0Sh4pNig8RBpivGV7Fntin86BQdjeUHKy8
         8t3v5SYapFWZzQgsFb/rrPoI4WuD4BuA8GK8UhuLgHg35/0QZE1IH6r4mWTNQSJLpe48
         SM8Ez65hpSfHK5bJlcbE2OHgipRSvhgAaUQzIiVwxeuTvrUD7P3f6xEeMGxxi2AVO0tz
         usWg==
X-Forwarded-Encrypted: i=1; AL+hErHHOGS/0WGkgZpbqt3kwPSxVxU2om5ZWwA+JYavK3I9qjUezwaCuaVgUV8T0V7NwGL3Qgu94DA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqYulYu9C+ADu3u1Unn+s0EvXzjOKPGtJ7kZ/u4MO21QwYs54C
	+0znDg7SF165AUc81xt+1neIUDEYwmD5Pa+4PQak7jTDqBAhHFnbbg8k6lnpsjJdGC2uTb4xbYB
	f8XrnYA==
X-Received: from pggo23.prod.google.com ([2002:a05:6a02:8297:b0:ce1:27d8:d554])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:a120:b0:3e4:b798:4b2
 with SMTP id adf61e73a8af0-4282db2fcedmr1797006637.6.1797406094120; Tue, 15
 Dec 2026 23:28:14 -0800 (PST)
Date: Wed, 16 Dec 2026 16:27:12 +0900
In-Reply-To: <20261216072809.1914227-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216072809.1914227-5-kuniyu@google.com>
Subject: [PATCH v1 net-next 4/6] tcp: Define priority for reuseport attributes.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

inet_lhash2_lookup() / inet6_lhash2_lookup() calls compute_score()
to calculate scores for listeners in lhash2 to choose the best one.

However, compute_score() does not define clear priority for each
attribute.

For example, the score is incremented when address family matches
or sk->sk_incoming_cpu matches.

The next patch will sort listeners in lhash2 by score in the
descending order.

Let's define the clear priority for each attribute.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

