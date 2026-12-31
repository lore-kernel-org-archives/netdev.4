Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798716763;
	b=bKwEPMIHU+BLG8lR5q++FV/IwWCxX1PL7XgDIQkzUiOspebt2rptXzhRxHnGNxnW+bCB
	 XTHw+TwcDlimt/AWLKQvKFDgf4DItQo96hST028+GCHBD5NBbLAPnWOe4ZaXK0l/FVR/T
	 UKR3WsDYfLBwvvHWLahU8vPJfTbVtFYzCzqjB1UmtS8TIbvwDZmPAK5tGgkqab6QIhJv5
	 nTsGwB2vHvG7V5/hzckAh/wxjU95bmymGt/2d5hZkBKdgWlI4zqqQWVuypOewb5ipviX3
	 Dz9C076wP8VORzd/8nxGJoOZIjtwsAQpapCQpv/htzqQYWFOrTRXDIRhL5EjA5jhmpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aXh2BUY8pnU5IPitXMMIf+wt2gykaePlAO3o4CyPkRo=;
	b=r1THdmxwZTVKOYKC/kxGgytR2KcGkg0O76szq5qL9f38HeVR7N1r4ceRiok+eVmwQ4NZ
	 iTqPMFrku+m0s0X0gZGI5UndiaeJu37RkHkpRT5UTUZgKyf10YCXqdZLTEChUcoyWHxtz
	 R0zIA1VdtAFFczQ5Gmckr7a04Df/yIAFamI/JsSy6WBQwsEt82tyeQw/cCFc4s0UGUCTM
	 upMJikuKdW0cI10K0WTgB39uinbe9oWebKHJ3HNdleY3lEgLsDj7QskZ93TFNgmmuNFkD
	 PvNAHwq5hZw72hmb4c2pAiqmAur4QpKqD0XSaBqt58prYoaBizCkH8E2nWmKpKb4Skg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oxv+U07O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D6A606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D6A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oxv+U07O
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso4680845eaf.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 03:32:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798716762; cv=none;
        d=google.com; s=arc-20260327;
        b=bdwxrtWUhDDSaWG5v9yFROG5vDHKdWH4jF/ZGsTQhIDo1Bx8QzDIzRKcNxxVAJtLq+
         Fiy36cgfhr9QEuN3GGGEQ2b8NB9axhL7jhB55XpMKzPOQY/q6KQzXy3mICLV7OdlxNjt
         u1I9rHsQr6XuywjxZiR616sYCF7ISs92CbNl9ewzeTXku0h1Zht1AV3JBSGsSjsftG7J
         NhGVMzzaAQvX98EI+jMEi6zmP8zc6GJi+4mIOvDboxIfpscHQI5OtkrdRRwOtfv/JyfW
         FRcsNJU6DRTmwH4xPtynJavGHamn+wkiv7Va+iL/1yEPtSD7YgAm1hU0WVG6OWvyLl1g
         lI1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aXh2BUY8pnU5IPitXMMIf+wt2gykaePlAO3o4CyPkRo=;
        fh=XRmwtwxbKvsgaJeo6G7QR9fzb3EhBHaMjeVGqcHWqPA=;
        b=bhBKubcqZLgk/fdNMUw0/KRPXgbwM8jB03ckHluj1cvnLWgxwF5LKUeGiQLbVL3rEZ
         f7YRCleUbUVCIA7kot8/IIEDqHcp5Q7mafaubE+x4LTZuvVJxmvxwlvcZ7K+sEFtr01T
         +nHY+DQaxfH+rUsYjumn4ETwZriyyHXzrxoaxegNpjH4K1E2LXbYRuTzcbsUA8fZSine
         vmT/El6vNEffmptDJF+14dWtH7pBLiJKNaXqqhYfAf2pXp8GncoVtl5nkhxAPm+cJicI
         f5OvgjJBf+o8fM5riXASByvueQZ2nyUGDxtCRC4BnfDdjHdtv4Vc2mBNf+N0AZDDrIxL
         fk/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798716762; x=1799321562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aXh2BUY8pnU5IPitXMMIf+wt2gykaePlAO3o4CyPkRo=;
        b=Oxv+U07ObYFg3fU83jnM7+PEhGH3h/TVYpQ/U6stGiWefDxfC0dTIV/IYsV7gq/j15
         f9fs7ZSiZ9PkZ7CW63qhPWTn332I9n1tN6XGYDagE8qPIjyN8venjVZt7EgfBDX/wrNF
         1WF/RdK8GYbXUVeg3idqQk02He3Rvh3r5l9c6WL+JhehDfXNDXPzGvdza+GXwLhKyEjg
         bDieTkQt8nnjey9OMJ1S8NVvyq1zqdfqg9l4droAcAfxCeOtzmEuGBgP0jSmvIn9jCKr
         kZBph8Ncxsjr77+GqHquGfPsaKBQ/ktxxs3bgGisznz4qGfkfLZm1tUsk4Rrf3o9SZvp
         3/iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798716762; x=1799321562;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aXh2BUY8pnU5IPitXMMIf+wt2gykaePlAO3o4CyPkRo=;
        b=sCgQa+QjsLB+111locpnd1sHyawDQ9p2ApjmfNYFi85wiP9FcGsw1f2SluEwnvH/b3
         jWnc0l5ZudxetcDrKPEG9HIbrLBuPs+nd41mwoacTUm3ko/uf+dAKVD6xZYniE81h1ru
         +xXkihhPhPKoeTwYvc6dE6Txu8HtMmD7hn0D9LN1TnSIS+gggt9z7dKhPRW+OmMc/+sP
         JPokQUI+LpjpxagVfGJ025/6iCutkZYzxNAHgUmocM3BuJhXdXbHlzLT9OjGd5iXSxKq
         1YNJ2hDG+FfV8bEy95zy5Vyu3joEd81KoxfePA0ERsCkjXEsYOmz6xygqkQAaavZT/wx
         RlvA==
X-Forwarded-Encrypted: i=1; AL+hErGQay8OMXOOKSHYZWVLkm8l47ojks2Eglctz71Ndb2UEmAoTeEw+d0I6XZ2ujHwSTrUzVClCxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdBB8VtGnk4fXyWECDdVYX5nGRld5UG8srW5RZKpmnwJr8uEW6
	iIEfsKGzMiUls1XQNLp1hKXYCEDFG2U4WxgcWHGnVg36wGU+fCLIpaaZp+PohyDUTKVrrkKTKwU
	3b6z47a4d7J4TlQDAVifhVLVV2oVFctw=
X-Gm-Gg: AZFdTZesME8U/v4BYER8UaJlDuWLQfAx1j4nyEdQZA+y7m0LkAG9FNCcdFC28cxg8Dt
	q4TRBW70/fYWbh/WiKMsqfh+GKrs7QilO/4BCHjbUMtkLV5ZSZl5YrdLgCD8wv9bCu5L/WQWab+
	EfKyzRPOdst5mhBYzAJv76Tb4hxFDHGwfURqnPAFN+KUm4yrzPMlyGmViInnWudwLRwLF/ELf/9
	XNy+6ckr4BEOXvuJBzys7c8l19MBCu4aX+u044uDVS1UpAT2wbNnpxKnKMVxPCyovfr1Wr8Malz
	rQuMjR9hujUSAyClSPwioG9HCBnbvK1UvCySbGedyOwygBYIhJXfmSyyQUB8nHAV6zk+i7a6Jib
	7wrVP22DTO5uhGSM75iF1vvqb+DL0XKp4NudNfu1MjoLhWSdwlLoOb4/By/CJ2pLOyyKD7uxdkX
	XrsRUnYXpDsiKobdyfs2AHoCB9QnhvMIbKOJeMH+nvKhdxFw6MNKS7W1BXyIiH7G+BNCqdQh24
X-Received: by 2002:a05:6820:83d1:20b0:71d:fab3:60d9 with SMTP id
 006d021491bc7-73ac78ca828mr15731415eaf.69.1798716761859; Thu, 31 Dec 2026
 03:32:41 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20220506200142.3329-1-gerhard@engleder-embedded.com>
 <20220506200142.3329-5-gerhard@engleder-embedded.com> <CAL+tcoC9qpDPCpuB-80p7esb268XSpDNPRwQyjpLYQsb7bqC7Q@mail.gmail.com>
In-Reply-To: <CAL+tcoC9qpDPCpuB-80p7esb268XSpDNPRwQyjpLYQsb7bqC7Q@mail.gmail.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Thu, 31 Dec 2026 19:32:05 +0800
X-Gm-Features: Aa3M54q4UlukbQI4ZEeRWzgy3DWl5K6eeCL_PwLMs3ttTxaL9fvrrvn28-I9fP8
Message-ID: <CAL+tcoDB-pZ9bdRosKMWax3ZpEqcG-kJE+=161xdpS2M7zguBg@mail.gmail.com>
Subject: Re: [PATCH net-next v4 4/6] ptp: Support late timestamp determination
To: Gerhard Engleder <gerhard@engleder-embedded.com>
Cc: richardcochran@gmail.com, vinicius.gomes@intel.com, yangbo.lu@nxp.com, 
	davem@davemloft.net, kuba@kernel.org, mlichvar@redhat.com, willemb@google.com, 
	kafai@fb.com, jonathan.lemon@gmail.com, netdev@vger.kernel.org, 
	Eric Dumazet <edumazet@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 4:48=E2=80=AFPM Jason Xing <kerneljasonxing@gmail.c=
om> wrote:
>
> Hi Gerhard,
>
> On Mon, May 9, 2022 at 10:58=E2=80=AFAM Gerhard Engleder
> <gerhard@engleder-embedded.com> wrote:
> >
> > If a physical clock supports a free running cycle counter, then
> > timestamps shall be based on this time too. For TX it is known in
> > advance before the transmission if a timestamp based on the free runnin=
g
> > cycle counter is needed. For RX it is impossible to know which timestam=
p
> > is needed before the packet is received and assigned to a socket.
> >
> > Support late timestamp determination by a network device. Therefore, an
> > address/cookie is stored within the new netdev_data field of struct
> > skb_shared_hwtstamps. This address/cookie is provided to a new network
> > device function called ndo_get_tstamp(), which returns a timestamp base=
d
> > on the normal/adjustable time or based on the free running cycle
> > counter. If function is not supported, then timestamp handling is not
> > changed.
> >
> > This mechanism is intended for RX, but TX use is also possible.
> >
> > Signed-off-by: Gerhard Engleder <gerhard@engleder-embedded.com>
> > ---
> >  include/linux/netdevice.h | 21 +++++++++++++++++
> >  include/linux/skbuff.h    | 14 ++++++++---
> >  net/socket.c              | 49 +++++++++++++++++++++++++++++++--------
> >  3 files changed, 71 insertions(+), 13 deletions(-)
> >
> > diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> > index 8cf0ac616cb9..efd136b2d177 100644
> > --- a/include/linux/netdevice.h
> > +++ b/include/linux/netdevice.h
> > @@ -1356,6 +1356,12 @@ struct netdev_net_notifier {
> >   *     The caller must be under RCU read context.
> >   * int (*ndo_fill_forward_path)(struct net_device_path_ctx *ctx, struc=
t net_device_path *path);
> >   *     Get the forwarding path to reach the real device from the HW de=
stination address
> > + * ktime_t (*ndo_get_tstamp)(struct net_device *dev,
> > + *                          const struct skb_shared_hwtstamps *hwtstam=
ps,
> > + *                          bool cycles);
> > + *     Get hardware timestamp based on normal/adjustable time or free =
running
> > + *     cycle counter. This function is required if physical clock supp=
orts a
> > + *     free running cycle counter.
> >   */
> >  struct net_device_ops {
> >         int                     (*ndo_init)(struct net_device *dev);
> > @@ -1578,6 +1584,9 @@ struct net_device_ops {
> >         struct net_device *     (*ndo_get_peer_dev)(struct net_device *=
dev);
> >         int                     (*ndo_fill_forward_path)(struct net_dev=
ice_path_ctx *ctx,
> >                                                           struct net_de=
vice_path *path);
> > +       ktime_t                 (*ndo_get_tstamp)(struct net_device *de=
v,
> > +                                                 const struct skb_shar=
ed_hwtstamps *hwtstamps,
> > +                                                 bool cycles);
> >  };
> >
> >  /**
> > @@ -4761,6 +4770,18 @@ static inline void netdev_rx_csum_fault(struct n=
et_device *dev,
> >  void net_enable_timestamp(void);
> >  void net_disable_timestamp(void);
> >
> > +static inline ktime_t netdev_get_tstamp(struct net_device *dev,
> > +                                       const struct skb_shared_hwtstam=
ps *hwtstamps,
> > +                                       bool cycles)
> > +{
> > +       const struct net_device_ops *ops =3D dev->netdev_ops;
> > +
> > +       if (ops->ndo_get_tstamp)
> > +               return ops->ndo_get_tstamp(dev, hwtstamps, cycles);
> > +
> > +       return hwtstamps->hwtstamp;
> > +}
> > +
> >  static inline netdev_tx_t __netdev_start_xmit(const struct net_device_=
ops *ops,
> >                                               struct sk_buff *skb, stru=
ct net_device *dev,
> >                                               bool more)
> > diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> > index 4d49503bdc4d..878b2631324c 100644
> > --- a/include/linux/skbuff.h
> > +++ b/include/linux/skbuff.h
> > @@ -588,8 +588,10 @@ static inline bool skb_frag_must_loop(struct page =
*p)
> >
> >  /**
> >   * struct skb_shared_hwtstamps - hardware time stamps
> > - * @hwtstamp:  hardware time stamp transformed into duration
> > - *             since arbitrary point in time
> > + * @hwtstamp:          hardware time stamp transformed into duration
> > + *                     since arbitrary point in time
> > + * @netdev_data:       address/cookie of network device driver used as
> > + *                     reference to actual hardware time stamp
> >   *
> >   * Software time stamps generated by ktime_get_real() are stored in
> >   * skb->tstamp.
> > @@ -601,7 +603,10 @@ static inline bool skb_frag_must_loop(struct page =
*p)
> >   * &skb_shared_info. Use skb_hwtstamps() to get a pointer.
> >   */
> >  struct skb_shared_hwtstamps {
> > -       ktime_t hwtstamp;
> > +       union {
> > +               ktime_t hwtstamp;
> > +               void *netdev_data;
>
> When I was trying to support BPF Timestamping 2.0 feature and reading
> through this part, I realized that the series has severe issues to
> solve, so I have to revive this thread.
>
> Storing a raw driver buffer pointer in skb_hwtstamps(skb)->netdev_data
> for deferred conversion in recvmsg() (__sock_recv_timestamp() ->
> get_timestamp() -> ndo_get_tstamp()) triggers both UAF bugs
> and kernel pointer leaks. I used the local LLM to help me output the
> following message:
> 1. Use-After-Free before recvmsg() runs:
> - In igc_clean_rx_irq() -> igc_construct_skb(), ctx->rx_ts points to
> the 16-byte inline timestamp at the start of the RX buffer in
> rx_buffer->page. For any frame <=3D 256 bytes (IGC_RX_HDR_LEN, which
> covers normal PTPv2 packets), the payload is copied into a newly
> allocated linear skb and no page reference is taken on
> rx_buffer->page. Immediately after, igc_put_rx_buffer() recycles that
> DMA buffer or frees the page via __page_frag_cache_drain(), while
> netdev_data still points to it. When userspace later calls recvmsg(),
> igc_get_tstamp() dereferences dangling or overwritten memory.
> - Similarly, in igc_clean_rx_irq_zc(), igc_construct_skb_zc() saves a
> pointer into bi->xdp->data in netdev_data right before xsk_buff_free()
> releases the XSK buffer.
> - In tsnep_build_skb(), netdev_data points into skb->head. If any
> intermediate layer calls pskb_expand_head() before recvmsg(),
> skb_shared_info is copied verbatim while the old skb->head is freed
> via skb_free_head(), leaving netdev_data dangling when
> tsnep_netdev_get_tstamp() dereferences it.
> 2. Kernel pointer leak to userspace:
> Because void *netdev_data is unioned with ktime_t hwtstamp, any path
> that reads skb_hwtstamps(skb)->hwtstamp directly without checking
> SKBTX_HW_TSTAMP_NETDEV -- such as TCP (tcp_update_recv_tstamps()),
> AF_PACKET (tpacket_get_timestamp()), BPF (__sk_buff->hwtstamp and
> bpf_sock_ops->skb_hwtstamp), or get_timestamp() itself when
> dev_get_by_napi_id(skb_napi_id(skb)) returns NULL -- treats the raw
> kernel pointer as a 64-bit timestamp and exposes the kernel address to
> userspace (or as a scalar value to BPF programs).
>
> Besides, considering its design, I also feel it's not elegant to allow
> the syscall layer to directly call driver functions...
>
> My true intention is just to reuse the hwtstamp field (which would not
> conflict with my upcoming timestamping feature), but it seems not to
> be working well. Another plan in my mind is to reorganize the
> structure and add a new member to help us store one of the dual-timer
> values (the other one is in the existing hwtstamp, of course). Then we
> don't need to calculate the value by calling driver interfaces in the
> syscall layer.
> @@ -610,8 +613,11 @@ struct skb_shared_info {
>                 struct skb_shared_hwtstamps hwtstamps;
>                 struct xsk_tx_metadata_compl xsk_meta;
>         };
> +       union {
> +               u32             tskey;
> +               ktime_t         hwcycles;
> +       };
>         unsigned int    gso_type;
> -       u32             tskey;

We can adjust hwcycles to u32 since cc->mask(ptp_vclock_cc) is only
u32 used in timecounter_cyc2time(). Just like this:
@@ -611,7 +614,10 @@ struct skb_shared_info {
                struct xsk_tx_metadata_compl xsk_meta;
        };
        unsigned int    gso_type;
-       u32             tskey;
+       union {
+               u32     tskey;
+               u32     hwcycles;
+       };

Is it acceptable to address this problem? If there are no objections,
I will post a series of fixes soon.

>
> Any suggestions on how to fix this properly?
>
> Thanks,
> Jason
>
>
> > +       };
> >  };
> >
> >  /* Definitions for tx_flags in struct skb_shared_info */
> > @@ -621,6 +626,9 @@ enum {
> >         /* generate wifi status information (where possible) */
> >         SKBTX_WIFI_STATUS =3D 1 << 4,
> >
> > +       /* determine hardware time stamp based on time or cycles */
> > +       SKBTX_HW_TSTAMP_NETDEV =3D 1 << 5,
> > +
> >         /* generate software time stamp when entering packet scheduling=
 */
> >         SKBTX_SCHED_TSTAMP =3D 1 << 6,
> >  };
> > diff --git a/net/socket.c b/net/socket.c
> > index 0f680c7d968a..6ee634c01eca 100644
> > --- a/net/socket.c
> > +++ b/net/socket.c
> > @@ -805,7 +805,28 @@ static bool skb_is_swtx_tstamp(const struct sk_buf=
f *skb, int false_tstamp)
> >         return skb->tstamp && !false_tstamp && skb_is_err_queue(skb);
> >  }
> >
> > -static void put_ts_pktinfo(struct msghdr *msg, struct sk_buff *skb)
> > +static ktime_t get_timestamp(struct sock *sk, struct sk_buff *skb, int=
 *if_index)
> > +{
> > +       bool cycles =3D sk->sk_tsflags & SOF_TIMESTAMPING_BIND_PHC;
> > +       struct skb_shared_hwtstamps *shhwtstamps =3D skb_hwtstamps(skb)=
;
> > +       struct net_device *orig_dev;
> > +       ktime_t hwtstamp;
> > +
> > +       rcu_read_lock();
> > +       orig_dev =3D dev_get_by_napi_id(skb_napi_id(skb));
> > +       if (orig_dev) {
> > +               *if_index =3D orig_dev->ifindex;
> > +               hwtstamp =3D netdev_get_tstamp(orig_dev, shhwtstamps, c=
ycles);
> > +       } else {
> > +               hwtstamp =3D shhwtstamps->hwtstamp;
> > +       }
> > +       rcu_read_unlock();
> > +
> > +       return hwtstamp;
> > +}
> > +
> > +static void put_ts_pktinfo(struct msghdr *msg, struct sk_buff *skb,
> > +                          int if_index)
> >  {
> >         struct scm_ts_pktinfo ts_pktinfo;
> >         struct net_device *orig_dev;
> > @@ -815,11 +836,14 @@ static void put_ts_pktinfo(struct msghdr *msg, st=
ruct sk_buff *skb)
> >
> >         memset(&ts_pktinfo, 0, sizeof(ts_pktinfo));
> >
> > -       rcu_read_lock();
> > -       orig_dev =3D dev_get_by_napi_id(skb_napi_id(skb));
> > -       if (orig_dev)
> > -               ts_pktinfo.if_index =3D orig_dev->ifindex;
> > -       rcu_read_unlock();
> > +       if (!if_index) {
> > +               rcu_read_lock();
> > +               orig_dev =3D dev_get_by_napi_id(skb_napi_id(skb));
> > +               if (orig_dev)
> > +                       if_index =3D orig_dev->ifindex;
> > +               rcu_read_unlock();
> > +       }
> > +       ts_pktinfo.if_index =3D if_index;
> >
> >         ts_pktinfo.pkt_length =3D skb->len - skb_mac_offset(skb);
> >         put_cmsg(msg, SOL_SOCKET, SCM_TIMESTAMPING_PKTINFO,
> > @@ -839,6 +863,7 @@ void __sock_recv_timestamp(struct msghdr *msg, stru=
ct sock *sk,
> >         int empty =3D 1, false_tstamp =3D 0;
> >         struct skb_shared_hwtstamps *shhwtstamps =3D
> >                 skb_hwtstamps(skb);
> > +       int if_index;
> >         ktime_t hwtstamp;
> >
> >         /* Race occurred between timestamp enabling and packet
> > @@ -887,18 +912,22 @@ void __sock_recv_timestamp(struct msghdr *msg, st=
ruct sock *sk,
> >         if (shhwtstamps &&
> >             (sk->sk_tsflags & SOF_TIMESTAMPING_RAW_HARDWARE) &&
> >             !skb_is_swtx_tstamp(skb, false_tstamp)) {
> > -               if (sk->sk_tsflags & SOF_TIMESTAMPING_BIND_PHC)
> > -                       hwtstamp =3D ptp_convert_timestamp(&shhwtstamps=
->hwtstamp,
> > -                                                        sk->sk_bind_ph=
c);
> > +               if_index =3D 0;
> > +               if (skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP_NETDEV)
> > +                       hwtstamp =3D get_timestamp(sk, skb, &if_index);
> >                 else
> >                         hwtstamp =3D shhwtstamps->hwtstamp;
> >
> > +               if (sk->sk_tsflags & SOF_TIMESTAMPING_BIND_PHC)
> > +                       hwtstamp =3D ptp_convert_timestamp(&hwtstamp,
> > +                                                        sk->sk_bind_ph=
c);
> > +
> >                 if (ktime_to_timespec64_cond(hwtstamp, tss.ts + 2)) {
> >                         empty =3D 0;
> >
> >                         if ((sk->sk_tsflags & SOF_TIMESTAMPING_OPT_PKTI=
NFO) &&
> >                             !skb_is_err_queue(skb))
> > -                               put_ts_pktinfo(msg, skb);
> > +                               put_ts_pktinfo(msg, skb, if_index);
> >                 }
> >         }
> >         if (!empty) {
> > --
> > 2.20.1
> >
