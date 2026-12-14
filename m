Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797264766;
	b=bbtGtaOIEDT3ipkrH6s5XvIqBvsyG89Og+wlPok4C2GI0l/WEIeaEbJwoRpgVHpFHNb8
	 B5k7bb7vGo6mN4L9r+lJRRmBBv/nmxocU9hSxEB6AWT5YG9CGd7Kk8DW6nC0TZ56jGMQb
	 ck6NXAJrN76OuytwaOFCxydhSwzVfaWfhR6nuMWQznmpMZ45FTYYQ30fhi+zUhY2bxBQp
	 2GehhmIlfgkwAXQlpGih8fewxuv2iZ6Q724VZAwL5jV5xFRrL3QQk/wIgJBA8tBmQdTyi
	 oEaVs2BLQ1/H3nMrGWLwQFpYZPeTXjjKFHfpr2vssA09ZTX1y9mpUd3cOypwnpGRtgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y1woXg0ifmqrEMI6NzljPDRMTFmZvEd90sQE2Gwx/Jw=;
	b=p+iWb2m2MX7456cDAz/+0qlWHr7O2Vr6bhtxuLfw5HGojwy7lwzFCVp8t5mkcUzYnFsk
	 KvuNnCOxR+cICFU4Io40UR0gvmVAbRqY6RUVW+FfJBg9ey0wEXV+eZX/dZyfG/+HWXgGQ
	 KwEwPNQuzVhGvW+liwqe9j4Eehcicr8nZievAC6m5oaTqBYETJGTCGLpZI+gnusgqggc6
	 e5CATYT6UGiK/n7twAzmjDQElqbrw2gKGK9JrUoOou/TGu8SeUgFABxXQhWwPn3Um9PU/
	 YW9pQPluThfGuqT80yMfkocV0i+N2GMcrMdWRGi9GPOandAzfGpUIQ03jYlqh3v+zrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAXoDCFk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C42D606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C42D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAXoDCFk
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e62bd929acso1517347b3a.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 08:12:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797264765; cv=none;
        d=google.com; s=arc-20260327;
        b=dJaCSrcwhxrb2GtyRo4Ilbwhxs37sV3a0unfp/GWxY++IOiB7DUeDaOzALZT6XacNN
         kEfAliK+KXN3/jX6dIIln+m7dcb4TRxi0zI7ykKWJhd16lzxcv16sehpDfVa5eGugnYw
         9lvsrmFYGAjmPAb5KIncs/GESIZXjWFtKqZ8DkGOKsrkQM/Y8LqoqPpKXqOXqRnh/JTz
         xtpzRBzrFWN9ATc5skW5YBhUPVRxApayExcFwncB/rIsIW78eGMa11fPeUjTjAPuPeeB
         Nkuvg89uVmK3MIN1FPFm5jysJ7DQrka4hIshHeUD9EFyVb28bTnre/Rp5CaYac+buewf
         j9JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y1woXg0ifmqrEMI6NzljPDRMTFmZvEd90sQE2Gwx/Jw=;
        fh=81q+AO8zrOwtSKWMJBac4uZVZLtv4LulxcnZBS3a93c=;
        b=NEv9f07+kTDZ6lvuryay03+L7VkypUBVt7S7Hn2mvrbWjFFxwSmhwY2mSKUlRJDYR9
         E9GnmZJyX8QzxTZ2ezhzKCdt7Zu2Gnwr+y8uyLN+x/3NBYy4n5NbVXuwXuxR8wg6frdj
         Q9sc5IAiFcGwnwHNmrnVZpZx98wLaG5qLL6GvwnvJ1xKoM0TrIbjHsBsvOaJB70YEKEl
         5Lgu7J4PE3HLH0wh2ftDZANyGCa2qwZ0gZfZKAf4poZE/IXfWSygJ+T6JfMgSCAoy0Fw
         hq1T/V1enVTa5jOZikeJJLVYoAE6RsdcNId/fesr+qcPYECv4vJCl8ahIKBYM/mLRHD5
         LRNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264765; x=1797869565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y1woXg0ifmqrEMI6NzljPDRMTFmZvEd90sQE2Gwx/Jw=;
        b=zAXoDCFkQuexh3zP/DLLXCn6tKU1Il2TS+N0CNru8jEtsSqbOra/uW0Wa+veE1Ot1D
         LPZOKl3l8W3yyuwZUWwTow79qdTes5JcRNbePJom9cw7+IkdHwk5JH0E4K7asIZM0+FE
         kw+WEgZVTRzM4SZ7S4+NejZIuAeg3AkMSQjx2oX+YksLEo9ZTMexUi9lmRPDG1XbRhn2
         RpXb3GuKC+dxLyku04FJQ56qv+YSbd8SX8l57YJ+1GwYDdNd696XoxyGZ5n1Bi2KbJya
         xqRBhaOTN6UdFmdbJhwiH4qVXL/LxbUGec4irOjjEjU3ww2azpEnRSm7XrVAY/Sff8Li
         Rj1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264765; x=1797869565;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1woXg0ifmqrEMI6NzljPDRMTFmZvEd90sQE2Gwx/Jw=;
        b=TuR9RmuZB/abNevz8QEThbGMk5LxESatzXXFMJ+0cCXv8z9mDsHBVmdf2LMNUWF5Lf
         Iy3F5I56zZaXjBvTkL4vh09TXUdpVXz5evug9U8lzcDc3Olqfxt4UL8x6awi182ghJay
         d6b441qtprl25C7yA9i/Q+SyBfRFe/ji2bRmQPhjKbZJj8Zj4AImYsC8EybryFABuw7j
         Hlvndkacno62/FY++4yGHq8a3Zn+pIwp0f32hY0LHtl840y7TLnGRG1WazkFsyDO+bhE
         IU5TMeHN02T0/lGfGQDjXfakG49fcFMt53P6Vvym7uNHN9LyK4ax6BW8+7BtofmuX4UF
         hV7w==
X-Forwarded-Encrypted: i=1; AL+hErHlCsKpZ3c/KY5TpJwFBhLASANTtlEnaeGOUN98cqKIlbdnpT9z9kY66gVC1IRZN2HJ/wV0Lb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+zRQnh454H1N45K5kbeK0/F3V8Q9UX8JXOxEWhGsQvSO93X9T
	pJucL9ZCtpk8DAFwU7GJWCVSFKHJ+90f9ol/q72cHa9LV+eYjZcCf790LmgLSWjoVzi49RxRX5O
	XhfE9MIJzygZhw+P860cN5KgGmmY3BQk=
X-Gm-Gg: AZFdTZcojN+D/AYQWtKwj6TtldOq/rItYQoKdOczFKQNAfk2Zrr4xy6sYROCxzs4Zzb
	qyAtf5gDxVQk2RE8pR683N5wRFg0GDAUV7vfbNTaH3hEkMPPXfcInSaGRomY5n6tADX6YzCmkV9
	B0bsr+JfCc6HOXQExFMaRW3231s8XiRmQLd6R1b/9XgwMaKN65idvv0KArEs2UExekN1CLuAzo4
	9nxSkBFaJt9C0+kE0Simfr/lYJzripxyufXIDxGnzKiwHzmcj/Uqm0k9EUdTWSadpCUB7gCYMtx
	Z+jHdRKXicStLyERpHMQH/ZaIP6RdSFIfycJh65EE3ZQN47RnmW6YIhxsojql7LoVa/5UCv4Imj
	42mN4L8meQo2INJRbDTTYbitbYzGMzvzKZZMa/G8FIMBCEedfe0hygAVLs6XE39QbNCaIkQRITY
	hW74VHvzYFcb2eKvX2hEpFCDLIrYs1jlLG1c1L
X-Received: by 2002:a05:6a00:8007:b0:8e1:5aff:bf02 with SMTP id
 d2e1a72fcca58-8e9e6fe020dmr5267436b3a.4.1797264764580; Mon, 14 Dec 2026
 08:12:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-ipv6-pmtu-no-neigh-confirm-v2-0-fff8fa689613@jamessawyer.co.uk>
 <20261214-ipv6-pmtu-no-neigh-confirm-v2-2-fff8fa689613@jamessawyer.co.uk>
In-Reply-To: <20261214-ipv6-pmtu-no-neigh-confirm-v2-2-fff8fa689613@jamessawyer.co.uk>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 14 Dec 2026 11:12:32 -0500
X-Gm-Features: Aa3M54qNOsZtXDsgRFg7x7tL5zuAMOQlOJMhASxzf1Ti33F5dPHXfSP2RV2eU9Y
Message-ID: <CADvbK_e1owygG6h44rs_VTHurygN+0pmv07LDmtk89o0Yk1B+A@mail.gmail.com>
Subject: Re: [PATCH net-next v2 2/2] quic: do not confirm the neighbour on
 ICMP PMTU updates
To: james@jamessawyer.co.uk
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	quic@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 6:09=E2=80=AFAM James Sawyer via B4 Relay
<devnull+james.jamessawyer.co.uk@kernel.org> wrote:
>
> From: James Sawyer <james@jamessawyer.co.uk>
>
> quic_packet_rcv_err_pmtu() passes confirm_neigh =3D true to
> dst->ops->update_pmtu() when PLPMTUD is off, which is the default
> (plpmtud_probe_interval 0). The ICMP error reaches it from
> quic_udp_err() after an address-only socket lookup and nothing else:
> there is no connection ID or packet number check, so the quoted packet
> can be forged by anyone who knows the 4-tuple. For IPv6 this confirms
> the next hop towards the quoted destination, the same problem as in
> ip6_update_pmtu() fixed by the previous patch, and it would undo that
> fix for QUIC sockets since udpv6_err() reaches the encap handler after
> ip6_update_pmtu(). IPv4 ignores confirm_neigh.
>
> In net-next this path is not reachable yet, because quic_bind() and
> quic_connect() still return -EOPNOTSUPP. With the posted "net:
> implement QUIC data path, socket APIs, and documentation" series
> applied, a connected client socket reaches it without a handshake. One
> forged Packet Too Big quoting that socket's 4-tuple then reset the
> confirmed age of the client's next hop to 1 s in 4 of 4 tries. With
> this patch it stayed unconfirmed in 4 of 4, and a Packet Too Big
> quoting a 4-tuple with no socket confirmed nothing on either kernel.
> The series is at
> https://lore.kernel.org/all/cover.1797120240.git.lucien.xin@gmail.com/
>

Since this issue is not urgent and cannot be reproduced at the moment, and
the second QUIC patch series will take some time to review, could you
create a PR at https://github.com/lxin/quic to track it?

Please hold off on posting it until the series has been applied.

Thanks!

> Pass false, as the tunnel and ICMP paths do.
>
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
> ---
>  net/quic/packet.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/net/quic/packet.c b/net/quic/packet.c
> index 919745d95440..c9e5fc514b47 100644
> --- a/net/quic/packet.c
> +++ b/net/quic/packet.c
> @@ -138,7 +138,7 @@ void quic_packet_rcv_err_pmtu(struct sock *sk)
>
>                 dst =3D __sk_dst_get(sk);
>                 if (dst) {
> -                       dst->ops->update_pmtu(dst, sk, NULL, info, true);
> +                       dst->ops->update_pmtu(dst, sk, NULL, info, false)=
;
>                         /* Invalidate cached dst. Next quic_packet_route(=
)
>                          * during transmission will pick up the updated M=
TU
>                          * from the newly created route exception and cal=
l
>
> --
> 2.56.0
>
>
