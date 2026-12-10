Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796935940;
	b=dtm4X8+cuBbB0X5AniRQgZKXlnenDH+I4/wTHg5s9Gd6mr6ze1NpxXCVkiDkCmWwVkDn
	 zqsVqXPMohLtzQn9/jToHCH4pv128iGNi/EzNXfWYgFjuCbRcPqX/c+3haHe+eUmD6ZU3
	 wdtrVzn9YUIXwiKLn7QG3K/BIckGVznVvfKGBHSwLQocPbCFzkkbW7gDNbFunzXnO5Jpz
	 BgRcJ5A9d4AS3dfWIVBPsQz4D4y2El9hy3G1e2GcU358UELTcK9fx3fGmt+pvUFrJnG65
	 7GMMcUdLcgSsHj3tivzWCt5+r83q0C++ZMo1VIAlB32pviaaQ5lJNxxDEQh/D5Jkpxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rr9XW6tLI46ML/awEDQBPuWii8C01+Yb01JKZsN2OQc=;
	b=qiZJmcPEW838iGZ2Xm6rzHRrWcwcn/QcDK0+asOu+K43Qmjc8O4mUzmoW7XDYW+1GPS9
	 OJSjcZToqGw1TKSddA0XWfxsxeoqUKAeAm9uFhgLLlhgLI+MOU+GAgxml7OgyKwpB7qKy
	 QnvpxhF9y6Qbs/WHNPCaumVpPeJ6G0e4cmWSaGydtQSiS0vsyxNy6H2EsZgeI6ybRwHIX
	 CRCYq7AyrgGJBo0mIsh88ZTRK1oI7JeQDIJddEkMMJJLcyLsZqKifwZW3hUIxD5JOJTzh
	 ecprjOm/f8twbIysuKt4riZMvTX3QpI2AqoCdyRutRCKkR6yWsahFeg3rh9HhhM92hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gek2rzZA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635C6606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 635C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gek2rzZA
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so692a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:52:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796935939; cv=none;
        d=google.com; s=arc-20260327;
        b=ozNGs/gSdIseRa2ckahe6MBSyMR4To3gBS5X8E5fgDP0CSh2z3z25cS8cxBx4UyVeN
         cCMn2SerNoAYhYe3bYbaF/22k0DQ04itXaxVtMPFrdnDJDHFZEzMQn8PLHeYnFfvLe/U
         yCuMlCGRtZIPsWMgycnQXZLc/cXeFMZ2ore7VndCKeSOu8VZanfMuvf7npb/7KJg0T9/
         Pd8FTtXHvi7rJIfkQgpOMGdyhzzAKBfclVT49cl8Xi1Iyq59N1qxcz282uQBg3E+S02y
         JUy/zGxCf9usKi98gCO4oMY1VAyAqLbWZLlmfOZWLp13YuC4BqT5dwiX5Nur14mdqhQP
         fIXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rr9XW6tLI46ML/awEDQBPuWii8C01+Yb01JKZsN2OQc=;
        fh=yFCUxzMIvTkcpnw81la0sOxX9rTFivUFLVZSNrdmZ08=;
        b=jAezD9iUUt9oyjZZZ9epQjRzItTaZnjR6n4fQ22bXbVMC3bichxNYB13HkbXOFR/ob
         dYd3In+QghN55gQRrvjxpoMAP5GnwnTGOxY8b5U3dMgHfXOuXKnxOEKA0OXnpvZS+uze
         eHNOSj2DvGPSpFH0famPsjK6yd90lfM+lTyCz2PPi9hfMEkArt02rZ6D565BsGFKAZns
         uNsO19CpDreLs4L9DX5BVWsxV5zbh00c4YqqrtRE/riwMiZOKQcVium2BZFDo+qJPhIb
         LDHLo5YrPC4p3Nv/81uvEjcCBF8gxvXp0fbosRK5lXitv7FOamKU0C3s3fAc8nKcl/zQ
         sI/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796935939; x=1797540739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rr9XW6tLI46ML/awEDQBPuWii8C01+Yb01JKZsN2OQc=;
        b=gek2rzZAHnDedZjGChGjjrMAkB6pgOmVfNW6LAlKWRes5cvEYB/oDxthG0MxOqtsTj
         Yn0C7jrRldC9QFUDTd7qhn6ti7Fb6FNqJlD8QWg/1yY4T8L9R8Zms70pBItLMWKqiR0w
         xXlX+QZxpjj/hMK5FX8yeCT2Z3/FjbPdmZCpKGgdZxZqOMTevzClpYaIkY4ypRNE4EqZ
         bldgjqrPpQgJue6GatnH5jJoWzt6aYpslne1qAo+48yUPyjYMFkQZ73a/f95AzCgVzcw
         6qEmrf7VJEckqhEpDrcsV0ETpFl/uqdHEAdN7+VGUEd2y8YAtMPqSA88IdSpcKhr9R0O
         HIcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935939; x=1797540739;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rr9XW6tLI46ML/awEDQBPuWii8C01+Yb01JKZsN2OQc=;
        b=RFkRMbPUWlAj2KP2DdJ6dFa9lcIFbalKwXvu00lpfDzraQkG4RVOV6PBmlqEw1OGCG
         L+NOyXDYWK0sVVB9QD4Zq1ph7x1bCOvRLkv2fK0kz4NbolRD5YBP0iJ4Xn+JSsvmxBxa
         5s/rwz32mnwqq1EZmsUvdv7eBGYy4SJIgJtK1xm9hN63FvTdYOFSjLqgPsEnq5cg/ie7
         yf1eSYMFiNHzuHwVMr7drKsVW2dNf9iC7KyTMbabvQul1i5sA0duDAuXgXl/9rdHSIhZ
         s05d2dRnu+xu1NI8sajmMJKwAL1Bf8bQOUdsxHI6oPH/lMXxtrdVrwTheWP+08JIGbS0
         2Vyg==
X-Gm-Message-State: AB4q+uEe/gbGpShxFTer32IIAi2lYTc76EtP9eQqNJvfasBciEsNtrf5
	jqJ/XeV9FTaqAT8AWTzc4fxCmLZ2ow6dxjFMwH1VjYuTjxCe7MlZOzS0Pndh0ijpz11IS7TWLsg
	d7nzDTDGgEOn12ruKWnHoa0vx4asF+ldV0IRc+lPP
X-Gm-Gg: AZFdTZeVk1TUwo+G6iMHpKYDpPzl92kfRCwFD1UJBmFxtrFqoGm1Wi+Byb7JwRBL/bM
	21BEaLW005OJd8OCk7fjmetvAqii1Fym7UBK3jKdrKSvNpPEKbPoRD0v3EMFGEV0IQc2FUHCT3G
	JE322HNq2mR1nTYjZslOvBB+MfEyWZuNcX0b09dIfdsoBpl2SjT1WWihq4xtZxTEKHJg+VtdjkL
	ct59ZpwrJtahywy/rJMSwPzzanPLaCkkUdZSR2JtND8vFpHYMomyX9tAPvyXmdtyrnWqt6jcCup
	yxgDmawZixWBKOkOaNPI/gYuN/nMSFdK+Iqs+/O4C79H49ap/tin3DrgTNigspvKwmm40rtAB0r
	vhYKpeaNu0kS3wTFPu3Mi35T+ybCKgf/Ghd1P4kssAXdAvyP3NIEO3nkYHJAksMRZX/Jba1fBGp
	KyKAMtZ1YZSbsTWiZaW6R27W8u/s6fGNgVtgSeoFu738T2UzrGcXWZ3wdECFplt/Z/97NwPw==
X-Received: by 2002:a05:6402:f:b0:6bc:c273:dbf7 with SMTP id
 4fb4d7f45d1cf-6c01419213bmr68212a12.33.1796935938326; Thu, 10 Dec 2026
 12:52:18 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <f38ba057d5684bed667334d5880835d9f1335ad3.1796769075.git.tavip@google.com>
In-Reply-To: <f38ba057d5684bed667334d5880835d9f1335ad3.1796769075.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 12:52:06 -0800
X-Gm-Features: Aa3M54r9_ni9nFP643azKHxkiP5nETFFoIF0i598aOwGMv6DW3rgYp0TC2JHOLo
Message-ID: <CAHS8izNJY6_Z1XNc1+FYZZ2goNj7Vo1XA-EZREGS8tD1phbc0A@mail.gmail.com>
Subject: Re: [PATCH net v3 5/8] net: skbuff, skmsg, strparser: reject
 unreadable frags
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
> __skb_to_sgvec() and __skb_send_sock() assume paged fragments are
> CPU-accessible struct pages and pass skb_frag_page() to sg_set_page()
> and bvec_set_page().
>
> With queue-based devmem RX (NETDEV_CMD_BIND_RX + flow steering),
> unreadable net_iov skbs can reach these paths via kTLS TLS_RX or a BPF
> sockmap attached to the receiving socket:
>
> - kTLS TLS_RX calls skb_to_sgvec() via tls_decrypt_sg().
> - BPF_SK_SKB_VERDICT redirect panics in skb_splice_from_iter() via
>   __skb_send_sock().
> - BPF_SK_SKB_STREAM_PARSER hits skb_to_sgvec() and livelocks in
>   sk_psock_backlog(), which retries skb_linearize() on any negative
>   return.
> - strp_recv() maps mid-message pskb_pull() failures to -ENOMEM,
>   re-queuing indefinitely, and does not propagate skb->unreadable onto
>   head when chaining onto head->frag_list.
>
> Fix these paths as follows:
>
> - Return -EFAULT from __skb_to_sgvec() when the requested range touches
>   unreadable frags.
> - Pre-validate the requested range in __skb_send_sock() so no linear
>   prefix is sent before returning -EFAULT.
> - In sk_psock_skb_ingress_enqueue(), propagate non-EMSGSIZE errors and
>   return -EFAULT before linearizing an unreadable skb.
> - In strp_recv(), abort with -EFAULT when pskb_pull() fails on an
>   unreadable skb, and propagate head->unreadable across frag_list
>   appends.
>
> Found by code inspection while developing per-socket devmem RX. The
> sockmap crash and livelock were reproduced on netdevsim, and the
> underlying helpers are covered by the accompanying net_test KUnit tests.
>
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/core/skbuff.c         | 45 +++++++++++++++++++++++++++++++++++++--
>  net/core/skmsg.c          | 18 ++++++++++------
>  net/strparser/strparser.c |  6 ++++++
>  3 files changed, 61 insertions(+), 8 deletions(-)
>
> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index c854bfa850f35..0bcad36c437b3 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -3340,6 +3340,41 @@ static int sendmsg_unlocked(struct sock *sk, struc=
t msghdr *msg)
>         return sock_sendmsg(sock, msg);
>  }
>
> +static bool skb_send_sock_readable(const struct sk_buff *skb, int offset=
,
> +                                  int len)
> +{
> +       const struct sk_buff *head =3D skb;
> +
> +       if (likely(skb_frags_readable(skb)))
> +               return true;
> +
> +       while (len > 0) {
> +               int headlen =3D skb_headlen(skb);
> +               int pagelen =3D skb_pagelen(skb);
> +
> +               if (offset < pagelen) {
> +                       int slen =3D min(len, pagelen - offset);
> +
> +                       if (offset + slen > headlen &&
> +                           unlikely(!skb_frags_readable(skb)))
> +                               return false;
> +                       len -=3D slen;
> +                       offset =3D 0;
> +               } else {
> +                       offset -=3D pagelen;
> +               }
> +
> +               if (skb =3D=3D head)
> +                       skb =3D skb_shinfo(skb)->frag_list;
> +               else
> +                       skb =3D skb->next;
> +               if (!skb)
> +                       break;
> +       }
> +
> +       return true;
> +}
> +

Unfortunately similar comment to the previous patch. I don't think
it's good perf wise to do an skb->frag_list walk to determine
readability. It's pulling too many unneeded cachelines in the fast
path AFAIU.

skb->unreadable exists even hough we could have walked
skb_shinfo->frags because these checks are usually in the fast path.

AFAICT we need to design something here. AFAIU, if readability varies
between skb and skb->frag_list member, that means that flow steering
was reconfigured mid-skb? If so, we could call that an invalid use
case, and drop ip frags such that skb->unreadable represents all the
skbs in skb->frag_list. That's one design. We could think of others,
but I don't think we can walk all of skb->frag_list like this
everytime we need to check readability.

--=20
Thanks,
Mina
