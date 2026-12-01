Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107751;
	b=Na8/ksnaMwZDA/56NAWZbhMMVFzcai473SX10NpWcak+4eQ/SgDm+PjQiJyedH4XEJNG
	 xns2bqhQb+WsaGkKZtXNKVLPocOAzZCf/U1zF897k9/zaTNohAK7WeaWZCyOCyXHLUtNK
	 ru5bJZz0Z/aCce/EI+h4F/h7bDqPeJrLPjXE8qquZjhKMhrHrktP1aZhXeblA5sPSBkZa
	 jOp0e8RY1F605bf9M3U2Fv+hUs8fK3FRrjSQieSEeo5aqGum8nwm5ts818c8lbtPcKV0r
	 eA5fLLHd4DVOiqOR4lTujd+hQvYe0SpVcjvq1ezQ2DQMRU0DWkKurSYBs/V8YTOOAbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9Yd88PiiEglTPtwvggwkVimh1lcCLAaGtqGTXnoHyiw=;
	b=L+edGySu6tOVJYyqyUDQno/KoEUelLo/HPTuIcS+hRIHqmaW5DLbjd3jDJJTy1SMUDZi
	 O0v9/muWMtLm0qDEAnm90OGPmaU/iwjbO9KQBR49mLEjJf7FtnBpmW7AqLhEu79oG8/98
	 OGEJ9vKJNfQYmPDVPxgel0ba3Hlht28D86pYLT94Wv2R6PQG2TplcC4jOC2ZxNWmK9uYA
	 3MF6K5SjZTGdAFB8cGuPDVXLSaQzNnoKn1p7Df2Rt+uI0eqzADqoTmDiB/H4SOfs4uwDY
	 0va2NEmQBgxq+YF1YcTVODkzbkmognO+I4T8h65zYFfm/yS4bQ5SN5CLxVCt3Olqzqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Endmfnaq;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF990606A68B
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 06:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF990606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Endmfnaq
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb869327e7so8902034a12.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 22:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796107750; x=1796712550; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Yd88PiiEglTPtwvggwkVimh1lcCLAaGtqGTXnoHyiw=;
        b=Endmfnaqwv6nOvouO1yZhAE84UFWO4UBMW+wwiWDh2zJGWLzd1JRYOLRFam+grPzYV
         6A/jQ9UJPnp0KUDH2vzpWWy4N48oLNm6i4jxO+0QPaMOlDKE6wwaZi7E+0vMaIme7DtK
         n9dt2thF6A7gJKxfrsqjUKV5IXlmWXt4wRDOidytb9y6tCxsl5BvLGo9uJRf+jbKfAxC
         XfV0IKP9k+aUgVdkuGL+5ZjCx97Jzs2o0xWlwT+eBYrdOmX08XCksslZviLbwX4rs06q
         lNceMaU38LDfds9lq0twXt4U0sgTyhK2gAtgneJQF4tOB0ucCN8So8CPLEULVMI5YRRT
         GLLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107750; x=1796712550;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Yd88PiiEglTPtwvggwkVimh1lcCLAaGtqGTXnoHyiw=;
        b=Jm/qjpHAuLQhDSsyjXAYpTp8nIgjzG70RsCIZDIMpKSe76I6n2sAxX9DrQW3cdYv//
         TetoMhZcACTFywB326p6LoaIHADGKVV4kvyQAqS7Vrg71HPM6QmIOOqq3r53BejGNJix
         4PGMuqNREk7R9kQiEgvKmhRxxdxaPA3D8QHiHz39Cqk7zyCK6jocBJACa79FUFGRI+Hb
         AXfFcfvk6WtYUhZP4+DIAw7xeTGi1nZf+G1pTcGIMi+Nc43G+m75GkGDTeso4SFPkvzz
         H/OGA5gB3Nu9054HnDh2+VaXwMgGiBbkGtc/Y/jeY14hRHPbt3W+Ji/6umQ9sGu/R20c
         4xHw==
X-Forwarded-Encrypted: i=1; AL+hErEc/kWV3xkh3g14r6imgP02zQR5al1k8FqYp21CbqhzegK/aLnvM2bYCLCLBq7lQzWplTz8hnM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gIFr29ppfcmwJLvoU6e7X9HrDHJWQP2yyQyPMRhx3FIZ4E75c
	gGxk0Cr0KAiFBTrMDHMu3LwEdY2JVc098Kvoz7XPUgSUQmtS47hD9hIJN7f6pe2edaLeYv5+wLw
	M1qoY4g==
X-Received: from pglk14-n1.prod.google.com ([2002:a05:6a02:6b8e:10b0:cdd:ce89:40e5])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:5f96:b0:410:142:dde3
 with SMTP id adf61e73a8af0-4100142e405mr5283238637.65.1796107749813; Mon, 30
 Nov 2026 22:49:09 -0800 (PST)
Date: Tue,  1 Dec 2026 15:48:54 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201064908.1904467-1-kuniyu@google.com>
Subject: [PATCH v1 net] tcp: Fix MTU probe with zerocopy or devmem skb.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Mina Almasry <almasrymina@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When tcp_mtu_probe() creates a new MTU probe, it allocates a
new skb with tcp_stream_alloc_skb() and clones payload to it
with tcp_clone_payload().

However, it does not clone uarg nor propagate skb->unreadable.

As a result, SO_EE_ORIGIN_ZEROCOPY notification could be sent
too early while the new skb references the data, or devmem
skb could be read wrongly (e.g. tcpdump), triggering the splat
below. [0]

Let's propagate uarg and skb->unreadable to MTU probe skb.

[0]:
Oops: general protection fault, maybe for address 0xff414336b9cc4098: 0000 [#1] SMP NOPTI
CPU: 214 UID: 0 PID: 16013 Comm: repro_devmem_ud Tainted: G      7.4.0-smp
RIP: 0010:memcpy (arch/x86/lib/memcpy_64.S:37)
Code: cc cc cc cc cc cc cc cc cc cc cc cc cc cc 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 f3 0f 1e fa 66 90 48 89 f8 48 89 d1 <f3> a4 c3 cc cc cc cc 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90
RSP: 0018:ff65efe9e57b74f8 EFLAGS: 00010206
RAX: ff414336b9cc4098 RBX: 0000000000000520 RCX: 00000000000004ca
RDX: 00000000000004ca RSI: 17fbf35600000000 RDI: ff414336b9cc4098
RBP: 000000000000003c R08: 00000000000004ca R09: ff414336b9cc4098
R10: 0000000000000562 R11: ffffffffac579060 R12: 00000000000004ca
R13: ff414336b9cc4098 R14: 0000000000000000 R15: 00000000000004ca
FS:  000000001aca7400(0000) GS:ff414375c8af2000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000000001acab000 CR3: 0000004106058001 CR4: 0000000000f71ef0
PKRU: 55555554
Call Trace:
 <TASK>
 skb_copy_bits (net/core/skbuff.c:3084)
 tpacket_rcv (net/packet/af_packet.c:2442)
 dev_queue_xmit_nit (net/core/dev.c:2680)
 dev_hard_start_xmit (net/core/dev.c:4066)
 sch_direct_xmit (net/sched/sch_generic.c:411)
 __dev_queue_xmit (net/core/dev.c:4421)
 ip6_finish_output2 (include/linux/netdevice.h:3485 include/net/neighbour.h:538 include/net/neighbour.h:552 net/ipv6/ip6_output.c:138)
 ip6_finish_output (net/ipv6/ip6_output.c:?)
 ip6_output (include/linux/netfilter.h:314)
 ip6_xmit (include/net/dst.h:472)
 inet6_csk_xmit (net/ipv6/inet6_connection_sock.c:121)
 __tcp_transmit_skb (net/ipv4/tcp_output.c:1773)
 tcp_write_xmit (net/ipv4/tcp_output.c:1790 net/ipv4/tcp_output.c:2863 net/ipv4/tcp_output.c:3048)
 __tcp_push_pending_frames (net/ipv4/tcp_output.c:3309)
 tcp_sendmsg_locked (net/ipv4/tcp.c:1430)
 tcp_sendmsg (net/ipv4/tcp.c:1467)
 __sock_sendmsg (net/socket.c:800)
 ____sys_sendmsg (net/socket.c:2713)
 ___sys_sendmsg (net/socket.c:2770)
 __x64_sys_sendmsg (net/socket.c:2802)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
 entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
RIP: 0033:0x44ce22
Code: 18 41 8b 93 08 03 00 00 59 5e 48 83 f8 fc 75 1a 83 e2 39 83 fa 08 75 12 e8 1b ff ff ff 0f 1f 00 49 89 ca 48 8b 44 24 20 0f 05 <48> 83 c4 18 c3 66 0f 1f 84 00 00 00 00 00 48 83 ec 10 ff 74 24 18
RSP: 002b:00007ffc4bc96850 EFLAGS: 00000202 ORIG_RAX: 000000000000002e
RAX: ffffffffffffffda RBX: 0000000000000003 RCX: 000000000044ce22
RDX: 0000000004000000 RSI: 00007ffc4bc96990 RDI: 0000000000000008
RBP: 00007ffc4bc96908 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000008
R13: 0000000000000005 R14: 0000000000003908 R15: 0000000000000004
 </TASK>

Fixes: bd61848900bf ("net: devmem: Implement TX path")
Fixes: 736013292e3c ("tcp: let tcp_mtu_probe() build headless packets")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
Found by LLM w/ packetdrill.
---
 net/ipv4/tcp_output.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index cf3ddc055d48..c45cccad5ef7 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -2660,7 +2660,8 @@ static bool tcp_can_coalesce_send_queue_head(struct sock *sk, int len)
 		if (len <= skb->len)
 			break;
 
-		if (tcp_has_tx_tstamp(skb) || !tcp_skb_can_collapse(skb, next))
+		if (tcp_has_tx_tstamp(skb) || !tcp_skb_can_collapse(skb, next) ||
+		    skb_zcopy(skb) != skb_zcopy(next))
 			return false;
 
 		len -= skb->len;
@@ -2826,6 +2827,8 @@ static int tcp_mtu_probe(struct sock *sk)
 	sk_mem_charge(sk, nskb->truesize);
 
 	skb = tcp_send_head(sk);
+	nskb->unreadable = skb->unreadable;
+	skb_zcopy_set(nskb, skb_zcopy(skb), NULL);
 	skb_copy_decrypted(nskb, skb);
 	mptcp_skb_ext_copy(nskb, skb);
 
-- 
2.56.1.839.g22a8290db9-goog

