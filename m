Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797453253;
	b=099/XasLG0g89CnWpM+MW1UzRA9JHia8Ysq++Kxm9xrwXFnd1vSQIrcQYoTP0KzQWFOb
	 rzGU02kcHAVJYr1Hn89p7wFDLGYiPfmbqQfqogSv+u+/PGoiZxLlcdQAeigxiy2b+XBCM
	 JcDz0CUODgzRML+xpjQRDZODr58eiou4OT+AYzxfqnbgtnoNeri3SxBh4qfpLelrAwByI
	 IMGa9iqsRhBJwbkRK9pCQkmEGrKG/9sZFDzqIQPdRNNXAdC5xD6KF35v8aGb+0BX2IiSQ
	 TBtGh9iz0/JAZGRdVXvM6LdGD4XMtgyNwTsA+zWBg+q2ztJ6pDkYM2j6Orm+9L4Ge/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=u5D+AE0sKFtEAL2bCc2L+K1ALHulipvLAjFsXLROXW0=;
	b=N0VhWzAFPGZNV54d70hlPOj8KS467fWrwRBVM4M3y10gvHzux4eFWIjOgZ7Hrzu8/JTL
	 YF1a3lsna3OLykX83ooxqm7RN72+p5efUPhwFLZxisQgirKHbe3tealj3rtUHxlJdOUti
	 qNEeZagPiKD/cMe9mEpMYHD6436sI6DrOBZD57gDXYhnEvXzACXw2CVLUYgOBSBv0M35m
	 mM+W/ngKS15ABGyfV3BGHKWJ72JpsUflmdnvX/8PLZ3iFrcJ8a5rtY3iBQ9L6yd4JsLBC
	 TXMvLrPfJ9hufwmyiaaFZUEt0eINPZ4AvYy4hSW53wGIYstlwwnlw5f5Hsd1VJAWBrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fv0BpMyL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F248606A696
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F248606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fv0BpMyL
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f01b0434c0so907838e0c.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:34:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797453252; cv=none;
        d=google.com; s=arc-20260327;
        b=XoNAt+gZDIQkaEj0JfMXGzWPyMQWiAA3Ua8VrV+xsNfP/o/PjuhvcnYp/O1WA1wTTa
         I8vKvaIQs3y9GVmEfM+WEyBLvehf0aR1kE55zd7atTawOhHj4ivPYBbY5/5gtU89Ovu3
         vcJIp1jww6Ri/0g4xQxK6q1id7lANXV+4OEz7NBFOS53n2bQtH8Q4HH7cqcQYfKsMbfH
         8hZS149Gj3/uYRlKLFXTmTtnRD7q0ADbwyfjBhqszYEgPmpbW2UMTtaPRTkp5uUXvCia
         zLqFRxq89bZUXKBvIJ1589Z0m+0vgQU0Wk97rPzXgEy7Mh8ddgjZzzvinsB6Qz+uTA6L
         aC4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u5D+AE0sKFtEAL2bCc2L+K1ALHulipvLAjFsXLROXW0=;
        fh=yJCOEZDs5qnyui8e28NVyaeGt7uqJngr2pXHg9jwXa0=;
        b=JQ61CYRGY18hOYE5bGNhEFVcVsHfvBPugaW4Vukc/2F4GvDBH3QIofvclHt/Eiz+kj
         BdEXPxP+9aYEPJKINTANwQg3TmxOzFXHY6z/eqRaLBBWFEqXLGPqNN9CuCRJhWGkOdbv
         yOQzYjhS8IXNgLnMH4ydd6XuRjRNrScufuMqnooNars5o++8pm72JyICdOWkGIyS2Pub
         oyQgz7U1pY6QPcy4rkfDVbHnLzlJz/BRxl3cxvhH20pjMMgQO4Au7f5Iu3yNzCwom/KO
         Dk/ntYJowpT3qpyRXPPUtN/WGsEkrQSEpC5JL06sM8EcRZg6MH6r5s+hXjPqHjd9ZcPF
         VH4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453252; x=1798058052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u5D+AE0sKFtEAL2bCc2L+K1ALHulipvLAjFsXLROXW0=;
        b=Fv0BpMyLVkAH4i5KufzHEseqVzCDRj04hbHfknytfx6ACReBDuf/9Z7fIJddpbYapm
         CJLw4bJ6lTG9pUs8jGLNyMPjdzknk+7rPoDe62o4SlJNzC9raIJ7OkqT00jV2RXeGPw/
         J9H73lZw6NmFP28jgegtRj6NGBhTKHJbc6Rtxijh8Yh7q/G3dyT1a8B0lpiDpNeKbCs2
         hZ2Mr6GEJOsYlsG13sfNuFRuKYMj2YMdKMDk8lIMXLXnZoas726pUAOWo/qXRMGJt9yH
         7XBmxXpt4dIYcPT20QiFrJ2CXFjz/zx5jUO2h+ByEehnG6tBPoIjG4Aa1KR8TuwI0zkc
         1lgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453252; x=1798058052;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u5D+AE0sKFtEAL2bCc2L+K1ALHulipvLAjFsXLROXW0=;
        b=M+/cZoHZ8Xa9EDE2UAQ5gIsgUtaKRIkmi2d0x46RK9b5SvrJseQZc0wQ03CdrscpLa
         /ev8F2dbt6a8UTrTorLfZ5ktpGQl6pRhlTTNm520MiydkVNzefEqZtsPwT/mDyN0yAhn
         FWWpUNopYF+sszGSe07aaPE/buhHf/nCx8cPy6JnprEIH5GFc/mlnV1UTLwCWK0KGPeE
         XlCnsf09i4JYmDoQ9E34kxyS3uV7BQC6YDs/yZQMyB+UVH3N1Jbaw3QvnEt1Brrrkp2U
         lcVDN9dx36z57NcAxsoKj0wUzyILOKcHUDAZ0H7c+GK80CIoCHmnCHAmxedOFJHKy8XM
         AFrg==
X-Gm-Message-State: AB4q+uHBiHQNvJamACo7lfm6WVvVitjPwbB+SzfR1cYiMdzcNNrFCCoL
	niG92wYpUD/bhDI3mb/K883btpP+yHhDrlgiEII2vSawCvKR8zxFbLbJX8QNxGWfg4Segaxbd/f
	wrs6hNCHoAcvaKdmL4Iw1SupucrxQtKw=
X-Gm-Gg: AZFdTZdTH9P4WjgAlogqCMSxhkeQfNdl1hwuzLZOO4FtWpDGOZ8RSZHvhinPs+EIKMd
	eQgg9Sf+EN+HMu4AgdfemxPYBo64nzhzyXmbBVt0PCwgNjfchfdVRDAOPCJakgRT5/onBACgA99
	5K7D9CqXQXSL+8026cFFjJOq1dRRn2/9GD/4GBc86cfJITmM9Akgih3N3gviVuyHibY6ODVvPsu
	AYBvrrcaYnKbPU6i0knx4NdK3nTqo0YY95wXqLMBPz8yIIDigDb0UbTgSeCUr5m1J5zS65KZ+J7
	90MjvXacLhJHsZNu7fB031Fp4xiL4iDsX/0l+IYnIVc9es/FmR0NKNCWUBj7sCAVdRLJZFVuNn9
	pZCuonoRjhof2PtrdM0TH0G215htzfzvbltQIi80688LRsCGXChnWH/POHqdekg/QNC6armRexB
	PbQns6SzUwmMZr+Qsnd+OOs6wRQr7KRBjIhA3k7F3d5KveAX7lGy/xvP87G1XCxXjeOz/O79wm+
	280OCbmZkFywlO1JmD8Ml+NCGNmivB4Ph4GV5V+cu+B2l3v6wN4TA==
X-Received: by 2002:ac5:c859:0:b0:5f0:3bad:1a10 with SMTP id
 71dfb90a1353d-5f1ab6c5c58mr1914313e0c.18.1797453252072; Wed, 16 Dec 2026
 12:34:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-sun8i-rxall-v1-v6-5-784f50f01fcb@gmail.com> <179744872639.3136.10728633375371763433@kernel.org>
In-Reply-To: <179744872639.3136.10728633375371763433@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 13:34:00 -0700
X-Gm-Features: Aa3M54qIxP8GxolXaHONhbVrBbXf9sSUR8uVI1JCBKobqinR6u_ZhpqpaG3htA0
Message-ID: <CADvTj4qYkvtrj+T7YE_hN3NqFjvtM7f7zbZ_=kpe_vdcGyNL_A@mail.gmail.com>
Subject: Re: [PATCH net-next v6 5/7] net: stmmac: dwmac-sun8i: serialize
 receive control updates
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
	clabbe.montjoie@gmail.com, willemb@google.com, nbb@tipi-net.de, 
	boon.leong.ong@intel.com, kuba@kernel.org, cfsworks@gmail.com, 
	o.rempel@pengutronix.de, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:18=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch fixes the XDP-vs-phylink read-modify-write race only
>   for sun8i's EMAC_RX_CTL0.
>
> --
>
> net: stmmac: dwmac-sun8i: serialize receive control updates
>
> This commit puts the per-MAC spinlock around the EMAC_RX_CTL0/EMAC_TX_CTL=
0
> read-modify-write sequences in sun8i_dwmac_set_mac() and
> sun8i_dwmac_flow_ctrl(). Without the lock, an XDP attach or detach during
> link-up can undo the negotiated RX pause setting. The commit also renames
> irq_ctrl_lock to reg_lock and updates all users.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net=
/ethernet/stmicro/stmmac/common.h
> > index add63eea97fa2..3ccd84fad2f98 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> > @@ -655,10 +655,8 @@ struct mac_device_info {
> >       bool additional_32_addr;
> >       bool additional_64_addr;
> >
> > -     /* This spinlock protects read-modify-write of the interrupt
> > -      * mask/enable registers.
> > -      */
> > -     spinlock_t irq_ctrl_lock;
> > +     /* Serializes updates to shared MAC control registers. */
> > +     spinlock_t reg_lock;
> >  };
>
> [Severity: Medium]
> The commit message blames the generic XDP path ("The XDP path stops and
> restarts the MAC without stopping phylink"). The Fixes: tag points at the
> generic XDP commit ac746c8520d9. Is the same race still open on the
> non-sun8i cores?
>
> stmmac_xdp_set_prog() calls stmmac_xdp_release() and stmmac_xdp_open()
> under RTNL. Both toggle the MAC through stmmac_mac_set() while phylink
> keeps running.
>
> The phylink resolve worker does not take RTNL, so stmmac_mac_link_up() ca=
n
> run at the same time. It does an unlocked read-modify-write of
> MAC_CTRL_REG:
>
> drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_mac_link_up() {
>     ...
>         old_ctrl =3D readl(priv->ioaddr + MAC_CTRL_REG);
>         ctrl =3D old_ctrl & ~priv->hw->link.speed_mask;
>     ...
>         if (ctrl !=3D old_ctrl)
>                 writel(ctrl, priv->ioaddr + MAC_CTRL_REG);
>     ...
> }
>
> The generic set_mac callbacks change the same register without reg_lock:
>
> drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c:stmmac_set_mac() {
>     ...
>         old_val =3D readl(ioaddr + MAC_CTRL_REG);
>         value =3D old_val;
>     ...
>         if (value !=3D old_val)
>                 writel(value, ioaddr + MAC_CTRL_REG);
> }
>
> stmmac_dwmac4_set_mac() does the same on GMAC_CONFIG, and
> dwxgmac2_set_mac() does it on XGMAC_TX_CONFIG. Both registers are at
> offset 0x0, the register stmmac_mac_link_up() treats as MAC_CTRL_REG.
>
> Consider this sequence:
>
> stmmac_xdp_open()->stmmac_mac_set(true)
>     reads MAC_CTRL_REG (old speed, RE/TE clear)
>
> stmmac_mac_link_up()
>     writes the new speed/duplex to MAC_CTRL_REG
>
> stmmac_xdp_open()->stmmac_mac_set(true)
>     writes back the old speed with RE/TE set
>
> stmmac_mac_link_up()->stmmac_mac_set(true)
>     sees RE/TE already set, value =3D=3D old_val, writes nothing
>
> Couldn't this leave dwmac100, dwmac1000, dwmac4/5 or xgmac running at a
> stale speed/duplex while phylink reports the negotiated mode? That would
> last until the next link change.

Yes, this looks like a separate pre-existing race on those MACs.

On sun8i the speed and duplex settings are in EMAC_BASIC_CTL0, while
the transmitter and receiver enable bits are in EMAC_TX_CTL0 and
EMAC_RX_CTL0 respectively.

The race being fixed here is specific to the RX pause setting sharing
EMAC_RX_CTL0 with the receiver enable bit. The generic XDP commit is
referenced in the Fixes: tag because it introduced the concurrent MAC
updates without stopping phylink.

> The RX pause symptom does look sun8i-specific, because the generic
> flow_ctrl callbacks write separate flow control registers. The speed/dupl=
ex
> form of the same race still seems reachable, though.
>
> The new comment says reg_lock "Serializes updates to shared MAC control
> registers". However, MAC_CTRL_REG is still updated without it. Would it
> make sense to do one of these?
>
> - Narrow the comment and the commit message to the sun8i registers.

I think narrowing the comment makes sense. The commit message already
describes the RX_CTL0 race specifically.

> - Also serialize the generic set_mac callbacks and the MAC_CTRL_REG updat=
e
>   in stmmac_mac_link_up(). fix_mac_speed() may sleep, so this would need
>   to re-read the register under the lock right before the write.

I think the generic speed/duplex race should be addressed in a
separate fix, as it affects different MAC implementations and requires
additional changes to the generic link-up path.

>
> - Stop the XDP path from toggling the MAC behind phylink's back.
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb%40gmail.com
