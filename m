Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796759827;
	b=B0SwG8+HeqD640p6GT0Iew0zLbGX140IlX5YWa4nPPB9CQb9/P62XwuXJCjWBx+Tbyhd
	 HdrjCiA6JzEixtlZYSUcSVpB0bMAYy1iSmohizwlMLid+O3YRu9/y4mGB64dPLqGHAyB3
	 wqn0Q7PiEvrluDy1Edx8o6PXr3KPdACP5BCwx9lU/siQj+rxZnFOx7xZ9J3F4uH0+99tY
	 Jw3wWCrYIl48KbL8HmBl0ZGXUgth3x7p3xT4Y5ReMO7vicwIGU5IHIQVKLpc1EdU8ZpRP
	 ZFSlHuBIbB4gY9zdKFXMD3azk1VZjKRHOrI3ZII4Q6XkI8jALmhjUAJ2R4snetJqXtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=R5x3kvI1nQq6oVfyZJ7SH+xn8TqEAWeozcY5+fjqrNk=;
	b=UiFf6M0VS9/tKwrKEpHZdDuM9e7lJIi6SjBzBWUfZkhAJgALR/WyDoRIdbXBuqFO4SdA
	 DDr52ImTBrVOMR8DSQ9tWlc7BLqUv+VkdbVQc05dLnfdkpAjMjSXAdtI+kTztn0W1mAUQ
	 ricxS+lNjHhTLwGYRTRe3R7JGO/MleSKiDPYRD7S1ccj+S0diwS8w0Sgg/dpXy+m9xWpk
	 W/B9fTcsbsnWWM9i7RKj2ibP92dPXNAQy3qAssDfh3lhGbECd4TUq/LUc/kbNGB6dWohl
	 4Dnn8PV6hYQ9uTKan8nYFPQnYX9PpRP3ZsW8o1KhSQFwQJaZT4BzO2mbcsQmgVefxjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PgN/c68X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD5B606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 19:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFD5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgN/c68X
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-677d35fd1d2so251479d50.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 11:57:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759826; cv=none;
        d=google.com; s=arc-20260327;
        b=fQ2QS1tlbPEr3/W5IJDU9jed3kjq+SmPBlPe8pvfAXGnkmpbRfgzDtMgbvTXEPQ9Tt
         h6Zs8CXEkW90zxis+McWiwuPDfu1BGKg47ZLph1dr05zNVSh2wiW5Wi5nVK3yDQXNb4p
         mLvpyn8qLeBaysrmE0+jW6C1ybrEQRClVKUekX3eIMyK8rpXiR4mh+yV45N/goOMCsh/
         EmQMP0y62TOBEnRPA7z84OHDoMlptACmR97BNAZg9QskyCNXaOYQ4X5nzsuVDHavNoWZ
         uGNiFXwLcKh4U2rpASvdMesW9PP++7z7zPF7VHoUKtaRDrORmMRbQYEGBd1aomkPYVR1
         08mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=R5x3kvI1nQq6oVfyZJ7SH+xn8TqEAWeozcY5+fjqrNk=;
        fh=a8hPYwnKe0oj4DpmqJikoCHjtvD5kZRjyWMT+Q25fcE=;
        b=Xyklya9e3tgyhEHlQpfkYTbO32RGPTsSVzwJ4KHyc/RhIdgStv+7ElSWz8tMuolMlL
         4LuFFIKOlSYR/QWhTOBuWKuuJ4b85Nhi/4nlKEq1VHeXuOkKycgRy1n8HKtmBeg884fF
         Z/K+h9EX73InLK//8N+FpEdm6RAOU3fZKzwlFNAOrCorCPeKicb8AFjr+FGezq+QLu6i
         Bb7DrVBsp9ZoFbbKsq37ncV7QYhVK1cpfwTE5wDSEV713lKCL/YrcBjos8OXT8l+7uBG
         ZRz6zTPl3oYAlxG2APE4fK/UMV9n6jLxS+6P4fkXKL3ahRiP78PYPkC2VOAYawbdLYK1
         KLrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759826; x=1797364626; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R5x3kvI1nQq6oVfyZJ7SH+xn8TqEAWeozcY5+fjqrNk=;
        b=PgN/c68XCfrhsfKLUp78CLw3nPIePNUuGNdu3PzmoBkGa4XluMbCxige2u7zumhYWr
         zBUDWTBWlyhR+TYN8zQe6afC0DtZaQxHRDnqKC+er6VLb7evK1mZmcAMpa+WfOuN0gQe
         gUUMfc/Di9slLpmf+x++KwLcQQjmK2YUZEo+mGDe2g25jbHTQnEh339tFcrJ6tn5RWKa
         M3TbS4E2y4iWSIC8eghQKymisfHifbD2+zdbMA2nM3eO67nnDzDCEDUinH0zsDEZBn5B
         b9cXQHeHAU06+AaHy+8Rmt+KyQSQDZrLlGeS1m0f8Tv/lJxsfzbHzteNNZ2DvfoQ4/5T
         eJGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759826; x=1797364626;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R5x3kvI1nQq6oVfyZJ7SH+xn8TqEAWeozcY5+fjqrNk=;
        b=D5DPiJj/FC8IdbJPH14WchnhbE0Xj7CyBVi25/fLiOMCxZUN+BjmxeLv53eSDMTSAQ
         8MZHNL2UMpAQhPB62sqD1gq+KHfkm4MBzgj6Xorsml8cMxnkcJLS6vk1xj2/wIN3rEHy
         BNqnraQ/FXZ9JgQtg9m0k/arKwprqgZT48DND6Zr0tS8kBAWUahHg6oJWy66en0hdR45
         MjtZKSYd9313R6EC2Q232dwUvCoMLL+Ew19+gpZgOamSsXPOdSLeNHoIPwFoWQvxIyr6
         eAGYpbaux/S4dDRD5rf+tp8CYPp2uSSBaHodUT9adMDBfRROlOC7B8odZG/rUUaZQXCG
         YVgQ==
X-Gm-Message-State: AB4q+uFyvKkqdVTH4r3CpdNP4Gq2ScT4tSkrOalyAQqFRgkMhi02kuW1
	MSje8l/Qv0kb50InksUVLJZ1zcDYHXphONU591I7MdL9M+52NfrkO2T7RizM/R3uQbXHfsoNL5h
	oEbsK4qxfZml+bMIo1tRxx6mk3+uTh1k=
X-Gm-Gg: AZFdTZccKIX1AqhHYEdGDCIVaHplc7V9UJMlsNUTw+/nxVge86LtYErB1CYD0K3Mqtm
	QGhCUIDODgblF0vkB+DYQ16Ac25Bjei6pjvwRvDWTD3GU/H7LnSvScCaAzyFWHmfOf+uv76zc9t
	xCDS3FOWheisI4UgMmTsmU+GxZ3dyxCjoKsSlTsMFj5ardea5Yw/Zpt9nqD46PgOwe6JT7tOvs0
	xy8n29badUnOcSikrZhxdazT8NHyODQEyOqpASwqM137avslLvgoBqBEIh9q9x9kORTRQ47FR26
	4Bk3b+/ZHgVfPyoJz27ITXvp1OyVGed/Ecvkyt9r9PWUE9CwHkKrLI+EncI3vjzpMW5pqOX+ePZ
	Xby4FfBd2INRVtgZW2Eij6eZ+ViijJBUdskfv9hMSMruIYY3+vCNJy6zcCiR115cGS/ksOTTCzq
	+Gr4HsiBlzAe+xHxcmgRTGTIKfHNiZur7xOc+IAWk5MR7NVzljlwUOijU4I7dFVhn2hVaGVcJAk
	z6uXiZO1kr8KHU7uU00
X-Received: by 2002:a05:690e:11c7:b0:67b:e062:2983 with SMTP id
 956f58d0204a3-6802da7638cmr62676d50.27.1796759825870; Tue, 08 Dec 2026
 11:57:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 11:57:04 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CABOQOSUJSJHMUfSDo1nKGVfmY-x+d0bE1DdcOHMxFbgXAZOtKA@mail.gmail.com>
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com> <CABOQOSUJSJHMUfSDo1nKGVfmY-x+d0bE1DdcOHMxFbgXAZOtKA@mail.gmail.com>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 8 Dec 2026 11:57:04 -0800
X-Gm-Features: Aa3M54rM2TpV_fGGnz_lbbdk-XGvmrI4Wrw0Qjl_jAchCEgw39JbECaK65MBZVo
Message-ID: <CAKb52UTMk-AeLoKq6X_djXhuOdn0sTL=aTg5oE9gTm+maRXWrg@mail.gmail.com>
Subject: Re: [PATCH net 0/2] net: ethernet: mtk_eth_soc: fix PDMA transmit DMA bookkeeping
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: netdev@vger.kernel.org, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stefan Roese <sr@denx.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Jie Feng,

> I can drop this from my patch series in v2.

Thanks for reviewing both patches and for carrying the index reset in
your RT3883 v1. I'll include my original PDMA TX completion index fix
as patch 3/3 in v2 for net. Please drop it from your RT3883 v2.

Thanks,
Gleb


On Tue, 08 Dec 2026 09:49:20 -0800, Jie Feng <hjf3108@gmail.com> wrote:
> On Tue, 8 Dec 2026 at 09:46, Gleb Pesin via B4 Relay
> <devnull+dormancygrace.gmail.com@kernel.org> wrote:
> >
> > PDMA packs two buffers in one TX descriptor. Keep the skb until its
> > last descriptor completes, match each DMA mapping with its unmap call,
> > and clear the saved lengths so ring teardown skips completed mappings.
> > The first patch also corrects the shared mapping-error unwind, which is
> > used by QDMA as well.
> >
> > These issues were identified by code inspection while developing the
> > MT7620 port. With these two patches applied to net at 06fe740f7bec,
> > mtk_eth_soc.o builds with W=1 and KCFLAGS=-Werror on little-endian MIPS
> > and arm64. The standalone pair has not been run on hardware. Earlier
> > WE826 tests covered a larger MT7620 integration tree, including active
> > teardown with DMA API debugging. No MT7628 or QDMA hardware reproduction
> > or DMA mapping failure injection is claimed here.
> >
> > Codex assisted with analysis, preparation and validation.
> >
> > ---
> > Gleb Pesin (2):
> >       net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
> >       net: ethernet: mtk_eth_soc: do not unmap completed PDMA TX buffers twice
>
> You might want to send this in too:
> https://github.com/dormancygrace/net-next/commit/c865cc487e7008aabd7a6616be5515b7541a657d
>
> I can drop this from my patch series in v2.
>
> >  drivers/net/ethernet/mediatek/mtk_eth_soc.c | 32 ++++++++++++++++++++++-------
> >  1 file changed, 25 insertions(+), 7 deletions(-)
> > ---
> > base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
> > change-id: 20261208-mt7620-pdma-net-20261208-71a1a9b539b7
> >
> > Best regards,
> > --
> > Gleb Pesin <dormancygrace@gmail.com>
> >
> >
