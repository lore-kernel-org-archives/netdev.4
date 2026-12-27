Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361770;
	b=BDtgziG8pd50gipRktySS8RGMv6fO+8Iq5CyKnBExxBRsKmcstiGAOyNpe47SCJoT9h2
	 x7LBR72nygnK5/JgJGf4BgMc2ULgbG6hnSrxY79S1apDypZRjpMOYYWWNtWuEYsLJZXc1
	 fqYHPfH32sFvaZyiYlFdipDMcLhhLR3hXGiHLHaCufD+DcQBTzNX0ddQ0TUt7O0aLUlTl
	 VFakw/d2yrxr/Eb41x7BAEvRLcA0BhsGFN+ALY5Td2k84oEfU04CII8Sz0CkXzMCCNFTC
	 9u1kctBQ3Yfg+3IU+Up4byK36FeqGn7pbebiRiwWuW3EbsrQ1sW3lgDUlFBHNJuq+nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XjthOdC9hU61eQRmFJXMuj9fREC/SW01RhBhPgy5sp0=;
	b=0aSvPJBeb1z3bvNu8ff+E4wHJXuEAgmF5pXztIXVBKKew4QM24hzZh3BE1Nwzlp9izdW
	 SrDOvM6/j0QE4FX1fC91rJrJ3Bc9/U8KAj/wEZxSsFtGes0ouxOldcXoXPMsePxLhxgHa
	 XfUByK2E+sMvrxnHf+A3ARu4Cymjje9NqFM52l5GTRBLQyC71Ig+8L2ooJRGBe7EBph5e
	 QxoLzxVpyXHMNigdzBxqrmtrXCl/uvi3OtfeAzDr/OfI9mfkJJ0gzPTfIGIzLZ6adcgkS
	 FL8kQ6KFQosQSEAhSiPBNb7o2wUPMQAtS6f1HagbG6LivfvAJNSljk8YLEazkdQniMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwIedcgm;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5009A606A339
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 08:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5009A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwIedcgm
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38adbe81e8dso5505327eec.1
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 00:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798361769; x=1798966569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XjthOdC9hU61eQRmFJXMuj9fREC/SW01RhBhPgy5sp0=;
        b=mwIedcgmaBOSXTtNkd0Ktz+5OjXKyUZgIjgooesET84hXJyg3uCooNZk+m44Eg08ne
         oVmaTT7K5qiGPaYdTwXuLfV6oX/5ywzbf9UU7W/MjBySlp2vX1VsUyiH5767L3odOA8K
         WvA443rlmrNyo+1JD5QMALXKP+HvNzLVsb6FrrVy2qTCJR/BDLx9bpPPP9n0JtaIL1u0
         F2y3HV96j0d7tjGi8lXE1QDPicSCaJWD8RMpDDoIVc3SbfR02MnbZAkEV+3GZStphwO0
         KT3TboLVLfwkXkiBVW6gHs/EEYbOMGLWMd3HbbfvVw3WqMyvjFbiigiwm3MMWhre/AD8
         6NHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361769; x=1798966569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjthOdC9hU61eQRmFJXMuj9fREC/SW01RhBhPgy5sp0=;
        b=bfz9RsfN51ixyTuDx5d0Kv/wCCyVHoIqymsv/c1HcSmuV5D+ov3hjQUyY+n13aZFNo
         KShfDNxeX00ZGAynjzTEFyZX8YD1pMgLszIGrK+eGgrybbIM4m3NCxa+/ixMJXQhe+5B
         3oZMKncGECd1AFHQ4kcMwLRQP0qPGdbPlapYPDymQEHTvvbA15hDynJphtXcl3Xsix5w
         MvJArdewdn7QnUmk+DUvBWxTNUgphkHOuVMiGc09dXA67/9ckJAkWleHZEXKiBnxvUL6
         ++v781LSt8e+U51H/WIKIlNygk6/DAs8gPRKjpWqxPjsqlqHLath4Tvx823vUhMP4a0b
         qpGg==
X-Gm-Message-State: AB4q+uESDRArGOH0/acFyB2lPoSD1UuHGzY/Wj8tFTECn8NMS6oAFa58
	93g79fo1MqeJxM1JJ0C73dDvSqeA7JfbIrbGNh7BI+t/xEup0XPTgHnc
X-Gm-Gg: AZFdTZdgfJbqP00Y4BKRWssmrxYjiOpEDoklM9uIZ2jqe3L+s1n1+tWmk1tVg60r3x9
	QdSvLII4c67y+9azf0J13RgGbTp+iiQdPssb7QQZLezQXQ9kdgWaU35xOl2UpXMU/y1iTc+z6gD
	DRr/ZHtiGJzAMkqCB9xiu8sYk1ixILbS5Dmbn/ZgFTcDSmvWxVx57jHQh8oxYQK/A5zU3F/5Bb7
	odFMSMoBTs+eTMo8u0s/1dvc7TvJzgiNNROIxmevzkDglw7xiG4NU6sbdYqYPtKo6AjbqFGLiNL
	cyG+HL5J8HqH70uqYrCvmU7LRuaRdplqBDJj29Ld7QbFQKEte4NZuYPydAH7KncujipRf6C6uH/
	IFl5Xd5AuNxcRcXYGL0kR6U841ZVgtMoqBYfIdWeaaZ+KAsX7Ah/pqBGLGRd4BGzxKfMiY+ov+a
	352dPOCCUFCRGGbzsbjBIx9zaX5RU2QHPBpc54sxSaro6jSkCvqGWjBr4aRAp9kB5tFr/oT9Prq
	thtvxx1pJztl+lobdo8+TW/S027JOyZOPa9EsgmN3qXp28oAijdJRUvwHbKcHq8McxF52KZD/Sw
	vHHP5rZ5Uk/DEvam1lgA9Q45Nsf2HKx55CDqkd+9ci0oaEtFVLRbee+I6pPWpdDG2VmwQlH6VUq
	p1pVTZRQV0gyg9To3r/oG6mA=
X-Received: by 2002:a05:7301:578e:b0:38d:1ae4:389c with SMTP id 5a478bee46e88-38d1ae43db2mr15002572eec.29.1798361769208;
        Sun, 27 Dec 2026 00:56:09 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm26123984eec.14.2026.12.27.00.56.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:56:08 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	co+da31f7d6e2a04cbb@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] soreuseport: avoid reallocating skb->head in run_bpf_filter()
Date: Sun, 27 Dec 2026 00:55:47 -0800
Message-ID: <20261227085546.4102441-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

run_bpf_filter() only clones skb when skb_shared(skb) is true before
calling pskb_pull(skb, hdr_len). On an unshared, uncloned skb,
pskb_pull() can still call pskb_expand_head() and free skb->head when
hdr_len > skb_headlen(skb) with insufficient tailroom (or via
skb_might_realloc()), invalidating header pointers held across
reuseport_select_sock(). For example, ipt_do_table() caches ip_hdr(skb)
across matches; if xt_socket hits a SO_REUSEPORT cBPF listener on a
non-linear skb and rejects a wildcard match, the next rule reads the
freed skb->head:

  BUG: KASAN: slab-use-after-free in ipt_do_table (net/ipv4/netfilter/ip_tables.c:51 net/ipv4/netfilter/ip_tables.c:283)
  Read of size 4 at addr ffff8881047d3664 by task poc_xt_socket/131
  Call Trace:
   <IRQ>
   dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
   print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
   kasan_report (mm/kasan/report.c:595)
   ipt_do_table (net/ipv4/netfilter/ip_tables.c:51 net/ipv4/netfilter/ip_tables.c:283)
   nf_hook_slow (include/linux/netfilter.h:165 net/netfilter/core.c:633)
   ip_local_deliver (include/linux/netfilter.h:280 include/linux/netfilter.h:323 net/ipv4/ip_input.c:268)
   ip_sublist_rcv (net/ipv4/ip_input.c:634 net/ipv4/ip_input.c:686 net/ipv4/ip_input.c:694)
   ip_list_rcv (net/ipv4/ip_input.c:728)
   __netif_receive_skb_list_core (net/core/dev.c:6547 net/core/dev.c:6594)
   netif_receive_skb_list_internal (net/core/dev.c:6646 net/core/dev.c:6737)
   napi_complete_done (net/core/dev.c:7118)
   gro_cell_poll (net/core/gro_cells.c:80)
   __napi_poll (net/core/dev.c:8069)
   net_rx_action (net/core/dev.c:8132 net/core/dev.c:8289)
   handle_softirqs (kernel/softirq.c:669)
   do_softirq.part.0 (kernel/softirq.c:569)
   </IRQ>
   <TASK>
   __local_bh_enable_ip (kernel/softirq.c:473)
   tun_get_user (drivers/net/tun.c:1634 drivers/net/tun.c:2116)
   tun_chr_write_iter (drivers/net/tun.c:2163)
   vfs_write (fs/read_write.c:580 fs/read_write.c:672)
   ksys_write (fs/read_write.c:724)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
   </TASK>

  Freed by task 131:
   kfree (mm/slub.c:7014)
   pskb_expand_head (net/core/skbuff.c:2491)
   __pskb_pull_tail (net/core/skbuff.c:3053)
   reuseport_select_sock (include/linux/skbuff.h:2889 net/core/sock_reuseport.c:526 net/core/sock_reuseport.c:611)
   inet_lhash2_lookup (net/ipv4/inet_hashtables.c:400 net/ipv4/inet_hashtables.c:428)
   __inet_lookup_listener (net/ipv4/inet_hashtables.c:497)
   nf_sk_lookup_slow_v4 (include/net/inet_hashtables.h:426 include/net/inet_hashtables.h:439 net/ipv4/netfilter/nf_socket_ipv4.c:74 net/ipv4/netfilter/nf_socket_ipv4.c:148)
   socket_match.isra.0 (net/netfilter/xt_socket.c:59)
   ipt_do_table (net/ipv4/netfilter/ip_tables.c:293)

Bound hdr_len to [0, skb->len], clone skb before pskb_pull() whenever
skb_shared(skb) or hdr_len > skb_headlen(skb), and use __skb_pull() /
__skb_push() on the unshared linear fast path so the caller's skb->head
is never reallocated. Prepared with AI coding assistant support and
verified in QEMU with KASAN and reuseport_bpf.

Fixes: 538950a1b752 ("soreuseport: setsockopt SO_ATTACH_REUSEPORT_[CE]BPF")
Cc: stable@vger.kernel.org
Reported-by: <co+da31f7d6e2a04cbb@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
 net/core/sock_reuseport.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/net/core/sock_reuseport.c b/net/core/sock_reuseport.c
index 7fe23859d871..9f37c6e170ea 100644
--- a/net/core/sock_reuseport.c
+++ b/net/core/sock_reuseport.c
@@ -513,24 +513,33 @@ static struct sock *run_bpf_filter(struct sock_reuseport *reuse, u16 socks,
 				   int hdr_len)
 {
 	struct sk_buff *nskb = NULL;
+	unsigned int len = hdr_len;
 	u32 index;
 
-	if (skb_shared(skb)) {
+	if (unlikely(hdr_len < 0 || len > skb->len))
+		return NULL;
+
+	if (skb_shared(skb) || len > skb_headlen(skb)) {
 		nskb = skb_clone(skb, GFP_ATOMIC);
 		if (!nskb)
 			return NULL;
+
+		if (!pskb_pull(nskb, len)) {
+			kfree_skb(nskb);
+			return NULL;
+		}
 		skb = nskb;
+	} else {
+		/* temporarily advance data past protocol header */
+		__skb_pull(skb, len);
 	}
 
-	/* temporarily advance data past protocol header */
-	if (!pskb_pull(skb, hdr_len)) {
-		kfree_skb(nskb);
-		return NULL;
-	}
 	index = bpf_prog_run_save_cb(prog, skb);
-	__skb_push(skb, hdr_len);
 
-	consume_skb(nskb);
+	if (nskb)
+		consume_skb(nskb);
+	else
+		__skb_push(skb, len);
 
 	if (index >= socks)
 		return NULL;

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.56.1

