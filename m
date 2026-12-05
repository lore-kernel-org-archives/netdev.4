Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796493023;
	b=RTIMEc9yeoZ2Mewxsb909PWWXY8AZ2FFWtYnoODAvkwFfgt0Fg+95wAEfVlgumGku/Fe
	 FnzPW7BWLeGgxQtuY6UHz30pNwx9UJXSNT9cmRwO1tvcPsYBl8LdZDXWojrqOdWecgROA
	 HmVelXz0NWAgIfrk+HXWf3Nw5snWJ+D3rSd6nl2GIHza/uPg/thmyfk9C/hsr3w2S/dQx
	 zn4++VHp/HtIaSi4mGfEo+vWx+GOsDfTOJbWV+TK96mXkLpKjEPpJoJa2MbuIpxwgr1E0
	 gS8wdBisfcXwD33suBgF4zjAIc/oV+R/Uu+iSSj42Fri9Zh3kMr0cJobowduwqB6Ujg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796493023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
	b=cksYHZ4kiGN8VmKAoTsqiPz955ciieyv35Akjj5tKPNDA/F3Kt00VqvfoX9s43q4gHZC
	 6KaTkTwmB/P6eilTn/pYqntNLnT2RsC6MhuNKHHmUKZJp0nf99pvPxbz/ssrxkS1UancQ
	 biQOj1cIu2M39/lbKbTpncSBptNdto1+7VU/vki+221XdUj4xUadeoOhRCWDt8Vm6QZmk
	 Dy8+nWrv+J1mM/izFb/dx+ykJ4dHOq9eA+Eql93WwPZ9X8WjtzxjIOgnhcuMhpzjVbMee
	 vgnUJ6CvToQQSspEcshZjz2u84109/UuhtL0zHTMtNfOWp7xtTWSm1sqq3GiLcA4H3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIFmDG21;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D2D606A332
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69D2D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIFmDG21
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-48ed188ee81so1043754fac.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:50:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796493022; cv=none;
        d=google.com; s=arc-20260327;
        b=mXL1/qAdPak5kfUeB/98D9A8lKc+FX3I7YDvkha2RPidOkZ8EmUeLaT3IXW/16NFZD
         1SaL7igsAGxtlSFSIFkkBfMETB1o6NoRaRJfcisq9n96VPw/cLESvJJiyzXX45CGjKau
         U2zcRqL/UHq2ZZ0garGD5xsZa8U0iRKV56lefyfysMmrm5tmGF16HXaREHbxk075YcHP
         nCiScc3jFvwwtoS8pgataQa97R2I/XWwnj7+lll0PPR0bd5rEuGwjC/e2Cev3U8Yvycv
         J+C67/OCEDVDy0JgTj/N3qa++3F3KIN00hjAWSBxtRK7UyXoS6tQQ7dm8NDuWp6fHB49
         MuXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
        fh=a5oTk1yB8cha2y6kyD9e0eUQz7k0VWXMh1Lx5TpFgAo=;
        b=cWmBk8VmQTgMXZWYnnXrS96GfCVxq/NEV/78Iza5i62S/uh2iwCZhuWHZ0pmLFko6b
         kyTfnSDyjvUQFAsGBzRYsEv8lfz5fh51lpU65eJ0FVV193z4XItTASa/KMapO8//DKP8
         mdoSItaxqPGMfD9dZICU3khkc4ayOiwPcbX0rCxLGoXvaMXlyElRhdM3lZ3zLOCE5m/3
         EyDPWtwmikI9WG7fg8zusfqEI2Lyb9nLLt/1+74jydsEo12rTQUvN8rHvvXmewova2dr
         zijx4X2dSTTe/Aiozm6vmNMzR6EfSj9G2I8+A4rueraZMvCoscQSvV4EEtNNRKfqehGU
         vKjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796493022; x=1797097822; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
        b=VIFmDG21PNiXurKJEMn+A9tMec7w90idm9LMnYan5V0lfsUS/7LwemIlq6/qSx6oiL
         TFCkWBT3rG/Jd9sS66B2uJFGphkBjJz1i9G6ei3JnCmRXkGzdIHRf3ITL8WmZgTNEzfa
         RiBO6TFgXkaDtr0NEFZkOgQXUBIarJh5PkYYsFkVaTZJMBoJf800NnK7h/xjyrGQJj8+
         wSu0d8WkAPol/YVgMb3io57Kl/uabHIF2iwCsj+OAARKtN98SRNTSUNE0cu0Uu41lAzl
         n1zAf22YuE841iAbwiIjOHYGc9kmtBdOr+uhm59LfWKbhgZrIagTkiq/KSN3okk56YpS
         YVDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796493022; x=1797097822;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
        b=t7OhVQ6BAFJDNdzbgG6xAd6pbiT0BgJr9MyPBdNBa3fiQOrTZvWUOfT6+1Ljo5qnJm
         /ibrYrC/4eKgSIpb3FYhBk2pfW59S6VEnoaI9Z8q0Xmr+OKmmm0PeOtiyKgoUCeqNv4s
         P+7xbpoO93kzG0SfRlRxfl+tQYxsowpGwM6wuBouJP8OOvjZi1aCEKtVGh4pegFs2Xlz
         OYDyv5dM7cn9y16bEaBzoxXt+F7lllVdWd6ujB99UMpK1yow+3qFellaa826KlFanjQn
         y+PmyZtvLSCX3fXzNkeakTi3DJFpLPasVcR/JtNHGtHISy4UiIc7lmpQxt62RwtiZZii
         lbPA==
X-Forwarded-Encrypted: i=1; AL+hErEYI2wMsIFcQ0Ff9e6XSb7SGyFuwj4MEJE+25fj7avkJaM0mRON/dxYZkiduDrSKH2GnzJ/gJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqeJL/+Q79KOO5qj3pYVhmWCl198hFNx0Wf8qd0IwnkhYbTZsY
	kcxT9+jJiiE2BF7dlxvsFRonaknr/sHd8lgnAJvnax4BMQYjbkVuwS+/hVTpRR9LlBiaL1qAgAq
	8ciwHErhtVinUREdM/+5Uv4Vcgk9moDQ=
X-Gm-Gg: AZFdTZcfRDa8mZI1Xrt2FMyn394EmpUMAccXKSMcx3WTN6W5Rj4JN6APHHkDMR8FMV6
	875ILaRulxmAIZ/MT4iOU4cXi0tiFy+Q4iJk0OVJvwq5J4/z6MsqXaTO26ofJCMdUnDEozmTQjD
	mmVgZBKsc52GBR0frHtJW3v991ZswLa5x2asKzJBtJ1QkRh1aeNnnIWj6FFNahJT/rJ4WLMsMRh
	Hmj3o4MQPbEwi0ojjPHIbr6thqdVxLoArxZzzaAL7SCs65Y6JEj3D62m1ArEPm9fv77yXnP+piV
	SU9RK9kbHlP0DHqyzPbXqGqlrgYqkh4wbgak4NemJ6mqy+2/nRpdXIhxnUuxAfqF4EFsApkBX0T
	XE8Y5GsGv3tg2SKwfbDcqLa8a+/lq27ptl6qDO9tGEN7VS1zoL9BG7We+K4PJmNC3ucqVyT3ckG
	iZQVHmUIDRnQhaWvIid80HmjwBCvmztCA=
X-Received: by 2002:a05:6870:2f0b:b0:475:e2e9:4f55 with SMTP id
 586e51a60fabf-4e3d6608462mr5076824fac.35.1796493022393; Sat, 05 Dec 2026
 09:50:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205172152.3142989-1-hjf3108@gmail.com> <179649173545.3305.17875935913926139200@kernel.org>
In-Reply-To: <179649173545.3305.17875935913926139200@kernel.org>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 01:49:44 +0800
X-Gm-Features: Aa3M54pB2BYr7vmtbB8baJoJkTWsds9DQJDCrWgye1vOdvfW94gBEOoReYcISyA
Message-ID: <CABOQOSWBFS-gZSFbm0v4CD3k8+sSh=-mYjat+_N_ORWakfvKqg@mail.gmail.com>
Subject: Re: [PATCH net-next 00/13] net: ethernet: mtk_eth_soc: add support
 for RT3883 and related SoCs
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 01:28, <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
Only the first commit is a fix, and is obtained from the github link.
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
Other patches do not seem to affect existing chip support, only the
new RT3883 added here.
