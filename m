Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797014999;
	b=l2/v7Qxx1Dtu5d9E1lgJ7W/paAgpdPgz/KU0/by4gg0M4UaR1747BA0aFzAhsxWX6LiG
	 9TKJjn6DkAN2fw1F3cOTCv0LNsTn6Kxnalh5dcMY/WY6xZhfyok3kiWzh00a6vrAM45no
	 qoh9jN8G3iT5DkUjOcjtOkiQ7KG+9TM64LXJGidu2QDmzhS4kXiySXEghk/DI57BoaC4s
	 Ae3+5m4dOEj5XhbSEvmcyzGYq88I11LkloXHKSbwmDzRmL3dWfS8oruz2r2mRvuYWP6j4
	 Sle7ulwvoAhc4vmOipEjg3MTB2yjoWDCGWYP/oFH5qZTTGJo8MzSPAvkePe11YO4oKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FcKQwjwvP4dL0d0+BaEq2GDnas8Hw+ZwkulsyTBxzCE=;
	b=2YNCOl52WqzBUogV+u8qZq8ADcvS8n58TQw3yTQhgB2cp7jc+2cSiQiZnGruk6PUzLm3
	 RZa70EpuroWxprWlYrkVr0MvAhzw38Jt2aCVeKOzWdUaqLxJb4bzEKq8ULvfLmVew53Be
	 IeI+wasoMI/FSYK/v0hE2IJwMG1SSZecril9MEYbMMH8J06a4ckJ8AdmaIeAsI1FS6ZPA
	 d9/Jldcpy+CX2rxjVoPS3PyJjxWC/bM9LZSSQSw7outEbWaXbR+0YyjfBoRf0XVAew3Tp
	 zUX3QgmzDlQMzdfCKTHGuyi5i+Kwxcse7XcGc9k0t4zuQXsMY3DFL8e59+V2JrW6JEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L/7bR44x";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29088606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29088606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L/7bR44x
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57e47de950fso675961b6e.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:49:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797014998; cv=none;
        d=google.com; s=arc-20260327;
        b=QLZsRpcvZ3yFv/sV8BCl8+4UQNrIFNLn745zpQJKeXZtq4EBdqocRg07UZpaR9OxMn
         l6QNODan3/isIq8ktukkje5RKl6O2drPpzZUJP+haP0tIk0Sw8BwthpcItHl0SkgX2nm
         8psNU2Gz5x4OIjumQKnov2jJYgiz75dv98dHt8Lm8/gpovssbRCzrIWOvzMv8WmufNWa
         bBwoCSuwFoA1PHRntYHZxQ19/KgrS2IYVxEaJeC+hM9gF71Ia19AQfk4oSiHcR3cJJSF
         qHFNh0aqU3Gpp/ZMJ21J1qI4gSTdZeBhdfeGoel/oYsgb66Q408kFM4Keq397xCNnjEA
         ajUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FcKQwjwvP4dL0d0+BaEq2GDnas8Hw+ZwkulsyTBxzCE=;
        fh=AdMaJhdoMFJ06RAdC2EPaeVcPJE7veicKtvppKzzebg=;
        b=NtEmzjfaD4VPXFqUF7LDbcJD70BBp2XxPnIPSnzICzcrsIJUgQm6Wt28JXyh+CtWjm
         W75D2fPNQ7dygtGLBArfeKGzDy56dBxT2Mu8egpswGCHXp0YOMExZzFD1zNOA8qGW2Sg
         GI98LFpvV6ioasox2J+kPbp8Vxae155nDcP+V/Wjk+5OiScm0/A8LFl9vchGWGey3Kfc
         XMI/E9vU+DjuKYWCPw7EC6ohX6quxjjJUXUOA5qeQpBMhsMAxptWy1hVqSnIiB+K8Plj
         93Vi1p54Q3Bd4vgUjbxq+HwvujXnnPn2yyORePPcI3b/4a8lKySxNIE/P/RewYB3YESA
         DfLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014998; x=1797619798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FcKQwjwvP4dL0d0+BaEq2GDnas8Hw+ZwkulsyTBxzCE=;
        b=L/7bR44xEAOYsuh/5+iFVJbKTVZzxD5xdXvfW+IquFXRz6LzIBWhP26v07HK64rpKu
         i3wGq2fKeOzO/q0QDBmLSHTLDjw5hmHVAA52DdccDBxd/GWg63CIvdYO4nH2Z+wo7eBc
         g9WBavi3EM2Xza5GdnmXuFv/jPlxDK75kShPxmnEwekgCjVoSrtTvVGb2gXfV2UPA71Y
         jD+WKNVkguzfqX43gZ39KFOSd1VjO7SZ7bMVQ6KZllYp+HKAaLhGHbxbPYKf9X8wyQy2
         hAwhNuzFAwZLvj02Y3bPsXgROpuBblImpV6JL3BHcpnczB7CNam4dekMYKpgag7zbeGE
         1R3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014998; x=1797619798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FcKQwjwvP4dL0d0+BaEq2GDnas8Hw+ZwkulsyTBxzCE=;
        b=EsWx3+xtOlsGPIdUXumgwmhp/OoXPAUvO6d5bEvZGmO+7r8jWqhmi2A8A/hs8kq69+
         CJsHzBR//tUAt17BrBq7OijlY1OtLOL5Dh6jiicnURe5X7G8H/rG8SgEummLK0p2VxJr
         +M1ZEpLr7UL7js+Qrm//ZYO+05XVUQ9eHeZD8hV5OM777Y/zA2mQr3jg8pUZDSOcVbVk
         OockF0EDELz9MLrov8lXzba8fEuadgloXRzJoaOVKn8li5WrInWjYIPGCLHq765ND20D
         lhOOFBqUpucGWqfxAXRb13XP8/v8YJmrBtfJ3QTGUNgg4TIPZydx3AaJRhGVtlk9HMpD
         TA5g==
X-Gm-Message-State: APuU4Z8MJo+rOiKAkbkkNFanwgP0bTj+haAW7i0DwQnXo/VPhv9NttOG
	qLna7uKw9VW/ahdbclrXmMdaLLjDSU8f9fScVHaQUZz7glSxmyPC6+dFAfeQA8jOS1Eors0XnZf
	kFv/Ox238BMFRMgNcI5uCxIit64QDByB/Ky/S
X-Gm-Gg: AZFdTZepcAoa6pUYm8EWC3nj4uTvwn95XZAwckHIyCnTwN/zHFAKTHYkzRzsDOuVXvO
	0SbyBQ57sHcBPR/TtzOVJbwFPn17Crf1WL2vHTJuQtjI1H0lo+ccfwojlPFVfqIpyj2gQn/A9AB
	nsxX+gQjusMBUSBnwl1ZpNf+n9F8wzGXKB9koOK/bLzl2SH2dGX8dz6SpWGvdpFy01CVS0Fad82
	tlxe70ZmHLuQeBfZJFCF01qgFAdqF6ljE0tcYt+Rxvpgjlz9QAM5tef9LZsNexW15LXjGzmfYSN
	5rZmi5woiO9MVOsdLGZNUrQqw20XC3ZZ1dEa4SPGaHRC5z5LAN48ZTooRKXkPqrxZnAs4qIt/Eb
	CCMAf5uc5mW04ILJaezCZGY/gx9qQ42c/3ADzgcLWESRqj7VclWk2qSgTXmYexmpnNLqLd8hhy+
	fo82d1GTdk78A=
X-Received: by 2002:a05:6808:1b90:b0:57f:4406:a2f1 with SMTP id
 5614622812f47-57fc5e79147mr4061327b6e.6.1797014997929; Fri, 11 Dec 2026
 10:49:57 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210204719.1097647-1-mmyangfl@gmail.com>
In-Reply-To: <20261210204719.1097647-1-mmyangfl@gmail.com>
From: David Yang <mmyangfl@gmail.com>
Date: Sat, 12 Dec 2026 02:49:22 +0800
X-Gm-Features: Aa3M54rfxyYT_amyShDF3m-wvWqFt8YiYluv1uUQz7iR_AIzLYlziDYPvqulaYs
Message-ID: <CAAXyoMMUBMfLpBT+W-_=Rhgg8iZjZQN+BvG=wbiCoFdQzBs69w@mail.gmail.com>
Subject: Re: [PATCH net-next] docs: net: fix claim about ndo_features_check
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:47=E2=80=AFAM David Yang <mmyangfl@gmail.com> wro=
te:
>
> ndo_features_check is not called for every skb that reaches
> ndo_start_xmit. Direct transmitters such as pktgen and netpoll call
> ndo_start_xmit without passing through validate_xmit_skb(), and skbs
> produced by software GSO segmentation are not checked again.
>
> The statement "called for each skb" read as if ndo_start_xmit is
> guaranteed to receive a checked skb. Fix the statement.
>
> Fixes: f7d7d7e2a53c ("docs: net: refresh netdev feature guidance")
> Signed-off-by: David Yang <mmyangfl@gmail.com>
> ---
>  Documentation/networking/netdev-features.rst | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)

Background: https://lore.kernel.org/r/20261211080403.1140438-1-mmyangfl@gma=
il.com
