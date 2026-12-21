Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841572;
	b=FxkGdSW2ugKsivZBVVyx/ArhU1nVgTjVj5txB3c99eYk1wMutqP1GtZAOiK+RpmmjfTF
	 q+bG5ANnho5C5kLI80w9ZulNYrx/TruZYBQeS0fPSxFBiJQrc+y1XutmI9yPPomqFqpos
	 GwlE9XQ8fuBHazucSENUMu+vxFe1kMunOwVRbmjOzlsri1FObnoJWm8yw46x84nlDMHO6
	 uDHh2QPT7JY/0sK6vl+3OCDnY0XLdP5Tg+NQFsOZVoyFJ7Tkz4LxAO9hf23DXNbwqA7R7
	 Lbg1Qu7L9Az+KoN5gf9THVkrXGTNJ790kj2NsbTiBU7el9ThBMaBm+I9RucQQTj1o4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:
	 X-Google-Original-Message-ID:Date:From:To:Cc:Subject:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Ouemwa+ydNaq17sKTWD7q7t2soN0W7dEYwePxo9ZYuE=;
	b=oB66ycC0lM67G+O3hdfAvpzGclycuX4bFMUkGXr47mFKFXkoZXk7UO7oPvdWof4WnDLl
	 yjESJpes4XfrM39gOAsll/PHyUaze9OZ9N1P7HrARpjnxTdl4fIL9MWCzMD6nehs1FmE4
	 tHFAHScq+vsm5fTvvAoLJstysFlvNaD+/27dtHFx5EqqfFbYOmC71pA2PEukeDQ/Vzx1N
	 dF6nzUffv8xQnOkwkgies9QKszGSSILSZlQbiWZI3Ifd+oTpHtZAGCANXp7Ed5T7pi7Qu
	 VJMqPdonHd0VouXR6KbVDTqnp9j3Yq6VzOR22UsgSlhjzpzjTrdtDJv4Wfba5g7lEqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNK9+eTR;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524E2606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 08:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNK9+eTR
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so7016355e9.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 00:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797841571; x=1798446371; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:subject:cc:to:from:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ouemwa+ydNaq17sKTWD7q7t2soN0W7dEYwePxo9ZYuE=;
        b=UNK9+eTRjfa13YuW6JYGojGCmyIIWmfJGaiPGXp2g9fKlYjTkN2UoZmpeIT77QlCR7
         HniQlJ2RAFOWLO9eTMRj7g6DjQJyPFxIIf/V1omH+UG8XNJglyS4evYxhW1Vp09OyBmk
         +68BoIj8uhYWvNtWTOXcqXvB+8F0CtznPTyc9i512BKdi+e47r6cO/bFR1W8H7ncoYOD
         RViKdTuBSSnD3tkc3imlgFvHLWN3ZgZVQ9EZpA7N8QVhUUEemc9bL0IKof9F926UZqEk
         UYomNbKsW6W2BW5PG0xmPVegGXA+87KR/YPneHe3IBXSnx9OXNIo16EcEq8kk4AMu1Z6
         ZSuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841571; x=1798446371;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:subject:cc:to:from:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ouemwa+ydNaq17sKTWD7q7t2soN0W7dEYwePxo9ZYuE=;
        b=UT40WQWf+5Ad13pv/cQgJ97cOj1UxhCR+N9dTSAsesjhJutQUGVE7MoNs/nAJBHjwx
         mehJfAKQ0znqFka5wxoTP3PW9PyddoGT2pW3RJhbKXqo0SgdMamuWCWsorkJfqSi5rML
         9dQJRL2ETw98CGyaCMwhVycIpJB28uLKXodEx8LlE8lnv2QcbPBO0Pphrd+GsWdiN6qO
         3SzXQGpeBPuMq7Nx2MjAx+Tl14f3b7R5vUhzUVCN/mSqNBbsylSqy0F9UOBBOlC4GOin
         /F31JBa5UKAUBR+doy9azaVPIOxiftcV7e1qY4GwOxOuDylIYjuyA/R1IwAvgw3FMhvZ
         yVew==
X-Gm-Message-State: AB4q+uGU6ye9WoCixhBOgw0ahGngi8JxT5qUObjwwHK2DNqwoJw/r48T
	hnGfazjtD9PE0u1qQpBI9rePduQmYHi1RNJzVVFg+SVd5jRRmHozBH7G
X-Gm-Gg: AZFdTZfy0LbO+C+ppZQi95KrmFljjy7ofvplFGe0q/p+kRTqSNbg53dfpQjaw7CM60I
	tshngdOfiUCaAx3PZw1CNicVq7DK1/mft7bL9uCEQvcYu3Slb5XVzBHXOOy7KyXK2MaGKEPcJd0
	m7YfIcaVINr5btU89Tvo8um6GJ3P3uUzNI7n0ptJu3u9+fl2lLkGD6eB3nkTCWQmSlL62npWGXz
	cruWMgwSr5S/bptpLGL30k1pauhN+I6l2QRTBlq+jWBvmbMSR2pucUnr77LNMw4en2i4BDcorV2
	lZm1WgrQ1frQs9L3leZ5Di1AJz4AR7aihSs0pe7aFPT4No1DfQOu/a7CHgNXz58t7ZC4BHPSGXm
	IatXop3S/V7iEvQ43C14xLbPsq2+GEWueSWmPMGXFnSJpftLY7YZmUvS7o6f2ej5mHzCgnKNMpl
	14phmChPpG4MfW0CLjP9gY82XQ9tL6AYrm4AoMqN9KTaoGP0NqUGZt8Zib4JLKujPckxpzVzWCC
	EubemBscx8oHq6MJo5SdiVqViQ+WKsVUhVGvYHJ/0+CwE0e+57RVJpteZYMd1RiXdMM0fCKRBmT
	dHQDjlCWs2ZnJKKI4e0iFz0yCJYeVDYBcPJ9a382pqosGc5ThFjxZyhb1e6BL5pj9E0icNd3we6
	P0CWLG35dJMQOZ6fCXAYS4Hn9kWLKaynyjO7lRHGWraWL7nSZp/dIpEovd5zH
X-Received: by 2002:a05:600c:4ece:b0:4bd:c0fe:1d5d with SMTP id 5b1f17b1804b1-4bdc0fe1e68mr43525435e9.20.1797841570573;
        Mon, 21 Dec 2026 00:26:10 -0800 (PST)
Received: from Ansuel-XPS. (host-80-180-234-241.pool80180.interbusiness.it. [80.180.234.241])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efdad7d8bcsm5356124f8f.32.2026.12.21.00.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:26:10 -0800 (PST)
Message-ID: <6b28e2a2.72d8d7da.32d18.c6c1@mx.google.com>
X-Google-Original-Message-ID: <ayjioiVCWoijj7E4@Ansuel-XPS.>
Date: Mon, 21 Dec 2026 09:26:10 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Alexey Golyshin <stas2z@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Yongzhao Chen <yongzhao.derek@gmail.com>
Subject: Re: [PATCH net] net: dsa: qca8k: fix NULL PHY dereference on
 fixed-link user ports
References: <20261221075319.1852612-1-stas2z@gmail.com>
 <6b28dd2c.5604a738.1d6ea1.72ac@mx.google.com>
 <CADpXU7MLB=H=09GLsRZNz3CRnpBq8eTqDM-3f9KJYOBgUcWHug@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CADpXU7MLB=H=09GLsRZNz3CRnpBq8eTqDM-3f9KJYOBgUcWHug@mail.gmail.com>

On Mon, Dec 21, 2026 at 11:23:50AM +0300, Alexey Golyshin wrote:
> пн, 21 дек. 2026 г. в 11:02, Christian Marangi <ansuelsmth@gmail.com>:
> >
> > On Mon, Dec 21, 2026 at 10:53:19AM +0300, Alexey Golyshin wrote:
> > > While adding OpenWrt support for the Xiaomi MiWiFi Mesh D01, bringing
> > > up the PLC port triggered a NULL pointer dereference in
> > > phy_support_asym_pause(). Port 5 of the IPQ4019 switch connects to a
> > > QCA7550 over RGMII. To reproduce, describe port 5 as a user port
> > > named plc0 with a fixed-link subnode and run "ip link set plc0 up".
> > > No fault injection or driver instrumentation is needed.
> > >
> > > dsa_user_open() passes dev->phydev to dsa_port_enable_rt(), which
> > > forwards it to qca8k_port_enable(). A fixed-link user port passes
> > > the dsa_is_user_port() check but has no attached PHY.
> > >
> > > Remove the call to phy_support_asym_pause(). As Yongzhao Chen noted
> > > in the linked discussion, phylink_bringup_phy() already calls it
> > > when attaching a PHY.
> > >
> > > Tested on the D01 with OpenWrt Linux 6.18.68. The fixed-link port
> > > came up at 1 Gbit/s full duplex and the QCA7550 replied to plctool.
> > > The PHY-backed WAN port also negotiated 1 Gbit/s full duplex. Its
> > > advertised pause modes and ethtool -a output matched the previous
> > > 6.18.67 build with a NULL check. Kernel selftests were not run.
> > >
> > > Fixes: abb48f801396 ("net: dsa: qca8k: enable port flow control")
> > > Link: https://lore.kernel.org/netdev/20261022155904.1051-1-yongzhao.derek@gmail.com/
> > > Signed-off-by: Alexey Golyshin <stas2z@gmail.com>
> > > ---
> >
> > Interesting configuration. Yes this is historical code and it's totally ok
> > to drop.
> >
> > Probably it might be ideal to also flag this as autobackport.
> >
> 
> Thanks for the review!
> 
> Agreed, this should be backported to stable.
> Should I send a v2 with the stable Cc tag, or can it
> be added when applying the patch?
>

I'm not sure. Either the net maintainer can add the Cc tag when they pick it
or it can be autopicked by the bot. (or manually send but it's overkill)

It's not worh to send a v2 just for the tag honestly. Lets see what they
say the maintainers.
 
> > Reviewed-by: Christian Marangi <ansuelsmth@gmail.com>
> >
> > > OpenAI Codex helped trace the call path, prepare the patch and commit
> > > message, and run build and hardware checks. The D01 test used the
> > > same three-line deletion on OpenWrt. The upstream net version was
> > > cross-compiled for ARM but was not booted.
> > >
> > >  drivers/net/dsa/qca/qca8k-common.c | 3 ---
> > >  1 file changed, 3 deletions(-)
> > >
> > > diff --git a/drivers/net/dsa/qca/qca8k-common.c b/drivers/net/dsa/qca/qca8k-common.c
> > > index ab978cc83..b2ea48f56 100644
> > > --- a/drivers/net/dsa/qca/qca8k-common.c
> > > +++ b/drivers/net/dsa/qca/qca8k-common.c
> > > @@ -745,9 +745,6 @@ int qca8k_port_enable(struct dsa_switch *ds, int port,
> > >       qca8k_port_set_status(priv, port, 1);
> > >       priv->port_enabled_map |= BIT(port);
> > >
> > > -     if (dsa_is_user_port(ds, port))
> > > -             phy_support_asym_pause(phy);
> > > -
> > >       return 0;
> > >  }
> > >
> >
> > --
> >         Ansuel

-- 
	Ansuel
