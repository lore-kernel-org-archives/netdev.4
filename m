Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042297;
	b=i7XXBUrSU7JLe2nK+WjDgc3BnDZqxzquL7oP8S4b8FFMmJE9QyVGP8UgeFUZL5qbKIT2
	 u+9GiDzLzX1crlbYv9Pdcp9WfxGuQq6pBiWl21BehLI49E4r3krpV+Xjc3Q9YIEcsJ0HY
	 fCaU4cT4/KUEMy/oCVqU4svYXX/n1CmEMkodC8YdPdLiVJ0kL/5hAwkHwpkH19a+OPPby
	 tLTFzoxn2KjrA/A6gZ/W5z3bUxYsWG3JKI2TBFakO7hjhTxt5qx7hX2yAMbkNcaHeWf7Y
	 L/d7d5q6+HfXLmMez/TqxSnZOu5xqCIo29Wt9ZIoDDO6/SC8Hkk1+Wmpsk1LYvQtpiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=V0j0yzLQ30w62w0AE2eSW6ip6JMtpIV2enVld3CJocQ=;
	b=aQEJNgoWG7TEm+QTA6swZy9t4riBQuvN2KlmaSDtVzdt9RL+A4+QeB0EdtcdFHDpOrSf
	 L/KkUIEuxiQri03lJZCNgxaoauOGNaMRHQNuuzjGD0d+00lGMDx7UikjJOok9xu0IxNiI
	 wBiOpYKU09kjxn8GNKKQgk0YNp24YnTZHwKvpkFVT2UmStjs1tl7T9Iat0Zp41Ndvs1lQ
	 YzbpQDWkrddx+ZzRX2ndtbAC+KLJGWioB2lwymVthpfX2zKSp9OPthtsXTuR4q4nrpkCy
	 cpf9eM20RfEkWWwTe5AQku7F0JXhObUsnbh4LHZFCTTffHL3krkgcUhEiWC3K90DouA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pO35RNW4;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCAF606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFCAF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pO35RNW4
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c5ae7750edso1368601e87.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 08:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798042295; x=1798647095; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V0j0yzLQ30w62w0AE2eSW6ip6JMtpIV2enVld3CJocQ=;
        b=pO35RNW4dDITCdOYWWdc7H2ubnvmoAdPlP/SximJl+aZoXqEz8oQtBHD7qsUc5aL+u
         ikPJY4+tsUoAgtGu0SwOFRN8OJj5MhUYVeRaY1W7/Zyos+KSaUyT5eJ5imnOm7Su1q2T
         s9nAdnjsOey5qet4ezD4JYyijU5rHraUmEgVcM2HfcWMgqRprZI7shPCM+Mkt1dIhTj4
         9lfHXe9Shcc50COUhWQDJkbjBDj2OlGMBtzSDD4F9Kb4/xvkBjRJ3roGr6c05hBU80VV
         1Q5xpXDBanbhPDiei4ZZh5f2calwfMD495G+7T5s3yS8V4EnPELYFfG6zgSO8rQd3EEV
         rgQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042295; x=1798647095;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V0j0yzLQ30w62w0AE2eSW6ip6JMtpIV2enVld3CJocQ=;
        b=USzFP5qTL6oa/RtlPfX8HDhOU1MdmTklTXZse817nk1A9VVD9eSSxNJvmpwYrljM7v
         9xj3O8gSNXWvwl3IRp7B7Mw/XHOI+WWZGohOM4nQHlv0/2VYtQUOquM1wCraKVg3IoNj
         DzIYSr1XJ5ZZLHyvpbMXho1XRf5xuJlGqIOTYbAPXKcxehRxy84EoWA8UxwdNnKISv1b
         N1TGN3f68c87uTXf5gPmAyJdt/RG4jLIXPi80d9nqufw2ch+nqLv791tP4+09YLGF2Jw
         G9s7KRNvMajsgdACZ5SzSV+JTwnR+R5eQ+RnMdAWdcZvqxnFI+KIxTLmIKaBR33BWljQ
         RJDw==
X-Forwarded-Encrypted: i=1; AL+hErFDfxdinRYT1t1VBhXBJgUzRu7dRkEVkTxQxIxCSZ5bfGdkg1dA7zSJwr5nfoAmVScBkLbujAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUPjhdFq/7RniVxqKtZMciDLpw70GxXJehv/Cgxbuihx1IOH96
	zamJnIgfrfLX+sBOONpqwYUQd44CwZsju0PVY+sNf1Tb8GA/dfy5l5uy
X-Gm-Gg: AZFdTZfPj7gX/DCwGXFMj9atyuoJ23A7fbwO7wERRqAkHscLK3KH49V52B6zMLe1jzB
	IZuBppu6fhePY/vrTQq8EE+FUtUuo5CoFf0jnIMIJXXVQ+oAd/3qcqHeSF7NL1Nu2o7u/gRMkip
	Gqr5SZ0Dr5ee9Zk85+p3dy8wJhKBJONpqhUxHtPLdwfuwH0MAvtjg1LNYwhquDHEjnEGeXtKjMd
	aQiNReKmsx7pKjcdpFC2YTmZi+57kIEtOutLCBAJwG8MxLVWa1Mk42zAjh9EZqHdSDyf4xnvma5
	9fP5/2nm9+xbL6jCWvJeda7ceRjiuNwRWF484L1BS/PZFuUiqeSLapklZG9iYMN0o29IBG618bZ
	1kMOzp3DgrEqibDbbR+HdM66vzuaw/HrJjzCz0RnqqZSS+nJPELlbeN8hOGsy9j3ZBTXmLa8gmg
	cwZ1RbwSA3Gt+f37yxZxTesCjsqImElyOV6LgtXX65rVMwAMt0XnYr/XNol9FF8y13C3H9YUYsl
	hMRyf0bC48xbDyXawBWgW0DH7Zl7fC+4Na5F3FOtwOiSSDnEPDMv6L4pNttQsqXqQzqMp2fZaRD
	Tra7ZvosqCWwMcc1zLKPjPBANfhU3Ztok9YM0Mh0d/9l2ccDA5byiT9Dn91py985bjNPXhb5wbm
	XlfjJn1rIa4MPS/F7Z5Gja7oFG0AwvJlbHbU=
X-Received: by 2002:a05:6512:2619:b0:5bf:a6e9:4cc with SMTP id 2adb3069b0e04-5c5a3ae49ddmr1259248e87.1.1798042294464;
        Wed, 23 Dec 2026 08:11:34 -0800 (PST)
Received: from pc ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5be2df3f1sm721318e87.59.2026.12.23.08.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:11:33 -0800 (PST)
Date: Wed, 23 Dec 2026 18:11:33 +0200
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Jason Wang <jasowangio@gmail.com>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org
Subject: Re: [PATCH net] tun: drop packets when vnet header is too small for
 tunnel offload
Message-ID: <pfvfbujkdwzk7nfxbvvrb7phyt5kmeobirut46dqd2ajlypmsj@72dn6aya3vhc>
References: <20261216145847.10537-1-yanhaishuang@cmss.chinamobile.com>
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
In-Reply-To: <20261216145847.10537-1-yanhaishuang@cmss.chinamobile.com>

On 16 Dec 06:58, Haishuang Yan wrote:
> After TUNSETOFFLOAD enables UDP tunnel GSO, tun_put_user() expects a
> 24-byte header, but vnet_hdr_sz can still be 10. __tun_vnet_hdr_put()
> then writes 24 bytes and computes sz - parsed_size, which underflows,
> so iov_iter_zero() clears the rest of the reader's buffer before
> read() fails with -EFAULT.
> 
> Return -EINVAL when the header is too small, as the comment in
> tun_put_user() intends.
> 
> Found by code inspection. Verified in a QEMU VM: read() on a tap device
> with vnet_hdr_sz=10 and TUN_F_UDP_TUNNEL_GSO zeroed all 4096 bytes and
> returned -EFAULT before the fix, and returns -EINVAL with 0 bytes
> modified after.
> 
> Fixes: 288f30435132 ("tun: enable gso over UDP tunnel support.")
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
>  drivers/net/tun_vnet.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/tun_vnet.h b/drivers/net/tun_vnet.h
> index 3364e08dd6e0..c1b5ae40c31f 100644
> --- a/drivers/net/tun_vnet.h
> +++ b/drivers/net/tun_vnet.h
> @@ -159,7 +159,7 @@ static inline int __tun_vnet_hdr_put(int sz, netdev_features_t features,
>  {
>  	unsigned int parsed_size = tun_vnet_parse_size(features);
>  
> -	if (unlikely(iov_iter_count(iter) < sz))
> +	if (unlikely(sz < parsed_size || iov_iter_count(iter) < sz))
>  		return -EINVAL;
>  
>  	if (unlikely(copy_to_iter(hdr, parsed_size, iter) != parsed_size))
> -- 

nit: The subject seems to say that this patch introduces dropping the
packet, but that was done before as well. What this patch changes is 
the error code and that the readers buffer is no longer modified. Imo 
not worth a respin on its own though.

Reviewed-by: Janis Edvarts Lacis <janislacis06@gmail.com>

Best regards,
Janis
