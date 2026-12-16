Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797464995;
	b=SQuGIF25ZPsoqWRqA34tA48qG2PaT2piXzD254oxQxLPOo8tp8X8UOEJ2pBry6j3nWLo
	 A3ThFUROn7QBk2rTFuaSANPf6nRtHERxfjYnhNt4TaPltebefPIFwum/EZrDIBoOb1g9W
	 Pw9bZqe9g64LJv7T4BLXYdgVBjAsNqgCYpDIbkc2DUmiOQRgZ3XyzqE8R0ExL7kD11JCy
	 GJfTfG6GDTx6XQXkaIMAb0dN8RFD2jYW10cBiurnAmebQ7G2C9YmSasjEmlvoUQzpkTrQ
	 nsImbRse8NRWB1tMKqVLPevb+BQRpQPKUmApscQPrMAuCwDDPe0RFoTKtEtPz+earVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9Aw6SZ/jeo4EDjp8ZzF6dw/la49USsWjOia6TlkCM5o=;
	b=XW98ucK0xz1n7SDwm8wVS1W2IN7203gcsg87QoKm5+N4SxPPlnt4rDxRlzqPD8p0QWno
	 oQk+3dmiSd4UmQKJupKsTQbX5NMwkqmdH0rmPxy0+v3ttS3JJkHs5jxcx2eQ8Auh6e/ng
	 DPjLx7GjbT9DDKew6fE+fkgox+L5hiVa6uURBJ3CbCd/ja6IgB3vTuvDU6PVBqpk1kX50
	 bo77tF9qbNNT5PXKgP4Usb2Eyp7zwjA/kPJ+KfJJwdrbtTK3x8DjD4L07gJmYhhcKNXIn
	 ANLpvimHGdRIM1opOWhpLbpvaOOsHBxHpNW09VctK5yWaEwZ8D5T9xnA40U3A4bMCmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nexthop.ai;
	spf=pass smtp.mailfrom=nexthop.ai;
	dkim=pass header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=WytLGWOy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8115E606A32F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8115E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=WytLGWOy
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-680b2ca9f8dso133401d50.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:49:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797464994; cv=none;
        d=google.com; s=arc-20260327;
        b=JV/i4/ak0RUuUA0zh6veU1V0cUk7lvPYL0iThDDGxICHRNcfQxFMAwaJMc2uVSMS/T
         UmSH8zZT5GjZHcrI8jH9yMP7fAs6XeSs+TMk+VHchrX/mP9PRHIYPdKeXWuqbalK90y+
         ISRlEqtCLGKAAWrlbqbwOBIdvIspFrQsawcpJ16hQi1QGCIszoBi30LwlOsPUN/yDg3A
         57C8XZYbI9KTE6hcCsg5HUNE3qrK7LFD4cjOHWY8wlZ8R6cwx8UGPZJqETQHfrGBrLKE
         Fi+iLAvKRzDDnDqNt7m1v08ZgApdppVAurxLu4icJ7zO+mFWmoRprQS2zzq3mpMygrGF
         wWww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Aw6SZ/jeo4EDjp8ZzF6dw/la49USsWjOia6TlkCM5o=;
        fh=Tr7zqjbPhHqWU7ObHF1lbJ38USGYvDgKpWiFO0Mc4lk=;
        b=AlMOjQTRxFoqHGaAy+NhdYtaDSl1c6TO9WjuRooS+I85nN5dLN7g00jt/+N4zu6U53
         DazYpWO0zx5CaYBWLl1jeBu8Avo+aaU3Qmtf35FcX9USx/tLwujczaTcdEI9nxQ4TX0V
         fTOuf0jLBp0bAFESCaP4a3TkmV7IQbo7f3Nw8nyq7nX/Q+RgwtFAAv1S04SY0yCRvoDH
         +6Ty7TslEClfxHHDfl88xBLpr62rjmrz1f6SfxiSfLFsbpB/G+yH43xSdCr8Tvt+4Lyn
         fcx27KpqmakQd1DrbpOGM2wJXofC7xRqIG5Z/o4F9JsFxc0xuhTc8IADKBRiKnkQM9pg
         8feg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nexthop.ai; s=google; t=1797464994; x=1798069794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Aw6SZ/jeo4EDjp8ZzF6dw/la49USsWjOia6TlkCM5o=;
        b=WytLGWOyEUNqPkvFjzgQZ7oBjwVUAR9ziHiTULuwIXcmPlwQ20k8a7/paB3CxdM886
         m8eVTbKiAhSp7TagWPSqyca8R/+LWoznYzl7437KhmiZ/lAMkd+3W0WGL0DAS2x7CNIx
         yj152Augtb7h1jFhT0+DXl0AAUVdOpvkFX5CmOaAHc0bcMoLL9X5WzWu4U5G5Uv56uHV
         /WOpuCiea7GyPGPQ4K9bs5BLeAR3IUX5cOCq95MW41USBpGnw34n1bsqYbTLzOAz6OUW
         SYC1+75+jU7fXIEYl9ObCwfyNmmuaZCp889uIgf333XVwxcPcIFaski9GX8YU02hW0Ot
         X7NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464994; x=1798069794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Aw6SZ/jeo4EDjp8ZzF6dw/la49USsWjOia6TlkCM5o=;
        b=hXCtIZAXSXbon5t+tS9ZM/TdW2fSp7cUMfW1st/hL24tMK2x5sHsqp9V/u81HkUBF7
         i4gEkPySXetGUfxpF+X2nRV+TbjJmWrj2XuT8Vrft/GvBka+WYdJUbvK4KLsSezS6+dG
         y/O1TnBvwcn7KEo/TSfTtr8btbffcK4qaxdyFy7UalkCTlnp/15T3JbTUaFn7sjsdRz1
         mCOHfnTBe79SV3jOsBdDsVLhxCJekyl0/4A7mMUibrnQdblgRrj1IAa1Vie/XfeYD24f
         pRqqfxfy/HXLVAADP5c1+1nakJWOrJiXo1jzCvg3AZKhy5WuoUFXduGWGCpe/iC7x5Dj
         OqnQ==
X-Forwarded-Encrypted: i=1; AL+hErG0pxQn1N2RPMg2IeBepIbe/jhMqSZrV0npRDjQi/kaHP3vhoNBDbVGfYlj36r/CAl7hj+qirI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZpCsdpVPFIA4l7u98IrHjXJG6EU9eYsL+IrOKRPlTU1ohwgGK
	9JCRAG72qjX7T0HvkelxkrYMKMt5Vpo/3QiwZ0cDYz+UGklzbbODwYD7fwWkGK/JON6J6iVpUGk
	KbxvkbBrXQTtw248qwYtXsDrYSGA1T8pZXzLeaDDlIw==
X-Gm-Gg: AZFdTZcx0rCl6+opnAZk0XyveFYMQt1m6CrMYla6ONX98h18yBY7Xkm0OaAxXgTC/FW
	4ShPUafn2q8pnwqNXRWBFSGe0tfQaUNAryimL2qVA2f7a8IdggcfwEs+3mAiarKvLILPiCmmMvn
	inUFw4mKixnwTlKc3TT0vq4as2r0ENtlaC/bSf+JgvigLz5fgq6Jf+sZNREMaKimGGZf8F9Lga/
	qkEk0MbfO4itJDKefAn6A5EuS1XvcgxBdqc3945Hg3kkN8XExA1nMn89f4cI1/di7OFg27bMpIQ
	wwLR8xXDUrRmu62jx/COmwIZM285mpayiE6cd/49Jcu2lBXxKxji4TCJZQEi/+lMc+Xvz7RjUeb
	eTpQMvJb+342L0Y/G2qmYERJSqRITLtjzN7iuyh12uX9fn6FfRc1BOoXZ4CS54ulO9k8Xb8scZL
	S6jMNIIJzlVtVSQg==
X-Received: by 2002:a05:690e:1686:b0:680:a710:b0f1 with SMTP id
 956f58d0204a3-680bd5ac871mr46915d50.55.1797464994516; Wed, 16 Dec 2026
 15:49:54 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-tcp-l3mdev-exempt-ports-v4-0-b2d4465a937c@nexthop.ai>
 <20261204-tcp-l3mdev-exempt-ports-v4-1-b2d4465a937c@nexthop.ai>
 <axjS0mZGabl_AzvD@google.com> <CAAv61uR1oPjoUd1rM5RYcx7oPQUcXCfaJB3xb1t00yHfJTV=rw@mail.gmail.com>
 <CAAVpQUD37tHbW-sGu+dmgRjAxdnL7R7zqL5YEmT0FQku4ZNchw@mail.gmail.com>
In-Reply-To: <CAAVpQUD37tHbW-sGu+dmgRjAxdnL7R7zqL5YEmT0FQku4ZNchw@mail.gmail.com>
From: Kalash Nainwal <kalash@nexthop.ai>
Date: Wed, 16 Dec 2026 16:49:42 -0700
X-Gm-Features: Aa3M54qrqItQrh_Dd25VF1jkLvFmr24HYyamc8FSaggAziVGJatU4JC1WI2RD4Q
Message-ID: <CAAv61uR3OxFGyEkLMV7dhc6YNU9HVktS=+Snm2Au-Qsd2E7-yw@mail.gmail.com>
Subject: Re: [PATCH net-next v4 1/2] tcp: prefer a device-bound listener over
 an unbound SO_REUSEPORT one
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Neal Cardwell <ncardwell@google.com>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:32=E2=80=AFAM Kuniyuki Iwashima <kuniyu@google.c=
om> wrote:
>
> On Wed, Dec 9, 2026 at 7:52=E2=80=AFAM Kalash Nainwal <kalash@nexthop.ai>=
 wrote:
> >
> > On Tue, Dec 8, 2026 at 9:42=E2=80=AFPM Kuniyuki Iwashima <kuniyu@google=
.com> wrote:
> > >
> > > On Fri, 04 Dec 2026 22:06:14 -0700, Kalash Nainwal wrote:
> > > > compute_score() scores a listener bound to a device higher than an
> > > > unbound one, but inet_lhash2_lookup() and inet6_lhash2_lookup() ret=
urn
> > > > the SO_REUSEPORT pick of the first socket that beats the current be=
st
> > >
> > > This has been raised multiple times, and I have local
> > > patches to address this and related issues more cleanly,
> > > so let me post that.
> > >
> >
> > Thanks Kuniyuki, I am fine with that. Could you please add me to your
> > patch threads so that I can locally test your patches in our local envi=
ronment?
>
> Sorry, I noticed that I forgot to CC you just after sending the series.
>
> Please check this.
> https://lore.kernel.org/netdev/20261216072809.1914227-1-kuniyu@google.com=
/T/#t

Thanks! This patch fixes the issue for me and my testcases are passing
with this.
I will keep an eye on when this gets merged.

-Kalash
