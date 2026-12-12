Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110343;
	b=EatuFMFlBzDZgXiSxPStCeeISuAZNjfqrDLAZEZSKkYDOA3GhykKa14hMNuEg1VWdZPk
	 Lw1yFstF+7nkZR2BHBhozC5053OcA+5WNUsetBnwzr2TpXEvcqhOZRRnkph8/IZ0z50Hw
	 0n7xUTmV4qKrTfRBSY8C0Tu0BhqUVdTeyG9YMSMM6vOUtnrY/ENUbpsDFaik+UCn6N9Ql
	 riDEE/CU9sy5H+e8/d+SpNgEi0UgMoaQ20moWovBfFg4NcMCkIOqY7Qk5CVHK6MyBeEso
	 P7HFY8vvdm7ca4Zh+uDaqQHIRuF8VDzSiF+e4AZxGBd0dgyLvovlF4l3ZGKzzw6UZXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110343;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=miLqA9D9w64RRecbcT7Z3BFkKSDTnLS9zhsY+qRruzw=;
	b=h124v+upysp4Wu8UvMzPW9dwpQLuFcASzfVdscESpdkCH/wsHRQLWd6ulYt2dTV3UF46
	 9oFIDyzbMxPPu8ZZWW/MOFX+YCpROIu9cY2pOvA03BTxSC6HuQjblFWJupQDrlqmHQXyy
	 wa9/MOzwxLgrXjvUQKQGQ+qEV8HBKdKoH8CknSD03vYjXdMEizGlHxdgnZpf8VDLYWeQb
	 /N6PJUzjOCsGWzeH5m7qBqMMmyFjnA7FTxRg3ykxrVNiucZAwVkrAoinDCC3c9uIP6gn9
	 d+PN8Hi4eM+02Je4voUOEh8idFq84His+b1szW/7grvTsmeLn2gGBkJ1DdnSTnDeJxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAXRPTu9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C83606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAXRPTu9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2A3D1F00936;
	Sat, 12 Dec 2026 21:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797110343;
	bh=miLqA9D9w64RRecbcT7Z3BFkKSDTnLS9zhsY+qRruzw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OAXRPTu9Dulc9lKVbT3aCG2xhWoTxLlvIb+FNky9FxdBEDA9d0U9IywaX2VSO4Bul
	 8eWTKS2LcRl35ZhYjGpalgmgJkxzBKoCA7A6jayxkQtsLakNvoh3PwTL9YZ5Fb1UXU
	 +/X31D9oVIsOypIKY7qy5axy+SHjbAKTG74Ra93u+KLDiAcGotWRRgtr2r6SOU68Us
	 ogCiBLxPTLYlePHHG0BVMR6t77kQPFaiUv2QkJqEhw/TAzEWQ0oBGq3HjxzeXLM+65
	 acUo6ZVZPW/DDeknVd9jQRiC2eVQRINTgP6n94SNg1o2xOnbCH4WYYaOG6xamIL17y
	 ikHw/WW77oXkg==
Subject: Re: [PATCH net v1] net: fix skb->unreadable propagation in
 skb_split() and skb_shift()
From: netdev-bot+sashiko@kernel.org
To: almasrymina@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 bsdhenrymartin@gmail.com, david@kernel.org, kaiyuanz@google.com,
 sdf@fomichev.me
Date: Sat, 12 Dec 2026 21:19:02 +0000
Message-ID: <179711034229.3136.9115964864373896957@kernel.org>
In-Reply-To: <20261211202342.2015074-1-almasrymina@google.com>
References: <20261211202342.2015074-1-almasrymina@google.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] skb_shift() (net/core/skbuff.c) still leaves the destination
  skb's unreadable flag wrong.

--

net: fix skb->unreadable propagation in skb_split() and skb_shift()

This patch fixes how skb->unreadable is maintained in skb_split() and
skb_shift() when fragments move between skbs. Once all frags have left
the source skb, its flag is now cleared. skb_split_no_header() now copies
the flag to skb1 only when at least one frag was moved.

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 8ac7ad1378a12..54bd8e1fea234 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c

[ ... ]

> @@ -4469,6 +4473,8 @@ int skb_shift(struct sk_buff *tgt, struct sk_buff *skb, int shiftlen)
>  	while (from < skb_shinfo(skb)->nr_frags)
>  		skb_shinfo(skb)->frags[to++] = skb_shinfo(skb)->frags[from++];
>  	skb_shinfo(skb)->nr_frags = to;
> +	if (!to && !skb_has_frag_list(skb))
> +		skb->unreadable = 0;

[Severity: Medium]
This fixes the source side of skb_shift(). Is tgt->unreadable still left
wrong on the destination side?

Earlier in skb_shift(), frags from skb are copied into tgt and then
committed:

net/core/skbuff.c:skb_shift() {
    ...
		if (todo >= skb_frag_size(fragfrom)) {
			*fragto = *fragfrom;
    ...
		} else {
			skb_frag_page_copy(fragto, fragfrom);
    ...
	/* Ready to "commit" this state change to tgt */
	skb_shinfo(tgt)->nr_frags = to;
    ...
}

Nothing in that path sets tgt->unreadable. If skb holds net_iov frags and
tgt is readable, tgt ends up holding net_iov frags while
skb_frags_readable(tgt) still returns true.

That conflicts with the documented meaning in include/linux/skbuff.h:

 *	@unreadable: indicates that at least 1 of the fragments in this skb is
 *		unreadable.

Helpers such as skb_copy_bits() and skb_checksum() would then treat tgt's
frags as host-readable pages.

The other frag-moving helpers already set the destination flag.
skb_zerocopy() does:

	if (i > 0 && from->unreadable)
		to->unreadable = 1;

skb_split_no_header() in this same patch does:

	if (k)
		skb1->unreadable = skb->unreadable;

The KUnit test netmem_ref_test_net_iov() in net/core/net_test.c reaches
this state. It calls skb_shift(copy, skb, 16) with a freshly allocated,
readable copy and an unreadable net_iov skb. Afterwards, copy holds a
net_iov frag with copy->unreadable == 0. The test only tears it down
safely because it zeroes skb_shinfo(copy)->nr_frags before consume_skb().

Current TCP callers (tcp_shift_skb_data(), tcp_grow_skb(),
tcp_retrans_try_collapse()) appear to be protected by
tcp_skb_can_collapse(), which requires:

		      skb_frags_readable(to) == skb_frags_readable(from));

That check is in the callers, though, not in skb_shift() itself.

The commit message says the patch makes skb->unreadable "accurately
tracks whether the remaining fragments in each skb are unreadable". Should
skb_shift() also set the flag on tgt, for example:

	if (skb->unreadable)
		tgt->unreadable = 1;

next to skb_shinfo(tgt)->nr_frags = to?

>  
>  onlymerged:
>  	/* Most likely the tgt won't ever need its checksum anymore, skb on

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211202342.2015074-1-almasrymina%40google.com
