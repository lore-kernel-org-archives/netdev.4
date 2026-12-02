Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796199385;
	b=HccdfAOlVFWMO9DEc2LzXefv2lveQwd1wcGBbsxLvoPhkToP0FI8h4cU2sEWt1qAWCHV
	 y2hz02mD/7Fll/ofiFfOtinYoVInkFaWnZWaX/y1vInTqSunMFDC5jcanUHxu149k+5YQ
	 bNU/qBHwi0aO5Nzkx0L1Okkf3PvpMUUfSeZDf5MwD3iTFxTD151xuUykkfBY1KqMeFxHl
	 lI77OTDosJ2BSoKUdAy6Dw2+yKuZxVgGjMnMvYXCOwZgU10gX4k9VPGBH5J1s4/RkLuuW
	 UIbsRY0Iftw7DH7bGG0VGqhBRuWgJf+OpRHau7AyHqIEzgNEznxT6xjqjF6iNvRgEiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199385;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
	b=obro44JZ7DU4FC08Xu3RWCU2qPx/JzVswSD51C/Prms+oxR/9SE8N65HuoHthzK4gncP
	 IIiV55vo6r0j0N/NjlEm5EPXvo+nZX9XjHNJiMmmeXH5e1xfmjXbc9CxV0vYVci9bk5nL
	 Dw2MdC6CtnjikzU7lDgpHS4E2XBuwdosNVF+vu1kJ/FEcSs2n7SkmNx+bQoBZDM6/TtLh
	 u3a/gxq+cJzjhrNfETejtOVEHiKnrQ2PXswAuM+yqknx45fNAmcAw8/W7Kl4iGTfuNH4p
	 cz616c0/LYWeWC7FYYXcdk8Bqsq7JggOqclajjh1U4eql/D5JdTavGH8hV5FuHYeoPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iv8LZGPw;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e1mbb+CE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF2C7606A329
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 08:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF2C7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iv8LZGPw;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e1mbb+CE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796199382;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
	b=iv8LZGPw0S2/aI2TQY/EIceBy86e32btC/GowfoHOKCMUZYA8HM4t7FC3xwIjCerZgHKyH
	1mz6x5KRqJMmyEOkEgN0AcEVidjozlJrTaNWM7mWlNkBJCGvHpVjSxt8wa7Uvi7cVLcKpg
	nIdRFI1ZRoQpD0MAazRYJvHt3Pz/jlU=
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com
 [74.125.224.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-128-WWvAo-9BMiOC9eizeoOJcw-1; Wed, 2 Dec 2026 08:16:21 +0000
X-MC-Unique: WWvAo-9BMiOC9eizeoOJcw-1
X-Mimecast-MFC-AGG-ID: WWvAo-9BMiOC9eizeoOJcw_1796199380
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-6768601940bso20344109d50.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 00:16:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796199380; cv=none;
        d=google.com; s=arc-20260327;
        b=JjrUqxINdJGJNdK5YqYI4gYAF0LlyBeYbXHEoDUJlfIGGuBdKwCZXJP0RIVNbQkZYY
         Otn2u1qr4qWdto3PXLxhElOJARhoGtzYxisNw6tUoDz0KONl51A9Zm4GQF3vDjjvZCjd
         cqxM8GEaC7YT5/RgNd++NjsfCmtt/3NS0fySjKRs/SPIO04Y49oU3jcjVsCLMpbYK95c
         0lriABgW4FPuDxmHlPCprgmBVx9zdr/PpghIVWxjsUq6wqhxUeC3Khoal6fp9DbPz3pO
         3C5HWGLS0yxiJqfj/xP7IWkso7d/TU7Nnm/zzZfcFo2ouppiymf1GhESHt9tluwTeV2b
         9vvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
        fh=jt1hi0n0z7mEeCgEqxO93sPwk7X+VDa18leFi+ymKJE=;
        b=dyEZBzHBlhsj54mlskAutF1L0jXgOWgG7EsVQ7UwTxysxt7SluxAmJOH3S/YLasOrw
         AZoiR8fqwwU7DRp0lUPh0EWVZVF0Vr0JZCATSBHFJq38AZiiEF7G4hhl157ylVKrjuW6
         0JcrJ/SpWagaK1AhO+yVr4wo1216lUDEt2kcBNjTmTN5geNq3nBLla7OrGWuXzbPLrIP
         UtfqyhBLwJj4FTdfzj8dG9zskd+SbyaWHAhgB6VVt+BpBTh1UEfUW1k7JRqI+85cgsid
         4QsLFo5+7D39P5bQrJvuAmKdAUb6naNuAHOb1D21VtXMpL/jo8XokgwshxAjqYYe1Dbd
         MzUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796199380; x=1796804180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
        b=e1mbb+CE7iL2cJibHpekL5p6JhFEyjO/yuzZs2R3spKbRBAUBXO888XMk+/rC9RRmw
         U0tK1k7h3o/qCRxlELQVQh+eOHXaK6qQ+jPhCWrv7a564T4+Rsbbi/L+DjWseqkTO910
         n6ehPzl7aRTBQfiJJQFM2dj98CEZFUJkWA0UryQi4qlxV8PsV5WLNNFTPcMkZNkEQar9
         kGJsblD6UD0ZJz6LsJepyXfbyWD4AijULefZCBq9KKdCtut77NqtoaVrQZNQqcuFkgVu
         HUrxLAHxfwwqGuIVqocqIFTsqRvHoL2R6LPvvfam6w9s7yEa4QFppuj81//dK5K6aKgu
         Tgzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199380; x=1796804180;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
        b=OvqDheWRyGntL+rza6DxQz/M4hE5I+5w1f3roCiagyb1eLUiF9sAbFDHWHGQ9WyKka
         Oh15EwXLO3Dl03uiT/lrgC+hlFANvmfxIrY+qTIQVgniwlznZnDkiGTT3gfVqYaqff2O
         68j0/eIdxcIbl2v7/gmOOmtlYkDcuAFgQD08X8GgVROg2LwNaQzilPnCG5301tqSG92Z
         FJCVCgMOKB5MWcg2VnPKo83k5gk/MJ9ccEYPiExTsFMRzDJbvcsYmBHl2QtGMjYS1Av/
         S3MUTH4zOUArZqGL5+DtPa0U/SZsVCzB/vT/2EYnMabDxG0qLcyn5GRECETWvoreBng7
         9Oyg==
X-Forwarded-Encrypted: i=1; AL+hErHwx9EzRVr+TeLhW8aiIMTW+q6tijraEjJPJ5wRioEFwxAQbGoRRVWnypZz5gq5m/zlELCadaU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+W6r/tWAhUWUIuBTGo8rcKPb9V8UO88NbPqSmJhhnt71SSd/eC
	6rRfcWxSFv6KaVujKLQcEDJwXaKtyr/bd38SouLsauq10w85tkfig806iKVV3BHXh0smlf0bJr2
	tNYtYmJMZEg8x6H2lOwrJOKNLDdj3y7zY4AGjLmrTpGFNg/aUXZmf4UXuEFB547sJoPT0sT8Vzb
	expYPDhoyv/BKanKofI6U7MQEm1mkZ8QGF
X-Gm-Gg: AZFdTZff0qgG0iV9KcWzoVrYmV/VOuUNHHRosIVKZL70GtqEojdcYMpAs7DI6nQ9L3L
	ww/+A0uYiJJObAGxJnmF++LF7jxljILduF60S0Ss1KCwfscjUkDkbzySw1si/OXkD9RkerHW/0U
	DfPUHIXDXvE65ntKSB9MEO9byrOP697OPb1b0vt4obe+NecJ+cSOpWjQTv9sDYucDXuxx1WS70a
	r+z9va/X0touzPSYRvBQr5u6qItFgXkM7LXhHV3qDzN5b4EawruPUEdctM=
X-Received: by 2002:a05:690e:d5a:b0:67d:bcde:a161 with SMTP id 956f58d0204a3-67df4407a4fmr12279898d50.16.1796199380369;
        Wed, 02 Dec 2026 00:16:20 -0800 (PST)
X-Received: by 2002:a05:690e:d5a:b0:67d:bcde:a161 with SMTP id
 956f58d0204a3-67df4407a4fmr12279882d50.16.1796199379745; Wed, 02 Dec 2026
 00:16:19 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
In-Reply-To: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Wed, 2 Dec 2026 09:15:43 +0100
X-Gm-Features: Aa3M54odycDvkOWTZ7RJ_Fntoov0bkonKFVNZdjFCEsvn5GiqpDNAhiAUaA2-TM
Message-ID: <CAJaqyWd2ZaZAie1-=-CFc0_L2LTehKvgV=cMA3cq9KiJ9qxxsQ@mail.gmail.com>
Subject: Re: [PATCH] vhost: reject used ring batches larger than the ring
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Seohyeon Maeng <bioloidgp@gmail.com>, minki@morningstarsec.dev, YanXin Li <fadouse@pm.me>, 
	Jason Wang <jasowangio@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Linfeng Sun <linfeng.sun.dev@gmail.com>, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:19=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> A compliant driver never has more than vq->num buffers in flight at
> once, so a batch accumulated before used->idx advances never exceeds
> vq->num.
>
> Reject used count > vq->num in
> vhost_add_used_n()/vhost_add_used_n_in_order().
>
> Cc: stable@vger.kernel.org
> Reported-by: Seohyeon Maeng <bioloidgp@gmail.com>
> Reported-by: minki@morningstarsec.dev
> Reported-by: YanXin Li <fadouse@pm.me>
> Fixes: e2b3b35eb989 ("vhost_net: batch used ring update in rx")
> Fixes: 4afb52c2af44 ("vhost_net: batch update used ring for datacopy TX")
> Fixes: bfcde6b64769 ("vhost: fix dirty logging for in-order used ring ent=
ries")
> Cc: Jason Wang <jasowangio@gmail.com>
> Cc: Eugenio P=C3=A9rez <eperezma@redhat.com>
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> ---
>  drivers/vhost/vhost.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index d1831f4e09981..a00151932e4e5 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -3181,6 +3181,7 @@ static int vhost_add_used_n_in_order(struct vhost_v=
irtqueue *vq,
>  {
>         vring_used_elem_t __user *used;
>         u16 old, new =3D vq->last_used_idx;
> +       unsigned int total =3D 0;
>         int start, i;
>
>         if (!nheads)
> @@ -3189,6 +3190,12 @@ static int vhost_add_used_n_in_order(struct vhost_=
virtqueue *vq,
>         start =3D vq->last_used_idx & (vq->num - 1);
>
>         for (i =3D 0; i < count; i++) {
> +               total +=3D nheads[i];
> +               if (unlikely(total > vq->num)) {
> +                       vq_err(vq, "Added %u > %u used heads\n",
> +                              total, vq->num);
> +                       return -EINVAL;
> +               }

Putting the check here returns -EINVAL, but some buffers have
effectively been sent if the for loop ran any iterations. But the
caller cannot know how many buffers have been sent. Perhaps the check
should occur before the for loop, ensuring an all-or-nothing
operation?

The caller is already broken if it performs this operation so this is
a little nitpick, but recovery is easier that way.


>                 if (vhost_put_used(vq, &heads[i], start, 1)) {
>                         vq_err(vq, "Failed to write used");
>                         return -EFAULT;
> @@ -3245,6 +3252,11 @@ int vhost_add_used_n(struct vhost_virtqueue *vq, s=
truct vring_used_elem *heads,
>         bool in_order =3D vhost_has_feature(vq, VIRTIO_F_IN_ORDER);
>         int r;
>
> +       if (unlikely(count > vq->num)) {
> +               vq_err(vq, "Added %u > %u used entries\n", count, vq->num=
);
> +               return -EINVAL;
> +       }
> +
>         if (!in_order || !nheads)
>                 r =3D vhost_add_used_n_ooo(vq, heads, count);
>         else
> --
> MST
>
