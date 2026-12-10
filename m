Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796932351;
	b=LApNMTPTRstubfAuVGF2+LhSDTwGpNZ2G8g1NS3pAIQxCAkjapFesuOoI0ZYpakePSF6
	 20qq5TRhUYk25s8oUTSOclr4HNScBrk+jUgy2h6teHosSORxAjNL3jX17ItlTkay3kNdf
	 uR+QmrG4a7DdOzTJYlzPNsA8acgGFI2tjXGDzHN7y3+aHCij4vtR/9NGxWHpaaK+hMg8Z
	 HcFqspH90g1G6jzNc1mxx14g2WjEUIyr43OsCs0UHwXOAJTQVfXCBucaJqzPyfH62kMbu
	 tCU9IIIjNchNHfJ2sc03SvH3DAZl/x+n6Z61JJ1sMSChizAgl2UsaSulmLnrTW1Ewow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
	b=hd57RDmOpItVBHf/rAzk2iqLsmOcLy7tvzG7UTo2WcNdlamfY6KDoPRpMpVzd1X3RxDJ
	 isrTMkXvyrcgz+EqsZ6PUSJbS362CDeUvBaSDK6762HozHXb/AfXqMjpBVxDnxWY5BXUi
	 cCVca6RrX6JQdf7EIoRhS7yo/KDn20Dnqnr+Dlc5E+JEKGd9Rid7ya7vKfho2+KM5gMbo
	 qS7b0mv5KvOato3TEZCD30bD4mIBLun8QPMhtCxVRFiQ/MNWNoWDhvydomr5njmmqPtEr
	 F+6WVFUTUYtV4Q25JYk5Ua+L0KgvUrg8PZEAqichwTuOvrb1noEPy5Ap0z5rRyH7PWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dEYQUn6K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76542606A32E
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76542606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dEYQUn6K
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so2230a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:52:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796932350; cv=none;
        d=google.com; s=arc-20260327;
        b=KnRyYQ3r7dB9VBdSR+O3tDOtJEMI9bp9bOYOYC5zGeCX/Iq6TULc2mAC4XNVn8T8SF
         wkPZXBNvcYXnnc2r/9SvctxHrlYOF61y53QmmOUCTEKzaB0uOmZv0M7ZexizPaynT8wj
         Qua4H/V8B+Goyt3KAtQgbTAxxQ6r+KSsiwgl+pjdZctUNqOnR0bj9vqysc+KqRb+gZvE
         Y0D2rEuGy4AgBZMkRDTeq21pz56Sw6n/h6eHQ3tZQJwmeA+JRIj/HmgQAn4dTRt3A0IA
         w4YmVszQNOjwNWbqrdaszp/x4Vmsv+d6GduO47NW5nc4GbQRgcEo8JRN/GzYLxbPCuse
         czpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
        fh=tOwDi6vjzBIauvLYXc3Bm/tcgqicB0/fiHbb6iteuXk=;
        b=hfPGEnPgFOLFZLTBY/cnIuScXn6N9jBcyVDXeDATMEKs4BxBBOT2E/zaLvwvPIG1mM
         cA8kiYnJjMwJJ6WMSzZAK4cFmp/zSJWeq7kqBUXsKGIjVoAn1jmiFVZIPPeQ8q65uPTA
         sXR6osg3UIVOTg166DlNQ2Vg0Z2LtIvR/gbWjXUN4vE4iGlcQc09FJBMMAfEHPHCfjeS
         LJIPO5bEczJ95OGlInk02lWa0ERvVmPC5F9nDTuWsai1hm46kRifYEcy5CD3qccjbyx0
         D0WyL0xcjewoa3RKF5WS4NtYFFcxaO7pQ+pPzyXFEKeFinGEMIu2BpTFeSBLKuFV9T3q
         NWOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796932350; x=1797537150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
        b=dEYQUn6K/p9qTw543/2dUj58bXRrLUsqt+aNHfMAX5lvwev+9oHz4rdnFsObA/H3hk
         r/is+j/+IHWi3+7//uCpvnEuOAAadnKxN9yc6fbmTDM7WQ2nsJsFiBzcqbyNZ6+kKg2a
         SOe7tTReqSOnZwwQCsZrwECjTwTcPms2i2cgcEhYxocDykM/a8zdftMF6I7EYu5epYBd
         fm7Zpe4+eqvNNti7MEgYrlSeTBeq7YjxMHZMzLJaX05qH9agX6SigSxcQV2rD7ZGJJdP
         8gNVHG6IbVCpTxiU2yF3ejJElcIRmUfBl3MdloXt6FSzaeQLk0McPeSjZDcXDMQ5oJ5v
         /Q5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932350; x=1797537150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
        b=tqpbB8ivBIrkzu7miIoOIZQsz2osaGpVJRJK79fiEC+aWwwCFzjyV4J+TJ8CJo/1Yi
         WHunGroXc7kw85B3frWj17wQDoSQTst5CB3MpFQcs1mKQvaBIxeUWlRmmNUPsGniuJUE
         BzAvfBt31qpvN5wlxL7wWQmqJevedsZzFFqlNZjfSlVg4PCqOtnsoHQ8QK1DpGLKqE/i
         t1fDWzDdMMlGGAQlPhO9w9RLryhLI2tP3vrzbfXisQC3+UcFzVLrsoKMrfhDX6uCj+jf
         lpkP0+DZjckhGmSaVaU6NejWPc/wWFDAtCkkvoOPDcCXgR7MEn4gFLLS9pJ8NnETm4PI
         krlg==
X-Forwarded-Encrypted: i=1; AL+hErGx02OUELjkuG4CuFQPfjGCjhaDB9il7O6IEBYv53qKKj5twU8+NCRbsMNuglYcOGs2qUcvdCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjQJhfaGvuZ/iy253NkTBsscvPS9cYNbJDdFMnnt0zQtuW2lTt
	1JC1/D7f8YfdmC4cjWhkDYtLZU3ZsZZkLQmAe4UxnkFW0XOUF4dEI7cABSn3zUtDmUNpVgpL5E0
	RSZdszNMkHm/duHTrky3c6uH+hKm/ohHo0+YKWdLL
X-Gm-Gg: AZFdTZcaa19ij4ZV/VKVBj0vPOKymbj4bqLaUIKS8g/RYJ4n93XJk9TkFQh5mEsf4F2
	t6dHabHIwvfZkqOBGUJPR3SdkTjeNX7iL6Z8dBSRTIyqrKVH+tU53y6fOxGdG4sKkQKiToWtace
	wRZc6Uh3iYePfRZqeppl5jFKt0ekm7rfyJQ1fJNc1qfhoeLIE207izedGoaOKKE1ciFwPbRmpT6
	Wi96X971spT4QDTdkcuqLdMNh8jpCPLkNEhRYetQrR30tj3xSmH82h0qxzgUGh8cCT79ntL8kOe
	BF6ySd1az79ek/MK5sULkep45Modq7LAkQFurNd3k/vtTrlth5RSQSgLqnKyf/F5Fagnbul5jZE
	ruVg+FhFROKqaum4zH706wgdp3N8aQGAo19RRhz000ITbfxrXRfGcihmzWvB1VXtgHz/gOtxQVD
	3d4fuSN9/Redu3b8xaapEPOOB/bzz+6GMF9ZlLgmNRFv4nMcWCuAR6DLGZQ1xsh8pZy0m8hg==
X-Received: by 2002:a05:6402:c1c8:b0:6bc:c257:9e6c with SMTP id
 4fb4d7f45d1cf-6c013ad409amr69422a12.28.1796932349319; Thu, 10 Dec 2026
 11:52:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-2-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-2-bjorn@kernel.org>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 11:52:17 -0800
X-Gm-Features: Aa3M54rea_C6i3cHYuKKnd_4C2CXc82YjJCrss9HPopC5MqWrvqutBCQyuRF_Lo
Message-ID: <CAHS8izMHSyiaxtvqz++x4QixJOuxz-nzmK34nq90=wXKQi59rA@mail.gmail.com>
Subject: Re: [PATCH net-next v2 01/15] xdp: Let memory providers expose
 net_iovs to XDP
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Donald Hunter <donald.hunter@gmail.com>, 
	Alexander Duyck <alexanderduyck@fb.com>, Saeed Mahameed <saeedm@nvidia.com>, 
	Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, netdev@vger.kernel.org, 
	bpf@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Wei <dw@davidwei.uk>, Tao Cui <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, "Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>, 
	linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:27=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
>
> Currently, the address helpers give NULL for net_iovs, so XDP cannot
> read them. The AF_XDP provider later in this series backs net_iovs
> with UMEM chunks that XDP must read. As for io_uring zcrx, these are
> user pages pinned with GUP, whose struct page fields mm owns, so they
> cannot be page_pool pages.
>
> Let a net_iov area offer an XDP view, an address per net_iov that XDP
> may read and write. Add xdp_netmem_address() and xdp_frag_address()
> for drivers and the BPF helpers. They give NULL for a net_iov without
> a view.
>
> The stack still treats every net_iov as unreadable, so other readers
> get NULL and fail closed. Such buffers must never become skb frags or
> xdp_frames.
>
> Providers still block native XDP and need header split until the next
> patch adds MP_XDP_ONLY.
>
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---
>
> Notes (v2changes):
>     Changes in v2:
>     - Rename from "xdp: Let memory providers offer XDP a view of their
>       net_iovs".
>     - Name the provider by what it does, AF_XDP with explicit chunk
>       return, and say that MP_XDP_ONLY comes with the next patch.
>     - Bring the comment on unreadable XDP frags up to date, as XDP reads
>       such frags through the view of their provider (Sashiko).
>
>  include/net/netmem.h |  8 ++++++++
>  include/net/xdp.h    | 47 +++++++++++++++++++++++++++++++++++++++++---
>  net/core/filter.c    |  8 ++++----
>  3 files changed, 56 insertions(+), 7 deletions(-)
>
> diff --git a/include/net/netmem.h b/include/net/netmem.h
> index fb693bc1702a..4cf4ee1cd55d 100644
> --- a/include/net/netmem.h
> +++ b/include/net/netmem.h
> @@ -104,6 +104,14 @@ struct net_iov_area {
>         /* Array of net_iovs for this area. */
>         struct net_iov *niovs;
>         size_t num_niovs;
> +       /* XDP view, see xdp_netmem_address(): XDP may read and write net=
_iov i
> +        * at xdp_vaddr + (i << xdp_shift), xdp_vsize bytes in all. NULL =
if the
> +        * provider offers none. The core and the stack take every net_io=
v as
> +        * unreadable either way.
> +        */
> +       void *xdp_vaddr;
> +       size_t xdp_vsize;
> +       unsigned int xdp_shift;
>  };
>

I have to say I don't entirely like this, and I don't understand how
this came to be in v2. In v1 jakub commented that readable net_iovs
shouldn't exist. I responded that maybe they should, and he didn't
respond. I'm not sure I convinced him.

But then this patchset comes with the really weird concept of a
net_iov that is only readable from xdp point of view. The rest of the
stack thinks its unreadable. The cover letter alludes to the design
being discussed offline. Was this discussed with Jakub and he's fine
with __this__? If so, why? net_iov_address() returns NULL but
xdp_net_iov_address() returns a readable address on the exact same
net-iov? Seems like a mess to me. Either it's not readable and
everywhere is not reading it, or it's readable and all the call sites
read it except for the ones that chose not to read it.

And net_iov_area s meant to be exactly a common struct between all mp
agnostic net-iov data. Putting xdp specific data there is not great.

If this was discussed off-list, it would be nice to do so on-list and
include me. I'm curious why this direction. net-iovs maintainence is
complicated enough, and I don't like the idea of these
sometimes-readable netiovs.

Also my naive understanding of XDP is that on XDP_PASS the frags will
be passed to the stack. Are you doing a copy or net-iov to mem
conversion? Or these become unreadable net-iovs on the stack and
things like csum and loopbacking will not work on them?


--=20
Thanks,
Mina
