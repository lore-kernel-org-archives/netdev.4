Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978326;
	b=v94Vwz6ZEXocTtmi/rJH8lC6QR5tQ+bpOTNpm4XC+eWpRuGDxcOb78EQtzR9Gq+Uy12+
	 r31+4L2KnMizFCl2ZNvtnOlN2w0/C4cBOJiEAaaRtey5H17J8D5KKc9xhuTAvGOpSADBC
	 hliZHzYYpv14n/H1JsQ0vFNBRZmpWUblP6lsgay7BOn9oXMdsmYW9BP2axttePQRAJmGS
	 gIbYAGZuKU6LiJYukT+QyBv96wVxYy2lN2aWkRndQ4US2D/+5LEs7O4OdjoFUkXcciIQP
	 B+/LrUgFboi0WMBBT7bNgNPO5RQG3AfKOgvYsl7J+t2PxILm9BLlvMeAd4bpejbyeog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Z0BoLBU2D3vOpNTXyl+jXqdPnQ1CaXwfZ8jA2mrlujs=;
	b=VGWmz9eMbcy+qexknIVdUivzjMkykMBwae195DmBJZCr9g9qi5/aUAsFIaP0k9RHF7K4
	 FPd8rTB26cM4FI+3aWKd5NLmp4Tyt7N2bjkK+Vhm0dPCUd+iMRzlFz8H7RIGBV2HICrRb
	 cadAoL4Ud/3A3fEb/Y174ZImOaL1lexdSTVDgXIUBQ618zDgGQt1YqdYOMRTtfAKWiogY
	 bRr0MYV5G5YHOIKYUzG8FFqs4klsw6wv0LumGwWjttEWqh5i2MRUylRG4yBw8he3ZIfZv
	 MXIep0ZZYeoi8g0xlni/H4HsE2lolD+Ksx8p25C1b/5vIQVs34zRyTmytKBTRQruv/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5yTlRCz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 689A8606A32E
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 689A8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5yTlRCz
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8633b750a19so426981a34.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 00:38:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796978324; cv=none;
        d=google.com; s=arc-20260327;
        b=BWpdmm5iArTFO/SPv2bVuOk/u+ZsogJ7AY4217drxp1bCr/Q03nYfBiUOKNMYzD4Ur
         aZBAxsJkJWJMXTAdwQJj2clNubSOIogHI129wJJY2itewESq7jZPAWZ35uZzCZ06+Yeu
         1lfx9xxxZfzxccu1zn4NXeDiHoEMqD8ZoCjN0JOpkHDrgDqFAuEhW0K8/ROg4iwib5bB
         jeD/owm63cPXsndvVC0jW+VG6Yn00S5+t9L0Kqviod9cS8zZoudisjfbsvcNx3DiVANc
         JedYyk9WTBNUF/r5zEAgUM2Ez2ZB5MnHIu18BI6WfVQRIAU/ZA1ZH5bL2TKRpQp/reii
         3OVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z0BoLBU2D3vOpNTXyl+jXqdPnQ1CaXwfZ8jA2mrlujs=;
        fh=NTUDHDaHp4G/3vxf3VPxPqfqFxdvrviTcJuYN8ZQdTc=;
        b=I9F3cCu4i4dCKZfkfm/V1S9QfQU96lS/Si8OxNxBHSkwAG6wzue+8qzZ1NY5S5e8vm
         n0ZQyfecicJsYXpklyU/LOxkM85yPG1xLCM+iUh+XV4bON9loOwOwpdHT+8MIYJCoYJt
         ulC+wqFTo/ZpEC66mM1r+hSfKSyg92WGNR165Y1DGLbL+IFh/iop8sDvM0AEUofipwGE
         HBf/iF6rb7n+AiAtVq1MBW9vxq8KaZcWWZkbEsBp+lad/ZiJsKJQpfy+suYF8TXJmdu0
         bQ9QSW9p/k+a5nDAOSVT7ZJsK8WmTff6LLxSKNuT2LRcnU+GLLxg2WBr6NKpnAkCcpS6
         5Zjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796978324; x=1797583124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z0BoLBU2D3vOpNTXyl+jXqdPnQ1CaXwfZ8jA2mrlujs=;
        b=V5yTlRCzlVR8qic5i2RwOnTn1LSVdk2e7WCPe7dmzJVCPDd1/UUHBUBI20WQdfUVgr
         mYlGJqChh6mqHtKSgMXiryhYV2z+tPu8rIs8mhl/83m46FWCm1EYxYIAjCEBNb7aA7L6
         Q2z0mXabBrwYlUz/Kl1dNFBO8xHHiG1tegzqcZYz2/wZZSvnuYpGzx61eyo/MRHAha6e
         P1FAZIXCD+ofw27Wlk6mA1D8H2wNwy/f1aGfKVyjPzhy4SNrNtSwie0oTS81ss+wghJM
         nYmykDjuPYoNjmEQz/b6k5knH7l3KJEqUc2F46Ra1qFuIur1TeX/8LFI+IPfmSpahr/h
         G8gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978324; x=1797583124;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z0BoLBU2D3vOpNTXyl+jXqdPnQ1CaXwfZ8jA2mrlujs=;
        b=D2ugejopOhXsGJftwrPMLt7RA8qus4xf9hlxrbKugITgPcQ3wjl61zKr8GLCk/GuNE
         1giod6CtXswUl5mSyeObRmb2/Vix7VwCWTPtiV8wKDQUb5skGM4mc0o8dRObgfi73nB7
         KJTwt6JcX84OzH9Sar4Rg1u15FoCO8DaNUvFuc62EssFEb7FPorjVNC2LhATGIgdjvqf
         4h8omosXFi9cvpnw2AR+dtwYy8P8odoU7X2OkjetpAJKa/ML4fISV3FL3VDruMk7Y4I4
         mh0xRZQps8yBsQ0dWJghmAlMDFpwi7v96VKTBH978Lezhrf45j8y0Jd6Mig98YA41noG
         q6jw==
X-Gm-Message-State: APuU4Z8YHi/2b3v7Iyj9Vx0fGN9fwXzXjOYVpR808GXMyLBmMHhPyPJt
	DjHHmCFeOXF34ECCOp19vs69Mqtc3HyzrUtwSGL4jcGLk03VqGl+bp1AXoEmSqoQ85OCd7rqGfC
	j1GL3JIDjg4lc3u854kzoe9MGM+a8PemiWi1G
X-Gm-Gg: AZFdTZfgIsg1FHj1EXBaG4tf7bnAy93njKRUUge2InAPMjHC/PqjudVYbAUfiOuZY4b
	VjYbcjUiSvhqk/PsfuPp5ZikPEqwaoO6vg8qw9kICNVt0TId8cOcid9rmJXTS/7Q/GFSBcu+yFo
	LpQkrBKIUjL8kHLywPeK7jCqlgBJpAYX4Rp+lVWM1deeHbwgN2TGfbZrHaKMnaG1aorVE4BWSRd
	5kFcsTPDZCkNOa+3OZ8R9JQuIgasX6yR4NwDXQqfDBjBy5A9xV8Li08RSJlL3Cx2TFgIDGu6qbe
	1XK5s+WxqI5Hq4TazHDv8tj6l9x8Rq3r6BrqLNtyyAytZ8WsnOtUZCadrlnY208kOHcoiW2GwBr
	i0TY7X+hjBFncbAWd6FKS6K/+pSkf2P0ABB4oHaSoQ/zjiMF0m3GQ4az2s5wUbvbtIvWrcWqaMf
	PXeHU/h47Z7FgjNY0u1e/gZK1B9EFPOQ74
X-Received: by 2002:a05:6808:c115:b0:575:7930:e650 with SMTP id
 5614622812f47-57fc633fefcmr2060544b6e.54.1796978324242; Fri, 11 Dec 2026
 00:38:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208185553.621547-1-mmyangfl@gmail.com> <20261208185553.621547-2-mmyangfl@gmail.com>
In-Reply-To: <20261208185553.621547-2-mmyangfl@gmail.com>
From: David Yang <mmyangfl@gmail.com>
Date: Fri, 11 Dec 2026 16:38:08 +0800
X-Gm-Features: Aa3M54oxq_Kaykno3FllL1c_3MTpOe6D_ILq_sU-BaRjcLCy5zvh50G_sP0bDsM
Message-ID: <CAAXyoMPmC1Ze5-WNN-geYCbc9JSbAiogtMGt9tk7ZDYsetXUyA@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: dsa: destroy bridge port before the leave on
 join error path
To: netdev@vger.kernel.org
Cc: Julius Bairaktaris <julius@bairaktaris.de>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:56=E2=80=AFAM David Yang <mmyangfl@gmail.com> wrot=
e:
>
> The join error path broadcasts DSA_NOTIFIER_BRIDGE_LEAVE before the
> bridge port is destroyed, so drivers' .port_bridge_leave() handlers
> see the port still bridged. The join and the leave paths, on the
> other hand, promise that the effective configuration is already
> applied when that method is called; mxl862xx_port_bridge_leave() and
> mv88e6xxx_port_bridge_leave() both rely on it.
>
> Mirror dsa_port_bridge_leave() and destroy the bridge port before
> broadcasting the leave.
>
> Fixes: 5961d6a12c13 ("net: dsa: inherit the actual bridge port flags at j=
oin time")
> Signed-off-by: David Yang <mmyangfl@gmail.com>
> Reviewed-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
>  net/dsa/port.c | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)

Seems https://lore.kernel.org/r/20261206092438.95580-2-julius@bairaktaris.d=
e
covers the same problem for another reason. If that one is preferred,
please ignore this series.
