Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684892;
	b=gATAEi0TGygECZCA+GMBVXm8W5uYCdaMemyJ1f3/CEdnM6usAveXvtV8UBcwbgKcZ8jZ
	 JZwYc7nhg8ZqXI1Bp3aqH4qwV/dZ81/F8sd2ggDT3Ii+uL8R0x85K6oTlTomsg/b6MUOu
	 TsYh+LnJjyBA24PEz3wyzwrsAd5Ad15/A6L2Z5auHMjhfn1CwaMkEjHXf4IpUnaNYhCig
	 EeQtOU2TM8aKD6FlHeA1CgbYViLTxJc31+/iv7wH0ZIOnNq+GWDJRxCukPs9IF9wInJTc
	 9x4+3gUKHdykRdyEcLYw2ygP7/n0QPwh5NQ9KL0jvj3ztTAcFvW7a669vor6XqllKwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TiAhj/J9HNhcju1xWWq7TyRLpoof+FCVs8ysM0S9hDk=;
	b=NbWVN10OHdzgiR6k0Jlperq0TPCALqQlPtsbBWm+U/5R/aNwnNrr74RzspKyxhBlZBdi
	 betqk41Ml6lyZVMnD2hWxIG5Htv8cUex69VSX43zIyA4xPk3rS3ftNkQ4HBibfTaj2UCW
	 DrpVIvnWRo+aGQWqcpbkr17BHjnAM0Hs6bEbiHVluPFtCRCP3dFo6HS4de2jr5/UGlJbb
	 RQbm0b8zejLIg5mAhOSy8+MWabzRxs0TxbfavULt1k4HyJ/a7Cr8TfVoILQrqqaJhovlq
	 WsTSWllwOJLiKK2NTSypy0c0i7qE8XFdAwQzycLgFPo3TzvnEqYapsKt+6NHvdz75fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mxo/P5FM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC04F606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 23:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC04F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mxo/P5FM
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso4870113a12.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 15:08:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684890; cv=none;
        d=google.com; s=arc-20260327;
        b=GA1XQ7X2H6M92PW4c0N9ruaqYWgk9IHzHPwbg1ygURBgDYWt61o+RthtIxyWwcf+Q4
         A9C9RIfH2SLA3z2YSdXC8OdUjy4tVnONucs+Q43dAlGMRqjiOdaK739QePsSfMuoKL1A
         HgizSytJ+cjenxqGjIGOu4/3q5we80OvgJB2VjjfkRvEVrS6D4+Zf0tZUJq8LNiKSXvp
         AhYdCdfitbHyP6cZd/g9JJDXWbQbonxvmkxXfTXtakljpo53hEQ6iUpLVdjSnN7qMwZp
         gsZA5f1hStZRMbpfWa9J5zyvWKWxSKKTSe7DEyLJGiuAvX1udraDdlDrKlapEVcky/UU
         E97w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TiAhj/J9HNhcju1xWWq7TyRLpoof+FCVs8ysM0S9hDk=;
        fh=UvDlm0qKAJRgXuExt/DlqOraBIqd75ifL+82ft3MyR4=;
        b=PiX8wIMi5KVGPNuNWGZU37q4nc0cpJ1yzuDp1xtM6cmOfQbhvAfRa4OnEq039SvD4I
         VBlCjTgRK7PveqT2gXs+gjstEJFRo51HIe5fEv8fU4NYr0MshXbsKAPA/jh5IWW7CjWY
         QJn4D4+YMsWTdfAf6yl4pIXR1QHFR3ovIo3QBThsje5OiUfs5nOdcStTPtE3NgmAyazG
         lEQgXq5c2SfwXgA7MnAT75uWn6ufPPPF/TE4lzwm8gyUUGDQ6R9kq0fVAjSYAt4yShcr
         iUrJIc5V5Mjr4UxSy86wLsRkpWFPq8xP0/Vsgk2rvMQp6yOJG1dhKnH56WBn8TeSbKwy
         sXWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684890; x=1797289690; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TiAhj/J9HNhcju1xWWq7TyRLpoof+FCVs8ysM0S9hDk=;
        b=Mxo/P5FMAF/MV3e/nKMKnjQqmqO2KKv22xxu6Bfi1qtyv7LeIy4PTHwTZIVNJg83bf
         HAFd/u/kfjwBqOgI73brhFxBhNZB0ZZW+d7SkzwUDdTGxr0GCcnq84muvYo1sgHoIk5U
         sdzCAZBzOhnn+n1SKIlsitrZ5LZVWwS7f7LNiIDFfJJIq2eko5+avPHuDOy6j+cK+9he
         AGMOsitBQAKKhbIpLQcGN4B6wm/nQY0aJxCDshDwfwOdVoJImG3e+hLHqNOmnBEfdMt+
         xA7KA/TPaulGgWFz7862Y7/xOvxmVpfZjZGSd1il9paNIRD96aPYaPlG4dT1P+zxOtf5
         R7fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684890; x=1797289690;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TiAhj/J9HNhcju1xWWq7TyRLpoof+FCVs8ysM0S9hDk=;
        b=m22AHTq8dbJ4ZoDgMGQvjE2hivgMLB/8BjRnTXE6+tBzR1yUsK6LfSe6iLaNSljtwh
         WuIdZYvT7nc51089O7O+XiMaazlyP017zqXUS/uV6rdfERW/KrHrijGA56zl2b8D2shh
         UVQOTOin9O7HPLrG+bdp1Z3DO2Mkk3Tu62GLRQyMZ1xzGWQO1qDVZf2cSxp9RvG+Lbzx
         chc/3GEdf4XRbybhmy5yDdt1tmw2WlhuNcBAR1ezkeF32wDAV6/RoSOGGpmuZ9ui1Qwe
         aYFXxcmPl1o9oCIGdljvBczFCBiiVj3C/soDG8M7db0nRV4fT+rQ/sDtFnrMVeI+9xsM
         HKHQ==
X-Forwarded-Encrypted: i=1; AL+hErHVoHH1FKv8/FFdjWe/5/uLASIzlmb0RBzI90pDuzSHr4FTJnXNQ6tRuSRYvDlA2eKYB0dh5MY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEa2AWxXq8RkVhpskDKFTYbooTGqyK+Di/uxhlypanLHQZu0Up9
	r8pzuk7e1dYqrFE1CqZD4BGCWpWQdLaSnNHDhEwPbjf4/8WG1aAoJkwcO6eLGLf7iK+j9jqZ3eB
	/DlOw2c06u51BK45yXFon5eSRjalAMok=
X-Gm-Gg: AZFdTZc84s3olvrt0wAs1kRYBtq2xeBjJ+AOpsSZpZuitHisvKKXwcdX9x/yeNSqDF7
	cZ1PMldSxuwIVMVjwIpIhT1gosWNA1EZgQiXF7CHKrww63nKkV/tihO359kmSURZC1hqRwBkbd5
	6Yw+oABzZVK5t3Yg/VQgIbywayBM/wTEceJbx1vzvyFPuVjw8fRMSc4BZKvpysQwX4xv9q7XzFQ
	Zat0aKBlRO1TgRvvEstoigZdfgZ5HDPyQ2Cw0phCLP2HQyL+lwh3SWB63BK6swPhN2/45FAzQwW
	TXHJj+ISuKIvvg+b5jwKv103nG8rUE1L70baHJTdFsTjaNOAiQtVnnvdMSjbzi/OY2BVVAF6dQ4
	aF1xKpWUzbTsruhrsMWU7zieAwNSLh9swDxJf7IVl9bLSHQhcB+HhvO2oMeZ6nSYNGDsWPb+mwB
	qI1ytpyTGEVDS/cvGRfQRU26idjJxbltSEu1xUmS3RmQnS31Fl
X-Received: by 2002:a05:6402:1952:b0:6bb:bf76:37a0 with SMTP id
 4fb4d7f45d1cf-6bcc104d201mr7181561a12.32.1796684889874; Mon, 07 Dec 2026
 15:08:09 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMnMt5Z8rkRPnNwNc5VUB7zPu_Uzkjc0gHUnAPOXo1ngp0GWSw@mail.gmail.com>
 <DS4PR18MB988372AF07FE105B0F0CBC10FFB7572@DS4PR18MB988372.namprd18.prod.outlook.com>
In-Reply-To: <DS4PR18MB988372AF07FE105B0F0CBC10FFB7572@DS4PR18MB988372.namprd18.prod.outlook.com>
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Tue, 8 Dec 2026 02:08:33 +0300
X-Gm-Features: Aa3M54oXEPvh6-Ac-JIafXTu9RTsUmE6mpFXlS7wdKwlp0bYFtDwnXqe5PMf1Es
Message-ID: <CAMnMt5Y=wMaaS76Wf5jD6Q0RTa-Xu6aBq+JLH=6AJi+e=n56jA@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5BPATCH_3=2F4=5D_netxen=5Fnic=3A_add_DMA_barriers=2C_cachel?=
	=?UTF-8?Q?ine=2Dalign_stats=2C_and_=C2=A0fix_NAPI_rearm?=
To: "Bshara, Saeed [C]" <saeedb@amazon.com>
Cc: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I resend now v2 patch series, thanks Bshara.

=D0=BF=D0=BD, 7 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 15:02, Bsha=
ra, Saeed [C] <saeedb@amazon.com>:
>
>
>
> > -----Original Message-----
> > From: Herman Semenoff <germanaizek0@gmail.com>
> > Sent: Monday, December 7, 2026 12:39 AM
> > To: Manish Chopra <manishc@marvell.com>; Rahul Verma
> > <rahulv@marvell.com>; GR-Linux-NIC-Dev@marvell.com; Andrew Lunn
> > <andrew+netdev@lunn.ch>; David S. Miller <davem@davemloft.net>; Eric
> > Dumazet <edumazet@google.com>; Jakub Kicinski <kuba@kernel.org>; Paolo
> > Abeni <pabeni@redhat.com>; netdev@vger.kernel.org; linux-
> > kernel@vger.kernel.org
> > Subject: [EXTERNAL] [PATCH 3/4] netxen_nic: add DMA barriers, cacheline=
-
> > align stats, and  fix NAPI rearm
> >
> > Harden descriptor ordering and reduce false sharing and spurious IRQs:
> > - Use READ_ONCE() + dma_rmb() when reading device-written RX status
> >   descriptors and TX hw_consumer pointers, and dma_wmb() before writing
> >   RX/TX producer and status consumer doorbells.
> > - Separate TX and RX counters in struct netxen_adapter_stats onto
> >   distinct cache lines via ____cacheline_aligned to avoid false sharing
> >   between ndo_start_xmit() and NAPI polling.
> > - Check the return value of napi_complete_done() before rearming
> >   interrupts in netxen_nic_poll() so busy-polling does not raise extra
> >   IRQs.
> These are three different features; I think you better have separate comm=
it for each
> >
> > @@ -1799,7 +1801,8 @@ int netxen_process_cmd_ring(struct
> > netxen_adapter *adapter, int budget)
> >   return 1;
> >
> >   sw_consumer =3D tx_ring->sw_consumer;
> > - hw_consumer =3D le32_to_cpu(*(tx_ring->hw_consumer));
> > + hw_consumer =3D le32_to_cpu(READ_ONCE(*tx_ring->hw_consumer));
> > + dma_rmb();
>
> dma_rmb() will be called even in case no tx completion descriptors found,=
 I believe is very common case (interrupt raised due to rx),  so maybe you =
want to optimize it a little
> >
> >   while (sw_consumer !=3D hw_consumer) {
> >   buffer =3D &tx_ring->cmd_buf_arr[sw_consumer];
> > @@ -1853,7 +1856,7 @@ int netxen_process_cmd_ring(struct
> > netxen_adapter *adapter, int budget)
> >   * There is still a possible race condition and the host could miss an
> >   * interrupt. The card has to take care of this.
> >   */
> > - hw_consumer =3D le32_to_cpu(*(tx_ring->hw_consumer));
> > + hw_consumer =3D le32_to_cpu(READ_ONCE(*tx_ring->hw_consumer));
> >   done =3D (sw_consumer =3D=3D hw_consumer);
> >   spin_unlock_bh(&adapter->tx_clean_lock);
> >
> > @@ -1896,6 +1899,7 @@ netxen_post_rx_buffers(struct netxen_adapter
> > *adapter, u32 ringid,
> >
> >   if (count) {
> >   rds_ring->producer =3D producer;
> > + dma_wmb();
> >   NXWRIO(adapter, rds_ring->crb_rcv_producer,
> Not needed, writel() already orders prior writes to coherent DMA memory
> before the MMIO write. From Documentation/memory-barriers.txt:
>
>   A writeX() by a CPU thread to the peripheral will first wait for
>   the completion of all prior writes to memory either issued by, or
>   propagated to, the same thread. This ensures that writes by the
>   CPU to an outbound DMA buffer allocated by dma_alloc_coherent()
>   will be visible to a DMA engine when the CPU writes to its MMIO
>   control register to trigger the transfer.
>
>
>
