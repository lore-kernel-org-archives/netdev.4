Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816793;
	b=12cYayBSfe/5AEZTs+dIW2PHLd2zYMZijxk2R6SYJca4e7cy5YoMrvyn33YUUyoGboLn
	 Ub7L7tZMThFBZ5i4dKgTIRRjLqTfBf6ULZ8Vlte/s5ZBGLwEKx1i3QgLexxIzetJkKuPb
	 xyO0L6oyjdgKd8suSejKcrBiAkxxtyvoNzIrz5py33wQ/6bCTrFCdfYRy5vYvV2KIy+r8
	 8t/0vG2wmL7tPGZF37j2z65pB7QoNKhRfiRk+cLm722hJCYF2orZiLnnktksvLCbfPcmo
	 ZXBepsH6T9UXOntxeibNpwGZvHD8Sunyb38GTSwdtnFPzVGUMxKqJ3n1NCMxVTxzLdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GY6wH/oGKNkMR9PVitiArzO9ahm1xGY2QO/Pf5ZRK2o=;
	b=IFbJkuSHtzcL3/bQKmTC5lHS1wciGbrwTkklfkZ9QsiRYoJQ7M/4j9w4vKIB75XF4Ht/
	 1hDOaTqa353AiTaaM7TF6gXikfwdkjE+kYHoEo5CPzNMKpdn/d47mQr2SJqageHXm9m66
	 y8rS0gArpoJhagrEOnxw8ojAe8GcbF99rEXqzzy1Lnas8OaUij2NZc7iFejQNjBjkUXwJ
	 BjJX0KBPG04FqDdqvzd1VZnxvtmrecTEb2/Gmw2KEfxo2wE6Abv4Jh7YYkVoBVa1rGXTI
	 Yu518V7emS/81hM854E/k5ImHwH84Qzgh6I2PhZMsZ57g9W7xV6cYzklW2EOloJKcqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gNTPjSuJ;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5538E606A684
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 11:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5538E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gNTPjSuJ
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so556414a91.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 03:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796816793; x=1797421593; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GY6wH/oGKNkMR9PVitiArzO9ahm1xGY2QO/Pf5ZRK2o=;
        b=gNTPjSuJ1uAxSg1qs+FQjujmHvBtUMrayhCJBJEHuEDeNJounR5oVBurd9B+D2vZgk
         Zu2pMBBKbntWSHSSs5gt4QDHwer//g5yfT3y3lXpgtQoAu7Tcrxzr7y3yrbWXzaidjOK
         fbGlQoyJydXjiGTEY3rHmoOdC4P2Fkcd15ofvmrr7Nqo24qHD93NOCpNZGvvvLXvleLL
         3lZ7wNOOdPhFvEMBXNUhO+6JbsDtdAbgfry6zF+P57JI8UABmmhNPlti7XstKbKmCVpn
         /6QjMiayWyy2bqSFZUvB7QhGOWDvab0go19o+Nv7uy+gHUj3DJtfOU++kUr8UIx3EA6R
         cOrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816793; x=1797421593;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GY6wH/oGKNkMR9PVitiArzO9ahm1xGY2QO/Pf5ZRK2o=;
        b=kNAfnidcyZiLlBiBGHOWr7oSBLo+ubJ/kfMbg2otHzZNr9OClQHDWD76O5Eq+4iyRv
         +mcx3byJzNHM99GHEtVs3OMsCpuEyeYkDsEFH6DJ97QLE1ZzRcVKNgW7XfwATkoVMhEy
         SUoRJXcmwKGt0SYsOziudbPXs7eVTgMaCPkWKmID6EmQky26yv/VrwzovHqiF/lJ+Mc0
         rKZBymDXU4m971P9WofRRjuDfJeQ765TTVAi54ba76G1xhCiKIihfn8KY+mLD+Z0cTpD
         AwRzdbFkPDlpoGYAl6kEHRPXtOPyhzugjmNJgf5XzoE/q89f6GXAo59k3rPnujKIxBop
         yMYw==
X-Forwarded-Encrypted: i=1; AL+hErE/FicjRE41PyyQK3nqo9HwE0FDigrW0ndwHWRa/wTGe5dc51zb/TvCU+g+wJK1j1H8KrvA8WM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGBw54gCeVAYiV0889CQjeaVnJcmAf2TyRFyvaWPMXfLvI7IFg
	vK7ty12brlfKvIBbgvTuCU+/N6HzoIp4xrieJq7d3uuB08gAXflvXzoi/w2DBEKuOP5DHKsvpIV
	hIbl10A==
X-Received: from pjbpl17.prod.google.com ([2002:a17:90b:2691:b0:3b3:ecb7:e53b])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3d43:b0:3b5:728d:2d30
 with SMTP id 98e67ed59e1d1-3b86f7065b6mr2491505a91.40.1796816792434; Wed, 09
 Dec 2026 03:46:32 -0800 (PST)
Date: Wed,  9 Dec 2026 20:45:39 +0900
In-Reply-To: <20261209114629.3120399-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209114629.3120399-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209114629.3120399-3-kuniyu@google.com>
Subject: [PATCH v1 net 2/2] tcp: Use icsk_bind_hash->l3mdev in
 __inet_bhash2_update_saddr() and __inet_inherit_port().
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Joanne Koong <joannelkoong@gmail.com>, 
	Robert Shearman <rshearma@vyatta.att-mail.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

__inet_bhash2_update_saddr() is called when a socket bind()ed
to a wildcard address connect()s to a destination.

It finds a new bhash2 bucket with inet_bind2_bucket_find() and
sets inet_csk(sk)->icsk_bind2_hash to it.

However, it uses inet_sk_bound_l3mdev(), and the effective
l3mdev could change between bind() and connect(), as mentioned
in the previous patch.

Then, inet_csk(sk)->icsk_bind2_hash is overwritten with a wrong
one which does not correspond to inet_csk(sk)->icsk_bind_hash,
leading to UAF and general protection fault below. [0]

Also, __inet_inherit_port() has the same problem.

While the previous patch returns an error, we should not do
that in both functions.

__inet_bhash2_update_saddr() is called from failure paths, and
changing net.ipv4.tcp_l3mdev_accept would drop all new connection
requests for a VRF listener in __inet_inherit_port().

So, let's use inet_csk(sk)->icsk_bind_hash->l3mdev in
__inet_bhash2_update_saddr() and __inet_inherit_port().

[0]:
BUG: KASAN: slab-use-after-free in inet_put_port (./include/linux/list.h:1037 net/ipv4/inet_hashtables.c:105 net/ipv4/inet_hashtables.c:245 net/ipv4/inet_hashtables.c:252)
Read of size 8 at addr ffff88810e83c7c0 by task python3/964

CPU: 39 UID: 0 PID: 964 Comm: python3 Not tainted 7.4.0-rc5-00375-g06fe740f7bec #17 PREEMPT(lazy)
Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl (lib/dump_stack.c:120)
 print_address_description (mm/kasan/report.c:378)
 print_report (mm/kasan/report.c:482)
 kasan_report (mm/kasan/report.c:595)
 inet_put_port (./include/linux/list.h:1037 net/ipv4/inet_hashtables.c:105 net/ipv4/inet_hashtables.c:245 net/ipv4/inet_hashtables.c:252)
 tcp_v4_destroy_sock (net/ipv4/tcp_ipv4.c:2471)
 inet_csk_destroy_sock (net/ipv4/inet_connection_sock.c:1302)
 __tcp_close (net/ipv4/tcp.c:3311)
 tcp_close (net/ipv4/tcp.c:3323)
 inet_release (net/ipv4/af_inet.c:443)
 __sock_release (net/socket.c:735)
 sock_close (net/socket.c:1529)
 __fput (fs/file_table.c:512)
 fput_close_sync (fs/file_table.c:618)
 __x64_sys_close (fs/open.c:1574 fs/open.c:1597 fs/open.c:1584 fs/open.c:1584)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
 entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
RIP: 0033:0x7fa746ec50ee
Code: 4d 89 d8 e8 94 bd 00 00 4c 8b 5d f8 41 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 11 c9 c3 0f 1f 80 00 00 00 00 48 8b 45 10 0f 05 <c9> c3 83 e2 39 83 fa 08 75 e7 e8 03 ff ff ff 0f 1f 00 f3 0f 1e fa
RSP: 002b:00007ffecc397970 EFLAGS: 00000202 ORIG_RAX: 0000000000000003
RAX: ffffffffffffffda RBX: 00007fa746ac5b70 RCX: 00007fa746ec50ee
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000003
RBP: 00007ffecc397980 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: 00007fa74768f528 R14: 00007fa746b2c130 R15: 00007ffecc397bf8
 </TASK>

Allocated by task 964:
 kasan_save_track (mm/kasan/common.c:57 mm/kasan/common.c:79)
 __kasan_slab_alloc (mm/kasan/common.c:354 mm/kasan/common.c:380)
 kmem_cache_alloc_noprof (./include/linux/kasan.h:257 mm/slub.c:4720 mm/slub.c:5033 mm/slub.c:5047)
 inet_bind_bucket_create (net/ipv4/inet_hashtables.c:84)
 inet_csk_get_port (net/ipv4/inet_connection_sock.c:546)
 __inet_bind (net/ipv4/af_inet.c:544)
 __sys_bind (net/socket.c:1947 net/socket.c:1978)
 __x64_sys_bind (net/socket.c:1983 net/socket.c:1981 net/socket.c:1981)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
 entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

Freed by task 0:
 kasan_save_track (mm/kasan/common.c:57 mm/kasan/common.c:79)
 kasan_save_free_info (mm/kasan/generic.c:599)
 __kasan_slab_free (mm/kasan/common.c:267 mm/kasan/common.c:299)
 __rcu_free_sheaf_prepare (./include/linux/kasan.h:239 mm/slub.c:2780 mm/slub.c:3041)
 rcu_free_sheaf (mm/slub.c:6182)
 rcu_core (kernel/rcu/tree.c:2650)
 handle_softirqs (kernel/softirq.c:669)
 __irq_exit_rcu (kernel/softirq.c:703 kernel/softirq.c:542 kernel/softirq.c:786)
 sysvec_apic_timer_interrupt (arch/x86/kernel/apic/apic.c:1062)
 asm_sysvec_apic_timer_interrupt (./arch/x86/include/asm/idtentry.h:674)

Last potentially related work creation:
 kasan_save_stack (mm/kasan/common.c:57)
 kasan_mark_rcu_free_pending (mm/kasan/generic.c:561 mm/kasan/generic.c:571)
 __kfree_rcu_sheaf (mm/slub.c:6306)
 kvfree_call_rcu (mm/slab_common.c:1693 mm/slab_common.c:2048)
 inet_put_port (net/ipv4/inet_hashtables.c:107)
 tcp_v4_destroy_sock (net/ipv4/tcp_ipv4.c:2471)
 inet_csk_destroy_sock (net/ipv4/inet_connection_sock.c:1302)
 __tcp_close (net/ipv4/tcp.c:3311)
 tcp_close (net/ipv4/tcp.c:3323)
 inet_release (net/ipv4/af_inet.c:443)
 __sock_release (net/socket.c:735)
 sock_close (net/socket.c:1529)
 __fput (fs/file_table.c:512)
 fput_close_sync (fs/file_table.c:618)
 __x64_sys_close (fs/open.c:1574 fs/open.c:1597 fs/open.c:1584 fs/open.c:1584)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
 entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

The buggy address belongs to the object at ffff88810e83c780
 which belongs to the cache tcp_bind_bucket of size 88
The buggy address is located 64 bytes inside of
 freed 88-byte region [ffff88810e83c780, ffff88810e83c7d8)
...
Oops: general protection fault, probably for non-canonical address 0xfbd59c0000000024: 0000 [#1] SMP KASAN NOPTI
KASAN: maybe wild-memory-access in range [0xdead000000000120-0xdead000000000127]

Fixes: 28044fc1d495 ("net: Add a bhash2 table hashed by port and address")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 net/ipv4/inet_hashtables.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/net/ipv4/inet_hashtables.c b/net/ipv4/inet_hashtables.c
index 59507d78b42f..95b8cb300284 100644
--- a/net/ipv4/inet_hashtables.c
+++ b/net/ipv4/inet_hashtables.c
@@ -263,7 +263,7 @@ int __inet_inherit_port(const struct sock *sk, struct sock *child)
 	bool update_fastreuse = false;
 	struct inet_bind2_bucket *tb2;
 	struct inet_bind_bucket *tb;
-	int bhash, l3mdev;
+	int bhash;
 
 	bhash = inet_bhashfn(net, port, table->bhash_size);
 	head = &table->bhash[bhash];
@@ -279,7 +279,7 @@ int __inet_inherit_port(const struct sock *sk, struct sock *child)
 		return -ENOENT;
 	}
 	if (tb->port != port) {
-		l3mdev = inet_sk_bound_l3mdev(sk);
+		int l3mdev = tb->l3mdev;
 
 		/* NOTE: using tproxy and redirecting skbs to a proxy
 		 * on a different listener port breaks the assumption
@@ -304,10 +304,8 @@ int __inet_inherit_port(const struct sock *sk, struct sock *child)
 
 		goto bhash2_find;
 	} else if (!inet_bind2_bucket_addr_match(tb2, child)) {
-		l3mdev = inet_sk_bound_l3mdev(sk);
-
 bhash2_find:
-		tb2 = inet_bind2_bucket_find(head2, net, port, l3mdev, child);
+		tb2 = inet_bind2_bucket_find(head2, net, port, tb->l3mdev, child);
 		if (!tb2) {
 			tb2 = inet_bind2_bucket_create(table->bind2_bucket_cachep,
 						       net, head2, tb, child);
@@ -945,7 +943,6 @@ static int __inet_bhash2_update_saddr(struct sock *sk, void *saddr, int family,
 	struct inet_hashinfo *hinfo = tcp_get_hashinfo(sk);
 	struct inet_bind_hashbucket *head, *head2;
 	struct inet_bind2_bucket *tb2, *new_tb2;
-	int l3mdev = inet_sk_bound_l3mdev(sk);
 	int port = inet_sk(sk)->inet_num;
 	struct net *net = sock_net(sk);
 	int bhash;
@@ -1001,7 +998,8 @@ static int __inet_bhash2_update_saddr(struct sock *sk, void *saddr, int family,
 	head2 = inet_bhashfn_portaddr(hinfo, sk, net, port);
 
 	spin_lock(&head2->lock);
-	tb2 = inet_bind2_bucket_find(head2, net, port, l3mdev, sk);
+	tb2 = inet_bind2_bucket_find(head2, net, port,
+				     inet_csk(sk)->icsk_bind_hash->l3mdev, sk);
 	if (!tb2) {
 		tb2 = new_tb2;
 		inet_bind2_bucket_init(tb2, net, head2, inet_csk(sk)->icsk_bind_hash, sk);
-- 
2.56.1.987.g2ec0ab4260-goog

