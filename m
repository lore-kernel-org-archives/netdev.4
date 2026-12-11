Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797005444;
	b=NG4tJxinymkSvh2j1qkQ4l7FQA0Xxu/a9dD03B3eu2DyDPvRWsRoy48Iq4svxicTYNby
	 knyeUfLONnVtTiLRYF0SPFzFa0SsIdZ0usB0hBeeNHmyZMJ7Ubh7M2JLSU0qk5g28lqze
	 cwLepEjTIMqD3mOsZ6+tT0BosCHjsh/g1d8UM7tzIihdDFzLaj0v8jMJ/F+sQsUdVnJRD
	 e11cMfoVYix8IVvuJbOEZ3bkMRTHFeEOkZ8xD0ZnP/07vWUdbi3G2TwRaJD4VVdE8g8Tq
	 dWBqsrL3zsZw1BXNhe5OmlfCHqrHrhk0UxwQ1KMhUCvNPMy33ZWGIoTS66j19iuZsbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=56qY8VR8GStn6KQsgXcV2ETvHa5e7G7K724l1DjpOj8=;
	b=eeFctdPzX5dQh4UFu8pxP0XniOtGwI5fCaFXuRM1p9RO9i0eOZPeOaJXR9khuPWCJ+Cd
	 U1a203oczxWfNv9wQhuC+SPjf0ALF4u/gZLgWjkiUBbtfKZkmazvyVVEhg3i6GlwMHal/
	 D9+KEGV7DgTX1t0AoxcMV3VPUimmt6wn5DUaWXI78IAcMyf3JWuQQpqelS7XIfcmx/6nA
	 KeuPkw1r6QtYHFgzocAN/MXjQJxFWifU20bY2vOJYbJQzvhmBTb8oXt5sKL9ZyIuQyg6f
	 9gSF0gZl+YUlcJ2FQUdfNHsMRVGVXqx5x6HWELqnQ1oAoEDWgIsZXXCbTyh4ddX1+gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhaVPBEJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4047606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4047606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhaVPBEJ
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4ea3c5afaso7775577b3.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:10:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797005443; cv=none;
        d=google.com; s=arc-20260327;
        b=Gk201iYr4W+lykamlXdduBeKKUZBlqRnj0zraQrnRhvt7F48EGhOfxuRG7i72PQIgD
         REXoEZ+QFjy35YxfU4DVVXtrIOEnxQiKFlzL84B1QsUwTeubyUOZnJe0T/NZd5KaB5Q4
         wXy4fbYu30FRDPbHac3KPPfRMaCdeGwysEwY8VPZsAwRrtfqUbQvDftx7AhNAhBGRloz
         gDDiBCetqHR4XGe9PpnM2wlnrynepqULe6uyvV10wcn7s3TGFPwfZLCB0BbJUfAq2FFO
         ZlB+CbUQxagCVRjmN3nWShyD6Bqsfuz4AIpSyTCyVKg+UH9HZ6r0jGlX1OgSlJiRsyvK
         W4lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=56qY8VR8GStn6KQsgXcV2ETvHa5e7G7K724l1DjpOj8=;
        fh=0bYPnLT774avDdLdnjeZ0ZA/ifZ8+2KV1O6pfAvBX/Q=;
        b=p1KwQjZF12XJ0rOTK3mToNmd/sart84qtmhBstfvrUS1/mfphRodbOCKKWL0LSUU8t
         XGOsGyNak8MR6WDlRdXiG6lIKNCKl/Sg+8odHIVtkNuCSNIXzQZSBHmsnQKjkTtFxyjK
         KRXbW/tmLDik3Jl/m4/KPRFkqmKdVxwUWQQ04BQ2LymSdhOyklGxPPc41Vo/h3UPtYoT
         XsHsOW+m65q2gYuvhDVdoqW+TyfYX5514hspV9A71lThpNuqpn9lf/4p0H+8Ogi/EK40
         QYdBSbnSBhfq03CCpRw+aXaUIISGLASoZYjxsdzUnbWAHnzBDwe4JvYxlXx0UbwE34+9
         TCEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005443; x=1797610243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=56qY8VR8GStn6KQsgXcV2ETvHa5e7G7K724l1DjpOj8=;
        b=IhaVPBEJTeL0XysOe0asxDHcLCyybvDRz0yog/WDLv68segCTmJ5lAHLYP9DQ6NRXJ
         JENcsjaeI+DzLMVpkmzF11NNNAhiTbZt4VKmZONZ7ticUQU9bhkwdHJTVha0tpuypn08
         AMjd/qvn5FvmzBZ6UhyPQYsWyR54e+sZb5cod+c5KtpHKSu5/NJVYOALO6k92MdGVm9v
         vhyttU/TGxiiEXFrd2XMw8Hch6jRL8VBPniKVk1ZMd6KrM83Yk32pKEsPg5cSbqf1I3p
         RHlyC2mCzLwDgsM9dQSt1GXNiMdiyqUfYKnEZfniz2hr4LiIMFHdzXyEmJqzVgK3TEjY
         60kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005443; x=1797610243;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=56qY8VR8GStn6KQsgXcV2ETvHa5e7G7K724l1DjpOj8=;
        b=AYYOBipEYFx0JsVRS6DyxfilMy+51aQZ4WkKLsX3akm59trHF9ENmQotlELymitW2E
         +5WvkTxFbRlCeMFA+M7SI4Koat7rVmUwK1pQUnHvjNAR1vYeL7oBUqKSJdrsvGmYlOf8
         v/7zAGwLx7ftxVNfBvrF/X4ZT1a6K2abkhrN9i+dSeCV3Eh198V3nbq2pZAm6RIrCYEG
         5r9XdQU5fG0lk1fnF85JD+IPPsYG76U6tPBUXhA+RbOEcrxMZni2dPywBZfMS9dgg5wr
         ilTGsqZowGizuE93N2gRzOQRoEFjkPxuygavyh3qubxS/KlDx4yDFL33ix/W6zrUIcoS
         DSVg==
X-Forwarded-Encrypted: i=1; AL+hErFTsTcTKSpv9DYyagm1F8wTumpEZuk/DzdxvqJcnYjtXmDRVw8FwFyXleu0nUFBm/qXgOzdQwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRR/LrypiQ+PmME+MgjpIGgGtsph7aKM0JsJ0LHPMhdLOxi+pR
	cM6tuWZixJQFQcCbVROz00kGcc3KXHICQGRF4EdbwOhVFzuJCsj5QyUrAoK7BQv9JJ2a7K1BFFj
	wz6bMiAT3AnGz5ArmSc8ixD4y+iHvv0w=
X-Gm-Gg: AZFdTZc4M/rNDOdhAAyCMOn09eIVefj1/Hi98rlHT0oJwh6dfciA59QePTdCcbPS7ZU
	Od9fEW+XWXUVenZmLq9IxL24wNFBuSwB9dDxfnq+Qfxp3dcUGnNsz/dNmdQte4QvU4Caxj1oB7D
	lyVmQW9nC+yPPZGaATqBqadylnwpEkyw3R0mLuW7o40Oqoe9N+X6DN/WaM7IYU91u+tfnMQ1zDg
	Mz4P/h8B773h4H1x91BvoqAKsQRm50uZQMj0SYn3kkYh43RoO/n8SICMfkDKMAduD58uTicP7AX
	nB5M0QliqrAjsAxdYZMenAVGRmMVxK7/MpqLVP238Vt5MrEat9uf4eT+5I9DPD4oz/ZGfZlmh73
	6c15AUitb1ELwkd3IiamP5E+/DjMuKifs5A/HlpFkmENzn/RDtvGVtnxVR6xj4amdSHv3EXPAi4
	CaJefG1vuhaZSGOjqvONc00gCpVOebRwo8JqPnZhmsRG9S5vvnN3rYttiunljQ
X-Received: by 2002:a05:690c:38a:b0:8b3:59dd:11bb with SMTP id
 00721157ae682-8b75ead3102mr18486107b3.32.1797005442657; Fri, 11 Dec 2026
 08:10:42 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209172216.3169356-1-luiz.dentz@gmail.com>
 <8f2f00da-fe00-472c-8320-3a794e96be92@redhat.com> <CABBYNZLDZiNu0mmYgwhKVPDTo7zz4ULO=5uRUQLh8tsCyGaq5Q@mail.gmail.com>
 <22162415-b6c9-4181-b940-65b96f8c4e49@redhat.com>
In-Reply-To: <22162415-b6c9-4181-b940-65b96f8c4e49@redhat.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 11 Dec 2026 11:10:31 -0500
X-Gm-Features: Aa3M54oJ5m2opffRKJ2Bob5qIdFoj7QLi1F9P5kzwZKaLgGO6__KCcmzsTYNZLs
Message-ID: <CABBYNZKzWWGP55gt8DG+NjRskU+WgrakBesqGCTK=Qhf2A_-vg@mail.gmail.com>
Subject: Re: [GIT PULL] bluetooth-next 2026-12-09
To: Paolo Abeni <pabeni@redhat.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Fri, Dec 11, 2026 at 10:48=E2=80=AFAM Paolo Abeni <pabeni@redhat.com> wr=
ote:
>
> On 12/11/26 16:14, Luiz Augusto von Dentz wrote:
> > Hi Paolo,
> >
> > On Fri, Dec 11, 2026 at 6:23=E2=80=AFAM Paolo Abeni <pabeni@redhat.com>=
 wrote:
> >>
> >> On 12/9/26 18:22, Luiz Augusto von Dentz wrote:
> >>> The following changes since commit 77bc0f253ff9fe1656f6e0fe9e9f5d3da9=
1faf60:
> >>>
> >>>     Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session derefer=
ence (2026-11-24 11:54:40 -0500)
> >>>
> >>> are available in the Git repository at:
> >>>
> >>>     git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth=
-next.git tags/for-net-next-2026-12-09
> >>>
> >>> for you to fetch changes up to 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c8=
45:
> >>>
> >>>     Bluetooth: L2CAP: Keep credits from completing security upgrades =
(2026-12-09 12:11:10 -0500)
> >>>
> >>> ----------------------------------------------------------------
> >> This conflicts WRT the current net-next; my resolution would be as fol=
low
> >> Could you please double check it?
> >>
> >> Thanks!
> >>
> >> Paolo
> >> ---
> >> diff --cc drivers/bluetooth/hci_qca.c
> >> index 158f294c1890,f695fe3c70e7..492db07b967b
> >> --- a/drivers/bluetooth/hci_qca.c
> >> +++ b/drivers/bluetooth/hci_qca.c
> >> @@@ -2436,9 -2500,9 +2500,9 @@@ static int qca_serdev_probe(struct ser=
d
> >>          struct hci_dev *hdev;
> >>          const struct qca_device_data *data;
> >>          int err;
> >> -       bool power_ctrl_enabled =3D true;
> >> +       bool bt_en_available =3D true;
> >>
> >>    -     qcadev =3D devm_kzalloc(&serdev->dev, sizeof(*qcadev), GFP_KE=
RNEL);
> >>    +     qcadev =3D devm_kzalloc_obj(&serdev->dev, *qcadev);
> >>          if (!qcadev)
> >>                  return -ENOMEM;
> >
> > Hmm, I don't have this change in either the bluetooth-next or
> > bluetooth branches. Did something land on net-next directly?
>
> Recently, only the PR from you.
>
> > Anyway the changes above looks correct, we do have bt_en_available and
> > power_ctrl_enabled has been removed, it is the devm_kzalloc_obj that
> > seems to be new.
> That change comes from:
>
> commit 4dd10fbbeb9c33709edc89916e19c03c780a0751
> Author: Kees Cook <kees+treewide@kernel.org>
> Date:   Wed Oct 28 23:16:33 2026 -0700
>
>      treewide: Convert devm_kmalloc() family to the devm_kmalloc_obj() fa=
mily
>
> Possibly your bluetooth-next base is a bit old?
>
> In any case thanks for double checking, I'll use the above conflict
> resolution.

Yeah, normally I rebase only once RC1 is tagged. Perhaps it is better
to rebase before the net-next PR to prevent such conflicts poping up
to you, in that case I will be the one resolving if anything landed
that affected bluetooth code in other trees.

--=20
Luiz Augusto von Dentz
