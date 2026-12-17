Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797508671;
	b=NlzpvzsdAkGtcc+ljB0rn31PqvKEt9jZZKXKhUpyTYUSOcbWn90E/6acyUZz+28/Wpkn
	 /CIRQ6AMV23WCFE4EP+sWtpQSN8n5LyCIQlpMuQho660M3T5ObsDqZ4m0qvzC3Ud635LR
	 3HQhOZsojPL0gsAXthJ5Hh7YZ7OitgbW/Y+0gIucghI7N29mQDxmr/b6I3DSFvlGMyLQa
	 MzOCIvx1TQEbZkBwLFoLa1IGEH4AICaplqbTa3TDa+YmE0PaEubVYwx7H4nhhSHXYiKZD
	 CqJ9T4DvxJTTDN9vRCYs7v/bAw5P4gAe9EQ6foKdIxKJIcilMK3rfwriApjY8OQLthQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=LwVl61w8D5+bK49GK730Gp6CSIzLDQGQYSO8edSrv4k=;
	b=WMKOpHIJ5FdjITbzvH7BR54JOXa80qmAHOGUTD7e4p9zhIfMShkngToHLEE2oF8YNs3Y
	 bwQPoLtrhX+I2C66+CVBSxVOtzwRSdjWdI8brUQhaqduBHy8Jv4RcfN8s9eI+f0RlJukD
	 1V+UglCND4Wx+f+q56kVv/AR0q7Xkkc2fMzKZ2VoZOpi+We9uknMnVYvb/FRvGD4e4cDT
	 u5XlntVNUkzamios/krdqCVV7/VKohpPwt9ICFSJSy5zW52AKMzg/oOqB63CMoXNsihyH
	 iXR0YnIbDJEZ1xfAEskEsuTlCLYBxoKmzBBrgQelTENAOQTg+KQVTJnaPMlh3ubzssA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=BIAD+txN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6C3606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F6C3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=BIAD+txN
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-680b0717916so623136d50.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:57:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797508670; cv=none;
        d=google.com; s=arc-20260327;
        b=HbD3xdza6KwJEbiHHV9foqnLcUeRbMnXvn68917VIhFPRJLFk56ad6fpitQmVpftYJ
         gR0RAYZ1bgOhubxQiRooHdmBPFecEGgg9hs9a0LmkX8V6+OEc0Un2/uCNKftQ4TwIyRC
         z2jPxrVGiXR9S2HeGCsI2vtB8i7yB3OLhjmA1jyNFHWjFN/HJs/cDEUADdBe+VN5z2Gp
         eKw8C2jJsSg+J2rWm+xR+5zdMtJXhtzDi6zmB5AAetxwOGHoSU5w1zF2S53Bf+aPpDIg
         HJDKb2ce+WkM9ULSFFY/9PM/X9Rr0mxw+WuztJ5jvZXedsozv0dxw0URqyr4CN55SVUN
         pgag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=LwVl61w8D5+bK49GK730Gp6CSIzLDQGQYSO8edSrv4k=;
        fh=UpulZrDfVNyxdh81J5NTXzZgWUL4VRkDkm2aOwE+euA=;
        b=STJvC9yPMG6MSql+iBbh2/rSVouyuSYx1NRt9RDkbXulGJwLO3tyXogncl/4L5khvc
         Nmvs5L5n2+IcUDYp5ThFG8837FsDBZXPF+I9ERHeQLAzJAyY26QhHod8Y4vwkBkdSo8o
         6ApIvLwcSjTOp4kjWqGydaws+/Y61cQLLn2Dngla7RCJ7xBI+Lu0mErqJ8DTSJ7ysnv1
         8m313oBQkkwfb2v5upzIyDGlcIMr/z6arE6Sw1VCLHk558Wa9mJ8BFX84H60Eu0CSudq
         IePs8d8Qja3eJY1LdwX4KbB5V7Lp6w1/xSalFppD+EE2sfBbdWUZxwwpqoQBv/JiGMyc
         CRlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797508670; x=1798113470; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LwVl61w8D5+bK49GK730Gp6CSIzLDQGQYSO8edSrv4k=;
        b=BIAD+txNMl+OqLXb90+S+LQccTzCnDezLuvGb9lvLR2rm8TjDLKk/8xzoEuu9nzU8o
         7M3GVx8tW0DQig7ri0nSoXT8IhzB32uW5cEEt+0RYzdDD4qusi/5YiACeNJO7yKTok60
         M8Vtknv/hkjoWPDqz1ndwMdl/2ZvNM6sa2Evs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508670; x=1798113470;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LwVl61w8D5+bK49GK730Gp6CSIzLDQGQYSO8edSrv4k=;
        b=gGts5WPspbrvQo40ZXaTHhtrybdtptN1pQ4ZTTBGdgHipkUsPI+KeTSOPuWyjdHMUz
         Sx1HbGeFAQnOtc2LDggJQDYTXR0/GvLEtBjnM5LbqpU2TfNa5lb7HZCaz6clwk/otIHm
         JZ5KQadywiif8EAWv42MQGRDPjzoFKj+QggmjuhvSum8PiNInyyhvgdHCZn1d2Q+8clw
         6sbtZW5CPztT+hyrT47FMQgKSfZBJ8Lf5HeAluRxZBUVX7yrfQe5tF4ZCJM6HdjnnKaF
         zQ4VxwgS01YO3TAzczxJBPPk2+NDnkpijOUollHnttLpkPBM8v5EY8mzVU+kFXKaCxsV
         d4iQ==
X-Gm-Message-State: AB4q+uGpVi6S2kMSWXwkAKiats2xD+5bK3WZy/cCGxgTEFx3gU4tHFRY
	W9Xu4+/Y6MFAoEmdyYhFxuXzncg6uF0+IfKbCSU31n19S+A2Yzw2TBkogRIMOmNKOT6721zmEsU
	l4/togpvkYDtQuhc6GK3VPyK9DPbhLEM2oyLo91XUdg==
X-Gm-Gg: AZFdTZcqAbZ3KVHI5ND8UaZbeu5KD/0kLs2XAhpINDvTia5GDn5roKIRPIAeFcdCS2M
	ZV3UO9bl/0svh7DYpUmwCVmtjE+zWi71PXeKA+jYMlMFtknIj+J0p7cM5t4ktzTsrvRMK63yKwe
	LK/1nISNFt9lfE9sQ+sFAIpVIjND6qhg3HkVjgR/GL17u3w/faR/8XlbVfAm9UbrQyjBhcABqP7
	pTK1spU8sLqZzQiKKrTwWjyjT1IuwnXlt9+dm48I3bQUSonSMkjWTwcCnFHcEuPIwvPO9DwO/jw
	hDnhJjp0oW53rHe7fOU3P0mUTRwReHfrf2r/ghgQMSu6ZSmrxrs0USbJVEbEf9YRP4G2jpHRC2w
	s2sfX+E0Bt19D/Lt1wXy2p4Ygr6adNxiAR47CBtiC80OaPR5eeMzegJBSmhnYVY8GMioCnESGEq
	ANyWaGNAVook9ni9+r0EXqrS+0sOsqxx2DWP3aww4abnxdFx8KYGxrzwo/MlffAuVHnXP7cHufK
	7cilOAdnXTER9tJP9VYaVeBQttEkxlPQ1ahf5L9yc7Sdu8rNDHKDNYaqGc=
X-Received: by 2002:a05:690e:191b:b0:67d:b7ed:26c8 with SMTP id
 956f58d0204a3-680bd37b357mr506661d50.8.1797508670001; Thu, 17 Dec 2026
 03:57:50 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 17 Dec 2026 03:57:47 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 17 Dec 2026 06:57:35 -0500
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Thu, 17 Dec 2026 03:57:05 -0800
In-Reply-To: <179746684995.3147.14077172351338125517@kernel.org>
References: <20261214-tls-close-nowait-v5-1-9c5a2faf9652@certik.com> <179746684995.3147.14077172351338125517@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Thu, 17 Dec 2026 03:57:47 -0800
X-Gm-Features: Aa3M54qKMchNqlA7GSZCNgQA2W5OMuHIuSM0RfCLtNZ5JymvYFfiQ5OTYEHjTJM
Message-ID: <CAFaZ9eo1Gd2pt3Zq7E-eBezdU_sS01GfpPm4xDVxy2cW3UoAKQ@mail.gmail.com>
Subject: Re: [PATCH net v5] tls: avoid blocking sends from workqueue context
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org, 
	sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, vakul.garg@nxp.com, 
	jiayuan.chen@linux.dev, syzbot+ca1345cca66556f3d79b@syzkaller.appspotmail.com, 
	ncardwell@google.com, kuniyu@google.com
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 00:20:49 +0000, Sashiko wrote:
> - [High] The patch makes the same delayed work item, ctx->tx_work, run on
>   two different workqueues, which can lead to a use-after-free or NULL...
> - [Medium] The new forced close-time send, tcp_sendmsg_locked_force()
>   through __tcp_sendmsg_locked(force=true), skips the...

Thanks, both were right.

v6 queues every TX work retry on system_percpu_wq, like the other
queuers, so disable_delayed_work_sync() at close drains any running
instance.

The forced send was not bounded the way the changelog claimed, and v6
drops it along with the TCP change. In kthread, io_uring worker and
exiting-task closes, close now makes one ordinary MSG_DONTWAIT attempt
to hand ready records to TCP. It asks for an abortive close only if
encrypted records would otherwise be discarded. The changelog now says
that these contexts get this behavior on every close, and the
limitations and AI note are above the --- line.

v6: https://lore.kernel.org/r/20261217-tls-close-nowait-v6-1-d07151fc657c@certik.com

pw-bot: cr

Best,
Dickson
