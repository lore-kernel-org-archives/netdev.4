Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796937924;
	b=XC0tUCZeSCCdlIsTnFVabIgimJLULfMqtifvpSYfJq5O7b8O7/X7Up9QlLws3+LWHYTt
	 HTILin5ZjFEYo0FzrNnqe+WJlrwShWKZjX7DyRCg1PzsN+6vvExuS6Hhfz/Vh72FCl1/c
	 gaVpgVkoMl7XA4qUcQKa40v5IxC5NioXVJYZapWYlfzTzG6rUueHQixMks3KkpwC38F6k
	 zFDOSvgLbIHC7r8xiH1jbp+lvVB4AFzyJyKAGdv2Ef8rKY2qBV48Y0JWt8Nlpygkau+TJ
	 n1Q2aJl9gNSCkl5UxS8bhLmdV2pADIB8i5qQLHMUNDwflxOAnL23KI1WFI08pFe3hdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=LiuaqpC7mL5lMJ0/mzY2kooUGxY2OM8/a4FF759HEjM=;
	b=Qz36fZd8T5s0YLuUz1VI012jL7L+f29OTnrZOicE2BBO05YKyJ+ExF2rJVO/txOAX3gP
	 q3i6QOAbzMy/JzgYndlC7PehdBK65lHoGXK4UmgaNvwo0LKcE2kZYSqqy+hk0u4BfUJDU
	 TrohFrzkORbsmgxJ5KPuoL5wKSmoUsVSEBJrve2Qg46qcYD78QLYnKHPvYs9Zltws7IbN
	 8XCzqRKCBEq0oI7mIpwdJ1KeFYmHAQ34JIPbTYEjPh1JCFIgB/0M3cPhRNAH6kVRcJQO+
	 D1Dy3UVQfFdar/vsWTQhStkgSIBQznQxE+bHXcCwZArAUPpViv+uoSOCNEi0YjolEqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mQ2Z8dgE;
	arc=fail smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB6F606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB6F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mQ2Z8dgE
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so3770a12.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:25:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937922; cv=none;
        d=google.com; s=arc-20260327;
        b=dycu7J//Y/G2Y5a+aQQHDUsC3R0KeUUwyKHYDEHZ+5viaMvjZyoqHyc1qtKjOVbXLg
         nhtckLaHpGyVDFdqK8Dwm1qo3yXmTeDjmodEzVznCHmFVYCrMInRzj6K2emSZPQhkJtZ
         rYE4tOjtvI9SqgC8/BBT3BG1CajXJUjK6yfIgrnxr4KvN1WmQRFshQdcs4CRn/6SdC0y
         j3H1pQ3+8yIWUmPI+pK7S5uavtnDu+DvPieav3BQQGZHxprR9F7YNgaCfpFoIyY6dT0H
         Hi70lmQhoEeOdNZCWS+1yZOg+4txuF0YiFolXKSh0E2td4zUCHydCjVqMHve+s/5YcQk
         cLxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LiuaqpC7mL5lMJ0/mzY2kooUGxY2OM8/a4FF759HEjM=;
        fh=yHDbjWRd1DBRrVSkD0J63nNibGPiwGxs1zecMdDE5cE=;
        b=SPAdKTQ0OfVb+OVXc/8UrC7BTuMWf0pYWecrjZ95Cq/32yfeLdzS+Xc03ox2OV3KPs
         I47hpWhxiAvQbLDGQnpWmGnZcQ9UniHts99V2K/tu8UzcAG6NXjryn+9bwWsosoqhijk
         zD4colHyufoBLYSqCTgZsT00vytf5u/pfPsl+1ng1ebG1TmdB3mVIX87ZiN7Z9GsY80I
         0MOFpg0ewv0zkXcmwLxsXJcIefTHkmpbmAa+9C9PbXh5RR7xXGlr12FTfr+BF+JSAJCi
         d7jmElHiLJ1Y0Ct+Xa9AkToL11gepE0ld0U2GLhbQ4rYwY27qlI30Qkgu2T2n+tBn6Vw
         WYLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796937922; x=1797542722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LiuaqpC7mL5lMJ0/mzY2kooUGxY2OM8/a4FF759HEjM=;
        b=mQ2Z8dgEGL6CZszEQMYpXDc32W+R8aFkAwU6wf5H27vkYRddCmiHaO0mKprXNwIK0z
         noOXEP2bkpcQ0awFujvb4+NADZgPpEhQ2KZssQxX7cdMmdk1S15EqDHIhqFyA9IDT+jR
         5ZVrzWIrAkznpDQyhWyvfWDiLPv6Gj4jgzPCStF20ceLswLLpC60X2GputHttbEvbMkq
         RcnR7gxxDfMXvz0UP4h2Atfb0Aye+7a8YtjYCDQk+7Y6S6jnCzQ6b+BtPdSJf39U9fSt
         1Cr1dv2TMYhnMnkK3dJySfrfhU7xt7CjsOmV2sBB5Bo5MFsps0uL79fG0uhbzJj+QQll
         o2XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937922; x=1797542722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LiuaqpC7mL5lMJ0/mzY2kooUGxY2OM8/a4FF759HEjM=;
        b=vilj0Uu0eHOSmvasoro+8heFow0YYHReVeJKyEyGNJqCaj2eQUysP9hMnyUY8U6kqy
         x7lUpJGAWDu+0H62G4U1LivDeLMnhd49AVGRQfnao1uhrVChlEJuWPcm0dWC9pJbR2hi
         nvCt1BW85s4C9mOzg5QOnM6lsPAxA1yFDhXJBdeRWiOI7pdo82wBP9VKPycjCzZrkTpr
         Mc9KNjzzwco+ysCCmNbhkAN9sMmJnx1ntDwba5rbWYmyUjPQuU5LOrIvoeq9WXg1FfWn
         cHpvPTpxRFheDB36TslW0BdsY00X/oR8lCH5c4wlyUwoKWOH5XgyGUCatEFeBeY0+HtH
         V1uQ==
X-Gm-Message-State: AB4q+uHShGD9tPsYnEjMs98fRWjUejwqm+gn4L/XLvY9kx80ghY9cSYL
	/1UPFop9Ac/XiolZuDmT7V1Y1AuBV+XQge/6MDaF12SsqgV7m1jhbPPS3Yc1RIxKDIv8tfbHtHa
	C8Cx5O9qy64oQy+EybFBSi8EiVxxEAQimg/WgjBD4
X-Gm-Gg: AZFdTZeCZjb/Ck5A2+7FogWI8Aq2TXYKNxtjwkETQJfjAJ/wmr5Er529UIsTTIsLiJS
	Mygeat7xBRwoFdQtEaV3oplPlYqam0yukTMMItTw71dULa4/MfMlojYLmLMDSXQ2qC4KeXNb+xW
	3MwY6qIUnwzZ+rQqbERBsntG2yI7J+r8sYfsep84FWlmJ+10HiTj3PXzLo8EuP8hvzzOTaB+rd8
	s1kPbuyoB5hr+XLcu3bG1AB6/V949/HAhXL2dYGuXbPzgcK70XZvLeGeGhes8rm1y37UaHrhnI8
	7qbpoPGXBx/BQVmJgdakbWavfm7VjGCVwUloYT+r/24o4/+eNYydZoBtIRHjDFEBl2RD16HRgpc
	g+Dlw1GMTHLcAlY8zMmJ0CKk6S6IbkKvKtXkl7q0FVEhDqslGE6O41RIIRv0cohsozU294H1Ew8
	j4IBl0qFdpInFrmgNnLgigg85PU52lGuaE6L4ndDqtx7myElYndzQhNCueOKJreo7BiMXAMw==
X-Received: by 2002:a05:6402:c4d3:10b0:6bc:c22b:33b with SMTP id
 4fb4d7f45d1cf-6c1a327edeamr2281a12.20.1796937921680; Thu, 10 Dec 2026
 13:25:21 -0800 (PST)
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
 <20261204231030.3815575-5-almasrymina@google.com> <a54906be-b073-440a-935e-6b2ff5897b3a@nvidia.com>
In-Reply-To: <a54906be-b073-440a-935e-6b2ff5897b3a@nvidia.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:25:10 -0800
X-Gm-Features: Aa3M54oFeH5n3FLyjJFxGTM4EmUEUPG4mAOPI5DTfeZ9czDmNe_6vT_UWeBGmTk
Message-ID: <CAHS8izMHw2KafqxGT3hXJfJFRQ9jWKhYFbyfkiOpL4DYvB21Rw@mail.gmail.com>
Subject: Re: [PATCH net-next v5 4/6] net: devmem: synchronize and unmap all
 device bindings on unregister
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

On Wed, Dec 9, 2026 at 4:11=E2=80=AFAM Dragos Tatulea <dtatulea@nvidia.com>=
 wrote:
>
> On 05.12.26 00:10, Mina Almasry wrote:
> > net_devmem_dev_unregister() currently has three issues when tearing dow=
n
> > devmem bindings:
> >
> > 1. For TX bindings, it clears NET_DEVMEM_BINDING_LIVE and immediately
> >    calls net_devmem_dmabuf_binding_unmap() without waiting for an RCU
> >    grace period, racing with in-flight net_devmem_get_binding() lookups
> >    (both direct on dev and leased via binding->vdev).
> > 2. For RX bindings, it skips bindings that still have
> >    NET_DEVMEM_BINDING_LIVE set. If an RX queue fails to close while
> >    userspace still holds the netlink socket open and defers unmapping,
> >    net_devmem_dev_unregister() would skip it too, leaving the dmabuf
> >    mapped past physical device unregistration.
> > 3. It checks !netif_is_queue_leasee(dev), which is now obsolete since
> >    binding->dev always points to the physical device for both RX and TX
> >    bindings.
> >
> > Split net_devmem_dev_unregister() into two passes separated by a single
> > synchronize_net():
> >
> > - First pass clears binding->vdev for any binding referencing dev (both
> >   when unregistering a virtual device and when unregistering the
> >   physical device) and clears NET_DEVMEM_BINDING_LIVE for all bindings
> >   with binding->dev =3D=3D dev.
> > - If any bindings match binding->dev =3D=3D dev, call synchronize_net()=
 once
> >   to wait for in-flight net_devmem_get_binding() RCU readers to finish.
> > - Second pass unmaps every binding with binding->dev =3D=3D dev (both T=
X and
> >   any deferred-unmap RX bindings, regardless of whether LIVE was set)
> >   and clears binding->dev to NULL.
> >
> It is hard to see the forrest for the trees. It would be useful
> to rephrase this to be more focused on the main ideas than the code.
>
> The code is clear though.
>

I actually think this is pretty focused. I'll try to make it more
concise in the next iteration.

FWIW, some folks really like the extra details in the commit messages
for better review and for future git history lookups. It's pretty
subjective, so please give some leeway :-)

--=20
Thanks,
Mina
