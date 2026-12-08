Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754297;
	b=goFPE3FUwNIGohQRnaKRH9PSt5mEGh+VdGVCcMNh1KvA2mzRQjCgpQHJjUnzDpJseiMb
	 mQD9Oxm4elHDJyEhCEYJ2jdQt34vzC9jAp8L6T2UyQRpon/+iNZF+8ZkOr24IAMu91Bs+
	 y+EimmwUi1aBHGuITr1QD079LtyYTmS0Lytcc8vxTju/q7NP2dbImvOwgD4UrqcCSuOtH
	 B4XsY9oUtdvuVmjDagVJM30s/54NQKInXBwaOUdo0SnPqtHHbUtQkaax2roSmezjvtVdU
	 biMKlTyKuZ9mVCE0GIWMvU27y7/D88TFt7DOe5c6PPjtc/mPGAFy22huHMguKBPMu1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ovVaXSeQ6qwN2D/suekOp5CmFljM9HGp0p8KxaKR6eM=;
	b=b3M65kDDmCgYkqhmvBcJZUe790u8hU1m9qo8j0lYz9WPxJzGNC6n+TYkemMZG7hM1+PR
	 avbgFpC43CroxsEGhEnlixYN4fJBa8LpTxTxk+/MyN1pq/QSV8FaYM3NznDjKBNOVQLdM
	 crpzTo5Ppur3PwpInoT1fLrHtQNXG38z2EMFOTaL0Dkuc/z7HSJ1EPGFtt5gWnpz89Voy
	 XXpsCug9t5/uh83gpLSpiTr0TmhfmhyQu7ZxyWQdSEaysCMLOgrpChx+b9A6Ry4sfJtZU
	 BDuAIn0qcxFYyCGTvaDSeI1UBSxw6ZIYNB6IeIaUEZ+fr3PW4CkowrgbLCJYQ8Uj4dQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DsPM514Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAE2606A699
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DAE2606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DsPM514Q
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so591a12.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:24:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754296; cv=none;
        d=google.com; s=arc-20260327;
        b=p5XF9XgSXwI5ojXw6cA7mfseVQiD4GKzPejmISrCGKPK8yhl8QIDICUv6wt176SCBG
         1jWfyJa3Y/i6T/18YRDuPGsOaQPZAFiYbYW68a2oeoe0yIfa9vIX9cvSr88IAiJJ/xn/
         8hFqqk9m1RfXJbCmH7P2sziGzfiGgHEIBC0vRCistCCfMHsI9EBr6x3pOkRWk9qyfykR
         qSjj51VrY9Uzg6fz2wtCh5sX3Qv915frycRyr9rcqJPBLZrcirK4LDEcgt4W1QJjSBW4
         Y0MaBquZk8OghBxCYCHZCa4Ln+77PEmYnUxzxfZwgDru/TtrVbmFWLx4WmFS/v9VWHMW
         zskw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ovVaXSeQ6qwN2D/suekOp5CmFljM9HGp0p8KxaKR6eM=;
        fh=23vxUdn9d38ewuh/2vDrQT1hgOmncXpBLpuaP8eq4pM=;
        b=lp7/dzi7ICbAQQqwif77kgcrZlvon21yBmGNoGekocVknNJBf10iWU9IKzwSer4w5O
         cGGjsJ3Ka9YwLmytpRMGFw9WPbzJFOlbUqXrDM2fY4rYeKSzoKbNgHilMLHut3tP5Q+1
         u2NpNbe8Y1sclx6cffHLyiMquWZABAjBsDi1Gy1aBykgOb3YQF95P0iyhbpxgccgM4kJ
         OyqOwBblotXil+7er37qc7ohbBg39XQUQ6wS+mWHgpR2ZkoaK8DTAgERlBDaoAH+WRZ1
         GP+8laCnA9nAq9H1wY6PXeUwGse1fGgTYAo8CpO4gKTm14LlnmMi438Y/HmMdRmKqFTV
         i1eg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796754296; x=1797359096; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ovVaXSeQ6qwN2D/suekOp5CmFljM9HGp0p8KxaKR6eM=;
        b=DsPM514QdZhR+/ateWit3fY4YDj9IgN9H14jI/vQ5Mk/GD3EyTEIQHcrFtDpRrfLIE
         kZjKqFGKySqsm5hS/QWQW3Z5pbqS7u61XW9Iy0ozP2MHuTtY5PUUKWewQTVBCLHjA4CI
         dLCSY4TkCVbS2Bqjv7FhYKnJwTWC3z4uMBPg4M11AXFRD1qmaEsyM2Qb7q6fHEyNasLl
         XTReI7T8fJz4cTxIlQL8eZQnWqgzTWoTqSQJ47T59+XtctaoO/4BYxfM+SEUikCLdTMU
         BNKzz+lDApHKZRbA8eSEy4+22E4s8iBscSjr0hZXBYNofRz086uyUBSiUJn+kaEirKMo
         SZhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754296; x=1797359096;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ovVaXSeQ6qwN2D/suekOp5CmFljM9HGp0p8KxaKR6eM=;
        b=SdNrI/Gz/9GNzuiiAT5j+0r2tx+g4Gk51hoHzGMeKF3jzfyTvKgWz08OuphAmobNC6
         hHI3WiVkMZApoyBn3kMAVGF+7n2zLeevVw0FQCPt6+CMSwfBr7PClwKB9BnN/QVAt5I7
         JQrMKpTK6PK8XVwy4s0d5SXVMVE2+59X7vZpmujhklmzVDkDZRE3KRWRn5nr645WJlRc
         9Fl9nupEH0Fhep5cdAw1E+AfxOVcA7e5dY0ehfepmGQrwWtS+R3G9qu7vYL8BPPyRMpX
         0vRvWjDR3cnu/fbaPGJMrSdxX9qrbUPKE+LIv/gLKkJ+UEjHQZjOZh1fOJh0IwE2gtER
         T8Zg==
X-Gm-Message-State: AB4q+uEiPNH6AvZhAtlufYPw8vfMr8hSoHa5/owApCND96D1w/GavXTV
	OwlHN2smJNQPq9FMyn3svhpl7v1C/q1G1Gd9CdjNoOWK57tHcuyODHmyq4jlufIkLaIf0FBwTYe
	5r7xWhXnj0WEoNEf4nL7AapgjvLwrXiLzSRAfGtV7
X-Gm-Gg: AZFdTZe6hgry/L2hMD+aU+FPmffbkIh+avtEqRw8x7Hq4kg6xGiI78sJLpa4pSIdJJY
	+OlbLlldf3cM1D8zAxoiJF6vPQly6GGM7+sbYJtl1XqAjFdCB29eP8B7rWgfjaTO2Ek/1+oUFvw
	6hgC/s+31mPXqMRlO+SH5d99KyPg+UEfNXhrJ2hBgzE1uBH8Lb+gZQMrGz/W0CWPH2saYt8nk9R
	XkbxV3M67ICA4GyEJIQJ4hifNnAueJeSym0e9zntTG0VmLJNt+WSmD5hj6O/QM3cOUh8vg6kv/n
	HrvB3jqdnMBDa73H12+eoLnjANMGr9FU2pMAuJFUphC/Ae2pIvCWASxuKzeHCg5cChrR6ftJJDr
	KWgrLXqOOqTfsi1iGQu/N9zoKaX9z9B6S48y0TXIw3YuY5toBPrthwoEChFgjhna/UohJsOha1w
	YcFGn9wKuqx3dsDch5G3BljPQFKYJ7rQ0feXGNKw==
X-Received: by 2002:a05:6402:4f:b0:6bc:c262:57d7 with SMTP id
 4fb4d7f45d1cf-6bd6e13a8ebmr57469a12.29.1796754295212; Tue, 08 Dec 2026
 10:24:55 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204231030.3815575-6-almasrymina@google.com> <179651566429.3148.3695287259978976134@kernel.org>
In-Reply-To: <179651566429.3148.3695287259978976134@kernel.org>
From: Mina Almasry <almasrymina@google.com>
Date: Tue, 8 Dec 2026 10:24:43 -0800
X-Gm-Features: Aa3M54pQX50uC3lTlu3rjGn1NAfsr8uFQ77NMx1sRrD-yDOkhEhJTdyWXTGCmS4
Message-ID: <CAHS8izNbRCtE4-maJPamEM7oKYxHy6QzOddaBtaU6+AMEJCNhg@mail.gmail.com>
Subject: Re: [PATCH net-next v5 5/6] net: propagate busy status on memory
 provider uninstall
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, sdf.kernel@gmail.com, 
	bobbyeshleman@meta.com, razor@blackwall.org, daniel@iogearbox.net, 
	dw@davidwei.uk, asml.silence@gmail.com, axboe@kernel.dk, bestswngs@gmail.com, 
	io-uring@vger.kernel.org, hawk@kernel.org, ilias.apalodimas@linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:07=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
> > diff --git a/include/net/page_pool/memory_provider.h b/include/net/page=
_pool/memory_provider.h
> > index bceb5f7740e2f..82eac3feefc94 100644
> > --- a/include/net/page_pool/memory_provider.h
> > +++ b/include/net/page_pool/memory_provider.h
> > @@ -26,7 +26,12 @@ struct memory_provider_ops {
> >       void (*destroy)(struct page_pool *pool);
> >       int (*nl_fill)(void *mp_priv, struct sk_buff *rsp,
> >                      struct netdev_rx_queue *rxq);
> > -     void (*uninstall)(void *mp_priv, struct netdev_rx_queue *rxq);
> > +     /* Called under netdev_lock(rxq->dev) on device unregister or que=
ue
> > +      * unlease. If @busy is true, closing @rxq failed and hardware ma=
y
> > +      * still be using the page pool.
> > +      */
> > +     void (*uninstall)(void *mp_priv, struct netdev_rx_queue *rxq,
> > +                       bool busy);
> >  };
> >
> >  bool net_mp_niov_set_dma_addr(struct net_iov *niov, dma_addr_t addr);
> > diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
> > index 20597bfa146d6..ed44835a783b5 100644
> > --- a/io_uring/zcrx.c
> > +++ b/io_uring/zcrx.c
> > @@ -1457,7 +1457,8 @@ static int io_pp_nl_fill(void *mp_priv, struct sk=
_buff *rsp,
> >       return 0;
> >  }
> >
> > -static void io_pp_uninstall(void *mp_priv, struct netdev_rx_queue *rxq=
)
> > +static void io_pp_uninstall(void *mp_priv, struct netdev_rx_queue *rxq=
,
> > +                         bool busy)
> >  {
> >       struct io_zcrx_ifq *ifq =3D mp_priv;
> >
>
> [Severity: High]
> The new comment above says that when busy is true, hardware may still be
> using the page pool. io_pp_uninstall() never reads busy, though, and
> still unmaps every time:
>

This is pre-existing in io_uring/zcrx, not introduced or changed by this
series.

Before this series, netif_rxq_cleanup_unlease() already ignored the
return value of __netif_mp_close_rxq() and unconditionally called
__netif_mp_uninstall_rxq() -> io_pp_uninstall(), which always calls
io_zcrx_unmap_areas() and io_zcrx_drop_netdev().

Fixing this properly for both io_pp_uninstall() and io_close_queue()
needs deferred-unmap / unregister tracking on the io_uring/zcrx side, so
it should be handled in a separate net patch rather than bundled into
this net-next devmem lease series.

--=20
Thanks,
Mina
