Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537248;
	b=sD7b8/Uzd1/mhGyUn0z1KO2PerT4kAqEYZzd6glsr0xIjadh9UqvgSA61xS0oV9f1/xs
	 iu9SY5ldi2jaCpZGa4d85ljDymA9MwpBn6t0ktknuzUMEheOBWOoA5NwjhFRcpaYp/w67
	 0scUgqMn78vtjFC9PasszA3xzDHSsyQGx3e4U+WJlvYhX4RmEhnxv1xh6sSaqtegqf8Qo
	 mGtP9m1JFhlDDTuIObpvsEKSa+DAj9+UuMYMp3Ze3goYxFgQqkmx50AQ7ugAZz+dnabSa
	 LJX3cODw+hIlaHW8t1OO90NkyrXBDqpD7BFhhTfZoP63PfHBqgPhKGD6nzJxB1V1yUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yiRVeo6uUjl7n+yYKXBuqTLyPAnq7HpHxsvFyNGzh9o=;
	b=f9V5jEYEpjyXepBOc/xVhtHo/dtkUfjYyFYp8BLlvivoOZuRsHssp1rnBrn3lg09Axmu
	 WnxI+csqOCWm0+7eYcIKsDeMbTHHNHhWrhikHOq2v8bVqmNYQwgJ1lxfsiTwsh/pufcVm
	 bXR/u/fBU5Z+XrEnbfwMLsixnTozIlHus8IWY8V425MaKlCLfU3cy2v5RhbmVhXMM5uKK
	 uZViynTNVbgyot04FTB+gaMejXGkFYeGHqb1yciuvzpBiioTAoQJkM1o2+gHw5onRAd/s
	 5VxQu35GKt3joJ4QAIdk4zzcR5Zk2D8mbWoj9WRhUIeqPXDrgSGjshHr14ynmjKa8bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ljciZA5j;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2736606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2736606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ljciZA5j
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923d5f78210so20101196d6.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797537247; x=1798142047; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yiRVeo6uUjl7n+yYKXBuqTLyPAnq7HpHxsvFyNGzh9o=;
        b=ljciZA5j9LF5WQPGQgvAk4PheBVH0r+aVDKa2uBNvOj+ZZ8LrHjMuvxvWLCVwwj9Bf
         5E6VEdCLNQys/5Dn7C/xbZN5MWmIfKt2btiCy8ZTiPayds2ef+srhYFplVx/9ulssLPb
         6lqbiX6O13YkAHQ544tI885+HXRzvlkaQQnNQnb1lGLS32q3M/jMgyGcyQqQfdJRBBVn
         rD/v61CkDjde2bUbyrVoSOsjzl+e5/ITWr/0bExri+c7SIg9gYnPBATxeOWiUsRVwme7
         cAguXqkRndPjdM4hvz93BI2ohDP5D6oXxS7WmflI98jgMUfo0MzMzawh9mLU5bSHZNfu
         poXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537247; x=1798142047;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yiRVeo6uUjl7n+yYKXBuqTLyPAnq7HpHxsvFyNGzh9o=;
        b=hOYXScK9rTms4qoGhPgC3Kf8J5LBtfUSaW+mlnoNPEM0Zs3HYhR84WinnJwMEmNXl2
         V7B4tLBr4fihd1Q4k5byAKoa67mOcx6q3tqke018DIK3YLu6DnZyC0uTor5qAKZAuv0Q
         n0CMbdrGtRYKRA1hOG4Fr1pZZ/aZQptfSY3x0uvZW8B4aNKRnjxrMpnsh3iCZdGIXOQt
         8KqWI1xdxYkN3/RnNHSrPng8g96/uc+Bqekyf208L/v7V//k7NznWQe0GJDKA5qR6Ij5
         epuFuCUMO2rrBn0F6yASDVaen49fxvzipqfn6p7OPTRumBY1Ho2VB4kYPhq9uwzdKrn7
         xdNw==
X-Forwarded-Encrypted: i=1; AL+hErEndsDKfv1btaxef3FbEfWKzcUy3CfytCA2QKbK1Rb9LezKrB/9IxTE/Brfn3vIEO38VkbWSKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhzikB8B6Go/gP1jBHFFn67NZ2jOfimcBGgjIcgQzuWhZmnt+Q
	WyuPNeZN78yVNqLeEbZbyiGVZs0rj3wJlMRy0XVSXHHNvMGI76hfcOyELd4y4QVOY1pvtDx9wPy
	uEa1a4qe3tw==
X-Received: from qtrr11-n1.prod.google.com ([2002:a05:622a:a98b:10b0:535:f412:4ba])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:a8c4:10b0:560:4660:c40b
 with SMTP id d75a77b69052e-56050abb7e3mr39982931cf.31.1797537246563; Thu, 17
 Dec 2026 11:54:06 -0800 (PST)
Date: Thu, 17 Dec 2026 14:54:05 -0500
In-Reply-To: <tencent_EB9E40BE5760B835F40FE3B864216C91C40A@qq.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <tencent_EB9E40BE5760B835F40FE3B864216C91C40A@qq.com>
Message-ID: <willemb.1568f79a8ba55@google.com>
Subject: Re: [PATCH net] tun: reject ARPHRD_INFINIBAND in TUNSETLINK
From: Willem de Bruijn <willemb@google.com>
To: Phronus <3036798239@qq.com>, netdev <netdev@vger.kernel.org>
Cc: "willemdebruijn.kernel" <willemdebruijn.kernel@gmail.com>, jasowangio <jasowangio@gmail.com>, 
	"andrew+netdev" <andrew+netdev@lunn.ch>, davem <davem@davemloft.net>, 
	edumazet <edumazet@kernel.org>, kuba <kuba@kernel.org>, pabeni <pabeni@redhat.com>, 
	jgg <jgg@ziepe.ca>, leon <leon@kernel.org>, linux-rdma <linux-rdma@vger.kernel.org>
Content-Type: text/plain; charset="utf-8"

Phronus wrote:
> TUNSETLINK allows setting the link type of a TUN device to
> ARPHRD_INFINIBAND.  The IPoIB rtnetlink handler treats any net_device
> with that type as an IPoIB device and calls ipoib_priv(), which casts
> the device private data to struct rdma_netdev and dereferences
> clnt_priv.
> 
> For a TUN device, the private data is struct tun_struct whose first
> member is the tfiles array.  The queue pointer is either NULL after the
> queue is detached with TUNSETQUEUE(IFF_DETACH_QUEUE), or points to a
> struct tun_file whose contents are not a valid struct ipoib_dev_priv.
> Creating an "ipoib" link with the TUN device as parent therefore causes
> a NULL pointer dereference in ipoib_new_child_link().
> 
> TUN devices cannot function as IPoIB devices.  Reject ARPHRD_INFINIBAND
> in TUNSETLINK like the other incompatible link types.
> 
> Fixes: ff4cc3ac93e1 ("[TUNTAP]: Allow setting the linktype of the tap device from userspace")
> Signed-off-by: Phronus <3036798239@qq.com>
> ---
>  drivers/net/tun.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/tun.c b/drivers/net/tun.c
> index 941a6a9c80e..bf374fec2aa 100644
> --- a/drivers/net/tun.c
> +++ b/drivers/net/tun.c
> @@ -3417,7 +3417,8 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
>  		} else if ((unsigned short)arg == ARPHRD_IEEE802154 ||
>  			   (unsigned short)arg == ARPHRD_IEEE802154_MONITOR ||
>  			   (unsigned short)arg == ARPHRD_6LOWPAN ||
> -			   (unsigned short)arg == ARPHRD_MCTP) {
> +			   (unsigned short)arg == ARPHRD_MCTP ||
> +			   (unsigned short)arg == ARPHRD_INFINIBAND) {
>  			ret = -EINVAL;
>  		} else {
>  			unsigned char addr_len = tun_get_addr_len(arg);
> -- 
> 2.43.0
> 

This is a duplicate of recently applied commit f6e87caf0e30 ("tun:
disallow CAIF and InfiniBand link types in TUNSETLINK").


