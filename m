Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797501411;
	b=BvxZUzmJ0EL48aOt8/5NkvjEGesaOzDgemY4ybco7Jt05miUMKmc5LgewNw8iTf1nxR+
	 Us3KHJaiUBTIKlA5DvriPlf86+HaFYx54D3p7/Ep7oWYuzzb4yj63O6pSP4XB1mZ/EN0D
	 hucLKEU1o+xJvcSaxy5VHV3k12NyquVGyJaIJPPrqOQ7a5RWOtZLWvV5S3MLvQzXv61M4
	 NAd4qgTS8SaFgc8dS+Xvn9tY9rwXcFTwGHbnDhw+PzzCTeVF5oyB8X2fhusqQZm1uMlVS
	 4u9eRIjK1JRZshQbNNVBXRjwBnK2SQ89gOGi0/FjWOFde/Tbu6qHzH1FKUBVOCjcslw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2biXszT7q2Y8u8JO2pYa02EOp9arg2SZuZSmcMdOoUE=;
	b=LWovAIJD3/0scugxw1eMTD94WGR2RyaqO6jOB7INkObL2gROqFa+iN7XhdnEVJTlnoI/
	 ERJXtAZI4u2xMFAjGts2gOFsebJNBaA4wri32f0Uh1JaIwGX+QqKBPpt/Y58R6vekBmQQ
	 v/XhBJf2/A5o/eKkk7HhO1xnPaq0yIbfumZAwHvUBJz+h4bDuWwAqlNnaYKH88O9gPsun
	 1IM1P4AVerCgjI/s9r3KPCR79sd8QOuwcvs7woppNYHtNqKtmDLDoZA6rVjkzY/w2IcgF
	 LJPcRcDxi5NOtaJqxH868Ez6hzzd3+Whxpeaa8/RgU1TQEQWokbBsU5YV/x27lRYSzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=MPLYqUtQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B0D606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B0D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=MPLYqUtQ
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so360669b3a.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:56:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797501410; cv=none;
        d=google.com; s=arc-20260327;
        b=mOikysCc9/f+KAC8eYnGg5+R0UJE4+gKFZkxBiy5mjPbdUxDxjnUQFvN94PfgtpaId
         GhudR1SNqOl7IAi9xuUcYNQpXWxbfn/kcl3VHGjQpPc+aVkrsQ0j197vJOqkKGQaLvsE
         25yaP3e+55E+tTFC/jB25/J00WjAjGbEiG9LQIXI+VhQcEenkg3TPea/TtRroxYcfgmp
         dQECnUWkVcxLP2nsjVgNuilPV7+35Txee6vaQ3wCF2koGk5Xq0UczZkvSVytTxi4Ge6m
         gFHjUeQn0brVGfR0zbvedlMcLtuk2mXrCFnjyI1U9bLdzIB07q09bVg3muh6rFUpNCTB
         ULnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2biXszT7q2Y8u8JO2pYa02EOp9arg2SZuZSmcMdOoUE=;
        fh=JMfez6EEAP71HQ6Otw1p2KZ389f5ox+XbqTFvBYwoJU=;
        b=nQPl9p6YIi7bVSY5xjkVBgXwSCJfqhYRP/LDJATuUwgiFlBlkJE8rNnnLLw3qMrzn3
         xAmcB+V/7vtaMPgJfhwqJGrDQkJg8d6FGZPbvPa5SabKWU/2EAEvzQWHf1mns2LLdroa
         VJz07aaWuAnJ93lbTJoulFOaS3rZqjVb3oN8V2Lt1TBirAWShPEKcF8VJd8/GI7K0lS2
         9/YG2sSczaYMlUVp2VjGzTkS/LjDrGufcQ9m6dCRzOrvxHxX6dQUQ2hjN3bHyyy2Bht9
         DDOE2dNyLWH0KDKlS6IZxSFZHLlgkc19OtiiVWCEzx9bTXFSlDfJKuzKLkAAnAD3NUh4
         vw9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797501410; x=1798106210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2biXszT7q2Y8u8JO2pYa02EOp9arg2SZuZSmcMdOoUE=;
        b=MPLYqUtQoNJeC0Yxjw5YA73MPdD0KalJwnlZdAyLgqhzqUwLy2enbrD1nUYl7/Mpx/
         FZev4D1PcL5CaDPnkDJG4CEdLrfJyY5afmA0fBuqlNxbxMuA44RbZjUq+HsL3wj+QoQv
         DlTJEc/j0NbMDw4UNd3TeasWe+JNaBzeLQetA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501410; x=1798106210;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2biXszT7q2Y8u8JO2pYa02EOp9arg2SZuZSmcMdOoUE=;
        b=XXBg7ykkwO+fDGwUW4GQzoQH140IbUlcfITaa92qW/lP+4Hau2bi1IkK3AK6t+G6GG
         0mubQZVeHG0499Z1ekfluKN8a6/lj21oMEUX/J6lRBMWALun8H7pRgS2nARFtqV6h+t+
         q5JjjU45NyNe0AxCiR1hAQ9G+2ybpK2Hv69zL3gcR2DDGdEpZKhmtOtSOBfNCtlS14vf
         YfEWqq+AFFImpdEKNV9rFz5vCek9eRptW/9w/Sk+g7TbyPntNbKYy4WsQEzvHC2f/4s+
         n34dEllcAXfwSYJ9V37BftkAt0QLMeCjpjXwRDmzU5RAP/ruY0ek6lH+U+VS01cNOI6J
         UebA==
X-Forwarded-Encrypted: i=1; AL+hErHPbpXOGkp5YGYRgJM/qxUA9+rXqu4o4bkZJC2h6fji6ZtQ7eU6d2SlCvzyBruOxsuPu0Zj9PM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGa/i+9+W7cfNc80pfBOPkYd3mWJebtD5jQZb7lja2f+EcOO4MI
	D+aANeLapoqpzGtEIVm507mO6cD/JZS4IX/H5+9kVBZqry0XACPQHVKd85f3DUFUaNgqzLSHdEw
	kSjRPphU05PuREZn4DjZFTDdWexToYXcnqejwsiAP
X-Gm-Gg: AZFdTZfY08dBsGaklWwyhfwR96h2D8GiJlTqR5XjlIrgNCyt8fblLyNCQtrOolFOlhl
	dCQHUrj9BBW1lLA5ZL1wHZCdwYwL51qmH2/rmri+6o2z+iQIyrGVKf+4iiiyiRkjcKb3suJ1ClQ
	e1+fHDzadnFR+/ne+7B4GFF4cUUTk2CaplMNTyQpoZfqV86NEt4MmjlJccxi3NSnAqYYt6CPN1l
	aRYum+qIuvdgNRDM2lomJn5mTaf6VBynY4CdX9LT+dChQSefwYu3ZuwRhbSSHCRx7HaCAPzKqrc
	CECeFMNJLZ2wKnYnY5jc+nUqmb0o86Dmc16usglNplgoSdPQQ1VAEDAUt6ANzNErMg40mX4n80E
	SCghqfALDI7HO3BvNtbvxrlrqWSt/Tm073FrQzs3nMCDqmx7v4LKgcq7/7F+2aIh+EQyBpWvzYi
	1p23s6gD9kTC6KJEaKRPMlR1tPEjNuhQ6dIEFKlsvV0u1TR4zf1FgNzdNQBEJ6KzXmwBObBruP9
	+Zr7E7CkcKDXukzBrJ+2wzJuGh1Vw==
X-Received: by 2002:a17:90b:1c81:b0:3b5:9a2:c8ab with SMTP id
 98e67ed59e1d1-3b97002e4a9mr1072287a91.67.1797501409925; Thu, 17 Dec 2026
 01:56:49 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217085804.800738-1-edumazet@kernel.org>
In-Reply-To: <20261217085804.800738-1-edumazet@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Thu, 17 Dec 2026 04:56:38 -0500
X-Gm-Features: Aa3M54pyhMLmEj3PmvimO64NAZ-E7zcqcaIYFJrmLf5tVFld9nM0TQWbppsHrGQ
Message-ID: <CAM0EoMk+5R63rxfHR+pni+mtt5QW-qQGYVhvioB7HGmWHwW7MA@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: pie: clear qdelay and prob in pie_reset()
 and fq_pie_reset()
To: Eric Dumazet <edumazet@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:58=E2=80=AFAM Eric Dumazet <edumazet@kernel.org> =
wrote:
>
> pie_vars_init() does not clear vars->qdelay, vars->qdelay_old,
> vars->prob and vars->backlog_old.
>
> With the default dq_rate_estimator=3D0, vars->qdelay is only refreshed
> from pie_process_dequeue(), which is not called for packets purged by
> a qdisc reset.
>
> If the queue was congested at reset time, pie_calculate_probability()
> keeps using the stale delay, and increases vars->prob at every tupdate
> for as long as the qdisc is idle. When traffic is back, packets are
> dropped until vars->prob decays, which can take several seconds.
>
> Add pie_vars_reset() and use it from pie_reset() and fq_pie_reset().
>
> pie_vars_init() is not changed, because pie_calculate_probability()
> also calls it for active queues, where vars->qdelay is valid.
>
> Note that vars->prob can also exceed MAX_PROB, because the overflow
> check in pie_calculate_probability() only triggers on a u64 wrap since
> commit 105e808c1da2 ("pie: remove pie_vars->accu_prob_overflows").
> This will be fixed in a separate patch.
>
> Discovered by an AI code review agent (Sashiko).
>
> Reproduced on an unmodified kernel, with pie or fq_pie under a 10mbit
> tbf on a dummy device: build a backlog, set the link down for 20
> seconds, then up, and send 3.6 Mbit of traffic in 12 packet bursts.
> About 20% (pie) or 14% (fq_pie) of the packets were dropped for
> 5 seconds. There are no drops with this patch. tc-testing pie and
> fq_pie tests pass.
>
> Fixes: cec2975f2b70 ("net: sched: pie: enable timestamp based delay calcu=
lation")
> Fixes: ec97ecf1ebe4 ("net: sched: add Flow Queue PIE packet scheduler")
> Link: https://lore.kernel.org/netdev/willemb.4900d4289b26@google.com/
> Cc: Jamal Hadi Salim <jhs@mojatatu.com>
> Signed-off-by: Eric Dumazet <edumazet@kernel.org>

Reviewed-by: Jamal Hadi Salim <jhs@mojatatu.com>
I don't see an issue in the code although i am sure Sashiko will find
more than one way to nitpick the commit log and claim the sky is
falling.

Regarding the Fixes tag, since this is essentially a message to
backporters, I'm still confused about the value of putting more than
one Fixes tag...
This patch is generated against today's tree which has both tags....
And looking at the diffs in betwee the two changes, a tree that has
only cec2975f2b70:
     - does not even have include/net/pie.h in that form - PIE was
still self-contained in sch_pie.c;
     - may not have the later field names/layout (backlog_old etc.)
used by the patch;
     - has no net/sched/sch_fq_pie.c, so that hunk cannot apply at all.
Therefore the exact combined diff cannot be applied to a kernel that
only has the older
Otoh, ec97ecf1ebe4 added net/sched/sch_fq_pie.c etc and already had
cec2975f2b70 - i can see no problem applying this (potentially with
hunk offsets etc).

So the question is: What is the point of adding the Fixes for cec2975f2b70?

cheers,
jamal
> ---
>  include/net/pie.h      | 12 ++++++++++++
>  net/sched/sch_fq_pie.c |  2 +-
>  net/sched/sch_pie.c    |  2 +-
>  3 files changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/include/net/pie.h b/include/net/pie.h
> index 1f3db0c355149b41823a891c9156cac625122031..15cf6abf584b87d4b91ad45a3=
9831932d4b58489 100644
> --- a/include/net/pie.h
> +++ b/include/net/pie.h
> @@ -107,6 +107,18 @@ static inline void pie_vars_init(struct pie_vars *va=
rs)
>         WRITE_ONCE(vars->avg_dq_rate, 0);
>  }
>
> +/* Used from qdisc reset: packets were purged without pie_process_dequeu=
e()
> + * being called, forget the delay and probability they contributed to.
> + */
> +static inline void pie_vars_reset(struct pie_vars *vars)
> +{
> +       WRITE_ONCE(vars->qdelay, 0);
> +       vars->qdelay_old =3D 0;
> +       WRITE_ONCE(vars->prob, 0);
> +       vars->backlog_old =3D 0;
> +       pie_vars_init(vars);
> +}
> +
>  static inline struct pie_skb_cb *get_pie_cb(const struct sk_buff *skb)
>  {
>         qdisc_cb_private_validate(skb, sizeof(struct pie_skb_cb));
> diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
> index a5e2a83efb6798db52396c65bdf483a985de0dc4..186baabed79ba5f1144412a56=
9fa1be761422732 100644
> --- a/net/sched/sch_fq_pie.c
> +++ b/net/sched/sch_fq_pie.c
> @@ -550,7 +550,7 @@ static void fq_pie_reset(struct Qdisc *sch)
>                 flow->backlog =3D 0;
>
>                 INIT_LIST_HEAD(&flow->flowchain);
> -               pie_vars_init(&flow->vars);
> +               pie_vars_reset(&flow->vars);
>         }
>         q->memory_usage =3D 0;
>  }
> diff --git a/net/sched/sch_pie.c b/net/sched/sch_pie.c
> index 3b7863ffd284c97d86d07c1d3475beb18552bbeb..6b1ac5c543f8e5a42c07fb710=
6f55bb8ee6343c8 100644
> --- a/net/sched/sch_pie.c
> +++ b/net/sched/sch_pie.c
> @@ -537,7 +537,7 @@ static void pie_reset(struct Qdisc *sch)
>         struct pie_sched_data *q =3D qdisc_priv(sch);
>
>         qdisc_reset_queue(sch);
> -       pie_vars_init(&q->vars);
> +       pie_vars_reset(&q->vars);
>  }
>
>  static void pie_destroy(struct Qdisc *sch)
> --
> 2.53.0
>
