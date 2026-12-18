Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589013;
	b=VGXJSz4ZZMOZWspgcwTX9Dz8BhWrqLW6SADmJfUK5mxM4oPax9u2kkHPCWubLOlN3ORk
	 i150Frk8W0VqSNli1S+ypmmzpRUcAD3bjtC3+dfQ2n299FE+7LgT5LNlEhQZPmUadXLRh
	 3zMSMOqBCwBdcQwZfPtkyzRNUxhZybd2sf/3sdz+PzeRkWAhDZKpJKOEKAs7oidOM0q1d
	 rjqmBL/1sOROXvvuWgyaoVrhV/8F7PlQfA/LXXeN0+DEuGiq7mufd0ZyJF9e4bd9Xj/+f
	 i0Jzi/8glSH16+N+9CaR0oC9vK5z9QA9xRwOAVIM3ig6zNrOGtG6dahz92pyO1+T9uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tFHsYiKukbIPvj+y+D9Uuit9C/8dI9/my9Dv7UsrJeU=;
	b=dy4cUpe3v7NAGGeI56pSoMfn8dkI1JSeL7DR7qbRyvWF9Uv2+mSuB2ASoVrmWlvn1cqm
	 I7MxkG3Pbmekjdhz091Og1pm8I1a3O1EhwLQj/GmSGm+Fq83+r3gJGrxq80kfQibTrlqs
	 qkxCLN0bfMh3fspxQ6u3cM5se/yrVgkUf3Blzp6YCKtGOgcr/fLcCzsY3Z8CDtg6x/Fpo
	 0L31qRx3r7gIJGU2VZ0IluHmPR2Htf3ZtcXccgbWEr4kYbvBRrYkeJjtFSDqCHbAIcBP6
	 zylhiHgYLXmQp7araPZ5KZrlY4RH+8Z8g2EbphlWkUGreTmqVLIKI+wKNd2SkjwBrbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OD8SdxnE;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F2C606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F2C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OD8SdxnE
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so17777175e9.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589011; x=1798193811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tFHsYiKukbIPvj+y+D9Uuit9C/8dI9/my9Dv7UsrJeU=;
        b=OD8SdxnEoOPF0gjepnRAJHBMUyYX0P0/ra3qck15TEkOvaS+CYehFcO6hGNJGXJ95n
         29bkcxvYgvpiTF1zsh7lQcfvIcRYHskr1pfQcKcjPfgZjAoXmw7DJ3tI9v8neS/I7AJt
         4IoWMLhowlaT4L7aVAJtfk+w8LdHtpdQUuVEAlQhpLHfUxm0JSQg2io1RZWERmhrHHj+
         uf6ZAjHnbXq5kun817v2CuHvj4jgMOgL7qmfHtlE7Z6xWbQZei8iWEZX5+ViYgWjlQOd
         fuOqJNi43v1Ay28rqyULZAJvaPrVa7f+pbAwatjHS+VjtonRD2DvjUAA9ywoLtqfQ0JZ
         q6xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589011; x=1798193811;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tFHsYiKukbIPvj+y+D9Uuit9C/8dI9/my9Dv7UsrJeU=;
        b=zZADUUL57KY5hqOUF66HHlV5s50jf/Y7Qy9fBqwP9doHx1bU5mTiKZDRaN2L+6OmKw
         1OnpPyJXGkOffJaBT4USN3PfD1hsY97Dg9U2DIITHQ6VUU2VbCJFEvhH/q+7V6ssmZU/
         AR4oggsdO6APipEAfRHPx+my8n3QAfy0msYlnmJDV0ljtH2n0dXLwO6PlIn3MmBa6rMw
         Rt1FuQeUSpZYy28vwogERm3VanCKHeEmw8RUcKFK3sAO30eK21DP+nrOFq8ZKmvInOWA
         aGyhzfJ7494q4TGEcYa2iA9whahSvzFx+HG0mAJdfhvfEeH1T76Qcw/UrCJuP+pDS4Mk
         LlhQ==
X-Forwarded-Encrypted: i=1; AL+hErHQI+KGzRPfLrtMTEIcTnDUbghjPe8VV62dj7s8qWVdvnHrEzHNZ7n/+EK/qMtbB0kfJ2zBcVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoQ0yWDNJP/Gtl56oCkQbb9aZEC9lcF5cCjP7vpq2qx1UKR+Op
	sfhMvQUA9ftMV469MBy+qVn2l0p9PjYnXIOjGkvDTfSG1fdWSZsy3Fky
X-Gm-Gg: AZFdTZf6zZkhiFd68F3r68gUiAcl1/nE575ahTZ3MgMjkFHCVZ1YJxa493CGD/EGWSc
	j5K7vuvn0DfUqLSvNKhT2D5FlhLrjJyp4VMDPNQPmr13+Xo2C+UiDlOxMGQGcTRxGmjgrYl6yf2
	R/nRyoK3qynM8VAB1iF34TAGX0acujvYSyTrFLt83P5kZlrKNTYNLCR86HTjL1BpaUoK5iyX4oS
	cgP9/8pQNcA2H/hBWiUdUnT6buw12BKrpPU/oakSZnQTJmRpqZodwXhOvCYXCshnik5lvVF7Uk7
	NDhW54/ZTYnN4OcUDa6PbgJ+4ZCF7bAOUfJ+6vfPjeCINTn+4eIS+6kfN80L8nm57roT61PvISH
	rCucrlT8BiiZ3vbzy7wVkqp/LsXgzo01aWGWeXoL0c3hfQZDnYqmhV9U67/3d20xJD8VxXGhdCw
	imiOkfa7z7YexE+JHBl02pVD6XDhwGsFH9KhoSA+qG0uH2XR3Oavkd4dL1s+yPBcjAQqK/pcQ/Q
	EEGeAmsDxJiavnj/gWCKsABMaA5nqge0pHbiSd+V4f/X53+LxcasMatIadstGzq/2qJnkL4iSjE
	cFIvf3zHeR1kw7R7uUoBUFrboXZeF5d5g+8rvULOkDHTxTpA4F8XOwntphkScOgO7aTdpR+J24s
	DDIimtVZX3nk=
X-Received: by 2002:a05:600c:6216:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bd9e0ceafbmr81379915e9.26.1797589011341;
        Fri, 18 Dec 2026 02:16:51 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm17366511f8f.42.2026.12.18.02.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:51 -0800 (PST)
Date: Fri, 18 Dec 2026 10:16:49 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Tristan Madani <tristmd@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrew+netdev@lunn.ch, maheshb@google.com, netdev@vger.kernel.org,
 stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH] net: fix xmit recursion stack overflow on 32-bit
Message-ID: <20261218101649.6c67eb23@pumpkin>
In-Reply-To: <20261217152434.3619277-1-tristmd@gmail.com>
References: <20261217152434.3619277-1-tristmd@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 15:24:34 +0000
Tristan Madani <tristmd@gmail.com> wrote:

> From: Tristan Madani <tristan@talencesecurity.com>
> 
> On 32-bit x86, THREAD_SIZE is 8K and VMAP_STACK is not supported.
> Virtual network devices (ipvlan, macvlan, bonding) combined with packet
> forwarding configurations such as IPVS NAT create a legitimate xmit
> recursion loop:
> 
>   __dev_queue_xmit -> dev_hard_start_xmit -> ipvlan_start_xmit
>   -> ipvlan_queue_xmit -> ipvlan_process_outbound -> ip_local_out
>   -> nf_hook (IPVS) -> ip_vs_in_hook -> ip_vs_nat_xmit -> ip_output
>   -> ip_finish_output2 -> neigh_resolve_output -> __dev_queue_xmit  
> 
> Each recursion level consumes ~1.4K of stack across the 17-function
> xmit path.  XMIT_RECURSION_LIMIT is 8, so the check fires after 9
> entries: 9 * 1.4K + ~2K initial chain = 14.6K, far exceeding the 8K
> thread stack.  Without VMAP_STACK there is no guard page, so the
> overflow silently corrupts adjacent memory.

I wonder if these recursion checks should be done differently.
The real questions is 'is there enough stack left' not 'how many
recursive calls have been made'.

You still need to 'wave a finger in the air' to get the amount.
But with an architecture dependant constant (possibly adjusted by
caller supplied values) you stand a much better chance of actually
avoiding overflow.
That would also let non-recursive paths defer processing when
called from deep call stacks.

David

> 
> An unprivileged user can trigger this from a user namespace with
> CAP_NET_ADMIN by creating an ipvlan L3 device, adding an IPVS NAT
> service, and sending a packet into the resulting routing loop.
> 
> Reduce XMIT_RECURSION_LIMIT to 4 when THREAD_SIZE is 8K or less.
> 
> Fixes: 2ad7bf363841 ("ipvlan: Initial check-in of the IPVLAN driver.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
> ---
>  include/linux/netdevice.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index 6c0c38d8884a4..a2a9722a1a583 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -3693,7 +3693,7 @@ struct page_pool_bh {
>  };
>  DECLARE_PER_CPU(struct page_pool_bh, system_page_pool);
>  
> -#ifdef CONFIG_KASAN
> +#if defined(CONFIG_KASAN) || THREAD_SIZE <= 8192
>  #define XMIT_RECURSION_LIMIT	4
>  #else
>  #define XMIT_RECURSION_LIMIT	8

