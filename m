Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798314445;
	b=hQwfYsUDAwxQCC206z4OHS22LQUiMo2IvdlGsI8OsoRTlC/38oevRxUJozYcxcR6ov0P
	 W7kjQSAjsdM5Ziqx/o/W2efXnjg72ChS1WbgJvQmjdARX8QnQzkqxyRquEvziLNmi2S5y
	 SCiSBpyaqfL4ViEfXXnM3vgbUYYMRsPgvWhGK8kRP65Heiuz+YBMOFHYLJYxDYmAJnYcx
	 dRRQ+kmPQORoxH/kszhHxI1tK0YBH5cOeHvKS9n1QbpWZH6hAm4h1Wn8XAKX12bClp5Q8
	 7c3giSPWFrjFKL/Q45M+5r8ogj8czT4XjxZgzTlRj0eLo8oV2JyDzXyEDGEZbi6PxbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5fDDJBeIOhdcceCKDR94Q1IhChw9JikpTzdrDEDTeyk=;
	b=TtrFDc9z+7NaVZ0w2SQfjAWPMuRaXqcrcm/rKluonNtCU5kPTJuWYY2leBGhslW8PR1H
	 c1UvIZ8N6SMgzukomK+Bhe1zKbHg2pMqXU4DokdhuDRVfMFkK5ydeOjhCAo74CcKNOoEC
	 Aqu2XR00KsMxOBB6lSSM3HmDAvsozP1AuNC9mybzzMwal37o9A9rKfd1T4CTLjZ+8Buny
	 /ybZ/z9hN62T+40lmnqVWbfwQAFCOHd4KJyjXRQANtIJ2YkC7yqdvlrhwBQprJmQ3tsj3
	 Z8z2mqmZadFQwHY6lthdLG4uJYpGqba1dCIz+InUYpt3G6mxf/Q0tkIkia6H1IqgUDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=bIJG4dHI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DB0606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7DB0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=bIJG4dHI
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-681e52d248bso2839189d50.2
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 11:47:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798314444; cv=none;
        d=google.com; s=arc-20260327;
        b=fNfYo5CvMPeC+5BvrEdgP099/5Mhl/adma0SXhCmkJn1d158ovH+8IvBETKMJt0eQN
         pB81NF9bSQRPBwOR/wNAJPaq4aohxXJq4QIF3fRJg6AoACQhHYqZ29c5SptnK31TAckD
         hrqTmdq5/+51tLl7Z3Z5Na/dvssm2wDBLfqTScungt/URzlfFLmqTAbFtp5i0+2ItvA1
         DMnWCJL58bR500ZKhhGaNdyKxZxjtncha8w21pHgVfEBnmJkdQgZ0gdcr3CSL0q5YaiJ
         B0volnnO++WUvwrFxvWIkV594Kl5Zl/fpyGPreXIckMXZWFPpAhC8nZerIYnA4il6pOJ
         VkVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5fDDJBeIOhdcceCKDR94Q1IhChw9JikpTzdrDEDTeyk=;
        fh=ZrVRWnJZAfqL9b5Esq+kKq6DOiLrv1bTNo3vFa2sGWo=;
        b=q4nZ3LEvfgW7zAZeGttEEcE/2L+8GoIq/St68NnIzgc/o6GTmqm2SAOkBnOFEyKe6r
         K36qgZIUv562rvjR45nZ0o+Tat3ocBZkVl8RnVINabUUdKmSkfIwQwbHdvSjE0kUaV9/
         1jnwH3fE6YrM0m2DT+4cUe5IzzMNS9xycfVoj+ppmhS3K4SdOkC+613ArSCfufgz9TsA
         Cn++ictJyVVvGfHeA90DU7rU5P2KA7FwjrZ4QK+6wvjM0YV/Bx91nsak0nWpXU6MaK9t
         rf9Wvrl3XEs6u3fr9FRMvmLCTXz9zFir1wFk0cXF6L9vpyKz7wNveWHlWHTzafxnPAZI
         ejRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798314444; x=1798919244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5fDDJBeIOhdcceCKDR94Q1IhChw9JikpTzdrDEDTeyk=;
        b=bIJG4dHIUtDwlWyoa6QJ/nuyOfI3UaEzSH8LmsOnmpN5AxieFMHkVoyZrrl/s8KEcl
         +SvG8yseCkH/ZW26QINtFHaSmDW/bw099dtKVBK2rVwAq18zdK6B/oyjrtCOuW73qV5O
         Jr3nv8mfKthbm6NFC5t0FnU4gXiMDio3lO2n8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798314444; x=1798919244;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5fDDJBeIOhdcceCKDR94Q1IhChw9JikpTzdrDEDTeyk=;
        b=nAaehelygIYP7AkTK4aVTh3JCGvujkM4/2vhM3vS0mNbDnNOkUUtY3fbreXtfbqqpK
         3iL/GBINuvGpBYhAWj2UUHdF3idrDXg2ejZjaSdk5ukdIwXoCvKsbxeO9R4yCG2qXrUs
         q33n23i7EaEUnfqHSPvEKEvps3gEX4tSFgORSKcQdwQuLk3ofXr9H2qCTQUxZr8Xaew6
         6jpe232/85F/GRoNviX27ZnAiYQ+Ks6Qr6B84yOfLQkQXBl4sntAQShmyePahOlrjE1B
         O10ODhNZleS228VtteEvc1uxIwo3bu+nUV5fNlmGHUDl+mYaoeRrxWI3Q1iI4ptbyGRh
         9AMQ==
X-Forwarded-Encrypted: i=1; AL+hErHzKmGqtLcqpMv71QjSuNUOuSUx/5KUoqNGhWFiHi1jrNxvi33CDkSVlbMx9t8BogAdf68Ohyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvJjSx2y1EwE0eEE4W9MvElr3/ViURay6PenoBTYVlWK52HCWr
	niyZRnF5vD80e6YAa66k4fWTck+zmqo65Ab7BLloxIoZ72ES7qUe5kwUVsEIcP1dAzLrae3oUWN
	tMPCel5HaLRRZ0uESxj8ezUGflJSeQox1TsEcDZOp
X-Gm-Gg: AZFdTZeZSJCB3WFKG6Mov+/YaOoU0QKOvm4zYDW0wOIOkyy37B57tOTXXVBzNCH4rNp
	yn7reSkGHtxcpbjcbGQGzYQ30Fk8eB3sjS2oMvwFb73mutdLXGuiUhpmJ61AZ/GK4Dhfpb6afBM
	PZ+NIr7kIj6i7YfWI1nv1YFWSeyI44RK9ep7a+VAMf09chOX+88CtplZZG+585xNPQhczUBa0jJ
	wy48XtFkLvXTIFW0KuQJkD3tleKJn6kXIWZxGwlFGoNlQ0tA3opUZCTFEY4VTWkYZqSKgFdXsuN
	ps0IGxlIdM4C0C01mINqEzq4ZJasIVKwQYFVlqslJxFblkbtXZzdN9FUUz35A++w6BSPLA7/TwM
	z1gZOU5ljtdxUX1qdllZZShcQdg0ZT/cFqQJmKB1b7iYM2XhCCLuSxcGX0DEBttsdPkqxlSLIlB
	FbHI81LyvEeh9macBOZQ==
X-Received: by 2002:a05:690e:c89:b0:682:2d66:4f10 with SMTP id
 956f58d0204a3-6822d665778mr1927502d50.145.1798314443827; Sat, 26 Dec 2026
 11:47:23 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223044948.5912-1-zhiqizhangg@gmail.com> <cover.1798096720.git.zhiqizhangg@gmail.com>
 <e09c9b0e17ef2d8fd63e9739cddc80c84b0ca073.1798096720.git.zhiqizhangg@gmail.com>
In-Reply-To: <e09c9b0e17ef2d8fd63e9739cddc80c84b0ca073.1798096720.git.zhiqizhangg@gmail.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Sat, 26 Dec 2026 16:47:12 -0300
X-Gm-Features: Aa3M54oSYXf2NwE_O65oXL-4-c51DX3R913YegE-LCYOvQaebSkn67NsCSsgEjg
Message-ID: <CA+NMeC_-5QCE-WoYihAjXJYivwCWhdm1TORESxSoKJ-+tZYLJw@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] net/sched: cbs: update all instances on link changes
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>, netdev@vger.kernel.org, 
	xuanqiang.luo@linux.dev, jhs@mojatatu.com, jiri@resnulli.us, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 4:29=E2=80=AFAM Zhiqi Zhang <zhiqizhangg@gmail.com>=
 wrote:
>
> cbs_dev_notifier() stops at the first CBS instance attached to the
> notified device. Since new instances are added at the head of cbs_list,
> only the most recently created instance refreshes its port_rate on
> NETDEV_UP or NETDEV_CHANGE. Older instances continue to calculate
> credits and packet transmission times using the previous link speed.
>
> The CBS instance list is updated by cbs_init() and cbs_destroy(), and
> traversed by cbs_dev_notifier(), while RTNL is held. Drop cbs_list_lock,
> mirroring the taprio list handling, and walk the list once under RTNL.
> Query the port rate lazily when the first matching instance is found,
> then store that same rate in every CBS instance attached to the notified
> device.
>
> Keep cbs_set_port_rate() as the helper that stores the rate for an
> individual instance, and add cbs_get_port_rate() for the notifier path
> that needs to reuse one link-speed query across several instances.
>
> Fixes: e0a7683d30e9 ("net/sched: cbs: fix port_rate miscalculation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
> [...]
>  static int cbs_dev_notifier(struct notifier_block *nb, unsigned long eve=
nt,
> @@ -348,26 +354,30 @@ static int cbs_dev_notifier(struct notifier_block *=
nb, unsigned long event,
>  {
>         struct net_device *dev =3D netdev_notifier_info_to_dev(ptr);
>         struct cbs_sched_data *q;
> -       struct net_device *qdev;
>         bool found =3D false;
> +       s64 port_rate =3D 0;
> +       int speed;
>
>         ASSERT_RTNL();
>
>         if (event !=3D NETDEV_UP && event !=3D NETDEV_CHANGE)
>                 return NOTIFY_DONE;
>
> -       spin_lock(&cbs_list_lock);
>         list_for_each_entry(q, &cbs_list, cbs_list) {
> -               qdev =3D qdisc_dev(q->qdisc);
> -               if (qdev =3D=3D dev) {
> +               if (qdisc_dev(q->qdisc) !=3D dev)

Sashiko flagged a real issue here:
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223044948.5912-1-z=
hiqizhangg%40gmail.com.
It needs the default pfifo allocation to fail in cbs_graft and it
predates this patch, so I don't think it's worth a v3.
However, since you'll need to respin for Xuanqiang's comments on patch
2, could you also match on the CBS qdisc's own device, like taprio
does with q->root?
Something like:

if (qdisc_dev(q->watchdog.qdisc) !=3D dev)
        continue;

The rest of the patch looks good to me.

cheers,
Victor
