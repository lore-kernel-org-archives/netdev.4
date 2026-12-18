Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584373;
	b=gjYtL44HU9D+sNm1NtHFmsTasgpMT/FN4zwllJzJRKIGLVG2F2xXjUI2y9qN5rCTThIh
	 stfZbJq9Fh48m666v77o7FqqfV5Ku8gDG/Pj+yut2wk+hri7ybllZUQWXQuY1UU+4gx8x
	 UMFkGttexcFzS+aFsjyIRnvCsu10a8SoHx2M0CyetsAtCE5jvoLWLGXWVUgKQbjEMqLYB
	 tc5+Ms/dpFGswAPUwtPYD4vFt7FYe/t01renLgRvSTNRj29InZBKnREUY+KU2YXikvVgS
	 KRr/OP5qIALhObo+mzhwH9F/27PzY++amkNC+ZaAasT38bpu6MQo9mOp3UULMYmN6jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ONYf6Dk/P9dMQFy8LdwEbAP1Ov6HOfGot7plwyzK4NU=;
	b=hMTl56rOdTn2xlZyT8Pc0mFE/fQNrTYZTWM17qHPYF8xKwWK9O86hkBD0Jz8PZEO+jhw
	 T4Kbvw6uvztyJzOeholGAbtOJvQ5DKUJ3YYxOQa1UIwF/fAv9Q9yMr91hIzCmw96eVqku
	 3VKuIEaJLBMUMoZHink2VNyY9sXp0XfJtufC1lYs2SMC+6Ty9h4GFc2RyPW+vkbLxq3wi
	 r+ex8UZbRMV1Mn5ohFzRM8xcNJGdVMu/+T/E/f1k+VKXFWXxenTkfF9sfNyMB0f+BjH8G
	 iRH+M+iB8svIsyDg8ocdHgzzTSWOc4iq9JnQ0y6KRFJwwLm7d8zIzynv1tVwhyA5Czg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLtHU30f;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64527606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64527606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLtHU30f
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8a4f9e8dso761575e9.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584371; x=1798189171; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ONYf6Dk/P9dMQFy8LdwEbAP1Ov6HOfGot7plwyzK4NU=;
        b=XLtHU30fcIB46vGNz70gl5MBVqh3cQJRdZ0UEX8BPyxveOPpPB9mikDOoZIXXTkvrv
         oWTfZFJWZkDn+aQi5VjqL2S+j4nvBvyJ9Q7LohsTy2AguALHy4ApQHB7TSk7qeiYDjY5
         hh5+blBU8qF8e4sTYPg63KdGo3K/a3UJCk4LCXLJ8m+6QPnE4/DnzcIGA0EGV6AcylSz
         HsECxAf9hPNmGNntpG1EiXZY4EPZ6/0n2vNdHPU0IQJfQwEMnLE5T3zI/gVufc9IrOyX
         SXEhh7Mki9W/V9BtZ0VCb48ssDlrX7qYDnonmEsqCPCt2qFvel55wQblGsz1wIAPEwp4
         T/7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584371; x=1798189171;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONYf6Dk/P9dMQFy8LdwEbAP1Ov6HOfGot7plwyzK4NU=;
        b=srZnrT8SNWY499O4ajmY7rgDiz/BKN61L0TovgdSs3W+ejlctyOzxFSzlSNe8gfPvO
         vI55PEZBKR1IBdO2gthxISe+YfRZpljTe11TiKQNiBolsOs+teRd/cNv3L3qkNrG1Vog
         upI0PlnUG6IL5FqBUuDK+4Izm33/JBgWtMN2SrDwPrTy9QMRrha7VUeRzPZi3dZz4LoQ
         2bUBGs8ZXuOUKVPpeIaq0RVirJHkhLP8MYLdfHT3iv+FDNB8iOmxWwPplZ2sIEqKTVHO
         6Z4+Twyd1HVuRoTGThiAKuUdopHyjETMRfFITgIBgCTuO4mzZCuFeI5nxkuatioX5SMc
         kXjw==
X-Forwarded-Encrypted: i=1; AL+hErGRLFl9mmNM0yA3rtkR68p00jUZGVGoh+jXI8VzGeDPqv/PHd7vrtSoh4OhpXIDttVpBq9o6Nc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFENG6muaAh1tUoFew0J1r7uieX9kZOlrAEKoAeY16JuvIJeusf
	ixq8htwAo3lQr5A22iQlFV3odl9UzvxJcEzUR19wUnM9aciSsBTIJGNC
X-Gm-Gg: AZFdTZfQyniaBihHAyM5Ez8SkvvQiWMtKc2lK4Ow0tEafTZlb0O1j8DRxIe1fpX/OeX
	4D+CdVOaUmtiO8O8a4R6bbadWTSBqUCTFpAJ3+0rFcT73wuqDzpZ6JMosoQXazbq+gaPJ8APrgy
	SQ5O4Wk0p0ow2WF0vcwPVkRgYFoN1bfU7zr76kqqfnNcHNKcbnoKqb306NSheLgxU48YZ2KcaNc
	Ulnzqpaz4m6bzYqVlEX9VTpvirs5yTISRQmA2Y/bCnxjm+nXQqyPPTFQQ7278JjjdI3JQZu87ki
	7hp0IKV7+hzlCr8p0llf4uku+wfEI5G0dMZPEGdSTeNIO6HmTMXxL5UyjM+mQHE9NwU2Cy8kY5/
	JdicpNEfFOT9PYtMwDwIMMjpYddIyivGii41TprSPrtxxNI0Vl8/hGLke63ACCJkJ4eTVNme18N
	K5GPij+INa+1fMx/kYnA4ikuHsq4WLWLi89cw0S6gcNDRAqdz/FEVu9DNCAq0/HvvAF+n1ZPrBd
	GcYJ0/m5KEAsJJdO1SJQruHV5ZucHU6e9G6uYk7qdwoZwHuNeA3fe3q080EdpPrci88+8ElPzpa
	k0Tm2Rrnjcj7vfJS/indiTf48A10etz60xgjI1kH7L1TjorQTT7jDLQ3+5TJUYcE
X-Received: by 2002:a05:6000:310a:b0:4eb:6b22:7a05 with SMTP id ffacd0b85a97d-4ec17b5f881mr7867786f8f.0.1797584370543;
        Fri, 18 Dec 2026 00:59:30 -0800 (PST)
Received: from skbuf ([2a02:2f04:d204:2901:99f9:151f:9cb4:2a0e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1df6sm9128050f8f.56.2026.12.18.00.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:59:29 -0800 (PST)
Date: Fri, 18 Dec 2026 10:59:27 +0200
From: Vladimir Oltean <olteanv@gmail.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: theo.lebrun@bootlin.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Conor Dooley <conor.dooley@microchip.com>, davem@davemloft.net, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Madalin Bucur <madalin.bucur@nxp.com>, Marcin Wojtas <marcin.s.wojtas@gmail.com>, 
	Alexander Duyck <alexanderduyck@fb.com>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Russell King <linux@armlinux.org.uk>, kernel-team@meta.com, 
	Stanislav Fomichev <sdf.kernel@gmail.com>, Bobby Eshleman <bobbyeshleman@meta.com>, bjorn@kernel.org, 
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>, Daniel Zahka <daniel.zahka@gmail.com>, 
	thomas.petazzoni@bootlin.com, alexis.lothore@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 3/5] net: dpaa: Let phylink manage the carrier
 state
Message-ID: <ayT1oOO8QHCRytk1@skbuf>
References: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
 <20261216105015.599270-4-maxime.chevallier@bootlin.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216105015.599270-4-maxime.chevallier@bootlin.com>

On Wed, Dec 16, 2026 at 11:50:12AM +0100, Maxime Chevallier wrote:
> DPAA uses phylink, which sets the carrier off in phylink_create().
> 
> There's no need to set it off again afterwards. The comment is also
> outdated, as it still mentions phylib for the link management.
> 
> Let's remove the call to netif_carrier_off(), this should have no
> visible effect.
> 
> Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> ---

Reviewed-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Tested-by: Vladimir Oltean <vladimir.oltean@nxp.com>
