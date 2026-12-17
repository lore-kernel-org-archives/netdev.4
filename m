Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477878;
	b=OMAGjvPHDyyFWaUuJuokFPKCjHnN4Qd5jkD/Ni6XWAv70MPLo5nn5O5YeExay66zMqDR
	 62qGaZyBw0icJojcDf+T0gY+39CnxwCXFkrqprS2Ubnwkpq7yMqQaBiiGGLh0PkONWBZ0
	 Ys+YT08fMeCUvkyuivTWPhgiOOw4qsr8CwZTttuREfstkqm9rCGpn6uM3URtt4PhM3L/J
	 2EaLxEAMf+zDPgScLxeyaR+NZWKbvRQi/67saPQQ9HUFbYwDvsFMY2r4wvUTn+oOsDVQg
	 hHrIg0Ei0Tt8DGg1RRbGJ8YILVmMDl/c6IKbZhGXUG88lkBO7OokmHNPtbenwhgQHlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477878;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Nv6VfKXrBI64Vy5m7gxmtfBwC1ccIRSdg6fC1DAWz9s=;
	b=G3ZRSzm0Q6vJ+NF8o186PmfeHpsaDQQQX5IDXEptHkyib49n3HjEfOox2BsfAXuwqI3I
	 x9LBxd29M3nQag2qzjwfXSEUFAaaqG4DMSUsm+LmW624+A0hKVrg7SqPnhwQW/hjcBg/I
	 q99L9VbgTRVmE74iwsMEhZ0f7jitIr4FUUXUAJzIrLTyz+MZ42J3vTiwEchMdRUEQmMju
	 Vu0xwLgplMnxaw7vxnML9b5R9B340VVFLlQ7V6Enx562lCIV376UcrUKo7rQAvUbZy43J
	 b1GUKLPKLn/AqZJLSoV/DNwZYAkuu5AXvXWBqGF7AxnVxOKfjLjtlexzXlmQUXtEb0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/6Tt4o7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED47606A331
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/6Tt4o7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E7131F00936;
	Thu, 17 Dec 2026 03:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477878;
	bh=Nv6VfKXrBI64Vy5m7gxmtfBwC1ccIRSdg6fC1DAWz9s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=X/6Tt4o73OYGujoP0WiQ9nec//LkEJiQNzDh8XmY1usMy5jDAugkq9pgzlSOQPsba
	 BCuyeUu67jx1yEnX3J1GID5pIBr4Fa10uED9qaIDKIIjsAIPEOucVSPaIVoMmFJCjg
	 48wOUElzrse2gKXffIzqPBVWyaNrQDZfF48s7l7hPRsjvPPai4uKrTcYfZj/KpD7pR
	 y8pQh98/FAdwtvLRojrz2ZHFCBovfAgb4DtTenq+ck+kHCvp2l78rTv4qlpmj+N+XF
	 6YzOIxJUOSJL6ZeNDGfgMG3wZQDOZ+f7Cf2cfKkSoaQs0f5iNm7A0hf3HuGvRYWhpt
	 3LRW/K5jfgrEQ==
Subject: Re: [PATCH net-next v5 05/16] ipv4: raw: split IPv4 specific logic
 into raw_ipv4.c
From: netdev-bot+sashiko@kernel.org
To: fmancera@suse.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 ebiggers@kernel.org, ardb@kernel.org, t.fuechsel@gmx.de
Date: Thu, 17 Dec 2026 03:24:37 +0000
Message-ID: <179747787714.3147.17553478253208714504@kernel.org>
In-Reply-To: <20261213142444.4623-6-fmancera@suse.de>
References: <20261213142444.4623-6-fmancera@suse.de>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message does not cover everything the patch changes.
- [Low] The commit message says that "RAW socket IPv4 specific functions
  must be isolated from the generic RAW socket infrastructure, similar…

--

ipv4: raw: split IPv4 specific logic into raw_ipv4.c

This commit moves the IPv4 specific RAW socket functions (packet matching,
input/output processing, ICMP filtering and the AF_INET raw_prot
definition) from net/ipv4/raw.c into a new net/ipv4/raw_ipv4.c. The new
file is built only when CONFIG_IPV4 is enabled, which prepares for building
INET without IPv4.

> diff --git a/net/ipv4/raw.c b/net/ipv4/raw.c
> index f33a9dfc53099..e6d11f51a26ef 100644
> --- a/net/ipv4/raw.c
> +++ b/net/ipv4/raw.c

[ ... ]

> @@ -946,34 +111,6 @@ int raw_abort(struct sock *sk, int err)
>  	return 0;
>  }
>  
> -struct proto raw_prot = {
> -	.name		   = "RAW",

[ ... ]

> -	.diag_destroy	   = raw_abort,
> -};
> -
>  #ifdef CONFIG_PROC_FS
>  static struct sock *raw_get_first(struct seq_file *seq, int bucket)
>  {

[Severity: Low]

The commit message says IPv4 specific functions "must be isolated from the
generic RAW socket infrastructure, similar to how it is done for TCP".
Should the AF_INET-only /proc/net/raw code in this CONFIG_PROC_FS block
move to raw_ipv4.c as well?

raw.c is still obj-y. It keeps raw_sock_seq_show(), raw_seq_show(),
raw_seq_ops, raw_init_net(), raw_exit_net(), raw_net_ops, raw_proc_init()
and raw_proc_exit().

raw_sock_seq_show() prints the IPv4 inet_daddr and inet_rcv_saddr values.
raw_init_net() registers /proc/net/raw on top of raw_v4_hashinfo:

net/ipv4/raw.c:raw_init_net() {
	if (!proc_create_net_data("raw", 0444, net->proc_net, &raw_seq_ops,
			sizeof(struct raw_iter_state), &raw_v4_hashinfo))
	...
}

raw_proc_init() is only reached through the IPv4-only init path:

inet_init()
  if (IS_ENABLED(CONFIG_IPV4))
    inet4_late_init()
      ipv4_proc_init()
        raw_proc_init()

So once CONFIG_IPV4 can be disabled (via "ipv4: make CONFIG_IPV4 boolean"
later in the series), this code is still linked but never runs.
raw_proc_init() is non-static and declared in raw.h, so no unused-function
warning will show this.

For comparison, the TCP split moved only the protocol agnostic iterators
to tcp.c. tcp4_proc_init() stayed in the IPv4-only tcp_ipv4.c.

raw_seq_start(), raw_seq_next(), raw_seq_stop(), raw_hash_sk(),
raw_unhash_sk() and raw_abort() are shared with IPv6, so keeping them in
raw.c makes sense. Would the v4-only show and registration code fit better
in raw_ipv4.c?

> diff --git a/net/ipv4/raw_diag.c b/net/ipv4/raw_diag.c
> index 943e5998e0ad5..38a1e74af7cdd 100644
> --- a/net/ipv4/raw_diag.c
> +++ b/net/ipv4/raw_diag.c
> @@ -40,7 +40,8 @@ static bool raw_lookup(struct net *net, const struct sock *sk,
>  	struct inet_diag_req_raw *r = (void *)req;
>  
>  	if (r->sdiag_family == AF_INET)
> -		return raw_v4_match(net, sk, r->sdiag_raw_protocol,
> +		return IS_ENABLED(CONFIG_IPV4) &&
> +		       raw_v4_match(net, sk, r->sdiag_raw_protocol,
>  				    r->id.idiag_dst[0],
>  				    r->id.idiag_src[0],
>  				    r->id.idiag_if, 0);

[Severity: Low]

The commit message describes a move from raw.c to raw_ipv4.c plus a
Makefile update. It doesn't mention this functional change to raw_lookup()
in raw_diag.c. Could the commit message cover it?

This guard prevents the link error. However, raw_get_hashinfo() still
returns raw_v4_hashinfo for AF_INET requests:

net/ipv4/raw_diag.c:raw_get_hashinfo() {
	if (r->sdiag_family == AF_INET) {
		return &raw_v4_hashinfo;
	...
}

raw_hashinfo_init(&raw_v4_hashinfo) is only called from inet4_init(), so
with CONFIG_IPV4=n the table is never initialized. The table is in zeroed
.bss and is only walked under RCU, so nothing crashes. An AF_INET RAW
sock_diag dump on an IPv6-only kernel would return an empty result, and
dump_one/destroy would return -ENOENT. Userspace gets no error saying the
family is unsupported.

Is that the intended userspace behaviour? If so, can it be noted in the
commit message?

On the "move" description, several functions were restyled on their way
into raw_ipv4.c rather than copied verbatim:

  raw_err(): braces added around the if/else if, comment block reformatted
  raw_send_hdrinc(): flags&MSG_PROBE changed to flags & MSG_PROBE
  raw_getfrag(): the csum_block_add() call rewrapped
  raw_sendmsg(): blank line added after DECLARE_SOCKADDR, braces added
                 around the hdrincl/else and err/else if branches
  raw_bind(): local declarations reordered

None of these appear to change behaviour. Could the commit message mention
them, or could the cleanups go into a separate patch so the move stays
verbatim?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213142444.4623-1-fmancera%40suse.de
