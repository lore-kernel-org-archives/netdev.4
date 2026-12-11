Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796976036;
	b=ME9dru1QoCOhgO4ZtWCMb4cPPxHziMesuNElRQt/uF4X6IYuAab4gl6DaT1i3k9a+mgn
	 /Ax+c8Yr2LSp7SZIMpRmaqQQNzeJKg0aQouYQldnr1PXrBn3u6uuYGArU9GJnuwXfxUhK
	 VJ+Bt01vd/XCFqnqDcDY1ykRqFfDCzgpjprDDf5Pnm98XDFKM+ehlg6H17VanDM6IYAoZ
	 gUHXHIXqqCktb2aH+L6+1RPK0e1R7EtwYIpPP3a6seJjEuXBS7PiuJAqImDoJXnP5uET3
	 EO6X0W7qOYxs92uE/iSFtiG4o3FFJEECN401nU9Kh5qpQ9Fhgv6exXSpYnke7p1mV/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976036;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=dn0gpnb3cTmH4m+xJ+c4oF+WvTIvk42WlwrplLBLM4Q=;
	b=TdZSu5Fw5GIqOmhFHBEaJPZ+86teBxKg63mfkWRjl2z4N78lIiazBpfw2+4ELyhmPpJU
	 YRoK5iLTOdEZzS8CdJxahDaZZpNCT5LrkiS6AFCUzUpqe9xghO4SDLb4tJSj1v4uz1A1h
	 cSCRJ/WX/LQ2rZftXHEZFXZTennj6sd0inbY4JdHeeAlRbAXRjEqAjEdEADHcXEAP1C4R
	 R0JzAFRjioStjFYJx5GLO/DEdgEJkfpzrdnKHIibUjudRiA520P7HdEjXhtMIAJ5OddGG
	 fictNYsEXMivj95jwvAL92qzDyIrLgCDXdVt42bL4jmA1ZIyJ59LlG9ehCX7A6Bpskg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y8+Obi+2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qYBHRpqv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A6F7606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A6F7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y8+Obi+2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qYBHRpqv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796976035;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dn0gpnb3cTmH4m+xJ+c4oF+WvTIvk42WlwrplLBLM4Q=;
	b=Y8+Obi+2JmChgxV6PsX7MWTYqQxxHb4gtlxV4zRdZ4X6MmYzXyMD9HCog8exT37ORo/wUb
	s8vtePPnAGT6bPrTWRFq8qj0+GnzTYLEYInS1Thun2iITthsKPVSgx6Jl4HRziO3FDx20P
	K+1MSSfzQQsrGEeMR6xzQVQi6SnB1OQ=
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-623-K6ejqSmsNY6WAZ4mxZ78SQ-1; Fri, 11 Dec 2026 08:00:33 +0000
X-MC-Unique: K6ejqSmsNY6WAZ4mxZ78SQ-1
X-Mimecast-MFC-AGG-ID: K6ejqSmsNY6WAZ4mxZ78SQ_1796976032
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b74d3a1521so10835587b3.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 00:00:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796976032; cv=none;
        d=google.com; s=arc-20260327;
        b=gQ9MrlYpEpElJmz0K12aDN7pitTCm2WpqgvYVlDHfBgmWTJKit6nv+3bnDtW5csEV5
         NXFf4HdMC1uYSPaMeV0wfmcfkoRpohZ4AjVZ+oXozeA3QfO0XtjVR0E3sRrJ2m5hVr5g
         E7YzWWO0YiuaXag2cXrCO65UuSbTS3qqs6zNxX9f+E/VJm30j6fhsqzo1+V5LCCzeT8o
         td/uwYH9dBy+9Rw4PHUG1SQsSDeXk8dTPlZqgH/wagqyVIAgFKnKf10pO4fzV0YwdIjM
         7Uysq9d0Aex1g4eGilcSQi0i47XuklehYlIOAHCKPk6fJwTS3orizDkzeLVLr1wyte4g
         /IFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dn0gpnb3cTmH4m+xJ+c4oF+WvTIvk42WlwrplLBLM4Q=;
        fh=X8Ryr1+8oAi3FNWRjvWm2+jcqkFvYqWjsodhgM5M9jE=;
        b=EOGbEag/TmLZSjmTzbjAq7o8/llHhReQvEllcuR55Pt02Y0YmrRC4i7tgr0MpLJ45R
         vYVKY98A8oU2ZTxl4cnqWl4ykFwnaozAeYAFjqzihoQWBrARw+sWrzeiF/MJcZ2rIpbH
         dKu+8+brB2uz0DOakL2zPy11Zbgsw8Uyx+4wDXk7Yg5287l1kO5hxhLFuNa4/L/7xyC1
         xutZKYXwFU8o9wv2/Q0482BrEJ2uNaOFgwLnwZQ4hIX0Yw091hbruehkjiYzPW3QHKNX
         gKqVQPbAaV/K04Q45sk8lLJScsaDYCfEwlDcC1cKdIIpx+oLweULNU+Ss6WIXCCIRMzl
         yzMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796976032; x=1797580832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dn0gpnb3cTmH4m+xJ+c4oF+WvTIvk42WlwrplLBLM4Q=;
        b=qYBHRpqv61O2au5jXD6rffiRYKDUxrnZ1E7wJHGp4tWFqFknq7bxX6xdk3II/4HzL5
         LED1d0yd2ssR3BoCam1OkfHMz15BEbWF3VkU40AWVGZKMeNpHT7gIKH0P8aqhic3+4+4
         BUgOURUqIId6Py5UedIJM9mZhObLPr74QMhFQwUNW5LtjDKNMMt7gI/W0B9Vw9Yxrx1U
         cChgEb3tmmS1vmBcaFp3f24rMINcQYnFfgEbgdZhWzmD1YSAIMRUgNWq1zpwUcAJu9Gc
         XUVZEBenuYCcAc+eVMU+9QLc9bgbk3AKnO75gXRh7NnAKvwiJhiHjvSrSQ9QjZ8obb0x
         Qlkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976032; x=1797580832;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dn0gpnb3cTmH4m+xJ+c4oF+WvTIvk42WlwrplLBLM4Q=;
        b=YWoxxjermWj08rl0p+UpwGPwCH3UbGpa9APOXYekJK+Ahlr4aB791pUwwLYCNy+TWx
         W3o74//F8ras06gVvcDaKCm6LiPK1YkcwrsJfrpGi8V9QZN0eP+xRQw/opDtYsvErRcv
         CeGgXQhxtEfaaUuXIJTy2PNUjZOlrDIDmoS6oRlGklzpjBuMI8j4U3a0yIqvUPR2q75w
         h0PnErhjnpaPXccvHkTpKSn28zlBzMcTxsYObVwdxkj2dOvwm4XQH5opMa2K18iMzP0D
         XywtE3tQ7jWTUOeuSvrNfhSTzFt/d57YmTvDDQ3i+rRAbEf198q5MRjK8luMQ2eVcaD+
         NLjg==
X-Gm-Message-State: APuU4Z+vAAsi25GO6rHBptAH/dBRVlE1l05uH2szmxrftDqYgIYOoaWq
	h5+DHWUw43yNgaoujLYsMluuRGQAYr0hzcgKLwvG89gyee242w3/ME/ehRKgAWo7T1IHwa5KVlo
	yLI0dSOSJw6wHcaUPxF8bQkS1gKnZxW3uxUL0NGf1mwYyw/RD+dizKM0bYeQcNvf2npHmwoOJBs
	yv++pi2qW3Xcw4DaYPJyMu6PnKzhNEHgZR
X-Gm-Gg: AZFdTZe1WPZtiLq+mZMEU1s4WdW3gWIVWPqzr+r2pdek7Cp2B38Oiw+oynLTN++ROJX
	JE1UKFTEs/IuCkCa8wLgGZMJHL6dDh8ZZzFjloju5ZNs5c43SKqa0A9ibi8yHKzimUPVRC/aT+c
	kwlHt/Z9YTajYG57SU6dYp30Wk4vR3IS6YO/1SbAn0fNaljmU1NE7cVGArv9AVkRd17wZ+7xiY0
	xAfxCOMZ5eqQvJig++NkyRrSjVpjlrXuhW+imang8+44Wey2GuhEMIq06Y=
X-Received: by 2002:a05:690c:16:b0:890:c0ab:2303 with SMTP id 00721157ae682-8b75ea73675mr9831717b3.21.1796976032408;
        Fri, 11 Dec 2026 00:00:32 -0800 (PST)
X-Received: by 2002:a05:690c:16:b0:890:c0ab:2303 with SMTP id
 00721157ae682-8b75ea73675mr9831617b3.21.1796976031858; Fri, 11 Dec 2026
 00:00:31 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 11 Dec 2026 08:59:55 +0100
X-Gm-Features: Aa3M54o093NB3JmelhXFXp6Nf-9_ibEdttJzd_gd2lh5UAkJls5iYATVbgNduf0
Message-ID: <CAJaqyWfr1V21vrDMvur3sLeum=Jp7V87fikLAreGsJN-rveXcw@mail.gmail.com>
Subject: Re: [PATCH net 0/2] virtio_net: restore the receive filters on resume
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Haishuang Yan
<yanhaishuang@cmss.chinamobile.com> wrote:
>
> A virtio_net interface can lose traffic after suspend/resume: the reset
> puts the MAC address back to the default and empties the VLAN filter
> table, and the driver doesn't set them again. Patch 1 restores the MAC
> address, patch 2 the VLAN table.
>
> Tested with s2idle on arm64 (TCG) and with S3 and hibernation on x86
> (KVM), KASAN and lockdep on. Unicast ARP replies after resume, the same
> in all three:
>
>                             before   after
>   new MAC, untagged          0/5      5/5
>   default MAC, VLAN 100      0/5      5/5
>   new MAC, VLAN 100          0/5      5/5
>
> With vhost-net the device state is lost too, but packets bypass QEMU's
> filter, so none are dropped. The virtio_net selftest passes.
>
> The issues were found with the help of an AI coding assistant.
>

Good catch! It seems suspend is not used very often :).

virtio-net needs to restore a lot of other features then: rx mode,
guest offloads, coalescing... Do you want to also send a patch for
them?

> Haishuang Yan (2):
>   virtio_net: restore the MAC address on resume
>   virtio_net: restore the VLAN filter table on resume
>
>  drivers/net/virtio_net.c | 76 ++++++++++++++++++++++++++--------------
>  1 file changed, 50 insertions(+), 26 deletions(-)
>
>
> base-commit: acd9eeed81f734009a5ef96724962f300a8ec525
> --
> 2.43.0
>
>
>
