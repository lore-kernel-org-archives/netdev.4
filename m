Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742845;
	b=dXuRzeD5oi20ahym2HW94+AAdtXX6HmNwvG/Kov2NfM9lO4OSbowKBLRqmpUuoyUcV4A
	 YxxP+r+JxtZvpf7nkULxxpu2WVOLkV5/ORQfPKbc7YW9xSflpFdgiQhCP0R2tjeo0OB/1
	 FiP6tOxZ5gCZa2MSwoFLkeouQe4yJAmG3s6WNLkfnlpYjJmwCFSTpPWHhyORUSLjBIBte
	 3MWGdc504FZIOpCT7rQ7avvv13kFohXiR5VfOEHrhl/xxrh1HrNlwfqshNPLBgGZtY5Ui
	 dyx09UAq1iVBY1wAFEa+3qjzkppmb0u6FjsvNGiK3Ky1o9Ls9kdsYjcGsy/qgTntnTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742845;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IaP32PfSgDz9ylP/KYyfLsSSUZF3/opprsyo/VuGFUs=;
	b=V5uxTcwzUQhuqS1NGFVcHmBked+L+X3fJ+ggPgbPPJsPuHajODxxoyey112Y0OLtXZ3s
	 1L+M/v98iy+TA+TlJMGXA+iPG6r/Q9Og3b1c5HybkA7ZhmAUo3+9wvX/n7MugWTh5NLSB
	 2f8u/UK90EnTVip13wL1MvNK9FYNYrW7pOQeUNPvX9F7AvESIso4Bnpxn+mnLilr5woU/
	 7OyCd5aKua1tw6xjuJadJil/s285dExWjkvMwTTzB4kNa1Z4yoC98cRvrRl/l+I8NSiX6
	 X0Mtr5yuVSHwUeW2pOvSNVUCAkf3d1L4aI5ZnJ10Rx76fy4IDxbsLuntpkKXTFIE0kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbR4LGVn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ACDE606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbR4LGVn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4864D1F0092B
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742845;
	bh=IaP32PfSgDz9ylP/KYyfLsSSUZF3/opprsyo/VuGFUs=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=KbR4LGVn+hLcpum7v4/8F5iDSVrNzB2H2xGVyyVVEdMYKtqOgmWy+6I5eN0ckmnqF
	 GaUeWuyKfF+vNplzpOAqN94o9fsrk6YFR1I6exOsCQwGWeqa9oIgBZkdDsL+bph2gn
	 2yzAJE7RMfpArRSAQQJGh8EIpDp9icnCb1+gOWiDc9WhD8kXJb80Hs+qiqRuXEzfFz
	 fLG4lWQsKf57634M1QmE0aqfySTJ4xXs8AeTUtg5qe+ZCtpvVichBxUsf+fTpgiHK/
	 TwHjqimQgnju5ex8m3JebQ9/5zRHQ6pnNTO626d5fiyZ/WTE00CM0jy4JthuQ7kLaI
	 a4z+fSEg4+47g==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b02c6ae58cso17562881fa.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 07:14:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEqKzWO/qD9rZDmA/v4OKO2fQRIC2yh5+ADnUziLaRl7sgVseaNrAiLl3D9Tc7ZnyeKLcHMJtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHajoF3fww0jWOgV4+uufo2UOJtS/BIOWXVCaUMUqTWPJYNRklZ
	nHHuEszoMVqKuH/HqnG3AWVTglGgacKnhqUcFYAYM+fiENB47LA6GoSv3mrXygU6qOUUGbfkx9Z
	7MrmUAqtws/VAWu2e4MUKwN85bAqphe4=
X-Received: by 2002:a05:651c:a141:b0:3ae:68:d077 with SMTP id
 38308e7fff4ca-3b0044ab19amr34912761fa.18.1796742843734; Tue, 08 Dec 2026
 07:14:03 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208145747.2358314-1-wens@kernel.org> <179674212184.3307.15019107237852753577@kernel.org>
In-Reply-To: <179674212184.3307.15019107237852753577@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Wed, 9 Dec 2026 00:13:50 +0900
X-Gmail-Original-Message-ID: <CAGb2v65q=_ox9JjMd==KRHxQDrbUkGG=HR+J+GWR0X-veda3Lw@mail.gmail.com>
X-Gm-Features: Aa3M54oo82V_Wrr63e3vP_1tZE4C54Ns09o7yrpYWRTDxCnNKN7_VoNMYK-_KGw
Message-ID: <CAGb2v65q=_ox9JjMd==KRHxQDrbUkGG=HR+J+GWR0X-veda3Lw@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: update dev->mtu before reopening
 interface on MTU change
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	Christian Marangi <ansuelsmth@gmail.com>, Arun Iyengar <aiyengar1990@gmail.com>, 
	James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:02=E2=80=AFAM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

This issue was discovered during a code audit by my coding agent
(Antigravity) while researching jumbo frame support for
normal-descriptor stmmac cores (Rockchip RK3328 DWMAC1000 and Allwinner
dwmac-sun8i), and then verified on hardware. When raising the MTU above
1500 on a running interface, stmmac_core_init() inside __stmmac_open()
still observed the old dev->mtu value and did not enable the MAC jumbo
frame control bits (e.g. GMAC_CONTROL_2K / GMAC_CONTROL_JE on
DWMAC1000) until the interface was manually brought down and back up.

Note that James Hilliard previously addressed this as part of a much
more substantial net-next rework to retain DMA resources across MTU
changes [1]; this patch is a minimal standalone fix targeting net.

[1] https://lore.kernel.org/r/20260927-submit-stmmac-reset-fixes-v1-v5-19-f=
eec6c14dd06@gmail.com

Thanks,
ChenYu

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
