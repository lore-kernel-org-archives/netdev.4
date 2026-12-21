Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797825008;
	b=ANc9tHicQP/V0CSV5Llj3j8vKYC4+e5iV7NqydppT7QG7nYgmbxl4vIS8UqFCz6S0A9w
	 7DSLI4+M+V+zSuSbnXIOpeGV8QNzcEweyUJ2Q+y1I3u7YpBjXQWQa9TqDJ7RZgf7cSyN2
	 sSb5MSJdpvZh/WjPR+VljV7GJv2tRheTq7SO8wbCe5L/Gt8LBkNSBldyrKMC3cM8PtlLE
	 +ig9CLFXqZsrlmTvMMNJ5risSZ/mda8Xr+1a/PWhIiytRRORJaAA9lXPW22zAI9G045/N
	 OEfgS2Fn7DDFtRB52NBbNNiZ+00n/dcKYO/uK0uc/kRAQSqB1S+pfsVcREhwTiLFIrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KGUsL9IJBj8VMEkmAVNQ3VdvR3JxLVvFrayMYk1INfA=;
	b=i7f52oLNfYMDcL3upqsm7NB8US0VlE7JZrEUjELwNrmP02qx0CYDJCXMXj/v7t5jExDQ
	 szUHCSmIOtbFwYcapEUzcJdqkcRDinING8M64BDh94t5/eatI9eo9xr6Wn1qSIxuJJ2uh
	 H0GB3wrZvPUXAPKjOzwjGXhGJspbHl666hON6nCLKAO2vNyYthdI52k1S3PDhsGGoA8rp
	 DEcX/hY3WvEcTEqFcGPgmuePM4LLDCdX9iVQl9KlcmBrrtG/vO8E5ldJS8qLQmvvz8Kv3
	 O0putFqayNmjOYauFQt7lsuqrYPDXXlI/s0tIufpWtl2v/L5CaSOjm1oWbkrARHw6bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUK9wIKR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40624606A332
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40624606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUK9wIKR
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-720bbdbdbd2so1515261eaf.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:50:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797825007; cv=none;
        d=google.com; s=arc-20260327;
        b=Rnnv0rsfCj0u8PVC/5UNmUZNW/V1Ih6oI/Z1J5xG5S3+blkjJUEx++CyodHyWc10qX
         Otjj+6pLhRbhuEXyWO7Aba9Q1jOUNeHlTNSC+/ZcBxG7OlgDGkn+7cAdquzCd6r+j2hZ
         bS6QqFxkKb7EsgNgY++piei85F35JqFYZIxVj4offfNAQdrvFzpHzQ0oF4XupxN2Inqm
         7bCTPXDu5sjYnsVdmuAi5GCuhZFYYDdFyrx/M+VZL/Yr297N8YrKmo4wc/ici4ZKBYOb
         RJr4gY1Bw8PsdQNHifV0LGN2C3EWqwCw6OQ96rqmN1FZqomRUa2j/WPKNdngoyXbabDM
         vd2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KGUsL9IJBj8VMEkmAVNQ3VdvR3JxLVvFrayMYk1INfA=;
        fh=h81KlAKOB9T7UKhXnl6g+s+4yCkI0sAV5yrIVBN5LZc=;
        b=oOTeVQo0Z95AdoYKHcV7/6n/BVPYtq2b8Tn4ylC9W1TGgD8l2qrgBLvWmiAmPnIQX0
         EdXdJ2MF3Z0vVSFH412KP3z6Uf6TunnIAEd0SrJr10/Z/IKRFj4Ddx+2pzSLB2pZluUI
         /ZAhYdghLetQIvk5V2nfH1lMpeM2u+qmm1MMjO5cApn8GJv8K+4TGYpKnAQk7rYai46C
         vhTctoZK4spoCFg6vR6RkO1LIDJBYxxzzEHGPjDD05aSdAOtYibxmHdL0ZNHp0vYFM0u
         Hx2kahZbGpBjN5GEuq3y/6gsKhlw7BOCm3SveZGF7U0YpAU+aNlJ8UjO7vxVWgjjLyba
         xJiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797825007; x=1798429807; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KGUsL9IJBj8VMEkmAVNQ3VdvR3JxLVvFrayMYk1INfA=;
        b=dUK9wIKRNwoLvsj8L/+ZXYniaEIokiyLmAdeiZvKOx+HiJSKynFXGjiCWjRFAmOc+F
         ErhNisqUdGeKZyQdn1ZqL89xNrSTftSJBeyjVdcvWgRs4wDJ2g6PEBX9Uubm4X9Y1Nnc
         p2qST7+GKz/LgKgJTKKSiYEo3xzlcDYwS7gi//Jgpo/HZguGDztgKH+c4aIkveiW3S/D
         DvEm9fmU6GyVIZMMQTLYziPMX3xq/XkcPYPaXgi2IbZwdQdeT9E9vUAP1fHAWWiOgDlJ
         3qChyDKESt6xy8QifbYEFKH628N51oNj0I+XOPIH3pB4EbI2Ihjqr7eF4pkY7gSfA6Sb
         wdSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825007; x=1798429807;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KGUsL9IJBj8VMEkmAVNQ3VdvR3JxLVvFrayMYk1INfA=;
        b=yHAUNWjiMiO6uxSI1Fx8ZO70TsNY2H6f9iuc/PiDN3oMYdp7La4eVpng4scljhSmMc
         zbUy0eQjdsIO2435pADQWpYxVT83nYV4C84EVOTLyKB9ieaxGBarQW/+rCFfW7sx4wPc
         PpJN9Q+Jk0ZyqBVykQEJXVEJpv+MuaG70fb+JJs1eow8eBzCsyJKjkjB2yTETFlsEt6M
         rfFJAMWC0QsHU9uh8AJK1M+ESG/bx9qsaq0vPeq8jugFuwJPR4gBj3vEkewfkhcmf31o
         NaYEkQyvlBfR91Q93JP6GWPC1db62XSRejf7B0OOcIY9FMppUVQzCN/JZUGXNKeSaHEr
         ywqA==
X-Forwarded-Encrypted: i=1; AL+hErF2U1OJ6Xnj0P+ZMVFQ41MCV3ODmuD4EsAo8aZPmEOlqQd0TOZvCLyt9HwhZ6DYmciek1NphQk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM/BYhm0sO25LyDnGWlRnZwngrVQZzUOs8nUEq4Y3f+M5GparQ
	5fvRkq+Fft/LHld/LnburbdKYqmOS/XQhTiEeNkMJi97W/XbBp98FzBSwsKjMSwtHPLeCKHpJk1
	oVHljpnOlWMXv4CZ5pRpIg93RTG5EfgM=
X-Gm-Gg: AZFdTZfDjCG5UoLz0UPrT8C5GsF7VSV22zHvP/oqj/Des0QSJ9LFMRCi8sNzWx8yxPW
	KJcIOssK3VI71yuyJEhBWpcYzB2bChdPbOd4DYR+XLTxWnyq0D8qkdwOgp9h9jkDy6o3IC99Fdy
	Rv6XK97V6rPoOU6Bg8ujDFS7zVq1qbKX1sFkkIU+ts6aRJZBg1NYT1eBBR3Z9FmVGhJenK63qIV
	yp89VPGnL23CPR+gQM/bDlhfdO1K+BxMZHVNnld4Fv5Dor9pUbI/vVEmMus8cCFixHhT5q36o9N
	4ZtQ2KPvCWV5vOeGTFgg57KasdF3o2Mdj9RYtQTstN/pqjak45bI/obMesGqqvdLTZMTytqJf+2
	o/fYyUvKo6Xj0Hm29Q9f+YanfcIXvo5Nv+3O1+VBtIB8gLywfcMdVfqJx2oso0bJcN8Z/LWnazj
	mWf7dsbZp1wIyQgYC5GYFapWzZM9oA0mF3vf8FNrmi3hleNR5R/CD37AvOXoZPx92SXQ7j0w0bV
	qRdJJ8b7BcSJTxRumWuxQ==
X-Received: by 2002:a05:6820:7142:b0:6c0:7620:fccf with SMTP id
 006d021491bc7-72ee85cd459mr3523564eaf.57.1797825007061; Sun, 20 Dec 2026
 19:50:07 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218021645.7963-1-kerneljasonxing@gmail.com>
 <20261218021645.7963-6-kerneljasonxing@gmail.com> <5d0bfb45-b55f-4bc0-a2c2-85332f471abd@redhat.com>
In-Reply-To: <5d0bfb45-b55f-4bc0-a2c2-85332f471abd@redhat.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Mon, 21 Dec 2026 11:49:30 +0800
X-Gm-Features: Aa3M54rg-CS8UA5KyOYTEwAk1oQ-CTZ4aBuAYk_8jFzF1f9PtH9qI5W1qSBZMXU
Message-ID: <CAL+tcoA96_yRYcEg5wkBwawESRos1MeP7H3sHw=38DXOkG5ffw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 5/8] xsk: group the Rx read-mostly members of xsk_buff_pool
To: Paolo Abeni <pabeni@redhat.com>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, bjorn@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, horms@kernel.org, 
	netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 5:31=E2=80=AFPM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/18/26 03:16, Jason Xing wrote:
> > Collect the members that only the Rx path reads into a xsk_pool_read_rx
> > group:
> >
> >    - fq, heads, chunk_mask and chunk_shift are read by xp_alloc() and
> >      xp_alloc_batch() for every buffer handed to the driver, chunk_mask
> >      through xp_aligned_extract_addr(),
> >    - headroom is read by the same allocation path, by xp_get_handle()
> >      for every received buffer and by __xsk_pool_get_rx_frame_size()
> >      in xsk_rcv_check(),
> >    - frame_len is read by xp_dma_sync_for_cpu() and
> >      xp_dma_sync_for_device().
> >
> > All of them are set up by xp_create_and_assign_umem() or
> > xp_assign_dev() on bind and never written afterwards.
> >
> > Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
> > Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
> > Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> > ---
> >   include/net/xsk_buff_pool.h | 17 +++++++++++------
> >   net/xdp/xsk.c               |  9 +++++++++
> >   2 files changed, 20 insertions(+), 6 deletions(-)
> >
> > diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
> > index 0c8a5b9eb89f..2d1b39203932 100644
> > --- a/include/net/xsk_buff_pool.h
> > +++ b/include/net/xsk_buff_pool.h
> > @@ -82,18 +82,23 @@ struct xsk_buff_pool {
> >       struct list_head xsk_tx_list;
> >       __cacheline_group_end(xsk_pool_read_tx);
> >
> > +     /* RX read-mostly hotpath cache lines */
> > +     __cacheline_group_begin(xsk_pool_read_rx);
> >       struct xsk_queue *fq;
> > -     /* Protects generic receive in shared and non-shared umem mode. *=
/
> > -     spinlock_t rx_lock;
> > -     struct list_head free_list;
> > -     struct list_head xskb_list;
> >       struct xdp_buff_xsk *heads;
> >       u64 chunk_mask;
> > -     u32 free_list_cnt;
> > -     u32 free_heads_cnt;
> >       u32 headroom;
> >       u32 chunk_shift;
> >       u32 frame_len;
> > +     __cacheline_group_end(xsk_pool_read_rx);
>
> Since xsk_pool_read_rx and xsk_pool_read_tx are not aligned, the more
> efficient layout should be:
>
> __cacheline_group_begin_aligned(xsk_pool_read_rx)
> __cacheline_group_begin(xsk_pool_read_rxtx)
> __cacheline_group_begin(xsk_pool_read_tx)

Thanks. Your suggestion is very spot-on. I missed this key methodology befo=
re.

But I'm going to slightly adjust the order (tx - txrx - rx) like this :
        /* --- cacheline 2 boundary (128 bytes) --- */
        /* xsk_pool_read_tx: 128..170 (42 bytes) */
        struct xsk_queue *         cq;                   /*   128     8 */
        struct xdp_desc *          tx_descs;             /*   136     8 */
        struct list_head           xsk_tx_list;          /*   144    16 */
        u32                        tx_descs_nentries;    /*   160     4 */
        u32                        xdp_zc_max_segs;      /*   164     4 */
        u8                         tx_metadata_len;      /*   168     1 */
        bool                       tx_sw_csum;           /*   169     1 */
        /* xsk_pool_read_txrx: 170..216 (46 bytes, crosses CL2/CL3) */
        bool                       unaligned;            /*   170     1 */
        bool                       uses_need_wakeup;     /*   171     1 */
        u32                        chunk_size;           /*   172     4 */
        void *                     addrs;                /*   176     8 */
        u64                        addrs_cnt;            /*   184     8 */
        /* --- cacheline 3 boundary (192 bytes) --- */
        struct device *            dev;                  /*   192     8 */
        dma_addr_t *               dma_pages;            /*   200     8 */
        struct xdp_umem *          umem;                 /*   208     8 */
        /* xsk_pool_read_rx: 216..252 (36 bytes) */
        struct xsk_queue *         fq;                   /*   216     8 */
        struct xdp_buff_xsk *      heads;                /*   224     8 */
        u64                        chunk_mask;           /*   232     8 */
        u32                        headroom;             /*   240     4 */
        u32                        chunk_shift;          /*   244     4 */
        u32                        frame_len;            /*   248     4 */
        /* XXX 4 bytes hole, try to pack */

>
> Also it could be possibly useful to add an xsk_buff_pool file under
> Documentation/networking/net_cachelines/, possibly LLMs could more
> easily/strongly validated the assumptions.

Sure, will add this as a separate patch in the series.

Thanks,
Jason

>
> /P
