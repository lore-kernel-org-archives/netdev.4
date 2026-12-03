Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286797;
	b=iYXruRza2V5ktCsKLgpoS7nhQRoeY4K6EFpWZIaPCVFjo+RxuQkOua7pUwxd4+mSCBWR
	 txXwrzMeVkx8qTYrwlCQ2MxzRN8Whcu0ElevTF3xxAyUuLBUwWVilnPwJ425iqJ3m65GW
	 CObXGWZ4nbfCxZdbiJ+pOXmJSXy0a7j9cZJXiwmEqOwRpr84LtQ/wVzGEj8cVOH8E+4Lu
	 5t7+pPBhQHrbNc/XMvGtlfOZr6Ep//z/xQwK+dt3+TIpIQVYo8S6ZPaI2aV85H+Vj2dMv
	 CQA2xhMrEvQ+H8MSK0vYknqxNl3nzpLRi7qyt3/5Xq/QAnCR2n6uowy9GTFmKRpY+zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286797;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nXOGZkEuHxPNapBj0bGTJynhX614S5xcncoMZbDi0Ng=;
	b=clgqBw2QZ4i+Qne5bAnAnf2nuqsNOwI7AoKRqxzkPspTAqGbJTYe0tzuIAlCj/A2TXQY
	 CqTCRtrKroHjJwgvwnZ8wy22L5aMD8wWKx4uc5sOvzStAb5buhbm2fQj0ch20YCDmrg54
	 SS8sV2ct5G0YL93a+9qpT3HrsTzxXq4oCKFOLfmF1+bxt5AbUdOKkc08IahE8Sm0K+0Iv
	 iVv8Xg+iuarL295rtIvAhUlzs8BfB49eZKra9QPuEkw+ohyWPdTKMMC0IzZMTZfJ99BaB
	 vtwfWnGgGHnjtFnKbUWzGGWinMPN3jSa5AvS3G0GbWiPPQ5q1JfyodD1UknpLkQCJcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kOH784YV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8BE606A337
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 08:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kOH784YV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFAF81F00927
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 08:33:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286797;
	bh=nXOGZkEuHxPNapBj0bGTJynhX614S5xcncoMZbDi0Ng=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kOH784YV/wlH5iF/rnCE/gqYmDzJFq2SOtEz1V/XcOQgrd98EQwG79z4mmbH6gYZJ
	 GlkdcCZJoEPnU7e+/xeBZv4TrZxl/Mml+rUHCVoOZfbzcitpz75aEiqscskRTS5QiX
	 3R7ZhZvxJuiSAtfORf0cr4jBME9QDF09j0RBQvK9qQkr4zPaDzJ8xgInUaJGe4G5CQ
	 +WuQz+hevVeLGTbM0Nt/PS8o/cyLHgoE6u/yxAiOfU4yEKAgh8P6HllMIpkeq2/o+F
	 T35Ltvb88DlaiKc7gY8obyw5qSPLIStleo85JOZMSSolDeIX4WUJ7Bi5URvDlorL0r
	 QSmxvaA+kjuRQ==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c1b8120565so8918852e87.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 00:33:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEFTSRq5qxBqw086MdbP7rMYtwGsY//0ouroF+pFdMyZ6aniEmvPLbGOQR2wXFKMkVAf8EMlOE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4r6fHIhXECfc5z7cNxf/pb1sp2eHKQfmWaxkHGYc6vC5jgE83
	Aa68+H3klktEcpssW6yZsFt5nbuCL1UfeeCxcL9/i6YRGPOFtjBOVQJIS0dDsa6MwpS3UC5/cGe
	M9kcIMjlZBc8Gq3o9k2UoeefF3nSvGxo=
X-Received: by 2002:a05:6512:1193:b0:5c1:57d3:efd0 with SMTP id
 2adb3069b0e04-5c1bc80fd63mr12170083e87.35.1796286795561; Thu, 03 Dec 2026
 00:33:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-almondplus-offload-rfc-v1-0-703175c6340c@gmail.com> <20261125-almondplus-offload-rfc-v1-1-703175c6340c@gmail.com>
In-Reply-To: <20261125-almondplus-offload-rfc-v1-1-703175c6340c@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 09:33:03 +0100
X-Gmail-Original-Message-ID: <CAD++jLkMSKSUe75hnaUfm7OcWiHJxcDJ9M2H-TW15gh5di2yKQ@mail.gmail.com>
X-Gm-Features: Aa3M54qs6TD_yIsrxitpTYGFNFfn_sPVRNWewOA9bc71rnkFKR-CFuP3Hoe31QE
Message-ID: <CAD++jLkMSKSUe75hnaUfm7OcWiHJxcDJ9M2H-TW15gh5di2yKQ@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 1/7] dt-bindings: net: dsa: allow the QCA
 four-byte tag protocol
To: filipp.dunsky@gmail.com
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, Simon Horman <horms@kernel.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
	Hans Ulli Kroll <ulli.kroll@googlemail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Russell King <linux@armlinux.org.uk>, Christian Marangi <ansuelsmth@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, linux-arm-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fil,

On Wed, Nov 25, 2026 at 9:50=E2=80=AFPM Fil Dunsky via B4 Relay
<devnull+filipp.dunsky.gmail.com@kernel.org> wrote:

>      enum:
>        - dsa
>        - edsa
> +      - qca4

Why should this be selectable in the device tree?

dsa-tag-protocol is documented as:

"Useful when a device supports multiple protocols and
 the default is incompatible with the Ethernet device."

So when does this situation occur? Does this device
*really* support multiple protocols??

Yours,
Linus Walleij
