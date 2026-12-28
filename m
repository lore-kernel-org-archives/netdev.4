Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798484608;
	b=ZLjBbcWfUqq3IoBCbrVK4kH20byfoTBFv7dMS8uE5jwJZsGPZs3g5tfPk69J1ibwMemE
	 cE6rZfSvBZzhrdyKUpuFlIfN02SP62Wu8zgiBh1L/g7Qm/Z1hGiaYF/I6gYBk6+jpTTL/
	 Nuu11RQpLCwKG6hAJEhMq/1y+yQ/XHfDO8u1xtncp785WqQPjvC8J2klFOpGiork/bZp5
	 tIRKXYawec8QXsf98C/88vIbWG7wl6EqaPNIa3bSD4pYFv6Xg3p2ThcbWml+rPImdgG0C
	 KoLplxMGXjY3cP5QgQjECvt4UmMjwWY/74XXgUBOO/uscE0+AN8LveGOVvrq6F5qrtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iARY1/aulZ1JIDMs66qn6QlLH+t3jl5Lu0PiblVBUj4=;
	b=GDuIspe7NbfA2+vbdNGXr2gVfAHQMLy2udIrEq1vr0SpU7TMIurATzmC5vjd+rcuEmIw
	 XzM16zkaPI3w6UNiAF0MX28UM/xbgBSVKgGmdlwL0LK47wPOyHLCn8cvsI1FUZ5sHmYc0
	 UbP9VV8YWZwzFxHubJkvAsyO5iBhPIa306O1zWfSqCfggzWjwUhlKGw4Ri63FeFkYni2G
	 X9eBJJVa2YvI91lHP88Itfd9kbYgcrzzzdmLltZ5XaXOCofqjuhaKqO70lvqRPBFKkS5V
	 weIXhROhWcV+XjzffynZVd1tsbz9MP88hXcXv552+xw6l53avgSI1EcPAzuBkvtsc1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=iQfGiIIj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278F1606A686
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278F1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=iQfGiIIj
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso6733909a12.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:03:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798484606; cv=none;
        d=google.com; s=arc-20260327;
        b=kkAdvhkhgsgvfj/9aWmiNb+Zv+EbQP3cGnvUvE+6GgzOSWinF3gdAuqkoyj8AP00qf
         v6xhNOtFuTV7iDYqTd2GOpWTkPWXSybm3JPOCjoJxr2JTVRnxQls0Y721luezAx8u68f
         cZcY7bJSWCWDJM9CV+AVAt/DlPqtaGz/8J1VRYiG0C7Jgp2VmHesuMjBjRMkBcG9KvxR
         mRAF2ATKRiQpUdF4UZGm/H6U7AF1oygK2ndvhDMdLyPvo5XHHRPw45wNwPFLMFfNPPOl
         F5hgb7FtSvaMZhc0SJVgrHCcwtJsFMn8tLFRG1Prf+rv/b9a9/SaX3bjuR2u/W3D8TyC
         XamQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iARY1/aulZ1JIDMs66qn6QlLH+t3jl5Lu0PiblVBUj4=;
        fh=qk4YKKv3NfUQQtUHIrsafUHiFWwQ7/xp7PlfIOXAEjY=;
        b=mI1+l7SBGng5R/7WFDxUiMy5I0wCx6NhVezRbS8PNc/ZIpQZILLBQZMTtbE8BFYnQp
         Fa+StmAqwnqgBQU0mAsEwZQ99SWrtWyWkXEKb/wTOMbH8+zyjr1LeNU1WupIzGnE+Tqy
         Qsvv4d+9iZMpzbw+DNDvA9WvpkL7+eeEqMAH2tBwTtoGkC/+SY/v+1ulAbANhgyw7dp2
         +J2axGm3Zgav6N9vsZnE2c3iGOjy9kBxD0mjZXJqHuTUBW8aXQKJCdD5YvQGRAHtxQJN
         12kSqVbwyf/rx7TopZetokVoj0rMGMyjFM/p2s5vJAG4mRT16hKDsDbnZmLO33ELb66X
         VIdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798484606; x=1799089406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iARY1/aulZ1JIDMs66qn6QlLH+t3jl5Lu0PiblVBUj4=;
        b=iQfGiIIj4o7MvkTRy/3TpFc8QSk39pMG88nTXx8VBQpymej5wE4Eci+PrD6zQh1ukZ
         a2d0BAtotXqrPnq+fylCyzr9diFInDQNIIT7vU7GKbojo4U+TpLXmQJc4NoEtW0VXg4M
         69fSavhNRyee2vjmpDqKe9WleO7GjBjdoH09Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484606; x=1799089406;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iARY1/aulZ1JIDMs66qn6QlLH+t3jl5Lu0PiblVBUj4=;
        b=NpY1u7Qoqi67PNSurDtDL5SvhQ4grc+d2+TVsRHg+6NV90yFEPoCLDHHAWI+AVWj1u
         xIbVJRCopdvm3+y9ksfFUEp2yIv+lBsO0j6jJ3b1OQBxlKvYUsQjkoKAE8aIdGMLc9M8
         wiQIja4PgqFbnZP1o5XVLRFcxMeCtlInZQHKv5ReRCnJQLlPg8VIE4SUK1Qnm95pwdrD
         Gaz3SsqAYzCgetjOoLnp/bbDfhXY0i/YLwd04I2+kYztTe/eKwasLh2SETiYnj1ohebm
         VjPEAN698FVJej7Ud3mNiD8M9JNBJeDUUUyJK2v9Xp5bZYxZpf023NYGlZBIOIGCO/3f
         ybcg==
X-Forwarded-Encrypted: i=1; AL+hErGXAUJlfvOe0Z56d9CI/ktr+UT+56nCpc1yfFizAU35TKgKgTyQhU2/kIRACQx3mj6klQbCReE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgPgfk4ScKmP2XA4s87y2l4+5i96hijJN8AxB+N44+kxicGom6
	jvS5khIl0aAHBLsRfWJJsGCh1rEgpNiZRpA1+/7KRXhYvw3rvjreRz7QO/HLK7uSRMtzltYxAcs
	hIyGVoXR6HBXn0cdmZa1OgDkvipZ1SAZGRhWeglPH
X-Gm-Gg: AZFdTZcDVpMy2/eQV/hYW8tb2gOpv5XaIzgN7vpcsqNwZnUP3kMNCUT78MTWorDx2iF
	4+sdhutLRJRHZxyO7DTHWn/4hqa3f604E/ppubdDoiwD9IBJfDHZ4TOCQIEWXFqC9qBi2PeRydC
	F6aBYQbQC9G0S8uQq3PYoN7pd1umoa2AAPg5MvuMkkI7ur0M7+vvHHIT8w2FBtXc2VadjbJHZA6
	smtotKtGpaSRgT9ccD0fYxnUMJq0fWwaC/iFeGZhH/ensW9KlNDDi8eUo4b1f9zfcy+eXo5UCPB
	pMDeFFDJeGy8XA+pKpgnhSkQnnmJwsX/w1Pu1f9jzHRWIKAAmH0iQz2a/fMpfoWC7lQIel7L4MT
	Jejjdpgm29trhWGLPxhuKYsHiCzRDIZz24n/W6dbCw7GCk1xWUM/z8Ac/eHfRb4ucaniAh3fh
X-Received: by 2002:a05:6402:274e:b0:6d3:898c:3e5e with SMTP id
 4fb4d7f45d1cf-6d3898c7c97mr11884850a12.44.1798484606131; Mon, 28 Dec 2026
 11:03:26 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_6C12AC5A69314DAF5A28897FDC1AEEC3AA0A@qq.com> <tencent_676E2DF7C1541956F9B48EA6B52C08C45109@qq.com>
In-Reply-To: <tencent_676E2DF7C1541956F9B48EA6B52C08C45109@qq.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Mon, 28 Dec 2026 16:03:13 -0300
X-Gm-Features: Aa3M54oDGthKswigzlriYHXyw3R0T6_pvLcTL8oz7dxfitunju_RD3LqMp3vkWY
Message-ID: <CA+NMeC9Z3c7qZb85iAAVg3pkZSb8-V1kz9j4q+VJM58eVRAZNQ@mail.gmail.com>
Subject: Re: [PATCH net v3 2/2] selftests: tc-testing: add qfq reentrant
 qlen_notify tests
To: Hao Chen <pikaball@foxmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 11:28=E2=80=AFAM Hao Chen <pikaball@foxmail.com> wr=
ote:
>
> Add tdc regression tests to qfq.json for synchronous qfq_qlen_notify()
> reentrancy during qfq_dequeue():
>
> - 7e31: drop-on-peek in qfq_peek_skb() with one remaining aggregate.
> - 7e32: drop-on-peek in qfq_peek_skb() with multiple remaining
>   aggregates.
> - 7e33: nested qfq where inner agg_dequeue()'s qdisc_peek_len() drops a
>   trailing oversized packet.
>
> Signed-off-by: Hao Chen <pikaball@foxmail.com>

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
