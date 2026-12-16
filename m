Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408688;
	b=h8gTPSGE9Ir9GsMTr/gsXG5IO1l4WdDzUwSQqmDwtChBvryl4slYAAzJ53PeIzgR5rcp
	 D/UvRwvzfL4NRD2x9gw2d7aNwLXlS/dkUX7xt2Av/5HnmWEqFQpEHLJBnLIDjq1E5WemF
	 B5FJ9c4zSf+2TxFJyNXQ6wkVR2M0KI05SoZy/lZ8ENJ/s4smgotNICHQ+F5Uo1pDvquio
	 /V+BMNHsbYNwDb3wCIeSfeUjgZVtUnNWXV5EffEN8SBqZQZhAJEBjAmrwzC/taVCC8QbX
	 /Z2zh5nOiJxzjYURjoExvNaRhvqcwdHj+yJoTM89a1P6P5nltGWFLfAbC5tCCyAbwYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408688;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KAVWbhmMlx4m0JRzFDd/eWr7LPula4fBSuNq2tmCg/k=;
	b=UZm/xL0RO3NMSWsf1alfMyjK2LAzNovVkXh5Nuf++uihELZEynBGsLbCYAQrqZT+XVQS
	 g00IsC65C+wavXENyGPiDusNwovSlDU2+j54EdC22FM4TmtLF6VFwOkw1BBjCkxPK83x5
	 FAM0nldnWlqyXm+wWeT0BDaTqwVOporBT4K4c+tjAa2SsaRJ7U5sSQ5dfRrW485FgFjL0
	 mGdEQaxbRDASCdlmKLMf7Nx8fdN7SZu3KJLeifkYv6WlGGDbor/UoPCp0PdfHioqGEer7
	 4x/uhnznGjEFFKb5WQoG8tLzlIuSlCRHt4aJu69JRfkDb9f7b2bsDJhze6EvKg7mqPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIgA2mfg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80626606A31F;
	Wed, 16 Dec 2026 08:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIgA2mfg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 431A91F01562;
	Wed, 16 Dec 2026 08:11:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408688;
	bh=KAVWbhmMlx4m0JRzFDd/eWr7LPula4fBSuNq2tmCg/k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jIgA2mfgScQYf7n5stpR5coivAttFJBEG/FMOAxWxEw83n+4ZF1N3sQdTAlKDQ+CA
	 YjKtGtTgB9kSobPyLLhhbUrJ11HCdBuyFoaN/OLIVuWFM+sySc2iUqxIOkAlSY7zRr
	 jQJzyB7m+/TaC3IZzuHs5ZMH3BykuPvpAxRW+4VI4gW0cMnE9NGVaUjjAJKvI4kjrJ
	 yaLOsfw4Vmr69rRcCpUpwMfriou6KC1zrW85QXdJOl3pRgoCELlMcvLIVb2iFZhutl
	 zFTu4TgyfwsIyoJYYcIAtc7njq0Vok3b8iw4jxd3o7FtCRGmS8LGP+rJdg+PLsDkJL
	 MvOeqcNIQ6zfw==
Message-ID: <3ef483e7-9403-4538-bcf2-a83e7a5678aa@kernel.org>
Date: Wed, 16 Dec 2026 09:11:22 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net-next v21 05/15] net: homa: create homa_peer.h and
 homa_peer.c
Content-Language: fr
To: John Ousterhout <ouster@cs.stanford.edu>
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com,
 horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org,
 bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
References: <20261215214635.67984-1-ouster@cs.stanford.edu>
 <20261215214635.67984-6-ouster@cs.stanford.edu>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261215214635.67984-6-ouster@cs.stanford.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi John,

On 15/12/2026 22:46, John Ousterhout wrote:
> Homa needs to keep a small amount of information for each peer that
> it has communicated with, including information about the peer itself
> plus routing information to communicate with that peer. These files define
> the peer-specific state and provide functions for storing and accessing it.

(...)

> diff --git a/net/homa/homa_peer.c b/net/homa/homa_peer.c
> new file mode 100644
> index 00000000000..3cab50e0a40
> --- /dev/null
> +++ b/net/homa/homa_peer.c
> @@ -0,0 +1,699 @@

(...)

> +/**
> + * homa_route_get() - Returns a homa_route object that can be
> + * used to communicate with a given host over a given socket. Indirectly
> + * provides access to a homa_peer object for @addr.
> + * @hsk:        Socket where the peer will be used.
> + * @addr:       Address of the desired host: IPv4 addresses are represented
> + *              as IPv4-mapped IPv6 addresses.
> + *
> + * Return:      The homa_route associated with @addr, or a negative
> + *              errno if an error occurred. On a successful return the
> + *              reference count will be incremented for the returned object.
> + *              The caller must eventually call homa_route_release to
> + *              release the reference.
> + */
> +struct homa_route *homa_route_get(struct homa_sock *hsk,
> +				  const struct in6_addr *addr)
> +{
> +	struct homa_peertab *peertab = hsk->homa->peertab;
> +	struct homa_route *route, *other;
> +	struct homa_route_key route_key;
> +	struct homa_peer *peer;
> +
> +	/* See if we already have a suitable route cached. */
> +	rcu_read_lock();
> +	homa_route_key_init(&route_key, hsk, addr);
> +	route = rhashtable_lookup(&peertab->route_ht, &route_key,
> +				  route_ht_params);
> +
> +	/* Note: if the refcount is zero below we don't have to remove
> +	 * the entry from the table: the fact that the reference count
> +	 * is zero means the entry has already been removed from the
> +	 * table.
> +	 */
> +	if (route && refcount_inc_not_zero(&route->refs)) {
> +		/* Make sure the route is still valid. */
> +		if (dst_check(rcu_dereference_protected(route->dst, 1),
> +			      route->dst_cookie)) {
> +			/* jiffies advances every few ms; an unconditional
> +			 * store here dirties the line ~1M times/s under load
> +			 * for no extra freshness.
> +			 */
> +			if (READ_ONCE(route->access_jiffies) != jiffies)
> +				WRITE_ONCE(route->access_jiffies, jiffies);
> +			rcu_read_unlock();
> +			return route;
> +		}
> +
> +		/* Drop the reference we just acquired above, then remove
> +		 * the entry from the table.
> +		 */
> +		homa_route_release(route);
> +		homa_route_remove(route, peertab);
> +	}
> +
> +	/* No existing entry, so we have to create a new one. Switch from
> +	 * RCU to real locking for this.
> +	 */
> +	rcu_read_unlock();
> +	route = homa_route_alloc(hsk, &route_key);
> +	if (IS_ERR(route))
> +		return route;
> +
> +	spin_lock_bh(&peertab->lock);
> +	peer = homa_peer_get(hsk, addr);
> +	if (IS_ERR(peer)) {
> +		spin_unlock_bh(&peertab->lock);
> +		homa_route_free(&route->rcu_head);
> +		route = ERR_PTR(PTR_ERR(peer));

FYI, the CI spot a coccicheck issue with this patch, at this line:

 net/homa/homa_peer.c:398:10-17: WARNING: ERR_CAST can be used with peer

See: https://netdev-ctrl.bots.linux.dev/build/cocci/results/956509/

pw-bot: cr

Cheers,
Matt
