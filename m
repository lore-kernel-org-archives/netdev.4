Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751557;
	b=OIxtOJ61+/XAcsyt0d16VfuNw2UpVK5zyhNb/Yo48ZHUwFoN4OIuYYYKtAtvem9mcA2F
	 rAFnrBPntYv5Oros59AoQVJWOZk95LHVb4JInPRN+GON0r1mjymIKrqbE67kMhzikEZPT
	 BHP5yg5vUNTmXsLAgfCc1uVseCwbJtGBalGeKekUhgdbd/legoQvz1RNBJLcfOqNNKYSt
	 dOoHm5TqjaP/AtLYNgHQpzMCivmukkz7rbJNYJMsYF8RK5XUbiVwlvh6VULSqq81Ot9GO
	 IFWZYJS0yM4x+OkvdTKD2GfqggGplQCsKdmomTwoo21z9w/DGMXTUxWIv4F6KewpRhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6iBuLFYca84u6tJgNH1SKG3XaFw5E4I3nolArk1ga00=;
	b=jxrdCRG4eeuh1Qq0TPoK4ZFmwx0uDkd81cSUjwLYB1+ekyiWkCfMq3YYYEExngmnVuZi
	 d5R9gTwG6VJuK55OCK6iOaRrGwZiA06IiecyW5ssd5Qf5pDmG12R+m9hCwV32cIR/ub/a
	 DWhY6ryI7xLHuwKhORu4iW2I5soPV4pUBgFAP/+JKEf48JcUjGZHm0AzLi8qWOY/0mHMT
	 SfqpO/78igpu+4vv46LJIiterlXadQ2LgBvuWithZ763CeqUtlYGEwbzRahSQ976JIzmf
	 isZBUfCrS0X6MiWBdkmLjEey6dlYwjk4lMECPPoX6x+411AUoaTqsJ2R+GQZGmwQiIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlnVYemr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A95606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 07:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlnVYemr
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d2817e9cso11570907b3.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 23:25:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751556; cv=none;
        d=google.com; s=arc-20260327;
        b=d9jcGptA0w3rzNf9hogh9My8acPX8+LTFxSsPxhjRcCtaL5m6iIj0RBCxBXhXCXwqP
         N1hjWPLQkL65wwrZvDuuhGYaysoJHAe1o0jM69KC0ZPLjCGV7VKfryENQidZa3Rtpke/
         L/f28XDPP1C2A4qS+5k+O+LhhX2VTyKo1Co5J2vnSiL/Xo2R7CxvLBq7R5afZIClIqAb
         lGN3qLpmmm9Ps7kr4HALoOhV8hdvopB5W9nQ9p7nJ1w5F1XZrw7R/cYsCVFmLiLOoWAV
         8bGmr8NhYFAeJJ1edpzZPev7q+ib4+uDdubtQAC5DU1Ayq2Um+4cnyx8FIPSSzM6AtsT
         KELA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6iBuLFYca84u6tJgNH1SKG3XaFw5E4I3nolArk1ga00=;
        fh=Zx5wadMG/lJLD0FJCmjZnQluwE9a7VB4QZ+AgtZZVMY=;
        b=jUxmaWSLUrsJEMm79QspPD8HvgemERylq279yJ5TArHDQALzMaR3nOo0ua7p7XnKtR
         JJaDMJJUk0ieUgK20Dml5GdjbgowoNhwW1HJttt3yK9uobJyrMlXfgeE443L6pbGzmg6
         zKMeCIhkr7S7pCeRQLyDSQAsY3E09G0Zy5uj9bqht4HKVMzNvmCcI8a7UT0pSxMsFZ43
         cjtaVJE8GmpYSfZz63o9vcn6Dyol9D3KswmV2Dk2g7DRIsGKv+gV3WZcNvA98V2t3W1x
         zAKI35FzYsjY1J+cStGHMZguZC2OrtO+voPtyX1FU3Wx0gQ7rBLThC1RY2ZKNQRHRFHy
         XhyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751556; x=1798356356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6iBuLFYca84u6tJgNH1SKG3XaFw5E4I3nolArk1ga00=;
        b=rlnVYemr3lPqRolBLEwl03xPI6Ucgf7M1Ge0MV8okE6107CqKy4SouOJr3nOuZMtlA
         7z2HM94AAaJurN5NU6hvJlVG9Js6b25er9uFCZ5njVjCgYke1PBGwPF8gMsm7dGzGNcv
         Lk/Z3Ub2tazZRxPSLEkO3mLl3w23UEKyVKSbDibw7I3OyTGbEI3LlqObyeyPn8jlhkBF
         /HZZButetUc6mNTQKyrPAG4o1pLQ+kgfVepvhqD1AoTi8ckpygwrjslUoK01dOnVtlxh
         s5gUTfeR3XtTPUm9CLvqVYgrYUykZp3xP+5a25JjLUdpVC0e9hERxWgDdMG6UFo5ieYa
         KsEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751556; x=1798356356;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6iBuLFYca84u6tJgNH1SKG3XaFw5E4I3nolArk1ga00=;
        b=J2FV4hhC1P8Hb7lcLBCU+WvLxG14HYakoFTfEd+MBygqswvi904IC73p7fkrnxrzbN
         2U/TgCrwp6VvK1I4ifcsgKcTjudbw9bZvoZXd9VZ4DbDQ+yT4Etviz8Qc3P2K0CHHfWD
         gwhJ04Eg3KlurqhAp8U2WRSdZ7W0k3dJ3gRlsWZ3X5jbEqJU5uomeajSVp4Sb+IcTm/c
         34lyAyldo7F61xXIMnqjGhtvDx3wyWFlpuJ7DsWpUNJCdhHmnmy6NFqldSxM9YK+wNTu
         o6j8wKL5tMnIoyMOJ6Diaahypcz3cN48ejkCVfWhlsFapAMWHr5K2pw1PxmVJGfIeUJ0
         tBKQ==
X-Forwarded-Encrypted: i=1; AL+hErH4wGk/bZIHyvGQY3pPCP3oOZ25e+wd5wJFaR1SRsR5fkfvkQKGz5Ns8HkBsfHiraRXU7CbbwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsqWRJgzDZYF2Qz+xez60/EIwAc8PDZSJAtYOs4t/ZvA8a2p59
	sw7zGYVXw4w6p3AXpZo1sEIbTVQgshgMZA4nYgF1/UDBgs4pUzdJ30OvyjD1Y5L5Mzv1zD2w6XI
	I1DcO0If5ysJIfrTm8y7Mw9d1z9m+ZAY=
X-Gm-Gg: AZFdTZcF5RI+TuuiWEWClr1nvzyO8a5F6WGEV1D94895WzHn11O0JMw6PDncaJWrgi4
	9mDM4roexmk8UPoSd9gjdZ18bHO2bQR8+w5dZl4AiPbVpN6tcKqRlGDo436GFY/G0rJTnP8ucnN
	+H7bWshHi6+hQoaKqxDQPYT77sP/SJJ5TKu8ocC/i5sczYrKoLWg7N7W/MuRugPh3FQ7yzGif6v
	iXN0PCDOMFT04PaB4hgcgpxwyWhydPl2VdTooh09ddEzc0aHq1bFnxeco1ZfN/Y8UK9E9h3ufxQ
	Qq/T6gWu7FHqnU21td4dVjp7/XkhGVUMEkuuOhCLsHegvuv17YOVme+eAMQAEoHLTY0zzYeWg6B
	XNHG/whIhNaUlro3HKPCpA5ve7mgwknNshkocuBNayM8qbnYgC6fk4+cwzU8=
X-Received: by 2002:a05:690c:e650:20b0:8b7:b6dd:f77d with SMTP id
 00721157ae682-8b8e327b133mr8283557b3.13.1797751556142; Sat, 19 Dec 2026
 23:25:56 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044738.3926117-1-l1za0.sec@gmail.com> <179765572588.382735.10520326073756202851@kernel.org>
 <CAAwbnpfQzH6Xt2M31xgR9D2fqYTUE4a9yrnUrpwoqj-VorW7+w@mail.gmail.com>
In-Reply-To: <CAAwbnpfQzH6Xt2M31xgR9D2fqYTUE4a9yrnUrpwoqj-VorW7+w@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:25:44 +0800
X-Gm-Features: Aa3M54rhfMT0Fp1f0b7cOVLEg1UpA97dsocNYtuNvrRilESXCWEL6XuHc8gDveI
Message-ID: <CAAwbnpeMNGC8B67=j4xaMrDmHxn1b0s-ja_XRnFrZzh5shtqEQ@mail.gmail.com>
Subject: Re: [PATCH] sctp: include the last complete chunk header in OOTB scan
To: netdev-bot+sinfo@kernel.org
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:17=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 12:48=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wr=
ote:
> >
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> >
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages=
.
> >
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
> > --
> > The evaluation is done by an LLM so it may be wrong, if you think
> > that is the case please reply and explain.
>
> Hi,
>
> The issue was identified by a tool developed by our research group.
> The tool combines static analysis with LLM-based analysis to identify
> potential bugs in Linux kernel drivers.
>
> These issues were identified through analysis only and have not been
> triggered or reproduced at runtime. Therefore, we do not have runtime
> symptoms or corresponding kernel logs to report.
>
> Best regards,
> Haocheng, Yihe

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
