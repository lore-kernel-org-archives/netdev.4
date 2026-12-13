Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150774;
	b=qziXnsSoLtkiVOgnHC8xrBwELOpJwjUxLhnlWWSWqfBXblSj0k3aycZgE/pQ7LxcSHQO
	 DYoM3e+3vRO6t0Xf71ZheBZcelbjiUEyerT+jOLd3rXvPJHwX+4MfXNjTCbacZXaUD+mY
	 6WDmIyMFoKM7WY5QNDN4ch+k3S0rLZc2eufZBkloCKLAg3RvQyxVwS6I39FA0iGGz8YT0
	 /l0FjIKSBIpd0ukqAlSQyDUPigonM3igSx4ipA9w05QvVbmYrKZLsV6MZB/ddny8r2s6+
	 +3Z3nucT6iqrTkLCLFQtGT+Nm91ClI2Y9KRd0Brpmp7GOdoy0UAjIWFLGT61kfg4S1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150774;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3v381EnAsFLzdmk5uXc2DjZ+cOz+UqoV79xzHAFuyDY=;
	b=KDTGuydjsa8skxXWkUl5sz98CZgcCzM2jEwwIBXCIPoKTkSfMhfqLZxeJSDVK5MqrK8S
	 8KpQ9jd9hGl63ihsDBalPz9ExGrh+0jSUIFR30IN44gx/IhIzWjhyWqFlL1IOgKQbWWiD
	 4e8wHQzM+7R49dA1frwvGUzLETGt8WxpvPVyjOSBynfDsL6tuBBu5IH0iA26o0TpaTqI5
	 hG8kU4epb1CtqH9mr3j6EjTI26Fph0xv1EpImzKtUCNePcQApcazIExGnon6ddJeNLWRR
	 mQRUcWOMxTeA5qhc/zI5WqNH++CmtYVjGrbxVjjHaPQ4MQfuQqeQLe4FayHIPITEZYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9kN82DP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F299606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 08:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9kN82DP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38781F0157C
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 08:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150773;
	bh=3v381EnAsFLzdmk5uXc2DjZ+cOz+UqoV79xzHAFuyDY=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=f9kN82DPknqQBcS0FBgvzT7d6AfUy3CMoP/ZQ0Jx2S5nO87wDt5+UwJ3+jaCB9GRn
	 ezM96ep9wW0kELvIkCWDOFu2P4cjbgAR0PskiFrHoPJiWMwsuanPTCPePK73SOsGnR
	 XHoUEK/gik6aML9QtsHr2SzznqTe1XlbWyGL4O8FkOsBxHEbdezkrIsQNIyK/o5A6K
	 QXdOlrtxjI/qmizEmogB0tNtrG2C47zAD+PtSwRs/cSMnMGKvELu/tq8EWYJ5KPdYM
	 rqTXRYdy/hQLOk0o7sAth3zIFEN3MY99QM6DYoGu5KF9f/jMiK9GGp/QlpHlGJN8dD
	 Rldafjl8w9u6g==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso24423331fa.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 00:32:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErErzXpDnpCQm14RaHdeSNWh+k4sjarn/Cd255A2IZF4LNuA2i8JR67Q6q9zFk65jHbhQQLNg/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHoOHCpIahOymPl2YzRceexfEGqrCDQdp2v+7vfRGNqWPVKArc
	2Sx3aDWtPtm2uqgLKEgIIrb0SWwO1+yuFeiJXCDm0LL211NBIhaUQBKbCDzMNrsMMR5FiJ8v20/
	ln3LaBfkLCqQrPo38Li3C0q928nDYxAw=
X-Received: by 2002:a05:651c:1a0b:b0:3b0:2733:a9c4 with SMTP id
 38308e7fff4ca-3b4c2f1f522mr8081721fa.27.1797150772129; Sun, 13 Dec 2026
 00:32:52 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208145335.2357050-3-wens@kernel.org> <179695259757.3148.4726490611016151098@kernel.org>
In-Reply-To: <179695259757.3148.4726490611016151098@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 13 Dec 2026 16:32:38 +0800
X-Gmail-Original-Message-ID: <CAGb2v66nExkSCeT1z6iY+NcW9bBiKR3xq==Puhwwne89=F87Dw@mail.gmail.com>
X-Gm-Features: Aa3M54ppU3-d1U_PrWts-PaTUhpvoqSllnp6iuQtKdsdPEeGuki26FIi9UdfC7g
Message-ID: <CAGb2v66nExkSCeT1z6iY+NcW9bBiKR3xq==Puhwwne89=F87Dw@mail.gmail.com>
Subject: Re: [PATCH net 2/2] net: stmmac: align BUF_SIZE_8KiB to 16 bytes
 within 13-bit descriptor field
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	aiyengar1990@gmail.com, james.hilliard1@gmail.com, 
	lorenzo.bianconi@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:29=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] Chain mode with enhanced descriptors: for MTU 8151..8162 this
>   patch now gives a 16KiB RX buffer size that the descriptors cannot=E2=
=80=A6
>
> --
>
> net: stmmac: align BUF_SIZE_8KiB to 16 bytes within 13-bit descriptor fie=
ld
>
> This commit changes BUF_SIZE_8KiB from 8188 to 8176. The goal is an RX
> buffer size that is a multiple of 16 bytes, as 64-bit and 128-bit
> DesignWare MAC DMA buses require, while still fitting in the 13-bit
> enhanced descriptor RBS1/RBS2 field.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net=
/ethernet/stmicro/stmmac/common.h
> > index aa0f6c1f4bfb8..b534a7da9e02c 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> > @@ -521,7 +521,7 @@ struct dma_features {
> >
> >  /* RX Buffer size must be multiple of 4/8/16 bytes */
> >  #define BUF_SIZE_16KiB 16368
> > -#define BUF_SIZE_8KiB 8188
> > +#define BUF_SIZE_8KiB 8176
>
> [Severity: High]
> BUF_SIZE_8KiB is also the 8KiB/16KiB cut-off in stmmac_set_bfsize().
> Does lowering it give a 16KiB dma_buf_sz in chain mode with enhanced
> descriptors, which the descriptors cannot hold?
>
> stmmac_setup_dma_desc() uses len =3D mtu + 26. chain_mode_ops has no
> set_16kib_bfsize callback, so stmmac_set_16kib_bfsize() returns -EINVAL
> and the size comes from stmmac_set_bfsize():
>
> stmmac_set_bfsize() {
>         if (len > BUF_SIZE_8KiB)
>                 ret =3D BUF_SIZE_16KiB;
>         ...
> }
>
> With this change, MTUs 8151..8162 (len 8177..8188) now get
> dma_buf_sz =3D 16368. Before the patch they got 8188.
>
> enh_desc_init_rx_desc() still caps the hardware buffer at 8176. In chain
> mode it only sets the chained bit, because des3 holds the next-descriptor
> pointer and there is no buffer 2:
>
>         bfsize1 =3D min(bfsize, BUF_SIZE_8KiB);
>         p->des1 |=3D cpu_to_le32(bfsize1 & ERDES1_BUFFER1_SIZE_MASK);
>
>         if (descriptor_mode =3D=3D STMMAC_CHAIN_MODE)
>                 ehn_desc_rx_set_on_chain(p);
>
> A received frame longer than 8176 bytes then spans two descriptors.
> stmmac_rx_buf1_len() reports dma_buf_sz on the first one:
>
>         if (status & rx_not_ls)
>                 return priv->dma_conf.dma_buf_sz;
>
> So stmmac_rx() calls skb_put(skb, 16368), but the hardware only wrote
> 8176 bytes.
>
> On the last descriptor, len (16368) is greater than plen. The
> subtraction in stmmac_rx_buf1_len() wraps, and it returns 16368 again:
>
>         return min_t(unsigned int, priv->dma_conf.dma_buf_sz, plen - len)=
;
>
> stmmac_rx_buf2_len() has a plen > len guard, but this path does not.
> skb_add_rx_frag() then attaches another 16368 bytes.
>
> The skb ends up about 32KiB long. Roughly 8KiB of never-written
> page_pool memory sits between the two real halves of the frame.

Multi-descriptor RX is broken anyway. If a frame is split over two descript=
ors
it currently gets dropped by the driver. I plan to send patches to support
multi-descriptor RX.

> With RX checksum offload, stmmac_rx() still sets CHECKSUM_UNNECESSARY
> from the hardware status. Could this deliver corrupted payload and stale
> page_pool or kernel memory to sockets and AF_PACKET, or forward it out
> of the host, without detection?
>
> Chain mode with enhanced descriptors and MTU > 8162 (for example 9000)
> already appears to be broken the same way. This patch adds the
> 8151..8162 window, where dma_buf_sz and RBS1 used to match at 8188.
>
> The commit message only discusses the buffer size value. It does not
> mention that the 8KiB/16KiB cut-off moves.
>
> Would it make sense to cap bfsize at BUF_SIZE_8KiB in
> stmmac_setup_dma_desc() for chain mode with enhanced descriptors? Another

Yes. Will do so in v2.

pw-bot: cr

> option is for stmmac_rx_buf1_len() to use the per-descriptor hardware
> buffer size and to guard plen - len the way stmmac_rx_buf2_len() does.
> >  #define BUF_SIZE_4KiB 4096
> >  #define BUF_SIZE_2KiB 2032
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261208145335.2357050-1-wens%40kernel.org
