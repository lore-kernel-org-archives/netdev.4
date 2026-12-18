Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797583951;
	b=aRloUHiD5ZPJhmaaVZTe7UYC1/RYdOMINq+RyWF8kEj733Axt8lE0iXKosHLLu4oX5Ox
	 OWrrScT2+2s9dSkZaO2Zp4TARrbqjBTuIiP1uCoSQu/fBLrLVeGfRBXhoCL5LGAaAKXnW
	 4vviKKwbtlMeBa++LkXI/D/w1PgodsBQLT31EMUHpJx4XYzpxD7QBuPkkbIhSsgps4kN7
	 LXF+IJnFzN5I3g5Xodd7Zp1cqjavJF2csW37m0EKLBtKlYYayYgClcVne+XoFy2kzFV+E
	 nI4EjNcjE20yG18XUpHV7AjQiuXTxWu/vNQMnklfqRRn+JQaB7PCOeSLsOVa6pRBCHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583951;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
	b=E4w+hxDb4xStfsnwMwFd8VZaknYsicKLX5boQGU8AP5K6aSamTAtqIxU67HDXzX8ZkXl
	 qNEl2DiKatCDaJmpSTSvQLC9wUZtRnEr1rwSDyKdOT1C+gKAUTNZnQv0Ya5t7kd20R6JG
	 WyKZ3OlXMViYjCZ/uNCnc4fDjwhfDqM6EMMtd844+R+VFx2V1SWiCI3PB/FUm6bcHeX0O
	 KcXiLcpvoaEsCmHTV7aNLYmdJolUY1uRy3odybkQlVmjqSOImdjYY7yPQ8/sE9jnFnQ7h
	 15aH1QnYVmaOP0D64HRjvCLa9r84plE/aVMqLLYx/QJHtL2tfQANO8UMwWiX57l03yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z144YgYE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B7L8aSZk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E0B606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79E0B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z144YgYE;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B7L8aSZk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797583949;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
	b=Z144YgYER07cHhpP6upfWAv45AB7KGMTTZpkqoXtou7o5/Q+BRCDyxiXV0LRxbZ+qJPSPX
	7DnFLZgd1OXPtsEnXAn8srJ7ZTev54tSVJjvKfY7k/k5ZdAQOI8xVhO/tDok37W1U65E4n
	nZISb5G5ZTS0KPhKtXVP6Ha2CtmreXg=
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-503-9iwVplM1MNeplF-xLEGvNQ-1; Fri, 18 Dec 2026 08:52:27 +0000
X-MC-Unique: 9iwVplM1MNeplF-xLEGvNQ-1
X-Mimecast-MFC-AGG-ID: 9iwVplM1MNeplF-xLEGvNQ_1797583947
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-680c83a9abdso1557721d50.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:52:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797583947; cv=none;
        d=google.com; s=arc-20260327;
        b=sO5YZHHoJin9OxX2mf0gATDHuZOcCkRDoyR23TtV36W2loKP38A3iAc6yNJ9A2s8UY
         /EYwjEYfqQERmnyWTQq2luztzTfyzcuBDitvGV4ok8JWt4Bbje2DPeY1T6C5eaxRzBMd
         dzhCI+lz+DjVARimhJ/YpcRrRmCgMlHoPwyKmG1gC4IRxXZWC9Qh5M9RkpQPjHCegucE
         2uJ4B4vorVdQsvG79cNQ50JW0gv1Ob/pCSam4Qe8jSaEerTOn1XgPM4GaCGpZ2G9628V
         PJPwsjDDc9/5ZzFiKSybaMO9YZH2Eq2PnmjNV2k72LIfh2VHTPLDrrtIOuVyQa257tAy
         738Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
        fh=jvrRx46tTc/3HWZA7CFVrKnF6BmgiKvKQ2vl7U1mRqc=;
        b=LCCYyPORoh5jJAZz2MMSJcD75YdCYLkLY2iKecC5QdKvX6WmmPlRKqNVRXyfl4fEu+
         NjweH2Zyve9/oA1EYdhOAP5qYgXrf+ky/QNlN+17wV0yg7Zb3tXUG7/GMs7IuqIkZl+y
         jeNvSg2rgywS38LSUg3uUM7Pa1dhaq3pP1RGtNEhQ2xg3IxW4Yc/qykIOD+8ihsVqkQr
         mkS8Noeqwn2ALgTmSuJH8enZXGSIZWxeP33mv/SNjtnF+vrGVcP6dAH4kEQfmHhGmTmF
         RchZWG8XXBkLr2dSVeZe7NWm/kYuawu6/o6JM6qsxMzTAHCh0co9MZ5N2YMiTBm3DNGb
         JhyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797583947; x=1798188747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
        b=B7L8aSZk3Gy47dEltJktfdTaKHjtyBc2jeIy6li5EG+fpz3BEDI6ZLI/dhhCLQczwf
         KBB5elJY5DNF99n3BJXODkU0NEfPzFypfne2lFffuZfoCu6heB/SJfQSY3a7ZIv8BRiz
         /lsIRGxweRwlpqa05IjvY0aqaNExMHicN5daZ4bGgyCQ1dD9+P4AG7oGTCOdXX+fLfZH
         GKxs0f9crolv56FDd40rSoys/NO6LaKNN3TrMT1LC2IAFh6KW24g8iy04zYvEUKTkjwy
         HAUAwx5S4VmE4rLj46+NOvLfd4UffGBGKJ+0G16XeX0X6l1WRkEg2B6iJmjmCwThwvyw
         hQOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583947; x=1798188747;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
        b=zikMwfQdJL2KM/KKCH3iLAcXm3S+4yZ/JnWHhOI342NvAds6y+w+3cmoVqKTQnIpjB
         Nt36owR1f91e6Meqq+FZKcD32cst4SaQNmrRsEZhK2bSxK1wVGiEL4Wi3wdCGJmN5riL
         lH0FBkPlnXzSBTiiCivoiMwL1cfdnQlzs+z+od86D0wnYKqJvxZybWQnKTTmqz3E+9To
         6ZO8HTTqazJhJEqCyfi4DsvWFQjLTU6Lk7Uu9IqAh0M7hnnFfl4UujwIZ+RdBs89BWpP
         FOIczlsoG+jdPIzIXODvH8wPOQ5R7lqq8WT0LyuWsYLe1yIHt5H8ExGP64SKTq+i9y9I
         hKYg==
X-Forwarded-Encrypted: i=1; AL+hErHEvWCvbyquSDHZYwD9J+2l4sWdXdT4gf29Y3lEKUu+/tmQSCTpzpLnFssVPJBVr7EkPmJlCvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEokb/aBCdatOfjML/6lLXTVsKIvW68ZmN8aX2RU2QV636Hac6y
	jDXzYQXt4OWTx9uCPW0H4H+OPYeEa/dX2jSDHh14EjvtoRyp95uFnxi87dVAzFxyL545R7FvgAy
	IvVB0A7mzvAgr2XrSZ5/X+SMXvhU0MO0TcgjAMWQucrZh1i9/dzvxBW1ckQOpKBF4yTVDNFPfq1
	ZstpWAyzOiItywNTnrZ5cYub3op9OYOvo7
X-Gm-Gg: AZFdTZcUNprBjQjZhz3rn7e6F/OHS6tb3pn761pUu3MtQA2jloE3z7niwJAEA3j29LK
	2R18XieQUINRcur701SzxuXoehHEMy3Zx/L6QSHsnjKSdpSsJEv1H2r/hCqohNmjRX3ygT2s4gN
	zVslgjsYdI2BgrsTE9wezAlRC/9Pk5ZChDfEzbhCh40PTbiyF17yuC77c0nTqH9iCzt3C17CoCc
	jT0ODGgWUcy2TP/M9KChVgM+rP/lqk1kpxGaWtApNtKwUXN46yzmu8UGCxfQuGdm4/Tow==
X-Received: by 2002:a05:690e:1301:b0:67d:c638:4a0e with SMTP id 956f58d0204a3-680bd377798mr2300381d50.2.1797583946577;
        Fri, 18 Dec 2026 00:52:26 -0800 (PST)
X-Received: by 2002:a05:690e:1301:b0:67d:c638:4a0e with SMTP id
 956f58d0204a3-680bd377798mr2300374d50.2.1797583946221; Fri, 18 Dec 2026
 00:52:26 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211142519.94248-1-bugs@stellman-greene.com>
In-Reply-To: <20261211142519.94248-1-bugs@stellman-greene.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 18 Dec 2026 09:51:49 +0100
X-Gm-Features: Aa3M54pZGOzXxi7pZyUlFtaS9Udc7Aoc8N1U7i49EpqQKc4AKwqK-VflVQaVYlQ
Message-ID: <CAJaqyWfSGLeL-8Ny=zk4SQeWdugjWSAt+jnCF0QTtLeLKQkghA@mail.gmail.com>
Subject: Re: [PATCH] vhost: log all IOTLB segments of used-ring writes
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 3:25=E2=80=AFPM Andrew Stellman
<bugs@stellman-greene.com> wrote:
>
> From: Andrew Stellman <astellman@stellman-greene.com>
>
> With a device IOTLB, log_used() stores the segment count from
> translate_desc() in ret and then reuses ret for each log_write_hva()
> result. The first successful call sets ret to 0 and ends the loop, so
> when dirty logging is on and a used-ring write spans more than one
> device-IOTLB mapping, only the first segment is marked in the dirty log.
>
> Keep the segment count in a separate variable.
>
> The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
> Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me.
>
> Fixes: cc5e71075947 ("vhost: log dirty page correctly")

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested on mainline b3b75d4f18c4 (after 7.4-rc6) in arm64 QEMU with
> KASAN: with dirty logging on and a used-ring write split across two
> IOTLB mappings, the second page was written but its dirty bit stayed
> clear before the change and was set after it.
>
> A reproducer is available on request.
>

Can it be added to the vhost tests?

>  drivers/vhost/vhost.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index 241a2e2a6e24..2fa4e8a46a41 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -2625,17 +2625,17 @@ static int log_write_hva(struct vhost_virtqueue *=
vq, u64 hva, u64 len)
>  static int log_used(struct vhost_virtqueue *vq, u64 used_offset, u64 len=
)
>  {
>         struct iovec *iov =3D vq->log_iov;
> -       int i, ret;
> +       int i, n, ret;
>
>         if (!vq->iotlb)
>                 return log_write(vq->log_base, vq->log_addr + used_offset=
, len);
>
> -       ret =3D translate_desc(vq, (uintptr_t)vq->used + used_offset,
> -                            len, iov, 64, VHOST_ACCESS_WO);
> -       if (ret < 0)
> -               return ret;
> +       n =3D translate_desc(vq, (uintptr_t)vq->used + used_offset,
> +                          len, iov, 64, VHOST_ACCESS_WO);
> +       if (n < 0)
> +               return n;
>
> -       for (i =3D 0; i < ret; i++) {
> +       for (i =3D 0; i < n; i++) {
>                 ret =3D log_write_hva(vq, (uintptr_t)iov[i].iov_base,
>                                     iov[i].iov_len);
>                 if (ret)
> --
> 2.53.0
>
>
