Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797886829;
	b=gwgYU3M8NX5b2hCvpXd5nVYTaEpTbiFMxltudwKBGoRu0rJ6Ypy5D58vcg8cfaENML/9
	 Mk8Mrh+m+SHzuQsMorOwEMBMeRarWjoWDL3lLcbkRyes9/FberSAHLYOTn26kCilYTyY2
	 WN6dhSZHmLI82nvFqBetN6tcm8QgTK08zeiUsaeLlgXZfx0z+/jbG/5N5PgYCQP+CK/BD
	 zcRxnLME3RGzmiqnVj2a6WLDsUGM1dSbzDx3NG09LLeiEwwU0rUau7NU07PwBipYvz4AK
	 z7ZQGLI9IkvkFnhz0yOdG2pwUQybsPwCnFj2QHIcrNDxqewYZEsHY4+9mu3lSohdFlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Vf3HIhu9e8F1OSpdqgbyNy5Bf3uIv8FXhG3tOrnjyak=;
	b=leM+3m2GxMdhGLNapC5h4hyC3eO/iaGyyskJgPFuW1XZM22fs8x+AEky+OEuCvOBCSA7
	 gBqwRSGV50+szrMwi9g8UM3y9+KeVPo7UfVv1yAZ+umu0VZgomOCEjcGtYH9aWWte+zoU
	 lKJf47S7uuzXjgpDGbao3ABejRgPuSZtBjoUjybdQ5G3Ke+dVa/nlmVTGfaplP14RHWZd
	 H2uCS2TO78bcX2w+COtSllmC4knhIGcuckyTppSHyOovftnQjnKHyGhEKvc400fUN2/m0
	 RxgaWrWgAft5L6hamumbn1IOY97KT5U5ccGeJqgFUtbO5bm3ZGrpIoaxJ+Zr4gnCbQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXeAA7R8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8ED606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 21:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C8ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXeAA7R8
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso86530a12.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 13:00:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797886827; cv=none;
        d=google.com; s=arc-20260327;
        b=i/ZHpA+gtZyNTDMREtKoWUO7V6PnanLZBS0vUVo7wYqMTOVV4mIyff4vVWfFs/Ge13
         QbomtO4RCuC4abThl/IWyd1LXMczvlz01dPT6TOn4GWkIwBG6LXv9oY/61kz1KxGckAa
         IdhV5Ei+cEi6oBQcv59MrUkWfKQdplsDT3CMvzpZdCYK/t0zkok1Vdsizuz8ByciUeYj
         lxpoiK7smEPopgOEg60xwFAvo8zYhZdG54Qm80G3oDj0Pu0rM+m/Gq7oARAbGsSWqK+M
         mRH7aOPisJ8mq/3nFyL8bxKEVkEZBuGQJHvBM+iRPaHs10wO35gPgnPo65u1rjMary5f
         59SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Vf3HIhu9e8F1OSpdqgbyNy5Bf3uIv8FXhG3tOrnjyak=;
        fh=3JeTQgb11k+qBSFXuP2QBWxAOhqrkVv5lv4p/Wu9juc=;
        b=gdJyk4ah7s1CnZb4FRFheIYw5K06A+ijY+KATbk882tFvp0OyQn4HWUf0ziooBy9+K
         lOQQKGwRC/+IuIKnQ8Yifh1uvXX/XtvLFhLs0rPul/c0nZcn4R+JybYLWcKfIE1jJg72
         OMw0zkm2nFKC1MBfc45YoSlegOQHzKoKkANg3TXLceyFgX8vDrzKJf6Gw1hTjURTZrFu
         hbbyYztK1a5nlBsMurC5SV9XDsCgpHG0uHD2Cp2hS4MyRzzK4FXthmYRV3oY5FGald9V
         8dBHzFVF+/Oh0LzpWAEXW9LxyGDLEIyAokxzpesbPLnUthbPcqbm9EwgDFXpgjC76l0j
         Jn9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797886827; x=1798491627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vf3HIhu9e8F1OSpdqgbyNy5Bf3uIv8FXhG3tOrnjyak=;
        b=vXeAA7R8SKFBiQgEcbgMAjJpQlb+tz0IRobcEOUcFLHVQa/Ne2XPC4gPEVRftdjVwk
         L9K6ZyE1Zrx1/RUsmjhfD6PaBgO7w1PXWyjXBOctbmfSbqTwpJQcUgjXiyIQGEO9ZBLa
         vrmX434McNthwhDCLEPTf/IUsGVolAMa8iKipAhlP2ybA5s+vv7IIoDjnyGtY4Q6cb5j
         +8wEjF++h99kfkVoclUXtXLCVY9lJ6VB2yq9ZaiWRCXUizHm8LYiwhDFe+HaGiWFPjgn
         1dLwL6qQphxl5yT57ELuiWYyiL1NLYGOzHwLU+xJ8nDEBMGTO+YhWkHD1+0mBsZju3GB
         +2PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797886827; x=1798491627;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vf3HIhu9e8F1OSpdqgbyNy5Bf3uIv8FXhG3tOrnjyak=;
        b=pkJVCsdwHLZofPoS9m6RK1lmPqrTYjB1Y2AlDzTc0ShKqTWxq76C+5PDvGwpEbmGLA
         6xG2YBhD54tbeTVBMy8XN0VJCDMj3BAHIr0NeVsOOkm6IS+h6oJ1UyYa5OQPAsyde7Nd
         fYnnYPI9o2YQ3N46pGZseddhY0mN8Ya+Uajt4cUDFxlgJUsDrYq9nyIryl8TAQ5SNikV
         9+9Fb7NHWLtWOPHwEVpSq/r6HPUORM0nAZK7EggAu2/a1F9onU5oxSBRNkUoyoj9N5VH
         2/KaLl8LWzyWcIKp916WWLQyoC4gj/X802bwYPTWVEBHpcUN99H+w48wX1h8YtUnoLm5
         6Onw==
X-Forwarded-Encrypted: i=1; AL+hErG91hOqdmz2QkBWz5Q7cINJMpoUJm5tHKBH/2RTBLZYnptILj+5LrgyfIZqcIUBWFbAQkqKJsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0eDMbEiisYFF22sHFsNLrNdzWbIWZF/UJu1SsKxpHRT658AH8
	h/GQaR0i2iSjUb87ZgvMBac9hRu6cMCki3fIN9anWCVv3ZRX89qtyugrxKE1M2qO+qWBjJQA9vK
	WRy6ZjruTjtajpOkVN8GcQPqEiem7bbg=
X-Gm-Gg: AZFdTZcRu7Wrt1y7alsMd8yUiptLMUPoGOpnS7QpNY9FzAz7/yFGjq5NVMFj2b5MrMh
	JNl+gxcs4iTQtzDyK/V/dbbylHiJzkINd1K60yCIOxcoxVzJhcD1wN+zs5V8eCM6rQZUS3uZojX
	5H9C82p8p5/NUyjTETyIE43BALUdVlv7SLa8ofJoD5QUEK6LT3TC7GufqUbG9UnntraK4sinIw5
	sQo6r0KMmXAjFQtgbhgGvmYGHq+hwcSwICMDje9FiKoir7wuGNIkzch+3rttpI+sYTd/UA/YtsM
	OuqN52b+0JI2sm28UqS5CKv8qbxe+Bg9bDRQOalWuH6zXgCBkVZ3ZW2IZJ9mawzMz6nMXb7iEeL
	8cqyro0RCeZF09xuX+QcUzQZ8mUnEZhYNV8ql8pm/VG5b3zsQmtNAyexZGDwdvKSe1zLgkznSvD
	XQeZsUO9uOgbGqQmBFAugPiLyndAPYVWaS3gs9Cl4=
X-Received: by 2002:a05:6402:cd89:10b0:6ca:e1c7:2d46 with SMTP id
 4fb4d7f45d1cf-6ce613e3245mr3061096a12.3.1797886827403; Mon, 21 Dec 2026
 13:00:27 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217194500.1004935-1-matthewmckeever767@gmail.com> <179788333568.3133.10360915352910642841@kernel.org>
In-Reply-To: <179788333568.3133.10360915352910642841@kernel.org>
From: Matt McKeever <matthewmckeever767@gmail.com>
Date: Mon, 21 Dec 2026 15:59:50 -0500
X-Gm-Features: Aa3M54pjCB3_EyPHGJZJP09U5j6nbUZC-xAZWobGWfBMkeXu8JzGnVghT2eGGcU
Message-ID: <CAHemDTs4e=6mdJuUb1CtnDwr_L7jr6sTi1-cVt=YUXcJf9hWnA@mail.gmail.com>
Subject: Re: [PATCH mptcp-net] mptcp: diag: do not dump a released subflow context
To: netdev-bot+sashiko@kernel.org
Cc: matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, dcaratti@redhat.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 3:02=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
> Could the re-check test which ULP is attached instead of only testing for
> NULL? One option is to compare inet_csk(sk)->icsk_ulp_ops->get_info with
> subflow_get_info. Another is to also require sk_is_mptcp(sk), since
> subflow_ulp_fallback() clears is_mptcp.

I don't think the fallback case is reachable from diag: the child stays
locked from sk_clone_lock() until tcp_child_process(), and
inet_sk_diag_fill() goes through tcp_get_info() (lock_sock_fast())
before tcp_diag_get_aux() reads icsk_ulp_ops, so the dump only sees the
ops after the fallback has reset them. I also could not trigger it with
delays added on both sides.

However, the stricter check is cheap and does not depend on that, so I will
send a v2 comparing get_info as suggested.

pw-bot: cr
