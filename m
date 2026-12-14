Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797234282;
	b=X66I2F0SE1toORet3YLJgzMm/okui+SBB+sr0ea3JdIgIDn8NQROl67E7aOT8DRBWPL5
	 sGXQ3nPeMvzT9l+9qHFBvadjPmdREnMTst4Oa4oHghM9lRK6hCZLy7QP0CbIedtQjinnK
	 FV0/6ulLADCqhK5wmOn3/7ENo+pPFJgvsBhpt7RU3UrN8IUbmnKiRJ5aV21HXiwMSnQOX
	 EdV9OTZ37pb5B9jsuHp3YftyTFyxuN46Iw0WD0eIMvIRXHp4dlxAvhDKGOIcpasG/BnXo
	 f0YqUjhCAzzWGoATMVWTUKtdk5C7ZAxsXOHC8kmZoonIoMTa1hiiduXJg4fxZtZvOGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234282;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
	b=0vr8E+ZptVXbo2gPFQ+4G9wcrAniAHYvSkcoQNisTGx6McMIAOlWDt0lMtLPdnx6K9Pt
	 ndGQmDzYQX6S+iEh93y/NdHXzdGzmczYVUPtdyxVefanlijLkks1HRRXcS9HFUvEX0XTH
	 nLw7yhrcFCst1OJlwFr9hAqotrXnzIJefNfnbrpLmFkAoJ+hvJVapdZECFKA3KT5vILYO
	 tQrq32cCDR2/MucnAhDDZ3c4vSLYWRrlceJO8r6m//edAjuBWAAL80b2AAAeih/lvE8Ha
	 k2SngaE9Oc+q9ts2wNnvVvXB0+2c/7X1ncpliUsLLbznmbJaXYzYrm8I1EWHB8q/U/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VhowMuu5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DSn0Rort;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C258606A336
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C258606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VhowMuu5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DSn0Rort
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797234280;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
	b=VhowMuu5hIs6VMkoEKNpm0XxPNsDzab1WWu3MkCILbQ+UTC5aWd+W+2s7j49CCtLm8L1In
	SFmN3+Sejssr2xMnJalrJlw0bDsyheps+3UwngCMSPHbIzDGLwPELXTUXeMTBKcQbRYF/p
	H5EXOGQBejlbuNySKfb+t5r7WBpPMuc=
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-408-0LM3pLQCOEKP_WgzxjWcaQ-1; Mon, 14 Dec 2026 07:44:36 +0000
X-MC-Unique: 0LM3pLQCOEKP_WgzxjWcaQ-1
X-Mimecast-MFC-AGG-ID: 0LM3pLQCOEKP_WgzxjWcaQ_1797234276
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b502255651so44493047b3.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:44:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797234276; cv=none;
        d=google.com; s=arc-20260327;
        b=hA3YSEONl+MKit7RFlhS3DJQUHRT8cir0Fr3T4OrLeAnuegev3vVtt4iDXDq5FpsRE
         k8NlXBUnFPGVNE+nSmW1Z3fWngoYAws3OuTE5LyYxWmYw4m0swchusd3TBA8p9mLQGE3
         /oB9bwepXBDwbESiFegY9zmKL/v3o3w1YOjqa1bX6Si5X5FtyLOGA+6GZVPdWo9rON1H
         bGCWXejFdwL9Jg+ZT+KLdfiQRrosEBG/5Gy1ofBNafwEwAyMwFLYJzbLNV/ua1871l6d
         FnJwyV7YhOM9wqb5FI1yOpmz15V+4PBwte4OXmetvo6egldlhzvXsB64HTmm7aQK75um
         NXaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
        fh=KSTbk8TGnZI5YNRRTq2DAe1+inA3KHPUzEiiHstk9S4=;
        b=nM00sY6CE2XRjwlo0233gelkPGANlxhFrTbOsC2H9uyXTvDZGGCzWd3Sw1Qld73pUy
         Ubfvzg9NQYKP0Pd6b4yyDlQrEWFq3G45C5rUl1lRRtZqgdpYuP3A37C0w76bSwWsszYt
         2wgD7fqBS55tMgrFwp7Wg1QmJ9JY51fbNS55ickQkZpw2MD9Mq6z7RMDDJt6DAcxK2OE
         nXS29S/JzE9KrRRKpD3joqemoODBpGzWbTgDbnzgiITIPoMWPSlEnTpWl4o2vl8Nrjwe
         4dxJW41lCbyXUi3e396Ew1SHTRgI3iyQ9OpEkHxdfTn0zMFNaQ7ppp2OCLcYMmWDJ7xe
         O1nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797234276; x=1797839076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
        b=DSn0Rortk2Of/ceDdNDFvyJ3GvCjcMXVnPRuGxwkVPdzVfVpvXYKCxqPNlCKQDJmiL
         /+HTUC2s5AttpWEoweeYKrbrU/uP0nzy8ZDtpaneEfNaXJW9eyL6Z68HUO5M8xLH4y3s
         BlfNrFOn3EnP7xZmaJtNsed3TktKL1U3CwrA9hlT7iPUd7yqSoti2eiR00B8F+3DMqef
         nL5N0rnt0gtSpllmvmKQQiP2entoOIOp54dYUJ58rvQX6oEcYpSFo4llhxnCJCx84PXj
         Dfgr5u4QCMZ4oXfZwvAzfPE+WLrNqRtfFd0gtJzE3dIUu24yTGq5Cd3DkTIh1tV56yLf
         +kdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234276; x=1797839076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
        b=gYPbo9zlfQuIO3/1aalZ/tbU5qznSMjjf7zeS9n9NTHXQqB4heTpHgkRYm0UUkMuej
         6iBejPW6GoYWxFkyr6nzH52Qhaox+INGCgd402aUOB/9KTLt7jgRuaZKmY/cfcvWup4U
         in3/2WZyh40Emj7/xgn0x2NeAVOr/hwZjpEzd5QqEX12sMSa6hbAbVaUQgr5xNkIfKjR
         7h+vhbfuWHN7TzJ9Iklj9/dVfNDkV1Rscvk0aV61OOEh8DRraau5i5hwV57bqcltky/L
         3USyiY8c/z9Me3QbuoiEdIsHQzEs+s/Dp72xXP1V0yuCu89f96jBZXnCrbuB7tx1BXJo
         msoQ==
X-Forwarded-Encrypted: i=1; AL+hErEYdrhnBP9JePtO6VfEaZmDRkB7fl96b0imoxoCPOMTFnFy9YvBgG4GjIX/47gZE9kAfPgZZhg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyJym97uNwNeIKSukoEwD77iQ2N4fEoIqnnmWH6R+tW6hmYp/H
	Dj4oi+y1AyKPeWsg1V++s1UjyECKicMhCx9gBEReKhXBF8YBn4cFEN9AHJl2zL4ySF72wFbrU5O
	lQIKR3YKPmtIrUe3jrCCc5wlEpanfSpGbPemM5McSkVT3Ggo5iOl3kHN67ek8NKGVwcgPAbZRLm
	lzKrAXPoSu3YFU9FmYKhY2R5HNnIdyGzcL
X-Gm-Gg: AZFdTZe+AUyepHtuKUCuxSTgPqH3Kc3EBPSzhb3GD/+6977ThhUazq7PW8Mt7VTs8P3
	bCNGQq5OX1BcndhkC1h8WUAefxqpPHijqBi0YNWU7bhnCRr6xmw5SnaNTEEyqaiA12iZbVIbW8p
	GDgGeAhmf00W0oFmYio2dBM6c+OUIASFSuBW2YqQ/V3uXjYYir+v4M1Og8F7Jh48va+ojmajPm7
	1AxvZyrr6E70Nl+vxtvy5ZQb+a0hrBoUU4TicgewcAiHBeCrQxWsgn91ZI=
X-Received: by 2002:a05:690c:3481:b0:8b5:5e99:b04f with SMTP id 00721157ae682-8b7775d3634mr22172637b3.37.1797234276242;
        Sun, 13 Dec 2026 23:44:36 -0800 (PST)
X-Received: by 2002:a05:690c:3481:b0:8b5:5e99:b04f with SMTP id
 00721157ae682-8b7775d3634mr22172507b3.37.1797234275750; Sun, 13 Dec 2026
 23:44:35 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <DM5PR20MB213465BE22E7311A0E6F8305D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
In-Reply-To: <DM5PR20MB213465BE22E7311A0E6F8305D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Mon, 14 Dec 2026 08:43:59 +0100
X-Gm-Features: Aa3M54oDeSWORePw8dCcKo8IOMYaT6nKEWYXRSG51dca1_sQ581GeDPqhkdV-Is
Message-ID: <CAJaqyWePjhbO7ASSyjXWEGbdKWCfO+cKzbbSvaDVR=KYcv3OGA@mail.gmail.com>
Subject: Re: [PATCH] vhost-vdpa: check DRIVER_OK before mutating vq state
To: lite luna <NicoleBarnes6102@outlook.com>
Cc: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com" <jasowangio@gmail.com>, 
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, 
	"virtualization@lists.linux.dev" <virtualization@lists.linux.dev>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 5:41=E2=80=AFAM lite luna <NicoleBarnes6102@outlook=
.com> wrote:
>
> From: luna lite <nicolebarnes6102@outlook.com>
>
> vhost_vdpa_vring_ioctl() calls vhost_vring_ioctl() before checking
> whether VIRTIO_CONFIG_S_DRIVER_OK is set and v->suspended is false for
> VHOST_SET_VRING_ADDR and VHOST_SET_VRING_BASE.
>
> For VHOST_SET_VRING_ADDR, vhost_vring_ioctl() overwrites vq->desc,
> vq->avail, vq->used, vq->log_used, and vq->log_addr. It also resets
> the IOTLB metadata cache. For VHOST_SET_VRING_BASE, vhost_vring_ioctl()
> updates vq->last_avail_idx, vq->next_avail_head, and vq->avail_idx,
> along with vq->last_used_idx on packed rings. Returning -EINVAL
> afterward leaves vhost_virtqueue out of sync with the vDPA device.
>
> Check VIRTIO_CONFIG_S_DRIVER_OK and !v->suspended before calling
> vhost_vring_ioctl() so both ioctls fail with -EINVAL without changing
> vhost_virtqueue state. Remove the duplicate post-call checks.
>
> Assisted by Antigravity and Gemini for analysis and QEMU KASAN testing.
>
> Fixes: a09483c4065f ("vdpa: Block vq property changes in DRIVER_OK")
> Signed-off-by: luna lite <nicolebarnes6102@outlook.com>

Good catch!

Reviewed-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

> ---
> Tested on RISC-V QEMU with KASAN and lockdep enabled using vdpasim_net
> for split rings and VDUSE for packed rings.
>
>  drivers/vhost/vdpa.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c912ac40c..968a9d0f8 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -748,6 +748,12 @@ static long vhost_vdpa_vring_ioctl(struct vhost_vdpa=
 *v, unsigned int cmd,
>                 if (copy_to_user(argp, &s, sizeof(s)))
>                         return -EFAULT;
>                 return 0;
> +       case VHOST_SET_VRING_ADDR:
> +       case VHOST_SET_VRING_BASE:
> +               if ((ops->get_status(vdpa) & VIRTIO_CONFIG_S_DRIVER_OK) &=
&
> +                   !v->suspended)
> +                       return -EINVAL;
> +               break;
>         case VHOST_GET_VRING_BASE:
>                 r =3D ops->get_vq_state(v->vdpa, idx, &vq_state);
>                 if (r)
> @@ -810,9 +816,6 @@ static long vhost_vdpa_vring_ioctl(struct vhost_vdpa =
*v, unsigned int cmd,
>
>         switch (cmd) {
>         case VHOST_SET_VRING_ADDR:
> -               if ((ops->get_status(vdpa) & VIRTIO_CONFIG_S_DRIVER_OK) &=
& !v->suspended)
> -                       return -EINVAL;
> -
>                 if (ops->set_vq_address(vdpa, idx,
>                                         (u64)(uintptr_t)vq->desc,
>                                         (u64)(uintptr_t)vq->avail,
> @@ -821,9 +824,6 @@ static long vhost_vdpa_vring_ioctl(struct vhost_vdpa =
*v, unsigned int cmd,
>                 break;
>
>         case VHOST_SET_VRING_BASE:
> -               if ((ops->get_status(vdpa) & VIRTIO_CONFIG_S_DRIVER_OK) &=
& !v->suspended)
> -                       return -EINVAL;
> -
>                 if (vhost_has_feature(vq, VIRTIO_F_RING_PACKED)) {
>                         vq_state.packed.last_avail_idx =3D vq->last_avail=
_idx & 0x7fff;
>                         vq_state.packed.last_avail_counter =3D !!(vq->las=
t_avail_idx & 0x8000);
>
> base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
>
