Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014737;
	b=4s3ehYp/J5XBE4Qv4iPNoFKudFQ9/aLswNUjoH/b40uFmsxGzBMuptXo7X7erutmBn1m
	 B/WIRbZSUZfYXc4zPTTWXTK2ELTr2eDeTX4xJ+ExVs0WxHZQUmpC2ufj0IoS0cBTHH3v5
	 /5KkQ4cjWU5wKo9WOiWiE5/Y2y9LSIZETM4pNJ6EKTYkkSIZJ3Z39hYHsd24U/e01spSB
	 WK79ykEjJ+M6QeBfN1ULQlOFF5oc7Ppfwf1WAVAEggzl+YmwVnrfmeJWV2x2J+QhgeeaD
	 gHwBcOuwe+yE0n/o8GgTkBBKDtM2dVrDi6tQKPOsgsQ+myY4bVXgcMspqJndZ6FwAbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=kELmVG7nY7jil/OplI3Y2Q83M/cR9DkzCQZVdR80wBE=;
	b=IRWDSlC2vm5B7gbZkQTH/6HU6JKBYdqQX7GYWcWHZ50uzOXWP7e0tqLCNf84aHVcWgnE
	 xHHezf5pJJC/m3hdzaXGKAlmX5OnynGZk6BQ7+RkAj+01oZXnkjOs15IgVZqpv9RljLJd
	 zCDfBZ3hQRFI/L2cHKy3U1ZeRoevKgRd1EyqdUUQ3c7tF1d1qtoihrFeVv6pk/25WFhhN
	 oQXmTzVF8HkCf3RpTKtDMBjeqiy+f2ut1AIROiMTr8rwonbw2JQrze7A67UlxrIb8NN7J
	 DOsSmRuI0KrJaC8k99YxQt9XNXgrJK7eEGTm3/LkHPSX0EL8UzEnUaZDRQolgOXgxAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TF5d4h/e";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5DB606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 04:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B5DB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TF5d4h/e
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f041f88577so53397585ad.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 20:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014736; x=1796619536; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kELmVG7nY7jil/OplI3Y2Q83M/cR9DkzCQZVdR80wBE=;
        b=TF5d4h/e4NZUWCjDOvhsCQUDhvmAN6lMdJmYCoHqeWtRLRboJ2weqW/ik1ZySd7VMK
         Mp95reVO19zR0BNBlkYiamA9lzQfliL8tlCSnW7t2ruWmaSBRVlD+0Wu49NAAiDNZkhm
         2dCABwVPEqmtDOUH7uPfef60lZqlY7xCXJ2xar1D9Kuu0hD/tD/pgHWO8J+M+6HSZd2+
         iuJs3Mrmo1vxYKGzNgrNdHhG1KKhsNrLKi/3AumI9CTmwceHm/dzhd6VCxa1z+F8T4wv
         R8bZaMGI8NgtUXfr6Dshs14nKpVO82Y8MnLvQlmJ3EIXKt+TzTw50bsknStN00QQt9op
         clkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014736; x=1796619536;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kELmVG7nY7jil/OplI3Y2Q83M/cR9DkzCQZVdR80wBE=;
        b=I4k+kO84xyAkRKLo9sgHuMzfJliNpfG+nSz2MkmGMtdUmHZp/axgC8yEByX3M9fqKY
         xwm+Qq0BiK1O32TH4LWIfp0AzZEggn61LPbHDYwRoIM05WUklZiJv3aFhEuP8A2OTsh1
         QFsEJcTqDCcXXFI18N4GS/UhaIRdRNu1j94NF7qHCpM/DQcMZRBFGJCrI/KB5hrxWbVP
         qne1LRKonI5qTMhXUy0uGziZAg0RTtK7ozLA3DDT0CNzRTsPoU6G6P1I7U+zMo/rMA53
         Q9KoUDV+URDD8dOEn6a3FzfD1+0R7BnXJ17L4LsdkqVBCRn+1QNb8L/VOumFrbscNCOY
         H/bg==
X-Forwarded-Encrypted: i=1; AL+hErFtsvTJEIC1dYvo8SjijA3G3G3On5mkaec3ZJxgHdlxsH4VnOYvzv/DcZapjY//VkOmTSvgnCY=@vger.kernel.org
X-Gm-Message-State: APuU4Z96Ew+xGoJBOUVHASITMUpf9PSR0YbKmBuaNt84OJMY5X3Mbl6g
	CNYqBPMsEOFEwoPES+C6xptHuVwSvEPIM8I2LA9DhK8EMF6ewJmT2/2Y
X-Gm-Gg: AZFdTZcLQqAH1AphL/Gtx8aEpYDZIMlIvT5BQ7aPKqDxKBswvJbpRcupBHjZc6u5p7e
	5rLFffJmqm4JDCaTPyVlNoyxWg51fGd8UStugdEpUBAGn2+novWv8IHjFVmj2JAArlYZ0zBGjaS
	YrQ6ndAJygApKrUjs3+7RB4y2zOr8hjSJKvUI+F3fDYLaqYiQlv1KrXCtgvJ5VghMnhHJa22oXp
	9BaCUWzLuXN9eQqRaLdSLozRgo0jaeVgVkyUpJ0MCRMNsaoz/z5Yz81KHf1P3w4E7uK1EC7nh8b
	OIULFFPTdv/eTjXPcvyT9oPUnfCLnGGhJsT59bWcWiGy+Hmsv2OC0UI0YSp6Hjjm3Py/RkwEOq4
	mOcFRSpxI1zP4ZF3a7/j7f/aVEpoWDmdARfCm0r13HURUoNVesOe2ux92/Uo9ktduo9w1alV30P
	ITcIE4TRzqbr1NvR+U5OHhO6u3YQ+4na/yHKIilv/NT/vwiooc2LmWYUKTfPnTVTaH0aG/2gZPF
	uQ8uxjFL05SGjz3lBvUm1pBQyYQnt89XAT3MXlvc+yKnW50RzzIrq0wjbE4gtjlo8oj/xfYtk22
	SrGtLoDKsxNRBOkXmKB66fv5FqjXaAhGzG64TLd7tt+4aADPn5ENaL30Bg0qTLBa5N6hW9Wy/lo
	nxcfxr4JFQkMpSPX8A8o5tvBo1ieHB81d6A==
X-Received: by 2002:a17:902:ecc1:b0:2f0:f6a2:213c with SMTP id d9443c01a7336-2f0f6a223afmr136515125ad.8.1796014735751;
        Sun, 29 Nov 2026 20:58:55 -0800 (PST)
Received: from localhost ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm162196255ad.1.2026.11.29.20.58.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 20:58:55 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 04:58:54 +0000
Message-Id: <DN8A36W906WG.1BTUYRC2FIIR@gmail.com>
Cc: "Mykyta Yatsenko" <yatsenko@meta.com>, <edumazet@kernel.org>,
 <ncardwell@google.com>, <kuniyu@google.com>, <martin.lau@linux.dev>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 00/13] bpf: Embed local storage values in
 the storage object
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, <bpf@vger.kernel.org>,
 <andrii@kernel.org>, <daniel@iogearbox.net>, <kernel-team@meta.com>,
 <eddyz87@gmail.com>
In-Reply-To: <DN84Y298SZZL.3GHOLS9WYETHQ@gmail.com>
References: <20261123-sls_f1-v2-0-76474de9b052@meta.com> <DN84Y298SZZL.3GHOLS9WYETHQ@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Nov 29, 2026 at 04:57 PM Alexei Starovoitov <alexei.starovoitov@gmail.com> wrote:
> 1. Move sk_bpf_storage to a tx-hot line. It's a one-line change that may remove the first miss.
> 2. Prefetch early. Under a static key, prefetch sk->sk_bpf_storage in the TCP transmit path, well before tc egress runs. That hides the second miss.
> 3. Prefetch the sibling. Once cache[] is loaded, the other map's pointer is already there, so the first lookup can do prefetch(cache[B]).

Numbers are back...
1 gives nothing.
2 and 3 together are on par with this series.
It's better to do 3 early too. The diff below hides both misses:

  tcp_sendmsg(), __tcp_transmit_skb()   prefetch storage->cache[]
  right before ->queue_xmit()           prefetch cache[i] of hot maps
  tc, cgroup, fentry, ...               lookup hits

A map is hot when it was looked up for the socket that has just sent a
packet. It's learned per cpu and ages out after 256 packets, so it
doesn't depend on the prog type or the hook.
No uapi, no new limits, no change to the layout.

A copy of your workload: 131k loopback connections, 9 maps per socket,
2 progs, Zen 5 KVM guest. ns per request against bpf-next, +- 60:

                        this series   selem in the tail   diff below
  --------------------  -----------   -----------------   ----------
  tcx egress                   -540                -550         -840
  tcx egress, quickack         -570                -380         -860
  cgroup egress                -300                   -         -700
  fentry/ip_output             -340                   -         -530
  cold, no progs               +100                   -          +60
  hot, 8 connections            -20                   -          +15

The two lookups in tcx go from 190 and 85 ns to 10 and 1 ns.
Prefetch of all entries of cache[] is simpler, but it's ~200 ns worse
with 9 maps.

The static key is on while an sk storage map exists. Then the hooks cost
~10 ns per packet.
Only TCP transmit and sk storage are covered. IPv6 is not measured.

Could you pls run it on your setup?

diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_storage.h
index 2926f1f00d65..b7e78c4739cc 100644
--- a/include/net/bpf_sk_storage.h
+++ b/include/net/bpf_sk_storage.h
@@ -13,6 +13,8 @@
 #include <uapi/linux/sock_diag.h>
 #include <uapi/linux/btf.h>
 #include <linux/bpf_local_storage.h>
+#include <linux/jump_label_ratelimit.h>
+#include <linux/prefetch.h>
 
 struct sock;
 
@@ -29,6 +31,27 @@ struct sk_buff;
 struct nlattr;
 
 #ifdef CONFIG_BPF_SYSCALL
+extern struct static_key_false_deferred bpf_sk_storage_needed;
+void __bpf_sk_storage_prefetch_values(const struct sock *sk);
+
+static inline void bpf_sk_storage_prefetch_cache(const struct sock *sk)
+{
+	if (static_branch_unlikely(&bpf_sk_storage_needed.key)) {
+		void *storage = rcu_access_pointer(sk->sk_bpf_storage);
+
+		if (storage) {
+			prefetch(storage);
+			prefetch(storage + SMP_CACHE_BYTES);
+		}
+	}
+}
+
+static inline void bpf_sk_storage_prefetch_values(const struct sock *sk)
+{
+	if (static_branch_unlikely(&bpf_sk_storage_needed.key))
+		__bpf_sk_storage_prefetch_values(sk);
+}
+
 int bpf_sk_storage_clone(const struct sock *sk, struct sock *newsk);
 struct bpf_sk_storage_diag *
 bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs);
@@ -38,6 +61,8 @@ int bpf_sk_storage_diag_put(struct bpf_sk_storage_diag *diag,
 			    int stg_array_type,
 			    unsigned int *res_diag_size);
 #else
+static inline void bpf_sk_storage_prefetch_cache(const struct sock *sk) {}
+static inline void bpf_sk_storage_prefetch_values(const struct sock *sk) {}
 static inline int bpf_sk_storage_clone(const struct sock *sk,
 				       struct sock *newsk)
 {
diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
index 67288177492a..b1fedc161bde 100644
--- a/net/core/bpf_sk_storage.c
+++ b/net/core/bpf_sk_storage.c
@@ -17,6 +17,46 @@
 
 DEFINE_BPF_STORAGE_CACHE(sk_cache);
 
+DEFINE_STATIC_KEY_DEFERRED_FALSE(bpf_sk_storage_needed, HZ);
+
+/* A hint. A race costs a cache miss. */
+struct sk_storage_xmit {
+	const struct sock *sk;	/* The last socket that has sent a packet */
+	u16 seen;		/* Entries of cache[] looked up for such sockets */
+	u16 mask;		/* "seen" of the previous round */
+	u8 round;
+};
+
+static DEFINE_PER_CPU(struct sk_storage_xmit, sk_storage_xmit);
+
+void __bpf_sk_storage_prefetch_values(const struct sock *sk)
+{
+	struct sk_storage_xmit *xmit = raw_cpu_ptr(&sk_storage_xmit);
+	struct bpf_local_storage *storage;
+	unsigned long mask;
+	void *sdata;
+	int i;
+
+	xmit->sk = sk;
+	if (!++xmit->round) {
+		xmit->mask = xmit->seen;
+		xmit->seen = 0;
+	}
+	mask = xmit->mask;
+	if (!mask)
+		return;
+
+	guard(rcu)();
+	storage = rcu_dereference(sk->sk_bpf_storage);
+	if (!storage)
+		return;
+	for_each_set_bit(i, &mask, BPF_LOCAL_STORAGE_CACHE_SIZE) {
+		sdata = rcu_access_pointer(storage->cache[i]);
+		if (sdata)
+			prefetch(sdata);
+	}
+}
+
 static struct bpf_local_storage_data *
 bpf_sk_storage_lookup(struct sock *sk, struct bpf_map *map, bool cacheit_lockit)
 {
@@ -29,6 +69,8 @@ bpf_sk_storage_lookup(struct sock *sk, struct bpf_map *map, bool cacheit_lockit)
 		return NULL;
 
 	smap = (struct bpf_local_storage_map *)map;
+	if (raw_cpu_read(sk_storage_xmit.sk) == sk)
+		raw_cpu_or(sk_storage_xmit.seen, BIT(smap->cache_idx));
 	return bpf_local_storage_lookup(sk_storage, smap, cacheit_lockit);
 }
 
@@ -64,11 +106,16 @@ void bpf_sk_storage_free(struct sock *sk)
 static void bpf_sk_storage_map_free(struct bpf_map *map)
 {
 	bpf_local_storage_map_free(map, &sk_cache);
+	static_branch_slow_dec_deferred(&bpf_sk_storage_needed);
 }
 
 static struct bpf_map *bpf_sk_storage_map_alloc(union bpf_attr *attr)
 {
-	return bpf_local_storage_map_alloc(attr, &sk_cache);
+	struct bpf_map *map = bpf_local_storage_map_alloc(attr, &sk_cache);
+
+	if (!IS_ERR(map))
+		static_branch_deferred_inc(&bpf_sk_storage_needed);
+	return map;
 }
 
 static int notsupp_get_next_key(struct bpf_map *map, void *key,
diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 80de376a9d2e..f8c03b6d4fb0 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -273,6 +273,7 @@
 #include <net/inet_common.h>
 #include <net/inet_ecn.h>
 #include <net/tcp.h>
+#include <net/bpf_sk_storage.h>
 #include <net/tcp_ecn.h>
 #include <net/mptcp.h>
 #include <net/proto_memory.h>
@@ -1463,6 +1464,7 @@ int tcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 {
 	int ret;
 
+	bpf_sk_storage_prefetch_cache(sk);
 	lock_sock(sk);
 	ret = tcp_sendmsg_locked(sk, msg, size);
 	release_sock(sk);
diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index cf3ddc055d48..53dcbe563568 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -38,6 +38,7 @@
 #define pr_fmt(fmt) "TCP: " fmt
 
 #include <net/tcp.h>
+#include <net/bpf_sk_storage.h>
 #include <net/tcp_ecn.h>
 #include <net/mptcp.h>
 #include <net/smc.h>
@@ -1605,6 +1606,7 @@ static int __tcp_transmit_skb(struct sock *sk, struct sk_buff *skb,
 	int err;
 
 	BUG_ON(!skb || !tcp_skb_pcount(skb));
+	bpf_sk_storage_prefetch_cache(sk);
 	tp = tcp_sk(sk);
 	prior_wstamp = tp->tcp_wstamp_ns;
 	tp->tcp_wstamp_ns = max(tp->tcp_wstamp_ns, tp->tcp_clock_cache);
@@ -1769,6 +1771,7 @@ static int __tcp_transmit_skb(struct sock *sk, struct sk_buff *skb,
 
 	tcp_add_tx_delay(skb, tp);
 
+	bpf_sk_storage_prefetch_values(sk);
 	err = INDIRECT_CALL_INET(icsk->icsk_af_ops->queue_xmit,
 				 inet6_csk_xmit, ip_queue_xmit,
 				 sk, skb, &inet->cork.fl);
