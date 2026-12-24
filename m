Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798135236;
	b=UXgXhCoepNlhsZICFEjVSUUht1cOlIFOX9pZDtsL0i3fnMz8p6jCGTyCcikKy0ySLL8y
	 MpH2tyEhvYZIlrAaGEoIU6phIsSgjF6Q77Oo9CUNsdk/P791cdxa7JRxgJKBkaMHBNCy9
	 ZOFImTVIvCGRy3Cesqavl3qy0pMXmLJk2CAup8Nk6zh0F+LExSHnTqJ9mQAe8K8MyWWo5
	 ITj/1O+SpB3PXc66BC5/NZADH74ww9sxMuJFKuXtU6jaPJnkcokNRe4N4x+aFaZ6Uk1yW
	 G0CCRTMY5fymcxUhrUTIVdeKJXZXXwfDck987K8wv2hLZ7G0iTWYptP8hrEpR7KnrIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Smubty8gqNKhiJyP45hcLc6geit3m5IOHA33DgXQQGY=;
	b=dkMjJTlTa9JimsHGg9bAbS59UA4210qlaQgFvT7mQwuYUcIlF+7MCzhsW+TH7Nx/Ceji
	 xCaPhH264CZOJvVP/pGV3Q2b2OLnmV8BcApcTmtWsCTaRmHz2VbVcSYEr0wQ/4F3EdMfG
	 0rYPO0j0dsF77KG/YaqnlbDC4y62Qh5yXZfftQU5cxa3VSo6JI1JKRH0GDVDyi6fpK0hK
	 GdPnJTiZbOCfOs0axrbtdynzgfhkZyoFyKmUNY7VBWVb/lsLVFqwoliqx36MW25OBBVBX
	 VIHWe3B+gcpdgwTUQ8r3KbXjGcwiR/sMnXmFPyDc53WM52yGNe85iSHT/J5HilcSlxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1iUGFLM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.69
Received: from mail-ed2-f5.google.com (mail-ed2-f5.google.com [74.125.228.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04EAA606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 18:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04EAA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1iUGFLM
Received: by mail-ed2-f5.google.com with SMTP id 4fb4d7f45d1cf-6c413d32a3cso1301492a12.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 10:00:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798135234; cv=none;
        d=google.com; s=arc-20260327;
        b=qhlzv9NKLAHFhP9ad8u/jGN7l/91/skgbA7y/t3FSJhe0PpZAAsoIsLGADDmQJNWBh
         HJwm18RP30FseMgOSwJSg1XxI9X6+6apb8TTphYK5AS8oWX2V1Q/41T7RcuvYV8Qqegd
         YwS1FNou312QN1wWfqQb3ZQOzAvtUfSUc+nFh1LJGNgXweOuTuGhsWivqRIcEhd/9M7T
         1vf0hszy3WERuYJcfhQEUcXZ/2dVzUBIssb5fQW6WCWnp0ZoNY4PhthP+3+ui+wqgbYu
         7CmQLKa4tMtU2lW6i9uvm0YL1i8KdqYAt4bXwfpclLGX+OmDyIShQ1Rr9YGz908b8kvV
         JFnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Smubty8gqNKhiJyP45hcLc6geit3m5IOHA33DgXQQGY=;
        fh=0YQPWnFZGotxFi/pfbpkKqmJUtUY38FZtJgAN2QZ1XU=;
        b=RDKvAMZWT3PglC2Wa5relCKwrBNInM/k2axfaAPhH55YxJbwVflCXrisKp1vtz1Thy
         L32puSQTJja9IXVz8HHoZAGB4GtN8E6z2WUiJ3GW6cCP5y/6gANV2b2fOWrMWtg9gEUH
         eelmX5FUh/CZpNp8kMf8LCfRVT2PHtNIutnDMbid4+mPY+XGf9zhV5eoO7Cj6k7jkgpm
         5P8HtJR0TgN2LeL/0rK+Ply1l0sX0+gp/nm5fyPzWYQpGfIy0m3W1W98cd304D/QeYqK
         85+V3d2KBF4F6bCZ/xaO8SiyEmXIK7RjpGW536FBQ9eHU4Zx2tEABz9KARrlvI3sREQu
         x+oQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798135234; x=1798740034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Smubty8gqNKhiJyP45hcLc6geit3m5IOHA33DgXQQGY=;
        b=u1iUGFLM/6ScmdfC5C9sD8ANryX9BeXcVfaaI1CgOcRCFvjh1E7PdK349Pchaqfe6Z
         2Q6iHgvEU40W7zleivO+V01KXIoiYTpThYP3upzLJHNd8eRli8qTTNVaIGRhRFKHw07G
         K8cCOWYT9G8SY89R5+zupc0rTwuRO7AbDerSFCnDd5a8o0aid1W1PHYXDkLbgE+YpO9A
         u5iw20KQ1fZYCyYw22KbiLjgntf2WaRi57l1DmfpWbFOoQZScv8UFZ+hPRg9atgVa7zz
         dcLmGkw+05ULuLYA0E3vvc6ddFOOPUqJhPJt1rPbJReQ+xbbq1I5y8tqZ4zYRNXxDEvj
         QFuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798135234; x=1798740034;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Smubty8gqNKhiJyP45hcLc6geit3m5IOHA33DgXQQGY=;
        b=PGDlelM07ES/fPuF/9g/cGZPLA6BLDp/tyP1W4uqN5kLXGebaz3Ez+C1mv9oKQY/7O
         cUskttBE3AaRMkM/nvuGQ0JU9H4rfAULXUAhvy/YiM317Nd6yk6WCsgpfPetpncIbWB6
         1LGSLXJBST8nEgOys0X91qp/JDomTRgFZaZvu9NoUNWTkPVL/99gFtU6xbSx4hVVVX5R
         ZILLwJvsa+JKVkNWC6SCN9s/7qndOZ0toj9ulcobky+ezo6ULZzmo/3eaiW4M6TymufF
         kK/JmekNfQpcSuiawW5kd4UH5W3WtbI37037q48anF+mgsf1pxFsZAy1F//aO/9E7/EY
         iciw==
X-Forwarded-Encrypted: i=1; AL+hErGbugaeIoKZ7fGR+L0S2sWZw0i2KSZZ5tBV2YkSx42lcaBJ6IxLPtgCfbrFAx3CWOzMQ0JxC3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uErxB8wQZTWJvrXOV2spzYcPR6ZB12c83s6/UkTlxph3pS4Ls2h
	CtghUZD3Ari1l+ggV/cZxxkoFAf+4d4iAk34RQS+5c6hzpRhAgT6YYg8fe42v6jhLidTXYnAibn
	plpSNEFgJmOV1X4EY+IuXwu3CiC68W2o=
X-Gm-Gg: AZFdTZe/glp2Pc0NSUsKkJ2tQj44XLOq7evcd9J8TQMwLXi38DIuwMUriOSZARS4yCb
	5TgrRTHqmxNFDdNUgfJAR6dz6h8suxC4G0HrsqxvDGxFc8IKf3Iix2C7B1KAyE//FI5jipwYmz3
	LW9UMraqB4Y0td9goHCG5LalmVHaGpYi4vGHHCOKZW+KzyyTpIK9CROrWyN0R6fWeOg5WoZA6ZL
	vEYwNw/eJvL9iRv/QqWHNzDOKILGW2YGSQ0iKg2IHuPmCTStNK0Dfsaexo8TgrKkOobbVURSgPM
	ZVYC2w4XcPkpS/6OCJ5CO+wxC+aN2L6oMBTu8vIBT1tEgyy4HRPogjVtdAxCsbvnNQhQkwd/IWd
	7grzC/FycKbZnlH3W7l6+bSYI15fzbmjkgRsZerbE/23QQNcFtQxiX8vBAp6/9sX61vxm1bgErP
	D2/SgZ2zWFh6FTLp8iAq4hZZlkfrpGQFhKekHrVvAD162ysEDML2adiA==
X-Received: by 2002:a17:907:3d15:b0:c59:890d:92bb with SMTP id
 a640c23a62f3a-c59ea811a9cmr597112366b.27.1798135234012; Thu, 24 Dec 2026
 10:00:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
 <ay0l+bar8oBmrjYD@GRAPHRT> <CALj3r0gCXHh7z86+ujJrSdc=FuDmJgLgN7CYK05iCuvtiKH-gQ@mail.gmail.com>
 <ay1cwSvy4QuLQ1nA@GRAPHRT>
In-Reply-To: <ay1cwSvy4QuLQ1nA@GRAPHRT>
From: Coia Prant <coiaprant@gmail.com>
Date: Fri, 25 Dec 2026 02:00:23 +0800
X-Gm-Features: Aa3M54r_2uPAYhJ5LJ9BcU2NHP_hyZqWZVgF-PGgtg2hWdsbVfAg0lojJuxJn44
Message-ID: <CALj3r0jWCfPFyHQmS75OVH778a4ovDK4=u0mxjnpuKqPTRGAyw@mail.gmail.com>
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from PM_GENERIC_DOMAINS
To: Marius Dinu <marius@psihoexpert.ro>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, linux-rockchip@lists.infradead.org, 
	netdev@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, 
	Eric Dumazet <edumazet@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Marius Dinu <marius@psihoexpert.ro> =E4=BA=8E2026=E5=B9=B412=E6=9C=8825=E6=
=97=A5=E5=91=A8=E4=BA=94 01:56=E5=86=99=E9=81=93=EF=BC=9A
>
> > Thanks for testing on RK3288.
> >
> > Agreed that RK3288 shouldn't build a driver it can never use. But for t=
his
> > regression fix I'd like to keep the change minimal: just drop the selec=
t,
> > so we don't pull PM_GENERIC_DOMAINS into RK3288 configs.
> >
> > The "don't build PCS_XPCS_ROCKCHIP on RK3288" part needs a conditional
> > select in DWMAC_ROCKCHIP plus a stub for xpcs_rk_create(), and that is =
a
> > separate net-next patch rather than something to fold into the fix.
> >
> > - Coia
>
> RK3288 (and armv7 in general) is practically abandoned. If you don't do i=
t
> now, it will remain like this forever. I hope you reconsider.
> Thank you.
>
> Marius

I hear you, and I don't want this to sit forever either. But net only takes
fixes, so this patch has to stay minimal: it just drops the select and
stops pulling PM_GENERIC_DOMAINS into RK3288 configs. The "don't build
PCS_XPCS_ROCKCHIP on 32-bit Rockchip" cleanup =E2=80=94 conditional select =
in
DWMAC_ROCKCHIP plus an xpcs_rk_create() stub =E2=80=94 is not a regression =
fix and
belongs in net-next.

I'm not pushing that to "someday", though. I'll send the net-next patch as
soon as this fix is picked up, with you Cc'd, doing exactly what you're
asking for: keep PCS_XPCS_ROCKCHIP off RK3288 (e.g. restrict it to
ARM64 || COMPILE_TEST, or gate the select in DWMAC_ROCKCHIP) and add the
stub so DWMAC still builds.

Also note Heiko's point that the real RK3288 breakage is ROCKCHIP_PM_DOMAIN=
S
depending on HAVE_ARM_SMCCC_DISCOVERY; if that becomes
"depends on HAVE_ARM_SMCCC_DISCOVERY if ARM64", RK3288 gets its genpd
provider back and the picture changes. Either way, the "don't build an
RK356x-only driver on RK3288" cleanup is worth doing and I'll do it as the
immediate net-next follow-up.

If you're willing to test that version on your Tinkerboard, that would help
a lot.

- Coia
