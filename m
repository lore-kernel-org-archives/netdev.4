Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797601819;
	b=oXwe7kph74k53Xvi4e27tPznLa2zsoWiOHGE7zd8yIMqLt+XprJ8jX8fodx1p3fdcU40
	 1bAZvcIqCKcJWeLvsvR/e7nYMvAffOI+7tdCKWJAmvvQRXnBOORb5RQcubUbZ6QGzb1GS
	 GtQDn3cFSfzA7o1OLx51PS8UDX84FkceyHjbjPRjaBgIf+Cip5DgwE2OO1bzO3zNhxhkh
	 dzc5mnF/74bNhR/kltFecPFIt/xw/n1HF//tPuHmv6kZSwN3evVN13E4pxd/3SRotbFU3
	 Y83y5DQZvgTKgGyrv6NR1ALHgauqz+lOnAOKoiIk8dT5mWXoJvwXP3uOsZWvHlO1ssQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=miQSEoKhCKwZbsPhHwmbpRikrYz+9ozk+K/KLG3IAoU=;
	b=fsaR1dSN8rbA9Pf6KF3dCYd7OjH2G2cDX8Jin2uCN2Ap1OjAjooXTrRYNzW4CW/qvb4N
	 qJQ131Yeq15VUcgI3btbEXUu2NV/DzEg729f2KQ0G/4j0wCYSliymZfyl67nhsv462WUO
	 xjWp2jxdgGhgzRZayVxjxYrlmlEYuZQwutpSgvzmoibAxbLyaTZBQxDq+y5brFoQnf28E
	 7Mb9HZ1FdrNteE9U58epb3IS9/QIw3f9NxOBNfcbUkSaWhW2IJP9RP5kHKgWMtqpHc1Tr
	 wbvGKINU6wwPQZKlnlLezrM+fxDdTLkRh/E/RweXqrthM72oBZ+/pZl21gZFUMDavfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnbGYrjU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E54606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E54606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnbGYrjU
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94b098d8ce5so127922285a.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 05:50:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797601818; cv=none;
        d=google.com; s=arc-20260327;
        b=YF/P8yAz5DiL2mrQxDC3XNblyR2FiK483bQC2ksWR5/ypTook6wEMp2MJuLdXB8fYs
         oW5tnGgiCV8YqZ08Lw0GdoK6+NaoO0gU+KFdh1x+Btr8WaFYwTlZTlLS+K6OyXV5uw5F
         0mGaMe24Ko0wOkrI+bZIeIJmg+eyFok3B91Qt8LgZSPFW/keM9b7ZIA3jzaGWaRGXtbg
         14DMjAoBlpqj1rlei+EF+UDrAbW55blY+phjdWLMSyupP68XVMOFzwVIp2I6KgVRLmkK
         KaEscocjEr3zeaHY0yNjQyCSyRVE5RPNIKTh2EysM4g4zDdJd4FoG30S85+W7+y3kTxw
         mDyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=miQSEoKhCKwZbsPhHwmbpRikrYz+9ozk+K/KLG3IAoU=;
        fh=YEIubBEoxMjDbzwTtaQh/eKhKNleNFmH7jmS4agxpYw=;
        b=nX2jpd4436AXO+8liw1eny9HHXfPTIcnmbKYF8JhAPPSHDbjsD8BqVmEm/VC+tmHWv
         uzfBju7JNSwZhjAI2WQ4VYmlEwL9jnDF/K/Ls1kJ2Ohlia+nQuOLwDP7Kmjc1XQ/4epE
         EtaqV6vvb8f3JR6Q7GibvDIKD5iifJ4geqXWfAeMbFmT3ewIP/KwV3TnpW3egL9wjehI
         B7g19tppZOyKXH0zVP7mcg3ZiM5ypOCty2s17/iLsqi3VH4y6EKA0xUpjaENHNdZoaUS
         4JB8QJg5D9lb0QO7VS99eQPfKd6ZPkdrXKa54DBfSCYL+ndcOHtSEAIhfasScQ0co2A6
         CxJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601818; x=1798206618; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=miQSEoKhCKwZbsPhHwmbpRikrYz+9ozk+K/KLG3IAoU=;
        b=JnbGYrjUuocLTvExRRdJe8O0Pc8yn4nBFFgrMrknzaRh/ZzknOkTsvUVDXAhyDMBt4
         DNg5K4eVPgn5ENqPxBLcU/YwYtHIprRbV0ghrFOeX1wRnRl3SyO0zpE4CllekKmbDyQQ
         lNEBwoqM7zu2AkQBRBE8DCoZjfbpLlO76FejTkZHKBg3PUzpL7JoszcPwEt5YVA/+2EI
         4/ZcU3yPZAg+lj0jfB4FOAnJgUw3WGmr4Da0oCUDxswxvwF21VF8ysZjtytzCw3Inu+Z
         HGQ1GXpYAEBE5gOQfB1O+7Ce2/WuGBgdBqJPhTjWg9Jo8+0uK7I6FZVtzRAaUre4y/0d
         00Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601818; x=1798206618;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=miQSEoKhCKwZbsPhHwmbpRikrYz+9ozk+K/KLG3IAoU=;
        b=dDB7DyxImMq/pHkS49TAojKEBR/JI4+N9iNO0J0oPNv69FyUDfri+jKKkrynyHDJe+
         NkGXL6oXoJibUowLn+tcsAUBHKbBWHt+VbQji/TD29wF8xhjRrXCHzuiX8/LBc1j/lT7
         DjghxB7US4ZHmqMLs5qcuSkxIilmVsq41Jva7o6tcFTqNwUn//30Bhvr/PvdyHO/5wvr
         cHVR49NbhR6aHqbpR6tExuP4iHTAl9xCYnGPkKr76G2Ay1j5mytBrzjx2t0EdzFzJEhV
         9A5M3dlJOVAaQpurCkCw/O1N+1qmetPMDdy6ilxflTwhcpE4kY38lwPA0QJJQCU75KD2
         Jbcw==
X-Forwarded-Encrypted: i=1; AL+hErH0aR1radJ4KX1ilmpk9ssmbIB8OgajJniwGXXJyprTverLPv+jnYdQI2KiAtYyu1nZ0CRT8zQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8jGtJ66/7lqLl9/3KhlNVfrSdXat7+2iAaRi9oKaQrknlmhfq
	AizY/7Wv+JANipIP5kcuGjgB5l+dMHuoXClaj0e7A/rYlrXNYx31nTIAph2Bg3GU0xThhwWQAdJ
	IWu3jflmNzc59qZ/Zsir54MvnZ49MfCw=
X-Gm-Gg: AZFdTZecn3pJtqFi2VhUDTFoabg/v9B7s8kyMs7siOcPevTzuiBZaJcPu9O7BJ9VoN+
	sNz5jCb1hPbR96dyeyLRi7irS0d2sg7Pv5bvwK3wAh/DLiBMqmLylHG+4YT9GxKbqZBPhCGQTFk
	yuYurZzjRjeLp9PxlBADlZ1PVid7FaXGZZkKHj9b+u43I4/IHf4R30NW8bQyYU3TLOlDECESXi3
	RH1fm6/IsU+q2uKdv5PS0OTLlySacH6kJpK2Z+oxHh3s6b80Nv0RylVRW7Bu61W5U1QsBnerbI/
	hwQy1vpAl+S5WiS/A1+gY8uN3ourzWoHZ89R+J5lqzfaZzov7iGFZ91/6+iWmD3TeJdcToriOhc
	BPIRlvLq7ydG8+0gJ0+JAQt6y/tMqXmG5tSzCi1L84XlIQMlA23nL2EnogZUVZ4t7P5+UCSau0+
	u9NLM4CwJXRC3xS9q8zSC4uGrg3nn8aigIwUP7RrcEFcWYcXS9PjNc+BpXiSDz38CJ5Yq8KFb+K
	/k=
X-Received: by 2002:a05:620a:4397:b0:94a:c232:5bf3 with SMTP id
 af79cd13be357-94f11efd34bmr933846885a.48.1797601817709; Fri, 18 Dec 2026
 05:50:17 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206174843.34371-1-tomasz.figa@gmail.com> <179683144895.3148.8337214551887910303@kernel.org>
 <CA+Ln22GxG6gxNxsegcyLwFXXFyzWTaJFqoVDcmnPvuKB3h+JDw@mail.gmail.com>
 <da3b02cc-ef08-4c7e-a4e6-75bbf002a8b0@redhat.com> <CA+Ln22ExRobLnTF9o+WySWzwUwfWmSTPSP+umDYPw=mmVvdwzg@mail.gmail.com>
 <f5e474bc-e0c9-433e-b19a-9a61e97ce924@redhat.com>
In-Reply-To: <f5e474bc-e0c9-433e-b19a-9a61e97ce924@redhat.com>
From: Tomasz Figa <tomasz.figa@gmail.com>
Date: Fri, 18 Dec 2026 22:50:02 +0900
X-Gm-Features: Aa3M54r_gf0JpHyKvUetTvOXf9ODp867jR9i2maSx2iA5uKhdqRCy51fYy7Qurw
Message-ID: <CA+Ln22FVkAnbTVTTxLOAY+DXNc6TqbftRR5FdMzpmum2E7cMtA@mail.gmail.com>
Subject: Re: [PATCH] net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
To: Paolo Abeni <pabeni@redhat.com>
Cc: ansuelsmth@gmail.com, netdev-bot+sashiko@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, andrew@lunn.ch, 
	olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=E5=B9=B412=E6=9C=8815=E6=97=A5(=E7=81=AB) 16:26 Paolo Abeni <pabeni@re=
dhat.com>:
>
> On 12/14/26 17:42, Tomasz Figa wrote:
> > 2026=E5=B9=B412=E6=9C=8814=E6=97=A5(=E6=9C=88) 21:04 Paolo Abeni <paben=
i@redhat.com>:
> >> On 12/13/26 07:15, Tomasz Figa wrote:
> >>> 2026=E5=B9=B412=E6=9C=8810=E6=97=A5(=E6=9C=A8) 0:50 <netdev-bot+sashi=
ko@kernel.org>:
> >>>>
> >>>> Thank you for your contribution! Sashiko AI review found 2 potential
> >>>> issue(s) to consider.
> >>>>
> >>>> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
> >>>>
> >>>> If you believe none of the issues are legitimate, please reply to ea=
ch
> >>>> issue of Medium severity or higher and explain why the AI is wrong.
> >>>> If any of them are legitimate and you plan to respin, please let pat=
chwork
> >>>> know by including "pw-bot: cr" as a separate line at the end of your=
 reply
> >>>> (one such reply per series is enough).
> >>>>
> >>>> - [Medium] The new macro BIT(2 + (_i) * 2) has no port range limit.
> >>>> - [Low] The patch fixes a long-standing, user-visible bug, but the c=
ommit
> >>>>     message has no Fixes: tag and no stable Cc.
> >>>>
> >>>> --
> >>>>
> >>>> net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
> >>>>
> >>>> This patch turns QCA8K_REG_EEE_CTRL_LPI_EN() from a bit index into a
> >>>> BIT() mask, because qca8k_set_mac_eee() uses the result directly as =
a
> >>>> mask. It also moves the fixed offset of 2 out of the argument expres=
sion
> >>>> to address a checkpatch warning.
> >>>>
> >>>>> diff --git a/drivers/net/dsa/qca/qca8k.h b/drivers/net/dsa/qca/qca8=
k.h
> >>>>> index 9563388930325..c33871f63cb28 100644
> >>>>> --- a/drivers/net/dsa/qca/qca8k.h
> >>>>> +++ b/drivers/net/dsa/qca/qca8k.h
> >>>>> @@ -174,7 +174,7 @@
> >>>>>
> >>>>>    /* EEE control registers */
> >>>>>    #define QCA8K_REG_EEE_CTRL                           0x100
> >>>>> -#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)                       ((_i =
+ 1) * 2)
> >>>>> +#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)                       BIT(2=
 + (_i) * 2)
> >>>>
> >>>> [Severity: Low]
> >>>> Should this patch have a Fixes: tag and go to net?
> >>>>
> >>>> The old definition has not changed since the driver was first added:
> >>>>
> >>>> Fixes: 6b93fb46480a ("net-next: dsa: add new driver for qca8xxx fami=
ly")
> >>>>
> >>>> qca8k_set_mac_eee() uses the macro value directly as a mask:
> >>>>
> >>>>           u32 lpi_en =3D QCA8K_REG_EEE_CTRL_LPI_EN(port);
> >>>>           ...
> >>>>           if (eee->eee_enabled)
> >>>>                   reg |=3D lpi_en;
> >>>>           else
> >>>>                   reg &=3D ~lpi_en;
> >>>>
> >>>> With the old macro, port 1 gives 0x4, port 2 gives 0x6, and so on. N=
one
> >>>> of these masks reach the per-port bits BIT(4)..BIT(12). So ethtool
> >>>> --set-eee has never set the real per-port LPI bits on any kernel tha=
t has
> >>>> this driver.
> >>>>
> >>>> Without a Fixes: tag, stable trees may not pick up the fix.
> >>>
> >>> Fair enough, happy to resend with a Fixes: tag if needed.
> >>
> >> Since this was broken from day-1, the patch basically enables a featur=
e and
> >> is IMHO net-next material. Tag not needed.
> >
> > That works for me too.
> >
> >>
> >>>>
> >>>> [Severity: Medium]
> >>>> What happens with this macro for port 0 and port 6?
> >>>>
> >>>> The macro has no range limit. Port 0 maps to BIT(2) of QCA8K_REG_EEE=
_CTRL
> >>>> and port 6 maps to BIT(14). Ports 0 and 6 are MAC-only CPU/SerDes po=
rts
> >>>> with no internal PHY.
> >>>>
> >>>> The vendor layout appears to define per-PHY-port LPI bits only for p=
orts
> >>>> 1-5 (bits 4, 6, 8, 10 and 12). Nothing in the tree documents BIT(2) =
or
> >>>> BIT(14) as LPI enables.
> >>>>
> >>>> These ports can reach this path. qca8k_switch_ops sets:
> >>>>
> >>>>           .support_eee            =3D dsa_supports_eee,
> >>>>           .set_mac_eee            =3D qca8k_set_mac_eee,
> >>>>
> >>>> dsa_supports_eee() returns true for every port. qca8k_phylink_mac_op=
s
> >>>> does not implement mac_enable_tx_lpi, so the only thing
> >>>> dsa_user_set_eee() checks before calling set_mac_eee is whether the =
port
> >>>> has a phydev:
> >>>>
> >>>> net/dsa/user.c:dsa_user_set_eee() {
> >>>>           ...
> >>>>           if (!phylink_mac_implements_lpi(ds->phylink_mac_ops)) {
> >>>>                   /* Port's PHY and MAC both need to be EEE capable =
*/
> >>>>                   if (!dev->phydev)
> >>>>                           return -ENODEV;
> >>>>                   ...
> >>>>                   ret =3D ds->ops->set_mac_eee(ds, dp->index, e);
> >>>>           ...
> >>>> }
> >>>>
> >>>> Take a user port on port 6 (or port 0) that has an external SGMII/RG=
MII
> >>>
> >>> Given that those are CPU ports, is that even possible?
> >>>
> >>> In any case, I think that should be a separate patch adding a bound
> >>> check to qca8k_set_mac_eee(), if really necessary.
> >> I agree that should be a separate patch.
> >
> > If I'm reading the code correctly, port 0 is always a CPU port, but
> > port 6 could indeed be paired with an external PHY. Do you want me to
> > send a follow-up patch to address that? I wouldn't be able to test it
> > because both are CPU ports on my device.
> >
> > Given that the QCA8K_REG_EEE_CTRL register seems to actually configure
> > the internal PHY behavior, I suppose the right implementation would be
> > to:
> >   - implement .support_eee() to return dsa_port_is_user()
> >   - change .set_mac_eee() to bail out without an error for ports 0 and =
>=3D 6.
> >
> > Although it would be good if someone more familiar with this switch
> > than I could comment.
> Christian, WDYT?

It looks like Christian replied just a moment before your ping. Let me
quote the reply for your convenience:

2026=E5=B9=B412=E6=9C=8815=E6=97=A5(=E7=81=AB) 3:24 Christian Marangi (Ansu=
el) <ansuelsmth@gmail.com>:
> It's more of a testing thing... The thing is described as supported on 83=
37
> documentation but I have never seen any device doing that.
>
> On my ipq806x devices, port6 was always a CPU port. On ipq40xx it's
> absent and on ipq807x and new it seems used back as CPU port.
>
> I'm not even sure the port gets correctly configured as PHY mode

So it looks like maybe it's not worth bothering and we can defer this
until someone actually needs to use port 6 with a PHY?

Best,
Tomasz
