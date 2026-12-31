Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798706962;
	b=WbsrLx1F3b+v2HjleYUzawG2ht7N8qaboprKJuu9cT+VvtKDPPEwdChfAw0DmQQWm9f8
	 KgtygnLTUa4dthMyDbczSdX1DGYj8WfK0MsAr+FfYri1qIHsQue41y9lMOHLZnK/9bOrG
	 TjpjEjnNX6IuwPuJTfXJJUIJjOopanp5L3rGTP3HR/oyCCwkx37uHnsNtGr1d+ej5MmZ0
	 rVAj5uybvNxylVFsLpba2Ky2Hg4f8SjyXUzUBOqo6vvbmbXH+l9Ffy6C6YKlLSqIxcFYQ
	 Y++l0VGhcFoLRsrZbxHJXE6nSZ2wRXtqSlTYX1I1yV7uH38jf4XppKHinbNGYc4k7fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ia29WO84OtBB9duePX5ZxBL5Hto+5ZpXTntIzqKodwk=;
	b=wGJZQdIxXfJlosF/wS5MlPq+K/oA2OtxFBK2PFx+dLz7CQrJsTb7lmnQZadEDf7RIBWC
	 gs3cHwySqyAMdi/9odcrcpAezicqs+Pt+SSeg100H8n4HQ2xA3V8UoMaYsA34z3A9JByM
	 S8ZllTff0W1W0lkXxwkvr0wMj17fMVOfZjGDPlCAommxGQNQ3XWgIjTcJ98bF4WdViurZ
	 on+irmFOpiCoSsOJh0ZBZc+zq0YYJAioRKrM/kJ/yzRJpX/dvnw6PdBrsdTS2Ek1tYvFv
	 uLYtt7ot4zQJcVC1XI78TXfCS8gcYUaw8b30vapLW8f3DrD1oyM7BczhlFfukfcNlTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0g7iEy5n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E2F606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 08:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06E2F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0g7iEy5n
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-499f20c7054so4207217fac.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 00:49:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798706961; cv=none;
        d=google.com; s=arc-20260327;
        b=h3Io2KHTCKRGjsZOPxyeppZYK7E/fpWUmOkxMuum3BiS/5HUseTEbHsSySUmfIidS+
         fJ0p2Bs3H5pA0cIfWXBEToJwhzrvz0nMmBP5Ry3f2VXnA4S/mZ10EuC/J+iCQ7DRcVz0
         942wIb1ahz+Qhgcar4bmWmuLnD30aq+MDs8rpD1tmebdJUTVHFvOlMkbUqVA18r2A+ZA
         jTpbGpMtLRlkYkJK+uMYTGW+O12pJsc/znLuIj8wfvaHbJED0Ng6Vio+dQpGP5W+RivL
         WgL6oYD6u2ztJkVXVX0u8ZS4uBJX4iX9fA/ToAiy9aP/uql8a50Wdr1OtoCrSDcb0Gjx
         XCaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ia29WO84OtBB9duePX5ZxBL5Hto+5ZpXTntIzqKodwk=;
        fh=zcxxJ43CkYN5OJ1E/q5HA/yi2ievEKRm8DOhLXP5Zvs=;
        b=dYTaHbj/29Hhc+xL8l/XOOa0wfsTuNCL9GVXY9gEFheiQagSfeII/BE4HuARuhEsa6
         4fvBNaDHIkj02EGb+M1/FGwI2WrbgM19VM5RFjhPcEXmV0xnWSYeGg/HiGUfExPMNYLk
         QFzwGQB9KV5AirDu9z4gHg8uEFMbVD22GgqCFW0q95QNKDr5Df62z+kWbyP/XL4+64qI
         Pmd69YmIYUhtRoBqW/IdTfhOd7oTzS5MnfcveIpci9y4Lu5TX3rE8UYsgE4SiRTE8sgr
         fAPdH5VMA3UDSOTI1n7hpTvGLTkfa3ZB/vbzzTySKB/kBQgaFfVoeWLrbUOEkY3Rb+Of
         eMiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706961; x=1799311761; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ia29WO84OtBB9duePX5ZxBL5Hto+5ZpXTntIzqKodwk=;
        b=0g7iEy5ndM5yab5G1X/sd7DKDOAobcHjan+Jz7D64f98hH3zOg1YwrlbOJAQ0O6XsO
         FlY+OVTF2LAKvBW2XwjROvi5T1Iq6qb3OoGLVPBnLEMgqeBL/5m8p7LdsVV9mSseRu/u
         xm1y3AQAKz4z2g1jR1cR4vF05SMnhTNGZXb8SW7de6ge1PLBMoIcigqy9rnu2iP7Xlum
         5vPpRgVKNACkdRkONJkqurEVSpbzOALBhdJ+5Vm7YEpdfwI36C48mGl5T9RMAU0y15m3
         16pzQGjJEsTtSlpG/hBtyZW+tbym/BzPM7gwSUQ4GFwesFjF0KVtDPc+VWF03fr69LHc
         AXwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706961; x=1799311761;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ia29WO84OtBB9duePX5ZxBL5Hto+5ZpXTntIzqKodwk=;
        b=OrRMnaLi6COFRYDSSxxDGbJtNs519zkF8/ijY5Q8zJ39egbfSatkKF/DFdY7Z9n+/y
         YC89TL6szWF8BuXJ+SBag6+vNoX3tI6vpIk8WMQ1nXlvCOg97l14tKLWj8WikkTC1pVX
         RR6vz5+KOpHnewNE1Yr3mSqf23MgGI7X8Khbq1cfVopgdlRNzrY9C084hPKdGUN89sIG
         6uiFWuljCeiorqBCUIb0D4jsF6JD9/rNkXHDS3lnCyI/pK0fD/CPafJ8aYSMlDT4BDhZ
         Z1L7U7CPAAaS2xgrLUGaPakhTlYVtwmu7QAqZSULp4ooFFYBRxh3dpGpbSzao+5EzU4Z
         uRkQ==
X-Forwarded-Encrypted: i=1; AL+hErEioQ1rJ2Mqq93ZnzY6O5QgNeb1ZQHaWyh4q0lmCBpi5xL/UyqrB+6UZ9MbXOFHVB/SJ70pKPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/9P921AZcBrWyCDmYd8xCJ2+r2n+VxR/UqE4P07VUNszWZArG
	FEpterSd6frBXYwLm+G2P2TJ+BkEA+Lf6w4HdvrfOna1CsFGQ8Rk4q2jX3hjehkDqpIZoyK+YP/
	x99PMxSz+AsBKjsYLGZwS/pon8Fo+OfE=
X-Gm-Gg: AZFdTZeYItkFXABxRaxsbOflaYBGEo1ArW+HgmyFkUHtEzP2wX2nIvzYtNX4pW6R6NI
	AC07lLkROPEmJAnGWrfPxIobww3+UViLTMZ/w7EUZGgjEbihiZETWIVWIKfb3qRVQfIbnuJN/jF
	xQ30LQYZ26QLI4GK4/PNcMciyrOG1LVSLI2EbPkdQ41Qs2hvTBxDuQ9MJ3el8IbA/nhD8e3Ipcs
	bU7rl3ZfdT6PPRjIo4T6srbrjBdkZSLHAVOyN97ZKpIuYgpg12kR9wzHwjCx+YdDIsvB5mwt5Cq
	8ZJaVrujnG3iSRcfumeGOoaYeVQktr0i5K7K6yTyQiDdTyqsWQuNHe/5xrnEQ1HswpSwt4sHecz
	C0pUkwSW/YrDv5ONXbx/K5UvbX/9KtwBJK6vcskLkUxW+o/dPWIWHm+wOSxA61tAj3n/ST+bvPT
	hb+Oem0VLEqoADXx0+feL5eYPZTnVGPCrawpMXtV93ElSxeroIeIMLaNIC4nUMuIXHY9QtOjug
X-Received: by 2002:a05:6870:ed93:b0:4b3:fa20:baa7 with SMTP id
 586e51a60fabf-51a791a56e1mr23007902fac.48.1798706960849; Thu, 31 Dec 2026
 00:49:20 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20220506200142.3329-1-gerhard@engleder-embedded.com> <20220506200142.3329-5-gerhard@engleder-embedded.com>
In-Reply-To: <20220506200142.3329-5-gerhard@engleder-embedded.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Thu, 31 Dec 2026 16:48:44 +0800
X-Gm-Features: Aa3M54rJwV5Yi0FTJKhcuL_qq3l0xttXJwii-1V79sMmVlVPeXlZsTKeQqxr1Hw
Message-ID: <CAL+tcoC9qpDPCpuB-80p7esb268XSpDNPRwQyjpLYQsb7bqC7Q@mail.gmail.com>
Subject: Re: [PATCH net-next v4 4/6] ptp: Support late timestamp determination
To: Gerhard Engleder <gerhard@engleder-embedded.com>
Cc: richardcochran@gmail.com, vinicius.gomes@intel.com, yangbo.lu@nxp.com, 
	davem@davemloft.net, kuba@kernel.org, mlichvar@redhat.com, willemb@google.com, 
	kafai@fb.com, jonathan.lemon@gmail.com, netdev@vger.kernel.org, 
	Eric Dumazet <edumazet@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Gerhard,

On Mon, May 9, 2022 at 10:58=E2=80=AFAM Gerhard Engleder
<gerhard@engleder-embedded.com> wrote:
>
> If a physical clock supports a free running cycle counter, then
> timestamps shall be based on this time too. For TX it is known in
> advance before the transmission if a timestamp based on the free running
> cycle counter is needed. For RX it is impossible to know which timestamp
> is needed before the packet is received and assigned to a socket.
>
> Support late timestamp determination by a network device. Therefore, an
> address/cookie is stored within the new netdev_data field of struct
> skb_shared_hwtstamps. This address/cookie is provided to a new network
> device function called ndo_get_tstamp(), which returns a timestamp based
> on the normal/adjustable time or based on the free running cycle
> counter. If function is not supported, then timestamp handling is not
> changed.
>
> This mechanism is intended for RX, but TX use is also possible.
>
> Signed-off-by: Gerhard Engleder <gerhard@engleder-embedded.com>
> ---
>  include/linux/netdevice.h | 21 +++++++++++++++++
>  include/linux/skbuff.h    | 14 ++++++++---
>  net/socket.c              | 49 +++++++++++++++++++++++++++++++--------
>  3 files changed, 71 insertions(+), 13 deletions(-)
>
> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index 8cf0ac616cb9..efd136b2d177 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -1356,6 +1356,12 @@ struct netdev_net_notifier {
>   *     The caller must be under RCU read context.
>   * int (*ndo_fill_forward_path)(struct net_device_path_ctx *ctx, struct =
net_device_path *path);
>   *     Get the forwarding path to reach the real device from the HW dest=
ination address
> + * ktime_t (*ndo_get_tstamp)(struct net_device *dev,
> + *                          const struct skb_shared_hwtstamps *hwtstamps=
,
> + *                          bool cycles);
> + *     Get hardware timestamp based on normal/adjustable time or free ru=
nning
> + *     cycle counter. This function is required if physical clock suppor=
ts a
> + *     free running cycle counter.
>   */
>  struct net_device_ops {
>         int                     (*ndo_init)(struct net_device *dev);
> @@ -1578,6 +1584,9 @@ struct net_device_ops {
>         struct net_device *     (*ndo_get_peer_dev)(struct net_device *de=
v);
>         int                     (*ndo_fill_forward_path)(struct net_devic=
e_path_ctx *ctx,
>                                                           struct net_devi=
ce_path *path);
> +       ktime_t                 (*ndo_get_tstamp)(struct net_device *dev,
> +                                                 const struct skb_shared=
_hwtstamps *hwtstamps,
> +                                                 bool cycles);
>  };
>
>  /**
> @@ -4761,6 +4770,18 @@ static inline void netdev_rx_csum_fault(struct net=
_device *dev,
>  void net_enable_timestamp(void);
>  void net_disable_timestamp(void);
>
> +static inline ktime_t netdev_get_tstamp(struct net_device *dev,
> +                                       const struct skb_shared_hwtstamps=
 *hwtstamps,
> +                                       bool cycles)
> +{
> +       const struct net_device_ops *ops =3D dev->netdev_ops;
> +
> +       if (ops->ndo_get_tstamp)
> +               return ops->ndo_get_tstamp(dev, hwtstamps, cycles);
> +
> +       return hwtstamps->hwtstamp;
> +}
> +
>  static inline netdev_tx_t __netdev_start_xmit(const struct net_device_op=
s *ops,
>                                               struct sk_buff *skb, struct=
 net_device *dev,
>                                               bool more)
> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index 4d49503bdc4d..878b2631324c 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -588,8 +588,10 @@ static inline bool skb_frag_must_loop(struct page *p=
)
>
>  /**
>   * struct skb_shared_hwtstamps - hardware time stamps
> - * @hwtstamp:  hardware time stamp transformed into duration
> - *             since arbitrary point in time
> + * @hwtstamp:          hardware time stamp transformed into duration
> + *                     since arbitrary point in time
> + * @netdev_data:       address/cookie of network device driver used as
> + *                     reference to actual hardware time stamp
>   *
>   * Software time stamps generated by ktime_get_real() are stored in
>   * skb->tstamp.
> @@ -601,7 +603,10 @@ static inline bool skb_frag_must_loop(struct page *p=
)
>   * &skb_shared_info. Use skb_hwtstamps() to get a pointer.
>   */
>  struct skb_shared_hwtstamps {
> -       ktime_t hwtstamp;
> +       union {
> +               ktime_t hwtstamp;
> +               void *netdev_data;

When I was trying to support BPF Timestamping 2.0 feature and reading
through this part, I realized that the series has severe issues to
solve, so I have to revive this thread.

Storing a raw driver buffer pointer in skb_hwtstamps(skb)->netdev_data
for deferred conversion in recvmsg() (__sock_recv_timestamp() ->
get_timestamp() -> ndo_get_tstamp()) triggers both UAF bugs
and kernel pointer leaks. I used the local LLM to help me output the
following message:
1. Use-After-Free before recvmsg() runs:
- In igc_clean_rx_irq() -> igc_construct_skb(), ctx->rx_ts points to
the 16-byte inline timestamp at the start of the RX buffer in
rx_buffer->page. For any frame <=3D 256 bytes (IGC_RX_HDR_LEN, which
covers normal PTPv2 packets), the payload is copied into a newly
allocated linear skb and no page reference is taken on
rx_buffer->page. Immediately after, igc_put_rx_buffer() recycles that
DMA buffer or frees the page via __page_frag_cache_drain(), while
netdev_data still points to it. When userspace later calls recvmsg(),
igc_get_tstamp() dereferences dangling or overwritten memory.
- Similarly, in igc_clean_rx_irq_zc(), igc_construct_skb_zc() saves a
pointer into bi->xdp->data in netdev_data right before xsk_buff_free()
releases the XSK buffer.
- In tsnep_build_skb(), netdev_data points into skb->head. If any
intermediate layer calls pskb_expand_head() before recvmsg(),
skb_shared_info is copied verbatim while the old skb->head is freed
via skb_free_head(), leaving netdev_data dangling when
tsnep_netdev_get_tstamp() dereferences it.
2. Kernel pointer leak to userspace:
Because void *netdev_data is unioned with ktime_t hwtstamp, any path
that reads skb_hwtstamps(skb)->hwtstamp directly without checking
SKBTX_HW_TSTAMP_NETDEV -- such as TCP (tcp_update_recv_tstamps()),
AF_PACKET (tpacket_get_timestamp()), BPF (__sk_buff->hwtstamp and
bpf_sock_ops->skb_hwtstamp), or get_timestamp() itself when
dev_get_by_napi_id(skb_napi_id(skb)) returns NULL -- treats the raw
kernel pointer as a 64-bit timestamp and exposes the kernel address to
userspace (or as a scalar value to BPF programs).

Besides, considering its design, I also feel it's not elegant to allow
the syscall layer to directly call driver functions...

My true intention is just to reuse the hwtstamp field (which would not
conflict with my upcoming timestamping feature), but it seems not to
be working well. Another plan in my mind is to reorganize the
structure and add a new member to help us store one of the dual-timer
values (the other one is in the existing hwtstamp, of course). Then we
don't need to calculate the value by calling driver interfaces in the
syscall layer.
@@ -610,8 +613,11 @@ struct skb_shared_info {
                struct skb_shared_hwtstamps hwtstamps;
                struct xsk_tx_metadata_compl xsk_meta;
        };
+       union {
+               u32             tskey;
+               ktime_t         hwcycles;
+       };
        unsigned int    gso_type;
-       u32             tskey;

Any suggestions on how to fix this properly?

Thanks,
Jason


> +       };
>  };
>
>  /* Definitions for tx_flags in struct skb_shared_info */
> @@ -621,6 +626,9 @@ enum {
>         /* generate wifi status information (where possible) */
>         SKBTX_WIFI_STATUS =3D 1 << 4,
>
> +       /* determine hardware time stamp based on time or cycles */
> +       SKBTX_HW_TSTAMP_NETDEV =3D 1 << 5,
> +
>         /* generate software time stamp when entering packet scheduling *=
/
>         SKBTX_SCHED_TSTAMP =3D 1 << 6,
>  };
> diff --git a/net/socket.c b/net/socket.c
> index 0f680c7d968a..6ee634c01eca 100644
> --- a/net/socket.c
> +++ b/net/socket.c
> @@ -805,7 +805,28 @@ static bool skb_is_swtx_tstamp(const struct sk_buff =
*skb, int false_tstamp)
>         return skb->tstamp && !false_tstamp && skb_is_err_queue(skb);
>  }
>
> -static void put_ts_pktinfo(struct msghdr *msg, struct sk_buff *skb)
> +static ktime_t get_timestamp(struct sock *sk, struct sk_buff *skb, int *=
if_index)
> +{
> +       bool cycles =3D sk->sk_tsflags & SOF_TIMESTAMPING_BIND_PHC;
> +       struct skb_shared_hwtstamps *shhwtstamps =3D skb_hwtstamps(skb);
> +       struct net_device *orig_dev;
> +       ktime_t hwtstamp;
> +
> +       rcu_read_lock();
> +       orig_dev =3D dev_get_by_napi_id(skb_napi_id(skb));
> +       if (orig_dev) {
> +               *if_index =3D orig_dev->ifindex;
> +               hwtstamp =3D netdev_get_tstamp(orig_dev, shhwtstamps, cyc=
les);
> +       } else {
> +               hwtstamp =3D shhwtstamps->hwtstamp;
> +       }
> +       rcu_read_unlock();
> +
> +       return hwtstamp;
> +}
> +
> +static void put_ts_pktinfo(struct msghdr *msg, struct sk_buff *skb,
> +                          int if_index)
>  {
>         struct scm_ts_pktinfo ts_pktinfo;
>         struct net_device *orig_dev;
> @@ -815,11 +836,14 @@ static void put_ts_pktinfo(struct msghdr *msg, stru=
ct sk_buff *skb)
>
>         memset(&ts_pktinfo, 0, sizeof(ts_pktinfo));
>
> -       rcu_read_lock();
> -       orig_dev =3D dev_get_by_napi_id(skb_napi_id(skb));
> -       if (orig_dev)
> -               ts_pktinfo.if_index =3D orig_dev->ifindex;
> -       rcu_read_unlock();
> +       if (!if_index) {
> +               rcu_read_lock();
> +               orig_dev =3D dev_get_by_napi_id(skb_napi_id(skb));
> +               if (orig_dev)
> +                       if_index =3D orig_dev->ifindex;
> +               rcu_read_unlock();
> +       }
> +       ts_pktinfo.if_index =3D if_index;
>
>         ts_pktinfo.pkt_length =3D skb->len - skb_mac_offset(skb);
>         put_cmsg(msg, SOL_SOCKET, SCM_TIMESTAMPING_PKTINFO,
> @@ -839,6 +863,7 @@ void __sock_recv_timestamp(struct msghdr *msg, struct=
 sock *sk,
>         int empty =3D 1, false_tstamp =3D 0;
>         struct skb_shared_hwtstamps *shhwtstamps =3D
>                 skb_hwtstamps(skb);
> +       int if_index;
>         ktime_t hwtstamp;
>
>         /* Race occurred between timestamp enabling and packet
> @@ -887,18 +912,22 @@ void __sock_recv_timestamp(struct msghdr *msg, stru=
ct sock *sk,
>         if (shhwtstamps &&
>             (sk->sk_tsflags & SOF_TIMESTAMPING_RAW_HARDWARE) &&
>             !skb_is_swtx_tstamp(skb, false_tstamp)) {
> -               if (sk->sk_tsflags & SOF_TIMESTAMPING_BIND_PHC)
> -                       hwtstamp =3D ptp_convert_timestamp(&shhwtstamps->=
hwtstamp,
> -                                                        sk->sk_bind_phc)=
;
> +               if_index =3D 0;
> +               if (skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP_NETDEV)
> +                       hwtstamp =3D get_timestamp(sk, skb, &if_index);
>                 else
>                         hwtstamp =3D shhwtstamps->hwtstamp;
>
> +               if (sk->sk_tsflags & SOF_TIMESTAMPING_BIND_PHC)
> +                       hwtstamp =3D ptp_convert_timestamp(&hwtstamp,
> +                                                        sk->sk_bind_phc)=
;
> +
>                 if (ktime_to_timespec64_cond(hwtstamp, tss.ts + 2)) {
>                         empty =3D 0;
>
>                         if ((sk->sk_tsflags & SOF_TIMESTAMPING_OPT_PKTINF=
O) &&
>                             !skb_is_err_queue(skb))
> -                               put_ts_pktinfo(msg, skb);
> +                               put_ts_pktinfo(msg, skb, if_index);
>                 }
>         }
>         if (!empty) {
> --
> 2.20.1
>
