Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798774099;
	b=B8gPW1z6EIJyb9wluY1To58f1WCrUyeVmOiWyZNvAUi4RCA6Er9x7bPw7wgja4e0yePK
	 BYAMNNy1QP17+Egp67dnCeJEUmmIDpPHef2eCXBOfWN3p1s5rHl8lpZ6gu56k+6HGEVg/
	 GUjhGROLr5CjTt3dpmeKqXsvcTI/d84Z+cks6BwWR4qLpSlxa2C/edd5W41SpxKm6+WUO
	 0s81L836AcKjx8Ym51/2nyUujCxyg0My9YrvM13DqCehuVILKXRet/swauxNFHPrTxNBn
	 k846y5lUb+QXiRgBn9U+3bqYO8FE3usgzBrhaopUkYnnMbsJ3v7O4sx+nLk/bJbGdMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798774099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=96TMkwjERNjG1kJKL4EZDokReZaESjCHhzz2G9AGPew=;
	b=kv0mvYJjjwlM1qvkySBbNSBOk6uCsKkKIkaXOpev/tVTe/GDq+C+1Z8pKewiQ/PHa5pW
	 aaObWVM182uifSQORkesE2ZxFFflg/1l7aobuuh845S/wfikoPOaNJgg1NtEqjWfqUaVE
	 /q3bX2OA/Ht6GtNRkjb3LyRR4LJzQQ45L5PX96EFX9IUo/jdV1yQFKNUw8GOZk/BmKuXK
	 vLsdGZzVi2DmYD8AviPmzHtqpNED1ECBuQax/n2bTm+Xc05GbKYhPCu6nEDJaBtDBjTco
	 gLDG4Gw0t3FOHCZECkzEYuVBT2ISkXL9yY/gZWK4hDprv+OHTut7erVx7ovZF2ukAdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j/DDqJrB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE78606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 03:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE78606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j/DDqJrB
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-5279dbc0db5so1790881fac.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:28:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798774097; cv=none;
        d=google.com; s=arc-20260327;
        b=d+yXi95lYVp85vVs9cRjySUhOsbCKmVmrzyU4BUKKUU51iLxgjKPlCNhYMSRdFYH9o
         SCBaqSPfV9gZlH24rFVui7yMjfl5p5pnJGs+/d6fOn4eCbOaLSweHtY3eoxirjDsTTPQ
         cleu/q6ggPOTafiJdOa32dfVGK4DgXhsx3u9MIy3pdOUhkArSy/oG+ZekHRBimVx+Ien
         uoB77VtrJas34Q9feNQQRTwGFElRbboe1JuRRLeN3Q79A9MEqOiw1WXXC6RP7xu+cKSb
         Dm+0ivPF7uLMgjBI3MvmRP2ZRhptK9Atl0fVzMrLkz5DZLsS0Ea0dKvXo92vbs3ytKJy
         nttQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=96TMkwjERNjG1kJKL4EZDokReZaESjCHhzz2G9AGPew=;
        fh=BRMFyLZqaQLRgNjujEm/T/sOjGmcq4DunXmBCTaObqw=;
        b=hNjzwSiUk7dP2AvpBcR7MvY6Ydc97At8RpOyw3/cu+rHcVX/YtzBmYhMIHF39lza75
         sS/fOdvfuzZM8XiEN0yT0oAmXmbyCWB+5uTTxtVeB5qI5HsxfCVjNcAXM3wP6pRz1ZbT
         wUsOI7OqcplIbpJtv0PtUeO9/XaCevEWtfbnqAH60rsioRuLGfzUPyUTlLkmWxqfdWeo
         CWq9KUG3PIu2UE4jJkIMIVH9Hbd7m0AE+IfQ7EG0T/NcUqseO1CNY+D6ndHLCHTfpx6X
         PM5yDaSv53Z+jry1KqODtJkplDW9WrOFjcE4GwvzmHwcGDLnzuPf9p/pWwAvS2DNtW4J
         eMxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798774097; x=1799378897; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=96TMkwjERNjG1kJKL4EZDokReZaESjCHhzz2G9AGPew=;
        b=j/DDqJrBZisRMF6GLgSOJI98IrutHEoYlG/nue36DHPi0+JrJmumjXSphAZuduy4F+
         SQBKYT2rLu2d604xwDNt/6U3/kgDgLjUKkgdrqsduXcWvxLuwipZUGloQ8WCfaVl9kOy
         bHBNOAWWWFyj9UzcL/oxxFiB+m2HpFeX0m6MpllwCfozewbr+hzNI8oPqLZ7EkzU46EV
         FJDZlk44w5sv0N49ZkEoNsn+fGYKcGoXtaZamHJxGFJuZyifihSdcz4hA/BSEX1uBslN
         PkPLztRMz9UFFCL5KYCEeTAgW0g5rsOAGSaj+PPjp2avptR5xKchqrVbB/C9UlmzTLQf
         fR8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798774097; x=1799378897;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=96TMkwjERNjG1kJKL4EZDokReZaESjCHhzz2G9AGPew=;
        b=1a3ZG5WJqqj7usy/Glhp43r06TAL+P0JeFcbTx1R9G+X9IDemEcugFLMkDwHny71ND
         evYKCWt6/mqrNKDB670Z8XwZiqEl9gcQNp/Zc3u1n2Hev+7UNtIquj9gD5PbTzTUsQCb
         7G7qzs6yOrOUHW2LBbGtAjkh3+oMatryDh+BiWL6pgpyrq/Un3w9UWSqO2WStC91HekW
         G/O1I3UuFLSDFDyOETSjPXeWEZdiURP7b3J70xTQc12vgp+fWh6j4/apQyH7ypLIYE4n
         02Xl8CFx5Al6GRYajysr7Z93NFKeL0HgI5wcOs+K0Z8/UHcNZ6EPCWmUogjNeQJ3QVZA
         yJhA==
X-Forwarded-Encrypted: i=1; AL+hErGvmZ/xj5YCNZmPC+1Tdi27qfS1rSJpW885JZ2y8nmbVi2iLhC9kS6Ojhp339Y68lobQRjcKxs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpjAKc7KDufaA21tjCxf0BxRzp60X4V8x4e0XmWvK1h4YMCqiV
	M1dH43I9KQS9TwMkmKV30UH+rM3Oy2wWPEpVxIuzvIYOQX5VI//gvmn7KA0U6aGsFjf3WVn1j49
	mLNJfs+eDlHrBncKYnvOUjf5tGDZ2Q/c=
X-Gm-Gg: AZFdTZeDu74EKJNj8EpinDWo+OXXF2YRQo6/hq6If1woBJcrXxlxhoNtbCvOhpwoMng
	J7cMyyTjoIEP8vSL6ygk4Wt/4xrsZCB2qkDQy4zgHY2cnXcZ6jhZfWqt4tapmCiQ5PyoujuNkGd
	1gOvpmO5O8fwj00QshSCuQkQIO2sgsS3mg+MoPqqH1slfbOxR74CdJxZ+GeMfomEBPZNsqueMG4
	kjvmorc0ZPFMXld3MV4MLWbufQ0PI82oTeFde5WbwSBTEpaiBuvUJFUZcq14tH/rjKf6kmnZsc9
	oLjFaw230iyCOxSp4VgXmaGUCxjEf48Z39jdW6jD5QDxB4joy1YtmbKNjBqLVVXZpNTpYgpUWDr
	RS6sH7Jx/tWwMKDvIuk6Ks7gDBRek9r6SbMNhVoPC21osyDQmnw0NKaXWsducHPTwBsu9ggNUZB
	n0ZvVbnZz0t4o/dRtsYZW6S0YYjvEQnHB5PnTW17STGrVu/Qq7233g6UeHdU2Vnmiz/rGl3DDP
X-Received: by 2002:a05:6871:2b27:b0:4b3:fa1d:d8ec with SMTP id
 586e51a60fabf-51a781d9be7mr26549345fac.24.1798774097234; Thu, 31 Dec 2026
 19:28:17 -0800 (PST)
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
 <CAL+tcoDB-pZ9bdRosKMWax3ZpEqcG-kJE+=161xdpS2M7zguBg@mail.gmail.com>
In-Reply-To: <CAL+tcoDB-pZ9bdRosKMWax3ZpEqcG-kJE+=161xdpS2M7zguBg@mail.gmail.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Fri, 1 Jan 2027 11:27:40 +0800
X-Gm-Features: Aa3M54oDPo3xHfIQJ3CNze_3zlEsjoreOT1LDA-HH01BRW3GkNVcvxcVO7kJrjU
Message-ID: <CAL+tcoBEFoU9g63FA6YJpYfsOHtbab16M_OOMsdqJxZLhhxKbw@mail.gmail.com>
Subject: Re: [PATCH net-next v4 4/6] ptp: Support late timestamp determination
To: Gerhard Engleder <gerhard@engleder-embedded.com>
Cc: richardcochran@gmail.com, vinicius.gomes@intel.com, yangbo.lu@nxp.com, 
	davem@davemloft.net, kuba@kernel.org, mlichvar@redhat.com, willemb@google.com, 
	kafai@fb.com, jonathan.lemon@gmail.com, netdev@vger.kernel.org, 
	Eric Dumazet <edumazet@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 7:32=E2=80=AFPM Jason Xing <kerneljasonxing@gmail.c=
om> wrote:
>
> On Thu, Dec 31, 2026 at 4:48=E2=80=AFPM Jason Xing <kerneljasonxing@gmail=
.com> wrote:
> >
> > Hi Gerhard,
> >
> > On Mon, May 9, 2022 at 10:58=E2=80=AFAM Gerhard Engleder
> > <gerhard@engleder-embedded.com> wrote:
> > >
> > > If a physical clock supports a free running cycle counter, then
> > > timestamps shall be based on this time too. For TX it is known in
> > > advance before the transmission if a timestamp based on the free runn=
ing
> > > cycle counter is needed. For RX it is impossible to know which timest=
amp
> > > is needed before the packet is received and assigned to a socket.
> > >
> > > Support late timestamp determination by a network device. Therefore, =
an
> > > address/cookie is stored within the new netdev_data field of struct
> > > skb_shared_hwtstamps. This address/cookie is provided to a new networ=
k
> > > device function called ndo_get_tstamp(), which returns a timestamp ba=
sed
> > > on the normal/adjustable time or based on the free running cycle
> > > counter. If function is not supported, then timestamp handling is not
> > > changed.
> > >
> > > This mechanism is intended for RX, but TX use is also possible.
> > >
> > > Signed-off-by: Gerhard Engleder <gerhard@engleder-embedded.com>
> > > ---
> > >  include/linux/netdevice.h | 21 +++++++++++++++++
> > >  include/linux/skbuff.h    | 14 ++++++++---
> > >  net/socket.c              | 49 +++++++++++++++++++++++++++++++------=
--
> > >  3 files changed, 71 insertions(+), 13 deletions(-)
> > >
> > > diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> > > index 8cf0ac616cb9..efd136b2d177 100644
> > > --- a/include/linux/netdevice.h
> > > +++ b/include/linux/netdevice.h
> > > @@ -1356,6 +1356,12 @@ struct netdev_net_notifier {
> > >   *     The caller must be under RCU read context.
> > >   * int (*ndo_fill_forward_path)(struct net_device_path_ctx *ctx, str=
uct net_device_path *path);
> > >   *     Get the forwarding path to reach the real device from the HW =
destination address
> > > + * ktime_t (*ndo_get_tstamp)(struct net_device *dev,
> > > + *                          const struct skb_shared_hwtstamps *hwtst=
amps,
> > > + *                          bool cycles);
> > > + *     Get hardware timestamp based on normal/adjustable time or fre=
e running
> > > + *     cycle counter. This function is required if physical clock su=
pports a
> > > + *     free running cycle counter.
> > >   */
> > >  struct net_device_ops {
> > >         int                     (*ndo_init)(struct net_device *dev);
> > > @@ -1578,6 +1584,9 @@ struct net_device_ops {
> > >         struct net_device *     (*ndo_get_peer_dev)(struct net_device=
 *dev);
> > >         int                     (*ndo_fill_forward_path)(struct net_d=
evice_path_ctx *ctx,
> > >                                                           struct net_=
device_path *path);
> > > +       ktime_t                 (*ndo_get_tstamp)(struct net_device *=
dev,
> > > +                                                 const struct skb_sh=
ared_hwtstamps *hwtstamps,
> > > +                                                 bool cycles);
> > >  };
> > >
> > >  /**
> > > @@ -4761,6 +4770,18 @@ static inline void netdev_rx_csum_fault(struct=
 net_device *dev,
> > >  void net_enable_timestamp(void);
> > >  void net_disable_timestamp(void);
> > >
> > > +static inline ktime_t netdev_get_tstamp(struct net_device *dev,
> > > +                                       const struct skb_shared_hwtst=
amps *hwtstamps,
> > > +                                       bool cycles)
> > > +{
> > > +       const struct net_device_ops *ops =3D dev->netdev_ops;
> > > +
> > > +       if (ops->ndo_get_tstamp)
> > > +               return ops->ndo_get_tstamp(dev, hwtstamps, cycles);
> > > +
> > > +       return hwtstamps->hwtstamp;
> > > +}
> > > +
> > >  static inline netdev_tx_t __netdev_start_xmit(const struct net_devic=
e_ops *ops,
> > >                                               struct sk_buff *skb, st=
ruct net_device *dev,
> > >                                               bool more)
> > > diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> > > index 4d49503bdc4d..878b2631324c 100644
> > > --- a/include/linux/skbuff.h
> > > +++ b/include/linux/skbuff.h
> > > @@ -588,8 +588,10 @@ static inline bool skb_frag_must_loop(struct pag=
e *p)
> > >
> > >  /**
> > >   * struct skb_shared_hwtstamps - hardware time stamps
> > > - * @hwtstamp:  hardware time stamp transformed into duration
> > > - *             since arbitrary point in time
> > > + * @hwtstamp:          hardware time stamp transformed into duration
> > > + *                     since arbitrary point in time
> > > + * @netdev_data:       address/cookie of network device driver used =
as
> > > + *                     reference to actual hardware time stamp
> > >   *
> > >   * Software time stamps generated by ktime_get_real() are stored in
> > >   * skb->tstamp.
> > > @@ -601,7 +603,10 @@ static inline bool skb_frag_must_loop(struct pag=
e *p)
> > >   * &skb_shared_info. Use skb_hwtstamps() to get a pointer.
> > >   */
> > >  struct skb_shared_hwtstamps {
> > > -       ktime_t hwtstamp;
> > > +       union {
> > > +               ktime_t hwtstamp;
> > > +               void *netdev_data;
> >
> > When I was trying to support BPF Timestamping 2.0 feature and reading
> > through this part, I realized that the series has severe issues to
> > solve, so I have to revive this thread.
> >
> > Storing a raw driver buffer pointer in skb_hwtstamps(skb)->netdev_data
> > for deferred conversion in recvmsg() (__sock_recv_timestamp() ->
> > get_timestamp() -> ndo_get_tstamp()) triggers both UAF bugs
> > and kernel pointer leaks. I used the local LLM to help me output the
> > following message:
> > 1. Use-After-Free before recvmsg() runs:
> > - In igc_clean_rx_irq() -> igc_construct_skb(), ctx->rx_ts points to
> > the 16-byte inline timestamp at the start of the RX buffer in
> > rx_buffer->page. For any frame <=3D 256 bytes (IGC_RX_HDR_LEN, which
> > covers normal PTPv2 packets), the payload is copied into a newly
> > allocated linear skb and no page reference is taken on
> > rx_buffer->page. Immediately after, igc_put_rx_buffer() recycles that
> > DMA buffer or frees the page via __page_frag_cache_drain(), while
> > netdev_data still points to it. When userspace later calls recvmsg(),
> > igc_get_tstamp() dereferences dangling or overwritten memory.
> > - Similarly, in igc_clean_rx_irq_zc(), igc_construct_skb_zc() saves a
> > pointer into bi->xdp->data in netdev_data right before xsk_buff_free()
> > releases the XSK buffer.
> > - In tsnep_build_skb(), netdev_data points into skb->head. If any
> > intermediate layer calls pskb_expand_head() before recvmsg(),
> > skb_shared_info is copied verbatim while the old skb->head is freed
> > via skb_free_head(), leaving netdev_data dangling when
> > tsnep_netdev_get_tstamp() dereferences it.
> > 2. Kernel pointer leak to userspace:
> > Because void *netdev_data is unioned with ktime_t hwtstamp, any path
> > that reads skb_hwtstamps(skb)->hwtstamp directly without checking
> > SKBTX_HW_TSTAMP_NETDEV -- such as TCP (tcp_update_recv_tstamps()),
> > AF_PACKET (tpacket_get_timestamp()), BPF (__sk_buff->hwtstamp and
> > bpf_sock_ops->skb_hwtstamp), or get_timestamp() itself when
> > dev_get_by_napi_id(skb_napi_id(skb)) returns NULL -- treats the raw
> > kernel pointer as a 64-bit timestamp and exposes the kernel address to
> > userspace (or as a scalar value to BPF programs).
> >
> > Besides, considering its design, I also feel it's not elegant to allow
> > the syscall layer to directly call driver functions...
> >
> > My true intention is just to reuse the hwtstamp field (which would not
> > conflict with my upcoming timestamping feature), but it seems not to
> > be working well. Another plan in my mind is to reorganize the
> > structure and add a new member to help us store one of the dual-timer
> > values (the other one is in the existing hwtstamp, of course). Then we
> > don't need to calculate the value by calling driver interfaces in the
> > syscall layer.
> > @@ -610,8 +613,11 @@ struct skb_shared_info {
> >                 struct skb_shared_hwtstamps hwtstamps;
> >                 struct xsk_tx_metadata_compl xsk_meta;
> >         };
> > +       union {
> > +               u32             tskey;
> > +               ktime_t         hwcycles;
> > +       };
> >         unsigned int    gso_type;
> > -       u32             tskey;
>
> We can adjust hwcycles to u32 since cc->mask(ptp_vclock_cc) is only
> u32 used in timecounter_cyc2time(). Just like this:
> @@ -611,7 +614,10 @@ struct skb_shared_info {
>                 struct xsk_tx_metadata_compl xsk_meta;
>         };
>         unsigned int    gso_type;
> -       u32             tskey;
> +       union {
> +               u32     tskey;
> +               u32     hwcycles;
> +       };
>
> Is it acceptable to address this problem? If there are no objections,
> I will post a series of fixes soon.

I sent the series at
https://lore.kernel.org/all/20270101032431.31469-1-kerneljasonxing@gmail.co=
m/.
Please review :)  Thanks!

Thanks,
Jason
