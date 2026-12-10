Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796938913;
	b=zkOMk7iT2fsz6UkmoxOmTZ1+b8bWdw2z/BXCnS/DOikc0fBqQ35VGjlDQeR4WvnAkpUX
	 C+oc3mkWG7YvjlFCEEspfL46trhcHTRM7B731x9zCJI5xBdyGdVkPdVneHY2hiG7wB47z
	 LebrYm6BSPJyB6C1phv7xRv273fu4hqPAwiOt0lBoG5Ctwqu3Fb+OXi0EialTgs+LGW0g
	 CP/7oy7n/j4wizQBRTmINO9Tnss+/c6EzZj5EhKQzJXxy7GJYeyGN9sLPlNfUKcqUT2bE
	 WoNTDmeq/MviFGSJqtObo598oYFy7Hhe0MW8bB6h1kQNUtCUg1Lk7rs7L2EheKW49+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=zmtBkKfRMGhN6cqnV7fGB4S88XzQJL6g/EDzdaRKcUM=;
	b=0TbIzbYvmqgzXQvg/wGiC21M2O0xd/5dl8ikuSdYr/kXQWpex/5eUu5QN7uI+ClJaAbk
	 JbNX83mBKaD8VV1w4PZpta+tKZHF/mwQWYCLwy0wGtfrfCvkGOP2G6eqhWH5krbaXco3f
	 LegyQdmSt/NxqDd7hrwCm2EboM+wN1yp6yowC9U+rJhyHuCgSEU2qPOjApiSK5V5Dyvgo
	 2VIAEKl6XifVIdqQjyu16iFWrfWDDm6im/D1DvsGfkVlqWZvr3Sm0z62gVxMmarYzw9EC
	 YYRHAdJmKVxF83oVL5MXW7ENj6yXgfMW8vqd4khHegBgz+I/uV7KHNz0uAX0m9IsEow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZgygkWbR;
	arc=fail smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4551606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4551606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZgygkWbR
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so3707a12.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:41:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796938911; cv=none;
        d=google.com; s=arc-20260327;
        b=i89SZT+KWcvI4IMfaiuNLFJq4uZBiFL0xOArs8ejeubE/WOvY+43Ha9A0UAtOY7Btm
         Pf0AWTbo5U3q7hQHgL4IKbwGP/ToYpzpu5B/nv2I0s1ynzqVsdLPK+yPW8DVlOp5bsco
         2QZ/PPQe3/V7V8k8NcVeZspOcBxbXK/AOOi8i0LBXgPArROVzwKrVipJeBF8DNzFJqNk
         +hITXW/nceBEQ6zUO8Ta6gMPfvdvyhU3l96FoYZrjkV7oJiBWjlXMXmm0ELhL0osC9+o
         j4UkEKCuHt36GXG6whEM9NJba8Y3r3nvwZbHvL91PNdD7fTH8OCZk8R0rzTgcEtqCsUS
         NrRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zmtBkKfRMGhN6cqnV7fGB4S88XzQJL6g/EDzdaRKcUM=;
        fh=yHDbjWRd1DBRrVSkD0J63nNibGPiwGxs1zecMdDE5cE=;
        b=UhwZSD+rdu9qJiL/nxgotqoYMoqvPpa9oETEOn2m8qF83dXeAEZQwjD52gTKvoWTAp
         WGcifEMG23bMjxTqT1ZrKCKf8n6cqkDtvQBhVfiETyHhOJBPxUPmfm2iE1eJNx3sPzCn
         iW9X6i+HivUivBokVKtTTZsC0/RyhgEiUxlyvNWbH20nbxQ3scWH0eFch3HT8h7oSwHY
         50NHmGqU8dPXi9GBGxiGOyQzEA/tUUUALvUD8+VQV33J1R6i75XzAN+NBfVWakpRzi/8
         kH/swyn1JWT485ETgsj5nRFheD50zMu3WCmc9aDOcz1v7Y5cXVaucdCCykWK6nSfMbjB
         7N5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796938911; x=1797543711; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zmtBkKfRMGhN6cqnV7fGB4S88XzQJL6g/EDzdaRKcUM=;
        b=ZgygkWbRBoqcP7U7V8zook+XOB7HFJEZvrXgXD8LDhfv815n5K6OflbVrhtc0u5eUL
         13Vtn+tQEPAjP5wXPfUaweYhyPwdqDgE5C7G7QY71jZJzZGYGJM0+AJcJAQf6Rk/LKLS
         E1l2Ol5lX3e7TNZ0aO1vdOV/c3u4W0wk9hxMiC83jmy8JyvsvcxWO69B2nD8nTaQcn7P
         IB39F6AQUj7AtPBGYZdG3Qcbj9Akqu9c9fvTJcW9ILPcQtX0pktmfvD8PmpAdvLd+2f8
         9YcZ2aeLXzQ/Pto3MVR1WVPNVZgk/jjDN+mjxahPEnhEaeBZvPhzxqsaaL81aJ9vGHeD
         AYpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938911; x=1797543711;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zmtBkKfRMGhN6cqnV7fGB4S88XzQJL6g/EDzdaRKcUM=;
        b=IPjd0n9pBm3+MXXYDWE7Yl9sNhWo+ULCdm0/fKx/8c5r3P5yBZl5qcp2crv+Ofr32F
         WQ5/hJqLTVIK+KNvCgi4pUE5CIohIbpS2mVstXJh938vZYeSTBetkAfE706L1EFjyqYI
         NRFiPwUjaCOBkRNSrMPHE5TAl932INmsITL1YTNU4ea4sn6epYhht/92/ucWHACjU/Kj
         UuhRQ0TPci8ES0CcRb5Wc6WCe6AgW/hSIo7OVus2wTv2aBJSm3GDdq32qtf6jKMZeZoZ
         M3yomr3+IAh3O7bHqnWfK1HLiCrz1CoAiMt5kKskZLwOw+sj/tf27HdLpqf+hb0/0OFV
         PzrA==
X-Gm-Message-State: AB4q+uHbm+VfoEH+oeurBIwsq9s7a285q7thRwCTQwUMUzgj/QlwU03r
	GaaLULu3IPDbJc5lxs2sfKKBjYHB2gBTfCmI6rrF7KnA8eM9CKQeRTKgaIMACvLfkN0RCDjKcT7
	iAmpb0KnqBOAkMM5rOyBXyO7/KVtJbgq/5c8t0KxO
X-Gm-Gg: AZFdTZev3p9FaJ1/gayH3d7RHxbARjzX3CLZnooIE/fneNfOxeGAnqtal+Uy1Cp7HHz
	FcTGJzetBxdLG4XECmFHDdi8vzg6ZtLSie1XyGEPoHqPBwAeZana3hhxt9VZof6qzYWnEFdHyUk
	5Jd7RoEfFCU5DsI5W0nnPva1klwAZnXquFBMwkOlDU6+pUPH0cvh8AxSrKwcW/IWOrQ1A84OHLa
	n6RXcOIYknffdYyPSwoOxb6bpoCC3mDJzk2wT1GcMGh2EzIgPdLwfbn+SJEgwKnrC714A8hxWXS
	9liMf1gRxW/aV/VMDzzp7//2XDjDN/sGC2/so1vXrHa44N3frhCJ9Mku7rhRqAh+1XnBBqGQ/RP
	yUpwCJeFZZEaZdutWWQ2qZ3tx/8rUcJlyTZINXvbMTAdsZ4ResoZpuH2EVX9mIVZiwVfBJ354NU
	BkPJkZJzSOl1z9MXzpnv5WR/B7V1H88zIhAnMzAOfsdGBOEvur4dXEE6cv35muLqXyeVvR3A==
X-Received: by 2002:a05:6402:2387:b0:6a6:7385:3eac with SMTP id
 4fb4d7f45d1cf-6c17baaf704mr11391a12.11.1796938910576; Thu, 10 Dec 2026
 13:41:50 -0800 (PST)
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
 <20261204231030.3815575-4-almasrymina@google.com> <db7a3eec-eba4-4d51-9eb9-94433a27bc2e@nvidia.com>
In-Reply-To: <db7a3eec-eba4-4d51-9eb9-94433a27bc2e@nvidia.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:41:39 -0800
X-Gm-Features: Aa3M54oabIsS9GgUQbXah7XcrdKCt-EBjBMzuDe0GxjRSInyhG95DeJOrdZgDoc
Message-ID: <CAHS8izNkQVLAY5rvYJogdZJr=8sx5xC-69Br7ad09TVS-JT6iQ@mail.gmail.com>
Subject: Re: [PATCH net-next v5 3/6] net: devmem: resolve leased RX queues to
 physical device on bind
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

On Wed, Dec 9, 2026 at 11:38 AM Dragos Tatulea <dtatulea@nvidia.com> wrote:
>
> Could this patch be split in smaller parts?

Sorry I don't see how to do it. Most of the patch is adding the 1
helper and integrating it. I don't see how to split the helper and/or
not hit the -Wunused-function warning. Do you have a concrete
suggestion?

But I can slim down the diff here per your comments below.

> > +                   net_devmem_dmabuf_binding_unmap(binding);
> > +                   WRITE_ONCE(binding->dev, NULL);
> > +           }
> >     }
> This is a big diff. If you'd use if (!READ_ONCE(...)) goto out it would slim things down.

Good call, will switch to `if (!READ_ONCE(binding->dev)) goto out;` in v6.

> > +           *phys_bitmap_out = rxq_bitmap;
> > +           return 0;
> > +   }
> > +
> Could this loop be folded in the code below? It would yield simpler
> code. Also in the caller (no need for a check when freeing phys_bitmap).

Folding the two loops is awkward because the non-leasee and leasee
paths check opposite conditions on rxq->lease (non-leasee rejects any
leased-out queue and returns without locking or allocating; leasee
requires every queue to be leased to the same phys_dev, then acquires
netdev_lock_if_alive(phys_dev) and builds the physical bitmap.
