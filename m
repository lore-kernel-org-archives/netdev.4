Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934120;
	b=phh2cBoAa7Fphzb9kiaHxyJwgysdlxlyRs1kUI4mk9DqsjDBTtqRUhCqygzv7MflITkn
	 tyJztplQjwLJQwLz/IOjSZYQJhcJF8KOqulckjN07KgZ6eLvJ6WaWYZvm+KCjSkIJvJI3
	 P+FbM1qwQDcLXDoUi6ho6hTvu+MRIkDjR2iHdjBQHDtEmwfwQgPmhaYEc8tI5H2sI5i7s
	 wElch3SvqAPIPqlGp9RnqZkOLoTbmljFeZJMvD2S+e/xb7fBF6cj4P+3ASD579zCBbLnK
	 yOjKXDii0upTd34Z4HKG2IWtmUsPO/WWz5JfQjVYfxK2GPTo3a5jUn1veNyOjrAUKvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=LvQ01nmGT6jIdzWDuZZIfvz0BQl2ZzLdNiVHCMgSPGc=;
	b=ZRWfIQkHQvqAEpk2iHVVSSRPbvaJIgNvXECrkEI35Fapo7sAvg6qtjy0jRmGMe2Qeqao
	 i2JOpEXpScN/DwjyWq1lbS2s96ExTJjMHBzKnvGx/MlfcfFZbSzBtccWZCaYU0gMDEDMV
	 6C32BHuoXXulanamPhqHhDmz8jVvQftoxXtyb2/RGns7XgDj3KYW1oWEvffanPzmZpyph
	 IscRdbXPTYJtJ329eAauH9iyn/GfX9J5zdA/xNJUrICquJ2o3GfAFIHFykPXoX9ILWWzk
	 LApI/3aKokXYGbfjmNsO/8ASVNxDTlzFE4KoV2xgzMZ0V//HnuM8DhTWWHrAbxdj0fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k8D2KsaY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F86D606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F86D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k8D2KsaY
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so350a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:21:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796934118; cv=none;
        d=google.com; s=arc-20260327;
        b=DzliSHIgWpEIS53SXl9EbLCDOfg3lLbKGLWzuPNED7ZgnH46oxijPbLzcLkSqOXCyl
         sQidPGKii5fadFZczta1LWqBwfrMXRb505KH0nofRDfrOSorTfVhFqvolkdTZINj6Uey
         bOPj6pwA9o5o8s0P0WBrDK4H2fbkK2X9TL6qqM+DcJV1IZBt+nKfAw7qryTLOZl9Kstn
         O2RNcCDyI5g4y3Q8SOYxQj8jaXQyx7Sl35FTjNc1zIcftx6T+3I78Rh9fBAN8/3+Hi6L
         pdfg3ERO0oCUSiRm8RYC1c56mKQ5jxPIefvwPIJbdl267pf/SetaHpuKXdwi7jMc/ZmL
         vefg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LvQ01nmGT6jIdzWDuZZIfvz0BQl2ZzLdNiVHCMgSPGc=;
        fh=yFCUxzMIvTkcpnw81la0sOxX9rTFivUFLVZSNrdmZ08=;
        b=gvb5GIWClroLeAi3rb3B2X3b8Tjs44J/FbEB7uQ+xBD+X47Kz82RwBiQHeCVBQRdK/
         APLtemoLl6toZG41lMKxxNt2mhujw6EmhQyVP5kFyUS1GcfIeeUmA5fgzNrde/4pp3jl
         DdxXlzg94XisOtC+4QQERSPI/BXHeN7biH3PlKynWJD/6bD5kCFZUGOycos2ce2uf7kZ
         5txGwTePhJBaxOiAofVcZTPoZVpO6MG6zzVaTEbKjqFsJxC1IYbqlqkbOn4/fQUh0tyN
         FhrLIKiUZi0N3jilhYMg7fmFQ1Fk3MPilByDyZ6I7JjENPXZzattZ7cHIWBmEnFMn60j
         0yKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796934118; x=1797538918; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LvQ01nmGT6jIdzWDuZZIfvz0BQl2ZzLdNiVHCMgSPGc=;
        b=k8D2KsaYx4oHr46R02T8Geyce6PJE4svqV6mINLWzedcSIQjcEoBiVLTropZVKmFPa
         aVkN6XleR0W/q6BctDXcDYW18tijo2yGDpj8gunlhSTlx2nVszr20ZWVuwEDA0Is4JQE
         zp8y0HG9iYeK55UN3chsYUlKMhit+XpL+AhQpRrQZzl48AK4jk6OkNpY4uGlN4LbFCUL
         ev5cNYqWQ4qtvL46RfC8J1aBkxxAvJgBdwSM3PH3THaL9OGzyLSaZK4sbj7GNvHcF2OR
         55lmQvnPqmUS4Vrj/qDzVOQpfROZqlMTh61drvs02F45Zdfyn8FrvJIYGy3tztNQllqp
         ipjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934118; x=1797538918;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LvQ01nmGT6jIdzWDuZZIfvz0BQl2ZzLdNiVHCMgSPGc=;
        b=gfElOTouh7NFmV+zSxKGBeyDbVpMIY6jLwSoBdsGRGOtLhDNMa1k3vt9SgjbNxx8c0
         mPc+KO6FjVf0E24xjMDof2x5W44gaA8UoqOrGWkGOp0W//hRbK93BcPbRDQXbktf+kTp
         xzfchjAlJ0yAc70vJW2i8jK4Nb9OxpiI9HgHiwhbELctVWaR7iJMx4K+hR+LZBOz/YWC
         ONYTDckZPWFbKvPBkhjOP23tvHTYcAR9FgIL5aNPDPRaa71TmGi8vQCAgyhyviSwpFHr
         gxp3E2Wv5gRfazgdMTdqqD7hrYkbNxHrspXyBeG8CYARuQiIbUwKMxqD6gc0bHveTOol
         0F0A==
X-Gm-Message-State: AB4q+uHsE6jVLr8DyBpwVxI+kY9tZugF6XWkbyAvWCI5ULlkt7XSpjco
	6hUT7S3QJOboDy3cQeZ009AFOn6iEoHhiYYTvd6tHBjJA43Ie3dqbJ6sFGw6bculsXYsjXYqhiy
	2RqndUiXoLkBLe9ofDYLeBvInHzGScpgvcK7YYL+d
X-Gm-Gg: AZFdTZdfmv0p9c1O/h60fxxfsvQch5t8gjxTvUvYTjBqQW5u1ot6hZdIk2fMPZKIMT3
	qR+V4qcTOX6ByIPlzslqJlneb7vdqe1RJXK7VMgKP3b51lFGEVs8qcMZynN/JLcpdHpSwupWlWM
	P3hePNLreXNYVxxWb9ydxDLcfeQfiCUvIs85T5ANj60ht14U8QZl00KYEBDMaRXfhHJIUS4YvLm
	GDV43iaQPN53QaraAw64/c9YgvLXWLe+cD7GHdz1sdCryveB74kPFu0MpIYB9AT8zVSzmt4OrRe
	CM0zrHPOHAFiHdTOUswomxaw832DK95it73KbZAsuNobZFoPS/x7k+99SKVzX1iKmVsi/InA392
	v/Yvwwa0ZXzE9RYLaCQXRexKEzWjdXMiOlrFK5YnDGVhZW3ZX5I51yEvUnaWSleFHDZI1mZ4xLR
	Ivs/XpzbjIzMMYWqXSiCXu2iFkLFaShbKAL4qfCe40aDP5UhCiYXO0bFrevr13VDSj0jQX4A==
X-Received: by 2002:a05:6402:1d53:b0:6b9:de8f:cb86 with SMTP id
 4fb4d7f45d1cf-6c17719bb2bmr11705a12.16.1796934117593; Thu, 10 Dec 2026
 12:21:57 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <bae034d4eebf2238ad162f11b6a3a2f8afd8618c.1796769075.git.tavip@google.com>
In-Reply-To: <bae034d4eebf2238ad162f11b6a3a2f8afd8618c.1796769075.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 12:21:45 -0800
X-Gm-Features: Aa3M54rsNOmZx1Urla_RXMj70iXdvgpuL3PVnx1XUwDen8JQcI0hAzQy2pXU3mE
Message-ID: <CAHS8izO69373w4yb07+KBAq9_wo1XufzGYkz9zmVzDQ-o2HTPQ@mail.gmail.com>
Subject: Re: [PATCH net v3 3/8] net: gro: do not merge skbs with mismatched readability
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 7:07=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> skb_gro_receive() checks p->pp_recycle !=3D skb->pp_recycle before mergin=
g
> fragments or chaining skbs onto frag_list, but does not check whether
> skb_frags_readable(p) matches skb_frags_readable(skb). Likewise,
> skb_gro_receive_list() chains incoming skbs onto p's frag_list without
> checking readability parity.
>
> If readable and unreadable page_pool-backed segments of the same flow
> enter GRO together (for example via gro_cells_receive() or a driver
> sharing a NAPI instance across queues), GRO can splice unreadable
> net_iov fragments directly into a readable head skb (leaving
> p->unreadable clear while p holds net_iov frags) or chain an unreadable
> skb onto a readable head's frag_list. Subsequent CPU reads or
> linearization of the merged skb then dereference NULL page pointers.
>
> Reject GRO merges in skb_gro_receive() and skb_gro_receive_list() when
> skb_frags_readable(p) !=3D skb_frags_readable(skb), matching the existing
> pp_recycle mismatch handling so callers flush the held flow in order.
>
> This issue was identified during review of the unreadable net_iov fix
> series and verified with the accompanying net_test KUnit tests.
>
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Suggested-by: Mina Almasry <almasrymina@google.com>
> Signed-off-by: Octavian Purdila <tavip@google.com>
> Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
> ---
>  net/core/gro.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/net/core/gro.c b/net/core/gro.c
> index 9cbd79e99a61e..88e76c2c0d4d2 100644
> --- a/net/core/gro.c
> +++ b/net/core/gro.c
> @@ -109,6 +109,9 @@ int skb_gro_receive(struct sk_buff *p, struct sk_buff=
 *skb)
>         if (p->pp_recycle !=3D skb->pp_recycle)
>                 return -ETOOMANYREFS;
>
> +       if (skb_frags_readable(p) !=3D skb_frags_readable(skb))
> +               return -ETOOMANYREFS;
> +

This check is probably not good enough to guard against this bit:

```
    } else if (skb->head_frag) {
        ...
        skb_frag_fill_page_desc(frag, page, first_offset, first_size);
        memcpy(frag + 1, skbinfo->frags, sizeof(*frag) * skbinfo->nr_frags)=
;
```

We need todo something to avoid hitting that issue too, right?
Pre-existing I guess? But since you're fixing the mixing...

--=20
Thanks,
Mina
