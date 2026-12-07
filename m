Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636835;
	b=cljWSa8jdqQO9IxSwAMS7GV8r+LKKxaQUTP6GZBrfjiHGdV5ot4WUtFiSoV/S5S+5631
	 nxPlEOKq0yun3FGAlPHzqioXRkFV53Eob6rn/84kR7Na1swLaRtZBgV6eV7nd7uCB7AH8
	 0reOSlGYWdoozydCoV2KKxTv+OdL/ZXLrq3EFpiiBxxWloV/bWSizS3+HZMm+0fm4gDtO
	 H2i5E9Yw1l1dRQZOYNT99Zrj6NKfGO8tIjx1nSGMLt4+iJJ3Bg0gWA7czy8ll3nz4YR9F
	 JSib87/sJkPaVIsJKE6/nC6hjNIhkA9BXl6Lw99J/xKELYZuBwQQloX0CDP8/IpXBJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636835;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=GUKrqOZeVU05rhV+hv5ExvKlT+L8fEDCIXnqIz30jFM=;
	b=HhG1I7S8YQ/Rychp47lckZCHN+XQ80ten+Rg+FfApbOTdvbyO/AXzXPgcNFzi2oX3m/8
	 R4rqoN5Fyw96CyNe60zNnJ+bF8YeLnSIx+BGXCDVdKZ0z1PjiIJJoNyTIKAXzJsjWDVtC
	 KVZeeBQ9KKo7LhJHDKEfLBltPstg36CNlM+PIwNZykz0xt5L8gqVYEDESWDmcWAqRBENv
	 8ZVdwm7HZ5sbmIvfe6VCu/DSTJEXa7WCWYg08KRpShSedZaMd6WrXalOCR1GqlBRaxZ3p
	 tBJW/lDHWIfrCB4D6pLuTikeI1odPemaA/VyyVDuBVYCY/OJkFpRzBjI1qybcUeyQYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=SyNc+M8H;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A75606A322
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A75606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=SyNc+M8H
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id 0A99420684;
	Mon,  7 Dec 2026 10:47:12 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id ZciKtXxOOdfD; Mon,  7 Dec 2026 10:47:11 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 85B962067A;
	Mon,  7 Dec 2026 10:47:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 85B962067A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796636831;
	bh=GUKrqOZeVU05rhV+hv5ExvKlT+L8fEDCIXnqIz30jFM=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=SyNc+M8HTYXm7T0L0Vb2le/jQGonA3qOKQxDF+kBIO7eewescUxFIkK5/pjIikNQ8
	 1QOjx+DrgjAsFLy0nrYdWAtwr33Ld2fUslsHwY00tc/G5o4G3xHyetvGrru4dFtvFa
	 jHH3thl8t2v4kffCNjV6mE7q3HMjTWNpigAqBOmGHaivgSB8McIHbUei7f6oMWJDPv
	 FCE96TLImgLSWmDMn1XaDC2H0Wl0megA8H6BxkV4E+BT4MuZ3t70Ji4W2SfOI14LCS
	 oimudVZXJA00rDHeoslN64w6XnmtYnfgjLvltlUV7JxptJfag/VG4R2um2RIJduqf+
	 MU9JwYWdSCGhg==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Mon, 7 Dec
 2026 10:47:10 +0100
Received: (nullmailer pid 1113693 invoked by uid 1000);
	Mon, 07 Dec 2026 09:47:10 -0000
Date: Mon, 7 Dec 2026 10:47:10 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Paolo Abeni <pabeni@redhat.com>
CC: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>, <netdev@vger.kernel.org>
Subject: Re: [PATCH 0/22] pull request (net): ipsec 2026-12-01
Message-ID: <axaAnuWPAjcPn60c@gauss4>
References: <20261201124252.1163254-1-steffen.klassert@secunet.com>
 <cbb38c8c-db96-4aa2-98f1-4cc57c579b25@redhat.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <cbb38c8c-db96-4aa2-98f1-4cc57c579b25@redhat.com>
X-ClientProxiedBy: EXCH-04.secunet.de (10.32.0.184) To EXCH-01.secunet.de
 (10.32.0.171)

On Wed, Dec 02, 2026 at 05:06:15PM +0100, Paolo Abeni wrote:
..
> Sashiko had some feedback with high and mid priority, could you please
> double check if valid or if could be deferred to later work?

Btw. The all the feedback was either already replied on the original
patch submisstion, or new. I.e. not found by netdev sashiko when
originally posted. Looks like sashiko can find different issues
whenever you resend the same patch. So I wonder if it really
makes sense to mirror the patches back to the list after they
are applied. IMHO all the review should happen before the patches
are applied. I'd try the next PR without mirroring the paches,
like some other subsystems do as well, unless something stands
against that from your side.

