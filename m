Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341508;
	b=0BUjws4gw0BQmN45RzfT+ljuvbddt8bY2XZmYiuFrFNyV9w9VelD/PfeEAOxmj5IzObG
	 KKVftvs4AY88oM2HU8ZVEUSSi4D1tb3vMzIowjPgzS77nz7Isyq9SdC1HbjDzknhnHGQ+
	 3kxa4LxA6VlD2wZialP7d0dVHQdbOoouQpva6Zw9b63RpafZWWUVCywoomGGLdK4BSEVd
	 47xNF7h+Z35NOi4tvUOyOGJfOLt4wjbzZPLbIUN+Xfi6FQYpYbSECoRMpXW5iFH/FUt+p
	 To+AITKAQMPy9bZcAK0Ee22kyWhK2YMtB1eWd5QiBLjc3jrguHzhv+RsL8HZj8cT2dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tDWFQVYQikk+lntDxCewa0zNiG+luQdTSB3E6At/dJo=;
	b=IHQhvMyBCKYpCdfIVrGuRhnErQNX9VkVgXl2SpWNADc/meySi+Mlb9LUjLHeDH8Crn4N
	 /jO0a4A2b7GuycQjO9PQrhI7e3fNDThEgcYTvfZJ49wdtuWvfyQqJ8ZO9PZHFQShKS6ld
	 uWsrHidMrCFhMPUKFz5b6Mi4t3/Nf+Y17X5dQ8PUix1TcgttRzvCBv8uGF/HA1hmnlu1U
	 e+YSrno9nfLbixzzDx40+vfVjz2ecoGzCCA3iazKLcxJ8x2nJyni5ZJ6rbodo4bNgGNVG
	 j7yi6cQ9dJ1ahcCy+kUQNTLlRofpXChA/kAzfQ6PFZSFw9DpVqwj7bvi5XDPp+VXF6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJ9KLFyH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5613606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 13:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5613606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJ9KLFyH
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55fc7e8596fso8002671cf.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 05:31:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341507; cv=none;
        d=google.com; s=arc-20260327;
        b=TRWWEWTDaXwwpeZJCL0LKBP3Mfpsg32ehnxVbTTPUPokwmzUuD0HnpbTwjF46VrtQU
         XvjOVE0j/D5S+YhkHiv0Mt8GVLcJW5ml4BrSX/MOmGVwmtSkqgEfvz3N3TQcZOcnlMcE
         jpg+gQgM7qsM9dWaQDRwUNJUs6AW6Ood5ssw/D71L9cahsBOtSPhRfJgsTOtq7tOApDp
         JkdhFls7qQImXY5UB7E7OmZPgigLzxcHyUfumso2N1tlqv0qwd1PhrItAikX9ucInPxF
         RvvhjLD64bjS6l05ExexuDdUcH6WRJj9QxhNTH6B+7Pf7P8QYEsUbuXuU0XmlihCAwSs
         s5WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tDWFQVYQikk+lntDxCewa0zNiG+luQdTSB3E6At/dJo=;
        fh=T/OO7Hy8zkSVED7UvhEH5S5Lg5DzqbouVRxeXfjaBrg=;
        b=nEI0eKdmaPqKpj2Kc9IgJUAOP4U3Bi4WoucfVoF7yD1u1C0zMpN2Rz8CIof0YxIwod
         zThI0pbw2M665CVvafX0bAUyw7Qsc0TuUbxZL5vFVy1QLX4dZFW7GvV3XYRvQZg/7xAH
         cQ0Fm9FwUHSUobQnyjL+nr37lxDTNII07DPP2SseDtiaG+jX8boJAWKUKIRqJ+5bMDfn
         IqmQ0FXYoyhFWISeDtTO+ie1vNoMzF11D/SS3+Rdiq8R1QsiMWiJRkjtLNZIOFRoAX3A
         Mlf33THORC49+0rBwhNbH7UZzAWiw4CST7aiYDbaSwgLA2Tua18b78zlNeEX0/wYjedE
         QA8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797341506; x=1797946306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tDWFQVYQikk+lntDxCewa0zNiG+luQdTSB3E6At/dJo=;
        b=TJ9KLFyHyTs0i5yazu887o4x8tsxBkCxFP7zKwZ0BBWtK88zfLHFuBUCjL0E/pNkh7
         8LrSovoHdFGeoHHwjs/K1AmIlyZjIoy04ZEBv6Hu/pxIjQdKSJvZ6M+VZjaDQ5XNbA6X
         /6+XCMuZx8gA2AYv3PvZJtAEqUbV0irELcWCfSgKBwoJj5ABOV1rcKNny58OJ0KLKWFQ
         t4KE/4oOEurE0hjEbpu3F3SIbAhfy0ULoxkhMrET8Omj5/tVdEk25+tS8sSb4MdbW01i
         Sho420nw6XmqiG3N2qe1ouDPLGtdeqEgasKXW3yXx+C+srUWw6ZtzW7z+h4o01nZvzvn
         w1iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341507; x=1797946307;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tDWFQVYQikk+lntDxCewa0zNiG+luQdTSB3E6At/dJo=;
        b=v11KUCFuvx+rZxS24gc1rX2cZZHbUqzs7qSB3yzW2O7csps3wZvlGendUEYW7u6GBy
         LhCG3gwGcYs9Qbhwt0cuidTEn33J8Jb6dl79EhVkZHHGb9fuxh1C+Hz6/VVmwsRwMTEr
         oBEDS7FZmSe/PrpLpzBtf3Ku4sLVhPm/Hog47U5K/mo5UQJXTYrOCIZx0kGdjx46XcvS
         t7UFYRRkkeJ/HF0+zfct+vB6kMzVnE1f/rUbDuQF29tk7jLRBAQd5dd9lwH+Fbu3cfaa
         ERVVEIAQUw7qtrfBFA+JNB7kgfnmwrt45f027BYXVOqDiw+dYHEKVJ1+Ok89gN+EaG2n
         WQNg==
X-Forwarded-Encrypted: i=1; AL+hErEauuJOdm0sb48c0FIehF8PDMLGfCuDnO/qqivQUYxflV8VZXAAka6TFUqhGz4Ye+LKI15et6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0JdYWxjABRLtKpXV+yCCf/brhsSq4IO3waj6kPYz/O47JQtmb
	C+pyZnwtfHreDxvFAIlUfneIu9Inzc/r2l/hSYQe8pA2KH8RB2j5Lls2tSaTGEkn5t+6YOzEEQj
	XwOCsVAOP2Q7Vhfad8ZKjqLGpEO9nBcg=
X-Gm-Gg: AZFdTZcwOzkagROJi0yCsOzQrPelu3L8pJTdwyRDvwAaP5wirmwNd7cQpv3YrgadeWA
	FXVaXe1Eopd6IPktTT2/8VBBjTMJHdz+WSpUIkoo+Dj9aROY0dJnyt4INLsOuyxf+87eq1VIIiT
	SUepa0ENtKsE8azmuD1Ju8y2oGFX9v7Ah8Gl1yC05WQjxsMnMYfheS5p+/bLqotMdpRsMwpXtht
	xKYx2h9I0+0mCfeXYstipz8If95ET270fRgTpm/5v/apdX7EvESF1MQDvHnJGRinF32t2IQkiX3
	ofOdmGncgX6siaM+FamV4q9czcVIhkQIAElFeAU6iYB75poHGd1UuEvCa23v20nKfIMhvPUm1kf
	x948bxgOqf0DZ/8xt89eNET1mPwjv2GriwwfP2tVC7Z6GnAEyfcGhCKNOTw==
X-Received: by 2002:ac8:6549:0:b0:536:e29:e774 with SMTP id
 d75a77b69052e-55eab5fcb1fmr171719981cf.77.1797341504605; Tue, 15 Dec 2026
 05:31:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211025655.17892-4-physicalmtea@gmail.com> <179731547525.3136.9935476033637926237@kernel.org>
In-Reply-To: <179731547525.3136.9935476033637926237@kernel.org>
From: Jia Jia <physicalmtea@gmail.com>
Date: Tue, 15 Dec 2026 21:31:07 +0800
X-Gm-Features: Aa3M54rml-_ZNZGQHJp_xJZiBdcQgY6uQG9HOBXcm91GccA7Sl9C0_cTx1WE930
Message-ID: <CAJwVaMJ3coybfYQq09ZdL67Mn0LCAx=BtpL+aGyBywcpvODBSQ@mail.gmail.com>
Subject: Re: [PATCH net-next v9 3/3] vsock/virtio: amortize RX socket locking
 for stream packets
To: netdev-bot+sashiko@kernel.org
Cc: sgarzare@redhat.com, bobbyeshleman@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, xuanzhuo@linux.alibaba.com, 
	stefanha@redhat.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] virtio_transport_rx_work() (net/vmw_vsock/virtio_transport.c)
>   now keeps lock_sock() on an established STREAM socket for up to=E2=80=
=A6
> - [Medium] When virtio_transport_rx_work() reaches the 64-packet cap, it
>   calls release_sock(batch_sk) and then, on the next iteration, takes=E2=
=80=A6
> - [Low] When the connected lookup misses,
>   virtio_transport_recv_pkt_batch() runs the same lookup twice.
>
> --
>
> vsock/virtio: amortize RX socket locking for stream packets
>
> With this commit, the guest virtio-vsock RX worker keeps the connected
> lookup reference and lock_sock() on an established STREAM socket across a
> run of up to 64 RW packets for the same flow. The batch ends on a flow
> change, non-RW traffic, a socket state change, or the 64-packet cap. A
> connected lookup miss falls back to virtio_transport_recv_pkt().
>
> > diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_tr=
ansport.c
> > index 4f9aa9c4c3aa5..a21579c4d2650 100644
> > --- a/net/vmw_vsock/virtio_transport.c
> > +++ b/net/vmw_vsock/virtio_transport.c
> > @@ -22,6 +22,12 @@
> >  #include <linux/mutex.h>
> >  #include <net/af_vsock.h>
> >
> > +/*
> > + * Bound the number of packets processed while an RX worker owns a soc=
ket
> > + * lock. The 64-packet policy uses VHOST_NET_BATCH as a reference.
> > + */
> > +#define VIRTIO_VSOCK_RX_BATCH_MAX    64
>
> [Severity: Medium]
>
> How does this interact with the af_vsock paths that take lock_sock(sk) on
> the same socket?
>

Those paths use the same socket lock, so they can wait longer while
the RX worker processes a batch. That's the trade-off for fewer
lookups and lock/unlock calls.

The ping-pong results in the cover letter show no noticeable mean
RTT regression at 64B, 256B and 4K. These tests cover request/response
latency; they don't measure waiter latency under sustained RX load.

> Before this patch, virtio_transport_recv_pkt() took and dropped the socke=
t
> lock once per packet. Now each of these can wait for a whole batch instea=
d
> of one packet:
>
> - the connectible branch of vsock_poll()
> - vsock_connectible_sendmsg()
> - __vsock_connectible_recvmsg()
> - vsock_connectible_wait_data(), when it takes the lock again after a
>   wakeup
> - shutdown, setsockopt, getname and release
>
> VIRTIO_VSOCK_DEFAULT_RX_BUF_SIZE is SKB_WITH_OVERHEAD(1024 * 4), so 64
> packets is about 237 KB. VSOCK_DEFAULT_BUFFER_SIZE is 256 KB.
>
> One batch can therefore queue almost a full receive buffer, and fire its
> sk_data_ready() wakeups, while the woken reader is still blocked in
> lock_sock(). Credit updates driven by the reader's dequeue are delayed by
> the same amount.
>
> The commit message only covers cheaper lookup and lock/unlock. Could it
> also describe this trade-off? Latency, request/response, bidirectional or
> poll()-based results would help, since the vsock_perf poll()+read()
> receiver was replaced with a custom blocking recv() receiver.
>
> The commit message also has this table:
>
>     Fixed-syscall stress test
>     (receiver recv() size =3D sender write size; Gbit/s):
>
> At 64K it shows:
>
>            recv() calls (baseline/series): 50990/33103
>
> 2G/64K is 32768, so the series reader gets almost full-size reads. The
> recv() count is not fixed for payloads of 4K and above.
>
> Could part of the reported gain come from the reader being held off longe=
r
> and reading larger chunks, rather than only from cheaper lookup and
> locking?
>

At 4K-64K, larger reads and fewer recv() calls can contribute to the
end-to-end gain. At 64B-1K, however, both baseline and series make
1,048,577 recv() calls in the AB/BA benchmark while throughput still
increases by 91%-129%. A full batch of 64 same-flow packets needs one
connected lookup and one lock_sock()/release_sock() pair instead of 64,
so the gain is not just from fewer recv() calls.

> [ ... ]
>
> > @@ -685,11 +694,45 @@ static void virtio_transport_rx_work(struct work_=
struct *work)
>
> [ ... ]
>
> > +                     prev_batch_sk =3D batch_sk;
> > +                     if (!virtio_transport_recv_pkt_batch(&virtio_tran=
sport,
> > +                                                          skb, NULL,
> > +                                                          &batch_sk)) =
{
> > +                             batch_pkts =3D 0;
> > +                             continue;
> > +                     }
> > +
> > +                     if (batch_sk !=3D prev_batch_sk)
> > +                             batch_pkts =3D 0;
> > +
> > +                     if (++batch_pkts >=3D VIRTIO_VSOCK_RX_BATCH_MAX) =
{
> > +                             release_sock(batch_sk);
> > +                             sock_put(batch_sk);
> > +                             batch_sk =3D NULL;
> > +                             batch_pkts =3D 0;
> > +                     }
>
> [Severity: Medium]
>
> Does this cap actually let a waiting task take the socket lock?
>

The 64-packet cap bounds each uninterrupted lock hold, but it does not
guarantee handoff to a waiter; lock_sock() provides no such guarantee in
the per-packet path either. Keeping the socket locked across a batch
avoids repeated lookups and lock/unlock calls, at the cost of fewer
opportunities for other socket users to acquire the lock. Each RX worker
invocation is still bounded by the posted RX buffers, since refill only
happens at out:.

> After release_sock() here, the next loop iteration runs only these steps
> before virtio_transport_recv_pkt_batch() calls lock_sock(sk) on the same
> socket again:
>
> - virtqueue_get_buf()
> - the length checks
> - virtio_transport_deliver_tap_pkt()
> - vsock_find_connected_socket_net()
>
> lock_sock() does not hand ownership to a waiter. A task woken by
> release_sock() still has to be scheduled and recheck ownership:
>
> net/core/sock.c:__lock_sock() {
>         for (;;) {
>                 prepare_to_wait_exclusive(&sk->sk_lock.wq, &wait,
>                                         TASK_UNINTERRUPTIBLE);
>                 spin_unlock_bh(&sk->sk_lock.slock);
>                 schedule();
>                 spin_lock_bh(&sk->sk_lock.slock);
>                 if (!sock_owned_by_user(sk))
>                         break;
>         }
>         ...
> }
>
> If the RX worker already owns the lock again, the waiter goes back to
> sleep. The gap lasts about one packet's processing time, which is often
> shorter than a cross-vCPU wakeup. The loop has no cond_resched() and no
> waitqueue_active(&sk->sk_lock.wq) check.
>
> Before this patch, a waiter got this window after every packet.
>
> Can a blocked recvmsg(), close()/shutdown(), setsockopt(), or vsock
> delayed work such as close_work or connect_work now be kept out until
> rx_work finishes? That happens when the virtqueue is empty, the flow
> changes, or a non-RW packet arrives.
>
> The wait is bounded by the RX buffers posted at entry, because refill onl=
y
> happens at the out label. Even so, it can be much longer than the
> 64-packet ownership interval the commit message describes.
>
> [ ... ]
>
> > diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/vi=
rtio_transport_common.c
> > index bebf63115b263..8764405c07c4b 100644
> > --- a/net/vmw_vsock/virtio_transport_common.c
> > +++ b/net/vmw_vsock/virtio_transport_common.c
>
> [ ... ]
>
> > @@ -1912,6 +1923,72 @@ void virtio_transport_recv_pkt(struct virtio_tra=
nsport *t,
>
> [ ... ]
>
> > +     if (!sk) {
> > +             sk =3D vsock_find_connected_socket_net(&src, &dst, net);
> > +             if (!sk)
> > +                     goto recv_pkt;
> > +
> > +             if (sk->sk_type !=3D SOCK_STREAM) {
> > +                     sock_put(sk);
> > +                     goto recv_pkt;
> > +             }
>
> [ ... ]
>
> > +recv_pkt:
> > +     virtio_transport_recv_pkt(t, skb, net);
> > +     return false;
> > +}
>
> [Severity: Low]
>
> When the connected lookup misses, or finds a socket that is not
> SOCK_STREAM, does this run the same lookup twice?
>
> virtio_transport_recv_pkt_batch()
>   vsock_find_connected_socket_net()      <- takes vsock_table_lock, misse=
s
>   virtio_transport_recv_pkt()
>     virtio_transport_find_socket()
>       vsock_find_connected_socket_net()  <- same src/dst again
>       vsock_find_bound_socket_net()
>
> So every RW/STREAM packet without a connected match takes vsock_table_loc=
k
> twice. Examples are packets for a flow that was just closed, which get an
> RST reply, and type mismatches.
>
> The commit message says a miss "falls back to the existing receive path"
> but does not mention the repeated lookup. Could the fallback skip the
> connected lookup that was already done, or could the commit message note
> it?
>

The fallback repeats the connected lookup on a miss or a
socket-type mismatch. Packets matching an active batch reuse the
socket without another table lookup.

I'd keep the existing receive path as the fallback rather than add
a parameter to virtio_transport_recv_pkt() just to skip this lookup.

> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261211025655.17892-1-physicalmtea%40gmail.com
