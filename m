Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798100116;
	b=mjCKYG4HYgxvON4BG0VPEbjTJQjBg8iEj9Ij3eGecTNPADrZNZSAURbmQ5awa1wGD8u0
	 jimyOrVT2mrwfBsYJxgg5FnqfQxrpmnO/bHvSzkIrN9o1eYEQJcSxT/7nJh4weJayNtw8
	 GXZ5mvPAf82mR7uHI7Za+OaIS20zFbcKMwPQK6ReahowaQWVpsa5L2llN+TOT9PVa1uVt
	 6bbw+FFf5v3WYdwKQWmsW4dgXvfq9Hy2BoxQ66Sv2nfT+gXnFJ0sHJ3KbTym2ihkg20MH
	 Stn4YpYiyS03XObNsFlZuZW6CQaL4XI+WnV9aaMoeMobRgZD4zi3ZwEwbQ1WwxcojyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dyn+rspP3K/OhIULuvHVB5tOBsISJTG6P9xhEkUIyks=;
	b=WL2GChYimmjjnovLS+HVfQRtunBYPt6JOIEqrXjLhZX0msiAYc568oI9aNcJGw9XZlw3
	 FaZ6O272ROWweZpZNq/Ib8hYCDxxUaV8AdMYJsKUhe4zkPlPA+v9SCLE4IypRauKk//v9
	 EAl2FymSEbA7YFi1ZOOTO8f9uf0kbXRp+bysxTjExkx1G+UbBcJ3n2NavH9I9e+Upfl5b
	 U34t7iFZHqpYJOLZ1TCdNQ5w3BenDZq9IPj8GKhWMXYF7rr92h9emE4lLe2vsDJMokXjz
	 k9uNXpRgAtEHma8DwIB0wC8ZmEOCcMfTZReSCpe+Cmq1pJxvDD6RK6soIHZj2BLdc9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N5qCBW85;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69987606A321
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 08:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69987606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N5qCBW85
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56bf0629c1so471437466b.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 00:15:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798100114; cv=none;
        d=google.com; s=arc-20260327;
        b=GKVmdI5fQWyyBGnPXLwlo0rJoepFoMcoxT8nnWC8/Hi/tCQJ4VpE6qwy/4+x/8IsgK
         zPpCK7wYzc4o8+l25OsQKrMI3kihrBWgtXVMFPTWO2O3GXZLg4HjMo//tfHH5qmu9GVU
         XtMKKvjAE5fIGSEWSdDCSCCW9iCfuRvgbdZkTljcxlrNSPMEyJprXBAi320zLnyZtGyS
         GBba74uKQM0fkMNdByb/+jv5/U/U+Pcxe5enKOZHJ2clbEDzTxboilFDNXeaWLlcoluJ
         kRoNkbbw2VQWCSOiGofiFo18NVQK28GYhOwpDFzPoOIdNa/RsjFJvlJtpSGBiUkjVrTo
         hDcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dyn+rspP3K/OhIULuvHVB5tOBsISJTG6P9xhEkUIyks=;
        fh=8/uDlMuwHiithlWc8gGwnUlM2nYymZXRzAN0HUQcl3Q=;
        b=DjcXKZdlwPKf9ba8W80y7S/Iy5OvJGBVRdTQyeuWdH/OEpJwLWxQf7iR7sBJTlMA1O
         s544RsdA2hOK7HXWO1wqC8rd2so5/xzOZ1obPdtahV3Wk8pZWtgCYMH8quev2qHTdqwX
         r3r30hirV8FZtYNuqk9eMJuKUK+OwNeyqdfOGHN1OAtIwUyadQrEqh6qQaQaKwAnx7TY
         MYaWiCQXplzuP+ZOvNzOBHseHhi52lMYaqnjs88XLsp8oMoYXX+Z1G4tO7gLQXfPU3ku
         iMCdD3OHhYZokbJvY4D4mIpuMZxuvphzOXVWdDkK2YNW01mmR0INe+05CsHeGTHx16Bw
         4alQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798100114; x=1798704914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dyn+rspP3K/OhIULuvHVB5tOBsISJTG6P9xhEkUIyks=;
        b=N5qCBW85ZPpHLs6+v7OntSw1U14KgGfyD8wdCq/TFo0ie1AI3Wxrlq2CgrK9KL8vIz
         TjhxRqqnvvBXjzjX2a8N8xLB8eD6JUw4MYCzHaiaFAoi1l3i5rFm6AD9NiItXkePvuSL
         EQJC1WaZMOsDqVI6Q6mzwlE2dTzrR6/59O27i/mZWIPqNVSbPzoei9jBpwwph2PbL1k/
         7Dh0mTsnzRSq7bW7OhoHlzr+9ighg3n3sIfIXmSBMHWqtz7oonh6Ty1SmZr7y13c+/ud
         LPIRiZF1svOp8HhQ/DNzaESx4KQON1x1FxH50n2j3sEuZK196BzbxpVOn6ZwvP/F9Ekj
         OGzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100114; x=1798704914;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dyn+rspP3K/OhIULuvHVB5tOBsISJTG6P9xhEkUIyks=;
        b=sV+eCnrB13C9JuQQImnlckcwSlIh+mqNGs8qvMlRL+o07gtGPLPsBekvD0QMc0uMZG
         pCMLpZcz4LErobLKOdHe6DHjrFQeKFtlGEAR11kGE84oLzOV9fV9Ix8ViLEi/roPHpCg
         lRzjLc+K28MV0hIyZFTOewA365tDmrdv6dSf7q/bLarbdlABiTnLopzEnNjqAqCCbfGW
         JAnYb42rM/lXIE0Yo06QDLm50GN5eU51jDkKjEpecmtLc/QsSR1jAH1vqTBdqgYq6740
         4tJHIzFhjfu+CF+Z/s+UqKs4mhcv9rGpULTcWglvcUdeb1sGjzNp/eftdyvsdI8sw7g4
         aqgg==
X-Gm-Message-State: AB4q+uH5jDcrhjlIvNLT7RHvEKaHEyvD/Cn6bxZN5ooNZuUg7aSt8c+O
	DC9nDX6RcDAObomHYR7ITJl6CHJSX7s5M9BnxQMFeEZzw+ItwjkPDmNKhq/42Dn2+xUKZLBw8a5
	RZMqCE5aXJJMNIvhtOM5QdmjCOPNaDYg=
X-Gm-Gg: AZFdTZcizooFNEiHxMZfv0p0/J9X/tukxgwkjnwyjXdBM1QQB1ppYQtNMXQ3k+K9te7
	P1hgDG0UJ5MGaRPyOxwrgz7K53Xe/yhjUKsf45hThAX99++dEc9wnvHjUmcIGh5mikXWM1UVYWq
	L8J/UqEK5D9Ldr/Sg96eBwzyhVr5Co6QM3fKy5UinWtDDssZ8Ikee5y7Dd701dix9XzzLEEWUpG
	HVErXzzc/sKRljYisivEPfPffhr38Y3OSOudJAEgtquPwmX4mI3sVD1a6YPyfRxnpUEDfjxIp4s
	YPiT1yaWDJM1WwQcL+dauE0/VstaYxHm3veKHTWJXELhitHld0Gcig3YtZZ7HJa1uf8S+ai8i08
	tPd3Kjy7P14cPoNHeJQPDCX2BGSaqH8SY0OeOOxtUPQMtcKWLDksQSWyLYBgeI4Dqz9HYO2bSBk
	xpCdCiPsJoe6W5
X-Received: by 2002:a17:907:3ea5:b0:c56:5a5f:fa38 with SMTP id
 a640c23a62f3a-c59ea80c655mr523351566b.14.1798100113443; Thu, 24 Dec 2026
 00:15:13 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
 <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>
 <fwcxf7kmfy4fwb74thn2uhdhw4dnyzx5ashn2kbtdulc4cqwtd@qewkccbmqf45>
In-Reply-To: <fwcxf7kmfy4fwb74thn2uhdhw4dnyzx5ashn2kbtdulc4cqwtd@qewkccbmqf45>
From: Anh Quynh <quynhanhhh75@gmail.com>
Date: Thu, 24 Dec 2026 15:15:00 +0700
X-Gm-Features: Aa3M54o6eHVz_7zeLzLjqVtKhHi0CjvXVVY7pxsDVi-9X8S7q3Z-rfjedoLKJXw
Message-ID: <CAOzJNUT8NytyE3=TX6dXoZ0XjKKcoTzw+r+s_RvcJVLzSLmeQw@mail.gmail.com>
Subject: Re: [PATCH net 2/2] virtio_net: whitelist the vq index in
 device-stats reply records
To: Janis Edvarts Lacis <janislacis06@gmail.com>
Cc: netdev@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org, mst@redhat.com, jasowang@redhat.com, 
	xuanzhuo@linux.alibaba.com, eperezma@redhat.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	gregkh@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lianjie,

I independently hit the same issues in __virtnet_get_hw_stats() while
reviewing drivers/net/virtio_net.c (ethtool path, reachable by an
unprivileged guest user via ethtool -S), and posted a series for them
earlier today which I have now withdrawn after Janis pointed me here.
I went through your applied series and it covers everything my draft
did:

  - 1/4 rejects records whose vq_index is outside the requested
    queues, including the per-queue netlink path where the rx/tx type
    also comes from vq_index (my draft only handled the ethtool path),
  - 2/4 zeroes the reply buffer, closing the heap info leak,
  - 3/4 keeps the record reads within the reply buffer,
  - 4/4 reports a failed stats command as an error, which my draft had
    missed.

Measured bounds with all stat classes negotiated and curr_queue_pairs
=3D 2, from a userspace mirror of the parse loop:

  - ethtool output array: 71 u64 =3D 568 bytes; reply buffer: 328 bytes
  - one record with size =3D=3D 0: p never advances, the loop spun 45.9M
    iterations in 2s before being killed
  - record vq_index=3D5 (TX): first write lands +32 bytes past the
    output array
  - record vq_index=3D0xfffe (RX): first write lands +3,145,312 bytes
    (~3 MB) past the array and faults there

For stable backports: the size =3D=3D 0 loop alone is reachable by an
unprivileged guest user with ethtool -S and needs no capability, so
2/4 is the one I would prioritize there.

I am preparing a boot test of the series with a modified device model
and will follow up with a Tested-by.

Thanks,
Quynh Anh

V=C3=A0o Th=E1=BB=A9 5, 24 thg 12, 2026 va=CC=80o lu=CC=81c 13:27 Janis Edv=
arts Lacis
<janislacis06@gmail.com> =C4=91=C3=A3 vi=E1=BA=BFt:
>
> On 24 Dec 08:42, Quynh Anh wrote:
> > hdr->vq_index of a device-stats reply record is not checked against the
> > vqs the driver asked statistics for. vq_type() maps every even qid to a=
n
> > RX queue and every odd qid to a TX queue without any bound by
> > curr_queue_pairs, and virtnet_fill_stats() then uses qid / 2 as the
> > queue slot in the output buffer:
> >
> >       offset +=3D num_cq + num_rx * vi->curr_queue_pairs +
> >                 num_tx * (qid / 2);
> >       ...
> >       ctx->data[offset + i] =3D le64_to_cpu(*v);
> >
> > The output buffer is sized from the requested statistics
> > (get_sset_count()), so a backend returning a record with a large
> > vq_index makes the driver write 64-bit values read back from the reply
> > far past the end of the ethtool stats buffer. With all device stat
> > classes negotiated and curr_queue_pairs =3D 2, the first write lands up
> > to ~3.0 MB beyond a 568-byte allocation; both the offset (vq_index up
> > to 0xffff) and the value are fully device-controlled. An unprivileged
> > guest user triggers it with "ethtool -S".
> >
> > Only accept records for vqs the driver actually requested: 0 ..
> > 2 * curr_queue_pairs - 1, plus the control vq (max_queue_pairs * 2)
> > when control-queue statistics were requested. Records for anything else
> > end the parse, the same way a malformed record is handled by the
> > previous patch.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: 941168f8b40e ("virtio_net: support device stats")
> > Signed-off-by: Quynh Anh <quynhanhhh75@gmail.com>
> > ---
> >  drivers/net/virtio_net.c | 14 ++++++++++++++
> >  1 file changed, 14 insertions(+)
> >
> > diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> > index b2bf34a..9692950 100644
> > --- a/drivers/net/virtio_net.c
> > +++ b/drivers/net/virtio_net.c
> > @@ -5068,6 +5068,20 @@ static int __virtnet_get_hw_stats(struct virtnet=
_info *vi,
> >                       break;
> >
> >               qid =3D le16_to_cpu(hdr->vq_index);
> > +
> > +             /* Ignore records for vqs we did not ask statistics for.
> > +              * vq_type() maps every even qid to an RX queue and every=
 odd
> > +              * qid to a TX queue without any bound by curr_queue_pair=
s,
> > +              * and virtnet_fill_stats() uses qid / 2 as the queue slo=
t, so
> > +              * an unvalidated vq_index writes device-controlled value=
s past
> > +              * the end of the output buffer, which is sized from the
> > +              * requested statistics.
> > +              */
> > +             if (qid >=3D vi->curr_queue_pairs * 2 &&
> > +                 !(ctx->bitmap[VIRTNET_Q_TYPE_CQ] &&
> > +                   qid =3D=3D vi->max_queue_pairs * 2))
> > +                     break;
> > +
> >               virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
> >       }
> >
> > --
>
> This series seems to conflict with
> https://lore.kernel.org/netdev/20261116092445.3391334-5-lian@is.s.u-tokyo=
.ac.jp/,
> Could you check whether the issues addressed in your series are
> already covered by that series?
>
> About the patch itself - the comments in both patches could be
> significantly shortened. Much of the explanation is already covered
> by the commit message.
>
> Per documentation (https://docs.kernel.org/process/maintainer-tip.html):
>   "Instead, comments should explain the non-obvious details and document
>   constraints"
>
> Best regards,
> Janis
