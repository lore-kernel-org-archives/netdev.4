Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798423227;
	b=Vnd+PmiBwzFinhxwupK+Osgg9oBgnVn2KkNSZMAJCmosfzSMJIXzurvGp0Bmk9PGuPPP
	 fTrB38PBkBwxaAs/yrPi6HePF+JyZc0FFwY5ir9TnNMlJdjdhgDoYokHxDhl1epk7bRF+
	 d+e7HO25ogBKFNnyvT7VqhElpvglQIP3CUQLOMiyQKYi6DBPbX5AiMopSp9ZfeEISsKzY
	 eVE1h6Ai3P/36rD/o6lei0WnY0wU4c+p0wuVo/kMaNsgU3oA19EiSpxkwIVbVui5LJv1v
	 LnF3ep7XqSxFbGLlqdHzBZ3srU5kiKk3mnRddBcEr1fc6jrViWb9BlggEtZQykzlvcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798423227;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RQDK77aW9aEfZUGfXXcJXRV0Zg5jY/CjaUBz5vRZFJU=;
	b=Tvnfl6UWynp176dXO+TQ05wlpcGZS6Svx+N65d16vavrEzIYqhKHR413CfQc/cz2dAlN
	 Rxy+v29b7ChBXmVDRRvjtOgRCT/6s7IRZshp9B1EzeL2309wtCtyfJyY4fnWD5BWxBdgy
	 SYT+IBcphCoDEFRUiGesxicJ04+OqSwcgMuXqEklLfc4mpsFWlgnbF+FqyaLDPAxTj+kV
	 dFfO9dWqhCX72hSCVF1h6igYMYGmO63McvVq49XbRtxFkx6jH2jx92rkd1wcygS5SeXPR
	 sjCp+1CZKTgm7PTQ1Yaq0Q5wImy7w+xFU6Badk2+Y5fiW3kGxi4UCH+O0vyNibH/QKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=fP0Ejvu1;
	arc=none smtp.remote-ip=109.224.244.116
Received: from mail-244116.protonmail.ch (mail-244116.protonmail.ch [109.224.244.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19287606A32A
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 02:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19287606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=fP0Ejvu1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798423222; x=1798682422;
	bh=RQDK77aW9aEfZUGfXXcJXRV0Zg5jY/CjaUBz5vRZFJU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=fP0Ejvu1K5ASipoWODlEHF6ryg31eRZ9udCsIsdFF/rFI52TsMTe6UdgP8e05L6ZU
	 qWMzT1vdyNNwHFDQi9+dFX3FkTe7CYm6NJCXbwTmdrYuIFO+G31SpFB9dcuMcrCbrZ
	 AlO//d8huijRTjq6FyxhzPpUHDPF8cNSUvIHLPyyzRQ0WaWTgBt+N+2h5TPp2ItMs2
	 DI54zA3duIeiX1Kd7OuhYURzjppiZDs/mFmleqA7o0/M3LxEjIPgZcJqBDhb1lzVm3
	 lkiORe6Sx2RO88k3uCMlzUJH35bc+HnjcRe3zHME+ufFXUHUSnGVoC1nO6ncAtc16g
	 tttozm5+HzhrQ==
Date: Mon, 28 Dec 2026 02:00:17 +0000
To: netdev-bot+sinfo@kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: Alexander Aring <alex.aring@gmail.com>, Miquel Raynal <miquel.raynal@bootlin.com>, linux-wpan@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] ieee802154: hwsim: honor LQI when creating a new edge
Message-ID: <P86XhrKFLpAgV_ElqP4uUC8UO-42-DEJObelxNF97sJzJC0i4LtRg-iQ6LTqXZyqOHYJtB5pZcBwG4w0kNBIcYu1sLmDIxWrp5WJgKqeFDA=@proton.me>
In-Reply-To: <179842258512.3287.13618808579255629459@kernel.org>
References: <179842252700.2166497.4448128119785460760@proton.me> <179842258512.3287.13618808579255629459@kernel.org>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: bbc8c3c2b091cf3ed06476c6b42958acb71088f6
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
Content-Transfer-Encoding: quoted-printable

On Monday, December 28th, 2026 at 10:49, netdev-bot+sinfo@kernel.org <netde=
v-bot+sinfo@kernel.org> wrote:

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
>=20

I found this while working on improvements to link emulation in hwsim.

Thanks,
Lee
