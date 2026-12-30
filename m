Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631752;
	b=0f0ZYblW0pwl2HdNOcoWB7vwaRMNa0SWAF5lX0vK4zrTlZJqkJhIOFaD8HoLbYepeKAY
	 s4OZEecVsk8q5oU3e8USt3bdk2ihiTKzF8BROGM/OnED/Tk3Czgd2abJsMhHpLFcE7aPc
	 VoFBSMxlN8UU62Q1N4trn4/Wj7m58++Krv3eIj+VWraD0xFnGKIc5cK5t1CUQTdDrqBRd
	 v5LVD9zAyjFVBj5M91jUvGlVP3+HZJTV+6GhLRyMlkaVuxdTIpLZdWJv0BVHuj/bVWmNm
	 EwhdX1ytfzSKcP4a8x7I+M8GCEgYnYVBN/ZlIyGSRk8nCbyl/XGxevIt1cUwSJexWYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=6SGkfnwnMvPnVTsYnUZroPGJ/xFYsXBjCYicFlXxJUw=;
	b=V4kYfm45fGGE7L6jh7S5F6GGM22syHDi6M5o02BouB+m4kIxOxK5B72tBz0bOeBopnpu
	 Y8GAJNxd2QhbJUWu7QbaXCoXV4LO/CECH/9jDewPPKjowQdpDyHRdyEQ7rDTvlgrxrjfM
	 rduc1t58QYbJ/CsxAvIGClufOpooWYsoN2mm/SxnTLllKpedGbyJC+hklzsoRnvWQp/Pu
	 litA3BZSKSRptFJnpPPpVGZlZkub2G5N1yCXZXwdkRLXdP0RdPZCb4XOLhZyG2UfKVvgy
	 oIc5quysETdJpZIPqjT9mKAs+Yg5/UcbbuA9aA+2ICzyfxzXF9MQtACOPQUPWkg5g4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OUuMI3sv;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B15A5606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 11:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B15A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OUuMI3sv
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3c31b235ab3so57930081fa.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 03:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798631750; x=1799236550; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6SGkfnwnMvPnVTsYnUZroPGJ/xFYsXBjCYicFlXxJUw=;
        b=OUuMI3svejfyB+Ad4pr1Sg/B0a+D0f9qmJcOm7LzrxxKmy42nGouPO+wMWm84E0DD7
         13EuWzORlwMrenCJwPUWBrRbdy5iDBL3pjfXlocf3DlJThyoy/Ev0K7gbMz3oIAtyMME
         QbsjnxnEHavwR1OIO0qc3m71YaDKwCZWuWmBIvKll5IM+oOwfdkFuIrk9eDZ+y0GRqmO
         gV4bAxZdLmsnUayXkqcO/pGsszhiGRmtihx97eaS5cT0hU61gup4FIqEJCYjZ6BqsiKa
         5MtRQquo12UB8fv2M6UMw+zkdDOeBWtW0bM27D8kkoD/6bEb0uiG6hNcH795W2LaeqL6
         1EXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798631750; x=1799236550;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6SGkfnwnMvPnVTsYnUZroPGJ/xFYsXBjCYicFlXxJUw=;
        b=TsKzgXUb5VaX9toOO9OEnLPFQM9srpN6Q36xYmTcCMvas/u35tYrD+bMgV74vuA2Zn
         6DwA4ZFGz44Lt1cFe3mP2xNsUN5b2aBSEqBFE9jDR6f5Z/zz6VCoC+j++ih3dpnZBe+H
         LsYEiGcCQ9FYNbijgR7jyo5Nm/ZgnnpBG42utcQjNyaTnutwP+pz96LiIBBhr1+RfEfj
         nPsbyhb2HpqU2ahsEoSz93nwl5vWAnHgSer6B1dyyb/1RdM7CZ60YarWAT2Jotre/axV
         PVySetdQ8ePOtTPwROjFPl4j2HYh853tzQ2iUa9HCj+uEOeJdOyJe13nuXu/Y40smVQi
         xWqg==
X-Forwarded-Encrypted: i=1; AL+hErHhICbQ+1Ae47x3ufTzmMNmKRnGL+bnoXW4H4EcvTZsUdo1QFtuqCS82PNunff9hdbWjd2iSU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMS6Snd+kfjWbDDSGP3NC7qAEnOmK4h3JwmFitDPHpIQ5dXvyP
	idZi4hks62B689rqTpUELPx0hRV+diVcOiDrqIzATKNXmFR+GbuVOu1a
X-Gm-Gg: AZFdTZc8fLf9AYw4fImvWMJJlUXM7ZTUS5h0uq5R/qqCU0iVXyBCNgUXGrnYXSyTASM
	Miaepg9A9AT1sZ/Ij+hhE+BMAFIguA7PhmL/62AOSCQ4YTvkudNXpVXZeSDGvGHAqhPnhxdjd4J
	SRHpESjmlnbKFcuwqEfMlGxX+gmEUP8jd/YwCU90R197ZYKas0zgzE9qJXQliWhwawXhW8LEV9s
	fOtIn+pPIhyRJuPP0epdb7Q3JPXEGYR2Upu/GGH82pFIejpOjJ6sp88goGObrROj/V38eQiBFFU
	APN3NLvpbOfWWEUfdilctRtPQ3lpS/O57NVJkgoAvxK4BdpfSf00fu7ksChi6WWD6w/qrEPRz5g
	+YzVRXkYu02N8VpJxlHhqPd+/ZhZ4/A6PpgK2Co8KIAnujXhrEMyhbK6TnjRVwMwwKc8r1OZ2U2
	vZxx0N+0cwRShL/Zd/gLubLZA5OrDPtk7Pzw2kMISFwrhtrVpxG0vZUWx5/PThDrppmuWNBTu8i
	7r3fsm1dVkmvEhM5m/ELUdkCIHiHmM0AHyaji8de3fhBufnuhhoZtTbIACouLEuqoWDEfd153rf
	NN1Lam664/j7O2OnI8nU5J787J6xnApBHsJGQASAnMhBa3gAlPd14ATJY2JIhxQzgm379aDEh2o
	RkrsYCeRMNclFfeA+xuPjWG+vUgtzrObyWr7ZRS3TNUYBn7osnX+dxC1eX+s=
X-Received: by 2002:a05:6512:1583:b0:5c5:53ff:d809 with SMTP id 2adb3069b0e04-5c59ec3830amr4819006e87.28.1798631749562;
        Wed, 30 Dec 2026 03:55:49 -0800 (PST)
Received: from pc.tail250202.ts.net ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c74b35ab8csm994088e87.23.2026.12.30.03.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:55:48 -0800 (PST)
Date: Wed, 30 Dec 2026 13:55:46 +0200
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: =?utf-8?B?w5ZtZXI=?= Mete Kaya <omermetekaya0@gmail.com>
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Jason Wang <jasowangio@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Cezar Bulinaru <cbulinaru@gmail.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net] tap: complete the zerocopy buffer when the device is
 gone
Message-ID: <nf6imtkq4hye6nwlgulxesca2ddkj7chky54ynuulq66ikyomt@7mvrvddctw6i>
References: <20261228202512.412685-1-omermetekaya0@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261228202512.412685-1-omermetekaya0@gmail.com>

On 28 Dec 23:23, Ömer Mete Kaya wrote:
> If the tap device has been deleted, tap_get_user() frees the skb and
> returns success before the ubuf is attached to it. The ubuf is never
> completed, and vhost_net_flush() later waits for it forever.
> 
> Complete it before returning.
> 
> Found by Sashiko. Tested in QEMU with
> vhost_net.experimental_zcopytx=1 on a deleted macvtap:
> VHOST_NET_SET_BACKEND hung before and returns after the change.
> 
> Fixes: 4f61f133f354 ("net: tap: NULL pointer derefence in dev_parse_header_protocol when skb->dev is null")
> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
> ---
>  drivers/net/tap.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/net/tap.c b/drivers/net/tap.c
> index 96ba743f8..8bb399ed9 100644
> --- a/drivers/net/tap.c
> +++ b/drivers/net/tap.c
> @@ -700,6 +700,8 @@ static ssize_t tap_get_user(struct tap_queue *q, void *msg_control,
>  	if (!tap) {
>  		kfree_skb(skb);
>  		rcu_read_unlock();
> +		if (msg_control)
> +			net_zcopy_complete(NULL, msg_control, false);
>  		return total_len;
>  	}
>  	skb->dev = tap->dev;
> -- 
> 2.43.0

Reviewed-by: Janis Edvarts Lacis <janislacis06@gmail.com>

Best regards,
Janis
