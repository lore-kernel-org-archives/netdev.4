Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892089;
	b=4Rm0P6Xn341xwJBzqXeE40azBkY11BI04so3vZTrChtG1ndQNQoR/1CttWNQ2HDpMJD0
	 tON3tdjvFAvE/V7ALSgSsQkZ45B2T757DVAFlI9St301jIg6ZBaat0iW8FyH9RNQjfUC3
	 IxDdVSYLwtAzkFVS5HLrXlYBmGQPZXZ+rVwfoATsBZHLQd35F4ZnEw/nPVh9qXGC2lz6o
	 jmpwvJb5O5h0PzG0y36+YBz3qJkbMj9FBYjPcFmr9Jj/OlZ74tIfpSWEll2ySIJC+BW2C
	 NpBLpkJCuxPMAWAR+ObaJ0mAxY4z6H8u44nEfx/r1Ekzw2nuAhGT4hL7Rey1PKky+ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892089;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=T/gBJicA1l4VPGDYngDBWyrbnfzNw+t03FEd16MPCv8=;
	b=O6vOIN9gwZqM9l0vX9KiIyML9Nj7YzTTzDbttw85/YrhDKZqfFhaMdJS/MbwgQR/kA5C
	 pDrv9AdLzEvYArDsU86Nz57ilDb9mgakFn+LAqfQAT9CkPbXLeFe/+Eqyy9PsNOQ+44l1
	 4MprkcQ2lbpzdD2SiuSpZjAsteF8f6+5o+gwyoLHLUASvAXS6bVxuIeuMX5VO9szKj+7r
	 lvcYzQdzDaXyxeyCOatEGAZaWCFdWq6bc4WowM5FfIpE1eyb5t3IuzjKhMMbtc1PDHKcF
	 tRCGC+UO/DWH5Nh8RtsOCKXoL2Ny12T4618rQtjH6nIiKRhJPkEQsGO2IojVOji/9kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEa1aET2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5635C606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEa1aET2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E13A11F00A1C
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892088;
	bh=T/gBJicA1l4VPGDYngDBWyrbnfzNw+t03FEd16MPCv8=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=hEa1aET2iRgpIcMyEGWJULWnblJy7/9VkVrcbe8pbenFEZ5bMgOBpdDf597FQBuoH
	 mBU5PBgfIT4CuSjh3VXYJ3oxE0BIIErSHLALbnYHJYnQ6fZSWn/GhXDUDjMmJnKABn
	 0ps4ciMYPWSf4La6vdByv+1e5X5hbXbzHfsgX51ETFI1KydhBHyu59X468/7VQoDzd
	 7jPiIut4urzJ/XJ2AXsYemzGOlYb3BR+LDrOQkEJDUCB0enkWeFGEAf40K6tQ1h1rd
	 Hsf2EBtXTyDfV2yeViPW8BxtVZQQiMm2zjZC/+XMvGDuVY0XMRmlaxQG7g2rrI2n2H
	 A8J0RWesg4c7g==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso16021441fa.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:41:28 -0800 (PST)
X-Gm-Message-State: AB4q+uG1Pctn6H9aoMuUWe7wg+ODYlB0Q1wneK62kWNzx6ZABgliteUJ
	DqUoiulW++St1+y2K23inax+mlj9bjqGaGv6v/zziByQEiHUspIJlx9rv4HIuxO2HOcmwuLotAD
	pRjZ1p46X+Hm4ia3Bgt0hgRgoRObXKMI=
X-Received: by 2002:a05:651c:a335:b0:3ae:7d51:5e5a with SMTP id
 38308e7fff4ca-3b044a68a4fmr12668891fa.26.1796892087207; Thu, 10 Dec 2026
 00:41:27 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208145335.2357050-1-wens@kernel.org> <20261208145335.2357050-3-wens@kernel.org>
In-Reply-To: <20261208145335.2357050-3-wens@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 10 Dec 2026 16:41:13 +0800
X-Gmail-Original-Message-ID: <CAGb2v67tASari=OzbmHpYXKZX3nPFCEhmatVE4qvgSC80i8yew@mail.gmail.com>
X-Gm-Features: Aa3M54pF5LnfspNoQYzdNYfkVAb2vsimwXsbnxnb3UFfjFEpXvp6UiV04ofigdA
Message-ID: <CAGb2v67tASari=OzbmHpYXKZX3nPFCEhmatVE4qvgSC80i8yew@mail.gmail.com>
Subject: Re: [PATCH net 2/2] net: stmmac: align BUF_SIZE_8KiB to 16 bytes
 within 13-bit descriptor field
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Arun Iyengar <aiyengar1990@gmail.com>, James Hilliard <james.hilliard1@gmail.com>, 
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 10:53=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wrot=
e:
>
> Commit 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191") changed
> BUF_SIZE_8KiB from 8192 to 8188 so it fits in the 13-bit enhanced RX
> descriptor RBS1/RBS2 field (ERDES1_BUFFER1_SIZE_MASK) and is a multiple
> of 4 bytes.
>
> However, DesignWare MAC DMA engines require RX buffer sizes to be a
> multiple of the DMA bus width (4, 8, or 16 bytes for 32-, 64-, or
> 128-bit buses) [1]. Because BUF_SIZE_8KiB is used as the RX buffer size
> across DMA descriptors and registers, 8188 (0x1ffc) is only 4-byte
> aligned and violates the alignment requirement on 64- and 128-bit buses
> (where hardware ignores the lower bits).
>
> Align BUF_SIZE_8KiB to 8176 (8192 - 16), matching the 16-byte alignment
> of BUF_SIZE_16KiB (16368) and BUF_SIZE_2KiB (2032).
>
> This patch and commit message were drafted with Antigravity (AI coding
> assistant) under the author's direction and review, and compile-tested
> with W=3D1 C=3D1 on arm and arm64 (not hardware-tested). I don't have
> hardware that supports enhanced descriptors.
>
> [1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
>     section 33.6.8 (RDES1 RBS1/RBS2);
>     Intel Arria 10 Hard Processor System Technical Reference Manual
>     (683711, 2023.07.23), section 18.5.3.2.2, Table 192
>
> Fixes: 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191")
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

I got my other boards back up and running, and this patch has been tested
on

- Allwinner T527 (DWMAC4/5):
  verified DMA_CH0_RX_CONTROL =3D 0x00083FE1 (RBSZ =3D 8176) at MTU 6000.

- Rockchip RK3566 / RK3568 (DWMAC4/5): verified RBSZ =3D 8176 at MTU 6000.

> ---
>  drivers/net/ethernet/stmicro/stmmac/common.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/e=
thernet/stmicro/stmmac/common.h
> index 947eac0170aa..fe47760058d7 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -533,7 +533,7 @@ struct dma_features {
>
>  /* RX Buffer size must be multiple of 4/8/16 bytes */
>  #define BUF_SIZE_16KiB 16368
> -#define BUF_SIZE_8KiB 8188
> +#define BUF_SIZE_8KiB 8176
>  #define BUF_SIZE_4KiB 4096
>  #define BUF_SIZE_2KiB 2032
>
> --
> 2.53.0
>
