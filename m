Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419487;
	b=LUQWcUDUtuVPpSNPba3x+B1DihQYnkHYRnPetV1g+88+c73bUbbv3/hKOkQjS6Qciq0k
	 Jc8doUWSAPGORi/L5BfJVVWPDKK8FPFe0CZxReE5fGaX3ur6ptwUugNPzWuZEgU6iMCin
	 e/OsIoudJHrndbgfCpGkcXQpcusbgiOP3j96GwsexZTzjFhoakotaS5mQ1uG+fzImQNkp
	 hc4x8eE6NMltrtSNi3qxUp++tqWgNgYB0DlJ16qgiglyGR2Tco+J5VuPfu7nVOeMKBIIR
	 LZ4XX9op5GBji03mxiSAUeIOlU4XKYqS1Zsa2wIL0wV5WikKt0xAWUt5fz78Mo6wzpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419487;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/QKSRGVaxyJbKcaYe6OMKze6f5Ug/dZ2sobOqXjAtnk=;
	b=dKV8BulDi8PQKnDgGAnh2u5RhM6k5tyj3OoblIrikvPARoM8M0w8qDq5RGTNbtquXDkx
	 xqrtSQBRWpc/dq8yG9qdRvOX1YR8MSmn7HS7x+sgObJQ0ymM8xKNYTjKvts8bTxvmwarx
	 +oxS+yS9OjbrCbXSssi1cQLDZYq4tnWGUWLBX4WfLfHLGiylkHVx0Zm9sYb6zXxFNvHqN
	 QCyLyHerBAaRWuynW91TFPYCd21oJsO+Ou2/R7VV9PQPoa/MWxstd4GXDlsc9+M5npnjN
	 R+oUtKcEPDyi7YOTIUom7grJGeE7a/hBmHBAdG2Gpp6P3kj2FK90pQleCVkrV7jWd8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5mjCFkm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93330606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5mjCFkm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 342401F00936
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419487;
	bh=/QKSRGVaxyJbKcaYe6OMKze6f5Ug/dZ2sobOqXjAtnk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=M5mjCFkminmM0i/d2UAudg7hDil9YsglWLMRgv3a3DqtFsVVeo83xgfJ6C9wLhjLH
	 OikQk7cZuE9e6IQn7P8rZx0txCv9r1bIjbP8pi4AQkCxh+A4OQldcbYkT3WVWlfbhT
	 ZVCV1xXV99yPMeSD85zRGmXokCMkHxOp6y0T8X+Y4GtRtGrmmoiVlDHWm/pxCu53rj
	 E2Nsl6/PSgmiJSSroVOstQBSEmPD7t9FrgYLSrPMhMyleJCoKhKjGyFCBMdN4wjlPo
	 dxHQuWLpE4m7cTia0siJI+EfIPdm450niV8S7x2MP2M+q2DMnWzijoaqxQtb5EQYLH
	 05SOz3g7Crj7w==
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-50a3033c316so186105fac.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:11:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEqBFFHojKp/YrVlAwR1T/ThlcuP3/oFssvsEuapHyMwPrKXyyhF6U/xUSxD9DtaMwdxPaggVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLRxLWS9wvENEQY6fEwbuO+LvXIsOeBckauC80mPZWprO44leL
	tg62bed5uZR56siBSjs6gFgeHHO8jUti6nJS1cPDeH3dvJpEHpQYCH5O5kwnr6mOYLHLRax6AKZ
	dv1j03bdLJZ3xzW4aZvA65j6tu53/hP0=
X-Received: by 2002:a05:6870:678b:b0:4fc:f70c:c4ad with SMTP id
 586e51a60fabf-508c548beb6mr2401808fac.30.1797419486585; Wed, 16 Dec 2026
 03:11:26 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com> <20261216072809.1914227-4-kuniyu@google.com>
In-Reply-To: <20261216072809.1914227-4-kuniyu@google.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 12:11:15 +0100
X-Gmail-Original-Message-ID: <CAL4Wiio_NcbqgkUPL9bjkMwOhTjJ7RfXfrbXNvq4ffkdhB8yug@mail.gmail.com>
X-Gm-Features: Aa3M54qPir8jQnqjaaSINnaeYAXvpv_m65YT7MGGhH7DDoy2Fhn7d1tKmQ85V-w
Message-ID: <CAL4Wiio_NcbqgkUPL9bjkMwOhTjJ7RfXfrbXNvq4ffkdhB8yug@mail.gmail.com>
Subject: Re: [PATCH v1 net-next 3/6] tcp: Forbid SO_BINDTODEVICE and
 SO_BINDTOIFINDEX for SO_REUSEPORT listener.
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Neal Cardwell <ncardwell@google.com>, "David S . Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 16 d=C3=A9c. 2026 =C3=A0 08:28, Kuniyuki Iwashima <kuniyu@google.co=
m> a =C3=A9crit :
>
> SO_BINDTODEVICE and SO_BINDTOIFINDEX can change sk->sk_bound_dev_if
> even on a SO_REUSEPORT listener.
>
> inet_reuseport_add_sock() groups listeners that have the same
> sk->sk_bound_dev_if, and reuseport_select_sock() distributes
> incoming packets across all listeners in the group.
>
> Since TCP does not implement sk->sk_prot->rehash(), changing
> sk->sk_bound_dev_if after listen() leaves the socket in the old
> group with a mismatched device.
>
> In addition, the following patches will assign a score to each
> reuseport group based on sk->sk_bound_dev_if and sort the groups
> in lhash2, which requires sk->sk_bound_dev_if to remain immutable
> while listening.
>
> Let's forbid changing sk->sk_bound_dev_if for SO_REUSEPORT
> listeners.
>
> As done for SO_REUSEPORT, we still allows setting the same ifindex.

Nit: s/we still allows/we still allow/

>
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> ---
>  net/core/sock.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/net/core/sock.c b/net/core/sock.c
> index 1d5dfdb911a2..26d69057886a 100644
> --- a/net/core/sock.c
> +++ b/net/core/sock.c
> @@ -645,6 +645,13 @@ static int sock_bindtoindex_locked(struct sock *sk, =
int ifindex)
>         if (ifindex < 0)
>                 return -EINVAL;
>
> +       if (ifindex =3D=3D sk->sk_bound_dev_if)
> +               return 0;

This early return applies to all protocols, and skips the
sk_dst_reset() we used to do when the same ifindex was set again.

Probably harmless, but this is a side effect outside of TCP that the
changelog does not mention. Either say so, or keep the early return
local to the TCP reuseport listener case.



> +
> +       if (sk_is_tcp(sk) && sk->sk_state =3D=3D TCP_LISTEN &&
> +           rcu_access_pointer(sk->sk_reuseport_cb))
> +               return -EBUSY;
> +
>         /* Paired with all READ_ONCE() done locklessly. */
>         WRITE_ONCE(sk->sk_bound_dev_if, ifindex);
>
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
