Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505967;
	b=RQpiJmb8RhsGiXKaOfLjhiQzISR8Sy2eXLzVZWqT4+DnYe+IQmuQEOFzlJNhlFkZiiL6
	 BeKGKaQ2ZHz9jzzGJ8ivxmjjXiR+WadX3uqjQ0eQrVH9aWCRCAcmn5sHa/OSQ1g4/bftJ
	 z08hnFd59pLKI3HPeEQaQ8lxZWPwrNCA6UCNWqVygDtPeWBnj2xfBn3Q1xB4FyoYElbVL
	 nPZ8HhORSxNPx33rZXR8OoSpzMYkBy0oKnZ8q3xinTMML+QF/6Nfu0eGX4m3w3lgXC9tb
	 RxBRj9SxDQ6K3C4FwsA6o1tnb+1emz8u6KeMEm3CBDZhHQIvvfOIg8nW1gOOgwq44Ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505967;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:In-Reply-To:References:X-Clacks-Overhead:
	 MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ZxXSnGoTg1B8wuR9fch00Tuf06FN8IGzxGR0VchpHzk=;
	b=gWbBYjxiYbgs5JGUHIRDgMAWxCscbTcY8cEog9jI2NnB9uK2tLYWhj+OPdA4q4wovLfK
	 S0rIxQJc489xVBAZjqJ/5EC3QeI5/zET1CXSAX0WmWWyZw1VtuXN6UrsbCIMRRUkJfAcD
	 s9rFWSV38nv3jZ1WLVRjPMLkMMZF11trkA5XDnZ6QkHyor47fMmTeDlnABf9KGsfgB6T8
	 yoywDNRcPpKFiv+FhA3o54WnTPapZ3/7zpNDcy4Twvt/k3/INOrM6NOTwX0mlSHeV/KGn
	 pUsdui1brjacfSvfQYdOTs4DowFy0+xwcdnCPjhAZbjKAatq3/7eUbSFVIZ956+XcDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A93tfDTL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Ba2xE5+v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33254606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33254606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A93tfDTL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Ba2xE5+v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797505966;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZxXSnGoTg1B8wuR9fch00Tuf06FN8IGzxGR0VchpHzk=;
	b=A93tfDTLMe8Cj9y/9Xyi5ztcGaXm251/Ravwi4VZL8J6dkrvYoYfO2juw6Xn6FIx2G9ZvX
	l/LRR9L7v8//Z82ieCCBECaw7tG2JGPJix0ET2ggid2yfwnzZNO4KxXF9YI/MP+bbMlHqF
	iFGlj33WIe2FeRRYA+xhTJSmHDqduMc=
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-74-JOVk0_koOWOiTqaidlJF9w-1; Thu, 17 Dec 2026 11:12:43 +0000
X-MC-Unique: JOVk0_koOWOiTqaidlJF9w-1
X-Mimecast-MFC-AGG-ID: JOVk0_koOWOiTqaidlJF9w_1797505963
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-680b486ec24so786237d50.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:12:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797505963; cv=none;
        d=google.com; s=arc-20260327;
        b=P1caaIDibKw+xjJsC9r1prvaSCb4h2UaamEdgnd8D4VjjxZiFk4GDXx0Lmq9KHmP9N
         rXVxgoANpfUHoyfiZmvT5RAboaWFX/2njtsA7fogjVO5Gd0ah0n1qVx0c6d7ZayWnoqO
         BsEMqk8p5iosY5fHskd6zXDMJSEmldIffGwHb6bUmwl6WNKaAB2r4t5IXqCODxs/HQRx
         CUOnZIq+R0UOTlur4jzxTV5i8PSOb+UZ1UoGWrd71Y7CmqqiWOBU6Qmv0xoggTDWDIL5
         2XpzgePKKeH2JBwPy7g6T624Wu9adE/uTz8mQZP0Ex05hH0PZbUFJirabjFoMiogQ3vX
         PCSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=ZxXSnGoTg1B8wuR9fch00Tuf06FN8IGzxGR0VchpHzk=;
        fh=EDEhhWNdcV7a8zKFjKm22n/eRyYVigznXRqAI3XqU6U=;
        b=oVNAn1tMH8wYpAP7utPf/dxC0xTXhJv1QaqiI51wlf/xw27k8TwzUBlwCZ+Rwd5z05
         k3cIpz8slaCWU/tpc8Cx5cuBQcMKqZe+IlfeeLFEWBevUkEEdHpaHgrfO4L7cGFuSi/5
         GCtVuSrCBzDO3xFJOQbA8tRt7DpCMzH4APProdzdO01uAps+ckj1FbOd0DimJHUowejA
         3kjEJHrrvL77mpTFyAR8fs/mPjowV5+h/7nTEowjtre5QOZf7/wz9qxOgzZlOTfRUaQO
         0SW9lTFHjyTo0w8EDB8/G8z7aBtOacnB2XGr6Qhc7ILXRfc9pAJrUaxIIaqPCwVbFT9A
         6Ujg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797505963; x=1798110763; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZxXSnGoTg1B8wuR9fch00Tuf06FN8IGzxGR0VchpHzk=;
        b=Ba2xE5+v8sBIZTX8WsTqT8eUBHh3yZHfzAHloDxjkTSTo806Sl/ajO57D7UKq7kDNg
         suMZV3m3ibZL4ChPBViBPiVpB2iIyR3M3wyFIcnLWSEtstOSFL2i9hIxVo52jGIWDEtq
         N6ExQRz6BUSUIV6rFxhaAFrSZ4JbYTJEe2NwbEVvVe4Hc7vkK3f1lh9HMbqXstEJUVOw
         Dq6KaskeCDCX83kSwQMojtr4TPRV3xuC0tJwpOfqOYHRLAxv3apcpnkzy8etm6qqVXTC
         2/Fpy8WLO2Dbdo7SejTU5022JkM3c98yorlh/EaXRGR2COkPqEkBe9qQH0O7NV5pFdtL
         dQpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505963; x=1798110763;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZxXSnGoTg1B8wuR9fch00Tuf06FN8IGzxGR0VchpHzk=;
        b=1/XmZLGeBunSbhEI5ayieUgXAbrb0Vxth+1fXddkkxg6OIkNt+SdfiDzlu7V5lVTqK
         FgseR5bNrTcDf06pWCsY+YOYz4Wrk00fqnMqDZqA20Waxs9N/MVbaBtadqCr7ha3xqxE
         Zm6X8e1pygUYgjPPpRUaB7Y93KXmzD2t5ub1QUIlqffkt/sGq64BgTPFFEZ0X1E18pdB
         3lfUwfsVlPXd8bJo3phKw+lsJYjZA2/iuJ+zrnNDSWH7xD3WNMHLV4Gp6hU+w0JvMXxd
         7uNti/+j02j4caITgRXBfITR1k/dDy2SXxEm2NcGvJgTpbPHXXiZp8lFg8NImkWPZArF
         rw4g==
X-Forwarded-Encrypted: i=1; AL+hErFbcaa0sV40WvC+9Fyspt88zfjM+NIeuCxeRyVwObDlRdUFFFKeSIoLn9JJW0kVX7MmCirJ3R0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVL3viYR7HlocuGGz4gQiyR+MaJmAU0CfGxwvwL9qd9FbOj2cv
	E1ooBwDRXDWHhyS5sdEZgOvw3x1IQIFoDjaSUX6VlSL720JfZpIozlgtXdqLmuUQvm/eV32xfOY
	zti9KDtXMdkmCPtIBjFsXg8kv0cdNvAsO91EdkQvCx0aaNx+RNsyccG/rnzvdZCia30M7qSvG9m
	Zh+n1htc113B6U8oa92PS2EP7dtxLz+qG5
X-Gm-Gg: AZFdTZe5LvR/CTn68rIYlqwRSiYXnQoGklIl12Pv4OcuSFOK4CoQVdhoirGmI4FKJtI
	IC2MnAi+8eWj9Mk6atBIuFed7Bris4EiviI6JRKBoAM3kpPNpzZj+gxWmZ83pED9fLVr+gQG2bw
	XK/WgEQ9B9tO75RoUrUjoreSCqoFackpooOIhTNktRnh8Abk07WQaXDVcr2ncBRmYdpaMuvN/no
	aRiMdaB3Ttv6dYjaJIgKL1nR1s=
X-Received: by 2002:a53:ea06:0:b0:680:95ce:5970 with SMTP id 956f58d0204a3-680bd5de967mr431989d50.69.1797505963285;
        Thu, 17 Dec 2026 03:12:43 -0800 (PST)
X-Received: by 2002:a53:ea06:0:b0:680:95ce:5970 with SMTP id
 956f58d0204a3-680bd5de967mr431980d50.69.1797505962812; Thu, 17 Dec 2026
 03:12:42 -0800 (PST)
Received: from 657599494174 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 06:12:41 -0500
From: =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>
In-Reply-To: <20261216135236.1959324-1-hawk@kernel.org>
References: <ayCVeKTe-SLm3B7A@google.com> <20261216135236.1959324-1-hawk@kernel.org>
X-Clacks-Overhead: GNU Terry Pratchett
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:12:41 -0500
X-Gm-Features: Aa3M54oocVG9jvsjndwLARhe-WflGF086wtq4wI1ZfCdFnX-zSdGh_1BntITr4E
Message-ID: <CAPB2EApxm43iKp6sEa-6tx5168g19tvwGo45qYQH25eg5VUjow@mail.gmail.com>
Subject: Re: [PATCH v3 iwl-next 0/5] idpf: Avoid IOVA exhaustion under DMA-FQ IOMMU.
To: Jesper Dangaard Brouer <hawk@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Brian Vazquez <brianvv@google.com>, 
	David Decotigny <decot@google.com>, Li Li <boolli@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, Mina Almasry <almasrymina@google.com>, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Jesper Dangaard Brouer <hawk@kernel.org> writes:

> On Tue, 15 Dec 2026 10:20:35 +0900, Kuniyuki Iwashima wrote:
> [...]
>> It worked without regression, so I'll switch to it in v4.
>
> Before you send v4, please add netdev, Toke, and Mina to Cc (added
> here).
>
> Patches 3 and 4 change core page_pool and netmem code, so this series
> needs review on netdev. Toke wrote the page_pool XArray DMA tracking
> that patch 4 builds on. Mina has been working heavily on page_pool
> and netmem, and can help bridge context on the IOMMU DMA work.
>
> For the newly Cc'd folks, here are the v3 links:
> - Cover: https://lore.kernel.org/all/20261207090747.2862150-1-kuniyu@google.com/
> - Patch 4/5 (page_pool): https://lore.kernel.org/all/20261207090747.2862150-5-kuniyu@google.com/
>
> I plan to do a closer review of the page_pool DMA unmap approach once
> v4 lands on netdev (or here on v3 if you prefer).

I won't have time to look at this before going on holiday. Please
include my personal mail address (toke@toke.dk) on the next version, as
I won't be reading my @redhat.com address while I'm away.

-Toke
