Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796938396;
	b=GoLsiNHWdihcMXfwAhHhouxKcHCohxCsek2M0vULkccK9BANnHAkIgKkF8DujI+rZcU2
	 w/QF5sOxswIuZhT9v7lH+qf4Oz9wbTImjmUd7a3O3MpFRDah8XWGHseUyEuvdJ1oOXFGX
	 SP8L1J1a0Ne0frw8tFt6BYS0Kb/Gk2R+oXIVRaClCJxsHnackfAXYCv3FGQWTYV3g11Gs
	 876rJVD1d0tXz2OC2ig5OkZJkTs/OL8e9QiY02AVl41sFSEkBp/+ZSE6J2DCViP0sj6b5
	 b9LXXpnY68Ei7uW1qt09zs8a9Em+6gi2BKDSvYFZnNu0BL/XWoZXy+dEeD+ljTKw3bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=nCzEkSR6WxRXv9NL0P+MXoTQ/sSN4R+9bmFpgiDDgF4=;
	b=pwM2EcTPzJ/7zhDbDF8DUvbxEx5BBFu9BDqcbMnn9KcJpqbEMc85K/Ev5uDFZ9HUC90E
	 V8u7Ci9j/pU2Hqrlon5VKdfk8gezoIMduP19LoHJAPOnzSLkPl4KNRw4LRwCCdCJu0bNP
	 x+eng+CkBdjFN+1hnKpyuNcbFbcg8D4umUL806YM5ZxhuhuWg8s+iiEvafXwmVYA/XbD+
	 6ntGmytA2QvkXWqnRWXyWFYApdigQPb9fp+2B+RAfogYCpx7+tOli00f4KJ48bHOraQrr
	 plpdU9FFCD05oFh6vogSOGn0Rmwzl+2SpiyqIHQmlD6lGCdVn5Q5DwUdEdxAFd/9Qkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="faECLY/5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C997B606A329
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C997B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=faECLY/5
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so3870a12.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:33:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796938394; cv=none;
        d=google.com; s=arc-20260327;
        b=MOWiSHTbEXAgRpQKs5+nyNOjaszWPce9d/cwP9zAbvUqo10PgTm7cA8UHRxc3STa9d
         fHKBAfKtlVPGyCFHaIBZrLcxE2ZhcegF4fRD950JXZL0xtfIP7D3QxIc15OW4/uYHP4d
         sFk1MUQogkdD2VJDQ4grNtfcov9/RDkbKgNVgPzIWEUa8fTBGkzT+eTP/+zJyxeujBOB
         asJqg2NpGxx5Ofcwq8NyBtgYWFDFQDqMVPM3+NR5IYb9Ukx8jH4UucD/HX4LcTP+GJrt
         9oYWaNLAcfPy6WSC/Fi/KI0EKmXC+8sNi/EDZgg3eB85qG1gUNL0yjTimVrGblVlBYvR
         bdDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nCzEkSR6WxRXv9NL0P+MXoTQ/sSN4R+9bmFpgiDDgF4=;
        fh=yHDbjWRd1DBRrVSkD0J63nNibGPiwGxs1zecMdDE5cE=;
        b=MBTZgGHJuaPtSN4sqKh/Hk/CwzL9msMROrI0LLShSp3+YuVzJy+ZfHEoQjFjUhJyN+
         rZYc2GvuTXYrhSqavl04AzNl2IJBaPZNYvelaqabN61gL3er6+zJPAaITsFO8j6Cs0As
         f8kz5tZAXVJXeL3HvsC3HqMj3FGfSK7xP5/QENavF95uT3UbZaR9ZNV7q5dabYJJ/xLt
         FGnSRUQ1QCGjxta3G6UoUnAYPHr93Q1uHmdy/Xn6yT8QBcdr6Q50fFhZLI/NnxxXgpye
         WPomJt0nrBzzFoFyPCqIDsjeivJAcAI3gNqcr2gzQ4XSpHXTLej1X1mPeWDGwkIbmvAX
         jZXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796938394; x=1797543194; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nCzEkSR6WxRXv9NL0P+MXoTQ/sSN4R+9bmFpgiDDgF4=;
        b=faECLY/58yoWa3x+5j10HsfCqDk6QTm3FYb0OpytdCz5z2wfVap/tx1mYrnCemYKlA
         O6YQGKBWOYs9m6vXiMkZcYQgRbFBBkSyb+rajEGf40U7DBBNJj3AgI9cw7TaTipF9oUq
         rBiq1NGScqvs/3QcBh7rSpU69RB6NNRvvebgwFaJUQueK4XBWMycVau7MESpPGbeVHTp
         642HCLJH+tZn8wGaG/cG7++xBXYVkKxFZkIxyExf/np5LsXN3ANCSEfsKOENH9jit2tJ
         +yfY4W5Iw8dWOv2fso3BNOeaRzPUy3IxeTbh4qoDNsK4G+b2j/I/llm3nZ1LiJXr21Ud
         pjTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938394; x=1797543194;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nCzEkSR6WxRXv9NL0P+MXoTQ/sSN4R+9bmFpgiDDgF4=;
        b=vN82qPiokujXPjzsFtDj+KVOOmTTy9mN4n549rbx53sJol+rCmjZEDVZRrVKS8KzFY
         A4lOiAZq9QYIwxrlw/ondOo0yS1LqIhFZtwMq9ucaF8xmwBNfM5m1BsSJyYjBfKe+I1u
         QsZVwg1gM7TKRmkEvfWcsFtaO3eeegzyRsSA8xqEFgL8EpbTCcZoedNQrDsxaNJ5/r/K
         /+AJMYVOSsQ33syDkedXhrlNgTujNkJ5dTAed/HAAVi7O43nwoxPFruxrhcQUN/fWwOs
         HQ3HX0WL3xv59UoIcGbrrRdWlxmRRxn6ec1mB/4SeEqq6gaWpv+wSqU52WYEdAXJ6M2I
         FjUA==
X-Gm-Message-State: AB4q+uGjGCm3/HPU2m2S8wVI1Jiksl3gp7IOqnVH6Yz68NDFJdgZH6qf
	oQo2GuSswl7OyKJvWMmsbtry8IhR3w0R8cBR9StM+NnnbNkfqpGWYAf8OOISH/bhh5ky948imFU
	5ZyYB6pPOqVoazntZaikiCkwUpMDJS81ov/7bqfNd
X-Gm-Gg: AZFdTZeSWrZxftAp8POx7QP0HWtpj+/ZPLLSVlonoL9Wz6+5I7f8TgDKqKNcXRFq3Lf
	reBrmSFF+jN3fGr/J7BCma7Q0lS9Htr6WqcrIB7BbG6HhIDhferEzyj+S0vSCk0RxraPXzdB6i8
	B1rDoH0s8B+55PIW/nz9QMOTWCLYkpkx967xslXBTit01M0lL5brnI1Adb/zkM/XIqQPQefapyS
	OtScCgVBB7IiZ+9Mc/6CCN8U5ePpOq3xb0YsvAVMsoZ0R6hDb2QKJ3O5X1JOEO+sQqpTOfLTAhd
	MN8/Vrd/Iq1+pFA6PCGPt7ryPC8jTCAmEaWn9FguoekwypYTAsNQ5xl+cnpfLFc5XZ0PuaXm0F5
	t27froP6Ke1c5sFEAyvlS7BYQYr6m4a7PNX90zqZn/Ygut+wVZNGnmSiFVSdQyE3zX3GI+k8Bzq
	kZ+H2IF9GvVwyZ+638IgVuirIloCs6c9lUib8l2FhbWT80XsxjZk5mqXYDAJFB37U+9OnJCQ==
X-Received: by 2002:aa7:d64a:0:b0:6bb:d5a2:730 with SMTP id
 4fb4d7f45d1cf-6c1a3858df1mr3552a12.8.1796938393724; Thu, 10 Dec 2026 13:33:13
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
References: <20261204231030.3815575-1-almasrymina@google.com>
 <20261204231030.3815575-6-almasrymina@google.com> <713a87a8-7028-49a1-8aa9-010b6df35cf0@nvidia.com>
In-Reply-To: <713a87a8-7028-49a1-8aa9-010b6df35cf0@nvidia.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:33:02 -0800
X-Gm-Features: Aa3M54rnhy591UZHpAn-DImC1uXE5qljWsYT1FIgifNw65GimGx8nuMWpat_quc
Message-ID: <CAHS8izP-1t5aB+5Ztbph3=igU6PoZ3r9yHVrBu5MRH4PNWJQmw@mail.gmail.com>
Subject: Re: [PATCH net-next v5 5/6] net: propagate busy status on memory
 provider uninstall
To: Dragos Tatulea <dtatulea@nvidia.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, David Wei <dw@davidwei.uk>, 
	Pavel Begunkov <asml.silence@gmail.com>, Jens Axboe <axboe@kernel.dk>, 
	Weiming Shi <bestswngs@gmail.com>, io-uring@vger.kernel.org, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:22=E2=80=AFAM Dragos Tatulea <dtatulea@nvidia.com>=
 wrote:
> > diff --git a/include/net/page_pool/memory_provider.h b/include/net/page=
_pool/memory_provider.h
> > index bceb5f7740e2f..82eac3feefc94 100644
> > --- a/include/net/page_pool/memory_provider.h
> > +++ b/include/net/page_pool/memory_provider.h
> > @@ -26,7 +26,12 @@ struct memory_provider_ops {
> >       void (*destroy)(struct page_pool *pool);
> >       int (*nl_fill)(void *mp_priv, struct sk_buff *rsp,
> >                      struct netdev_rx_queue *rxq);
> > -     void (*uninstall)(void *mp_priv, struct netdev_rx_queue *rxq);
> > +     /* Called under netdev_lock(rxq->dev) on device unregister or que=
ue
> > +      * unlease. If @busy is true, closing @rxq failed and hardware ma=
y
> > +      * still be using the page pool.
> > +      */
> > +     void (*uninstall)(void *mp_priv, struct netdev_rx_queue *rxq,
> > +                       bool busy);
> Why not add a netdev_assert_locked() instead in __netif_mp_uninstall_rxq(=
)?
>

You mean to remove the extra line in the comment "called under
netdev_lock...". Sure, can do. But needs a tiny bit of a rework to
make sure we only assert if p->mp_ops is actually valid. Thanks!

--=20
Thanks,
Mina
