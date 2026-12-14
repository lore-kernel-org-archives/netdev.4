Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797238556;
	b=1rdzBPSmi039f7DZQGSD/i91yU/5CQEAmk5n5HgenhiHofr9OgIN3QX8he7IJcX5+bYE
	 rJ4VtlzKb/Q6lsjkzKGTOR1wMnGw3GffuH8LLTBbhuPlBgUI1Ws4pyHbej6lDmu92D12/
	 Jg+y1smPzGJZ17j3+2TPk862VHIPP44ydVzX15de7IU362j92rtmsH/fPDlMGUORp7cqZ
	 OJTU+nPQ8IyLFiD19uYUC0JGvUQfMu8QWBcAP44cyTv/ABr1z6rhMZpPCr4T+rIKIpMbn
	 oYU/pR0g/9d23W5wvH4WvQS3QB0mPbMCQIkTyZpp42G3bLoVBu2tW98KGICHeea6z4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hYwcWO84q+XzL8oQgBKVQJpooKs0kvRLKiwnvwNwKpc=;
	b=0I+BhILrVjsLEnYIiEtHvnA0y1cQ2oKOIa9Qj7BrJUGX17VPHShvE6V0FEJU4texukTx
	 rOq/I370gpaPoXCxqQReV9stxo48UAPCpRKuNCXj1o+1Hx2S4q1ue5B2CaARl16CoQd1I
	 DrT3ygcEKhWzCSEyw2nNrKHJk2qd2FI8LE79uzFrOng5EDOSlePcxXfidmg5NFxPmPIAS
	 4L4GAe6YX/vs3yZXGBSz6fJMm/BGjrtKVnsWmBhu2AT+qudUelEUdKrdA/icbsDdV/ByH
	 Y7KQ7dOmtis+SFqdr/z4MKnpzyrmg4t9JyxMS/7W/4+wdf6+V2Qy+oVEXkJCPjKu2AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pAR2xwYa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C71606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 08:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pAR2xwYa
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso1772814a91.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 00:55:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797238555; cv=none;
        d=google.com; s=arc-20260327;
        b=YZopJ5sXJNhZItsO1crA4ZPcsmEFaf6pVc3HXiuhxyyPxNXAlfkaGYcxj4K9M553vU
         sRWxq/eHhb2SydradgKmy1ldr+QKjWHejKTuuuP+Ie+p2OB7tZ/oOX80Czr5FwISAgnK
         N1zLymkeKE6zeNTBZqYHTxf2EIVylCkOeWDQGZ/HcRsq1EiMdPo2n3lK+9WDy/fA45IQ
         R+RZsT5Eh9P9eQmz4eqtFYi8MNA+GCtPTGmLPxZD6g1kxKQynfxDjZuWxBjwSYSm5Hij
         HmCOqXtUQj6dW3gTrAS3oagiQtJUbNTU2A13WnLI70ONJPTd82RjJcaDuf/QO6Kth6Ec
         2DnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hYwcWO84q+XzL8oQgBKVQJpooKs0kvRLKiwnvwNwKpc=;
        fh=/swPAHdSzNrzRMmZkQP14/iWrqQs30x1ismb84FV3vg=;
        b=PfrxmbTzPxvQGjCRsIN1dyANG3bJFlTaO9RVWdFdlneDSxekkA2aPOduY4yKwMPhGO
         Q4oJxGSfT2ToV/l3RxPTg5pLPsM7KI+UzTOQ0sOpeuRweEuEeOsGKBOq+gowsIMqdnH1
         L01tJbQ+mTsH1AR9iPzMFUYZ/1QFzNyvMWC8po0liysOsPCeTCTrstbcMLljXParZv7J
         /7V2QqGCaFaMH/+jKCGFFDX28sESdmqS4nScwk2tTTBWmrXxxrtFCR+uXNSX6b7w+cdW
         TErE2WLlmPgmeypPaMytnAd0/o4IYfgajUrU0RIRUVbmURdFczZs0UtZOY9zKI9vKfLe
         ZCZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797238555; x=1797843355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hYwcWO84q+XzL8oQgBKVQJpooKs0kvRLKiwnvwNwKpc=;
        b=pAR2xwYacjTCQsSv5rVckVvGZDN9484YC6siMJKkd6f1nik3s1yOLL/UBbtvGXmFaG
         q5NdUF4mVaAQA0Vdg5P1QsnPnPoaJvISUp8/CLKGKmg9QufCPW10Zl5QVcDT6WcWYAtZ
         iwKooby0/72tbTjFk8MAdoZDuowDhHUZU5erPcoZhfzZPx2z7CXYTwgY1mJUCk4E5dzO
         lt1jgN7gPvznv7F0dyKqTHVBoAhgoAiWVOoR5qDVOEjDoJAkIjCh/CWvgR7UBDHktfhx
         I9g8qReRd9Wile49mO+L6Yb1BBtI8D/HnOXWBEyMBgp90FNjJu1abiPAH3EOgB2lscZj
         ZDIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238555; x=1797843355;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hYwcWO84q+XzL8oQgBKVQJpooKs0kvRLKiwnvwNwKpc=;
        b=k+wPQC+Kk+DxiEVDUII2WGZr0knlgBCU6XL8vYXg6yyRFwv2m3la8F7r0miYs0w7QI
         rMXOFovmClFtE3ZHh4w8lFdDlT/USxmbMaq2on0enWXZJWjDUGKR+NLG05WALyNmtqnC
         yBSFIyhnFn7xGlW9sYoqhzlma6nN2L0Q3xWTTD2UYBWaltJyJ+Sm90+Jc190nsy2xDAM
         yHvOv/z+elRQZGnI92g50HaCp3R0IPBKtBt0z2KrkiKHR6AByn+Vq1pFzzplJwp9Miww
         mDdxRbBaozXo0VhcqYBwJz4BaxYUE7qmB/9xmxA5OwXyphfO21LDDbWsqtHcRdncttt1
         KYaw==
X-Forwarded-Encrypted: i=1; AL+hErG99aYUHmcofOhPuv9uFPFHPBqlm/TXMPyPmr0u7+yKZyOlZ6eSzAYZOQiDOywKXK+dSo7XNKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyxZHJ0Gmk651EAxL7ftybSL7YZa9O8c3PbrEjbt27IALVEVWq
	vCsPQNaxkUyLPX6bt/XlJkMJmbNiRVeuYONDBri3Len1hhmYbYRxdr6oH33yc1xXHRER7VBiM7B
	OUsVVVFTl0P6v3iP3Kgh79ogHfhH5Uqc=
X-Gm-Gg: AZFdTZewB52+J6s4bGbXYwZeLbBtcWd3DmoCk9HPtw3lJWnzUYll4GtbCpjA1Fz6pAy
	jwCczS3b42NKNeImxXgjx4PpC1bVYslppk4LHaj2WGQO0Fdn9al84sHyrP1QMUmyhXAqUC4PZg9
	7Onu+PEsD2tvvhuNUu8mnmIIXZD4ko8eibEdAbK8H1znOsLJzOXvkNvY+tyKnNlUhPyUlTEKuiE
	lqGlsGdpAzxe6iW6jqVXBhHLFr2McvAh7xz0Y3MYJu/xdX/rqhyEkZceILs5kCV2YGCFUXYNEJd
	NHk5iEi2EX8MAIvROIAXWdrvYThmwVMepwRgMhFQBrEGq6pNR1pUXcl4E5IcGSsykfbbMvu9HBp
	d5RJxnMq5NdZ5aANpNUVQeISl6Sayc17xn47U6RmfVIGiS0Xd8a4Kt5tD6SMc
X-Received: by 2002:a17:90a:dfcd:b0:3b8:ba8a:f10b with SMTP id
 98e67ed59e1d1-3b8e9d2f593mr4252084a91.1.1797238555100; Mon, 14 Dec 2026
 00:55:55 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-3-magnus.karlsson@intel.com> <87qzfpumxm.fsf@all.your.base.are.belong.to.us>
 <CAJ8uoz2PqPUSH5AACY9rjV8ALwhaLYe9qNbdPwcsF=OeRoBxEQ@mail.gmail.com> <878q1wt734.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <878q1wt734.fsf@all.your.base.are.belong.to.us>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Mon, 14 Dec 2026 09:55:42 +0100
X-Gm-Features: Aa3M54r_-VRz8r5cLTGjZyN5W3wie8Vv0o8-JJ32MyUWS2BGGj5QqD5IXJjZIyE
Message-ID: <CAJ8uoz1-5g_32162dADFYSJyYyPfJXXXmjFRErMdSPT+Hvi8gg@mail.gmail.com>
Subject: Re: [PATCH net-next v2 02/11] xsk: add USO support for zero-copy drivers
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, netdev@vger.kernel.org, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org, 
	anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
	jacob.e.keller@intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 at 12:00, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wrot=
e:
>
> Magnus Karlsson <magnus.karlsson@gmail.com> writes:
>
> > On Thu, 10 Dec 2026 at 17:20, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> =
wrote:
> >>
> >> Magnus Karlsson <magnus.karlsson@intel.com> writes:
> >>
> >> > Let zero-copy drivers offer the UDP Segmentation Offload (USO) that =
the
> >> > previous patch added for copy mode. Drivers advertise support with
> >> > tmo_supports_uso in their xsk_tx_metadata_ops, which is reported to
> >> > user space as the new tx-uso-zc netdev XSK feature. A pool bound in
> >> > zero-copy mode keeps tx_uso_supported only on such drivers. Drivers
> >> > without tmo_supports_uso keep handling a USO request as invalid
> >> > metadata, so xsk_tx_metadata_request() ignores the packet's metadata=
, as
> >> > before.
> >> >
> >> > The core exports xsk_tx_uso_validate() from the previous patch and t=
hree
> >> > new helpers for drivers. xsk_tx_uso_parse() snapshots the Tx metadat=
a of
> >> > a packet, copies its header into kernel-owned memory supplied by the
> >> > driver and validates it with the validator from the previous patch, =
so
> >> > that user space cannot change the header after it has been validated=
. As
> >> > in copy mode, requests that produce more than one datagram also need
> >> > NETIF_F_GSO_UDP_L4 on the device and must be within its GSO limits,
> >> > gso_max_segs and gso_max_size or gso_ipv4_max_size, or the request i=
s
> >> > dropped. Launch time is not supported
> >> > in zero-copy mode. xsk_tx_uso_prepare_headers() prepares the copied
> >> > header for hardware segmentation, by clearing the IP length and chec=
ksum
> >> > fields and removing the aggregate length from the UDP checksum seed.
> >> > xsk_tx_invalid_descs() lets a driver count dropped requests in
> >> > tx_invalid_descs. With a shared UMEM the owning socket is unknown, s=
o
> >> > they are then only counted when a single socket transmits on the poo=
l.
> >>
> >> Sorry for the slow turnaround, Magnus! This patch had me thinking abou=
t
> >> userland discoverability/feature support, and default behavior. More
> >> later...
> >
> > No worries and thanks for the review.
> >
> >> [...]
> >>
> >> > diff --git a/Documentation/networking/xsk-tx-metadata.rst b/Document=
ation/networking/xsk-tx-metadata.rst
> >> > index 5a002ddbb1af..984618fe8b42 100644
> >> > --- a/Documentation/networking/xsk-tx-metadata.rst
> >> > +++ b/Documentation/networking/xsk-tx-metadata.rst
> >>
> >> > @@ -237,6 +259,13 @@ Query the ``xsk-features`` attribute in
> >> >  - ``tx-timestamp``: device supports ``XDP_TXMD_FLAGS_TIMESTAMP``
> >> >  - ``tx-checksum``: device supports ``XDP_TXMD_FLAGS_CHECKSUM``
> >> >  - ``tx-launch-time-fifo``: device supports ``XDP_TXMD_FLAGS_LAUNCH_=
TIME``
> >> > +- ``tx-uso-zc``: driver supports ``XDP_TXMD_FLAGS_USO`` in zero-cop=
y mode
> >> > +
> >> > +``tx-uso-zc`` reports driver capability. In both modes, segmentatio=
n is
> >> > +also switched by the device's ``tx-udp-segmentation`` feature, subj=
ect to
> >> > +the limits described in the UDP Segmentation section. A driver may =
also be
> >> > +unable to offer USO in some configurations and then ignores USO req=
uests,
> >> > +as drivers without ``tx-uso-zc`` do.
> >>
> >> With timestamps we can lose the timestamp but still send a valid packe=
t.
> >> With launch time, it can go out at the wrong time. And with checksums,
> >> we can send a packet with a bad checksum if the driver doesn't do the
> >> offload. So our TX metadata already has some loose semantics.
> >>
> >> For the sake of discussion: I wonder if we really want another footgun=
?
> >> With USO, ignoring the request changes the packet layout itself. I mea=
n,
> >> we can end up with unsegmented packet w/o checksum?
> >
> > Yes, and you are right we do not want this. We want the same semantics
> > as in copy-mode: a request is either segmented by the device or
> > dropped and counted. So strict semantics it is.
> >
> >> Could the feature bit reflect the actual configuration instead? Or wou=
ld
> >> that need a per-queue configuration, which maybe hints for a need of a
> >> query/validate interface on the socket layer?
> >
> > I do not think a feature bit would be reliable as conditions can
> > change after binding. A per-queue bit could be stale by the time an
> > application reads it due to device changes.
>
> Right... maybe just keep it for discovery, and let bind check whether
> the queue can actually do what the app needs.
>
> >> Also, could we drop and count requests that can't be fulfilled? For me=
,
> >> if a user requests an offload, and gets something else. That's...
> >> run-time debugging no one wants. I'd rather have a fail, and the app c=
an
> >> do the splitting itself if bind fails.
> >
> > Agreed. How about something like this for a v3:
> >
> > * USO becomes opt-in with a new bind flag, e.g., XDP_USE_USO or just
> > XDP_USO. Reserving Tx metadata space no longer implies USO, which
> > should answer your question for patch 4.
> >
> > * A zero copy bind fails if the driver cannot offer USO on that queue.
> > The application then finds this out by bind time and can segment the
> > packet itself.
> >
> > * After bind, a USO request that cannot be segmented is dropped and
> > counted, never sent as is.
> >
> > With this, I think your table below should have no "silently ignored"
> > rows left and zero-copy behaves like copy mode.
>
> Instead of XDP_USE_USO, maybe have one pre-bind socket option with a
> mask of required TX offloads? USO can be the only bit we support for
> now. Then, reserving metadata space wouldn't opt in. The mask says what
> the bind must support; the TX metadata still says what to do for each
> packet.

Sounds better. How about reusing the XDP_TXMD_* flags for this
setsockopt? Only USO will have an effect at the moment, but others
might want to have this "strict" feature in the future.

> If the queue can't provide USO, fail the bind so the app can split the
> packets itself. If support goes away after bind, drop the request and
> return its buffers. Don't send it unsplit...
>
> Makes sense?

Another question is the tx_offload_dropped counter. Should it count
dropped descriptors or packets? The first is always well defined even
when packets are messed up and the other counters on the Tx side are
also per descriptor. Counting packets though makes more sense from an
application point of view. Both units are already used for counters,
for example rx_invalid_descs (descriptors) and rx_dropped (packets).
What do you think?

> >> Now we have something like:
> >>
> >> Failure reason                                               Behavior
> >> ----------------------------------------------------------------------=
-------------------
> >> Too few XDP TX rings                                         USO reque=
st silently ignored
> >> TX ring configured too small for USO                         USO reque=
st silently ignored
> >> USO header storage unavailable                               USO reque=
st silently ignored
> >>
> >> USO disabled through ethtool, and segmentation               Packet dr=
opped
> >>   is required
> >> Invalid USO headers or metadata                              Packet dr=
opped
> >> Hardware segmentation limits exceeded                        Packet dr=
opped
> >>
> >> Maybe we should think about error in completion, or a more elaborate
> >> error stat?
> >>
> >> As a start I think we should be strict when a user expect offloads,
> >> rather than best effort.
> >>
> >> [...]
> >>
> >> > diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> >> > index 31658ab9d024..0dd32b3ca22e 100644
> >> > --- a/net/xdp/xsk.c
> >> > +++ b/net/xdp/xsk.c
> >> > @@ -560,6 +560,37 @@ void xsk_tx_release(struct xsk_buff_pool *pool)
> >> >  }
> >> >  EXPORT_SYMBOL(xsk_tx_release);
> >> >
> >> > +/**
> >> > + * xsk_tx_invalid_descs - account Tx descriptors rejected by the dr=
iver
> >> > + * @pool: buffer pool the descriptors were consumed from
> >> > + * @nb_descs: number of rejected descriptors
> >> > + *
> >> > + * Report descriptors that were consumed from the Tx ring but rejec=
ted by the
> >> > + * driver in the tx_invalid_descs statistic. The driver must still =
complete
> >> > + * them. With a shared umem the owning socket is unknown, so the de=
scriptors
> >> > + * are only accounted when a single socket transmits on @pool. The =
socket is
> >> > + * looked up when the drop is reported, so if a socket is closed or=
 bound on
> >> > + * @pool after the descriptors were peeked, they can be accounted t=
o another
> >> > + * socket or not at all.
> >>
> >> Hmm, so the core knows which TX ring each descriptor came from, but th=
e
> >> batch passed to the driver doesn't keep that information. If A and B
> >> share a pool and the driver rejects A's request, the helper counts
> >> nothing while both are bound. If A has been removed by then, it can
> >> charge B instead.
> >>
> >> ...now maybe this is more of an extension but, would it help counting
> >> driver rejections against the pool rather than guessing the socket? A
> >> descriptor can be valid even if the driver can't perform the requested
> >> offload. Keep that count separate from tx_invalid_descs? It tells the
> >> app that the pool had a drop, not which request failed. The completion
> >> still just returns the buffer.
> >
> > How about introducing a new error counter on the socket, for example
> > tx_offload_dropped (so it could be used by other tx offloads in the
> > future, if needed)? Or should we go with something more specific like
> > tx_uso_dropped? The drawback with the latter is that we might end up
> > with a heap of error counters as the number of tx offloads grow,
> > though it is more specific.
>
> tx_offload_dropped sounds better than a counter per offload. I'd make it
> a pool counter, though, unless we keep track of which socket submitted
> the request. Reading it via the socket is fine; sockets sharing a pool
> should see the same count.
>
> >> I think my TL;DR is -- I would like a stricter mode. If I want to use
> >> USO, I need to to behave correctly always. I also need reliable knobs =
to
> >> know what didn't go out, and why.
> >
> > Agreed. Will spin a v3 next week.
>
> Nice! Looking forward to!
>
>
> Have a nice w/e!
> Bj=C3=B6rn
