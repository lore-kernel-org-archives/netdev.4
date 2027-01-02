Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897236;
	b=uhLsxRau4UQo3dNEfLFQXX+pF2CTMxuzQvbmXIDrndtN8iB1xx45Xb0vNEw0Z0/onQpE
	 E+8THMJQ9ovPDVCWM3vKXHzLEBHlAijY7aWCAlT5waMpos1vUcQmeILCdmisZqQ/DAeeA
	 gooHtHFAaz7+thGdrchbM28VKhKUnO8enbFJfrsynZ1W73cEEGXRYKi6bSr5kPUU0dQNm
	 jx0cdtpscZSFS/XEZGxS/THgloaHX6avx3i0MoP0bYNSAAcYbEilz8kqQVq1HfxNxqFJg
	 CW18oB98e3CXua0Uy7aUt7d/9rlmDz9CUbSafNSTRNLKz+tv+cVLfsGvaY3U5Y9VGtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897236;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=/1jZSPZ72s6w5PkXoqIjfiyno927pHzxcG+UGKiXL2k=;
	b=KGsz/mhuw8hPfDgaymzqYc8o0ZoScLby7jmnMH8fAoxL0AiSm4IpHrGim/XDjfBJtRfW
	 nY461O5yrK4XlaKb5k/RHciDPei9kthlFs+oeZiOXHOb5M4Udah+EWJrWH/YjW2CN7Gpg
	 w5qxc1pRssn/vK0sgcl5rfw8TNdp/mT3iHljR/S4SC6m0BUDF96We1KeWclJrDQYXhNlN
	 8Fom5J/KP8AXP4jeUvqvrq+xmPgNzi0lL+g9GDhrqH+EmSYJa7wjObcTboEOvYlyJhIHJ
	 MLnxXwae9a1Pz0iMP9m8L58FIeIzxvavJ3yti5e36fdSmR9sBV1+K3mUmA3gtBPalFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8sqTpa7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0FB606A684;
	Sat,  2 Jan 2027 13:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8sqTpa7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16C141F000C4;
	Sat,  2 Jan 2027 13:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798897236;
	bh=/1jZSPZ72s6w5PkXoqIjfiyno927pHzxcG+UGKiXL2k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=h8sqTpa7+XhfwxzC9+vVbtD5N4NAd5VsGpV2AK227zxhglHrL5bGqn4wUm3dWWgcB
	 RxIlAMZ3bA65VRj612rxoWpQJnvL73EBoUMH6CERQbaMTe1IplNRb/bsQ6wzXPaj6H
	 eI9N5SFrJeqsRbAwmXf02oywFNEy2tbw6kjHXzBbmk8mMK7W5DW65Ey26Df7ytY3sf
	 8UqX2eg142A/SrxXhaRK2otE1pV9wcLJ2UA7YJf8UWOIZgWkp0G/W+HEEZse8UWIvF
	 BvStbTPtuAaJXn9+ojHCG9YqcsxOYf/Redq/MjeKa3UoNuB++137sVceES6CSY0v7T
	 WpjgN3eoK+vYA==
Message-ID: <fbc20fd49be3d46d98e28e30e7afccc98566675a.camel@kernel.org>
Subject: Re: [PATCH v3 0/2] SUNRPC: Protect svcsock socket callbacks with RCU
From: Jeff Layton <jlayton@kernel.org>
To: Chuck Lever <cel@kernel.org>, Trond Myklebust <trondmy@kernel.org>, Anna
 Schumaker <anna@kernel.org>, Bin Luo <luob87709@gmail.com>
Cc: NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
 linux-nfs@vger.kernel.org, 	netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 02 Jan 2027 08:40:33 -0500
In-Reply-To: <20261231-intake-v3-0-c2bdf11f6013@kernel.org>
References: <20261231-intake-v3-0-c2bdf11f6013@kernel.org>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-31 at 16:25 -0500, Chuck Lever wrote:
> Bin Luo found that svcsock's socket callbacks can be run after
> svc_sock_free() has freed the svc_sock, and reproduced the
> use-after-free under KASAN. Since a solution here does not need
> to prevent concurrent socket callbacks, v2 of the series freed the
> svc_sock with kfree_rcu() and added a synchronize_rcu() to
> svc_destroy(), because a callback inside svc_xprt_enqueue() also
> reaches the svc_serv and a svc_pool.
>=20
> While reviewing Bin's patch, I found a few corner cases that need
> to be addressed before it can be applied, so I've modified the v2
> patch a bit.
>=20
> The new wait in svc_destroy() is in generic code, so svcrdma and
> backchannel-only services wait for a hazard that only the socket
> callbacks create.
>=20
> But it turns out that TCP invokes the callbacks of a connected
> socket with the socket lock held, so lock_sock() in
> svc_sock_detach() already excludes those calls. The callbacks that
> run without the socket lock belong to UDP sockets and TCP listeners.
>=20
> With v3, detaching a UDP socket or a TCP listener waits for a grace
> period after clearing sk_user_data (patch 2). No socket callback is
> running once the detach returns, so svc_sock_free() frees the
> svc_sock directly and svc_destroy() is left unchanged. Waiting on
> every socket close would put a service thread to sleep for a grace
> period each time it closes a connection, and lockd has only one
> thread.
>=20
> This costs one grace period for each UDP socket and TCP listener
> that is closed. On a kernel with KASAN and lockdep enabled, stopping
> NFSD with four socket listeners took between 50 and 100ms longer.
>=20
> svc_xprt_destroy_all() waits only for the transports on
> sv_permsocks and sv_tempsocks. Currently svc_age_temp_xprts() and
> svc_age_temp_xprts_now() unlink a transport before a service thread
> closes it, so shutdown can return while that close is still
> pending. I found the early unlink while auditing the close path.
>=20
> Bin's reported race did not reproduce unaided, so I used a kprobe to
> delay sock_def_readable() on the server port. With that delay, the
> base kernel reports the use-after-free in svc_data_ready() when a
> UDP listener is removed under a datagram flood, and when NFSD is
> stopped under UDP load. With v3 of this series applied, the same
> runs complete without a splat, and pynfs results are unchanged. A
> TCP listener under a connect flood did not reproduce the
> use-after-free on the base kernel, even with the delay.
>=20
> ---
> Changes in v3:
> - Add a patch that keeps aged transports on sv_tempsocks until closed.
> - Wait for a grace period when detaching a UDP socket or TCP listener.
> - Drop kfree_rcu() of the svc_sock and the wait in svc_destroy().
> - Rewrite the patch description; Bin Luo is now a co-developer.
> - Link to v2: https://lore.kernel.org/r/179851685818.406.5988451803327213=
506.sunrpc-svcsock-rcu-v2@b4
>=20
> Changes in v2:
> - Switch from sk_callback_lock to RCU (rcu_dereference_sk_user_data /
>   rcu_assign_sk_user_data / kfree_rcu) per Chuck Lever's suggestion to
>   avoid rwlock overhead on the TCP receive path and preserve callback
>   ordering (notably sk_owspace() before svc_xprt_enqueue() in
>   svc_write_space()).
> - Add synchronize_rcu() in svc_destroy() before freeing serv/sv_pools
>   to guard svc_udp_has_wspace() reading serv->sv_max_mesg during RCU
>   grace periods.
> - Drop svc_tcp_state_change() from the list of unlocked callers in the
>   commit message (all TCP sk_state_change callers hold the socket lock).
> - Update Fixes tag to 1da177e4c3f4 ("Linux-2.6.12-rc2") and document
>   how the issue was discovered.
> - Link to v1: https://lore.kernel.org/r/179845953719.383.1451016941007092=
5043.sunrpc-svcsock-callback-lock-v1@b4
>=20
> ---
> Chuck Lever (2):
>       SUNRPC: Keep aged transports on sv_tempsocks until they are closed
>       SUNRPC: Protect svcsock socket callbacks with RCU
>=20
>  net/sunrpc/svc_xprt.c | 11 ++----
>  net/sunrpc/svcsock.c  | 96 +++++++++++++++++++++++++++++----------------=
------
>  2 files changed, 56 insertions(+), 51 deletions(-)
> ---
> base-commit: 1c9cb9a08aea551c6a9bcd18808af955841c583c
> change-id: 20261230-intake-8caf7f1bce13
>=20
> Best regards,
> -- =20
> Chuck Lever <cel@kernel.org>


Reviewed-by: Jeff Layton <jlayton@kernel.org>
