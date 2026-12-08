Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712406;
	b=0eWuRSpRRJn/rrqvgZktkPR26IVgV0JcCQG5nLo95zMYhT/mKooRmMZ5aEcu9PTxpRX/
	 itln35YeiCsV6t+4epqIFt1/LY+LFZrytI0Hl+rduVD7ofMBaEuNvt/5colq9v6715zdl
	 gro8y9tCWahYCt9yVLyRRaQUUmzfObStLcogEKef9kWPj/UsIoSKeC+fdSXFbLkqh5s/h
	 mU1mwwLZRzZEzC8/fLtotJC5MaZIYqRrdZZYUA/QCzJ/GJinq7oRN8jli03r04eMXNlvZ
	 srzd5uJzACoyCX9pZ1ZVDkup8yEZGQHUDWLgwMy1QHYBmfYHzN1tPity1cnSGZmbxqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712406;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gYiayPC/VN45XamLfF75RscG6G16bCKwCofP1bDJpt0=;
	b=0jcRQVD/QLJ/1KZj7HkdWGfyvTvLftH36t1VaR/dv/o0T2+Zq7dNy9okHzNtuXcJFijq
	 X4apzlZiDI4ArTX1EKywV4jfQVcpRNeaLzOxsA18Y+cHEYa+1eOjLJCYhSOJmo2+Oi8B0
	 fdq7IA/5BX2kPsXixpNiUrmVw4tyWb1xfbu2GdtxB+OmHoEgN4SMsqUlVzrA9Bh4jdBjw
	 r+5xDUX/IJylplLBlpb78XOH2FWC3Ei7NjHkeE/qqOA3JJ3w2f5nmDLIZGKJV/l4dvr+c
	 t6wi+DidUdMGbZiEOve4mQ9QzGhVBc/qsOaaXXaNuRpxeblmDJjjAv6U4lpRKgRUOZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qz1AckI9;
	arc=none smtp.remote-ip=91.218.175.85
Received: from mta0.migadu.com (out-85.mta0.migadu.com [91.218.175.85])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BC1606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 06:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qz1AckI9
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=U55IHihIqtZ3fBKehlTvDQUtl3foR4vWgdSbg4BtfY4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796712403; v=1; x=1797317203;
 b=qz1AckI9zLgAirQ8o4YRqeY+fOnQePRQXCLiiAwqvwLMDG1Z2j1tHmDmZ4TmoG4d3Ct/EULC
 yI3O0KRjNl+H1I64os6WY4cSsmY3kmR8Ctuq3L7NW5sQ9ExdB5TLUuJdumuh8DH1j0iSDsevbiz
 jTnYxICk2ghfefM3wmPaoeew=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d008ff905ac8a715;
	Tue, 08 Dec 2026 06:46:43 +0000
X-Mizu-Trace-ID: d008ff905ac8a715
X-Migadu-Flow: FLOW_OUT
Message-ID: <2f95fbad-7e3e-4cf8-bd78-ceb875fd6991@linux.dev>
Date: Tue, 8 Dec 2026 15:46:29 +0900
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
Subject: Re: [PATCH net] udp: avoid creating duplicate reuseport groups
To: Altan Hacigumus <ahacigu.linux@gmail.com>
Cc: Simon Horman <horms@kernel.org>, Fred Chen <fred.cc@alibaba-inc.com>,
 Cambda Zhu <cambda@linux.alibaba.com>, Philo Lu <lulie@linux.alibaba.com>,
 Yubing Qiu <yubing.qiuyubing@alibaba-inc.com>, netdev@vger.kernel.org,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
References: <20261207220307.67956-1-ahacigu.linux@gmail.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261207220307.67956-1-ahacigu.linux@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026/12/8 at 7:03 Altan Hacigumus wrote:
> When a UDP socket bound to a specific address connects,
> udp_lib_hash4() calls reuseport_detach_sock(), removing it from its
> reuseport group. The socket remains in the port hash chain, though.
> 
> When another socket binds to the same address and port,
> udp_reuseport_add_sock() may find the detached socket first and create
> a new group instead of joining the existing one. Depending on the hash
> chain order, this can leave the new socket as the only receiver, while
> the existing group receives no traffic.
> 
> Prefer a matching socket that already belongs to a reuseport group. If
> there is none, fall back to the first matching socket, as before. IPv6
> sockets share this code and are fixed as well.
> 
> The lookup during bind() may now continue past connected sockets to
> find an existing group. The receive path is unchanged.
> 
> Found in a KVM test bed without error injection. After four SO_REUSEPORT
> sockets joined a group, a fifth socket was bound and connected, then a
> sixth socket was bound. The sixth one received all 4000 datagrams, while
> the original four received none. With the fix, traffic across the
> original four sockets and the last (sixth) are balanced.
> 
> Fixes: 78c91ae2c6de ("ipv4/udp: Add 4-tuple hash for connected socket")
> Signed-off-by: Altan Hacigumus <ahacigu.linux@gmail.com>
> ---
>   net/ipv4/udp.c | 17 ++++++++++++++---
>   1 file changed, 14 insertions(+), 3 deletions(-)
> 
> diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
> index d784faf939c3..e93a71a87799 100644
> --- a/net/ipv4/udp.c
> +++ b/net/ipv4/udp.c
> @@ -216,9 +216,9 @@ static int udp_lib_lport_inuse2(struct net *net, __u16 num,
>   
>   static int udp_reuseport_add_sock(struct sock *sk, struct udp_hslot *hslot)
>   {
> +	struct sock *sk2, *match = NULL;
>   	struct net *net = sock_net(sk);
>   	kuid_t uid = sk_uid(sk);
> -	struct sock *sk2;
>   
>   	sk_for_each(sk2, &hslot->head) {
>   		if (net_eq(sock_net(sk2), net) &&
> @@ -229,11 +229,22 @@ static int udp_reuseport_add_sock(struct sock *sk, struct udp_hslot *hslot)
>   		    (sk2->sk_bound_dev_if == sk->sk_bound_dev_if) &&
>   		    sk2->sk_reuseport && uid_eq(uid, sk_uid(sk2)) &&
>   		    inet_rcv_saddr_equal(sk, sk2, false)) {
> -			return reuseport_add_sock(sk, sk2,
> -						  inet_rcv_saddr_any(sk));
> +			/* Connected sockets have left their reuseport group.
> +			 * Prefer an existing group over creating a second one.
> +			 */
> +			if (rcu_access_pointer(sk2->sk_reuseport_cb)) {
> +				match = sk2;
> +				break;
> +			}
> +
> +			if (!match)
> +				match = sk2;

I wonder what happens if the only matching socket on hslot->head is a
connected one that udp_lib_hash4() already detached (udp_hashed4(sk2)
is true and sk2->sk_reuseport_cb is NULL).

With this fallback, reuseport_add_sock() calls reuseport_alloc(match, ...)
and puts that connected socket back into a new reuseport group (with
has_conns == 0).

Maybe I'm missing something, but shouldn't we skip udp_hashed4(sk2)
here instead? Unconnected sockets that enabled SO_REUSEPORT after
bind() would still hit the fallback.

>   		}
>   	}
>   
> +	if (match)
> +		return reuseport_add_sock(sk, match, inet_rcv_saddr_any(sk));
> +
>   	return reuseport_alloc(sk, inet_rcv_saddr_any(sk));
>   }
>   

