Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583257;
	b=agcqWZR7wdILQlTXKXIcz/xDUC3P3B5qLMXwLCoPAAwo3seYULWv4BY69YNFPGi5TdwJ
	 PiQqCD9vSRzP1snU+fhOeocH84hm+QG5XHO8sclH9mbjmwDOFHFXZbZAk10BOb2LMNqaG
	 V/5FIyK/g35J76ekOm0PE4w3KXu3/MUqWdIqzRYzB0vk11eGZRn1fwevu3SC+s++OjNhy
	 yiivlhFDnB5TpvVxUDJM4pSZgyeqlGLgLjy8vHz+SbVVq3IrsPOv7avA/T6ArQY/kPEmS
	 HeFcGf19gRM28EX8fl9pvfeFGM4bYspWqNhpACom1DvUgE0P8/DPbEMAGQk0I/8KRnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OQnYmBbDmv7Kv6dz/geOjNt4x1aA4yBYxy9ipHyks/E=;
	b=qtltScntyeL/9xi6kE2RGYgfwE2wC2xSrHl+LnAzKpk1GqFLs932CwGfBCvtp7hnjijC
	 iTUVDJDk1oG5LItSuXNBBeCtVxzRzu3/j3svmPp3+OhekrzuBO7TbwX9aj3YA+LzTkexh
	 BoOVl4zZ1E/zkMjcEjoBcz36YG4hvhFoK2utsYAhvsaAtxsT4Vb1ZFdepurJN+NMyKT+W
	 6l2uRncEO03teqHVUIR/Mzr8bprZYdJET30+VcczdHlV0Mfc7HY1LAT2RpLRLKTsWWAen
	 1u45d4/BkgwdGvVThKSpQ3tjpgu4BMUe9eiD4KImeAOjSS+bqaFxQNzgr67ITYv0hyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Slkkw8KC;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D65606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 22:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D65606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Slkkw8KC
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92110499585so73636446d6.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 14:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583255; x=1799188055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OQnYmBbDmv7Kv6dz/geOjNt4x1aA4yBYxy9ipHyks/E=;
        b=Slkkw8KChbC0yN3waQgGtN6nZfFbSnAwXROzrXpQuLOULVgEgnb9sYqB7Fzyc7y4E+
         RjY/8e0w4Rg6FwwfppQnZWMOSs+LeabTN8OACp5xMkZzt9sj81oZjndlgL189Qrk08uM
         LZyMxBoXtpnLY3AiRTo7eVv/kwJWtccmjIebEjpe0ThMSk16nFKy3qWtazA4pvWKgnF5
         kPJWLg2xpDjx861WKkPqR7uRLXvhXPg/HbQqirAzkbDQk6cK21n3vjxVtzFxN1neN63O
         B43dtUcI0RC71ltIzxXSP9pcIOR3XqIpRJ9ITaF3+wuIKiaX88NLv4riL5QWvUSpO9ld
         +Myw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583255; x=1799188055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OQnYmBbDmv7Kv6dz/geOjNt4x1aA4yBYxy9ipHyks/E=;
        b=oVzZPOnMCuMayZqNBm05Dg1wjHwFlzYxiTIYhmDuu2eMzzsog5FzxBz0FpVlyJvGIJ
         TPGT138N+z3NWfrHPCLYSafL8aeB1DJQeGqf5qviKrEPF0D+9gCQnacCAlcQ49dFwR5I
         47rhM6N1ZjFVRVX4GHUv1oSiQcl3BF2x+PMMzbeK+GlIj1trqvRYczRoia2JZBsBrBJT
         1JeYSYlX2q9EwYZEpg1W+W/L/1O9rObJXM9yEbmuEMGMGfNeMTn1ENdxrGEt8hOFnpXy
         NO+H+fPRLzzgjfUJnFOlv0/j9aQQauATTfLBdNToxgZEP5mBOjMIzzuTN2WY1cDi0qhO
         jUVQ==
X-Gm-Message-State: AB4q+uFW9cZHCTjseXuRAPJ1QTPv55oR2iL/igM3Bg38tn3ZUTxu+yVr
	DcJaJ+U0JY6t93z6D3UhsACsBiy4clgsX3nvhdtcg6/uyiZvgTHnxrFv92Aa
X-Gm-Gg: AZFdTZfqvX5UmzRmWwER0keNJXVxYvEv3kJaH6Ase7HBjCPM5TqemWKn+nv95a6yYBX
	/O8vvIZ0mjihkFkSDLG6F7qdblzNboUzfZbyQez0DBeO+RQ+mpuJls2zFFOVLKvKuR9DqvOYQR+
	sQiNNK3HfY6TX+Xp33GDBPa4DVeY3Bo8+PLBUrT0+aGPUKEY3GFWsoovIorYgzgHsoSx+OnjyBS
	3ReQRrHQIqyQzB2IPMkhTo9i4hT6RcRuB2HG9OCSGOECURnLemmlfZe3bCZCeDgRS/U34sTFW7u
	VcqPUp2d7dYs79SGsDyrLk4BaVcGPUduiAcmvgLTMR1K6UU5pdssKfGNNibLAR7f7k6gDZBPfrA
	ZGkMkFZOWaHKOaI+7hPklorP2x0ysZmNjvONw687WDpt/kH5qVNXoSqKAtbpSsNt2i22N6eY7r3
	OKSBb4HrRbA65Ans3VeFo36zrqf+3INnvAyVCvilEVWjb9IHdZUJCPpmpfCgMANQp9KeUZzcLB9
	51wz3RGZTn8v9rjYqQtHyjQBuadjSgFOAWKImteLx2rz4PKyEi4o4Qa6CXsCazTKcLMGAwkXJwp
	NUac7mCBdSIv25Iofn2m/mJoZZmJsU/aEl2PIARN5N9dyCx77z50L8vCLCNWNNLTSeIXHBAaB+n
	+jruP6hBD+dnKtk4m6NDOtwVf6QQJe7Xipb/NBEAujKB1qIU5YW0kxqg6pzOwnq5ryPb50aEZdB
	MA+dD8hw==
X-Received: by 2002:a05:6214:860e:b0:924:9eb2:e72a with SMTP id 6a1803df08f44-9249fb033f2mr458414656d6.0.1798583255525;
        Tue, 29 Dec 2026 14:27:35 -0800 (PST)
Received: from localhost.localdomain ([104.39.216.13])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265e81103asm140017876d6.22.2026.12.29.14.27.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 14:27:35 -0800 (PST)
From: Myeonghun Pak <mhun512@gmail.com>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	weiwan@google.com,
	ralf@mandelbit.com,
	Myeonghun Pak <mhun512@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] ipv4: release fib_info cached routes after a grace period
Date: Tue, 29 Dec 2026 17:27:31 -0500
Message-ID: <20261229222731.36451-1-mhun512@gmail.com>
X-Mailer: git-send-email 2.47.1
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

rt_fibinfo_free() and rt_fibinfo_free_cpus() release the routes cached
in nhc_rth_input, nhc_pcpu_rth_output and fnhe_rth_input/output with
dst_release_immediate(), which frees the rtable synchronously when the
fib_info held its last reference.

However, these routes are not private to the fib_info: sockets also
cache them in sk->sk_rx_dst and sk->sk_dst_cache, where lockless readers
such as tcp_v4_early_demux(), udp_v4_early_demux() and sk_dst_get() use
them under rcu_read_lock() before, or without, taking a reference.

The grace period that precedes free_fib_info_rcu() does not cover a
reader that entered its critical section later and found the route
through a socket. If the socket then drops its reference, this is not
the last one and starts no grace period, and the fib_info frees the
route under the reader:

  CPU 0 (RCU callback)      CPU 1 (RX softirq)      CPU 2 (socket RX)
  --------------------      ------------------      -----------------
  free_fib_info_rcu()
                            rcu_read_lock()
                            tcp_v4_early_demux()
                              dst = rcu_dereference(
                                      sk->sk_rx_dst)
                                                    tcp_v4_do_rcv()
                                                      RCU_INIT_POINTER(
                                                        sk->sk_rx_dst,
                                                        NULL)
                                                      dst_release(dst)
                                                        // 2->1, no GP
    rt_fibinfo_free()
      dst_release_immediate()
        // 1->0, immediate
        // dst_destroy() ->
        // kmem_cache_free()
                              dst->ops->family // UAF
                              dst_check(dst, 0) // UAF

This mirrors the shared-route lifetime issue recently fixed for xfrm
bundles in commit f74c11a5edc9 ("net: dst: release a bundle's route
child after a grace period"), whereas IPv6 fib6_nh_release_dsts()
already uses dst_release().

Use dst_release() in both functions instead, so that the routes are
freed only after a grace period of their own.

Found by fuzzing and confirmed by code inspection. The KASAN report
below is from a separate reproducer, in which two CPUs send on one
connected UDP socket while the route is replaced:

  BUG: KASAN: slab-use-after-free in sk_dst_check+0x5f/0x230
  Write of size 4 at addr ffff8880111d4c40 by task python3/203
  Call Trace:
   sk_dst_check+0x5f/0x230
   udp_sendmsg+0xb44/0x1d90
   __sys_sendto+0x363/0x410
  Freed by task 0:
   kmem_cache_free+0x21c/0x420
   dst_destroy+0x204/0x330
   rt_fibinfo_free_cpus.part.0+0xbc/0x150
   fib_nh_common_release+0x96/0x250
   free_fib_info_rcu+0x147/0x300
   rcu_core+0x55f/0x1830

The same happens on receive in udp_v4_early_demux(). The TCP
interleaving above is from code inspection and was not reproduced.

The reproducer uses a loadable module to widen the race: a kprobe delays
the reader for 40 ms right after it loaded the cached route, and a
kthread on another CPU holds RCU read sections of 12 ms, which makes
grace periods longer.

Without the patch, sk_dst_check() reports the use-after-free in 21 of
250 rounds, and udp_v4_early_demux() crashes the kernel on the first
report. With the patch, 250 rounds of each run without a report.
fib_tests.sh and the pmtu_ipv4_exception test of pmtu.sh give the same
results with and without the patch. One VRF check in fib_tests.sh fails
on both kernels, and some of its cases could not run in the test setup,
which has no VRF support, socat or mausezahn.

The reproducer and this changelog were written with AI assistance.

Fixes: b838d5e1c5b6 ("ipv4: mark DST_NOGC and remove the operation of dst_free()")
Cc: stable@vger.kernel.org
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
---
 net/ipv4/fib_semantics.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/net/ipv4/fib_semantics.c b/net/ipv4/fib_semantics.c
index db030bc26..aa3bf7e0c 100644
--- a/net/ipv4/fib_semantics.c
+++ b/net/ipv4/fib_semantics.c
@@ -143,13 +143,12 @@ static void rt_fibinfo_free(struct rtable __rcu **rtp)
 	if (!rt)
 		return;
 
-	/* Not even needed : RCU_INIT_POINTER(*rtp, NULL);
-	 * because we waited an RCU grace period before calling
-	 * free_fib_info_rcu()
+	/* Another owner such as sk->sk_rx_dst or sk->sk_dst_cache may have
+	 * dropped its reference without scheduling an RCU grace period while
+	 * we still held ours, so release @rt->dst after a grace period.
 	 */
-
 	dst_dev_put(&rt->dst);
-	dst_release_immediate(&rt->dst);
+	dst_release(&rt->dst);
 }
 
 static void free_nh_exceptions(struct fib_nh_common *nhc)
@@ -193,7 +192,7 @@ static void rt_fibinfo_free_cpus(struct rtable __rcu * __percpu *rtp)
 		rt = rcu_dereference_protected(*per_cpu_ptr(rtp, cpu), 1);
 		if (rt) {
 			dst_dev_put(&rt->dst);
-			dst_release_immediate(&rt->dst);
+			dst_release(&rt->dst);
 		}
 	}
 	free_percpu(rtp);

base-commit: bb992088f7848d6e5602fb810829e50aae95ceb6
-- 
2.47.1
