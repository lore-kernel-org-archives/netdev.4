Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492116;
	b=lKINYaoU+nVdrX372fZ5X0oAcDGDRvD70/Ax4bRhaWsaqB682SI8WUfpmwrUoVIjUlbn
	 QpAqlVoSFCkNc6Uwic1rj9yqNVNOBzPH+3sLvbQ2E3iOmudRqAemXoFp5YK3gBf1u55WR
	 LM+WPzoZgqOvmiBu9AvhyR1EQM9yzLpz3LhvrRzSK7u9bktaVjUmZpVl9azbB0npsebW1
	 Q1a3EYSd+4GwneJ3XF3MxTL4JGQXb1pwvpEEziPczp5EmxoV/rZa84YkA0JMPGgBRw0ZM
	 vs59sKKmiiYl83yRHi9D1gd2KsUwXhVsxg3JN7zZ85AlvUh8sMjlhIFGXEXbffJ8G7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492116;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3rWDyj92de0UA538vscI6uOtq+rB+0jCQsc2Xpisq1Q=;
	b=X1L2OQ9xjG94CPq/M81QI8LAocYDaEm4tIcuDxC2wgtYCdY3CZdmDQRNixMqFftXdKLX
	 JVQ6+ldM1Izel2yGte7e7qdfZOYJqhl8MalfrXV3P1VdHgFyhCZuUr1bOusbbTC7UofI9
	 F4jKyrPtrWk0EWj6kenViJqJ3eRZiwxPuHQk2y72F4Usz8eGEJFj5pJZt1lfDg7uSj66C
	 Vs/+0THWDAvsAn7SUd5q0R4jc2gS5Wj6tz+qtZPFSqMo4sq2D+1P2pBF6ol0F8POMby8t
	 HfPIrn3DCPvIR9Uu29lKRmbqMOclR+ke97vumtB0fVly6A6qKE8fgu7yNHrJXmNY5Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=DPQTRy9j;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9286606A32C;
	Thu, 17 Dec 2026 07:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9286606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=DPQTRy9j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=3rWDyj92de0UA538vscI6uOtq+rB+0jCQsc2Xpisq1Q=; 
	b=DPQTRy9jKe4BH63YCCWCB5h9D05nvf0r2xCr9kQVrTmCbl4msUcjz67RtL6jprVssXkxERlQiZd
	xjOPhNb4/zxVcOxctMj/vqhoQZMXIWYqH1AimnAs9ZoKYw3haQ0OEcb/HQiqHiux+mTh6dwEGXQ1y
	aJCiuF0hIpZVdzj34XFu0HAKQ3RsBPpjHGKyiIcRupWaYins6r0ReRcUrBJtz6/nzlrTdG/0QKmdL
	SkEOdlUo/EQmsk0V6jYBNRMn2Vl5iY+magG2Z1KeMTIEmrC+/MYZJVuzhYTDCBypbPZVPTesr/Ef8
	UqlHcVrpZTvW6RaPgTB5xUknw8KFs4Xh4lqA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xe5o8-0000000ADgM-0wK5;
	Thu, 17 Dec 2026 15:21:45 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 15:21:44 +0800
Date: Thu, 17 Dec 2026 15:21:44 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	ipsec@lists.linux.dev, Miika Komu <miika@iki.fi>,
	Kazunori Miyazawa <miyazawa@linux-ipv6.org>
Subject: Re: [PATCH ipsec] xfrm: refuse a transport state that does not match
 the packet family
Message-ID: <ayONiOgTCBFwLwSk@gondor.apana.org.au>
References: <ayNSdVFI-oS50MVs@gondor.apana.org.au>
 <20261217063024.109483-1-z2ad0nam@gmail.com>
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
In-Reply-To: <20261217063024.109483-1-z2ad0nam@gmail.com>

On Thu, Dec 17, 2026 at 03:30:23PM +0900, Sanghyun Park wrote:
> 
> PF_KEY is one of three ways in, and the other two need only xfrm_user.
> XFRM_MSG_MIGRATE can move the tunnel template of a valid
> [ESP tunnel IPv4][AH transport IPv4] policy to IPv6 endpoints, and
> nothing checks the transport template that follows it. And a sub
> policy with an IPv4-in-IPv6 tunnel template and a main policy with an
> IPv4 transport template each pass validate_tmpl(), but are put into
> one bundle for the same flow. I reproduced the problem through both
> of these with PF_KEY not involved.

I must've misunderstood what you were saying.  I thought the problem
was specific to PF_KEY.  If it applies to all xfrm configuration
interfaces then let's check it on the common path.

> I'll send a v2 that fixes each of them where the templates come in:
> parse_ipsecrequest(), xfrm_policy_migrate(), and for the sub policy
> case a check in xfrm_tmpl_resolve() that only runs when a sub policy
> and a main policy are combined. xfrm_bundle_create() stays as it is.

Please hold off on that.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
