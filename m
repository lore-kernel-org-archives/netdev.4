Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977560;
	b=3MPUJ+hVS50sOnm5Rnhi24EYwe1c2XxHqI5fdt49AtvaMJMNZ9GMpSzQbtGDt1TLlZBP
	 IgXt0pYT2lG+3qVJy4tbRDVQ24ydC8iMhm+jr44ESetZYYbB3TVI3k/cY6PwiWFvqw1R2
	 G6W9QYMrca/bUXYi0cEK2vwniAXcToc+cflREHs6WySnPVyr0Tj8x6T6uACn5euMKq9EJ
	 VJxBJE3znSTWFjsRz7c83Qrqzosr4yizwje4paTIcjIUwLuuBjUvajkYNmIaGgCNhCWuS
	 wwfZdrz7Vdkfa61M/rittEY8UKLuhS0ndLnboPgl4Mdvp7POwOhkd9+SWRjGmjNaetA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XxYhpXCJGRhFJihsfbkejgbX1adlWh/CtBbuCvPbb6s=;
	b=cPTpCyh/sJu8cJz8JlT7AN4gcIayAtbb14PzsIsq5Bzvn68Ms3DAI2DWUwIlqvAG3rsn
	 EgNCUW4MNL3zRAYXw3sslW5Asn/G3bS7axWIhNDu5U4IrN9Z5YkDp31x+UjuERVvzbwyf
	 m6IDWnlRwakxkpLIvCs37erjj33MwZpA5UsFRFYwv4qWDYyJR5o1JIniRde8G3sz6JI9l
	 myYvRBrmR7DUnRz3S11qtgjOMFtttzH+7dxTfs6vRYabv36HQKC/loOfc7gYwZJsca4av
	 ah4/xTmXzdK/HkNr8id4B5OEjuxM7wfcu4wjzXZuAEp8sySF0K7dRj/TbP21HijOzIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQtvo3O5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D2C606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQtvo3O5
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce150734d53so356086a12.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 00:25:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796977559; cv=none;
        d=google.com; s=arc-20260327;
        b=EB2C7yh26U3QXfaYXWJCW/PtB2VpZP0iMigldd9BtC6F7ccbaYBYIbULmwwAlEVXoW
         9LjEiuxhVU7pVMcacT/sc+3U94AIx3PomG5l0O74EDzMCHIXsPrAJImAUHVRM5t27vyt
         INGqctDybXCmK/R2imicl/tCZ9/d8BKu0/NdTFAlA8ocCh8HoBzoBvTDZDjob71sYlYl
         pmbG5LNWKYUJHrbzGhX+9MtVMZUAeNPgqkhhdf6plFYnl3dXJFQ0RavqEnPhfvJ6qjPp
         YJuYbypElkQDFQh2E12qliTA3fj8JdWnZszXcJ8KgXRHaH9oBTmbr5qmnkrZIxt7BmT9
         kiDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XxYhpXCJGRhFJihsfbkejgbX1adlWh/CtBbuCvPbb6s=;
        fh=+MofSZe/XvVSJhogwuuI+fAhxoADwH9qsYJy7Pocr54=;
        b=HXL33tzWBgLfQff60hfOOCRzeX1yYlZLLZWbinilxCtbOMTPs4eCFCBXqpKjx5h8Xx
         /3pfh5PLACXCcXk3PekTAhVl7lkSVMSc2c/b41uZugdLVZQrZUIj5n1Sy3CnH00IkisM
         WUjfx6mt/xL/LWfaymAdHecmvDlZaS7cHV3OjumI8WJgOgZiieBsjGoXXfZTK24kx9eW
         n1xeZeu22a2pBA6IQ3OCYBIxoJkKBSO09HJT0BESw6JmfsUjHz9TH0ba5o9ZI+Z57cbo
         tQVmIbjG1x9emAG+OkPRvS4/eY7b0wVJ/VGIE+cv6yWhB7do269CyMZDGUwadd3o3zZu
         OAAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796977559; x=1797582359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XxYhpXCJGRhFJihsfbkejgbX1adlWh/CtBbuCvPbb6s=;
        b=hQtvo3O5ZskPtsgDMz+O8H2+S8M4iIRP3vKjIn5YBadG9w8QYx0/gRVIs0Iszd27jN
         nWWLBpsUWtcYZLaOOZ2rMTzS5UEVvSS+1H04yOttFj65nJAm36FLy7Ln/Uhrir+9iy3g
         XpQS3LQTSlEsmXwhpTm1lrbha2Jx3abi8cTp3h72hnJzb9OiVqZMvI1VGsq7+bkkihPj
         gmFmWCm/VQXKQK9lHGbhsQQqgZsc77PQ4xd31ACfYRQtdDaCcTE5KtDfT/PczW+wR1er
         SLje+b9rTNybF9+E7kgLAkaKDXI9rDwZoF0L43eziW64UZNFQuilH6oQGjjS1nhHjzBI
         fgyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977559; x=1797582359;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XxYhpXCJGRhFJihsfbkejgbX1adlWh/CtBbuCvPbb6s=;
        b=L63WyLiWZ5rKDBAioKLN7jC7rI4Gw6dxcyZ+64kCNNi8Jpl+NUY0uS/xy2kqyeVLj9
         hHYawkuFaZjwm986lECx7JnHlE0GtR38K5L1M7qhzFVRpV5p9RRnRR7tlZHB2lQem7L9
         oAaVVNAHe7R37adXqIINSvdQ/7UWsY3L711Bu23YwOc4WJGy+rS7jNU0qETmT5LOvk7c
         lI43HSTl40ghPxoAkg4SfzBfKlKuD5ngkR9J+/1d9CojZT9MLA678dBTEFB0BrXOSZmB
         FTv2nXknOE/ORJx+xTP4DKrvvWeI1MNnYEWYRogOocVXUA1hiuzcHbDrx+UgbxlRsa6b
         72nw==
X-Forwarded-Encrypted: i=1; AL+hErGrRNbaNuG09VJoPOuZpVcLA193zCHzuA3Sc2oNm5aF/BWD4gIYEzLTroPsb/bbxDbXBYnyeEo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ioPivR4SkJP3M4Dx+yUJWf+MDdpslG2Oldx2ur/dEB9nhwuYs
	0218J7sJs+7JZATEo+9ZJy4UI0ZEOIJINHUyQZpmlNgh037d/+/ROqRqjgwFqFAy1CYM1C3BjQM
	FBsgCUJQ/Supk0HgTJGkQDErTzPA8E8g=
X-Gm-Gg: AZFdTZf11U/HbEpugM089E/p7fjDkNdRDfbyxE8led1usb12AcCkPWCb7MhH1nUBZO7
	aJC18RpjZVWRU5DzS4vb41IP4C7vt6iMsk6xhB4fz0OXgkwDAO1o3GrQo5+FBHOVrVYft0zJQws
	ARf7n8qOLra0PlKZQMNteFMofzvWcQ5i5RG5IbaisgAY+b7R2Q4maM47D6Evs+DAEQW18sPhnqD
	S/866cYNrcfFdXcOT3slRGT8Jh/4E/dN1CQaj7v/qWgiDPVfOuFL9jGsX/4gaLO4sSIt/WmlX9O
	l5A+jUNWo996w3D1NEgLK8sCp9YnOs6UVaJFsJ0sVw+FOIkV4xVmsjAWAg6OehlggoiiYNqQcGM
	MDCwwsbOPFTkN8MrxF410uSs3qcXPkVut40Hhbl7vQna0fbeEaenEbXDqU5nf
X-Received: by 2002:a05:6a20:10d1:b0:40a:50b3:f8a9 with SMTP id
 adf61e73a8af0-41f3197d198mr2056688637.14.1796977559086; Fri, 11 Dec 2026
 00:25:59 -0800 (PST)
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
In-Reply-To: <87qzfpumxm.fsf@all.your.base.are.belong.to.us>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Fri, 11 Dec 2026 09:25:46 +0100
X-Gm-Features: Aa3M54o_XsXTEhlvJ1StFqRQUk9ko5QlplsW_WmGuG06q57rmxRXGykGhZiRnNM
Message-ID: <CAJ8uoz2PqPUSH5AACY9rjV8ALwhaLYe9qNbdPwcsF=OeRoBxEQ@mail.gmail.com>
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

On Thu, 10 Dec 2026 at 17:20, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wrot=
e:
>
> Magnus Karlsson <magnus.karlsson@intel.com> writes:
>
> > Let zero-copy drivers offer the UDP Segmentation Offload (USO) that the
> > previous patch added for copy mode. Drivers advertise support with
> > tmo_supports_uso in their xsk_tx_metadata_ops, which is reported to
> > user space as the new tx-uso-zc netdev XSK feature. A pool bound in
> > zero-copy mode keeps tx_uso_supported only on such drivers. Drivers
> > without tmo_supports_uso keep handling a USO request as invalid
> > metadata, so xsk_tx_metadata_request() ignores the packet's metadata, a=
s
> > before.
> >
> > The core exports xsk_tx_uso_validate() from the previous patch and thre=
e
> > new helpers for drivers. xsk_tx_uso_parse() snapshots the Tx metadata o=
f
> > a packet, copies its header into kernel-owned memory supplied by the
> > driver and validates it with the validator from the previous patch, so
> > that user space cannot change the header after it has been validated. A=
s
> > in copy mode, requests that produce more than one datagram also need
> > NETIF_F_GSO_UDP_L4 on the device and must be within its GSO limits,
> > gso_max_segs and gso_max_size or gso_ipv4_max_size, or the request is
> > dropped. Launch time is not supported
> > in zero-copy mode. xsk_tx_uso_prepare_headers() prepares the copied
> > header for hardware segmentation, by clearing the IP length and checksu=
m
> > fields and removing the aggregate length from the UDP checksum seed.
> > xsk_tx_invalid_descs() lets a driver count dropped requests in
> > tx_invalid_descs. With a shared UMEM the owning socket is unknown, so
> > they are then only counted when a single socket transmits on the pool.
>
> Sorry for the slow turnaround, Magnus! This patch had me thinking about
> userland discoverability/feature support, and default behavior. More
> later...

No worries and thanks for the review.

> [...]
>
> > diff --git a/Documentation/networking/xsk-tx-metadata.rst b/Documentati=
on/networking/xsk-tx-metadata.rst
> > index 5a002ddbb1af..984618fe8b42 100644
> > --- a/Documentation/networking/xsk-tx-metadata.rst
> > +++ b/Documentation/networking/xsk-tx-metadata.rst
>
> > @@ -237,6 +259,13 @@ Query the ``xsk-features`` attribute in
> >  - ``tx-timestamp``: device supports ``XDP_TXMD_FLAGS_TIMESTAMP``
> >  - ``tx-checksum``: device supports ``XDP_TXMD_FLAGS_CHECKSUM``
> >  - ``tx-launch-time-fifo``: device supports ``XDP_TXMD_FLAGS_LAUNCH_TIM=
E``
> > +- ``tx-uso-zc``: driver supports ``XDP_TXMD_FLAGS_USO`` in zero-copy m=
ode
> > +
> > +``tx-uso-zc`` reports driver capability. In both modes, segmentation i=
s
> > +also switched by the device's ``tx-udp-segmentation`` feature, subject=
 to
> > +the limits described in the UDP Segmentation section. A driver may als=
o be
> > +unable to offer USO in some configurations and then ignores USO reques=
ts,
> > +as drivers without ``tx-uso-zc`` do.
>
> With timestamps we can lose the timestamp but still send a valid packet.
> With launch time, it can go out at the wrong time. And with checksums,
> we can send a packet with a bad checksum if the driver doesn't do the
> offload. So our TX metadata already has some loose semantics.
>
> For the sake of discussion: I wonder if we really want another footgun?
> With USO, ignoring the request changes the packet layout itself. I mean,
> we can end up with unsegmented packet w/o checksum?

Yes, and you are right we do not want this. We want the same semantics
as in copy-mode: a request is either segmented by the device or
dropped and counted. So strict semantics it is.

> Could the feature bit reflect the actual configuration instead? Or would
> that need a per-queue configuration, which maybe hints for a need of a
> query/validate interface on the socket layer?

I do not think a feature bit would be reliable as conditions can
change after binding. A per-queue bit could be stale by the time an
application reads it due to device changes.

> Also, could we drop and count requests that can't be fulfilled? For me,
> if a user requests an offload, and gets something else. That's...
> run-time debugging no one wants. I'd rather have a fail, and the app can
> do the splitting itself if bind fails.

Agreed. How about something like this for a v3:

* USO becomes opt-in with a new bind flag, e.g., XDP_USE_USO or just
XDP_USO. Reserving Tx metadata space no longer implies USO, which
should answer your question for patch 4.

* A zero copy bind fails if the driver cannot offer USO on that queue.
The application then finds this out by bind time and can segment the
packet itself.

* After bind, a USO request that cannot be segmented is dropped and
counted, never sent as is.

With this, I think your table below should have no "silently ignored"
rows left and zero-copy behaves like copy mode.

> Now we have something like:
>
> Failure reason                                               Behavior
> -------------------------------------------------------------------------=
----------------
> Too few XDP TX rings                                         USO request =
silently ignored
> TX ring configured too small for USO                         USO request =
silently ignored
> USO header storage unavailable                               USO request =
silently ignored
>
> USO disabled through ethtool, and segmentation               Packet dropp=
ed
>   is required
> Invalid USO headers or metadata                              Packet dropp=
ed
> Hardware segmentation limits exceeded                        Packet dropp=
ed
>
> Maybe we should think about error in completion, or a more elaborate
> error stat?
>
> As a start I think we should be strict when a user expect offloads,
> rather than best effort.
>
> [...]
>
> > diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> > index 31658ab9d024..0dd32b3ca22e 100644
> > --- a/net/xdp/xsk.c
> > +++ b/net/xdp/xsk.c
> > @@ -560,6 +560,37 @@ void xsk_tx_release(struct xsk_buff_pool *pool)
> >  }
> >  EXPORT_SYMBOL(xsk_tx_release);
> >
> > +/**
> > + * xsk_tx_invalid_descs - account Tx descriptors rejected by the drive=
r
> > + * @pool: buffer pool the descriptors were consumed from
> > + * @nb_descs: number of rejected descriptors
> > + *
> > + * Report descriptors that were consumed from the Tx ring but rejected=
 by the
> > + * driver in the tx_invalid_descs statistic. The driver must still com=
plete
> > + * them. With a shared umem the owning socket is unknown, so the descr=
iptors
> > + * are only accounted when a single socket transmits on @pool. The soc=
ket is
> > + * looked up when the drop is reported, so if a socket is closed or bo=
und on
> > + * @pool after the descriptors were peeked, they can be accounted to a=
nother
> > + * socket or not at all.
>
> Hmm, so the core knows which TX ring each descriptor came from, but the
> batch passed to the driver doesn't keep that information. If A and B
> share a pool and the driver rejects A's request, the helper counts
> nothing while both are bound. If A has been removed by then, it can
> charge B instead.
>
> ...now maybe this is more of an extension but, would it help counting
> driver rejections against the pool rather than guessing the socket? A
> descriptor can be valid even if the driver can't perform the requested
> offload. Keep that count separate from tx_invalid_descs? It tells the
> app that the pool had a drop, not which request failed. The completion
> still just returns the buffer.

How about introducing a new error counter on the socket, for example
tx_offload_dropped (so it could be used by other tx offloads in the
future, if needed)? Or should we go with something more specific like
tx_uso_dropped? The drawback with the latter is that we might end up
with a heap of error counters as the number of tx offloads grow,
though it is more specific.

>
> I think my TL;DR is -- I would like a stricter mode. If I want to use
> USO, I need to to behave correctly always. I also need reliable knobs to
> know what didn't go out, and why.

Agreed. Will spin a v3 next week.

>
> Bj=C3=B6rn
