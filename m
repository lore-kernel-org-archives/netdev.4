Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892221;
	b=kBUxTDaeT9f9xHTk3C0QjlFMC1Fy5Mh8cs7bxJVbvmWfVN8V5tUGcvGIFM0QYW+j3aQT
	 s7XDVnvQaIofBzIL6byty/Sjf9KUtcJk3ltIqNrR/ov+ri9wQIru+6ZWy513qyQswuKry
	 pi4mj1xvCepYNoMmftvXYzXp7FQDMnDkSdMiK0wBzC+y40EVNGbpcznBFjCzjBf4HyCTL
	 UwkCPx7d02Ig3mJ1wWBE/Lgp8Pv+6hleDQw1tmbUwh8mqiQgSt/C2En+ivSjJNNfG15jU
	 JUVCDABbWstLETyejmqptvU4lvNYF3U0cUwIu2UNIGPn+UBaYnAfZMCzMDWF5wVjE9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=AorMPAt9QaDcMa6FuNFx/LB0SjxyFwBdQFqk2obslU4=;
	b=T3ZAiYX1KAYIDVyrK1PCj0SdZUM47f6sRC6AdUycHmFnXWrKrImu/0iTPYhHNC+EjOHs
	 lOYypcYf1kRfg1rljQW3dbATJ0CqlwrVigKH1iMa4InHFHpLwiEqnDUWaS3I2kBJk2Z9a
	 x5s33L4CENnZD/G80BRcrBusIJChq9HBJFMPJUMG9rKqmXKnuw5O32LtP8Ea3+eP08F8z
	 F++eZ6aSrH6xkNJvdCHQVPZXksWz8MY80n09WSpeo2OO221zmYzVsf8grvedAlq8Je5wv
	 tLYUL4iFeeI/zR05jgYDF73ysSXJazxbxLGgrCY0Sc84r57Cq2H2DksA+FMOyqCi97A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YcGINmO6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A45606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YcGINmO6
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so6081a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:43:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892219; cv=none;
        d=google.com; s=arc-20260327;
        b=SdgwoiGvJGpueZI1SNh5uAuY0r3LKGDU1Lv/2sHSCNNka4TKG5lFT4Pi0CsfiU3UeX
         6/mYweCpLEYz9nvuZIxzCmHwr2CX3MQajlVwV5WCuBYwPamDaFxblEJ8USWamkqIGR4u
         WQuEKIapVlRCv9EwUqm3qM6cZlEKtLrkf25VhMddsTw8RY8rtSttsfCOwOHKfcVBD6IX
         nr/AVkfqyj6lHezwsUKaSBU48DkeA3vFNb/2JFRGIu+Qp/juOQIDGsC5GmvIsVAsduUo
         3B0gdhfpVE3OSwLSV0jrCH+/4CF44JcsgLt0KSIvrD64C7gEbUVumjgcEvcJIU9taHkK
         eurw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AorMPAt9QaDcMa6FuNFx/LB0SjxyFwBdQFqk2obslU4=;
        fh=lBxokF0dRNcNy4sCnAVlH2D1mNkTVAF1JbpC8lC1BZs=;
        b=BO5Qn4QBLc6TmIxrqa6N1tQpokfFQdgKWxao5UfpquVTW4N1cfeks/z/JdBKgPYFMv
         3Y3ea6vzwinTOf5CCfJ7afReTJMeWh9B0cc1PAx1H6hM1K/8sHUqG3LsjXbou+jjn4Wf
         Pzm+JZB8SGuwiwnToTEXoJtaHSVLGpb675TRc49RshXB6NJaUw76BEXUoCH+WuSpeZlR
         ejvLHlchb+ztBsKVhG9sWw5mMJywJ7YUniVDtY7dq9Ukg8qqQv7YhVslg12PqaZ5ObWs
         LwujTgR5u4V06mpbwugWywNowEzV6R466FzyEAsKmsrR3TX8x2ed/N6hAgUrunc4SZJJ
         1XEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796892219; x=1797497019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AorMPAt9QaDcMa6FuNFx/LB0SjxyFwBdQFqk2obslU4=;
        b=YcGINmO68v121HeVD7EDnM/Zt9tNFcoXqYj71Fn5orL/8qFgLykkRWKi00Rp5XvoWi
         R8J8VbivnSha96BT2q3im/nPnAtCvbJb3QkocqLsAwh52wOZboXTzTFkpbsAzzTI17gJ
         elsdIkWenu9Sq5DPJbZkJZJvuAHTrqtTdAQ4d7FvU1AIeZxZiICmXIfh1nhgRIIkMQR3
         q5ToMNfUXHmb+1fH+7PhqXgdjLTnx2Yr5A3DHUGoNHesrF+uqUDpa6QHvHsb1QrRbipp
         uo5eWr6PBZ7cxlHVLjcXg6FCVc3g92QikUxh4mLXpAvG5CCnBB8VdeZRYcRur2sczvhm
         u7Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892219; x=1797497019;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AorMPAt9QaDcMa6FuNFx/LB0SjxyFwBdQFqk2obslU4=;
        b=SbtBu/uE1WvD0aKSJm6bZHsNWP89dTvwGN+rlPlKbLweQgQ9N9dLd8P+lH8GqKNUAX
         QnpAVjvkHgBXg/eMnikkUGB7o/CKg8TmlX5B7ZaMCTkZZ8/HSNhcgJB+k6aFoaoCG1PV
         4qOojEflozOhHII89FB7KTIzlhhBuXJW3MHpRI+B2wcdq/3rEBb6UXy3PLljgb7ivavw
         97XQSGzy8JNtSpbSpDe6+Kq/A59KWrFSQpwvcDcrEjTCLbUGkZdSgI4/1jbLVLBTNtP2
         r9Zr87gmcGZHa1allPJSJBm/pcbjJgWwrmYszaj22znUcMX/GA861idzSgoLanpKnkra
         43mA==
X-Gm-Message-State: AB4q+uH3dPSlVDRpn4Yea6yG19lHFp06Khm7gJJcFcQcv+UAOOakjmZH
	+YNUopsCcrOuz7JYeiJaeAr8BXfd6hBkaQKg9rtg+K/YWq2IYVY6taonozl5qlsJclanLSq9KAe
	/cTPc3g+jdnNfLDHPrjKWEtAFJZY0CyKOA3Szsj7L6ULjoVjJ0p6e3uGvyMI=
X-Gm-Gg: AZFdTZfmhAHF8Ie7DYb8HnbwYzm5RbC1VziwL3bcsBThbYDp7KKA02D6cFeWjM/hTXw
	/sGeey7EAjUTp/RD0BncDEhZ4Ly0vZs0wThWWKZ2gJBArGN5ALkEyzMFSGsT+MGTc7LnT3N3urd
	X4krmc/ycP7QMKZNCWaY2AfIiYnHY23B58EiVceiAfSZIRawCCkf2rseBNfRs8HUYkrvWwg3AQC
	R+7Puzxvd7FvSzDhPPBEvo04it/nUSXHCVejWQyr5TAEbMVq+pthPeOaNlmv1pO4pwgN/0cyhll
	83XWqm5L22zVuTYs+ZMOL6HteW/tPtBUGEeLmuUUvKXR2k7cK8VFCHi/NK5bjFcOKS+bL63IZOu
	4naUNeS2G1cM9DcW7z7yXvtA7FCGKtnQ67hy3R/6jXBhQRibI0UUf+qQfalS4MkwSmpTQaJqbTA
	95myOLv7jHqRzYYb2JVQM0ndE4Roaotdo7NyLmXQ==
X-Received: by 2002:a05:6402:20d8:10b0:6bd:2ed4:d0f2 with SMTP id
 4fb4d7f45d1cf-6c0122b5387mr21318a12.24.1796892218904; Thu, 10 Dec 2026
 00:43:38 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <cd72ed5131e75918d1c86c6deed85e7bbdf1de2f.1796769075.git.tavip@google.com>
 <axpc4ydPE1k/ezUA@gmail.com>
In-Reply-To: <axpc4ydPE1k/ezUA@gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Thu, 10 Dec 2026 00:43:26 -0800
X-Gm-Features: Aa3M54pxYjh_lHbHs2F9BQQsRCXkMz5MfvsyyWC6O36oee7fk78wQjPTyMNeCWg
Message-ID: <CAGWr4cTpsBU81aVacNOHAYbkyXK0Z-PdBmKcNRuiQp1tOon9hg@mail.gmail.com>
Subject: Re: [PATCH net v3 2/8] net: gro: reset unreadable and pp_recycle in napi_reuse_skb
To: Narcisa Vasile <narcisav.kernel@gmail.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Mina Almasry <almasrymina@google.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:04=E2=80=AFAM Narcisa Vasile
<narcisav.kernel@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:06:57AM +0000, Octavian Purdila wrote:
> > Drivers using napi_get_frags() and napi_gro_frags() cache and reuse the
> > fragmentless head sk_buff on napi->skb whenever incoming fragments merg=
e
> > into an existing GRO flow. napi_reuse_skb() resets per-packet metadata
> > on the cached skb before the next napi_get_frags() call, but does not
> > clear skb->unreadable or skb->pp_recycle. When an unreadable or
> > page_pool-backed skb is cached and later reused for a readable or
> > non-page_pool packet (for instance on a shared NAPI instance or a drive=
r
> > mixing readable and unreadable descriptors on the same NAPI), leaving
>

Hi Narcisa,

Thanks for the thorough review and the Reviewed-by tags across the series!

> Are these scenarios currently reachable, or is this theoretical?
> gve reuses napi->skb and can mix readable and unreadable buffers, but
> as far as I can tell an unreadable napi->skb only got reused on the
> header pull failure path. I think patch 1/8 already removes the only
> way of hitting this issue?
>

You're right about skb->unreadable specifically: once patch 1/8 closes
the napi_frags_skb() header-pull failure path, no current in-tree driver
passes an unreadable skb with a linear header through napi_gro_frags()
into napi_reuse_skb().

However, the skb->head_frag / skb->pp_recycle part is reachable today
via tun (IFF_NAPI_FRAGS) with generic XDP:

  tun_get_user()
    -> do_xdp_generic()
      -> netif_skb_check_for_xdp()
        -> skb_cow_data_for_xdp() / skb_pp_cow_data()
           (allocates a system_page_pool head_frag=3D1, pp_recycle=3D1 skb)
    -> tfile->napi.skb =3D skb
    -> napi_gro_frags(&tfile->napi)
      -> GRO_MERGED_FREE -> napi_reuse_skb()

Without rejecting skb->head_frag (and clearing pp_recycle),
napi_reuse_skb() caches that system_page_pool head_frag skb on
tfile->napi.skb, and subsequent tun_napi_alloc_frags() frames reuse it
with regular netdev_alloc_frag() frags while pp_recycle remains set.

So patch 2/8 still belongs in net for that path, and keeping the
one-line skb->unreadable =3D 0 reset next to skb->pp_recycle =3D 0 avoids
splitting a trivial invariant fix into a separate net-next patch (happy
to drop the 65249feb6b3d Fixes tag or split it out if maintainers prefer).



> If so, it probably doesn't need backporting, so maybe drop the Fixes
> tags and target net-next instead for this one? Either way, the code
> looks correct to me.
>
> Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
