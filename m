Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797339835;
	b=fbeMriFDqowO91Hd00NryNcxQNvwU/kChG3ilsgrCHNvUZNnY+V5JaGw8cmVlDxTRWgF
	 Vd8wmDuamn4UdpaDNYyOtmjA7/jvelXbJjQvGkMzApGC/ZSQ2FG3VdN1IW2b4lu9/wHqL
	 enKhB8na16hL7WlYM/DjP2RDeUmgf+jFce66HY7F5QwPhuiZsH1vayAxAuvylpGTCjnaj
	 hl+Ve8bNtGbPwlEZpH9qocMzeZ5Lj1T21ZTywqX9SHNkGT4fURNf0avbIhX3RyKbQiHjP
	 wVxbVsrfVUtaLuyqaQAzsF2MqnZuuzNDYE3DYo1d/Y8/n69rFJ6GHp6QuT60VjkcuIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/sf3QGKD4IV5NFGdySQ/JU/KWtgu4JKRTpXZWMFUU9w=;
	b=Do7TrEZMP7G3UwwtiCo8i1/k31Ztig0tTIzUiFMbMFcZKQqplMz0dyH2w8EF+1hVnto4
	 Z1LP5206c/BJT5mw/mTIw/yHLQL1eXLoHQ9UY6y9Lyoe/IVuKz4WD0S7I4zBwRzaQ0Jp6
	 mRWRJRMQfKmqxlkE4FyOXmT+qBPdgjSwDVDN6zkUgdDM085eh8fmvTBUJ43KDX2i3ATsR
	 rfpsWLsmWMCcipLUUJGcIRALw8f4vgBmn5AQAy958JHAVNiCA62JcTiJA815jSNq2XeoU
	 mFXl4dwlz/QYU/TUY1vrsbPA/LgltErXvi2V+kwdNe8KAzWP4op89ZRD/wxjT+/3UNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vaw+y/ld";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D14606A322
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 13:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52D14606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vaw+y/ld
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71b0d330acfso472005eaf.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 05:03:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797339834; cv=none;
        d=google.com; s=arc-20260327;
        b=VvtAyhAN8UVBalZ9h6yM71plZEnglqSHlQfuxsM28x32sR21Q1JZprogxC9ml0dDz7
         VY2rMEdj+p6v1yf8E2Bs9yslOwybXUKDldIwBfVZmNE0v4mF7Jl6efHBdncGU68/Y3+n
         D4mGMA2UG4zjfo0dVg57PjzLbTv1wre+cBIY0hCzihI8jZxcmxK54+E4kI+mqgAF4Rzb
         yRZHKXNN+15eaFVYlxRM4ze54+4uM1U66XExzv3jP8PADqw5SDbtvrAtD9Uo/Lx6ROnQ
         TcebxhaFn5CAasdIsjEDxcnvVkONdGI0Od5Cq4UhXpg95NZEzk/jVBMA6+HhPS7qdKAx
         YBbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/sf3QGKD4IV5NFGdySQ/JU/KWtgu4JKRTpXZWMFUU9w=;
        fh=mCipjVBExFSeaOcZKAgIrnrn4oe7QVsTkRgOxvLjUzA=;
        b=OXGzVi8XmZS4fyMc0Bx3XUdg58cKcZfCPxTUpiM8FuTki8ypkrxrF8ZnRhybZWVv5K
         5wrKorVGooLwL1O4H9PuqGRxes8dThnm5k1bHbXTloGaVhXAsrGQkcBXu/Ins5xSK2KJ
         HEpLENqvvrzSAQYsuTZ1E+plvX+ghAiDKWXJ5sKdFDiGk9uh4tygHjP7C8NLukDZUXXF
         X8PPMHpms99TtbxnOl/HUxzdeRWF/2hAQNNgMoDcVqhlgFijtUK5+1OsqzSTL++GVJQ+
         UPp9dhkxiaKx59mNGEolMgbXJd8VYvSP1k7VUz3DLxsZJSmvtkAMclV79DSOIyECErrt
         v3Tw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339834; x=1797944634; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/sf3QGKD4IV5NFGdySQ/JU/KWtgu4JKRTpXZWMFUU9w=;
        b=vaw+y/ld9ZI1d7ZOWlxrzIhKK+BUyH677TqFDbyKjeBCaC6jCaLjy2IAWHkDJvOCW/
         Fg6J9UPhR+cAU3TpvwsgkrYAwQ97R5NUo8bS+4PGYLw8tT8+6q1WDVdJrX+z24BLPQlk
         DbUJlXAi9B0KohRnD/foNpAJ62Mu7t8VoayVv6ACBbBHmIY7iZRMg5texwZuTFcAVd0U
         u+n9/bsCOKLe/Ind+Nq3anUAg+oWksH59OmfgpfvycNECK0E+agEXMSD5G2x8Qpc4KuX
         eCv/pXwRVyJNc5viCmO9BC6WuR4LTCh6sJBOmfSOcdrG5sOlrESqU8tlBxTTLjS5mwLm
         zQGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339834; x=1797944634;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/sf3QGKD4IV5NFGdySQ/JU/KWtgu4JKRTpXZWMFUU9w=;
        b=boxM6v9d06HeqW/C4PFsSMLc4e+rjYS9FQXNjFsjCQnwGHCV42DC70Ry6o2XkOsoU9
         4KwOhGPVTPqWyyVUsct6CMH6gbPg3yNqfcSyEIiA8aKx1L9QleYKB+l4jQNwppxAE+V9
         H0I4GuY//pz/28nVEvTpLJOOCcnCpNkcvkwG+tc5+ICMl65PC/pM8+N/bABz9/w26Nt+
         /ss8K2hcIV/sdMOE1IC+fKLJaas/VqlNfhVAGe+66/OAH6VOHny31B6ubnwawcgjq/yM
         46strWQIQ6Ernd9Ro2ri/WzVIPO5/Lvz2Yja00qOpV0owHarFF4anAPl42Z6Bnj1+ucs
         hIxA==
X-Forwarded-Encrypted: i=1; AL+hErE9onXGUtHXwyrC+HkSnNZu18huh1BVp520109qCT4sO+wgOQesh5cNmoPww8xepkueu3gcw5U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9uv/iNMgCa/fMMF9M48ZLKVF0tVieN494dhNIHPP45Lt00SS2
	zjbu3p7LjDgdYpOr/ua7Lh4A/MhcuE7vGZHW+mCendK/gkz5An0Y1SKnUbFEAkwScwU4psKNjf0
	nBn3LEfD6m9kfeGXXXBOKUW+GZX5mL9s=
X-Gm-Gg: AZFdTZcw3QDSctR61MBLyZzHpIkQcXi5Q3MuqkAQo0HRI3FcLLJoNj+fNkhD3C6ZE1h
	Oubbh074O0fkFBKRsfbU39UJBwrDS6tyMkLX61L+W+9Qsn/rYkQJ10ulNacPMCn9wlAO7d4+fTN
	yUCasRhDpQAHCFeMdA6pAoU2AtJ4MAn6FVj1mLRy4w1dOtKdSALqgKPsM4x+8306/vjIrpEJY3K
	BVejUAo0npuCgq9V5YKGg8aJt3nEyBK5nv4pMhXpflG7DZXnnDj+tY0TEdl5JpX1dyIifPYZx0m
	0zGhUkYcgDX8KwnIGQDgU6CWJpg5QfNW2cVyj1VbF7gX39vjI0zUT28y3/bX6O1tiefivoLgUt+
	CR95nD01QQ5WuER8ISnLQ9Eq59kxMXFLLEjqAkvWD+TFrQOqW2SUA3RFb+qmK3RSP9UvBHIOMaH
	ag9/CTUrsC1Wsvvq6+zb3ZFBvCgA==
X-Received: by 2002:a05:6820:1508:b0:71d:fb1f:be3d with SMTP id
 006d021491bc7-71dfb1fbf3amr1170093eaf.49.1797339834046; Tue, 15 Dec 2026
 05:03:54 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com> <20261215064004.2133749-5-kyle.switch@motor-comm.com>
In-Reply-To: <20261215064004.2133749-5-kyle.switch@motor-comm.com>
From: David Yang <mmyangfl@gmail.com>
Date: Tue, 15 Dec 2026 21:03:15 +0800
X-Gm-Features: Aa3M54qqBKRwNr0i8E2XD0qszJ85gTdwCjv9t-RbtYfJpoXGrV5bxsENRrxvLNM
Message-ID: <CAAXyoMOV5sZ_kEuZa4tpcvZTkUrddovuq2eVQP3b_S41dBgL=w@mail.gmail.com>
Subject: Re: [PATCH net-next v19 4/6] dt-bindings: net: dsa: add Motorcomm YT9224
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux@armlinux.org.uk, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	david.laight.linux@gmail.com, ming.xu@motor-comm.com, 
	xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com, 
	sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:40=E2=80=AFPM Kyle Switch <kyle.switch@motor-comm=
.com> wrote:
>
> Add a device tree binding for the Motorcomm YT9224, a member of the
> YT922x Ethernet switch family. It has 4 internal 2.5GbE PHYs on ports 4-7
> and 2 SerDes ports on ports 0 and 8. Any port can be used as the CPU
> port.
>
> The YT9224 port layout differs from the YT921x family described by
> motorcomm,yt921x.yaml (internal PHYs on ports 0-7, SerDes on 8-9), so
> give it its own binding instead of extending the existing one. This
> also avoids the dt_binding_check failure caused by yt921x.yaml
> declaring compatible as a const for motorcomm,yt9215.
>
> Also add the new binding file to the Motorcomm YT921x switch driver
> MAINTAINERS entry so that it is covered by get_maintainer.pl.
>
> Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
> ---
>  .../bindings/net/dsa/motorcomm,yt9224.yaml    | 140 ++++++++++++++++++
>  MAINTAINERS                                   |   1 +
>  2 files changed, 141 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/dsa/motorcomm,y=
t9224.yaml

I think sashiko is correct, add compatible to motorcomm,yt921x.yaml
and fix the descriptions for mdio[-external].
