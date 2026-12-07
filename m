Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631765;
	b=tGxv4WYjFRHCZdlc4Vr9hnKnCkHESUrtecmxZJVoid115IaaKgxyciK7gucLcYstUtNe
	 fBZ7jC70Whk7/ru5atDKKN6GIkmWiai9NlteAnbzWRkNTXo6RfB5elI5ER4C1jNvj4SDK
	 igOuAXtSNY+DSP2lDp/lmoQfEzGrqaYrhc/m0JUid/O0tE//b6pexVfaalEDlFdtbxipN
	 H1Km9MJen/N1FsA7OM5basm9LVRGqRd8ZCL4ySj7Gux1+JX4HvZyHT78x2bE+SOtNqFFo
	 Zd56rU4zrt4rUu8b6Puh/oI6xJ3shHG/AQQt/VBwRFZrCv4/2R9k4T016Tv/FnmZjGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631765;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=W+am7fZpuBRoTx0IFCJfv7STaB0roeOusXJKy1kiWiM=;
	b=tI/Qc3XEuA5kY9GjkflffUONlqbdPnvhZf6R2xE/x/HifGZHLLTSD7baFkkX9M3n6bxC
	 4d23q6zsNdt4Ipx5Fyp8oOn9NvlEpHTO9+SdQNF6vjANPBeYxMNklufPyDWHqcUMi80sU
	 FxLOP/9o6jZLATKZaQTpRbmMWo1jyHzUSFID3HOAvmrJEGDNyN7dX5ZQ7qfBMItyVlIuf
	 4DGMBUC6+PCxrWsO7CjCggDKqQnJ8pljjDAHjhB12gg3AWX/aw2CaJmaJ6eGqMx6tgwgX
	 qT6+/lpZWrHaAptRssWFGW44BEbUdbJ89WJ/4kRTrJsO5mhRjsxvzDNOCWD8Ooe/ZeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="u7D/dx0H";
	arc=none smtp.remote-ip=95.215.58.102
Received: from mta1.migadu.com (out-102.mta1.migadu.com [95.215.58.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2709E606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 08:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2709E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u7D/dx0H
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=31lJsdF67DwcpZMOVKsJH6a1Z/GO1yhctbbcHuWBt8c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796631762; v=1; x=1797236562;
 b=u7D/dx0HiyISuqWz2bzl5dBG6L1qcY8sxZoAffzOQ/FWa4tJLATJBuVi/MQeLZm6MxhrQMFg
 1iDPAlLBEOvY/uI8pOqOmsEMPV49hM0oULytVsadhFueARFAzYbmmrAVV8rjWYesVTlS5oLacKy
 X6TBHYQ2LxrXqV1+j3AYiupY=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f7ba62f54b6a14e7;
	Mon, 07 Dec 2026 08:22:41 +0000
X-Mizu-Trace-ID: f7ba62f54b6a14e7
X-Migadu-Flow: FLOW_OUT
Message-ID: <51bbad5d-c1aa-4ee5-9da2-10c35743588e@linux.dev>
Date: Mon, 7 Dec 2026 16:22:34 +0800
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
Subject: Re: [PATCH v1 net] tcp: Don't queue skb to listener's backlog.
To: Kuniyuki Iwashima <kuniyu@google.com>, Eric Dumazet
 <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuni1840@gmail.com>,
 netdev@vger.kernel.org
References: <20261205112906.1410872-1-kuniyu@google.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261205112906.1410872-1-kuniyu@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/5/26 7:28 PM, Kuniyuki Iwashima wrote:
> When SYN processing races with shutdown() for a listener
> transitioning to TCP_CLOSE followed by listen(), skb could be
> put into the backlog and processed later.
>
> Since the cited commit, tcp_add_backlog() calls tcp_cleanup_skb()
> and strips skb_dst(skb) to avoid costly refcounting.
>
> However, icsk->icsk_af_ops->conn_request() requires skb_dst()
> for broadcast/multicast checks, triggering NULL ptr deref below. [0]
>
> Let's drop skb for (ex-)listener in tcp_add_backlog().
>
> Note that the listener is not designed to use backlog (e.g.
> rcu_dereference() in tcp_v[46]_cookie_check()) so we cannot
> drop skb in ->conn_request() by checking !skb_dst(skb).
>
> We can remove RCU/BH protection around ->conn_request() later
> in net-next, which was added by commit 449809a66c1d ("tcp/dccp:
> block BH for SYN processing") and commit 1ad98e9d1bdf ("tcp/dccp:
> fix lockdep issue when SYN is backlogged").
>
> [0]:
> Oops: general protection fault, probably for non-canonical address 0xdffffc000000001b: 0000 [#1] SMP KASAN NOPTI
> KASAN: null-ptr-deref in range [0x00000000000000d8-0x00000000000000df]
> CPU: 24 UID: 0 PID: 972 Comm: a Not tainted 7.4.0-rc5-00307-ge9d78fc6741a #11 PREEMPT(lazy)
> Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1 04/01/2014
> RIP: 0010:tcp_v6_conn_request (./include/net/ip6_route.h:276)
> Code: 89 f8 48 c1 e8 03 42 80 3c 20 00 74 08 4c 89 ff e8 a3 bf b5 fd 4d 8b 3f 49 83 e7 fe 49 81 c7 d8 00 00 00 4c 89 f8 48 c1 e8 03 <42> 0f b6 04 20 84 c0 0f 85 ea 01 00 00 41 83 3f 00 78 4f 4c 8d b3
> RSP: 0018:ffff88811320fcc0 EFLAGS: 00010206
> RAX: 000000000000001b RBX: ffff8881145e1f80 RCX: dffffc0000000000
> RDX: ffff8881105e2b64 RSI: ffff888110528368 RDI: ffff8881145e1f80
> RBP: ffff8881145e1f92 R08: ffff8881145e2057 R09: 0000000000000000
> R10: ffff8881145e2048 R11: ffffffff83ddfdd0 R12: dffffc0000000000
> R13: ffff8881105e2a40 R14: ffff888110528368 R15: 00000000000000d8
> FS:  00007f7edb9c16c0(0000) GS:ffff888193398000(0000) knlGS:0000000000000000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 00007f7edb9c0f78 CR3: 000000010be3a002 CR4: 0000000000370ef0
> Call Trace:
>  <TASK>
>  tcp_rcv_state_process (net/ipv4/tcp_input.c:7292)
>  tcp_v6_do_rcv (net/ipv6/tcp_ipv6.c:1656)
>  __release_sock (./include/net/sock.h:1195)
>  release_sock (net/core/sock.c:3946)
>  inet_listen (net/ipv4/af_inet.c:251)
>  __x64_sys_listen (net/socket.c:2001)
>  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
>  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> RIP: 0033:0x7f7edcac05eb
> Code: 14 25 28 00 00 00 75 0c 48 81 c4 a0 00 00 00 5b 41 5c 5d c3 e8 56 b2 00 00 66 0f 1f 44 00 00 f3 0f 1e fa b8 32 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d dd 77 0f 00 f7 d8 64 89 01 48
> RSP: 002b:00007f7edb9c0de8 EFLAGS: 00000246 ORIG_RAX: 0000000000000032
> RAX: ffffffffffffffda RBX: 00007f7edb9c1ce4 RCX: 00007f7edcac05eb
> RDX: 000000000000002a RSI: 0000000000000080 RDI: 0000000000000006
> RBP: 00007f7edb9c0e50 R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000021
> R13: 00007ffcacd6f3a0 R14: 0000000000000000 R15: 00007ffcacd6f4a7
>  </TASK>
> Modules linked in:
>
> Fixes: ade9628ed049 ("tcp: drop dst in tcp_add_backlog()")
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> ---
> Found by LLM
> ---
>  net/ipv4/tcp_ipv4.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
> index 8aa52376cf0a..b32609989d2a 100644
> --- a/net/ipv4/tcp_ipv4.c
> +++ b/net/ipv4/tcp_ipv4.c
> @@ -1931,6 +1931,11 @@ enum skb_drop_reason tcp_add_backlog(struct sock *sk, struct sk_buff *skb)
>  
>  	tcp_cleanup_skb(skb);
>  
> +	if (unlikely((1 << sk->sk_state) & (TCPF_LISTEN | TCPF_CLOSE))) {
> +		bh_unlock_sock(sk);
> +		return SKB_DROP_REASON_TCP_CLOSE;
> +	}
> +
>  	if (unlikely(tcp_checksum_complete(skb))) {
>  		bh_unlock_sock(sk);
>  		trace_tcp_bad_csum(skb);

Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>


