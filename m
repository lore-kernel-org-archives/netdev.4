Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787324;
	b=HUafE59nKs0mZ81Qih1hLvPd/x1pih8GCILnEnlKqj23pgwkyGRF9zaB/GDxU1lf67wd
	 y3HM7n9HndqISCNGDBkomdeWBoFXK59HbL9sbfPSBtHljBFso8gzBA75pOGDzHye+LZg9
	 JBFg1TFJFD1DYfZACU+8HVsfFd8QRzdW1xMj/d/Aa90OW+XIPkJxio2bef0R7zlFoHRva
	 Cs3BbJC9aaxKo4qxU+tJfh+ZA65kUj3cmMCnkWMUTikO7trmk3fdQSbkyU6Ucf2irCX/p
	 Z8Z6oCybJeW8IPi6OiI9nQdQH41+xjjqPJd459et0MFb0e7Q3svoPDm3THxms7sM8zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3FZmHO+BLvDCgg0dGpltKyvUXdF8pLebLMUOM7tz0BM=;
	b=q3U0BOM83+WyeX5Aq0ReSMmMQlZ2KIv3KsurqHs7dqNN0OiLw44O6hGldxdSII01iJvA
	 xhHaHnIfnGMKdinid2nl1AgbgQm2rf2AC7DDMpQogUTp5JwRH9LvPkZDP3lsKBfElw3JC
	 stq2pPD1upTiPD3gfWp0YvteFPD0ZQ5KIQ16pk5WgwXcA/bK53APduAlpvGunMMMYuYoB
	 2myx3zII65JajR/InBNQ71aqa8nXY07ylhvFRWQr1hV9HOR+QBdUTrhKKkp9n8X0hDdsQ
	 3uPXdMa8Gse60CWPM+1JB86vEAAxMQn1SyEMmzDNLvQmLUdvYtNWIqOqRCaHmoCq1xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k6y65S8u;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1F2606A320
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E1F2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k6y65S8u
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e386028a0bso428593b3a.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796787323; x=1797392123; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3FZmHO+BLvDCgg0dGpltKyvUXdF8pLebLMUOM7tz0BM=;
        b=k6y65S8uy01+wqJkxBlkoYxDlu4idfa+yJSAN0jeXR4jA07ALLzEoBtPrQnqSxNgb4
         eoHZ2MfOP4WRPF6wyRcDRWh/ZJz0WX9+H8NpeRfazzMIURTJcU3ocg0+wNN2piyebSqW
         ry9X28PPU7jhbtEgzCeckR9mqidKDTAQ/pHRRj8xbVZGoxaD3qKKpggP64n+TejpvxKB
         5diF8hOuOF0jK86GbuANkPSF8O9wLmUfrwnFSLiCdvfZjlleeo/lbDIZp4R8ekyehak1
         fVL9Q3zFSjUduT43FjyjqXv/+r5N+3rMdhP/Mx6odjgqVlFAVwmQckjvWNH+skbfrhUA
         vzZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787323; x=1797392123;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3FZmHO+BLvDCgg0dGpltKyvUXdF8pLebLMUOM7tz0BM=;
        b=SP+D2UH07PLHf3XMEsYsuH30941Oa7coKRuJNpJ8E5qQh9POXwEcyPcstFD98RC1Si
         JPJUVZR3DQXnV8gXofT+hccqiXHPctVmBTYofeXQta54BbUKR81pDrUbviqxVabI+QUh
         tXz9jE4BHOStYnpINMAcqZxAZMDVPMXtCPi3GGY+JovvXrUMSs8oSSQ1oCg12qIfhL+1
         UZCHMVKtE8qn0uMecfSMIyQq8iwAxx/0OxzIVJzA2Vy8ieNDmfS1QCfX+CNGPkfMrzqJ
         KgqZt+uN5Bauy6Qw9/BdSeTTfbowv7py7z8Eg+Pcs3PVwNSwqa0eUcRx8loPPD1YAy0r
         sPLg==
X-Forwarded-Encrypted: i=1; AL+hErFBq++8ydZJEpK1QsY7o8690b76vZ7DIF8C45Gjd0WwZQP3GYZSHb1gniNY403dZBJ5qJFUvLo=@vger.kernel.org
X-Gm-Message-State: APuU4Z90f+G3dP/PIp4qe85rowj98k+WWvljezeEc7EGszd4hiNEumI/
	FP4zARtIZa5V0uUZQZh+qGyyh51OeEdOXiqJO+bB2pLfL8avP8xEuF6xgPOyHEqyVTB6lTFl7Gf
	5r4b/QA==
X-Received: from pgckw4-n2.prod.google.com ([2002:a05:6a02:8d04:20b0:ce1:5480:6e30])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:e20f:b0:3f9:e8f1:697e
 with SMTP id adf61e73a8af0-41c5aff94femr1542768637.34.1796787323175; Tue, 08
 Dec 2026 19:35:23 -0800 (PST)
Date: Wed,  9 Dec 2026 12:35:17 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209033521.2368394-1-kuniyu@google.com>
Subject: [PATCH v2 net] tcp: Fix MTU probe with zerocopy or devmem skb.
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
Also, tcp_clone_payload() compares skb_frag_page() when merging
adjacent frags, which returns NULL for every net_iov frag.

As a result, SO_EE_ORIGIN_ZEROCOPY notification could be sent
too early while the new skb references the data, devmem frags
from different net_iovs could be erroneously merged and corrupt
the payload, or devmem skb could be read wrongly (e.g. tcpdump),
triggering the splat below. [0]

Let's propagate uarg and skb->unreadable to MTU probe skb and
check skb_frag_netmem() in tcp_clone_payload().

Note that tcp_can_coalesce_send_queue_head() now refuses to
coalesce skbs with different skb_zcopy() pointers since the
MTU probe skb can hold only a single uarg.

[0]:
Oops: general protection fault, maybe for address 0xff414336b9cc4098: 0000 [#1] SMP NOPTI
CPU: 214 UID: 0 PID: 16013 Comm: repro_devmem_ud Tainted: G S      7.4.0-smp
Tainted: [S]=CPU_OUT_OF_SPEC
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
v2: Check skb_frag_netmem() in tcp_clone_payload()
---
 net/ipv4/tcp_output.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index cf3ddc055d48..b98f40522f5c 100644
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
@@ -2693,7 +2694,7 @@ static int tcp_clone_payload(struct sock *sk, struct sk_buff *to,
 			len += todo;
 			skb_shinfo(to)->flags |= skb_shinfo(skb)->flags & SKBFL_SHARED_FRAG;
 			if (lastfrag &&
-			    skb_frag_page(fragfrom) == skb_frag_page(lastfrag) &&
+			    skb_frag_netmem(fragfrom) == skb_frag_netmem(lastfrag) &&
 			    skb_frag_off(fragfrom) == skb_frag_off(lastfrag) +
 						      skb_frag_size(lastfrag)) {
 				skb_frag_size_add(lastfrag, todo);
@@ -2826,6 +2827,8 @@ static int tcp_mtu_probe(struct sock *sk)
 	sk_mem_charge(sk, nskb->truesize);
 
 	skb = tcp_send_head(sk);
+	nskb->unreadable = skb->unreadable;
+	skb_zcopy_set(nskb, skb_zcopy(skb), NULL);
 	skb_copy_decrypted(nskb, skb);
 	mptcp_skb_ext_copy(nskb, skb);
 
-- 
2.56.1.987.g2ec0ab4260-goog

