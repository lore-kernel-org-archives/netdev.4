Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632672;
	b=PWQUcVBoqtGVZsGyli40IA8IS7tPyAJEru7hKSwQRcJDDBAAzpwThQASbdvdYUvVTgxh
	 ZApnOD7Q4E9YA7NF3/SrBptrBW9TBUYai+p85cRmYTKN3xmhc4awIH1VOdhCFgd84JUvG
	 LKl9aOswQV8vfuzWgqBpQ0LJ7i0UMsq/khX2A38Lww9ZHsr74OFJLQ2t/QMiUnSHZjvdi
	 OUFQz1f8+SoX0+S7R5l7+gq2kFZGPh25cYvAlGCndaFJ0y9aLV1ojFoMc25fR6KaZTNhp
	 d/TBuOevGi6LnJyruO51mcimD4Sz//3wnWqohhLNWuIfc3tz4QkFPSr7oUGuCmadOuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
	b=A2dgnadBizylOee7pBPiHZlSDSSQCATkAkQlNcZEL2UKsm2wEwk0WHXWyKs9vKM7g3Ek
	 wwX64GR4h06oe2UybukMGA6IVSptCPhBxbNEoxpeHuNjnBVFNzn2mlTWtNHV0O8J5t0VX
	 F7hC1K5KWafMhEVxJDrZEwdCECNUI5a2rGC9U+TFNV4+hPb1q1yU6K4vzGUJ+Mlw4Sy50
	 SQe4COQG4xdCYp8YxXulsS++/oBMpBisWRxAerfbbr9K+GjRPCbpNZZsGSEK9crqCWBwE
	 SnE1pGNrHoXCKxb2gnQxy/SW/3sCqW1kj5aI1BiFoy/raT697in6daE3RB/j2dzwYCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggAkeaa1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EDE606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 22:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EDE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggAkeaa1
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71dfb31eea0so302296eaf.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 14:24:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632671; cv=none;
        d=google.com; s=arc-20260327;
        b=OVpm9E2goWN7ONS6xg0GWiz37Q1pSVgo/DrEJiv0mLn+bV5ahxwKkkvgZV04Yjhop3
         n+ev2EobJ5BgVtyS2ueppyEbMSj8TGZBTcMv+xlv7V091KH+mlRZZ/bJ8BIsbQh04RgS
         4A4+rkfRhFLwoSqtCgbte9PQNpGhXtktDMP3wRkYadYAjlS5IDWN04fr6hSM5OSka355
         +Xu5rEV2KqJyrCedvJT/Q21WGeHwCFOtnkY/YvuYVsCRZeu47qcoLtQzZC7+mGE6eAXl
         fSCyjZGj0HAJr/tCKpuFSiIkcTwPh5twdh+Hue4olTLwBrG2EKMWs5+lJnAMSeqXqvCj
         c7zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
        fh=D6ibOXjvsh5EkbhIm1nImi8zJ6noSn2J9EJzoFVVjuY=;
        b=ed7rTvXQrk8zCGK1qsTYPIzXhPNL3v97J7zfZ6UUSGvl+xQ/YNKzdB0XCqO14Vd4UC
         iIm0rO6JgwiE5IZTaOCZbfq4q5OQIZQpEvi8JBZ4hLm8ib4VugBHKzq6SZbK3CtlXkdH
         MoLSMeRZtqjSuotJ+NSzXjGkyW2Uhf7yQqgJ6bstkQ7CDcrh0GveNVGVE5qhatvdVCpl
         jYS7AQqv0Z2FT2tUTaAjX4aPc4lf8PmboyDu5d2mXpg0QkfOp7RHSu5EWKoQYGFMxJA0
         h3lyJZx6qxfZv9WhLjQH8QsuwH7DPEzbcwUK0fB9lhLUD/EbV6RVF+IRD5Hrjgc1vAmN
         rE9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632671; x=1798237471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
        b=ggAkeaa1l6Ae64UzBaMGcm3ap2BzdSz9IO0Fb4g2cAMg8pTcJ1U3fUENO+QKYP/wuR
         S7B6Jh1vugPTmyD7anUDCoQXc/VyrPsgL6APuX7MWDng1JRh00xEzz9uOlu0XAwyKC5a
         /w+9idzQpomPYNOpDGO0yIY3Wg72NrMCYUAWMFlVG50hxolYIn1gA9u916OJz0fYT9TG
         MJUAvGJ+8trtK2Io549WPnh0wbQTDUqXAB5n2ZJMFn2FyCsofYv9tCI1k9d6F7VMPyOn
         OU9MtqEqRec2m18RjHF/t9n8Z5ljKJF0Vo/0GDuQkc07oMzkILUsy9PElaFV2zNl4jMv
         VkXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632671; x=1798237471;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
        b=ZCoIWoFRhlGu3177+gpHdzNqzuuEllsXF6iWp1iNrg4IySaEu13+tLoEJVwZZcrbMI
         YrySUy3miS1nj5Ima5xb8PzW9074KZIOnxYOjn13vXuq1TUHMFi+ECUuIhm4S3gBqLrE
         r4pIXvPAQFkA684B/uUXZbuZaxGtIVoneqJiqy8vgIocgvjRtRBRj+B/o1Gl1AHV9y69
         yaO7SO2Mgy8widkyN76Iqw+1h7FYwatl/kKSiAz0tVJ1RvRLaaxJSm6t5FvV0t5RhxET
         0gxOQYwiRV9dOmptwH4O0I32yVN/o2BPuN1P1CLKcnjr6QOWq2pOoslUboUV0KtTJ/6f
         6Wvw==
X-Forwarded-Encrypted: i=1; AL+hErHIjBaLQWbVomWddwkRckJXCzTApY9Z/6Omo3092EPyNIfSV0lRjxp1OQICzfoaQNwgTBFsm7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOc1peL38YFdQcX5nK/Bt+/HSIZKJTUCQyI62OhK+0Zak4l6HL
	eLQpygK8nLQv4XQDuJRl7y9Ofs69Tj4wLQIZ8m2jOzGBaRdRbD6sAwT4UE7y3DwwHc6JK5oM5NZ
	9kR1VbnrRCaf5WhYOMSyKC3oWHqB1Dig=
X-Gm-Gg: AZFdTZdKOBPy5lDiNjK18IK/3cZ6TySGlWpfGe/h/90s6IB3+qCoG7MPKKXGmuvvqKO
	eYWiEK9R9boVO1dvp5Pu903zloXCkqj4r0ehgc0GBIo/gFluzb3Vuv7QdEw/bGTxqbx4xcA6TQa
	IpiFPOUqQDIBK5CC9D/izl0Lv0/vs4w0481xzj/XsBuDUNvrplFcf3MfWKgLqDRHdUEZ8xXN4MT
	sVr9WADpg3N82Ka8vr+vudfsTMkBDPKLOeuyIpbNClDMFsLVvRJhV8hY79l22U0Y+lnYiGN6VOt
	AGMUvMxgBKS4P/lYKCjrqFYRAJDOGhJu5ut+kA7zsU4+OTXbpKIwrlpGctx1kSjN2y4uQHLH1vo
	ztA28G1V9k0ToXIRCqd5ASXX9SDR+qmsSQBvx50xYVog6B/mvOS2SCOzYhIZTpzRK2lqRMhhQIg
	==
X-Received: by 2002:a05:6808:1a0d:b0:580:be1f:2812 with SMTP id
 5614622812f47-5853b40bd2amr234929b6e.0.1797632670847; Fri, 18 Dec 2026
 14:24:30 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
In-Reply-To: <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:24:18 -0300
X-Gm-Features: Aa3M54qVUkiIefgfVfoi90Dd1kXct0ulVmDJyYB4UqXsbVjyy74o9ZQQDo4PdMA
Message-ID: <CAGSyskWXpoKzAR_cSixf2yeGY+mrEgB_JV-qb+c9JqKJ7wvSag@mail.gmail.com>
Subject: Re: [PATCH net-next v3 3/4] docs: netconsole: document console_name
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de, 
	printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:44=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Say that each target has a console of its own, called netcons_<index>,
> and list console_name in the target parameter table as the way to find
> the console of a target.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
