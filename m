Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841443;
	b=YOWHZrEAfdx9V9anKU/Z+yi7POtAT1iEkfGlN259B0Vlc2/MZLC4niYafnrF57sIMOp0
	 k5qHgbi9qI+apVUUCcDOg6ioJnSNqTMqvntKkqbvoDw3s3G9mUVYwqVTCjmLwSHd11Ybz
	 CNVQUNNDhR9CSrKvmJMlAxm3DNzEq1U89BeKBomeICFykb7FKi9jeyYov7B9ag8w+wDii
	 Sx83sE92Gp2icVnnVmrvH76v9AVjTU5ERipdf1rsiXcRLjExnymNJyLq+XMLka3d1I9Ed
	 MdDyJTJ+1e2lzPwT3HiciT6V5HgTDIwoACiqoyOI0zzHiGseQGp7mRp97uNgIXUsAAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=5viIG1mTTtpyqnIgP4F+5XrXa/2sQ8y1bse8CGhcRto=;
	b=jOPKaPUQHtVm0MSHZA65itAa4dHoDtXkidiIOpNyTtqLvQMGZtKpoylcJtUIC8GpaiBG
	 xILCk0bvbSqvP3Muk4G0a4pxZ8Ax+CmBPRkiSzFyuj3Oyur3nbMQpx0WpOaObA4Xa3riY
	 wUCFyF/pdr0pFjwfV9tbEMdjtLej5mcqaJbUcSwbPJx4F+mEQBBh+A1nPttBT2UmIPkqZ
	 LYyW41ZzU5NTKLesWirwpKQNgn7ecUW0GluLSRoXFZ7IBCcHzJlofMMejF0tCp6RtMIZR
	 Z+HiGyBX70flZgAbnLAukrZNzC/jTgoODHCjrZgc16uy1wWNMWu5dELATTXMlWl0ivA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GR/VoQQm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455FB606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 08:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GR/VoQQm
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2a394335so5138811eec.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 00:24:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797841442; cv=none;
        d=google.com; s=arc-20260327;
        b=ADX3BUjsItCEMG5mdNN584jPT+Ezvm0ISFp+Iib72VVQsza2pgi8veXMFROSn3Ep0n
         1blRhDA2yhGLcJnbRBevaLYxO3dYBXIDL5wNCOapF5LBbGXFRwOUz883ybwKwBkFtXEG
         oFFnrWHw+TjQVH0vgIbmS+IA/WSefIwcPEmMgSkqqIyC0GL5DV9Qn7BU3TyNRn8Mn8NP
         wtys/PnKjJVGcPRCAJS6pCIx2yxIaazkdb3y9fq5YP3VLgzjwQmhU0m3eIcSoFOsi18l
         RiPsdX8n5ZCD9z7Jt/RsMfB+oWk1qIddppPMv0UdD0APgqAXVqIClo/zMtdjMnMr7zPG
         u5gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5viIG1mTTtpyqnIgP4F+5XrXa/2sQ8y1bse8CGhcRto=;
        fh=9Cu9xBcBN9j63IFqxuaPHGTBLHnzh3kYLrA9M6pp1pg=;
        b=WoKn/mplyHGHA5rh31w4NTwEoyVP3IwZ8cw5DWh6mIlQ9Z+icRcRGs2EkUg+AF9zZH
         2PU2VYCqRwlw7u6GKc3b2bQT25aZ9gIs9U9Hwmwnm1AzfV0me4DOJxAdOHJN6O8+WxHp
         EZLj5tlmvB09J7SAXx0l2iRj7lLDEY5s8UR38XnkriONt8by9zX1bSdZimRTGXTTMU1E
         4erUUYSKyyV7Rb2CifpkEP4oqHki30jvopolMktRsuYyli6rVkSBiH/fC3oo/3+YkzTu
         6SX+eFpXEneZZvW2VWIh4Y8vB0HMhZ6hJqg/wmpkorma0Oq8wZduO6hfXlBzx845tvmu
         M5Jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797841442; x=1798446242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5viIG1mTTtpyqnIgP4F+5XrXa/2sQ8y1bse8CGhcRto=;
        b=GR/VoQQmCNJTf7sNhUt7yPVDCsFVi50/idzWJfb4YgcXjznU7404SM8bhYRc/jbepn
         MBJd4l/yl+La+pVRyfjvrNp0M+dFJBeWRNKyzHsAV65cLrerplO7YsKFmjJ/1DKRXu6n
         A+SMLZqOGSzkNyHSUOh1ZZ/0F5VRSDXOKsDSX13H+c6ESRtCrAkfLczFOZD1e/En2cOH
         ix5bFOGJCU4We9deImmiqR40ygOOB6KcrwS1lL6jT/zLGPJ/Z4DF28gCyDNC9zm0H9FE
         7ogXYa12ZFUbmuFOpRBhSIeox3qWvnhtnyUU3KnIPKklzz3BEU9JjsXP7tCSg2OU/otH
         LAUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841442; x=1798446242;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5viIG1mTTtpyqnIgP4F+5XrXa/2sQ8y1bse8CGhcRto=;
        b=BFuHjEMmFE1g/BqD7Sv6ELjPCP4Fvx4lFJJJGY8/XEdOjkjHh/uAbTi+pfFfiHxLvL
         f0vjUO3FR0u2SQ4GgTCu6mfAqvQ68QqzElJ0pn+strqG0ACyQEHTJ5i/vraq8FV5qnVH
         oaq/VmZlxrAi93aALmH0IT/5I8hl/ruuXDlLQS2F/B2VUIJAy4Ghea0buEnYG1efRwJ0
         2UalVDLhStd1rhR6s0UuNg+t5JNhwnpoXHwUHsZRUIc8n0STRGZeiadITfeFLRdcI9f2
         JoRdA9Qe3Q0Fz21OvwMRnQgs/ZupytKmmqspZHhpFHvAi4ogoBqwzxBHbu+EkErsae/l
         +IcQ==
X-Gm-Message-State: AB4q+uF0HvlwZ3LloFp3q61uKORxuf2MVc7Tvf/Dz0gpa+32bwQic8MR
	iqQup+wbScRU2isMaDGDblKQ3C42osmsrojkz7/t3iX57ZFZz8cLEhlgOWHLcOmSI3cw7DPVkd+
	wvXQ+WWZEWvIcEkpFZiacBRl4NIM7nDs=
X-Gm-Gg: AZFdTZcKMh4I/ucphse3OpUmKEvxBFEIvsS9somhpfJGSL9wQgQ5RA50jGzhZNoPugO
	vy1fomZjnnH7ooY6I1mc47/hUB/5HeKLsU2O08m8QtiAxUynd+UqPU8irqB0P/d1kjBh30XjOEp
	HNDR3KLfCsNWogm225pypuInjGwpC3aPDUDhXXUiXs7hdEEKsp7PAuqoiFbDkQzOshs93i1hQhX
	hdR7YZThqh1dU/3SrUozS1Nd/gQn5CHqueKJAFjqOfq8qo/VrIk5NDlwXgaM0hz5CyVCOYeoiwD
	z8MhspMjRPDsdYDvwxbuY422VBtIqpK3e107H5eSPOhXol19nBmVOb9tz+J98W7QhBH9YZ2OIvW
	oLi3xBPYbyN10uskIzYQn5jPJ/jeXENJnY5EDRgRPBXWG8QHaR8X542OhbHlTZqzt8skP/08Vr2
	PM3drUnOM5OlyyrM8yXLzwtoszyvoMu+OELKAMXbNMU+t0oI3QmA==
X-Received: by 2002:a05:7300:5410:b0:384:2662:a7fe with SMTP id
 5a478bee46e88-38a99fef17cmr10395838eec.1.1797841442264; Mon, 21 Dec 2026
 00:24:02 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221075319.1852612-1-stas2z@gmail.com> <6b28dd2c.5604a738.1d6ea1.72ac@mx.google.com>
In-Reply-To: <6b28dd2c.5604a738.1d6ea1.72ac@mx.google.com>
From: Alexey Golyshin <stas2z@gmail.com>
Date: Mon, 21 Dec 2026 11:23:50 +0300
X-Gm-Features: Aa3M54pg3aID1zS8jw7C5fDxLvEI3yWYTZOa98yhpRoxoL5LFgc5kAHyzlUkSsw
Message-ID: <CADpXU7MLB=H=09GLsRZNz3CRnpBq8eTqDM-3f9KJYOBgUcWHug@mail.gmail.com>
Subject: Re: [PATCH net] net: dsa: qca8k: fix NULL PHY dereference on
 fixed-link user ports
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Yongzhao Chen <yongzhao.derek@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 21 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 11:02, Chr=
istian Marangi <ansuelsmth@gmail.com>:
>
> On Mon, Dec 21, 2026 at 10:53:19AM +0300, Alexey Golyshin wrote:
> > While adding OpenWrt support for the Xiaomi MiWiFi Mesh D01, bringing
> > up the PLC port triggered a NULL pointer dereference in
> > phy_support_asym_pause(). Port 5 of the IPQ4019 switch connects to a
> > QCA7550 over RGMII. To reproduce, describe port 5 as a user port
> > named plc0 with a fixed-link subnode and run "ip link set plc0 up".
> > No fault injection or driver instrumentation is needed.
> >
> > dsa_user_open() passes dev->phydev to dsa_port_enable_rt(), which
> > forwards it to qca8k_port_enable(). A fixed-link user port passes
> > the dsa_is_user_port() check but has no attached PHY.
> >
> > Remove the call to phy_support_asym_pause(). As Yongzhao Chen noted
> > in the linked discussion, phylink_bringup_phy() already calls it
> > when attaching a PHY.
> >
> > Tested on the D01 with OpenWrt Linux 6.18.68. The fixed-link port
> > came up at 1 Gbit/s full duplex and the QCA7550 replied to plctool.
> > The PHY-backed WAN port also negotiated 1 Gbit/s full duplex. Its
> > advertised pause modes and ethtool -a output matched the previous
> > 6.18.67 build with a NULL check. Kernel selftests were not run.
> >
> > Fixes: abb48f801396 ("net: dsa: qca8k: enable port flow control")
> > Link: https://lore.kernel.org/netdev/20261022155904.1051-1-yongzhao.der=
ek@gmail.com/
> > Signed-off-by: Alexey Golyshin <stas2z@gmail.com>
> > ---
>
> Interesting configuration. Yes this is historical code and it's totally o=
k
> to drop.
>
> Probably it might be ideal to also flag this as autobackport.
>

Thanks for the review!

Agreed, this should be backported to stable.
Should I send a v2 with the stable Cc tag, or can it
be added when applying the patch?

Alexey

> Reviewed-by: Christian Marangi <ansuelsmth@gmail.com>
>
> > OpenAI Codex helped trace the call path, prepare the patch and commit
> > message, and run build and hardware checks. The D01 test used the
> > same three-line deletion on OpenWrt. The upstream net version was
> > cross-compiled for ARM but was not booted.
> >
> >  drivers/net/dsa/qca/qca8k-common.c | 3 ---
> >  1 file changed, 3 deletions(-)
> >
> > diff --git a/drivers/net/dsa/qca/qca8k-common.c b/drivers/net/dsa/qca/q=
ca8k-common.c
> > index ab978cc83..b2ea48f56 100644
> > --- a/drivers/net/dsa/qca/qca8k-common.c
> > +++ b/drivers/net/dsa/qca/qca8k-common.c
> > @@ -745,9 +745,6 @@ int qca8k_port_enable(struct dsa_switch *ds, int po=
rt,
> >       qca8k_port_set_status(priv, port, 1);
> >       priv->port_enabled_map |=3D BIT(port);
> >
> > -     if (dsa_is_user_port(ds, port))
> > -             phy_support_asym_pause(phy);
> > -
> >       return 0;
> >  }
> >
>
> --
>         Ansuel
