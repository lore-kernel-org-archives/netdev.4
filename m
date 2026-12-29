Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798586906;
	b=uFlXVyhONUa96vM7S6B+uWG0zejOlAhuBzBPTWkOukuV9+FgRYChfdfHXHLIstA0uhKX
	 FWPOSYo2Rap0xd+jT1RZ4ybTCSpC/wSSa7i5+WWp8fl9Qwj0hMhgv7QWLaybgN+VLJxOs
	 7/eUwb2YqBvcXqygiVkV3A2uPPWYDMZOr224NpZkCEc50Jt3+RdB3LQ1Yegqt771jxoxT
	 yHB35P8Ggs0GAfcNtC2Vx+dLi1iADtzUZpFSWGuA86XIwQmkH4TYwnarP99nuLAk6XneT
	 Tx0vtWruJz2UR63CsP3BiyQgue6QQ9nVALvDwHPHm50hI0xxUjE4OtB2gxSEcp6Ktug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gf0Y0VPa/2V/9+ZfZv6WAtjLvj/3x1Ui4FDtZAl/tuw=;
	b=nXR6sIlmnEUzzbDVmOLuUANZ77CdHvaDMA9MLYEvL1tARuMK234fb10ubfdeRi+h6vVk
	 jm6RKlD1t13KtUdDlu8Ta/lyWj+8hTKcHlISj1HuSYD32q5BFthkNwkOj1e/+On5TgMLt
	 hK7FuOMVSJWKS9DR6hchct0hZTYOBMLCj8HfKAMXFfUZWq5H8Og1PF5hf81A+r4ZRVzlp
	 4gZjWzEuZLew4w/Fd4meXK7BwraJtDv0EsWK9+PTA2Eq+r8hWh3TdoqR+EeFTZG3YXJ87
	 MGz/toub0F0UD42puSdk+6E3YsQn3+LD6c7oQrLLO3KFgM78DiprXCTdOWOkmimmxjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQWfoZvq;
	arc=fail smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9153606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 23:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9153606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQWfoZvq
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f22973cad1so3313165b3a.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 15:28:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798586905; cv=none;
        d=google.com; s=arc-20260327;
        b=q//GU9HKOJNFWyPl5xIjx6T+zRFzD1QFdlp9XlEZIqTo3MK+eO5r4dmtVdxqQPYsSt
         xSYOu7KOoWmiBxgzgGBQF6GhbtnZTeTyz0TtIfEE/+w8jmfqSZ4yfQMjDQXgRkSExqDt
         0b8WqNMfrhY1VXyqA+NgJwPmGF0UVuL2BXVjsE8NG/shNQiIrpsZyH0J/P9TBwG+oHSg
         JydtSttxC+vzRU/DnqC+ZjD4ZB7hDWyyB2l1svR3EAO5Nid/oWo6AjOydot1n7x/F44U
         0Gg5suf/o1LklC4Jq6U9PjEc4MQMwhKqpoBOicIWESfFjrdv9tYREzYZAtd+HMU13Wb7
         be0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gf0Y0VPa/2V/9+ZfZv6WAtjLvj/3x1Ui4FDtZAl/tuw=;
        fh=7jAvV9XSmomFkLubxdAZctYkGDqnNz+P/TBU9lR1uSw=;
        b=qXUkFgu6D0VvbiVjhjHNA0TT3HtGS+TeoqUu7FInvhLhygFLe8Q2cjRlSFh6w/N5LT
         +jNePtRheAnAab/Zn44gghz9B6yVYYGxdgJ4yQcJMEbnGdGv/1S7vrWmf2n9RlxqAVJA
         jkKJPLgFyRFnffIEG/soqS8s3HiLRiJk4uyo/mfjlQNPg/RPMe9ekEm2HspFLPkf+GH4
         21CRxZGgJ+ZuSam01w8wlteH7MvUf4PBFkK1upMC44J51JdlDL0D8Uh97+DlELFb/8O4
         7lkdc76pefRWttvENn71zeEqmtW7SZKzK81/f/lX312o3VST351XbNzGy4ayTsigORDE
         /6xw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798586905; x=1799191705; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gf0Y0VPa/2V/9+ZfZv6WAtjLvj/3x1Ui4FDtZAl/tuw=;
        b=kQWfoZvqapjec2wS58us2rjMXx6eDAu8akprQfT+bTd1YTOrR138QzFyUnWkjakszP
         nNjLUbJiRYNe93sxU0zfnxfGulp6dDxCIwQnL49OgAZfuKZrfIYMF+UtVZ3r6zpx0H3S
         YVavG2VYyjIVoNvZF9N/G2tGjzXo/5RIAEZI+31qpHvQKvDb8HMJgv8iBlnn1/pg9CC7
         w/wPw1S+hzkvT0lJfNjRxy27rZDuvooXW3ck9hZKjRtqc8Ax0zbooYfP9B6h0v2ck6tf
         7kB8StIJZDAHsHrBKpInvrGzH3TpXfpewnmYMUnCgXoj/GGIpnRTRJsmzwwYxhZXrBJC
         w4cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586905; x=1799191705;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gf0Y0VPa/2V/9+ZfZv6WAtjLvj/3x1Ui4FDtZAl/tuw=;
        b=0DnOyFX6ooBu8pS7dPOScFIn/QB3wR4aP+bockOw1GayzPXdDeWsDFDxRCF68778Nj
         1BxLBQPY+655at5dnb3l4LfG5EfSyXECUQJry3JE42o0PQVmNsVzP0El31hTjmm1NdJH
         ftnOQdLSU9gFAFEFcO/DciR9Pqw2mpYlOmTHsWieP/em2RfQAjKf2+asjhyWiOFIq5jz
         3u3PfBKBX6LoN6Tnu7BOG9syyBBLZZL2uq/RKer3nW/hYHLRAXv8iy67RuGdOu4KUEc9
         JxGuZyRsdC88w6bAZYZNuGz3zhVaOBow1/kJgrTMC5UV6mX+0p/POba6hzBeCGXQM6v6
         sZEg==
X-Forwarded-Encrypted: i=1; AL+hErEe5PVzUqJ+KY0OovhaNTBLJ2kzX6RP3byj+XSJUc+MEw5ks+ayOkHQTzJlo5k5HAxW94FMT1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEegxU2Z2du7lw3J1ZYUSWyLtDEr5YOx13b8zOngc02E4JOJwCr
	nM51a0RY3oZg4yldkcKlAv/1I8PhdMY6LiYZOQciIQk+Y+SY3W4V8aaiNc+P4o6vjheWancSE+Y
	ZBPrE51m3gyhDpM6kCpTlVcx2XJTOdGY=
X-Gm-Gg: AZFdTZfvwEwpko6wwmtE1kuImNQz0PhG5ZDRCHjZTVCHq4DKC6PPPUnwAjeTshaaSeA
	UU5EK5d9EWGxvJmKQd6laDg3B1FsDM2a/lNYpVwHP1imD8isOlpKR5KAruYi5/ljwbi35yUZzUt
	YCUQbGCGzGFqwxH590d1J7ciPMqTwRDJbZR4ogrVvkc1iyaj+bWuUYSlbLyF853Mu0jlJJWHqhe
	46hAaYR3M5kWhInPQ/u65fB3cpHXCquKiU2iEqNT8i+JP6HP5XhI4TefjAYg6JwWp1Rx7BoGeYv
	gNSplrJ7ELw1hYv9S6MMnZ8qgydbrGaswwtV0p/fOSm54/7QPeX7eHespDX0796OZgzVENGqDYr
	cJ/y09+uLSYFdnJjOFBmOhd13SAy025G4rcPDX+651XMYWaKCKDCziwWyokfkh5QIAHIJqAxpCo
	dSL7sTMUQ4nL3ARi/LIMAgLJnmAn47H9Bmvu//JpC9peT3rNRlM8eitUWY
X-Received: by 2002:a05:6a00:84b:b0:8f2:44a1:ba5a with SMTP id
 d2e1a72fcca58-8f274dfbb34mr19793426b3a.50.1798586905169; Tue, 29 Dec 2026
 15:28:25 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223142343.974201-1-pointerliu@126.com>
In-Reply-To: <20261223142343.974201-1-pointerliu@126.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 29 Dec 2026 18:28:13 -0500
X-Gm-Features: Aa3M54p9fNUJduHYRYbDIxpt7cqqFTFoVyYcN4eNhyLp6WFrLvktFG2U6lB0Mh8
Message-ID: <CADvbK_cr-WeXJp62ZsFgiL5pLG=Ab-UP0iwh6bV1G7KvpTVPeA@mail.gmail.com>
Subject: Re: [PATCH net] sctp: pass af->sockaddr_len to sctp_add_bind_addr()
 for stack addresses
To: Zizhen Liu <pointerliu@126.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, MingXuan <omeux327@gmail.com>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 9:24=E2=80=AFAM Zizhen Liu <pointerliu@126.com> wro=
te:
>
> When adding an IPv4 address to an SCTP bind address list, callers should
> pass af->sockaddr_len to sctp_add_bind_addr() so that the trailing bytes
> beyond struct sockaddr_in in the kzalloc-allocated sctp_sockaddr_entry
> remain zeroed.
>
> Currently, union sctp_addr is 28 bytes (sizeof(struct sockaddr_in6)),
> whereas IPv4 address helpers only initialize the first 16 bytes
> (sizeof(struct sockaddr_in)). Three call sites populate a stack-backed
> union sctp_addr (directly or via sctp_init_addrs() in sctp_rcv()) and
> then pass sizeof(union sctp_addr) (28) to sctp_add_bind_addr():
>
>   - sctp_raw_to_bind_addrs() in net/sctp/bind_addr.c
>   - sctp_unpack_cookie() in net/sctp/sm_make_chunk.c
>   - sctp_send_asconf_add_ip() in net/sctp/socket.c
>
> This overwrites bytes [16..27] of addr->a with 12 bytes of uninitialized
> kernel stack memory, which inet_diag_msg_sctpladdrs_fill() copies out to
> unprivileged user space via NETLINK_SOCK_DIAG (INET_DIAG_LOCALS). The
> other sctp_add_bind_addr() callers either already pass af->sockaddr_len
> (sctp_do_bind()) or copy from existing kzalloc-backed sctp_sockaddr_entry
> lists, and asoc->peer.transport_addr_list (INET_DIAG_PEERS) already
> copies only af_specific->sockaddr_len in sctp_transport_init().
>
> Pass af->sockaddr_len at all three stack-backed call sites so trailing
> bytes in sctp_sockaddr_entry.a stay zero-initialized at the source.
>
> Fixes: 133800d1f028 ("sctp: fix copying more bytes than expected in sctp_=
add_bind_addr")
> Fixes: 8f840e47f190 ("sctp: add the sctp_diag.c file")
> Reported-by: MingXuan <omeux327@gmail.com>
> Closes: https://lore.kernel.org/netdev/20260730023309.21654-1-omeux327@gm=
ail.com/
> Suggested-by: Xin Long <lucien.xin@gmail.com>
> Cc: stable@kernel.org
> Signed-off-by: Zizhen Liu <pointerliu@126.com>
> ---
> Note: MingXuan <omeux327@gmail.com> previously proposed clearing the
> trailing bytes on the diag output side in v2:
>   https://lore.kernel.org/netdev/20260730023309.21654-1-omeux327@gmail.co=
m/
> This patch implements the producer-side fix suggested during review by
> Jakub Kicinski and Xin Long:
>   https://lore.kernel.org/netdev/CADvbK_f6qcqPj=3DYqFDfkgYzzw+wJp9k5fkH1j=
jgM6xn1rQggJw@mail.gmail.com/
>
>  net/sctp/bind_addr.c     | 2 +-
>  net/sctp/sm_make_chunk.c | 3 ++-
>  net/sctp/socket.c        | 2 +-
>  3 files changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/net/sctp/bind_addr.c b/net/sctp/bind_addr.c
> index 31737f144c7f..1b9bfac17816 100644
> --- a/net/sctp/bind_addr.c
> +++ b/net/sctp/bind_addr.c
> @@ -294,7 +294,7 @@ int sctp_raw_to_bind_addrs(struct sctp_bind_addr *bp,=
 __u8 *raw_addr_list,
>
>                 if (sctp_bind_addr_state(bp, &addr) !=3D -1)
>                         goto next;
> -               retval =3D sctp_add_bind_addr(bp, &addr, sizeof(addr),
> +               retval =3D sctp_add_bind_addr(bp, &addr, af->sockaddr_len=
,
>                                             SCTP_ADDR_SRC, gfp);
>                 if (retval)
>                         /* Can't finish building the list, clean up. */
> diff --git a/net/sctp/sm_make_chunk.c b/net/sctp/sm_make_chunk.c
> index 22207ac4de14..cf5b5d390ac4 100644
> --- a/net/sctp/sm_make_chunk.c
> +++ b/net/sctp/sm_make_chunk.c
> @@ -1882,8 +1882,9 @@ struct sctp_association *sctp_unpack_cookie(
>
>         /* Also, add the destination address. */
>         if (list_empty(&retval->base.bind_addr.address_list)) {
> +               af =3D sctp_get_af_specific(chunk->dest.sa.sa_family);
>                 sctp_add_bind_addr(&retval->base.bind_addr, &chunk->dest,
> -                                  sizeof(chunk->dest), SCTP_ADDR_SRC,
> +                                  af->sockaddr_len, SCTP_ADDR_SRC,
>                                    GFP_ATOMIC);
>         }
>
> diff --git a/net/sctp/socket.c b/net/sctp/socket.c
> index e97eb78e202f..8e2dbc46fbc0 100644
> --- a/net/sctp/socket.c
> +++ b/net/sctp/socket.c
> @@ -675,7 +675,7 @@ static int sctp_send_asconf_add_ip(struct sock       =
       *sk,
>                         af =3D sctp_get_af_specific(addr->v4.sin_family);
>                         memcpy(&saveaddr, addr, af->sockaddr_len);
>                         retval =3D sctp_add_bind_addr(bp, &saveaddr,
> -                                                   sizeof(saveaddr),
> +                                                   af->sockaddr_len,
>                                                     SCTP_ADDR_NEW, GFP_AT=
OMIC);
>                         addr_buf +=3D af->sockaddr_len;
>                 }
> --
> 2.43.0
>
>

Acked-by: Xin Long <lucien.xin@gmail.com>
