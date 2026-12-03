Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796331382;
	b=HdcYz4Amc9RvqjpHYqflioiMGHFAbXP7GbuMgqP+HKM76FDhE1LtZwigxE68g0wfONwB
	 rzdW3CVOm2/B4jE9zQm10bu2Ooh9Ku8ofvDtlPRgA3w153uh4GOo3+0+fci8IfLKGMs9b
	 q0se+oMWxNYbKyisuneUzhN118Yf8a6p8eUimlwRMGSI3mhK5Kb8GRjS/vSh9Cl65sIAC
	 6h1+aW5x6jOdfpzPvAtoLKCm2MWiMugAuBUupGHLxk5zM9bu5ParZ1B/R7aK4x1XS/3Xk
	 7Jn0jouGxH/i34RENlv1oJcDC4qHqylqtDAmlvrqaRXF1pUkS01Stwo1c9qi4GxCbFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mBl1P4rbaK6WtsZkdG6IRHox3KvklUj326839qjZdxk=;
	b=NU2//z+G2ZAa/+6nNOrY9MLRc5we+4NEyAwlvoQmUsvuvnh2CEnW1HLcQ2lw3r3NsDt4
	 L+dgrpoub/9xWCmk89hIjBgh62VPwoZvWGECO8ithjzRWJOwc1SnPOFnnI2/ZkCtoCfPJ
	 oUnDK5a1ljiJcsxMJxXqq0wMwOrFWpyBcCGBmgkkGF33iU9P+v9DbbWGd7e1w7aSllF0D
	 4jqfMr+leFxK5OCmpbi9seVO1chv3PUMGz0T1rQjpMFGCozSYwl0Lh5yO9Y9uwkiDLpyK
	 me+lLYE3FKDs9NLr8w8fgFPon3Nc3EKCASY7xCY5ODNHdn1EcnGc6+Bp1P5ET4UgO1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RMXXmmTn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A258F606A335
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 20:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A258F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RMXXmmTn
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-150ef97e790so382c88.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 12:56:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796331381; cv=none;
        d=google.com; s=arc-20260327;
        b=P7rkQ8BAiYTK0rLrfGtBas7BaqXbP87wzC3GIj1sJiO2XpSeZOADJu7vZcS13rTGUF
         E809+AJLq56dYQtZQloz8fjekcxRoA7cFmaUkHJvlP6KcxEdIoxqD/mdkqg72JtbhPYP
         mbHCod3hjwJArA5yns5GsoZovJLkmRRTfkaW3p6ysXgeorohdIfl6ew9JS+DtahkTO+F
         TWuGxmjKAy7/ZCXZz73G0LnbNvcGWU/5gY7WiI4JV36bttLbnCTYnVGrAf2onegUp8bU
         jQ0dXC3h/j2pAstF0X/qC9l6SRtEevk6pM8lDe0B2HG2RjFrLZXZKbY/HXoKJ4kd4gmC
         jcAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mBl1P4rbaK6WtsZkdG6IRHox3KvklUj326839qjZdxk=;
        fh=i2EdlMYEjLlzsIit7it0Q9bYWJCv7Ob4OmA81sgy5EE=;
        b=CE1WnctT7iqxE5qmZdlTgEhXylvVe7fiIVNMAXzWJImWbsIWdrllwgoNkwDnLYUWZv
         5Nf9xSwUT1VeV1HGLOwsevbqP+gdhrjMlqcGHI1CXAG8hoECKRJY/qvVOlmd3u3D+yUu
         TGR3lFmvD/qZkMJY2W2xfBs8LYFz1cVe2K6rxjbGE+8A9qiRtPx4ugZSWkMDkDhumbbx
         HXGBTHd7l4XWBPNsjpRpAaTJ1Dl2DVzoQlx3zlxqeZY/SV8ih+Z39DsLpsKl4KGF1YUz
         PlA8QtMZYewIwze1N5BcCRryVcS7ZsRD/inNMBYM4HAGdhU5olZtQtbaawWJgA7b++/r
         bjnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796331381; x=1796936181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mBl1P4rbaK6WtsZkdG6IRHox3KvklUj326839qjZdxk=;
        b=RMXXmmTnClcloGvc7NrJn0+OIQMOo8e1wbUED8vLoUjgPYdFKxeDabucSLWlP+MT3a
         zqjNShNVR+85WNjNs1NAVa5ewmsGcyKLY+Q2sKaAdFKCGgf3Vw4taPs1VNEDoH+LnWNS
         35QbWWKcYWnP0xWIjam4mmvG6u+9WHSjNcx2BGo5t8HIudWcorInpozzrnu+9DQUhU+T
         tkVwfXAOL4SRDaE9KLNKgk/eL5x0Nzh3QaM8ro0NHhgnmWvPICpkRKl+1suqfzYP0GxR
         Th4pAtzPdRJkYWdBLKcxe+v7CA2m6ZDjm0iVa9FBsnY3wymLAJCCBSzIZzgyUxyvClAM
         w+kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796331381; x=1796936181;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mBl1P4rbaK6WtsZkdG6IRHox3KvklUj326839qjZdxk=;
        b=TlPy4a/HngZYm+ALdd1qRK2EscBmEisc0tl5gUZw0aRTL0z5yHvNBZtGfV3Gm+ApAq
         dStnDSIKy/YxHrYg0I8u5AisUiOhzHHNFkRMMg1wdcGzMlLisx0Uhr82W8UEa1Av4vu6
         uBfwX8m4M3IVOmhzNoijkTJ6J4tPC/yqovf5crkfd3MDX9v9d3QJpdBpLT914QNde5R4
         pp4M2StRDZQ3oOwK+C/zssL1bZ2odMPi6qGZYZFglN4gCt7+TNxPSm93ESVjK3xN28gv
         tSP7/sBM/9UltK69a1yDyYNIW7ZIt//i+PAwb/YHDYi8ijZFYj6TKrD9Fv/qXkADKJW2
         I61A==
X-Gm-Message-State: APuU4Z/J4pZPHiAKgMTA1P9DBMJdU5Pm1e/xrs64aAIopNQGzJQszNDK
	G0sB364iKw8+SSo0dQsBWqb636EP/OMV1SJxpGIz1lrkYP21uXl+rDXvJRxMnrlk2q4DLaA/3QI
	iqUoyJnfCkjIFyox0mezHIO1tu1J348miqK8jwkm6
X-Gm-Gg: AZFdTZf6PmSuz0o9gkwCHw95Xl6QxDleQzvxvkfMrt2dcRj/nKdBmWr8ehYl4P3xwH0
	orkUxqdD7pckkVVKoKgz85sBAXPeX3ZFaZLOaXOYAiSvOy7dugNg3B3pXmFI0o54exEacxTlTZQ
	R7TnpaTMzBKt0Js39yMzQ5eTjAiTrFEJoShBKKjnuU9cvGYRNxGdHUvW5XtXvwQKiEwAlN7isR9
	IgNXOLUPYCBSUwLJ8NJsa5I6JGeF9bv8381AtIPzbAwduP/J3fdXp/7Ui67MCU5R42iLpdBDaYM
	At/HhrguC8TVbMCHKoe+SgivpyADCC/j0b1Tk3V06YFiMQO8NLSeWy7px78oPxMKpkbtmmjmiY0
	/pokM7fRzWx/2TQ8BnnZ4sjwE2YlSExezbKB6RWhudkpbU5UvrbGt3lMOlJnuvmUmIDiDRJ8+eU
	sPb4CbKCMA7VScSJd2NqGGW6iRZsE09LvXe08apRNuXVHuE41P1KysYjFJNY/eeC3Z7N6d
X-Received: by 2002:a05:7022:b160:20b0:1b5:5249:bd37 with SMTP id
 a92af1059eb24-1b5d76635fdmr8725c88.1.1796331374151; Thu, 03 Dec 2026 12:56:14
 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120201408.3445445-7-almasrymina@google.com> <179550807001.3135.15837206052330880112@kernel.org>
In-Reply-To: <179550807001.3135.15837206052330880112@kernel.org>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 3 Dec 2026 12:55:56 -0800
X-Gm-Features: Aa3M54o_82wY-v6O2AscxPpVP2c6S-q3QWAIOGStgY2gvK0FRq-joLQORG6gYpc
Message-ID: <CAHS8izPC-GOM_QpqVqx-7Jt+pGJ_yihwK2f5zUBZhtb2QOY4bQ@mail.gmail.com>
Subject: Re: [PATCH net-next v6 6/7] net: prevent mixing frags from different
 memory providers or bindings
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com, 
	kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, sdf@fomichev.me, kaiyuanz@google.com, willemb@google.com, 
	daniel@iogearbox.net, josef@toxicpanda.com, sdf.kernel@gmail.com, 
	dtatulea@nvidia.com, asml.silence@gmail.com, bobbyeshleman@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry I missed this and was out during thanksgiving.

On Tue, Nov 24, 2026 at 12:14=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] skb_mem_provider_compat() is now called in skb_try_coalesce()
>   and skb_gro_receive(), but both functions can still move a struct page=
=E2=80=A6

This is preexisting. Sashiko is really complaining that even though
this series fixes many issues, it doesn't fix all of them. My pet bot
is telling me it's a 2-line fix to also include this, so I could roll
it into the next iteration.

> - [Low] The commit message calls the issue 'theoretical' and only talks
>   about mixing provider instances or devmem bindings.
>

Not sure if we're supposed to respond to low findings. To be honest
it's saying the commit message is not clear enough, but putting the
level of clarity the LLM likes in the commit message for a change of
this magnitute generally means going 1-by-1 describing what each call
site did before and what it is doing now and what all the edge cases
are, and that makes the commit message even longer and uglier (to
some) and more LLMy than desired to some.


--=20
Thanks,
Mina
