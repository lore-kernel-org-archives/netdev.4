Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122299;
	b=OPKzG3L/emHAQivGTUAwSi0CYJ5OzYQmv3J5jk9r4L9kbiat6McDB7RR6TmX+wJiWFU8
	 ebRpNUEysxUVRuLHQEV4wchfQMcg/0Z6Iu14kSrFh4a9ShHYfC7eVynencVc2X36cgkG/
	 ZN66PRkYXja0VPzVYBA0qUolf/mTCemYBOBOexWjwz846SdIiZh87FO7IHKTM8GFCaIG6
	 x4GBm8oXUrt9F5slmtL70SjPAE6wxVr6HBjKenUj+u5BGJGjdvbxEAmPRvBs7JNI36IpU
	 WQlTKM5TgJ5zvOiz1Q3JUA8RsvJ/etbU7Iau5S5ZwEnOFPDaKNpddnhxwsRzdd3f36A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=phwUG6jbfU8btKDX8U3dFZDhHbLs5u85ijRbNYVP1KI=;
	b=qEDWaOKfAQO7Q0+b9cKr/rutiCEOkhWGqJ00dMWE/vv+/qRYdT8IiFU6fIcEMEQFh7l3
	 mhTE4bIbmxSEN3iKxJl+xttrLGJK4jc0T8BEJb6qLuivLU4XB847BCOmjxfLOv1ZbSeZT
	 dNIRugq+mCIg3qSsqnSPYr4TPTha/sYw6Baf4bKvt94ZoRhQXQheWmQN7MlWtnCuu4PHe
	 im1hx95DHKaWJS/Xv9O5rtGfMaanEfJCpxDMOCzS9NYs+rjqY0FK+MhGB64YROQq23brB
	 TWX2c6NxqeJA9jzkH3crLeFy/s2w0ncb1gvYdClVlA91mhcxbrhN8KZmar8IHmWiirg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRz2aYLH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548A0606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 10:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 548A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRz2aYLH
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso89665875e9.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 02:51:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122298; cv=none;
        d=google.com; s=arc-20260327;
        b=bx3vXOMmwnY7NIkQZ55XA1qQV3FEc0pB2fYX5pi9B5VyQTuL4yWho2mim5PxDZPIZa
         rV+M/HGRj4lUGRE0iumw+QBAXRNw+9IB37yb8b5y8TFK2ACo2ADp15/FqyrvnEhW+brq
         NPNgNILnlS2ewAmzQmHkg+IkNcED5rbF6lM3k9WsJ9XRaRLeBODo/MWc07wgGwy6Lors
         PxjP5fdxwMYyYX9FDZyZD8G1kFrDallTt9/sfeyreCibPcuCPKWcPKHJtAVmolqEXnfn
         xhJRzkqJFFcsWsEksb0NtvWxCYbaqs2EnHU4b5Nyd/5UnVO8pSnaZF5U45DS9+4n2XVf
         EwSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=phwUG6jbfU8btKDX8U3dFZDhHbLs5u85ijRbNYVP1KI=;
        fh=Qej2lXt7dap52AtajG+Ps/aYxJOxwjNVLDgwscNX3Q0=;
        b=ZFFlXKIwEB+PWzL+r2pnY4spay4lNxB1ZiiuB14GEjQbzr7J3iRSKtAc/X0zCFrFfm
         gmirfn4T6TfXcta2d+HM1cCIC0/yzXaDQ02XRriWfEhFrVlZ8s7+6gGlKcnP8cERKXh/
         Y2pO0p/3dn5FAo5i5Gl8GHMBGjFRH1b/r0rtHVXG6Wjc1BcZYlbBX/hSjziLp83pcxri
         z6upkruFRNHmZVGamn6JQo1Mpw0Xs8fPQ97uiCd9HPtYy+W3EDIshE2pBy4tzqng/UE2
         JBrNTULd7k/fL/bgNuG05t5eNfDvQdqVGxk7wkACRwba+FdxWcMVxgcDVRN3YGiGZ4Gl
         TWNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122298; x=1796727098; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=phwUG6jbfU8btKDX8U3dFZDhHbLs5u85ijRbNYVP1KI=;
        b=kRz2aYLHDDLFjbCNm8l8q0xyxGP5BwVBkSYZLss3WdPtqjg4RxkQnUpJ8nO3l0ePaX
         D9pqu/pYxZiW/dhXDzBl3fsLW7zOvEP8tFbALFlv71QcdyfoF5x4hwdaJyhc1BRQ00Sz
         X/nIjyJ0lEWhkcQaVNP+RSwZWXRc2jNixOM5ajvV9gIEbLClla3vq6O5Sd4zvaqqvBil
         3uxZ5PffIO60YDfWdwQpt0BVpRQrjUlzs1BZF/r4HB4/QTkuQvqSyI5QzpgQ5kcK2ryS
         h33Q5qovxrl6vh8hPLcFaFsgtkh3hvE9fQmAnRck8UIKJz9c9zT7G2gTHdNo4k2c2B65
         MJtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122298; x=1796727098;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=phwUG6jbfU8btKDX8U3dFZDhHbLs5u85ijRbNYVP1KI=;
        b=N8fziPSy/vHXFc4Fn9VKrwEQSk3Mp8PTdo4uJ/A42p5MXEuc6r67j0hvHf66KVJCSn
         ZsvLE8qWAEeKuX8nXml8ooKw954mkPpz6lt46af9nrxq7EFfxjhJLCFUctkxfBrCS5L7
         qE7dIDEbuevUW0gxHbL7fkgLgvYg17SWeCJqrz1kCNPF5ZPXiqgrjOLCLnUQMmYpOjsU
         5cbaTSrb2xaMPyzzmZhYfOzqgTKwAdtXPzAGIhSdLDn0oh9B+nCavCoKb8GoLyEtFoRX
         xXa2OkBU1MFK0VOQmuRNRJDz0/jMht5cm6n1HpzzHbCnnueUhdAA0HqvVn3EiEeFDy+g
         48bQ==
X-Forwarded-Encrypted: i=1; AL+hErEXOlPJbJUv83uTW5Upv9+snIAD5IZbvxe5NJCN3gSkCp0DlJXA6mAc92YcTC/I4V4yIm6/Co4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oCzXitzyboeL8YY3R80P/NujLofNRk/1ypk9pf9hYLmrY3da4
	6rxPBTESTdbK1j1OroA4mQ625CzGeKkAHrWfyfbYHxjnOkucc6x7ozFDXk7xLZ3uA1yBZUA4o9g
	dJZxh20vkC8enq+3N6hhMO8WZU3saLDY=
X-Gm-Gg: AZFdTZen29Bm+z/I3B4SqytGoWOgeB1cBMyRWBLkP4l7R9I4ed4WN5TvOTCoZw7JkN9
	VTuxQh6SG366dub5SG7pLp3vSxYl6Ww4S3a4vlgXpUNDnzOi+rhHUNHe7GMIaJnpW2p69KrPgDm
	f1D26KEaXsWhftitssMgpp1U8OTtaRCcHsIOqvLeuhioEjZTsIKc+3pcnPZZcoQQTISIa6l3B6l
	oRLT9P4fQTR0D63v91N5k8Bnd2irqIhdUaJ155OGyt3/RxjG3nwgMc34AwiY/Nyl0dbOzxlWR/S
	Az7vQH3XV5pPsIlyg+RPnZYza72iac2P1EbiQn5PAMy5aFlvH1jcKle7Vo2Bxo9xlQ9a9cPn1Qj
	4JQHqwOG0MG74GqXRCgKkO+qpG60ezPMSwYROE8w4EMTurXouyuVqHnkEeR+2rZsz/8QM/412Xs
	DyLK1PBXvtcSNazZ/jr/uN5JAcIHyr9vtodGK3eFHRUVdnulPowSUtdJZ/SQ==
X-Received: by 2002:a05:600c:a0d:b0:4a1:825a:56fd with SMTP id
 5b1f17b1804b1-4bb88826c1fmr705988325e9.32.1796122297460; Tue, 01 Dec 2026
 02:51:37 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120002549.1908299-24-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <179548719178.3135.16247387052615724547@kernel.org>
In-Reply-To: <179548719178.3135.16247387052615724547@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 1 Dec 2026 10:51:11 +0000
X-Gm-Features: Aa3M54p53TBHJt4EAs5YtzP36VcapI7y9HRcV4LbKAM2iAOyLwnraIptFapqcCM
Message-ID: <CA+V-a8ut1yFxtX+r7Kd8oLTt+GYZqUwogi2rr9=xAtybsSSd+g@mail.gmail.com>
Subject: Re: [PATCH net-next v5 23/24] net: dsa: rzn1-a5psw: Add support for
 RZ/T2H Ethernet switch
To: netdev-bot+sashiko@kernel.org
Cc: clement.leger@linux.dev, andrew@lunn.ch, olteanv@gmail.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	hkallweit1@gmail.com, linux@armlinux.org.uk, horms@kernel.org, 
	p.zabel@pengutronix.de, geert+renesas@glider.be, magnus.damm@gmail.com, 
	f.fainelli@gmail.com, ralph.siemsen@linaro.org, 
	linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, prabhakar.csengg+renesas@gmail.com, 
	biju.das.jz@bp.renesas.com, fabrizio.castro.jz@renesas.com, 
	prabhakar.mahadev-lad.rj@bp.renesas.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 2:26=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The commit message for "net: dsa: rzn1-a5psw: Add support for
>   RZ/T2H Ethernet switch" does not match what the patch does.
>
> --
>
> net: dsa: rzn1-a5psw: Add support for RZ/T2H Ethernet switch
>
> This commit adds OF match data for the RZ/T2H ETHSW, which uses the A5PSW
> IP but has a different port count, tagging protocol, pattern matcher
> offsets, VLAN_RES layout and lookup table size. It also adds the
> renesas,r9a09g077-ethsw compatible, which RZ/N2H uses as a fallback.
>
> > Configure the driver for the RZ/T2H variant with:
> > - 4 ports (3 external and 1 management), with the management port
> >   at port 3.
> > - DSA_TAG_PROTO_RZT2H_ETHSW tagging protocol.
> > - A fixed management port frame length of 0x3fff.
> > - Pattern matcher register offsets of 0x3f00 and 0x3f40.
> > - VLAN_RES fields using VLANID[15:4] and PORTMASK[3:0].
> > - 4096 lookup table entries.
> > - The odd MDIO clock divider formula.
>
> [Severity: Low]
> Is this list still accurate after the v4->v5 change to rzt2h_of_data?
>
> The last bullet mentions an MDIO clock divider formula. However,
> rzt2h_of_data has no MDIO setting, and struct a5psw_of_data has no member
> for one. a5psw_mdio_config() uses the same formula on every SoC:
>
> drivers/net/dsa/rzn1_a5psw.c:a5psw_mdio_config() {
>     ...
>         div =3D DIV_ROUND_UP(DIV_ROUND_UP(rate, mdio_freq) - 1, 2);
>     ...
> }
>
> That formula came from the earlier commit in this series, "net: dsa:
> rzn1-a5psw: Fix MDIO clock divider calculation". Its message says the
> formula is the same on RZ/N1, RZ/T2H and RZ/N2H.
>
> The list also leaves out a setting the patch does add:
>
>         .keep_mac_tx_enabled =3D true,
>
> For the new compatible, this skips CMD_CFG.SW_RESET during setup, keeps
> TX_ENA set, and gates user-port TX through PORT_ENA.
>
> Could the MDIO bullet be dropped and a bullet for keep_mac_tx_enabled be
> added?
>
Agreed, I will update the commit message in the next version.

Cheers,
Prabhakar
