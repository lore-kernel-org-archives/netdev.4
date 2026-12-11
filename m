Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796956447;
	b=cnG0MWVmDrjgq1DFpAoJtt/oLs0rdIgjaYglujcQ77HlCc5RSGuj7hmff4ciWclVr501
	 Nl2sibDCv8afgNatzBFgaAA2PDnFncZWBnzaeMrW6nSwNlqS01jx8BSW61SFo48AZnx7h
	 +ickilDYtUonHe31pDIKf1yMO4U0qu1yk42K5XDukWVrOPe1SJ1oE79RD0hunANvjM06d
	 z1O0fDbLKQNeFbnzxJDgJHjMDnIAkJgRMdZR11E4Xsazvfpa1Z3ntUtArR9DYTNOf4jga
	 y+v0e4fv0J+oDHLGOe8ItBWVClcS4gvS8azvKSt9A8y7W4w0SQCpBG4cPfssNKdR+oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EFhasztJLSES17eSxQn3vt5RX4s4r0NkQzxcjU35+LI=;
	b=N/dRCsX9No3hr7o2fmYA58e1+Mo54iXIU8d5HBYjluB4cYicrPjsfZWSSsie48trqH6C
	 Qd6+UuEiMErRtK2Intze0BuRtYhSS6rbsEztbNR9xQ6Hh0ectTeh2GyNsqkH04vgSyYaV
	 qX4Q9LYZwG4ZaH4erytPGS+VJBgQNUjG4o9uXeltFzfaRuVbLDvVOaX18RkKdv05uuiSN
	 aHzb3HQNFh4SzWyp9RPBBy+4DIJKOvVvAoj/OdNZsrAR3rpfSmKp/+j4//2ng53MjI8x1
	 AjmV4/eCWHKAbHdBf4TYzaopCdXltJ8cewvBTZIAwiftriXYTPvDl61IawfV26DUdxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0O2ysbvB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F7C606A32F
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91F7C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0O2ysbvB
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-949589c1495so38032485a.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:34:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796956444; cv=none;
        d=google.com; s=arc-20260327;
        b=S0dn4Kduaa0WVl8MR/nDFJl6po95jSEdrTiT6zjj+OUayGAuNN8eOjPTk9OduRPdBa
         PQQnGwGq9t3bbijQGWA1wAMCPAq01rF53jEtNvFXrDw///NNwFtSFvVCe3gDAAXBYqU5
         ITVWLo8GkNsmSZHD4Azfuki+BLuqE8AV93tlGIz4I25ueU3WwUm1clHQPGykbjTiBvfS
         EJx8I5g21oRABJ8eZnTQxDrhRG5X4eoRcmjWT2XoQ6FdS34RUSmAksVbFv2XbQZ8Jg7u
         8rS/8OCBHP07L1n40LVzpNC9lqQk7nsrUdILTNyn32qKeKvuE8r51h6MJIS94erHHXMj
         qW4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EFhasztJLSES17eSxQn3vt5RX4s4r0NkQzxcjU35+LI=;
        fh=Q2a0o8r+MsKFqEm7Am434bpeip+RAA4G1FPNMJPg6Xg=;
        b=MhZhJzdR8lruX1iXVjn+SNG+USm/u7kJxlN2btTxe4bJZLDydUSCqjZFsnNaBb8EIZ
         OFnh0sR/Y++BkfMzvbrJYqtpELEqsYujDEEZeUVyL0YybJSzarpq6YRqGskK71hTTJpu
         S2MFMxfMpOQ4cjQSehU2GNyEIBOKLizVBYNCTMIExVy5ru5QPeSpaUgPcz+FNqYtXKAc
         XWZCewU0wd+6uP2ERRz2s6xii2/qIEHyhOOJ17PA9E46QgCvennJr+FkvrL7Du3OEw+i
         eiIwCXXfxrUbF8M7P1Flv65BUGe0P6o2WqUR0WtiClzReP8cSuaIxhzQb7u98IGOV1Zq
         XayA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796956444; x=1797561244; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EFhasztJLSES17eSxQn3vt5RX4s4r0NkQzxcjU35+LI=;
        b=0O2ysbvBF5IMEj39oOJ96IiySLpF2zlRIRpYqUybCX4riAiaXWKVU9k93dYkQOy3ly
         m9b1WjgS0yDjVjvjBtnf3GHutHXX1YZV80utlCTuLEehywY01l03oxlTcv+bxAh4hY+l
         yrc8CR7niC8eAZMrNqS7YVFbDRfxKlyi7FWiEVg416KtGlaFxoBEjiONLtxQD2lL8j3K
         p7OR0JesK2OSCarcEy9eIuhSA0ukf/KxGzkgFLua9obyrhvuPVdToDJj//ItO5jO8/+r
         1wAUPNv7blZYYTiqJ+ZVo7CXbX5HeUk3vD3JX4Ewhe7U9Khgrk7/8aLnF2hNIFY7BBPT
         qvjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956444; x=1797561244;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EFhasztJLSES17eSxQn3vt5RX4s4r0NkQzxcjU35+LI=;
        b=mK5NkMu7Yac1h5yv6ZdSBcrRITQvRVO4ZpTj8aFPToXIyXjIuuaAbZO0P4JW21BrK1
         pbEFGZsRqkY4JRjcj+/pFdomZncA8XybZckx+qH2XeJlPcUJGSY9TF+LZucQZzBzVA1d
         qSThkx4hAB9Ttcw7LeQeXYjTvnRbUF9QLGMU+YEqZ8TjMAdCy4m4kUDp+rIT8bwO8Bwj
         SoyhRhuG+cnASJtVwYP1CfVWjh5RTAQ4tveFfA2lPtBYESjSkWOx0DkuyoTNdsbCftUX
         sN+maUY2f3EMxms37Oi1QXG0xv/ODZkH3YM5Y0gECNnFpaUdR6fw8lcXRa4tWh8TxyFb
         RBCw==
X-Forwarded-Encrypted: i=1; AL+hErFbSqxmptAPWQrb3SJQtQXVc0nx13NuCd7ErtPebrTibxzYVt1fx7A3zteDEifWN9Zz5HaT4ts=@vger.kernel.org
X-Gm-Message-State: APuU4Z+O8J6Q3z1y8bxVem8AeN1knswmKLJefD8V0g/5vk40+ZXl9niO
	ag6BmHskjWyjz0aWncdDHrKZPrHrpY5jQCeKpuxZHp5EjTkePM56n/x9soWLu1F+ckg6w2GX2DE
	QcD5fitth8dfwwMwFfOKIOLxmHJR6uzY=
X-Gm-Gg: AZFdTZcbY0BDuU2ZDVoVdSGFwBxTeif6L5H4IEm+s1Kv0DgryVaToqwXcXftzPbVsnA
	x9vgs3TNfHC35bdNBn8TzwAIG2IUUl9PNRnyPXudyMH1Pelap+8fhRcX0FnXjS3lOfp/OyI1uDv
	qXv2J0W3uTsWdXFwzUWkjVXmElDU+vT7EoRkma7zc8xbhQyxUdgfkZEUb0NkFVs7brp5+Hi2f25
	yQR3sfLPV7VtJSD6KWIrB6eCe6zCwYJV7wB3w2P2+DVM6tU35gEXRYb7y0hhh5Ha3giiPzwitxL
	JBCFuOK4P19zdv7yjcGxgldWph90BjxWLj4DdHlCCds3FpmXCPom9+fQttSDdWjK3j+C7kH0WKv
	EHu0rta9/kG/6pdLuaM7LDPK7RdLy8hD4omIgPfFwP+YM4hI1C01QugYWtZX60MklBh07
X-Received: by 2002:a05:620a:28d3:b0:946:f22d:1efc with SMTP id
 af79cd13be357-94ae6e3d083mr164891185a.67.1796956443414; Thu, 10 Dec 2026
 18:34:03 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209145249.143330-1-physicalmtea@gmail.com>
 <20261209145249.143330-4-physicalmtea@gmail.com> <axsaBFVFrgXN/PQr@devvm29614.prn0.facebook.com>
In-Reply-To: <axsaBFVFrgXN/PQr@devvm29614.prn0.facebook.com>
From: Jia Jia <physicalmtea@gmail.com>
Date: Fri, 11 Dec 2026 10:33:26 +0800
X-Gm-Features: Aa3M54ofIwb-EwxpaUwhJk5VLyAXa2eRBAN6N1nV-eov8hFIthedLtV6FlHpnN8
Message-ID: <CAJwVaMLbTg8A7wa+2vQzGoUr9EXMQwwrXhrTzQ5+=AmLyEOVTg@mail.gmail.com>
Subject: Re: [PATCH net-next v8 3/3] vsock/virtio: amortize RX socket locking
 for stream packets
To: Bobby Eshleman <bobbyeshleman@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>, 
	virtualization@lists.linux.dev, "Michael S . Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, kvm@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> On Wed, Dec 09, 2026 at 02:52:49PM +0000, Jia Jia wrote:
> > The virtio-vsock RX worker looks up a socket and takes its lock for every
> > packet. Retain the connected lookup reference and socket lock across a
> > bounded run of STREAM/RW packets for one established socket.
> >
> > Reuse the locked socket while packets match the same flow. Finish the
> > batch on a flow change, non-RW traffic, or a change to
> > the socket state or transport. A connected lookup miss falls back to the
>
> nit: I think this transport check is gone now?
>

Thanks for catching that, I'll drop that part in v9.

> > existing receive path, which can still find a bound socket.
> >
> > Limit an uninterrupted socket-lock ownership interval to 64 packets. The
> > limit uses VHOST_NET_BATCH as a reference; it is a policy choice rather
> > than a protocol limit.
> >
> > Beyond this limit, a larger batch would only further amortize socket
> > lookup and lock/unlock operations, while virtqueue work, validation,
> > tracing, skb ownership, credit update, and queueing remain per-packet. I
> > therefore expect diminishing returns while the uninterrupted socket-lock
> > interval continues to grow, but I have not measured larger limits yet.
> >
> > Only the guest virtio RX worker is changed. The benchmark exercises the
> > host-sender-to-guest-receiver direction, where this worker is on the
> > receive path. I have not measured the corresponding worker and socket-lock
> > overhead in vhost-vsock or vsock_loopback, and they use different worker
> > and locking models. Leave those paths unchanged pending separate policy
> > and validation. I plan to evaluate vhost-vsock separately as follow-up
> > work.
> >
> > Performance:
> >
> > Tested on a single-stream vsock connection (one Guest receiver thread on
> > CPU0, virtio-vsock IRQ on Guest CPU1, fresh QEMU Guest per state, with 16
> > accepted, balanced AB/BA pairs per payload). The host uses vhost-vsock.
> >
> > For throughput, vsock_perf runs on the host as the
> > sender, with a custom single-threaded Guest receiver pinned to Guest CPU0
> > using blocking recv(). The table uses a 64K buffer. The virtio-vsock
> > IRQ/RX worker is pinned to Guest CPU1. To normalize run times across
> > payloads into a bounded, deterministic window and avoid long runs being
> > skewed by host background noise or virtualization scheduling jitter,
> > transfer sizes scale proportionally with the request size (64B/64M,
> > 256B/256M, etc.), capped at 2G for 4K-64K. The custom receiver keeps the
> > recv() size and count explicit; vsock_perf's receiver uses poll()+read().
> >
> > End-to-end RX throughput
> > (64K Guest recv() size, SO_RCVLOWAT=1; Gbit/s):
> >
> >   payload  baseline RX  series RX  throughput change (95% CI)
> >            (Gbit/s)     (Gbit/s)
> >   64B          0.1212      0.2555  +110.81% [+106.99%, +114.70%]
> >   256B         0.5551      1.0212  +83.95% [+79.94%, +88.06%]
> >   512B         1.0568      1.8761  +77.53% [+73.02%, +82.15%]
> >   1K           1.9260      3.1453  +63.31% [+58.58%, +68.17%]
> >   4K           3.9497      7.5715  +91.70% [+86.36%, +97.19%]
> >   8K           4.8355      8.0738  +66.97% [+62.71%, +71.33%]
> >   16K          5.4708      8.0804  +47.70% [+44.61%, +50.86%]
> >   64K          5.8880      8.2147  +39.52% [+35.87%, +43.26%]
> >
> > Fixed-syscall stress test
> > (receiver recv() size = sender write size; Gbit/s):
> >
> >   payload  baseline RX  series RX  throughput change (95% CI)
> >            (Gbit/s)     (Gbit/s)
> >   64B          0.1435      0.2750  +91.60% [+82.19%, +101.50%]
> >        recv() calls (baseline/series): 1048577/1048577
> >   256B         0.4218      0.9659  +129.00% [+110.65%, +148.95%]
> >        recv() calls (baseline/series): 1048577/1048577
> >   512B         0.8062      1.6979  +110.60% [+94.49%, +128.04%]
> >        recv() calls (baseline/series): 1048577/1048577
> >   1K           1.5116      2.9585  +95.72% [+85.22%, +106.82%]
> >        recv() calls (baseline/series): 1048577/1048577
> >   4K           3.0190      6.3147  +109.16% [+99.17%, +119.66%]
> >        recv() calls (baseline/series): 537756/525298
> >   8K           4.0434      7.3899  +82.76% [+75.28%, +90.56%]
> >        recv() calls (baseline/series): 276505/263947
> >   16K          4.9556      8.2543  +66.56% [+61.89%, +71.38%]
> >        recv() calls (baseline/series): 147233/132504
> >   64K          5.8581      8.2548  +40.91% [+36.91%, +45.03%]
> >        recv() calls (baseline/series): 50990/33103
> >
> > Signed-off-by: Jia Jia <physicalmtea@gmail.com>
> > ---
> >  include/linux/virtio_vsock.h            |  8 +++
> >  net/vmw_vsock/virtio_transport.c        | 40 ++++++++++-
> >  net/vmw_vsock/virtio_transport_common.c | 89 +++++++++++++++++++++++--
> >  3 files changed, 130 insertions(+), 7 deletions(-)
> >
> > diff --git a/include/linux/virtio_vsock.h b/include/linux/virtio_vsock.h
> > index f91704731057e..fff7580fc543e 100644
> > --- a/include/linux/virtio_vsock.h
> > +++ b/include/linux/virtio_vsock.h
> > @@ -282,6 +282,14 @@ void virtio_transport_destruct(struct vsock_sock *vsk);
> >
> >  void virtio_transport_recv_pkt(struct virtio_transport *t,
> >                              struct sk_buff *skb, struct net *net);
> > +
> > +/*
> > + * For length-validated STREAM/RW packets. A non-NULL *batch_sk owns a socket
> > + * lock and a connected lookup reference that the caller must release.
> > + */
> > +bool virtio_transport_recv_pkt_batch(struct virtio_transport *t,
> > +                                  struct sk_buff *skb, struct net *net,
> > +                                  struct sock **batch_sk);
> >  void virtio_transport_inc_tx_pkt(struct virtio_vsock_sock *vvs, struct sk_buff *skb);
> >  u32 virtio_transport_get_credit(struct virtio_vsock_sock *vvs, u32 wanted);
> >  void virtio_transport_put_credit(struct virtio_vsock_sock *vvs, u32 credit);
> > diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_transport.c
> > index 4f9aa9c4c3aa5..1e6215b95ab78 100644
> > --- a/net/vmw_vsock/virtio_transport.c
> > +++ b/net/vmw_vsock/virtio_transport.c
> > @@ -22,6 +22,12 @@
> >  #include <linux/mutex.h>
> >  #include <net/af_vsock.h>
> >
> > +/*
> > + * Bound the number of packets processed while an RX worker owns a socket
> > + * lock. The 64-packet policy uses VHOST_NET_BATCH as a reference.
> > + */
> > +#define VIRTIO_VSOCK_RX_BATCH_MAX    64
> > +
> >  static struct workqueue_struct *virtio_vsock_workqueue;
> >  static struct virtio_vsock __rcu *the_virtio_vsock;
> >  static DEFINE_MUTEX(the_virtio_vsock_mutex); /* protects the_virtio_vsock */
> > @@ -633,6 +639,8 @@ static void virtio_transport_rx_work(struct work_struct *work)
> >  {
> >       struct virtio_vsock *vsock =
> >               container_of(work, struct virtio_vsock, rx_work);
> > +     struct sock *batch_sk = NULL;
> > +     unsigned int batch_pkts = 0;
> >       struct virtqueue *vq;
> >
> >       mutex_lock(&vsock->rx_lock);
> > @@ -685,11 +693,41 @@ static void virtio_transport_rx_work(struct work_struct *work)
> >                       /* Force virtio-transport into global mode since it
> >                        * does not yet support local-mode namespacing.
> >                        */
> > -                     virtio_transport_recv_pkt(&virtio_transport, skb, NULL);
> > +                     if (hdr->op != cpu_to_le16(VIRTIO_VSOCK_OP_RW) ||
> > +                         hdr->type != cpu_to_le16(VIRTIO_VSOCK_TYPE_STREAM)) {
> > +                             if (batch_sk) {
> > +                                     release_sock(batch_sk);
> > +                                     sock_put(batch_sk);
> > +                                     batch_sk = NULL;
> > +                                     batch_pkts = 0;
> > +                             }
> > +
> > +                             virtio_transport_recv_pkt(&virtio_transport,
> > +                                                       skb, NULL);
> > +                             continue;
> > +                     }
> > +
> > +                     if (!virtio_transport_recv_pkt_batch(&virtio_transport,
> > +                                                          skb, NULL,
> > +                                                          &batch_sk)) {
> > +                             batch_pkts = 0;
> > +                             continue;
> > +                     }
> > +
> > +                     if (++batch_pkts >= VIRTIO_VSOCK_RX_BATCH_MAX) {
> > +                             release_sock(batch_sk);
> > +                             sock_put(batch_sk);
> > +                             batch_sk = NULL;
> > +                             batch_pkts = 0;
> > +                     }
> >               }
> >       } while (!virtqueue_enable_cb(vq));
> >
> >  out:
> > +     if (batch_sk) {
> > +             release_sock(batch_sk);
> > +             sock_put(batch_sk);
> > +     }
> >       if (vsock->rx_buf_nr < vsock->rx_buf_max_nr / 2)
> >               virtio_vsock_rx_fill(vsock);
> >  out_nofill:
> > diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> > index bebf63115b263..8764405c07c4b 100644
> > --- a/net/vmw_vsock/virtio_transport_common.c
> > +++ b/net/vmw_vsock/virtio_transport_common.c
> > @@ -1787,10 +1787,21 @@ virtio_transport_find_socket(struct sockaddr_vm *src,
> >       return sk;
> >  }
> >
> > +static bool
> > +virtio_transport_recv_pkt_set_owner(struct sk_buff *skb, struct sock *sk)
> > +{
> > +     if (skb_set_owner_sk_safe(skb, sk))
> > +             return true;
> > +
> > +     WARN_ONCE(1, "receiving vsock socket has sk_refcnt == 0\n");
> > +     return false;
> > +}
> > +
> >  /*
> > - * The caller holds sk's socket lock.
> > + * The caller holds sk's socket lock. Return false if socket/source validation
> > + * rejects the packet.
> >   */
> > -static void
> > +static bool
> >  virtio_transport_recv_pkt_locked(struct virtio_transport *t,
> >                                struct sk_buff *skb, struct sock *sk,
> >                                struct net *net)
> > @@ -1813,7 +1824,7 @@ virtio_transport_recv_pkt_locked(struct virtio_transport *t,
> >            !vsock_check_source(vsk, &t->transport, &src))) {
> >               (void)virtio_transport_reset_no_sock(t, skb, net);
> >               kfree_skb(skb);
> > -             return;
> > +             return false;
> >       }
> >
> >       space_available = virtio_transport_space_update(sk, skb);
> > @@ -1846,6 +1857,8 @@ virtio_transport_recv_pkt_locked(struct virtio_transport *t,
> >               kfree_skb(skb);
> >               break;
> >       }
> > +
> > +     return true;
> >  }
> >
> >  /* We are under the virtio-vsock's vsock->rx_lock or vhost-vsock's vq->mutex
> > @@ -1892,10 +1905,8 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
> >               goto free_pkt;
> >       }
> >
> > -     if (!skb_set_owner_sk_safe(skb, sk)) {
> > -             WARN_ONCE(1, "receiving vsock socket has sk_refcnt == 0\n");
> > +     if (!virtio_transport_recv_pkt_set_owner(skb, sk))
> >               goto free_pkt;
> > -     }
> >
> >       lock_sock(sk);
> >       virtio_transport_recv_pkt_locked(t, skb, sk, net);
> > @@ -1912,6 +1923,72 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
> >  }
> >  EXPORT_SYMBOL_GPL(virtio_transport_recv_pkt);
> >
> > +bool virtio_transport_recv_pkt_batch(struct virtio_transport *t,
> > +                                  struct sk_buff *skb, struct net *net,
> > +                                  struct sock **batch_sk)
> > +{
> > +     struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
> > +     struct sock *sk = *batch_sk;
> > +     struct sockaddr_vm src, dst;
> > +
> > +     vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
> > +                     le32_to_cpu(hdr->src_port));
> > +     vsock_addr_init(&dst, le64_to_cpu(hdr->dst_cid),
> > +                     le32_to_cpu(hdr->dst_port));
> > +
> > +     if (sk && !vsock_connected_match(vsock_sk(sk), &src, &dst, net)) {
> > +             release_sock(sk);
> > +             sock_put(sk);
> > +             *batch_sk = NULL;
> > +             sk = NULL;
> > +     }
> > +
> > +     if (!sk) {
> > +             sk = vsock_find_connected_socket_net(&src, &dst, net);
> > +             if (!sk)
> > +                     goto recv_pkt;
> > +
> > +             if (sk->sk_type != SOCK_STREAM) {
> > +                     sock_put(sk);
> > +                     goto recv_pkt;
> > +             }
> > +
> > +             lock_sock(sk);
> > +             *batch_sk = sk;
> > +     }
> > +
> > +     trace_virtio_transport_recv_pkt(src.svm_cid, src.svm_port,
> > +                                     dst.svm_cid, dst.svm_port,
> > +                                     le32_to_cpu(hdr->len),
> > +                                     le16_to_cpu(hdr->type),
> > +                                     le16_to_cpu(hdr->op),
> > +                                     le32_to_cpu(hdr->flags),
> > +                                     le32_to_cpu(hdr->buf_alloc),
> > +                                     le32_to_cpu(hdr->fwd_cnt));
> > +
> > +     if (!virtio_transport_recv_pkt_set_owner(skb, sk)) {
> > +             kfree_skb(skb);
> > +             goto release;
> > +     }
> > +
> > +     if (!virtio_transport_recv_pkt_locked(t, skb, sk, net) ||
> > +         sk->sk_state != TCP_ESTABLISHED || sock_flag(sk, SOCK_DONE))
> > +             goto release;
> > +
> > +     return true;
> > +
> > +release:
> > +     release_sock(sk);
> > +     sock_put(sk);
> > +     *batch_sk = NULL;
> > +     return false;
> > +
> > +recv_pkt:
> > +     virtio_transport_recv_pkt(t, skb, net);
> > +     return false;
> > +}
> > +EXPORT_SYMBOL_GPL(virtio_transport_recv_pkt_batch);
> > +
> >  /* Remove skbs found in a queue that have a vsk that matches.
> >   *
> >   * Each skb is freed.
> > --
> > 2.53.0
>
> This all LGTM, though I do think Sashiko's item is worth resending.
>

Sounds good, I'll add a check to avoid the extra lookup and resend v9.

> Best,
> Bobby
