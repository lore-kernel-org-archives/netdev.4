Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927082;
	b=eg9NLhhZV2EahRBiDPOXAxsktPOgXNtSO7W2xYtjw/UW7dNE7F1Gf4aL7aL4kvqkw2AY
	 m1ZlSRtU10GX5mY8ysx0cWv+5FG7EVFMbMZimtnnf/XC75kSmmNXuwIJ/jSanRs9tprfJ
	 qS+A0GfvTxdi6Kr4OyebmaxlvibZAtJ6fyYSDUuxqldAXDp5oLA9rTFPtwLUqJv0TG/qW
	 CuiJV3ZaMw8EETRDEzR5bvNJoRwanjPRa8LwrVYYiaxWLuT3WcO//lOxVMA65NIB3vOb9
	 QLU3dpNiRfzqJoy6ymfWSnL2LQlwvG7v2JxhGDyQeK0WK5UAx88EoZP+sBVY2dBxb+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fQWRcqKRcy/5rJxGmfbJj2eeXGzD1DEca0D4AiW2KSM=;
	b=T6mGyacVAruLVU/Oox+YdxA7efAU9fKGXXSEg1Bfa0eEkVMXaRJHdNQNvLJN3MXw6g07
	 NgQ76FcRN4P6M9jd1Uk3aQ+sMNtIVIG2oSyG55DFuLthXMexqBF05QxGbjnb2DA6/RLD4
	 2B7dvPdMMYbsg/Ng04C81VrnAvnQYdleH8rLhpOThL1L+a4tlJ4bkNIxOJ6YIpxHbCHSn
	 ROaWFnGBS2H4AgWMS8I+iyRutRecyicLQtHj9Bg8/UhC8YBZZ/2REMdL1lxLgwTKGD4wh
	 ZxzJ5tbIMTnJMpQ/356o/WvSC2vC5ZuQNHZkx0Ld1x75K6tSfNNVGXpL0q1zmxZp30w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpvrXokU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524D0606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 08:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpvrXokU
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56073d44e65so4354591cf.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:11:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797927081; cv=none;
        d=google.com; s=arc-20260327;
        b=WRcRJqcSRxHNTwscekmmTwXkDTq24kQFpSCW5PjRWdp5hQ9Z5mt/JJmEq+lyQl1dl5
         Dnh4CI0V5pIvC9OV52jC4NzAXdBSSomw5xio8LpvZjq90hyYuj8JUwqR7m1tyKFJafea
         ijTtBXoVB0feukKS97zMVLFmaYEXFV/Iud0PSebjNoUW/2Y/mmrJKyZCpCwIhHwY5oQp
         dxsYtV+sy1VFr7PESnLMFipSXiiZirVbijkR+9TKQ8Nh1yC1wM6aO2x+CfKPV0F3iic8
         TKP4yx1cksTzCwd1XbgfukhV5kbKgOMgS6af8jSNzyb7GLAOaoHxn0zitNsnSVA3YVGB
         pbgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fQWRcqKRcy/5rJxGmfbJj2eeXGzD1DEca0D4AiW2KSM=;
        fh=DgejyCGBFejmW9hqoJ0DHX/tYW1QsPlJAEZfrt2lzhQ=;
        b=PI3wcctmopY5kLCO1x7gAiooleW9Lnpq55Wkj1U3s94zH0rYLzyxCrKtBWJBb7+z2M
         m2e6ruVLwVhldhvp/+VYMEKJKgtUm6rHyFqkZY0idwhodqHa0rla0S51+suQMW6o3BFS
         Og/88ne/7SH/0dV/ukvNHWVP9ZrIKBc8rSLK5J7YiMMWqPEtJ/yUIXMTxuF6L9HltsRJ
         0rPMJX0WMVY2LkBHTZ+lFf0pQIXIQFohjCKKTr02xoiS3FICjuhwnAo/mtvZ44muSh2r
         JXexjEitw8906nGR3/p6yyZPEe4/8D01vFzbXLb/ZITzrT5DkrvjY8m5kxPlwor/TD8y
         sX0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797927081; x=1798531881; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fQWRcqKRcy/5rJxGmfbJj2eeXGzD1DEca0D4AiW2KSM=;
        b=IpvrXokUAMCzGDwaNzx3i0dywe8gmkWGT5Y1IyoDGuQsVWFMWBUTn7xwhcoHWfhZ5l
         79HZ5Fd0BLR1O7kkjwC2K1QUiSRg16k958ObOW5fhqRYcxtBGE80IW1MbZeq6tP7hYQN
         nujR0gzmWQI8PMdyAorTGjpSFKIhTuVEMZmBVnPcSD0QU1hf65E9KV8y99SlbG1L7mf1
         WW2ZVG5oViK/xM3D5A5wau2J38ZBkHA1Zwx4Hfq82HBp5He8tW2knOQJaC5SjWz106QK
         1sZ4RifxkuBerWXyeYg4dop4JkMeeX2mdgFseR9tQQp/dtwHTHILo+OT4hJSrz7OOyqz
         2oDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927081; x=1798531881;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fQWRcqKRcy/5rJxGmfbJj2eeXGzD1DEca0D4AiW2KSM=;
        b=hLF1QrjeEjZ3M0NJpKXELXUKf70pB/yV+MK5IPLJbcNG041iwhnq+yMUMOi31d9Kd8
         Pem7vYEDU2IfnI4cIbldUUmkCmJXBGLH6FimVtivv18HRGwSsQmfHO2MRiz+t60uqtnJ
         O7gH5k135GJzRWMhjJ2VXuIH/A2uOUNyDCWPWJYZRzxbE3gzQCxvtL74aO4J/qpuUJmq
         HQXW5qDF5LI8QyAklnmQqgLpzA1TiLfcqG1jDHrbzsNFB+tsIG+W5v9hGQuqLDTg8UlU
         +SGaDaB9+/HTvUCupTx6xtYTNynsxYnpvg6VBty7Gw/wKnzvEJQh7rMWzAjtEXjEW0fM
         AibA==
X-Gm-Message-State: AB4q+uEogesU36BhXemoLDFn+0NTKVYF7FwBZkanYXt5zkB3OPoqv7qs
	hLfrRsNqBK84N7HntAfE1JXtuuUxvWzrm9rlqThxnwqTFQMS0Y5zbcPJnuMglKPBeuCsQefjK05
	BmaBsAFcF7GG0dgU21LxAFzNjZr6AphU=
X-Gm-Gg: AZFdTZcO1vJJ66+0Qm7s1wrSV+cFrzYy4zRGypLyCeHuTFeSL7Hhcq5R3OgW0tl+vPo
	oAxFzt16E6EGkUq6CrCMVHWLphzXBxo0FGl4t6o8H21CAiozWa8yZqQHCjDVYU3yzPxW9Zjpcbe
	SosAQGx7mbNq5MTiPYtHmI0ManQkRaMCTCwaPTb0daW+GbLCIBilWCtN+4NCYooC8yrKHysBRA/
	VHgognwMMP1wpNWPnRgu63o3caISFF+BtB8X04rmSbQmHqv0X0LEXBigu1hQdE1yL+fvN2nkNX4
	YsM2JCbAnE5GwIz61iVv0ue7rhJ5kcqsxvQhPYdy1HNvUQ/IVNiHweCyszPuncahJj2ZpN3cOrM
	qQBj0se/RrGNgiraN+nUCLGl/vbgyIsOD4sv772YwcZnfoigqh/uHEWdaNpVN2bwByUG/zegK/i
	kBbzVgaGRAGV9XgRDsSrn6RS3XWP6GwiYsic+k
X-Received: by 2002:a05:622a:1649:b0:560:29f8:d8aa with SMTP id
 d75a77b69052e-5608f3d439dmr22171261cf.7.1797927081123; Tue, 22 Dec 2026
 00:11:21 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221153550.50992-1-olivier.2.smet@gmail.com> <CAFr9PXkOpYNFOk9r88QNK4ZQcdTReBqgTDcFKy_erEmX5O1J=g@mail.gmail.com>
In-Reply-To: <CAFr9PXkOpYNFOk9r88QNK4ZQcdTReBqgTDcFKy_erEmX5O1J=g@mail.gmail.com>
From: Olivier De Smet <olivier.2.smet@gmail.com>
Date: Tue, 22 Dec 2026 09:11:09 +0100
X-Gm-Features: Aa3M54p6IqL8rLKb9jlAp-F7NcaVdhXi49o4iDoQUOzhS_zAGTUHpGCxF7SS8NA
Message-ID: <CADCc0NSo+tYiQ3mm_Ba1_uTsq9YWdPeDLDgrZ++=r1y8FyitqA@mail.gmail.com>
Subject: Re: [PATCH net] net: 7990: do not wake the TX queue while the ring is full
To: Daniel Palmer <daniel@0x0f.com>
Cc: netdev@vger.kernel.org, linux-m68k@lists.linux-m68k.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Daniel,

On Tue, 22 Dec 2026, Daniel Palmer <daniel@thingy.jp> wrote:
> I let claude test your patch on a real MVME147 for a few hours. It
> says the bug is real (it reproduced it) and that your patch works.

Great, thanks a lot for testing on real hardware. Could you reply to
the patch with your Tested-by, so the netdev maintainers see it?

For the record, in my emulator it shows up as soon as the CPU is
fast compared to the 10 Mbit/s wire: with a scp to the board plus
"top" in an ssh session, nothing in 15 minutes at 25 MHz, a NETDEV
WATCHDOG every ~5 s at 50 MHz and above, and none with the patch at
50 MHz, 200 MHz and in turbo mode.

> Doing that it found a second race and spat out a patch to fix it:
[...]

The analysis looks right to me: an interrupt between setting OWN and
incrementing tx_new makes lance_tx() walk an empty ring and clear
TINT, and with only two TX descriptors that frame's slot stays busy
until the next TX interrupt. Taking devlock before the hand-off closes
it, and dev_consume_skb_any() is fine with interrupts off.

Will you send it as a separate patch? I will run it in the emulator
on top of mine (same load, high CPU speed) and reply with a Tested-by.

Best regards,
Olivier

Le mar. 22 d=C3=A9c. 2026 =C3=A0 06:30, Daniel Palmer <daniel@0x0f.com> a =
=C3=A9crit :
>
> Hi Olivier,
>
> On Tue, 22 Dec 2026 at 00:39, Olivier De Smet <olivier.2.smet@gmail.com> =
wrote:
> > Not tested on real hardware.
>
> I let claude test your patch on a real MVME147 for a few hours. It
> says the bug is real (it reproduced it) and that your patch works.
> Doing that it found a second race and spat out a patch to fix it:
>
> <clanker>
> The second race: lance_start_xmit() sets OWN on the descriptor and
> only afterwards increments tx_new, with interrupts enabled in between.
> If an interrupt lands in that gap, lance_tx() sees an empty ring,
> retires nothing and clears TINT, and that frame's completion is lost.
> The fix is to
> take devlock before the hand-off instead of after it.
> </clanker>
>
> diff --git a/drivers/net/ethernet/amd/7990.c b/drivers/net/ethernet/amd/7=
990.c
> index dc709e4189d5..710989075bd5 100644
> --- a/drivers/net/ethernet/amd/7990.c
> +++ b/drivers/net/ethernet/amd/7990.c
> @@ -586,7 +586,11 @@ netdev_tx_t lance_start_xmit(struct sk_buff *skb,
> struct net_device *dev)
>                 memset((void *)&ib->tx_buf[entry][0], 0, ETH_ZLEN);
>         skb_copy_from_linear_data(skb, (void *)&ib->tx_buf[entry][0], skb=
len);
>
> -       /* Now, give the packet to the lance */
> +       /*
> +        * Give the packet to the lance and account for it in one go: an
> +        * interrupt in between would retire nothing and clear TINT.
> +        */
> +       spin_lock_irqsave(&lp->devlock, flags);
>         ib->btx_ring[entry].tmd1_bits =3D (LE_T1_POK|LE_T1_OWN);
>         lp->tx_new =3D (lp->tx_new + 1) & lp->tx_ring_mod_mask;
>
> @@ -595,7 +599,6 @@ netdev_tx_t lance_start_xmit(struct sk_buff *skb,
> struct net_device *dev)
>         WRITERDP(lp, LE_C0_INEA | LE_C0_TDMD);
>         dev_consume_skb_any(skb);
>
> -       spin_lock_irqsave(&lp->devlock, flags);
>         if (TX_BUFFS_AVAIL)
>                 netif_start_queue(dev);
>         else
>
>
> Cheers,
>
> Daniel
