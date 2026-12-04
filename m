Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796418482;
	b=CVnpZysUANUlC+SftnWl5QTAUMx5apy1LAFsfMLe766BC+yCLQVyeZKvrpJrQQ3DC9Rp
	 L1kbRPq4K9bIsEGmPvlgXCqGIuGzz0pQY9Mot+EnUEDqU4haaEKtfvFg9a+jh3aueXiia
	 3JN/ou0mqUK9zw/aHoX26slWaxEULX5tGqW3TkvxHTMYC0DbFNchGlOHOiyKI6FrljbFP
	 iPdl7EZVyT0eoyTiRrTscw5eqOnHF8r7xUodN+MQFkuy8EfWMmr6dwCTLR4nrCz25sOfw
	 PjX3QWdmhrADNirZyRLHGZ/UpNNbb7tZrBXr358f5Mh5rUTj93DTtrr22YwKmYmDuSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=OwIT184E3WOy/Hz5+Oq4cl1pFHUf8846o+6gV841ygU=;
	b=CSVHnXfhIL6FztzQJfYjfpNA7rbS6mMAaRceF/PCCV6g3nDRNFLS2YJ0zDBXLKEt33vw
	 /gIt1wp2FG8CyA1Fpnpk4e4m5W2om8TXhzl1Mi0NiORSTvj9ZJRET899I8e25U4sr/snO
	 FGVylw9oZGG18K5DhzgUhjuAQV89mDKT3lOpkfCnk8goof89lz9csTJ231KZu1brng1Lx
	 HylN6haH48Eat0HXK+JGepGHgTbt0pcZs0Wxzogr/vMaoUxAPJ7YibYZFc/3g8EAT6G5a
	 l3dXMs5/+YdXDh3cKuWuRiFhQWorbD7Ord+r0HB5OYblt9xYBGL0JyM5sM8R0HQ9T7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SG1v8QUM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6E4606A32D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 21:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6E4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SG1v8QUM
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so518a12.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 13:08:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796418480; cv=none;
        d=google.com; s=arc-20260327;
        b=osmUFi/z/czHTAjOeNbBFUfDQXtgE/mu2Yu7xqFaBnrWsr7ibnVWWcoYx9j88IYrvv
         HCtjTx9jUg9E0SYx03tZuWjXAw+q/t/cbOu9piQILt+FOEIM7RGL+9L+gGNz8bhe6sdn
         6PZT9bR1GeD4FdsK+zzsgh0pQMXt0t5EF3/jiwPRgueue7SQlnwoNSHkUunUji9HDlEI
         nv0cwpabpDBSa9gidhIJ1Jn5KcGjRMSXDfO4Z2kpa87b4ujb2XR5l82Mjit520wePuoC
         3GnDmmqUltLXGh32MaylfB6o3iaFVeeKoRRF76tzer/CKPSKHLdMnYX14Nv1fsMFJYy+
         vpBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OwIT184E3WOy/Hz5+Oq4cl1pFHUf8846o+6gV841ygU=;
        fh=ONmWYknY1aBbP1TQDqcovL6iEWWPSz0C5wro8F97Ouw=;
        b=o+r3NdwlsbwNWSbbhdcO8upLW7yMoluXF74lUJLbBIrm24oWZGk8vsfyJOCM0zSXyR
         rAwvyEgJU41ma1IlA9ekRtA3GNPgVj1j0O6bzaYF8hbWq3NggH0tFupvE/1yUjzNN49h
         8DQFy8FtMDOi+aAuyLKpTUHA6cKaF1WK2+xDZNyAz79kRHeRPxRgJvTKrF5+fmZ+JshD
         AliTP+Z5yfYsZnzpVs06LdMfrO4uojkR+Wwuh9RQuIoycoCJhiD+C9TpXkCR5ti0Vhd7
         eMOGuJff8XgpI+4LJc/3TM0N6On2/HGAxLe9ESQ+rdtler/XqPx87YktX7wcQg1SrO4r
         xFgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796418480; x=1797023280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OwIT184E3WOy/Hz5+Oq4cl1pFHUf8846o+6gV841ygU=;
        b=SG1v8QUMeZrf10dLfrBmU7vHyb7e6bUDtxzmjbkbQrJpwi02WFqcarLLagAF5AK3hS
         /qnKtGNe76zBUw2q3IhXzfqei5hMJgn3S6tlQgO4TyEHADHBuXCZh1+ujItPT7Lu2oXH
         oIEOGYbBLptju7StBJ6K81TfTxs+CB23PCUgLm6MIshL3RVMuVqd0Tr9M8zhE8mnFAXw
         cqYXF0sh4gxW7JtqONp4BTcoI0dgvfV4IBxD4cR6m5fvvd0vGb5wc8hZLCqDuaO1Jipv
         RJK3nV1e9jcWxfnPC7k2rdh+Rfx+aORqbwVDKkHGB9f7aKykjNYX0P8s5ZFk2XF9wmDM
         M0/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418480; x=1797023280;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OwIT184E3WOy/Hz5+Oq4cl1pFHUf8846o+6gV841ygU=;
        b=sQxMMxjSndF5BHcEv3wr6QMhV1VF4A9HCQ/axZ1XBmOoQq7C12I5tNg9KQev4gBY2N
         1E5QxaXDiyvQYG7aFPsYOD0F81GUuVrixO5OnyJr0YlNSPJWnGnSe3rcw+9ZRJZ2aaYG
         iJUXnjINGAxrVz/J/cDMBtrfXhu7qxQDVG1QNiK8VvtnYH+ljhN3IhuBQPuFvX7z257F
         Erjqmqc/ftxB54qW2vxSWO8yh/v/EnLSun5XNnSMgXYtLAVALSVlvCo4loODpXKgBaMw
         8ZbPvdv2mTw6mC0BwR4OR8XxJc0aFmwxV7nv944BeRNYS2YONkVvQZb9h7lZNo4QxG6F
         kn1g==
X-Gm-Message-State: AB4q+uEI/mz+W/lhG0Qwfd6Y2+scCvyZ5lnPy1xZQfEpwgL3EQfadFhD
	N2B7F2ScwxvMCDu+Zg4j9Rs1q0s8uMJ74ZL+RTiCi5Vok48/DubvAvV2tP+Wes3SZlunCrrWUbq
	xaAqPIL6TQR6q1nz+eQSxxjqu+k8VBl5f8eZA5ZWu
X-Gm-Gg: AZFdTZcZ2yA9qUDm9rwCky48a/BfIunr9P25NK1gllm9lZ736YlD4FUa7zPrqRFVLnJ
	/yRZuxerr8AgQXUq72qOcAvCOw+xIloE1VKZSbgTYZlLDKyQmrsRj0ERhaeDe3Qey6kcWVwqVRz
	4hvifTpUrQLybMDE2pCkw/MTaTzFGelM1kNhUM9sVb6M0OSMgMZZHWj49flb6nKp3c7vs4c4SQZ
	VrSL1K7EyDzzJdypOETKmBW4Jut0jAjTvvkp4/PU+XEHyRmI8mt9jgT71jh9e7cCFlPUMLGGyDg
	nUgAkkq/vPzJ2pX9MrR0k5CR951vZXRcTGSOv+TCSWpdJ1ORQV5DVKDK9BzgGzflt56Ea478EOa
	8w09YkmtS9wiXJ1YbiaunDsqhCiJPNHzPWg6dsQ==
X-Received: by 2002:a05:6402:4593:b0:6bc:c263:6c30 with SMTP id
 4fb4d7f45d1cf-6bcd85e0e61mr16843a12.30.1796418479984; Fri, 04 Dec 2026
 13:07:59 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <808e0a7c2cbb252654d1d55368858b774cf48853.1796329894.git.tavip@google.com>
 <CAHS8izPSM_EZhCXePdDMcgMck_0+_Pt1HcjDykrUGERYhdueCg@mail.gmail.com>
In-Reply-To: <CAHS8izPSM_EZhCXePdDMcgMck_0+_Pt1HcjDykrUGERYhdueCg@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 13:07:46 -0800
X-Gm-Features: Aa3M54pUTCHm7NTHgUaLsY6aueChMZN28pfbv2eDPNO52qPxZpANFh0wU3oAYkA
Message-ID: <CAGWr4cQ1MTyULfZPiT1stqa9kYKERkZfkvCbO_p-PjiQj6Ux8A@mail.gmail.com>
Subject: Re: [PATCH net 02/10] net: gro: reset unreadable and pp_recycle in napi_reuse_skb
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Edward Cree <ecree.xilinx@gmail.com>, 
	bpf@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 10:32=E2=80=AFAM Mina Almasry <almasrymina@google.co=
m> wrote:
>
> On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com=
> wrote:
> >
> > Drivers using napi_get_frags() and napi_gro_frags() cache and reuse the
> > fragmentless head sk_buff on napi->skb whenever incoming fragments merg=
e
> > into an existing GRO flow. When an unreadable or page_pool-backed skb i=
s
> > cached and later reused for a normal readable packet (for instance acro=
ss
> > queue reconfiguration or shared NAPI instances), leaving skb->unreadabl=
e
> > and skb->pp_recycle set on napi->skb leaks stale state onto subsequent
> > packets, corrupting readability checks and causing skb_gro_receive() to
> > refuse GRO merges due to mismatched pp_recycle state.
> >
> > Reset skb->unreadable and skb->pp_recycle in napi_reuse_skb().
> >
> > This issue was found by code inspection while developing per-socket
> > devmem RX and reproduced and verified with the accompanying net_test
> > KUnit tests.
> >
> > Fixes: 6a5bcd84e886 ("page_pool: Allow drivers to hint on SKB recycling=
")
> > Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> > Assisted-by: LLM
> > Signed-off-by: Octavian Purdila <tavip@google.com>
> > ---
> >  net/core/gro.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/net/core/gro.c b/net/core/gro.c
> > index fb730017fd3ba..c1d07bca1b4eb 100644
> > --- a/net/core/gro.c
> > +++ b/net/core/gro.c
> > @@ -697,6 +697,8 @@ static void napi_reuse_skb(struct napi_struct *napi=
, struct sk_buff *skb)
> >
> >         skb->encapsulation =3D 0;
> >         skb->ip_summed =3D CHECKSUM_NONE;
> > +       skb->unreadable =3D 0;
> > +       skb->pp_recycle =3D 0;
> >
>
> LGTM for napi_reuse_skb() =E2=80=94 definitely needed (e.g. gve_rx_dqo ca=
n reuse
> napi_get_frags() on copy-on-demand without marking pp_recycle).
>

Thanks for the reviews Mina!

> Side note while we're in gro.c: AFAICT skb_gro_receive() (and
> gro_list_prepare()) only checks p->pp_recycle !=3D skb->pp_recycle and
> doesn't check skb_frags_readable(p) !=3D skb_frags_readable(skb). If a
> shared NAPI or driver ever puts readable pp_recycle=3D1 and unreadable
> pp_recycle=3D1 segments of the same flow through GRO, they could still ge=
t
> merged into a mixed-readability skb/frag_list (which also matters for
> patch 5). Probably worth a separate check in skb_gro_receive() too.
>

Good catch, this seems indeed possible and a check seems reasonable to
me. I'll follow up with a patch for v2.



> Reviewed-by: Mina Almasry <almasrymina@google.com>
>
> --
> Thanks,
> Mina
