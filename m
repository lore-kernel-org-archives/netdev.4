Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892617;
	b=ohI5DBoXOhrvnY14LpT5hTZW5X6SpyaSvI4kslLKjl9DJd8TVhIdA7s4EzCOSKc8cyFe
	 I/s1wHa2YSCdRmEe1bghWaYSczlyHUpComhgXSgDInrZJD3tdzYvz4qWv6KvQrVO83shc
	 5SUiSJ8QE9Mp3sowvBZCWMod6Anosif0Sl4EJzmhsLlFHe0yA8XHKA64nXB5r75U/OuX6
	 /+iJXQ2xMw3g+Z9gklEDvrbqEAONgEOjeRmptJ2pELgkLwu1cDXPnm3ZbeC1un1h/3FJG
	 F8WvP4PoOerBt/Yk4KnJdVSxH7IxQqkB1kKNfo9IMCXU/68YodI50+yr32XskaqVqAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=k0Izm7oYmyoNck6U+KKdT1uoc8zNX1bL/Ey04uhJ9KY=;
	b=THXMSTdQ4OUpTq1Yd+JHaLjxn44SOn0szvEiGJNy27EWQG72/0Ga8KjO7gMEp5CwomoS
	 iJ9nJt72iStKsnGlqgb6I5WNsiVv180eakCrGwfP8tbGlJhAk3OZPzX57U0dcUb5TlNi+
	 tBdMPD2a42zybMx2mVgEViIY/a6LIU66okBTGGKuBm7tXZ24G2Me5GXexzeX/JxJXQ1XH
	 Vc3OWQqpdihCV4Yrwa1Ocsqsmf5dQzzeXkcj9XM9a+9hfVgdzt5k0+Go9fBuJhiMZolQ3
	 /ng7BNhDUBkhBwk3vTkb2AnehSQVutC9mWEV8YSIbkW7OCfh3eFigiKyO/G3mL+iHJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=cc3cqXWk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB3B606A32D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB3B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=cc3cqXWk
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b2f59de176so356234b3a.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:50:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892616; cv=none;
        d=google.com; s=arc-20260327;
        b=GSAKrOyEBaz9hfUfZDtB/0V/ffe5i692LdVixc+XcKknWxKABe6Gyhia1l54KPOikK
         GlN5et0q3W7glj5YR3iiqTVql6Acu57IT+3ZiBCFD58yGSHUKcb0ZsKtBf8aO+zlZtda
         UoounlbU57we4qtYblLRAJm+3zkJRrAR1Q1Yeo3FQzKGCWdwTKtFhHzNQT4mX5F8WuCO
         hlfnueAnAqwWbzNY/7x61k2Gv5wRPPct2pwDYl0c40Q+YngLU4rlLxx/TujlX1GLFgZ0
         BCwkyvDPfUivfbLoHFBfE+BymTzKddfYSHWR6rWEnHGTw72msafn63iSF4cYrGc0nd+3
         qVbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k0Izm7oYmyoNck6U+KKdT1uoc8zNX1bL/Ey04uhJ9KY=;
        fh=vejM//JSN8p8SKutVo7Gwk91Vsc9+oXvJQZ0XDlP7cU=;
        b=lO2A76xmywA2S3oKX+5TWaWv9hzsZwE4YEYY167s4zloaM9Ys9Dec7ZMb9N6l96dem
         envtYpV8SSN9KhbOelql/haS6Hk/vlFx41fvyUq3QEMZ21iIoq1NJejQXkbH0U9IinYa
         bgUR8Ohn7OhufYJk1uQWZaUu/LaEBT0WWaL9ju2xCxL+umLeAouloYYVExiPXduM2TW0
         PUJR04ruou6xCWDfA7S6VIn63iwoLbOFMOwiKQ7rrfUXoVJ1FF4wfthwLSkrw/LSCK/9
         nBoenfQNHaHNE6lQ4rpGcA1E1qZbUIkZ79qd6981gftLi3O2dFpC8KtNtJi836hjMj7M
         67Gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796892616; x=1797497416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k0Izm7oYmyoNck6U+KKdT1uoc8zNX1bL/Ey04uhJ9KY=;
        b=cc3cqXWkg89kVLzTbX3nZphFTHwyss8DLrjZOnMSJSNscZ+4GeROVFNqLcfs7kOxRR
         IupD4WGVLkmWqR78RiBzV3cTqM+GWDKG/fIEA+4Q6Uzd4i/tAukJpNWKMWlNuWYh+Qja
         rEhNruX74YvTO4klQ53dFKxnc5YCWHDTuMLrQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892616; x=1797497416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k0Izm7oYmyoNck6U+KKdT1uoc8zNX1bL/Ey04uhJ9KY=;
        b=0zOlZHLXS4F5JSUHnpIuRXqZI9emhj5oQO7XEZR5qzY0uRKu7Ufk3ofAgyyHH6CwmD
         9nD3nSk+vnCXLYfmAQ13bwJtGqb+OJeTNvjXG7A+3ha2ONsccegG2JSMRIAA8BJAxjI7
         YOqjUQekPbi1pVcZ/Eayre3W76je7Y6qusSSUs9x619CC1w0+MIa65IeWbY5zbcfQeBi
         NjZ19BNtWm0IVXVYcYG2L9fsxcWHk+UOV9fQ0csehONdgiBCLOGhSxW7ZbL0jcVoJVwL
         tbgd83HDdEYCuE0Fxgiiw0t2VKL0MWk4iVz39lgVI1lU03Y7AZYcqtC7W0ENIoGn4tXF
         N2Zg==
X-Gm-Message-State: AB4q+uHTDE8h1/51rPHIGPI4Vq2pmIycV3Iow1XdDOMBmBuLPCT2FcV3
	FEEG8MMM50tSf+Q/IKxgDW+o+/rCE81W6IDBk99OEs8Dq5ooqdtEb7QJ8vV1DUNURRrLW/atyjS
	YaJ79ESnqXy/czmqfTI5UJrmGcQYfjzws8awtiE6yUznbeu2AXK8LtJ9q
X-Gm-Gg: AZFdTZewvVdVD4CM9JlQ7FpdvYZFKPVduP8WNDLwI+G4oowlwzOaj8XyJPcbZJmrAAV
	Ge6EW7VNLRYw6pW1e+QxGpDHMyaErf/uX/rw75wQRKIjt+VDxk0F+iOT2NHSywZvb2ED0E895w+
	sESq8oTPCxiXReQ+Jg35BaQRDoberATq5zimK7UjufF2wcGwXnmUxgqdHDGgZE2h9Kdmp7CUo29
	PxOiTr8Vy7wGq6oSscVy+gp1jvtBGgeROuO1ZF6iGTIdcwfRlCUlc9n6Ddaqayt6qFEfqBcixaG
	dHLeJiD4xiHB74sfjq1wz8fkK/zEFydu52UzziUKCsF/qeABb7PMmt0qgGk0RZIVPYEjhkfk3MV
	WeWLIeJ8w32BmqHvLmA/Y6jhUv1hPav8fjXOAxif5WiCDicHR28cucIwX0grCNxLZ6wE4zr7zUR
	n9x2a1Bqh3wAHPHwc/iC7mE7wkVp5qNKq9rOKHz4joSuMw1P81mMmG4ZQJQt9bPBEV2yU+AvMNg
	mvLflg=
X-Received: by 2002:a17:90b:586f:b0:3ad:6090:a190 with SMTP id
 98e67ed59e1d1-3b86f3c7363mr5404297a91.41.1796892616079; Thu, 10 Dec 2026
 00:50:16 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <SER-FAOP.v1.r0.20261209135118@mojatatu.com> <SER-FAOP.v1.r0.20261209135118-1@mojatatu.com>
In-Reply-To: <SER-FAOP.v1.r0.20261209135118-1@mojatatu.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Thu, 10 Dec 2026 03:50:03 -0500
X-Gm-Features: Aa3M54qYxUVCkschwCSdaQngPzT8LPjCtIClzZod-28_j7Mw_sZ2J0Z1pGsaZ5o
Message-ID: <CAM0EoMmHftmNJ9BHKnzCNPA=28tp5pvmx0CoXVESTHJcLeV2jg@mail.gmail.com>
Subject: Re: [PATCH net-next 1/8] net/sched: validate the size table before a
 qdisc change
To: netdev@vger.kernel.org
Cc: jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	shawnq1@163.com, victor@mojatatu.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:11=E2=80=AFAM Jamal Hadi Salim <jhs@mojatatu.com>=
 wrote:
>
> Reported by shaos <shawnq1@163.com> with a reproducer, which was verified
> in our test environment.
>
> The issue:
> qdisc_change() runs the qdisc's ->change() callback and only then parses
> TCA_STAB. A request that carries both valid options and a malformed size
> table therefore returns -EINVAL after the change was committed, so the
> caller sees a failed change that took effect. qdisc_create() already
> validates the size table before ->init(); the change path did not.
>
> The Fix:
> Parse and validate TCA_STAB before calling ->change(), and drop the new
> table when the callback rejects the request.
>
> Conditions to recreate the bug:
> Add a netem qdisc with a 20 ms delay, then change it to 100 ms in one
> RTM_NEWQDISC request that also carries an empty TCA_STAB. The request
> fails with -EINVAL, but a dump still reports the 100 ms delay. Needs
> CAP_NET_ADMIN in the qdisc's network namespace; unshare -Urn is enough
> and no traffic is required.
>
> Fixes: 175f9c1bba9b ("net_sched: Add size table for qdiscs")
> Reported-by: shaos <shawnq1@163.com>
> Link: https://lore.kernel.org/netdev/20261022144817.66648-1-shawnq1@163.c=
om/
> Reviewed-by: Victor Nogueira <victor@mojatatu.com>
> Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

Sigh. My scripts failed me - i sent this without cover letter. I will
resend, same version just a resend but with cover letter

pw-bot: cr

cheers,
jamal


> ---
>  net/sched/sch_api.c | 11 ++++++++---
>  1 file changed, 8 insertions(+), 3 deletions(-)
>
> diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
> index f36c41224bcc..ed2679d35107 100644
> --- a/net/sched/sch_api.c
> +++ b/net/sched/sch_api.c
> @@ -1462,9 +1462,6 @@ static int qdisc_change(struct Qdisc *sch, struct n=
lattr **tca,
>                         NL_SET_ERR_MSG(extack, "Change of blocks is not s=
upported");
>                         return -EOPNOTSUPP;
>                 }
> -               err =3D sch->ops->change(sch, tca[TCA_OPTIONS], extack);
> -               if (err)
> -                       return err;
>         }
>
>         if (tca[TCA_STAB]) {
> @@ -1473,6 +1470,14 @@ static int qdisc_change(struct Qdisc *sch, struct =
nlattr **tca,
>                         return PTR_ERR(stab);
>         }
>
> +       if (tca[TCA_OPTIONS]) {
> +               err =3D sch->ops->change(sch, tca[TCA_OPTIONS], extack);
> +               if (err) {
> +                       qdisc_put_stab(stab);
> +                       return err;
> +               }
> +       }
> +
>         ostab =3D rtnl_dereference(sch->stab);
>         rcu_assign_pointer(sch->stab, stab);
>         qdisc_put_stab(ostab);
> --
> 2.43.0
>
