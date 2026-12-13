Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200434;
	b=w0kf08MqhJia2iDeDy+Mw3Lyhv4mmqx8GKr5UGPGfWrDDfW/jWOmNKnfqBxFaDwgdLxc
	 zX/1VJ1tVPoVQ5OgTqAg9nPgu/jTe6b9BxGR+3RCynmCD4tnGSAG4sfAzUTohuQBRInke
	 c1Mr37TofU6YX0GxtF2/zaibaWp8tax8xTyAlKi8GoGCTrLH1NbIpMkjWyJclP7ALYATg
	 3C6UgYP+jCU8Z2e0r04A4UTWvsrZQumKjlor6qIAISre74Bs80po1luZAKDYWWwS9HmDJ
	 nVjGRUJxN8rJGPXBFAcvcFHW+2CS/4x568kUnqfyTLhzYk7scV6glkf5HyIWZyF2siA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ITZCr1hSuyEOl/EUMIb+iYgp7Vta+08BxNcC6PksDUQ=;
	b=qrdKMk7w0qADL+DX2mWssyGa9BK7WlNWgZieSZQhdbXS8R9YIOBZ54kE+7xDSFmTpkKL
	 ztsTRRAEissFpIkyDwJLdP2HwECqwlfwXUWXYLEdgCWqDDHqMdSmdBoNS3T8jSNSZVQjP
	 uSxkPgM8U5yECI70BzP6hv8RPJqchpJSPnnHpF+HxdNvk+huUGjvtgj8ytbRrhmASHD/L
	 V3SDZ6GFYIMEozBbxSXwjG6PMlTuUfl3hSOpClbZCedy34c1oN0gF6EAe9LpZQ2yExMcC
	 NdC63wUln0y7/sVALbJb9VR+Q1oW/oWRMisjAZwTN1Sa6V82levQMpONWajHhjOF80Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgEhn7J4;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FED9606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 22:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FED9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgEhn7J4
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385c497bf94so6322416eec.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 14:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797200433; x=1797805233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ITZCr1hSuyEOl/EUMIb+iYgp7Vta+08BxNcC6PksDUQ=;
        b=UgEhn7J4IbX2bY3v45v5eYOgPmuAamchs5cDKw2Pq42f/i8ZwjOGVqwX5BUyVCDdaI
         3RqXCnoA608QXan4j6Tl9kVBOpoF13IDuyyvSzuG+5RuysdbzNLlwOlp+GjgGKrFa+yK
         I3Db6ayEF7vN7uEP3IIy8nrkmNeMw0/6nigmHlJ+b1nMsC0yJAec4Ebp0Aj2O6CoRBEa
         oGHAWQf/NCGNuhhnQH2rDVZfMLNnwtxctJ8fc3FhU1FhemQ4rxoOpFmm7+j5jjgM45V9
         Wr6TdqlGSSRhJMWYSWbjOn7cvH2FDc/EnFdZLEz0mrdDuehD97BUYKlIgePX9lSTNFa2
         +TQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797200433; x=1797805233;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ITZCr1hSuyEOl/EUMIb+iYgp7Vta+08BxNcC6PksDUQ=;
        b=TkC+xmh10jW/3vT1MWaIL2hjI3VM7Wc0Q7Zku6iZ8+hy+Qrj/fwh3EbagfJUEST5Ov
         3xSCTvvkyMvS8kTXJ5TNqHQBXOWpL6LASSc+HDLB1f10n3buM6CNuhbDpRvvSsuBf5kn
         mpzzKJaUfX2h57lZHUMFmAbYF3hnc04CNLxd2LpRNIalc97P5yhTRodG+gksjdwpTFeA
         ij45+nd/BfG3+fi2I7Cyn9LWm5kLdrNglmp0fE/06m/uSH03dyy9OBRm6sS3PtPSZcVk
         N2Hxx5Y9d2fyl26i29mNODQDgRHlaNvUCGl0vLeLcT3W5Ge2Gczr3KVJ3OCelK4+aGyC
         PcWQ==
X-Forwarded-Encrypted: i=1; AL+hErHbN9KOyeH2O5/u6STlU4q5cjzMoBgcevV59RjloxiVDGYdj9SeusFh6Ohwt8jhhsaH8UpdFXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3epBEVmg+U53t6NNFOs+tMniYr09METrB8atl4tfNxDLNvxvZ
	vwWWi6+5yxD84VBzPgiJfQ3lRmMpgSpndNwWbWJ3MJkIgb+lFmrWg/Mt
X-Gm-Gg: AZFdTZfeMTHWd+xK1FuKBsnPC141yW4eCcDHFhctnRCRz4aBfkcGdN+RR7ENEuVc+nL
	aVa/Rp/5xTVIDek644VVCQpRHKJxVN/9l0hi1V4lXu9gnLV9FnmbL40p0gtUCTGrfR+gI9fGWAc
	llGWmoiPuVJdJt1/nNYK17si3uhGFJsQgRWJ+iuHW64+8L4CD1cgmqmdW64fpnbEYA92HCAJiOT
	g8eAoCpGear9tV4/dmwkMSXz/DXZUXYKty0Xo5LKdN3gnz64PXzlo1E3JuzhYZUQRj/fFWNYm4A
	qBE34QzvIuhVVuxW5TM2zv5yG+Ome87SBOyFOwvO4TsrxvH9hozg77+Izy94dqdjnWNos1Cimo5
	7X6pnuox7WRNfwnwGSXMT4accsucyGuOK4enYpFFDuFtiMZbHL1t+uHDr1dCNc3DYP+rJpdc0o4
	gcjAl4UdkgFEsny7yPlcI9xfIWwwcNM0fmuTNe6+WGZWycCS+FdQpJOvJddW7ORoxNWYUH87pRx
	Dz/RSTM/C9WYtKm7sWaS90VV6Dkcl7TxY4X4AmLRmIWqJSV/7ZhpwO9O51OfBmPUtHIkca5202m
	88MCQjd09D39z5SFRn2RP5gzK6L+BwU8u0idyQat8pLm4gH0ZC1g7FAQz8aApNN+9PmaXqXhEJ9
	w5xXGAVUGnGsQ2sQnAtoxBy5/X6MKCPlAE/22voyPldfnMA==
X-Received: by 2002:a05:7300:72ce:b0:387:4a26:f4d1 with SMTP id 5a478bee46e88-389f6416882mr7063849eec.41.1797200433054;
        Sun, 13 Dec 2026 14:20:33 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm26446873eec.19.2026.12.13.14.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:20:32 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH net-next] tcp_diag: reuse scratch arrays across hash buckets
Date: Sun, 13 Dec 2026 14:20:31 -0800
Message-ID: <20261213222031.2060107-1-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

tcp_diag_dump() declares two scratch arrays, 192 bytes together, inside
the loop that walks the established hash table. With
CONFIG_INIT_STACK_ALL_ZERO they are cleared on every iteration, before
the test for an empty bucket. A dump pays for the clears on every
bucket in the table, including the empty ones.

Move the arrays to function scope, so they are cleared once per dump
callback. No functional change: both bucket walks reset accum for each
batch and write every slot in [0, accum) before reading it.

On Linux 7.3.1 x86-64 with CONFIG_INIT_STACK_ALL_ZERO, a dump of four
IPv4 sockets from a 64K-bucket established table took, in collector
CPU time:

  GCC 16.2       502.88 us -> 90.38 us
  Clang 21.1.8   503.37 us -> 73.50 us

Each figure is the median of four boot medians. Across both compilers
and CUBIC/BBR, the median paired savings were 0.40-0.43 ms per dump.
The cost removed is per bucket walked, so it grows with the size of
the table, and a collector that polls each network namespace pays it
once per namespace on every poll. Without stack auto-init, the savings
were 16-17 us per dump.

With CONFIG_INIT_STACK_ALL_ZERO, a callback that only dumps listeners
now clears the 192 bytes once on entry; before, that path did not
touch the arrays. On the quieter host, the 16 paired listener medians
ranged from 5.89 us saved to 6.12 us added. On the busy host the range
was 6.91 us saved to 7.30 us added.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 net/ipv4/tcp_diag.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/net/ipv4/tcp_diag.c b/net/ipv4/tcp_diag.c
index ba1fdbe9807f..67a21b3cf910 100644
--- a/net/ipv4/tcp_diag.c
+++ b/net/ipv4/tcp_diag.c
@@ -311,6 +311,12 @@ static void twsk_build_assert(void)
 #endif
 }
 
+/* Process a maximum of SKARR_SZ sockets at a time when walking hash buckets
+ * with bh disabled. The batch arrays are reused: slots at and past accum
+ * are stale.
+ */
+#define SKARR_SZ 16
+
 static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
 			  const struct inet_diag_req_v2 *r)
 {
@@ -319,6 +325,8 @@ static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
 	struct net *net = sock_net(skb->sk);
 	u32 idiag_states = r->idiag_states;
 	struct inet_hashinfo *hashinfo;
+	struct sock *sk_arr[SKARR_SZ];
+	int num_arr[SKARR_SZ];
 	int i, num, s_i, s_num;
 	struct sock *sk;
 
@@ -385,11 +393,6 @@ static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
 		s_i = num = s_num = 0;
 	}
 
-/* Process a maximum of SKARR_SZ sockets at a time when walking hash buckets
- * with bh disabled.
- */
-#define SKARR_SZ 16
-
 	/* Dump bound but inactive (not listening, connecting, etc.) sockets */
 	if (cb->args[0] == 1) {
 		if (!(idiag_states & TCPF_BOUND_INACTIVE))
@@ -398,8 +401,6 @@ static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
 		for (i = s_i; i < hashinfo->bhash_size; i++) {
 			struct inet_bind_hashbucket *ibb;
 			struct inet_bind2_bucket *tb2;
-			struct sock *sk_arr[SKARR_SZ];
-			int num_arr[SKARR_SZ];
 			int idx, accum, res;
 
 resume_bind_walk:
@@ -481,8 +482,6 @@ static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
 		struct inet_ehash_bucket *head = &hashinfo->ehash[i];
 		spinlock_t *lock = inet_ehash_lockp(hashinfo, i);
 		struct hlist_nulls_node *node;
-		struct sock *sk_arr[SKARR_SZ];
-		int num_arr[SKARR_SZ];
 		int idx, accum, res;
 
 		if (hlist_nulls_empty(&head->chain))

base-commit: a53bed0517b24acc34c90244e81c675f9afa6056
-- 
2.56.0

