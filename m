Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673853;
	b=AYU0a17BGEyTHkGXvQZGjwTbcpgHEALHTyHVXjd1I7dzrtCQipR4ioj6E5z+qJdzOOLX
	 m9aLeOwyoKnCsA4D4y8Mx3ZGSqp7IbOoqvl6zsi0l04OmUvwOBhwYWuJNyP8d1Lxyldds
	 3q5I3eWk3fO8nLTLkAjIRGLgy+NDNEl3wFa4bMHX2XhbYEdzS6hFcRhThvwCAmD14BYZ9
	 nLhrVUBYkxLr9VJuCj8WVbLHn0K8LUOeMZHBqr5e6yIHv2BAdlVZXeTWMiu7WLEL6WT5L
	 DrrhvS3TAVVKuHfFg/R4q1lOQ6j+OT9hPN2Bz0OCgl2Hy725K+QknhqYXPnR1gPupjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673853;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=L0PDbhvF8qg6hQofqNDLrUnyy2cnXzVC0krtuMuc0J8=;
	b=giE+ymb1A8q7k8iqHI7LGJQelfAyHGec1FKTqFqVWaC9vF7ce2bLp6l4IlW2ZIjq8MZz
	 zTtmWzbCFnlQAKYRjmpQO4D92ZN61yB/ZiRw3Y9FNbL7H7t5nslfw6a7pmr4wzcTfaGxd
	 EsmAu+UJPUZAWMH029kRJTtJCjcXyTPHMxYbINHbsMn2O00S/b1z6oq6J11a/+K3976Yg
	 kezZBpP6wlRdQHZkMDFAtvtKbpzzPt7ZTTY2nP9K+e0FRuvfgK6STwVsilLncTI0MDvog
	 yGtzhqtD5Oz5V0f6GTcghWQvt+J/JEHqm8NmY/9ZTOAnBhgiWFYkfxQxTHUaBE5KSQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=me2mWZwB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66410606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=me2mWZwB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD4B1F000DB
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798673853;
	bh=L0PDbhvF8qg6hQofqNDLrUnyy2cnXzVC0krtuMuc0J8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=me2mWZwB7wOM0zfUbSGBoJx6xF2Jur+/4IthfwAYcRD7fzB/xz1L14GCDoMu/bfk1
	 f/zJCL2qAl+U9qfb7fK80GMwdKAX2QlR+ozunmvjonCNgKttOJu1kGHfYEHb8ehIEy
	 RsJ7isi9qHhMqsuTV0QdzMHlYQzt193FqeDBd459PaaqVxFuT7rDFhYIL3EPqMgL4h
	 RyX1St/dypUH+PN9GfQKaI+9Z4u2TBvnPQTPiLrvLrQ8O0eXync6vWzkjMdIkPRZUH
	 2aGFeumCh8RCziH3jCOWwouJa8k/C9YAnpKS/3lCpzhDGO3+brKPh/OqFKdXX1b56S
	 2HID2NP0O/T5g==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c5aa85545eso5208021e87.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:37:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFJKLNBx1WZj28+UOXpW7s7MaAVhRXOegNydm2mAmxOZt1ylEHs6SFuEgfhci6/GjdPlFg0KZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvk7diLaQCNT3dnUi6UCFMArz9odK1fWzIRCpesejtaSx/THjS
	od9g1nity6mJHxMJl5rpiuUmi/8Mpe6+8Z0d8eJThjHcU7Ovb9XYXx0IjSVGB13ozt84Jd/T11E
	6ELD4M7UsuD8NR9hADRoAtwzTULroZBw=
X-Received: by 2002:a05:6512:b1d:b0:5c1:4a64:ca27 with SMTP id
 2adb3069b0e04-5c5a3ae5691mr7785291e87.6.1798673851992; Wed, 30 Dec 2026
 15:37:31 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229-realtek_jamtable-v1-1-e99fccc08780@gmail.com>
In-Reply-To: <20261229-realtek_jamtable-v1-1-e99fccc08780@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 31 Dec 2026 00:37:19 +0100
X-Gmail-Original-Message-ID: <CAD++jL=_pbePKdjprSD_V5UrCzgYjNJ9fpASFWrPP2=LEk8gNw@mail.gmail.com>
X-Gm-Features: Aa3M54qDHOiYIVQd6clCCgr0pvSSTuF877Xs_m0IKxvlPXmgjBugTmjsRpzJJZY
Message-ID: <CAD++jL=_pbePKdjprSD_V5UrCzgYjNJ9fpASFWrPP2=LEk8gNw@mail.gmail.com>
Subject: Re: [PATCH net-next] net: dsa: realtek: rtl8365mb: decode jam table
 magic values
To: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Cc: =?UTF-8?Q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
	Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luiz,

On Tue, Dec 29, 2026 at 2:46=E2=80=AFPM Luiz Angelo Daros de Luca
<luizluca@gmail.com> wrote:

> The current RTL8365MB jam table is composed mostly of raw
> register/value pairs lifted from the vendor driver, using magic
> constants with no semantic description.
>
> Replace the hardcoded values with properly named register definitions
> and bitfield masks to encode fields explicitly.
>
> Document potential overlap in TX delay configuration between
> RTL8365MB_EXT_TXC_DLY_REG (jam table) and
> RTL8365MB_EXT_RGMXF_REG[012] (rtl8365mb_ext_config_rgmii()).
>
> Update RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_MASK() to use the newly
> added RTL8365MB_DIGITAL_INTERFACE_SELECT_GMII_[012]_MASK definitions
> instead of shift arithmetic. Return 0x0 for out-of-range interfaces to
> match RTL8365MB_DIGITAL_INTERFACE_SELECT_REG().
>
> No functional change is intended. The values written to hardware remain
> identical to the previous implementation.
>
> Signed-off-by: Luiz Angelo Daros de Luca <luizluca@gmail.com>

Thanks for doing this. It makes the kernel a better place.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
