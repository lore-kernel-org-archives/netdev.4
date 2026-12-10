Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920020;
	b=lcvZZefmUWU/ZBT2iRjSJNS1c72Iq90xvyD1ke7eS4VMeOP72oOPpqMKYJ4bCoQPp16M
	 XrP+s+whKfR8tqPPa4TJNZCbroZ9rmTBVoU5VwW3QjP+8P8xHYQxvl3puxXX23NHC9gPA
	 Sj8iL7n3fhKxcBiLfLrBQhrCo+JGdSj6rOql9SJO+Nab7QaHzHoRJCu9C2eAhaZNgbLK+
	 PqkYjfIKcXWf8QOxFwIrmo1nvtIJFsNXSJJNiCDSxVBPMNiEaTqNoJdAa0iKHm4ZzTAxp
	 C4l5+nYG/TBmiJEZqPTA1zGyxXVVvApDRalPVroksdlw8s3c0BazcGL9aORrxgP9MBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920020;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5cYWNKNSQNxXKhcI1KyS5+wCj5dxUbgKi3rAWnKBpU0=;
	b=gq0LGP+jsXy0WUUG+20tpZQ5gTe/8/1lxmbmRqaZcS8K9IKN9aq6g3XOIZzUd0MBYBmt
	 FaR9udHhXRQPsEak4il7arYVsKp7nKVy/HNiXa51zCf6W2yuza8z2k+zsrcEL0yPBJBuj
	 qMlhCUvFI4ZJRBlgEqRBtMKjxx2IEuYcH1b6ET3Qhfmpr1Q5/zZTilFQ274W5F2vrq5fv
	 r1vQINdsUtGp0Sx6aYYQ+vSFsyoF2G4SGcXuXw5QAcFV4/WEF0YlK+O1A+fR3e11qUrth
	 JZI+P0Wo56W6+AzNDbo4jGD75VJUcU859GJ9BohKS9hLk0/Z/A+wSF8M37wuTfFmPSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SJvf1oQ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C60D606A696
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 16:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJvf1oQ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B293F1F00A1B
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 16:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920019;
	bh=5cYWNKNSQNxXKhcI1KyS5+wCj5dxUbgKi3rAWnKBpU0=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=SJvf1oQ/su7PpVPuzeXBHEml8jmocLt8qbMsMHikWth8BuNoJFr5hPWeL5NZ9E1RC
	 ehRhWoGrvnvLijKEWL/+3SgN+IIf0JQ589ajPPM6QmidnougEPqqZIi5P7DJ+6E/N0
	 DOBa0iCVrqHNEkSGIQnCnYiYXi7ELYRZIZ4l24T8U/mp1IbGSRq8efKD8VHET87+Gl
	 /nssbUlQoeTdtFPBwn54XoEy274tgcshbirmjeeAItpMBEYQV4LsPtPUs5c7oYF2d5
	 ywPXg+ifQ4NVqtcKiP2esOCSjimnKK95rWZVTRd9859O5hTxCN+wNygAY8FvnS/6eZ
	 YCBaPpMzWuELA==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b0082525edso7964631fa.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:26:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFOvb4EvWDKuhyZFo/McB8jQ/mhX5VXD3ebqywxE52WLsT1rgFfyLxAE/FB4mCoA2zNuJZXyTM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpo6VsaDu2QpTbzbML0SKwhyDOLtuGrOb9Ni2wQH5cvNb2pa2x
	8bXhdQ6npOUXjlvnlPic/lyuzfz7gQE8aKhiaDmhLWrAzuwGpk3Jcamepqe4juCiRvX9qbbBkMf
	V9raEsOEJEzXxKDrfb6dIPmRIRva7njw=
X-Received: by 2002:a05:6512:2214:b0:5bf:bd7e:197a with SMTP id
 2adb3069b0e04-5c3b4b31c10mr1598654e87.16.1796920017999; Thu, 10 Dec 2026
 08:26:57 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208145335.2357050-1-wens@kernel.org> <20261208145335.2357050-2-wens@kernel.org>
 <20261210132159.54702494@pumpkin>
In-Reply-To: <20261210132159.54702494@pumpkin>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 11 Dec 2026 00:26:44 +0800
X-Gmail-Original-Message-ID: <CAGb2v67dAkr-psYU69mkh-tsWLf+ANRxU1PL+7kOPabKzr1jRg@mail.gmail.com>
X-Gm-Features: Aa3M54p3IgxY5y3caHd9tca7GeRAZtRkMMs3pN2LYjvwmEluwhd4aVFIqasgMTA
Message-ID: <CAGb2v67dAkr-psYU69mkh-tsWLf+ANRxU1PL+7kOPabKzr1jRg@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: stmmac: align BUF_SIZE_2KiB to 16 bytes
 within 11-bit descriptor field
To: David Laight <david.laight.linux@gmail.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Arun Iyengar <aiyengar1990@gmail.com>, 
	James Hilliard <james.hilliard1@gmail.com>, 
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 9:22=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Tue,  8 Dec 2026 22:53:33 +0800
> Chen-Yu Tsai <wens@kernel.org> wrote:
>
> > Normal descriptors use an 11-bit buffer size field (RDES1/TDES1 bits
> > 10:0, maximum 2047), and the DWMAC documentation [1] requires RX buffer
> > sizes to be a multiple of the DMA bus width (4, 8, or 16 bytes for 32-,
> > 64-, or 128-bit buses); otherwise hardware behavior is undefined.
> >
> ...
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net=
/ethernet/stmicro/stmmac/common.h
> > index 17cc0dc7e79d..947eac0170aa 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> > @@ -535,7 +535,7 @@ struct dma_features {
> >  #define BUF_SIZE_16KiB 16368
> >  #define BUF_SIZE_8KiB 8188
> >  #define BUF_SIZE_4KiB 4096
> > -#define BUF_SIZE_2KiB 2048
> > +#define BUF_SIZE_2KiB 2032
>
> Is BUF_SIZE_8KiB valid ?

See the next patch?

> Should BUF_SIZE_4KiB be changed as well?

4KiB isn't limited by any hardware restrictions. It's just a step between
2K and 8K. So it can stay at 4096.

> Maybe define as (16384 - 16) (etc).
> I expect most people who will even vaguely understand to code
> know the small powers of 2 off by heart - so no point obfuscating them.

I suppose the next thing people will ask is "why -16".

> I'm also not sure the iB suffix makes sense either.
> The buffers aren't that precise size.

I imagine they were originally named because that's basically the limit
of the buffer size field in the descriptors. But then over the years
people figured out that there are additional limits to the size that
need to be accounted for, which is what got us here.

Essentially it has become the actual size limit of the buffer at this
particular power-of-2 step.


If you want to discuss the style of the macros, I would like to leave it
out of this patch series, perhaps as a follow-on. This one does actually
fix things.


ChenYu
