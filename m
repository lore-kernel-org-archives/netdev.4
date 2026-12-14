Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.160
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215613;
	b=36wjqaJKmp1/5qj+K7LVFPntWYmtYWktV111a64PMR7qLkXzai97bBrm1JayrDI6POG4
	 M+LxD6vuztVkk9hXCpgOqMNGN2zW/TltvgnyUhcA3tTt+DyWQOXpECM0G2FpuYPUEaA7S
	 NPMlWvLPAIF5txUDCF0x5HKDLy2+1SGqrPIuTcy8A12OmhKmvkS4JOMnZJgmPZZDMhrTW
	 k4zEDvY2MOapBHN/u20sXU3ub0BB3fBQ71b37U7SLbw8UjwVwjOmvRfTCciSteF0P1Wh/
	 gwM03CtADaMNOBQSBle452FBzFmLYnxyrJ3ter6YQ9oG7o/cxk65f1tcL4CUNx1TYIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215613;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lLoSCH8Xmg+TqURtv4zW6ezrpYoT2A0Wfh82pESyegU=;
	b=H7hQzV7fo9V5876d9M7PpRNxa5XiRIhkWou376TGTHyBecd6DB3SCKTdGywy57CI9YqE
	 rOeYnwu1/HuUJAZsQ6906Pt4H9pgoivHoiXQ1b5oZ+7Fk+MpkkjTgrRVvavyJNZ0cG/VJ
	 9TKZq2B3LkCj5blAA+3CjbHTxTvcD+1yCKVpCIzQ0qtfbi55wreF3nMSXTsSPlQGU/lxc
	 CD2/OsI8bKxsg6KiF/OU6lTTVNWjV4lVc231i2OlaQZr+4g+9slISw9tTxcXHJoIABxtG
	 QpF91tLEMNv6UIoEIXIc1ibAhBgFbjE2e7/E9F0O3vqyDpwIohLIKiRiu6bNnofMyIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NQqCdWvK;
	arc=none smtp.remote-ip=91.218.175.160
Received: from mta0.migadu.com (out-160.mta0.migadu.com [91.218.175.160])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395E8606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 02:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 395E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NQqCdWvK
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=K61XHvyFCVVim+tKOcJLr+yaT7GCiAg/vBz0wCTqL9s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797215609; v=1; x=1797820409;
 b=NQqCdWvKWQFbprfWxM6RTdUxXwvhE88rk5Hre1x2ShlvQdrOmTy6lpursMKQU+3zkj6T183f
 L3Ye1jTJgCuRBovSuC/cvv4wk7HeMg/IQT8cTEGEaY1n3lmvOOMbNw/Z/eBr8IaKgNPgIaaOA5X
 0zd2eXC9s06JKeVipzD9voDQ=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0e3aef6dac5e747e;
	Mon, 14 Dec 2026 02:33:29 +0000
X-Mizu-Trace-ID: 0e3aef6dac5e747e
X-Migadu-Flow: FLOW_OUT
Message-ID: <bad2aab2-40e1-452e-90e0-88b60105c483@linux.dev>
Date: Mon, 14 Dec 2026 10:33:22 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 net 2/2] tcp: Use icsk_bind_hash->l3mdev in
 __inet_bhash2_update_saddr() and __inet_inherit_port().
To: Kuniyuki Iwashima <kuniyu@google.com>, Eric Dumazet
 <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Joanne Koong <joannelkoong@gmail.com>,
 Robert Shearman <rshearma@vyatta.att-mail.com>,
 Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
References: <20261209114629.3120399-1-kuniyu@google.com>
 <20261209114629.3120399-3-kuniyu@google.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261209114629.3120399-3-kuniyu@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/9/26 7:45 PM, Kuniyuki Iwashima wrote:
> __inet_bhash2_update_saddr() is called when a socket bind()ed
> to a wildcard address connect()s to a destination.
> 
> It finds a new bhash2 bucket with inet_bind2_bucket_find() and
> sets inet_csk(sk)->icsk_bind2_hash to it.
> 
> However, it uses inet_sk_bound_l3mdev(), and the effective
> l3mdev could change between bind() and connect(), as mentioned
> in the previous patch.
> 
> Then, inet_csk(sk)->icsk_bind2_hash is overwritten with a wrong
> one which does not correspond to inet_csk(sk)->icsk_bind_hash,
> leading to UAF and general protection fault below. [0]
> 
> Also, __inet_inherit_port() has the same problem.
> 
> While the previous patch returns an error, we should not do
> that in both functions.
> 
> __inet_bhash2_update_saddr() is called from failure paths, and
> changing net.ipv4.tcp_l3mdev_accept would drop all new connection
> requests for a VRF listener in __inet_inherit_port().
> 
> So, let's use inet_csk(sk)->icsk_bind_hash->l3mdev in
> __inet_bhash2_update_saddr() and __inet_inherit_port().
> 
> [0]:
> BUG: KASAN: slab-use-after-free in inet_put_port (./include/linux/list.h:1037 net/ipv4/inet_hashtables.c:105 net/ipv4/inet_hashtables.c:245 net/ipv4/inet_hashtables.c:252)
> Read of size 8 at addr ffff88810e83c7c0 by task python3/964
> 
> CPU: 39 UID: 0 PID: 964 Comm: python3 Not tainted 7.4.0-rc5-00375-g06fe740f7bec #17 PREEMPT(lazy)
> Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl (lib/dump_stack.c:120)
>  print_address_description (mm/kasan/report.c:378)
>  print_report (mm/kasan/report.c:482)
>  kasan_report (mm/kasan/report.c:595)
>  inet_put_port (./include/linux/list.h:1037 net/ipv4/inet_hashtables.c:105 net/ipv4/inet_hashtables.c:245 net/ipv4/inet_hashtables.c:252)
>  tcp_v4_destroy_sock (net/ipv4/tcp_ipv4.c:2471)
>  inet_csk_destroy_sock (net/ipv4/inet_connection_sock.c:1302)
>  __tcp_close (net/ipv4/tcp.c:3311)
>  tcp_close (net/ipv4/tcp.c:3323)
>  inet_release (net/ipv4/af_inet.c:443)
>  __sock_release (net/socket.c:735)
>  sock_close (net/socket.c:1529)
>  __fput (fs/file_table.c:512)
>  fput_close_sync (fs/file_table.c:618)
>  __x64_sys_close (fs/open.c:1574 fs/open.c:1597 fs/open.c:1584 fs/open.c:1584)
>  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
>  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> RIP: 0033:0x7fa746ec50ee
> Code: 4d 89 d8 e8 94 bd 00 00 4c 8b 5d f8 41 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 11 c9 c3 0f 1f 80 00 00 00 00 48 8b 45 10 0f 05 <c9> c3 83 e2 39 83 fa 08 75 e7 e8 03 ff ff ff 0f 1f 00 f3 0f 1e fa
> RSP: 002b:00007ffecc397970 EFLAGS: 00000202 ORIG_RAX: 0000000000000003
> RAX: ffffffffffffffda RBX: 00007fa746ac5b70 RCX: 00007fa746ec50ee
> RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000003
> RBP: 00007ffecc397980 R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
> R13: 00007fa74768f528 R14: 00007fa746b2c130 R15: 00007ffecc397bf8
>  </TASK>
> 
> Allocated by task 964:
>  kasan_save_track (mm/kasan/common.c:57 mm/kasan/common.c:79)
>  __kasan_slab_alloc (mm/kasan/common.c:354 mm/kasan/common.c:380)
>  kmem_cache_alloc_noprof (./include/linux/kasan.h:257 mm/slub.c:4720 mm/slub.c:5033 mm/slub.c:5047)
>  inet_bind_bucket_create (net/ipv4/inet_hashtables.c:84)
>  inet_csk_get_port (net/ipv4/inet_connection_sock.c:546)
>  __inet_bind (net/ipv4/af_inet.c:544)
>  __sys_bind (net/socket.c:1947 net/socket.c:1978)
>  __x64_sys_bind (net/socket.c:1983 net/socket.c:1981 net/socket.c:1981)
>  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
>  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> 
> Freed by task 0:
>  kasan_save_track (mm/kasan/common.c:57 mm/kasan/common.c:79)
>  kasan_save_free_info (mm/kasan/generic.c:599)
>  __kasan_slab_free (mm/kasan/common.c:267 mm/kasan/common.c:299)
>  __rcu_free_sheaf_prepare (./include/linux/kasan.h:239 mm/slub.c:2780 mm/slub.c:3041)
>  rcu_free_sheaf (mm/slub.c:6182)
>  rcu_core (kernel/rcu/tree.c:2650)
>  handle_softirqs (kernel/softirq.c:669)
>  __irq_exit_rcu (kernel/softirq.c:703 kernel/softirq.c:542 kernel/softirq.c:786)
>  sysvec_apic_timer_interrupt (arch/x86/kernel/apic/apic.c:1062)
>  asm_sysvec_apic_timer_interrupt (./arch/x86/include/asm/idtentry.h:674)
> 
> Last potentially related work creation:
>  kasan_save_stack (mm/kasan/common.c:57)
>  kasan_mark_rcu_free_pending (mm/kasan/generic.c:561 mm/kasan/generic.c:571)
>  __kfree_rcu_sheaf (mm/slub.c:6306)
>  kvfree_call_rcu (mm/slab_common.c:1693 mm/slab_common.c:2048)
>  inet_put_port (net/ipv4/inet_hashtables.c:107)
>  tcp_v4_destroy_sock (net/ipv4/tcp_ipv4.c:2471)
>  inet_csk_destroy_sock (net/ipv4/inet_connection_sock.c:1302)
>  __tcp_close (net/ipv4/tcp.c:3311)
>  tcp_close (net/ipv4/tcp.c:3323)
>  inet_release (net/ipv4/af_inet.c:443)
>  __sock_release (net/socket.c:735)
>  sock_close (net/socket.c:1529)
>  __fput (fs/file_table.c:512)
>  fput_close_sync (fs/file_table.c:618)
>  __x64_sys_close (fs/open.c:1574 fs/open.c:1597 fs/open.c:1584 fs/open.c:1584)
>  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
>  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> 
> The buggy address belongs to the object at ffff88810e83c780
>  which belongs to the cache tcp_bind_bucket of size 88
> The buggy address is located 64 bytes inside of
>  freed 88-byte region [ffff88810e83c780, ffff88810e83c7d8)
> ...
> Oops: general protection fault, probably for non-canonical address 0xfbd59c0000000024: 0000 [#1] SMP KASAN NOPTI
> KASAN: maybe wild-memory-access in range [0xdead000000000120-0xdead000000000127]
> 
> Fixes: 28044fc1d495 ("net: Add a bhash2 table hashed by port and address")
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>

Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
>  net/ipv4/inet_hashtables.c | 12 +++++-------
>  1 file changed, 5 insertions(+), 7 deletions(-)
> 
> diff --git a/net/ipv4/inet_hashtables.c b/net/ipv4/inet_hashtables.c
> index 59507d78b42f..95b8cb300284 100644
> --- a/net/ipv4/inet_hashtables.c
> +++ b/net/ipv4/inet_hashtables.c
> @@ -263,7 +263,7 @@ int __inet_inherit_port(const struct sock *sk, struct sock *child)
>  	bool update_fastreuse = false;
>  	struct inet_bind2_bucket *tb2;
>  	struct inet_bind_bucket *tb;
> -	int bhash, l3mdev;
> +	int bhash;
>  
>  	bhash = inet_bhashfn(net, port, table->bhash_size);
>  	head = &table->bhash[bhash];
> @@ -279,7 +279,7 @@ int __inet_inherit_port(const struct sock *sk, struct sock *child)
>  		return -ENOENT;
>  	}
>  	if (tb->port != port) {
> -		l3mdev = inet_sk_bound_l3mdev(sk);
> +		int l3mdev = tb->l3mdev;
>  
>  		/* NOTE: using tproxy and redirecting skbs to a proxy
>  		 * on a different listener port breaks the assumption
> @@ -304,10 +304,8 @@ int __inet_inherit_port(const struct sock *sk, struct sock *child)
>  
>  		goto bhash2_find;
>  	} else if (!inet_bind2_bucket_addr_match(tb2, child)) {
> -		l3mdev = inet_sk_bound_l3mdev(sk);
> -
>  bhash2_find:
> -		tb2 = inet_bind2_bucket_find(head2, net, port, l3mdev, child);
> +		tb2 = inet_bind2_bucket_find(head2, net, port, tb->l3mdev, child);
>  		if (!tb2) {
>  			tb2 = inet_bind2_bucket_create(table->bind2_bucket_cachep,
>  						       net, head2, tb, child);
> @@ -945,7 +943,6 @@ static int __inet_bhash2_update_saddr(struct sock *sk, void *saddr, int family,
>  	struct inet_hashinfo *hinfo = tcp_get_hashinfo(sk);
>  	struct inet_bind_hashbucket *head, *head2;
>  	struct inet_bind2_bucket *tb2, *new_tb2;
> -	int l3mdev = inet_sk_bound_l3mdev(sk);
>  	int port = inet_sk(sk)->inet_num;
>  	struct net *net = sock_net(sk);
>  	int bhash;
> @@ -1001,7 +998,8 @@ static int __inet_bhash2_update_saddr(struct sock *sk, void *saddr, int family,
>  	head2 = inet_bhashfn_portaddr(hinfo, sk, net, port);
>  
>  	spin_lock(&head2->lock);
> -	tb2 = inet_bind2_bucket_find(head2, net, port, l3mdev, sk);
> +	tb2 = inet_bind2_bucket_find(head2, net, port,
> +				     inet_csk(sk)->icsk_bind_hash->l3mdev, sk);
>  	if (!tb2) {
>  		tb2 = new_tb2;
>  		inet_bind2_bucket_init(tb2, net, head2, inet_csk(sk)->icsk_bind_hash, sk);

