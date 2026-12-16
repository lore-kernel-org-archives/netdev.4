Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797455953;
	b=aRZvdBZS5PE5UV+HJLWvgr6qSUyRc/HOrO/K+AXtVS80NPEXDhBURug90Eivohch/9Ln
	 gLe6KNYrMWAI6W6Cy0J81l+1tbluspHF6eUqtI5xBnXHc1eH1xrJpLXKbrUzzABo5aYz6
	 XhxKs4oa+/WOspjvrPpzf0RV1mKhiFhuzm3lpzKQZtx128TWdfZHjwWKWx24hiwp21eAS
	 JqGkUm/aULrzynPKWIrOkUkUyRwRk1ui+xnH3WfC7scIfs4UdiTiVi6KdflJf/peSdx44
	 4iiS4asjaGkUX6a0rRJs0ixnhWi25qRQA3L3H9vR2zHSYbhEqWBAYxkxiNl7/uzs+5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=12ZvNusMC93H/MG+TpWDDQYbv49bus8BO1hS8Yh3pzE=;
	b=P6cfhSF9jJvIGpJRbKwmiagN6/4NeuqEfan7x0nDHKK2Uqq6rP7XpOsCAFEB81ECU0H8
	 yOaZCj4SaOOTiPbyJdFuBcsjojT2KrcgcOEuAjJv0NlKwmPY/yealX1zHtAULjh4qTpxc
	 DAjIwXnhXFFKkrbcQqi8H0p9fGiwXiEZKNY6zcKLGNjyp/P4KTvLs1QwpERfcDzaRZrhF
	 n4yDFBo4HCly4/i2UNzVA+/9sH4GlsQaQIa4foC0S1pS5wkZRJd1Oe1kbVmBv6wzDQoEN
	 qh4jXSpN0z28Cg7x9eAw4Kqp8bTCelhYIKYmpGNytL8Bzby4oZv1XWyXPgar76azTfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QehOI1R+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9718E606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 21:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9718E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QehOI1R+
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-70b875f6f1fso72631eaf.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:19:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797455951; cv=none;
        d=google.com; s=arc-20260327;
        b=kT8SJQoJpiWtWIimF3G3ot+DgrOhA6eL9uWBuUN+Of6IntEf18/1lYXWuup/fDmtlN
         rwkvmTaEx9sXlgVz/1LWUpKf4BikPqPNvM+HrZcTpJK2P5Xu+G17vSH0LDEZ6evqHMIl
         zzn2Znnsz3xUyrBr/dcjtZJJF2vL4i/2SVT4PGP9C/qRRl7r77UoKiAeAGEMZwNY+lDZ
         Ku8ZpjLYH1qsWXFV0k+pFKYbdF2Pg9danuNaj/kb/XnOTgD6qYKeXSQX5oaKMr8R4DxM
         vHhZH9orJK5W9pv28rOjOvO1wSOKn1qiXRnCOAuXriB+4K+IiIiUSSWLx4qYoaxBxZi5
         Vwsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=12ZvNusMC93H/MG+TpWDDQYbv49bus8BO1hS8Yh3pzE=;
        fh=PD0Yp5p6LOjny80D1OoKCFuFjjPkG0eP5j+1omiI5e8=;
        b=N6T93tQsj8I+4KB2bBbFZuYqDItThLLhulrV8T/q/nh0fMLR0beU7wKVLISzLUDdG8
         kvWbvIl2VRj9LSbb0s/gitG7FHQG6GQjYn+A5WuqdyMAtnJz1I8Uj1h3O5WPige9mkmR
         ZvaQkrPTzn7XH4qHVPH2P+KAn5mHrIuFZIl8ga+slPDI03R2BQx3nTKT7ayu93fz/GBH
         0cmO6SJsFydGYS5IAD4175dnpzim5/xdI6zod8yN+4etEEEMB7zHbEPxlVPEuAdmVYpz
         Y2UNMVeZh7TNr9vTuzzLzCJ3G0pt03ooGo/0s48k/E01AJzLVTO7a6MJIKR0oXFBHs1u
         CvtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455951; x=1798060751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=12ZvNusMC93H/MG+TpWDDQYbv49bus8BO1hS8Yh3pzE=;
        b=QehOI1R+TLgaafX0ghqCjRtXTbudaM9lJc+SmzS9uWzsz33dcuxH50L2HC9YwNS/55
         6aF0dbURomUuhr79s9h45BEp89ph2JygE7pGnUSAj/MezArqclVR8oIWpQhQianUhYGm
         rPElmZ3j38WEMhnHvpitAhIQjvEdDlu5qjPLR3e9dCXqxUq9//ZKwMMiBEQw2lE2Aqwp
         o+VkFQckmv15X9/1Ueg2wvkQXQwiLdx4Hfol1oK3kyl2DMq3Y0ScuizmOZtlQKHubsfT
         Z2fZs+rtDnaUv4Z35hE/41lsghbOxUiSTMljmbhSJYtD68uC1tbSH6RvzqWtYzerauZN
         qYtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455951; x=1798060751;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=12ZvNusMC93H/MG+TpWDDQYbv49bus8BO1hS8Yh3pzE=;
        b=QbSfJ73wB/avt0P6VfkIHX8ehwQ8hSOEAr/I0YJlu8MRmzXSNNk6C4N16YgVOzY4m9
         9WEJ1zjQIi8fJw/okmmNLg2HeeQ9QVqIu6P1JMI8txfGh9Xj8OdPEkN1QOAO9vwBIVvb
         ctb/OicCK1HcFhwsV1vBEu5QMq9MbJ3Ezs3ZRYMHGKp6rcCtTXNWrwVGhu7TDW7ugW7E
         CIQRv0Y/B9VOL23upyBXECsg0STuNSAA0x2LLUuNeoBkZnuRy54X6NgmuHcpBih1Z2uL
         DtGdRE8YsfG8heo6mK/7cVo97yMY7D2OMJb6gsaBRPyiFTU7TvGqFgOjO6IxuzDVjcQ5
         78Bw==
X-Gm-Message-State: AB4q+uH3feBQOR3Dk9wzlTqam+0Y+1DIs4sbzTaQ7LmW9SSVENsTvP5q
	KTM5HM50v35xlriGVl2nnuzfJ56jWozkLgrMCtJAmS9gx8++8U8nJdbre7opJCJsOj6ZCht/6IW
	m5NEFAXbnHVACq0gDYscAPDjJuCKoC4c=
X-Gm-Gg: AZFdTZd5qdYrRyTUH4tvaS4vaoUvpJjK2tKnnnx7esJTUTU+cd4ZO11HTMZZqgDE56Q
	TD/twcEIpBEey7sGAqL2Oo6ERFn7371B3bVyX/pId4/505+x/3CNBkcWZUiEhSaA5Iov8NeaKFS
	SICQ1km/oH2wMSzvvlDLkq+TN7yvNw/3YuW+3SQGVsZ+OmJSfoxX/NjWyR7UYl4FT1DLVaf0II9
	ACXu55BvQQFDWuFfec+mZaa0fd9zFZcmU2KyJCD19PUOmphDgI3AQYGEB1pUg52IxA6u6Fm0CMx
	NvoZg0XOZpurrYI+o9SLh3CTJFEjzIKnwyoyUahaF2VGOsFteK4vgIO/TwIpHRQiZKrAnVBRPiO
	O50hyg54uee+99OUhxze5coriUnGoZLZHqqkmmVUsAL0q9r3yndcjfYNiGb3dNcSclMuUNSSAgs
	ud7n5o+LXPohHJKTo3FOqQODvPGJ1Ab3Niu9ee8BxXdQY7EU8=
X-Received: by 2002:a05:6820:4705:b0:71a:efbe:ef21 with SMTP id
 006d021491bc7-71f5745eccdmr3249128eaf.5.1797455951024; Wed, 16 Dec 2026
 13:19:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216201304.3185090-1-mmyangfl@gmail.com> <20261216201304.3185090-2-mmyangfl@gmail.com>
 <CAL4WiioKT-UONyxQ_656JQnUvwYOhBpu6BuBhz__Vf625z80KQ@mail.gmail.com>
In-Reply-To: <CAL4WiioKT-UONyxQ_656JQnUvwYOhBpu6BuBhz__Vf625z80KQ@mail.gmail.com>
From: David Yang <mmyangfl@gmail.com>
Date: Thu, 17 Dec 2026 05:18:35 +0800
X-Gm-Features: Aa3M54rF5XhoABIZmGNSkL8GpfLc9GmUCirEQ3BffYTFgd0j2aB2kTezxHSaX6M
Message-ID: <CAAXyoMPL1Rg+z3C5n84j+p-b1Av+u78hv84HBw4Box2EZ+nX4Q@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] bng_en: Linearize TX SKB if the fragments
 exceed the max
To: Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, Vikas Gupta <vikas.gupta@broadcom.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Jian Shen <shenjian15@huawei.com>, 
	Jijie Shao <shaojijie@huawei.com>, Rahul Gupta <rahul-rg.gupta@broadcom.com>, 
	Bhargava Marreddy <bhargava.marreddy@broadcom.com>, 
	Ajit Kumar Khaparde <ajit.khaparde@broadcom.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Jason Xing <kerneljasonxing@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 4:33=E2=80=AFAM Eric Dumazet <edumazet@kernel.org> =
wrote:
>
> Le mer. 16 d=C3=A9c. 2026 =C3=A0 21:13, David Yang <mmyangfl@gmail.com> a=
 =C3=A9crit :
> >
> > ndo_features_check is not called for every skb that reaches
> > ndo_start_xmit, and skbs produced by software GSO segmentation are not
> > checked again. An skb with more than TX_MAX_FRAGS fragments gets its BD
> > count silently truncated modulo 32, so the chip consumes fewer
> > descriptors than the driver recorded and the completion accounting
> > diverges.
> >
> > Mirror commit b91e82129400 ("bnxt_en: Linearize TX SKB if the fragments
> > exceed the max"): If skb_shinfo(skb)->nr_frags exceeds what the chip ca=
n
> > support, linearize the SKB and warn once to let the user know. Drop the
> > SG check in ndo_features_check() as xmit will take care of it.
>
> Why ?
>
> Check in ndo_features_check() will avoid a big kmalloc() and use GSO inst=
ead.
>
> Big kmalloc() can fail under memory pressure.

I think your claim only holds for `features &=3D ~NETIF_F_GSO_MASK;`,
not NETIF_F_SG.
