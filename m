Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798794538;
	b=QKeQMKN9Ud0J6bKYAMI6R51xai5wtCSEH5AK2eXy6L+utdG3QwEwuDFGireazzfDFs5r
	 fV/Q3ZwMMduCA+3HJCy9T2QOnJNhC4JI05dK3HRpGkrcXsIgIOarlqORnBhUsThypGNGO
	 pjpnPFUIQ92V3UZq0mb5kJhLsl7xGfTPvEHK3CP2jhm+95k6AcsAVf9jKEm3Nfk7UXDSL
	 4Eb23R2ji6dzACRH4Xafwck6EN4FxookJ3trG9PVjAHxseCp2jVv6Z+fIrxnrSlqFvwZT
	 F3Y6+db18pSnBAMnUhLXmUTrY6ORmkeUPA8SCKTQzHT034JhC66k4Hma4/jaw4LQw2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798794538;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IH23mN3smkw0JKtXgE9XwiF31hlquYbQfKwh+xthGeg=;
	b=I69CGEmSLMOwfBC4kX1KrQhYkzEfcAEGgryd/rOvv3C6UqufT4ONDRhZ+aFKlUG7AWrh
	 MBCKRgTG2k/t/Udu5bAHmo5UR46rnJsog4Rk2wmtn1RMwwtfUt6dU278g+tNFHgJYAQ/d
	 EkYquEP9bzRrEZI/5fH+BqlXPVuSP7Wq01oVBhNWpNHcy34dgMs82XVofyqgKgoJhTz+3
	 xDFV3MceSjOegJejDZ+okrJH9rLfb+hS8tSDDsr+KWVreB9JpCBlrp7sluU5RK4GMQoIW
	 VTrqdL4M5EbGAzrmfPOhj7fR0rd32J2+SqG4OV/FrfVWu6MHSkw05O8pBngwtUk9EtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=keRHlIMY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9C8606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 09:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=keRHlIMY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 256DF1F000C4;
	Fri,  1 Jan 2027 09:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798794537;
	bh=IH23mN3smkw0JKtXgE9XwiF31hlquYbQfKwh+xthGeg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=keRHlIMY8DtnAxfQIYyApzp0AZrqFhH/D/VwIr/hKxIjJ/ATsC6L4ArepWvLoh4Ez
	 3rVkMCOJKndprU/WAUxODzBM9y44obR6KQlZ3sCHb49mrgD/hpvQtCQ83f6EqwpD/R
	 Pgfm01w4wtopdet9IRROItvynkYAP+asnGyDqYNk=
Date: Fri, 1 Jan 2027 09:37:11 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Fizan Ali <fizanali324926@gmail.com>
Cc: security@kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com
Subject: Re: [PATCH] net: inet: fix double sock_put() in
 inet_csk_complete_hashdance()
Message-ID: <2027010141-footwork-footage-9241@gregkh>
References: <CAJUJqErhiWShmHHjSs3o5=R1WJfeQsvRvfF1_i7hVPjts1DV6A@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJUJqErhiWShmHHjSs3o5=R1WJfeQsvRvfF1_i7hVPjts1DV6A@mail.gmail.com>

On Fri, Jan 01, 2027 at 01:30:21PM +0500, Fizan Ali wrote:
> There is a reference counting bug in inet_csk_complete_hashdance() that
> leads to use-after-free when the SO_REUSEPORT migration path fails.
> 
> When inet_csk_reqsk_queue_add() fails because the socket is not in
> TCP_LISTEN state, it internally calls inet_child_forget() which does
> sock_put(child) via inet_csk_destroy_sock(). Control then returns to
> inet_csk_complete_hashdance() and falls through to child_put which does
> another sock_put(child).
> 
> The same double sock_put occurs when inet_reqsk_clone() fails:
> inet_child_forget() is called explicitly, then goto child_put does
> sock_put(child) again.
> 
> inet_csk_listen_stop() handles the same situation correctly by doing
> sock_hold(child) before any code that might call inet_child_forget(),
> then sock_put(child) at the end to balance.
> 
> Fix by adding sock_hold(child) at the beginning of the own_req block
> in inet_csk_complete_hashdance(), matching the pattern used in
> inet_csk_listen_stop().
> 
> The bug was confirmed with KASAN showing slab-use-after-free in
> _raw_spin_unlock called from inet_csk_listen_stop, plus refcount_t
> underflow warnings. See evidence below.
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: Fizan Ali <fizanali324926@gmail.com>
> ---
>  net/ipv4/inet_connection_sock.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
> index abc123def456..789012abc345 100644
> --- a/net/ipv4/inet_connection_sock.c
> +++ b/net/ipv4/inet_connection_sock.c
> @@ -1050,6 +1050,13 @@ struct sock *inet_csk_complete_hashdance(struct
> sock *sk, struct sock *child,
>   struct request_sock *req, bool own_req)
>  {
>   if (own_req) {
> + /* Hold a reference on child before any code path that may
> + * call inet_child_forget() -> inet_csk_destroy_sock() which
> + * does sock_put(). This balances the sock_put() at child_put
> + * label below, matching the pattern in inet_csk_listen_stop().
> + */
> + sock_hold(child);
> +
>   inet_csk_reqsk_queue_drop(req->rsk_listener, req);
>   reqsk_queue_removed(&inet_csk(req->rsk_listener)->icsk_accept_queue, req);
> 

Patch is corrupted :(

Also, why cc: security@kernel.org for something you post in public?  No
need for us to get involved here, thanks.

greg k-h
