Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798362979;
	b=hwjC/2B/li6RpUaUxTN4cF7Fp18b6lG+GcRlV1bQ/K1Fn4CAn8p4FNOgjz7D6HhkWVIj
	 dUYa2fm1XNivDBJaiAWYhNlLW2wZQ9qZqW3QieXGWhegHUlkr+qIMjUZ523UEJLbuaMzf
	 dAh/oB+msyxvWX6iCHPwqo5ZxWokTZZlPjGNuHUINnkh5PU9DUuo+QTC7zPUdTce3aykK
	 xu2R9Ipf7Rw9eAplUNbGu88lyQMpxwCnZOIGgNGbJdoDboaumLeAMwJyhC7thpP1+DywH
	 0G08uzAcLJfsujbJQJY9vYgzG0H9CN0FSgCFYBnEZSCdpC3wy1+DQ5hvVnzw9dIvWwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798362979;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=d5tnEkRf69Rvh7yQxvPSJiKoYuxHoXwPdDbNYDUkl+k=;
	b=U2jTa9NsYSIH5+opHywd3eX+soPcBV4cfSZuzBMN90qTvA/ePhq4vPlK6qt8RdSdLi+A
	 /uwUGpykZS6MrNrxz2eyj+jlFrIDt7hTrZ8uNyKBQOnMJCq38ckRvXkbbg0Tm9486u0UG
	 Y8mdaF2uj5pHoSWwscQkqQgOBMwk3ypiW+gNP8OHqS/0rAjtLYn6W0K8X+rWf/7r2Qpwt
	 ZQRFZSaQinU9MhpfO6US1T/lfe9ikGBVlDzsHyK7B4OOFUagvafYpZaB93K+/IlJabvv+
	 SaWVVOTV7lqlEo1X3y9MNcfuwalASzAkU3v6gtVo8X4fiyeiuee18IXJiVBgoZISx+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5985a1N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC0A606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 09:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5985a1N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB1521F000DA;
	Sun, 27 Dec 2026 09:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798362979;
	bh=d5tnEkRf69Rvh7yQxvPSJiKoYuxHoXwPdDbNYDUkl+k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=f5985a1NgEqC+1ITrKMEHl9XIDZ3Ro5KSi5Vdq1e7x1dD0ZNc9OrlaR5E6WlMMouB
	 OD0HUqJTyqeV6BlmWzOCy3gWyPpsq3LkeVNtH6oB8gZl1LntxYzVWwtTzwhppyaXEn
	 uZeqAIAT5gqikshe9WsBBYFzDd5XMp4LTpjhag0a+oSKi7l+7Y+tkpdzUEwDWW8E1g
	 3BbR2QsafdoH3WHTRYXM5L7NqxOrPr+iDnn3e+Eq5K3eSU74nVzvUWS0Mu4ggrFMfz
	 jd9BN+AX7iIYlkZMkwp58nK10GgU6QDXUsBqh23C5yaTzchj4X7/iu8T/DpKdcdynk
	 3OwNM09VOnZ9g==
Subject: Re: [PATCH net] pptp: make the call id table per network namespace
From: netdev-bot+sashiko@kernel.org
To: soovwv@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org
Date: Sun, 27 Dec 2026 09:16:18 +0000
Message-ID: <179836297850.179043.12968554659420195602@kernel.org>
In-Reply-To: <20261223085511.72263-1-soovwv@gmail.com>
References: <20261223085511.72263-1-soovwv@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] pptp: kvzalloc_obj() rounds pptp_call_table up to 1 MiB
  order-8 kmalloc

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the call id
  bitmap searches in drivers/net/ppp/pptp.c use MAX_CALLID (65535) as an…

--

pptp: make the call id table per network namespace

This commit replaces the system-wide PPTP call id bitmap and socket array
with a per network namespace table that is allocated on the first bind() in
that namespace. The lookup, add and delete helpers now use the namespace of
the receiving device or of the socket. bind() can now also return -ENOMEM
when the table cannot be allocated.

> diff --git a/drivers/net/ppp/pptp.c b/drivers/net/ppp/pptp.c
> index a797a0606f6b4..937197864c304 100644
> --- a/drivers/net/ppp/pptp.c
> +++ b/drivers/net/ppp/pptp.c

[ ... ]

> @@ -41,8 +43,18 @@
>  
>  #define MAX_CALLID 65535
>  
> -static DECLARE_BITMAP(callid_bitmap, MAX_CALLID + 1);
> -static struct pppox_sock __rcu **callid_sock;
> +struct pptp_call_table {
> +	struct rcu_head rcu;
> +	DECLARE_BITMAP(bitmap, MAX_CALLID + 1);
> +	struct pppox_sock __rcu *sock[MAX_CALLID + 1];
> +};

[Severity: Medium]
Does this end up using about 1 MiB per namespace rather than the 520 KiB
mentioned in the commit message?

On 64-bit, struct pptp_call_table is 532496 bytes: 16 for the rcu_head,
8192 for the bitmap and 524288 for sock[]. That is just over 512 KiB, and
kvzalloc_obj() tries kmalloc before it falls back to vmalloc. With 4K
pages the call chain looks like this:

    add_chan()
        kvzalloc_obj()
            __kvmalloc_node_noprof()
                __do_kmalloc_node()
                    ___kmalloc_large_node()
                        order = get_order(532496)    <- order 8, 1 MiB

When an order-8 block is available, each namespace that binds a PPTP
socket holds 256 physically contiguous pages until it goes away, where
131 pages would be enough. Because of GFP_KERNEL_ACCOUNT, the caller's
memory cgroup is charged for the whole 1 MiB as well.

When no such block is available, kmalloc_gfp_adjust() has only cleared
__GFP_DIRECT_RECLAIM, so the attempt can still wake kswapd and kcompactd
for a contiguous range that the table does not need.

The old code allocated callid_sock once with vzalloc(), so it had neither
the rounding nor the high-order attempt.

Would it be better to allocate the table directly from vmalloc, for
example with __vmalloc() and GFP_KERNEL_ACCOUNT | __GFP_ZERO? The
existing kvfree() and kvfree_rcu() calls can free vmalloc memory too.
Alternatively, since most namespaces will only have a few PPTP sockets,
was a sparse structure such as an xarray considered instead of a full
65536 entry array?

[ ... ]

> @@ -69,16 +85,23 @@ static struct pppox_sock *lookup_chan(u16 call_id, __be32 s_addr)
>  	return sock;
>  }
>  
> -static int lookup_chan_dst(u16 call_id, __be32 d_addr)
> +static int lookup_chan_dst(struct net *net, u16 call_id, __be32 d_addr)
>  {

[ ... ]

>  	i = 1;
> -	for_each_set_bit_from(i, callid_bitmap, MAX_CALLID) {
> -		sock = rcu_dereference(callid_sock[i]);
> +	for_each_set_bit_from(i, t->bitmap, MAX_CALLID) {

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
lookup_chan_dst() in drivers/net/ppp/pptp.c miss a socket bound to call id
65535?

The size argument of for_each_set_bit_from() is an exclusive limit, so with
MAX_CALLID the scan stops before bit 65535. The bitmap and sock[] both have
MAX_CALLID + 1 entries, and add_chan() accepts an explicit bind() to 65535:

	} else if (test_bit(sa->call_id, t->bitmap)) {
		goto out;
	}

Within one namespace, would this sequence get past the duplicate check in
pptp_connect()?

    socket A: bind() with call_id 65535
    socket A: connect() to peer P, call id C
    socket B: bind() with any other call_id
    socket B: connect() to peer P, call id C
        pptp_connect()
            lookup_chan_dst()    <- never looks at A, returns 0

It looks like the second connect() succeeds here instead of returning
-EALREADY.

The automatic allocation in add_chan() has the same limit in both of its
searches:

	call_id = find_next_zero_bit(t->bitmap, MAX_CALLID,
				     pn->last_call_id + 1);
	if (call_id == MAX_CALLID) {
		call_id = find_next_zero_bit(t->bitmap, MAX_CALLID, 1);
		if (call_id == MAX_CALLID)
			goto out;
	}

Does that mean a bind() with call_id 0 returns -EBUSY when 65535 is the only
free id?

Could these searches use MAX_CALLID + 1 as the size, with the matching
end-of-range checks (including the return i < MAX_CALLID in
lookup_chan_dst()) updated in the same way?

> +		sock = rcu_dereference(t->sock[i]);
>  		if (!sock)
>  			continue;
>  		opt = &sock->proto.pptp;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223085511.72263-1-soovwv%40gmail.com
