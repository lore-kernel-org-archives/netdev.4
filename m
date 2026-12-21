Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818023;
	b=V106OZxhUeFlRKzX9bYosZXGKzuYwBj4MSYNdHi0E+VdSKBt1pGqLIKH6V9Zs4NCW387
	 a71OtH532gWp4S2JtFhggncvQ673GtGjvuqDE0QEGCNyGO/RXPbR763F5oapyP/QN1pXG
	 qFSRdqSds3yPVnWsmtx5RgPoQBcJPmT7zu5afiChvrnYkZKLk/xiNZA/B3jDIvhbqR2be
	 050iCpBMAfpN4Jmi13t4VCi/rLB1yID2KueH0w0h1++LfmC2qegx5sy9LdoMA+vQNmE5H
	 ow9XmFdrajxGj593Bj5KBlROreVm48Om4zEl3rsHjCI1yDTRbTRbjaBjv4n9A5YbL8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818023;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=oaR15GHex3ZcZPOZAvZYWIIW2JosBsJzS33f5O8RTtY=;
	b=XQ5urM+zTPR3MdLdldQRpeOHtyOooJgCUwpFO6JliZbeuVxmA3yrwIKR7a63a4h265Mr
	 4tM6N0Qn8brTmLDSiU1h9xUzCWDuWT9TCNTswitP95L69YRKTIQR1a3+mlfIcj7/mKbrT
	 d9WoZUn1SGN/+Pd/e1W75YeE2L/RvKwz6FfkslAzQ9X0eiCaPJb17JyMer0ya+qwnV8qO
	 +7haupvyWDvnQWJHpv1AbGh/SqrU4AqutHkxmPgal/uiJc4bOWefCVkUQ+82NrXS0wGbJ
	 pst8ETMXvwb5Z63HcObTBnNVYQCqBEjnNjc6bZ2bjKUxhx99oevl3FYmU9MELE6UTeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=DhXZoSsd;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8841606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 01:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8841606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=DhXZoSsd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797818013;
	bh=oaR15GHex3ZcZPOZAvZYWIIW2JosBsJzS33f5O8RTtY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DhXZoSsdufTlfSotR7RvGrI5DGZ7svaNuaD7WkyxYjXEv8nRgxHdM7vzr4hSCO6GG
	 2cOIjUQFdU3OI+uMm51/7V/CWuWdSVyqq58xA7tepG46gd9rYgY8S3NYwXU9p0AeaJ
	 knMA/7l0rRb7L8euEZCyurjizvjlIuX8BEFHQLAjQDRtTWGErRS4e1jgZuGnajDglS
	 9UC54LrGq/28hAjBQ0bp9O1k851xYuWQN7GcNyic/N8rh+cXX8E68PzBijHzdQxrdC
	 qHFaUoIBLZ9fmM0m0bI5eEIwej4UBPwP7ojNckAGOtciXe+1XoWttU+WAIO0kOkC/2
	 rA1f/btzoWUbQ==
Received: from [192.168.72.161] (210-10-213-150.per.static-ipl.aapt.com.au [210.10.213.150])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id BCCA760284;
	Mon, 21 Dec 2026 09:53:33 +0800 (AWST)
Message-ID: <de767689f9a343aab9af1ed7ca3313507c88b679.camel@codeconstruct.com.au>
Subject: Re: [PATCH net] net: mctp: unshare shared skbs in packet type
 handler
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, Matt Johnston
	 <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Date: Mon, 21 Dec 2026 09:53:33 +0800
In-Reply-To: <20261218194159.45-1-ndokutovich@gmail.com>
References: <20261218194159.45-1-ndokutovich@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Nikolai,

> Call skb_share_check() at the entry of mctp_pkttype_receive() so the
> handler only mutates and queues its own clone.

Thanks for checking out this path. Is is worth deferring the (potential)
clone until we have performed the header validity checks? The complexity
there is that we may need to defer the reset_*_header() calls, which
gets consumed by mctp_hdr().

Cheers,


Jeremy
