Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867519;
	b=GWek0YABebwQ/+/L6yEpAEEgoR0sKOpyL+LGeNu/ZN5vM32P3Vy+DHlKyCPWpxhmUOXQ
	 evQJEsCxX/SUFOhRbtEnowZsacBTolvNWDQPqPv6GbfEun3k62gL34SqRAI1XzqmLy2cW
	 V6irekkiU24CZrgcgXhOp8zRScPRB622goJcDn5245fnvJpRt58zJ1+fYVTixGKt3Cys/
	 NDSORbkjk43r52LCsDUm0hIUTjRtdwF4Ybcz21IRDxS4/DAPwjPET3Qh8hJ95qn2VmGdJ
	 MB2hy4gIdjFAhv13PiYUOTrLRol1JmEO+D51Hq+J13PMMCo//Mqe30s71lkyFEv8+ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867519;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=hCpevniyaiXTpJuSR4yTUR6NngmNQkazlJd1KycZJ/4=;
	b=PvcWM9JdBOG5GktIl+rTW5ZYU3ry4NcXeh2YXJY1xUUdIZUtMgHL6kXfPOtqJ/d44oIO
	 mzXFQGyWJN1omln6miMEFOhWa7onjTo74ConjcTibUBp1Y2+/9hto3csD3LU6K5dRndXL
	 Zotv4FDx46q8PZaf842upX2cB9BX2Y8dNbFmAzWM0lZbxW7z8NXBdr5WUQYfFXskUqop2
	 s92iQRUvr8rZOOtRSNNN+pzSHdWcskheWnJUyh+4Tzpz0gH4OtRNGH8mi1prgyZr4EZ3j
	 6kkLhaxI2oaBk920P2qOM3nn/1escxNT5N9UEmm/7UDfI72E1REk+jY/dS5X76JcHPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=cxon6YL3;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913E5606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=cxon6YL3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796867516;
	bh=hCpevniyaiXTpJuSR4yTUR6NngmNQkazlJd1KycZJ/4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cxon6YL3FwLJ82Xlpq0fy6zLT/rN8d4bVa5QjBLPLMgue7YZq6Ii4XqTRVuN8d0YA
	 NkSwZU79w4DhK2vJmXbCWzfqKYPXT/7wGfFkLUGeYnAZt8Bkbl3i+OzDvW5CeQdwyP
	 RZax4/TgQwJnmTSQ0Nfr5iBttANbhulXYCQRvJS/h25CFrzihhogMt2qyr7SXbBakg
	 RqVAEHdWDuTWjKxn5WCE519nIxcpCcZqvTgr83aWvWyz/N1YqKrJ/kWHnpUISpqnmu
	 Nka4D18bnnxtYB6GlI8Xvt1Qa6p6JGPePEagVazN64jtExr4czaQvJnsV2Kwfvkm8u
	 ubagVmAMSRpgg==
Received: from [192.168.72.161] (210-10-213-150.per.static-ipl.aapt.com.au [210.10.213.150])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 2A5FF6017F;
	Thu, 10 Dec 2026 09:51:56 +0800 (AWST)
Message-ID: <1e6c1a70d6a2c5a88defc6ad676d123f5f0ad146.camel@codeconstruct.com.au>
Subject: Re: [PATCH net] net: mctp: handle TAG2 ioctls in compat mode
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: Hyunjun Kim <hyunjun@mangoboost.io>, Matt Johnston
	 <matt@codeconstruct.com.au>, netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>,  Jakub Kicinski	 <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn	 <willemb@google.com>, Simon Horman
 <horms@kernel.org>
Date: Thu, 10 Dec 2026 09:51:55 +0800
In-Reply-To: <20261209072519.75748-1-hyunjun@mangoboost.io>
References: <20261209072519.75748-1-hyunjun@mangoboost.io>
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

Hi Hyunjun,

> The native ioctl handler supports the TAG2 allocation and release
> commands, but the compat handler only forwards the original commands.
> This leaves 32-bit applications unable to use TAG2 ioctls on a 64-bit
> kernel.
>
> Forward both TAG2 commands through the existing compat pointer
> conversion and ioctl handler.

Looks good, thanks.

Reviewed-by: Jeremy Kerr <jk@codeconstruct.com.au>

Mainly out of curiosity: do you have an actual environment using the compat
interface for MCTP?

Cheers,


Jeremy
