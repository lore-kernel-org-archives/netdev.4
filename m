Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796648976;
	b=tthw5zz25HbieJB9o7P1bmChPJjVc5v4IqqvOiWT207z4M56dbb1ATbOS0mNYZS+UVj5
	 usjVVUo6htOL3e/sO9VlgrbbsKeGf/N9TpqcI+qdy5yeBCj2RFrlB+gRQffr6ofrJagCD
	 nv2HmEU77KgF8EIqz36AM99YsSAdQLqdAe5kwLyfz+bnbVZMdgBNl130XqXRh5vAuQ8nB
	 Ecx5xL0S3gkbzs2ICSTl7isFVSqXT4xSw7Kzb7+ifzD20h/9qh0GAQetUtQHmoiONL756
	 xmoqjRRma+ZwvuODO/L+EJQgBy1FCkBsI9C+3i2/PVEXmwxN1mPlnxEIBYdGRVprcyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5IkpUiJczN0b79AhTHltHyMhNiTRY89aHIS5qXYaVu8=;
	b=h51oIRzL/IGkUDYyePUlSQi8pbyNnuB/DmLlrcUoPSChtQWl8rsir2Cgi7rlNwdsPD8w
	 pou3ElDYk7JbytgYzhLWlJh+nfPz2EqXpDRf7yKD3hFerWetHTKoBWUoBHP8459oDDasN
	 iqe9Cs8QQjaZbsA1VIfAKU2J7OwzRxdYme+H4NCVwwOYD46Eh0RG55GMu88y5PI0NZSnR
	 HtA84hqnGSN+/gzutT0Mqg4NxWwGSL8uIn8cNMsmN2bgRziMDYeZul5Nl5ZStZ2U0EYl4
	 BL5Is/g2AHVIL4EL/Jt1M7FKXNOf05z8/nJIxP8pVT88iAyG4KFxvG/OIhCTSszOQeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FjJjmJDn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904EA606A332
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 13:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904EA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FjJjmJDn
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5477837c88.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 05:09:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796648975; cv=none;
        d=google.com; s=arc-20260327;
        b=JJFRYwEURX56KonNd0KMfSatBEYKQkEW8nIkvWztC/I4A15v3BcTNhm/Z0LAEFh2G1
         R9IqToN443R25ZK6LqyLGdZRpQZ4yPmu/fJONw+s1Jie7FodM80NsvFF42PxWG3vmQx7
         /ZtGFDylV1ARKPvchDODULcv+kd+/aN67uQp6VejY578Nr/zm9Hhksgd2r0O6GMTfJOd
         5IeZEUl3zkT5Kt8zGNfPKLkr5NPBGIguP7TukhX8wxDpIfvM6WoSckA5ZjAFtf1g7srF
         8ys/0n5PawpOiJlENMITN+OCqn9kIVr+wtNpti+WSp0faS4xauDOVN2TNFpWoXzMiHXS
         6abw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5IkpUiJczN0b79AhTHltHyMhNiTRY89aHIS5qXYaVu8=;
        fh=PGEpxyT25jiFzNxzm9SMHHiiCmONu5uywK10BA0XFzA=;
        b=ZxVlYDit0RKvVaeIVu/7nLXli6jrpw0yDIWvGLVHyCzYWLKqtaHdO8Nr/gc0H3j/Kb
         tDazn3QSvM1c9hap1BTq6yVi4ec52JFKv53xtaATbnPCDJcFVKAKok7h84dGqq9jUtyi
         O+RKOmeTAm6/NEV6xBqmgQEiH93lfZmfHOsVMCT3wr6K9lxhWeqejbfPa0mRBsNRoXXq
         d2azynm3qPxUzK1XN4S2kvP60A20F2jGSgS/tvltXJLELuixsQDPjNvrcEabc6T6ESj5
         5882Gv9pDHOUqja0JK33z+2C6417V6thwHHOD1D5D65YjgfS208csh/U3a9F/k7MJIji
         Bl8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796648975; x=1797253775; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5IkpUiJczN0b79AhTHltHyMhNiTRY89aHIS5qXYaVu8=;
        b=FjJjmJDnp0n9ykWcNdoohYmMs8N10DfGCvHvdYnuXnaLh7Da2RJ2ezsYSuibzgp2Vz
         RcvhHIJSQaXV31YMVRaI6WQipR6yIhuXm0YRyzmGjQXblUxyxxT6yXcRTjzG7AZotFyT
         FoiAwGUvOtIsFIOf1f7YL6PdMkPmrVlXySsruPrIcsiEh9ZpQb3oZLSh9Cbpxs4UzHXc
         BIHPhwW8KurnSNNr2qpkvnbkLG6NaLfPyB6SU8Hc7U9VgEeqMdmluLI/7cK0N47udl40
         0eoX5QAkjglaoRQ5bkh8bNMLbI9ibvjtB6Rz3a7X7+xpNuw7fENDG3aE38pMXaVHUiMU
         fzlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648975; x=1797253775;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5IkpUiJczN0b79AhTHltHyMhNiTRY89aHIS5qXYaVu8=;
        b=slUPNxAOaaR5Fac78D6ZDJwyp4YGJSUnhYb0IFIEuELJDUzduVHjum2jD3nw1bKquy
         6Pnhgsv7ShH+Z58eOFIDmvml0ZnM3cjDHLOKCMD7ceL12PGfMYCYjPzAHEINv5WwQ9/E
         Cil4pdPHtGLHceVemCwj7968Y+4KyadCCrlI+abS/EXweZzKJmfhb105FLzzHJbW3JQG
         MEvdbKeWTdNNZdgg0qeC80T1zDtgn+aNhDJNh8xJRQn36hExmqrGoPJ74zmiz4sgBfn+
         OoSz7rmBTvZ4lSiXfaF+8tYNv9yWlcXpbCp1Qrt/AfHmR0yF/zxKwZvzDqnB4EYp0kSI
         M8Ag==
X-Forwarded-Encrypted: i=1; AL+hErFBWRgTOVXVCz1daePH3nycSi7BSPRG1NjL26SIV2zzTcHIFQE18PonPF4hWxzgZ3seiA4Adis=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FPmQwpHRke9tW/qQHVVwrp5ASYizTA9yvlcu1S4heGZyVI1cN
	T2sJJNiaIQuCOOZK146NmZF+3KC56iOpkJUtjcABLV2OKejOtzvnE6aXwC/LGF6+gYkS4CJZDAc
	lSQfTn5dyr1IrKNBPQGEzL6Yv2KxtKsCA4Q8O59VR
X-Gm-Gg: AZFdTZcTl4/QX9edKZ+Gy5qTaqDmJKuZSvLuE8lebBk8BpGuTmTJ6RO4PN+2l1lheDg
	gFQ0aYjuk2Coszu92BorTTtjRxgoUCkbmEgIo4WWw8mmYUXV2r/bSRhsduIMrpzkzPoMrlJFMhk
	u+TDJfZrWL5aqAdZ2jjnLKvBYrSXnCRbR8ws2YuBLQVkTw7QzC3BQPqrb4ZZTg+fDBVKjunAWsJ
	Oxj4U6AszqgEP5eqFqQLNakjM6GR6gatI+Sn0wXqNWVZcEwNN+VXonF3THvfJfhbctg4xtYqMh+
	6fwFlwxO3W2NOcMQLz+ORsMgArOUg+5SvNdI2WcxCorW3G8DT4tdt1dRxyF4U4iCOLZQGHC4LKQ
	2jl5dF3snMiPUMZU/FxMugZHv1XITYiKOcgjJvc4kVE9Es04vqyZCZZxk4KdQMH7Se51U9cTdS9
	EIqndt+td9zj2uWYBTc4putQgTRc3k2BKFylp9xP7pF38Uft8M
X-Received: by 2002:a05:701b:20ce:10b0:1b5:e38d:302b with SMTP id
 a92af1059eb24-1b5e38d31d9mr5496459c88.27.1796648974027; Mon, 07 Dec 2026
 05:09:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205054245.2964596-1-shawnq1@163.com>
In-Reply-To: <20261205054245.2964596-1-shawnq1@163.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Mon, 7 Dec 2026 05:09:22 -0800
X-Gm-Features: Aa3M54rRYh4zFkrUCBNNYZg0hloZCueT0d4Zb_Q74RZTGyxSWpJ1KzsXdvWDWoY
Message-ID: <CAAVpQUAHO8L-9JDcbQmyrddsjrtMsbZj8qdKyK1EbNXRB03R1Q@mail.gmail.com>
Subject: Re: [PATCH] net: preserve recvmmsg count after timeout copyout failure
To: Shawn Shao <shawnq1@163.com>
Cc: edumazet@kernel.org, pabeni@redhat.com, willemb@google.com, 
	davem@davemloft.net, kuba@kernel.org, horms@kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 9:43=E2=80=AFPM Shawn Shao <shawnq1@163.com> wrote:
>
>
> __sys_recvmmsg() replaces a positive message count with -EFAULT when it
> cannot copy the remaining timeout back to userspace. The datagrams have
> already been dequeued and copied to userspace at that point, so the error
> hides completed receives from the caller.
>
> Keep the received count when the optional timeout copyout fails.
>
> Tested on x86_64 with QEMU TCG. A read-only timeout mapping receives two
> datagrams and returns 2; writable, PROT_NONE, empty-queue, NULL-timeout,
> and pselect controls pass.
>
> Link: https://gist.github.com/shaos26/d697e44ff0f9bd801f61f2ce00a2dd51
> Fixes: a2e2725541fa ("net: Introduce recvmmsg socket syscall")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
>  net/socket.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/net/socket.c b/net/socket.c
> index 08658a9b8065d..02b7e813c902c 100644
> --- a/net/socket.c
> +++ b/net/socket.c
> @@ -3151,11 +3151,11 @@ int __sys_recvmmsg(int fd, struct mmsghdr __user =
*mmsg,
>         if (datagrams <=3D 0)
>                 return datagrams;
>
> -       if (timeout && put_timespec64(&timeout_sys, timeout))
> -               datagrams =3D -EFAULT;
> -
> -       if (timeout32 && put_old_timespec32(&timeout_sys, timeout32))
> -               datagrams =3D -EFAULT;
> +       /* The datagrams are already consumed; preserve their count on co=
pyout. */
> +       if (timeout)
> +               put_timespec64(&timeout_sys, timeout);
> +       if (timeout32)
> +               put_old_timespec32(&timeout_sys, timeout32);

This changes longstanding uAPI behaviour and leaves timeout
unstable.

pw-bot: rejected
