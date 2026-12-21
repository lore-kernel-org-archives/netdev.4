Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797843041;
	b=Z1D+j+UyLk7N2WUR6nSpIke/V2WSMxRjhEy02Mzrp9P51RwxqDKL2JQAJ3dbJ08VeUie
	 tzTdqK1jG1WFL1LE7m5DesbX6IgSwa1N60jB2/egMPB3vgcyRMhfoF4NUBdf2hncbxqEH
	 DQRc0cDcAOdx9mamLimtR0IX0Zf0ZaNuYPw04CdqSxt0X9BYmS636LNeyLSar+4c44Oze
	 z1hIyAl6lx/HzoZ5GOX4wwKSle5DNb+A192LGCix7zjGam75aUuRQx0Un5P27icTPn7QS
	 eE33HYgsuM921VICqfOCxEPswSCdE0RJCa0wa6A1KajMYLMow+Pxfug5ovxH+xk0qCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x1+npAbE/MuAkR+db5OEwy9Ppe0nUDTupi2654W/wZc=;
	b=ICP6pSgbiocNuqrbN4+7vTdcuj9V4cIakr6v7cMz+0V1i6E7m7874r3/r1WHCyChagF0
	 1NZQ/HTWGSOdg4dBZeKwrPpe7ZspugSxFA4fzYhftSF7s+nuPyH6plENk7CoTDIER6kre
	 a1fhLoQnEKnocBd/tXb5Znoo8N2JWRv9W6d3XQlPxVXiw5wOAPrnWW09tdAcZ8mCjbPcx
	 6d0dYxaRLgSjG9fNeLdiXgLxZkzIVEDpA+YSvJP77Kkbjr969Q6HYEgStAaaLEm/6Unyb
	 dMJXmKyi6uszsklqAdSK1QITVX0Xl+NNhIOI9UkewGJlzQY8FciKsAJMAUn6ejCI/3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJqZPuR0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1825A606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 08:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1825A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJqZPuR0
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-514725ae55dso964222fac.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 00:50:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797843039; cv=none;
        d=google.com; s=arc-20260327;
        b=b0He09F9HUj5dpDD7O8WI6knASw/2QEAw2dSA8uXcC18dsBGmNtMLxG5aVHxTPoJ8S
         sku10GXfGnz9uQDAdlu3PyUA6viXXBfZPYr8tGb1xw5PHLQyY2lAOGHqEkDoCN+c15kN
         tFje58QzNrv9fyPLUPHFgBnveZ1LczyzYuwemZugub3N4c4pR7fOnjZmz2DdWvHmZMfW
         Qz+C7REx/FIvZLlBG/Wt33Q3WCMCrsFp7bhpN8HrB17J1qZuf0+WJGp9lPGmzB9AJ5e0
         O5rSYuVZgQh+SRHIfwWYMWT2exDpR8NFY0dHdlaFwkSFAwHJjV+q75taB7TD5Qz77q7Y
         Sy6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x1+npAbE/MuAkR+db5OEwy9Ppe0nUDTupi2654W/wZc=;
        fh=qZWULpJM2b96RJ3R9G+utCqwNdQP93yxhO8xDZdrMwg=;
        b=a46KBStWkuu+eXtuXSJaFvdSrM9ErFhSwFXUFIg1HTNTJGfiiMvcOYoUV2nHGV0gaC
         0B46x2H4P1KlREtrZOB6zaioXJ8dlLMzSkNNvoFvNqFsjVzGfpl/unsYrpIvBB1TU/5F
         j9VtHxc2EPdji1rzxsLHspvslnOq9xs0bxl9eUQJrkMN/OvNuLiu7zcY3wrGEt391JsR
         w8oWfR5fjBmOEtPL20zm4ElgmPaUB7itd74ueEHB62fPXHuN4EIPuqw8hCk6078A+6jU
         ErbZvJLHsbEOt3FcFo7nVOcZerfq5DbMtWH/JWpclLJHPVIKkhIKTYkwiQFbQO6gM2PY
         QgmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843039; x=1798447839; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x1+npAbE/MuAkR+db5OEwy9Ppe0nUDTupi2654W/wZc=;
        b=kJqZPuR0b/0k/X1lnklGKxGXlBiAxsk/AK/88xHMlcgMzatX9zYhGEWxt6F1NKhd8K
         ngp5W2U1BenN/ezBZQjva8/+94mc9SMT60hQLTQEHqXDhY4fiMMpSNbzrX0GNyY9bFx1
         LvcTyu9NtWLi6o20dSZ+ieAaTh3Y5CeZjCmm4zZaGTjuaVhv6VRDV9YpKI1ls/xu4TAb
         ue0uC8LnM8dAx1vDCqW3zK1GTLY1p7YOInE0f5SPakuIKRUAJwnjo5gW9NepgusoNcNW
         r/tQe5NNHHEmuvg4XKco1o2PmAIq36VjKSFIoD86QBheHCivRnwU8/GqdfWPlJOw4Odn
         uSDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843039; x=1798447839;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x1+npAbE/MuAkR+db5OEwy9Ppe0nUDTupi2654W/wZc=;
        b=ewFddpH9E3dUygl6J967qOomzD/Kfal5ljoq6UZNg1Hu//Fy/yBapuoMhZMwLWCHg7
         Q+oNcFuvhN1mHGQ8z2METaFDQ6P+REfDYbqBDoxoEz9eOslK5qG1P0BE+QhjdC2yJ0dN
         zNuWl/4eb4acD9servaDggGMiYTlNn4lIdxCc82/pi1bxo06rVEEJG1WpMka661dwdgs
         cHf9VD9zk6BvTJpFh4DejvdDBwlV5sGAgCyRUrSQvRFL/UYSq7J/VzJRsEPYAnOIJmXf
         42McpbpAY+KtHVgMXs5U0Sywm7KXWfN06uuAj9eVm0wZ0tj2KQ06hLJXweNaTF1ywvl/
         cr4g==
X-Forwarded-Encrypted: i=1; AL+hErGuhFXrnqp+usP/s4OcjK1yR+aaHwEPlH4XlmjlWAbKbPaKzUGfE1IRTmutGIcLgqDapm0qhBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxLLJ4WkjIy926Mp+MpQ49euWAg8FWuW8qlrSkYfhcSFANHgon
	MnusKKydqUsnuzj93IO40JqWgGzfwijKefGCCpWhnST7hLn4dco7gQtpZ904COiG8o1HL/8vAPL
	09qqpzJ3Uf0yXfPG2CbkwSLWDsK7LFhs=
X-Gm-Gg: AZFdTZcmazv423Rk/rJzCYKSIlI7JsibRsKCIi3cCxA/RK4E/rh9PYHyQ95fREI2AIK
	XttFa8MheBuyCOWdTWk1SvfnQl8mn7b0OVkn0jWmwHRBHybfZ7QkgsNBdVV5BMYh86XkZbwCxSU
	93Njf2tpZwN6899mYb5r0JUndYjx23bN1g9Ezy6TawV8Sn48KAtfm6yNYYujHHVTsvxbZCa4gKd
	/oiXbf0xg/yhU6etLOWpbE0hReC5CTj5I1E7N2IQkw/356zCa/5kgR1b1Kd/eve7pPI7A2VaL/v
	TuzjlsVFuL4wxAWvX7KlOew2Xg5ooZyTASoC04ahZpN/MFmMXcJ/Nnx0T8fN8McIokeUuuqCAy5
	QrT4Kdi5ey6Wwqn3/+Lt1SW1lSkFUCAKhoic5G7D03/yY+LGVxqpJN+rUXB1NPxVgUJV3gNHPVs
	dA0zYX7VvBcccov+4oTnLFB/UVSp9had4bGWGyBKmsvRMQQgk5E6UUvfQs5TOmM8ogCV32YriS
X-Received: by 2002:a05:6870:709f:b0:518:ac7b:d714 with SMTP id
 586e51a60fabf-518ac7bd8b0mr116901fac.23.1797843038908; Mon, 21 Dec 2026
 00:50:38 -0800 (PST)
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
 <20261218021645.7963-8-kerneljasonxing@gmail.com> <75f3e05e-048d-4d13-bcd3-cc2e0c9d52ef@redhat.com>
In-Reply-To: <75f3e05e-048d-4d13-bcd3-cc2e0c9d52ef@redhat.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Mon, 21 Dec 2026 16:50:02 +0800
X-Gm-Features: Aa3M54pgX2pk5DOOntFOrVfgv_ZPq5Ltzi5FsTpg9X6K9WPBKsYTmF7jB7KFF2g
Message-ID: <CAL+tcoCNAQ19rckWwJvmz2fsttksVuf-VAbEpDk=qmPky+AvpA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 7/8] xsk: put cq_prod_lock of xsk_buff_pool on
 its own cacheline
To: Paolo Abeni <pabeni@redhat.com>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, bjorn@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, horms@kernel.org, 
	netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 5:37=E2=80=AFPM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/18/26 03:16, Jason Xing wrote:
> > In copy mode the skb destructor takes cq_prod_lock for every completed
> > packet.  Which CPU runs it is up to the driver: drivers that
> > skb_orphan() in ndo_start_xmit(), such as tun, loopback and virtio_net
> > without napi_tx, run it right in the sendmsg() thread; virtio_net with
> > napi_tx runs it from the sq NAPI or from virtnet_poll_cleantx() in the
> > rq NAPI; veth runs it when the peer consumes the skb, in a softirq
> > scheduled on the sending CPU. In none of these cases is it tied to
> > the Rx softirq of the bound queue.
> >
> > The Rx softirq takes rx_lock and updates the free list for every
> > received packet, so the two must not share a line.  Nor can
> > cq_prod_lock join the zero-copy NAPI writers, next to
> > cached_tx_need_wakeup which sendmsg() reads on every call.
> >
> > Give it a ____cacheline_aligned_in_smp line of its own.  It is not
> > made a group: there is nothing to group it with and no size to assert.
> >
> > Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
> > Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
> > Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> > ---
> >   include/net/xsk_buff_pool.h | 11 ++++++-----
> >   1 file changed, 6 insertions(+), 5 deletions(-)
> >
> > diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
> > index e393ec631bb8..b176bafb0be0 100644
> > --- a/include/net/xsk_buff_pool.h
> > +++ b/include/net/xsk_buff_pool.h
> > @@ -100,6 +100,12 @@ struct xsk_buff_pool {
> >       u8 cached_tx_need_wakeup;
> >       __cacheline_group_end_aligned(xsk_pool_write_txrx);
> >
> > +     /* Mutual exclusion of the completion ring in the SKB mode.
> > +      * Protect: NAPI TX thread and sendmsg error paths in the SKB
> > +      * destructor callback.
> > +      */
> > +     spinlock_t cq_prod_lock ____cacheline_aligned_in_smp;
>
> This should be basically __cacheline_group_begin_aligned(xsk_pool_write_t=
x),
> right?

I doubt it because in most cases this lock is used in napi context (tx
completion) rather than generic xmit path.

>
> So the current layout is:
>
>         __cacheline_group_begin_aligned(xsk_pool_write_rxtx)
>         __cacheline_group_begin_aligned(xsk_pool_write_tx)
>         __cacheline_group_begin_aligned(xsk_pool_write_rx)
>
> Note that an alternative alignment could be:
>
>         __cacheline_group_begin_aligned(xsk_pool_write_tx)
>         __cacheline_group_begin(xsk_pool_write_rxtx)
>         __cacheline_group_begin(xsk_pool_write_rx)
>
> have you experimented with that? could give better perf if
> the distance between xsk_pool_write_tx and xsk_pool_write_rx is
> more than one cacheline (not to be enforcement with alignment, but
> possibly checked at build time, or with padding between
> xsk_pool_write_tx and xsk_pool_write_rxtx.

Interesting point.

I benchmarked the layout you suggested and the current one with
virtio_net and mlnx. I observed nearly 4.3% drop between them with
virtio_net, 2.3% drop with mlnx. The current layout outperforms the
non aligned version. The main reason is that the current patch
isolates different writer groups of fields.

Thanks,
Jason
