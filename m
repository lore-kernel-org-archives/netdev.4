Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796869979;
	b=qZBM0s1pc9uKFYeHr5eLmSlV+WyMeaGJ/d6zClO1ebTscDWwrBMx21s+OwfX2iSMlEKT
	 uC2UUZ3YMGypgeAxl7+TZLwuw6X0k9BvfryjyhwHUmnMAhA1ZV1++fne5DSbFtq1DTqc2
	 2Pn6IIAvYG4ZoPe/BqWAsi98sUj2bfmjdyNPhfrO2J78Dkc/3HewcgpBiBpoVmoDvv+Wl
	 SsqM/AB3adgeDf1K3dAVb0RcLzw+9b8AXMugCyRs83bVTchi2Pa/gIIhxBPGEBftGiQy5
	 WGZ2cpWTG4Z1w6/UJ7PBOkBB0CyRf5R6E1kV1uKkYpNTE10OMVDK983r7qHuoK0LDTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UOOUTi4RtmWhACF9/U3A07mYNRJSwxmnVkpnzW1oss8=;
	b=SJrQX2AvJ5uDzE1fRuw3/QvyRwYwKCRPSdahGhRenrmp9RPk9Yqu8bVT1P14ta07QY7/
	 YlwG0I/MeTPWAYyA91G71JSD6hiCbQ0P2EnvHT4LeG/UrFH519g5zQcTTEFK0v7m5M8Cb
	 hZq6josvQQ6ZPLf5vt0qnhK/HZXGzqhSqRPj++2NX5DPqqFu2rm6SzBK+IhWqJuP/HBsF
	 qaTMjXe1N7D800wlaXldt4swFn/RKo+3yoUhTVRvyeB79fKtgcJHRMH0zEw8gP3YK+tpO
	 wn99qYIXOLGnKN0H1m7zCz18vtFJBE77YN7HMuH4M+NvcPI2gbUGBYpmC2Di+Qist5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASvMhgUv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 519AF606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 519AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASvMhgUv
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso91879e87.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 18:32:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796869977; cv=none;
        d=google.com; s=arc-20260327;
        b=e/yzXCYGyLFe67mjstyAQoVIiE16/8qxNALQmXF+ZJqmRiEQpuYJCwsUo8az6cS4xf
         ruJbxvad5D2pboGB37qyGwU0zOWpGDVDWPlt0L5Q2k0AGzp+qustT8HdWCCymeFUeLHH
         /+IfDPjhVkI/D4wuIv+//dobvJTxFC0kcLtDNE71DDmoSwHwJCX3c35EtF1Ntyr/YHAT
         CkrpgEhJ2lOAXMDiwqYiClxAMWjDcAQGsZ4p8/8lzCcQfm0C7hpCX00lCi5+3WCSwvj2
         QAG62p3zPX/VU1fQL/rWk8WmCX4zKaHestWTweAbCdLVnj4QkrD/2ele9UuGMpxMCFOW
         BYJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UOOUTi4RtmWhACF9/U3A07mYNRJSwxmnVkpnzW1oss8=;
        fh=5wZCyh2AUXzjtimDrdeluOhn4Ldc1+eVpFUlZW8Si7I=;
        b=hStd7RwU4blhL7fSmGfnk5XAunvTcqqBOqJe04oWY2Pk3NFgCsKyrkOuFslfqNKPn+
         FUxVMT4x+6ABEkBD3DlQsLe08vlDmAFGqoAhCAPQd0oA2EjMuyMq8PG0kMzsMdFsbMl5
         5pp/1ASxRbdAvGy21YokhetbvZgJ4kGE0NOHyVduUGseRfwNrRbVvd8AVfOmbHy4p9X+
         Z4lTILHhuoNvshLbxKGbCs+ZyIOjikrOBM7aPo/8bJGcu/3yJWdCz7URwHDG9grvPMMJ
         Tia2C+XsB9l0vyuiLNw6RzFhDHl11ioTWFeithjW7VVRYsdkxBsplAT/rrE+m+iP/9Bx
         M77g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869977; x=1797474777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UOOUTi4RtmWhACF9/U3A07mYNRJSwxmnVkpnzW1oss8=;
        b=ASvMhgUvxw6vOgdT3Ei50pxKAjZ1pjD42Whlf6T8QqMrFhOF5MO058lwMrzDw+V0hg
         DymUMTpk4c4OO1mUTIHJwHc5ew33/6tCNun5FDktPlWoSBqpUi2KxQcBBn39p6T5wzP+
         s9gC6yLuqv/Z7Ugci3zTdX9NcEU/XE0GgqgYJ1i7P2WEDkie5nqGRwZQZvu+fVYQtEYF
         fspXaHPrKnvN76OCUvE42o8uMJeqJS3niz7BnAh/cyNYkaaFHIkHc0SzEoLzwqRaniGq
         lkLe+J26Fqpx4yEHpKrE/EuY6xZ72KbSfFmn4eiHXmH+9gKSd8EZWEPrV8aEIDFzCk4I
         wlDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869977; x=1797474777;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOOUTi4RtmWhACF9/U3A07mYNRJSwxmnVkpnzW1oss8=;
        b=1QKuqv7jfqP4mdMt7whifryTggIA8071Vy4Yiu4VcJEHxEUm50zSv3H95huhdszxsw
         ReOX2i5OFQszAFdnYfirjSBp5Dt0Nqf0HRuR7+y5iZPV4yQd3/ag8jTHchItlnbi9pGU
         BNeyk0PfHtuX8IbXAFN73Jt5UYvdqvh43C+JSbAQuMpNgW3p8BqKoB8+4N6VinLdTeSp
         F7l+BEcoE3ly+MQzvnRSKLWYnVvNeUt/dwZkM70xCjofNBGl9lRzikaq2xDmPbVGWjhz
         qkE3kRisGzwr11D0gd8OgCNmU9agi22ise0ipSK1h6DTniiRZgwmNI+RhzebMVhVuuBC
         Ye9w==
X-Forwarded-Encrypted: i=1; AL+hErHRsjYRWp7BypucKuEzyfwBC/4ih+wBcjJL2fdIhPuxrAPa9IC6p+ThHB+s5Fi0TxL0d50LvLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8Nc5gCY49z0rsY3mqVzlUaJXPelUVShXBct9I1eBn5bXTLkEU
	9jF8LAtoSElhOCyigRK32xl8+Os5+zQ4yJ/MeD5D4lW3fBl9nVuKqM1bwcAigFTY4+6KBS/cY34
	3mqrvC5PQf/Ho2DBXwn3W6BvnTLQ066aVqund6vA=
X-Gm-Gg: AZFdTZct08we+VQk820jiuBibSNxvLZUsLopFlFSZUh6CgqwzaLbDAD93XW/t/5fDwm
	XqaZppoWZHe/6L4cN/XxdcCSpcpJsI0SfmrrtyyFGK76vRFqsiLF5bvjnxs5nld/xa9P0EUiCau
	PQRKtzdXkM6U4oRHwb5IkAjFpO7mLQxqHM92PxjIDhQuVtj1a9QNG9znfQkqkjh2HTSsRRixUI6
	17htWema21dSunAVgS0r4o3EXKyHO5BLgwn8Qha175LFcqWwpGK6kTDAu9aR/H+Ij5mvSET36uA
	/UY9/gD3JpnCabqlCGkEyWLkcUCA8+3P5xk89tJ8JS7wt2iqQBbR+SsNswcurj5ciQQ9UmXhHAO
	cB59oSPa31E5iP5gZFTkqB1oGihsr02qCBWw69wnpXF561tLwDcESmFxLmKU=
X-Received: by 2002:a05:6512:12d1:b0:5c3:3b2f:9b2c with SMTP id
 2adb3069b0e04-5c3b4bbdfe6mr1260588e87.33.1796869977294; Wed, 09 Dec 2026
 18:32:57 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210010713.56011-1-rlaguswns901@gmail.com> <c0aba6a32b407d0447cb80b4c17220b5b45a6a2f.camel@codeconstruct.com.au>
In-Reply-To: <c0aba6a32b407d0447cb80b4c17220b5b45a6a2f.camel@codeconstruct.com.au>
From: =?UTF-8?B?6rmA7ZiE7KSA?= <rlaguswns901@gmail.com>
Date: Thu, 10 Dec 2026 11:32:45 +0900
X-Gm-Features: Aa3M54osWhMgyaC_K-Rjw84hHHXWT8rr0L9naDpwcTvVLXHlHfCzbhFCTn3Gx7k
Message-ID: <CABuxg+hjG1EQVWkRWrhFUMPupcc9mMwLK1G+p2CNXpeWxgoKHg@mail.gmail.com>
Subject: Re: [PATCH net] net: mctp: propagate local route creation errors
To: Jeremy Kerr <jk@codeconstruct.com.au>
Cc: matt@codeconstruct.com.au, netdev@vger.kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jeremy,

> Have you confirmed whether it is safe to publish the route before
> assigning the address to the device? Will this create a window where an
> incoming message may be received, but cannot be replied-to?

Thanks for catching it.
Yes, there is a window. The receive path can see the route before the
EID is installed, so a reply may use the null source EID when adding
the first address.
In v2, I'll allocate the route first and publish it after installing
the address. I'll rerun the allocation-failure test.

2026=EB=85=84 12=EC=9B=94 10=EC=9D=BC (=EB=AA=A9) =EC=98=A4=EC=A0=84 10:39,=
 Jeremy Kerr <jk@codeconstruct.com.au>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1=
:
>
> Hi Hyunjun,
>
> > RTM_NEWADDR can report success and leave an EID without a local route
> > when route allocation fails. Create the route before publishing the
> > address and propagate errors other than -EEXIST.
> >
> > QEMU fault injection confirmed that RTM_NEWADDR now returns -ENOMEM
> > and leaves both the address and route dumps empty.
> >
> > Fixes: 889b7da23abf ("mctp: Add initial routing framework")
> > Signed-off-by: Hyunjun Kim <rlaguswns901@gmail.com>
> > ---
> >  net/mctp/device.c | 7 ++++++-
> >  1 file changed, 6 insertions(+), 1 deletion(-)
> >
> > diff --git a/net/mctp/device.c b/net/mctp/device.c
> > index 9f76ff092..c55ba5a3e 100644
> > --- a/net/mctp/device.c
> > +++ b/net/mctp/device.c
> > @@ -229,6 +229,12 @@ static int mctp_rtm_newaddr(struct sk_buff *skb, s=
truct nlmsghdr *nlh,
> >       memcpy(tmp_addrs, mdev->addrs, mdev->num_addrs);
> >       tmp_addrs[mdev->num_addrs] =3D addr->s_addr;
> >
> > +     rc =3D mctp_route_add_local(mdev, addr->s_addr);
> > +     if (rc && rc !=3D -EEXIST) {
> > +             kfree(tmp_addrs);
> > +             return rc;
> > +     }
> > +
> >       /* Lock to write */
> >       spin_lock_irqsave(&mdev->addrs_lock, flags);
> >       mdev->num_addrs++;
> > @@ -238,7 +244,6 @@ static int mctp_rtm_newaddr(struct sk_buff *skb, st=
ruct nlmsghdr *nlh,
> >       kfree(tmp_addrs);
> >
> >       mctp_addr_notify(mdev, addr->s_addr, RTM_NEWADDR, skb, nlh);
> > -     mctp_route_add_local(mdev, addr->s_addr);
> >
> >       return 0;
> >  }
>
> Have you confirmed whether it is safe to publish the route before
> assigning the address to the device? Will this create a window where an
> incoming message may be received, but cannot be replied-to?
>
> Cheers,
>
>
> Jeremy
