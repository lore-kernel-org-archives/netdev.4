Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215582;
	b=qDG1wrTrJI8Bx7md/lWio+ygwuUNnIu0FXrq7py/FxbrzL5sFuNeddQd9tWZXMCTaYqg
	 fqDF5ICRjePLNZjkPdlTWoix+3sdEG1V0AWtkOsj1zfhFLTrxfVG0LN9gkQEnes/wBj6A
	 jm/B6POhDcuk8xsMznA5zVUePsYrOuEj9y6i2EPzbEaIGEpxQG6+XsScgsyD3bcsVlrAt
	 8hi4qq8DSqgQ3CqN7NfjRLaptZtXErO7sPjSv0D7dMb2efFBUIyDLxYV+A/elOdMz+cqP
	 R+JR5U8PQEvsopPzmc27tV4PfFzG6nYBt+Nb1Hu5OHnVf5xe8tmW9Imi7W+jwb0hpdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215582;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VtojBKqXRAaOBTHZAs6EiWiJsxQSbGfo46JWyHE/nNc=;
	b=nVpSWgG8jlq3hnWblNsIQiKeBhStdaWKk4WVfbCJdSYbjSQEXGTTyH+hUHMyf2XFGPrh
	 uOR3kXzG/WjT6Kx8bY8j2eCetacmRYLwhXzV/dRFCX2zvbCNzlgnWWDf42uLirzEp5Bpm
	 1duhm5x0EbQhf4+VBLS16W0/7Fs3iFLfJWr9IMW4gyWIju8uiSJXDTsTbSzIl4qDGpgv/
	 G4skOITIi+gJL63nhPvvITsJQh1ScbS/CncTsALjMOp//Ym+GYiz3EvoVWypYu08t3RbK
	 gC27pYZxMjUP99HDyxCGwf2oHwd4KgtQbQ4AojfvOkrS8ObpN6kmQAymqNA6eFcJIAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bkuWrAsL;
	arc=none smtp.remote-ip=95.215.58.62
Received: from mta1.migadu.com (out-62.mta1.migadu.com [95.215.58.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85D0606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 02:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C85D0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bkuWrAsL
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Vh+S+Hi8+tbAzn49GFfUJ9Z7of5jcB/QTswnYJedpm0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797215578; v=1; x=1797820378;
 b=bkuWrAsLXBvoiUCFHLbvSKRbiyt55/rT47xI9dH+auv+Q6dlDLfLS53Hf1Wcq5u8ZawyNhFa
 E8ANgGjI99UU1gjIwzu9Jp4Qq4Y5ouIoW0R+Ksdf8mcxLkFHmFniDcKL+YvK5yssi9mGQiUor2c
 Vc0XAfbBxIb1SARF0xh26rlw=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e156c16ba5560c5f;
	Mon, 14 Dec 2026 02:32:58 +0000
X-Mizu-Trace-ID: e156c16ba5560c5f
X-Migadu-Flow: FLOW_OUT
Message-ID: <54775e0b-f3f1-435e-b951-343b07bbe915@linux.dev>
Date: Mon, 14 Dec 2026 10:32:51 +0800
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
Subject: Re: [PATCH v1 net 1/2] tcp: Don't allow changing l3mdev between
 bind() and listen().
To: Kuniyuki Iwashima <kuniyu@google.com>, Eric Dumazet
 <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Joanne Koong <joannelkoong@gmail.com>,
 Robert Shearman <rshearma@vyatta.att-mail.com>,
 Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org,
 syzbot+9e2979f57ea95c9dd682@syzkaller.appspotmail.com
References: <20261209114629.3120399-1-kuniyu@google.com>
 <20261209114629.3120399-2-kuniyu@google.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261209114629.3120399-2-kuniyu@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/9/26 7:45 PM, Kuniyuki Iwashima wrote:
> syzbot reported the splat below. [0]
> 
> This can be triggered if SO_BINDTODEVICE or SO_BINDTOIFINDEX
> is changed between bind() and listen().
> 
>   import os
>   from socket import *
>   s = socket()
>   s.bind(('', 0))
>   os.system('ip link add vrf1 type vrf table 1')
>   s.setsockopt(SOL_SOCKET, SO_BINDTODEVICE, b'vrf1')
>   s.listen()
>   [  214.449820] WARNING: net/ipv4/inet_connection_sock.c:579 at inet_csk_get_port+0x7dc/0x7f0, CPU#55: python3/1118
> 
> Also, the same warning can be triggered in two other ways by
> changing the effective l3mdev between bind() and listen():
> 
>   by changing master:
> 
>   os.system('ip link add dummy0 type dummy')
>   os.system('ip link add vrf1 type vrf table 1')
>   s = socket()
>   s.setsockopt(SOL_SOCKET, SO_BINDTODEVICE, b'dummy0')
>   s.bind(('', 0))
>   os.system('ip link set dummy0 master vrf1')
>   s.listen()
>   [  333.460375] WARNING: net/ipv4/inet_connection_sock.c:590 at inet_csk_get_port+0x10da/0x1440, CPU#14: python3/1113
> 
>   by changing net.ipv4.tcp_l3mdev_accept:
> 
>   os.system('ip link add vrf1 type vrf table 1')
>   os.system('sysctl -w net.ipv4.tcp_l3mdev_accept=0')
>   s = socket()
>   s.setsockopt(SOL_SOCKET, SO_BINDTODEVICE, b'vrf1')
>   s.bind(('', 0))
>   os.system('sysctl -w net.ipv4.tcp_l3mdev_accept=1')
>   s.listen()
>   [  281.368280] WARNING: net/ipv4/inet_connection_sock.c:590 at inet_csk_get_port+0x10da/0x1440, CPU#37: python3/975
> 
> So, this cannot be prevented by simply forbidding SO_BINDTODEVICE
> and SO_BINDTOIFINDEX after bind().
> 
> Once this happens, the newly allocated bhash/bhash2 buckets
> are leaked, the socket bypasses the conflict check, and
> reuseport grouping gets broken.
> 
> Since no one has hit this for 8 years, there is no such use cases.
> 
> Let's return an error in inet_csk_get_port() when the buggy
> l3mdev change happens.
> 
> [0]:
> inet_csk(sk)->icsk_bind_hash != tb
> WARNING: net/ipv4/inet_connection_sock.c:580 at inet_csk_get_port+0x14eb/0x1740 net/ipv4/inet_connection_sock.c:580, CPU#0: syz-executor329/5951
> Modules linked in:
> CPU: 0 UID: 0 PID: 5951 Comm: syz-executor329 Not tainted syzkaller #0 PREEMPT(full)
> Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 10/07/2026
> RIP: 0010:inet_csk_get_port+0x14eb/0x1740 net/ipv4/inet_connection_sock.c:580
> Code: fe ff ff e8 c7 29 7c f7 4c 8b 64 24 08 e9 01 f8 ff ff e8 b8 29 7c f7 c7 44 24 28 00 00 00 00 e9 c1 fb ff ff e8 a6 29 7c f7 90 <0f> 0b 90 e9 8a fc ff ff e8 98 29 7c f7 90 0f 0b 90 e9 a7 fc ff ff
> RSP: 0018:ffffc9000351fc10 EFLAGS: 00010293
> RAX: ffffffff8a4be6da RBX: ffff88807715ae00 RCX: ffff8880286f8000
> RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
> RBP: ffffc900018184a8 R08: ffffffff8a4bf580 R09: 0000000000000000
> R10: ffff88807715ae00 R11: fffffbfff22f4e90 R12: 1ffff1100f039286
> R13: dffffc0000000000 R14: ffff8880781c8d00 R15: ffff8880781c9430
> FS:  0000555577589400(0000) GS:ffff888123abf000(0000) knlGS:0000000000000000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 00007ffea795aedc CR3: 000000007a876000 CR4: 00000000003526f0
> Call Trace:
>  <TASK>
>  inet_csk_listen_start+0x17c/0x380 net/ipv4/inet_connection_sock.c:1358
>  __inet_listen_sk+0x2d3/0x5c0 net/ipv4/af_inet.c:225
>  inet_listen+0xa5/0x110 net/ipv4/af_inet.c:247
>  __sys_listen_socket net/socket.c:1999 [inline]
>  __sys_listen net/socket.c:2014 [inline]
>  __do_sys_listen net/socket.c:2019 [inline]
>  __se_sys_listen net/socket.c:2017 [inline]
>  __x64_sys_listen+0x1c7/0x240 net/socket.c:2017
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x166/0x520 arch/x86/entry/syscall_64.c:84
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7f978c41ca97
> Code: 73 01 c3 48 c7 c1 d8 ff ff ff f7 d8 64 89 01 48 83 c8 ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 b8 32 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 d8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007ffea795c108 EFLAGS: 00000202 ORIG_RAX: 0000000000000032
> RAX: ffffffffffffffda RBX: 0000000000000003 RCX: 00007f978c41ca97
> RDX: 0000000000000000 RSI: 0000000000000003 RDI: 0000000000000003
> RBP: 00007f978c479224 R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000202 R12: 00007ffea795c160
> R13: 0000000000000002 R14: 00007f978c479240 R15: 0000000000000002
>  </TASK>
> 
> Fixes: 3c82a21f4320 ("net: allow binding socket in a VRF when there's an unbound socket")
> Reported-by: syzbot+9e2979f57ea95c9dd682@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/netdev/6b193e69.032c4f57.1554a0.0000.GAE@google.com/
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>


Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>

> ---
>  net/ipv4/inet_connection_sock.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
> index 1b4cd5a968a7..1404f2132e84 100644
> --- a/net/ipv4/inet_connection_sock.c
> +++ b/net/ipv4/inet_connection_sock.c
> @@ -522,6 +522,9 @@ int inet_csk_get_port(struct sock *sk, unsigned short snum)
>  	struct net *net = sock_net(sk);
>  
>  	l3mdev = inet_sk_bound_l3mdev(sk);
> +	if (inet_csk(sk)->icsk_bind_hash &&
> +	    inet_csk(sk)->icsk_bind_hash->l3mdev != l3mdev)
> +		return -EINVAL;
>  
>  	if (!port) {
>  		head = inet_csk_find_open_port(sk, &tb, &tb2, &head2, &port);

