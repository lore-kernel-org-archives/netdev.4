Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476994;
	b=HJbn0dWzOzz17nlwn7usjluPMr+/pBJZZiW3TcMumcbcocbcg+AIjhoPRiXbUC08YFNH
	 9zw9y62T+CecOIO/6E1aA5BmPfLMCYorRJjOfzx8ewcyyu0R6AOy4OGXaFgnMEGJYfvPh
	 t95YVS+zBbr/qJh5RcxGiKiWr/Q3KGatPBn174jByaodJEXRvyOKYdbt5c2diFOJa9dOJ
	 eS0pkWAO1kIAeRpc+IumcTDySfn+m18EyVzlKSTuWy4hjBdYQGfZkb82xUC4MAg4VkPzJ
	 zIep+KxMOENhLHMVir9DUSwEOAaE2pSdrNUkWPSkel3F0c14BLIA8ebu66qm+r9iZKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476994;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=gKFN3UF7Yj0eOV3G05lHZDRyH6C3yXLurVpYJVT9rMY=;
	b=f2Dn4jQVZwLLJXlOv4vJe7630BQ/AYATCghWDyYAWZ7y16NLqMIQSNkodFMI7zuMfP0X
	 Q6lGh5mJk3oTtQNXcvsYs3Trt3c9g/eqDptANZTCumrK8mC1AF44nAZGjr2GUTWyUpMlr
	 VJ1L2ZITqewBs3QkljVOrDhCidzc4t+abx1crQZf/ZHq0ofM4U4YGS7gKjmpP9OxZvW2I
	 ydRxT5gBcmjP2ZIqO4/krq7R204EkYm4UcojMnEeLyF7B33BshlkIKeppfqgUWCf4v2G3
	 8RnsZyo1wlLGi+FCHvOLYEaZwYUaa8FNlm9300ZeOIG6W9UeXbUtQX2DV8Xx00aDKzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=duLsJ7cI;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB08606A31D;
	Thu, 17 Dec 2026 03:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=duLsJ7cI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=gKFN3UF7Yj0eOV3G05lHZDRyH6C3yXLurVpYJVT9rMY=; 
	b=duLsJ7cIveE1OrUhFLMxfqG/flUHB4Db1TyDiacgvb4lrPec9juh9DF5vPbv15IvSM3ndWuAmOO
	qz943Dk56H46t9/WEf2BR2ToVCdevSr82W/8ob/+EWIWQsCkmVQiuzxaQcGnS/3artvvUZ4iJwh1H
	fpvlpSlOaVCPH2RxAyX5TB3cfGKewnLcyc0r8HIqSmb2FkMUdunATOGHz9Y7gUsQhjD1/2Y60u/XV
	Z0LEv28GGuJu0eLaaqr7ZcW9vmToXQuu8GTro+ltaDx/x+NjnWpPZbpIW3xnPWRiVVyXGC4erpPoO
	u9KKK1eu0uSKnc2P8mo78jzJf7G9jqhAguiA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xe1sD-0000000AAPH-304q;
	Thu, 17 Dec 2026 11:09:42 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 11:09:41 +0800
Date: Thu, 17 Dec 2026 11:09:41 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	ipsec@lists.linux.dev, Miika Komu <miika@iki.fi>,
	Kazunori Miyazawa <miyazawa@linux-ipv6.org>,
	Diego Beltrami <Diego.Beltrami@hiit.fi>
Subject: Re: [PATCH ipsec] xfrm: refuse a transport state that does not match
 the packet family
Message-ID: <ayNSdVFI-oS50MVs@gondor.apana.org.au>
References: <20261217011304.102904-1-z2ad0nam@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217011304.102904-1-z2ad0nam@gmail.com>

On Thu, Dec 17, 2026 at 10:13:04AM +0900, Sanghyun Park wrote:
>
> validate_tmpl() refuses a template that does not change the family when
> it follows one that did, but it only sees the templates passed in
> through xfrm_user. Other policies can still produce such a bundle, for
> example an IPv4 transport state behind a tunnel state that turned the
> packet into IPv6. parse_ipsecrequest() gives every PF_KEY template that
> is not a tunnel the family of the policy. xfrm_policy_migrate() can move

So this is just a bug in PF_KEY, you should fix it there rather than
polluting the common path.

Going forward PF_KEY will be removed, leaving xfrm_user as the only
interface for configuring xfrm.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
