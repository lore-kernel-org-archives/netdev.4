Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405765;
	b=UgG7ka6k0yCvZbYwEYfaH9yEpQDwzV/wgNWyeypnNmIPoyugi7zgR8mB3wbNjl5SWbNG
	 cXqGgD8T0ncdtc/74Po7bp7eTOVEhGCX2E3LqNtN11UNJT5CCpKeCsul4uqiaj5bNAl7O
	 0MOAipqf5XndHbp+EzIfPDDQYfecednV3SUQEZpni7Pd9P8Vw+5PvOW8dSOsIvPy8Q8V2
	 i/cHpqJ0bNYLGfq2sxFK6xqG5W+2WsjmT0mhxzz7NsTQIfzeZ7JQKKHx34iRZFTFX2y7l
	 5DoqeEkZSF45rjnXAeHvbgi0543DX1wuz/bivnH7FhUTE2cZLUktTD0Au26YC1kuM7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405765;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pY7GK9IwD94xFG5CHBxEBMCM0s21EgIS0gACpe+qWA4=;
	b=2rgW22Yd7J7Xivgdeswk+HVyc0QLJkc7Cx4GgiT5Lep09TpheY8oeGgBwBYmJAG/iWDl
	 R96I2x1GnAfLnbjmyfqgxQ+pJMp/s6J+nobPWdOVy5/1VOUrXXeWsguBooyQVvfRmPFz3
	 BXnQm0IWqIXE894nIuI43VUu7RamT63DkbKUhK7l0AAC2r17dSBGJ0OaIraMA/w3ytReh
	 sF+mPbuxLVX3bAlk4P4/R4w5pIje8C0JWYjYeMlc875fmb8jOn4aQo/XFHzFQ4Rb9LunN
	 5Dgih8pAy+lKIMGiEYUGWAon+BsPYWqe8VzOQm4GSyR3iuloud6OlOJoyN2Y4C56jfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Jei6eiOI;
	arc=none smtp.remote-ip=95.215.58.44
Received: from mta1.migadu.com (out-44.mta1.migadu.com [95.215.58.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11962606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11962606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Jei6eiOI
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Dz+DQMZenIJlA+nuIFt9cL7foqS9UZDNt0N20d0w2WU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797405763; v=1; x=1798010563;
 b=Jei6eiOIE9x6wz75jnjZMIqzY31jj46IgM/Okh0OAzHtofm6ZKddqfBvMDhJdpPDwdSLiCBQ
 v6R/cXILjMhSz8svk+8j5Cmf57SmhYOmpix0Da2MwqcPTwKtVa3+SNbSDwPFwxBu1jsMPeLvV7f
 AzVYNBqAZBrewbxBMj5+joOA=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id d2d8436f297805b9;
	Wed, 16 Dec 2026 07:22:43 +0000
X-Mizu-Trace-ID: d2d8436f297805b9
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 15:22:37 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: Dave Seddon <dave.seddon.ca@gmail.com>, netdev@vger.kernel.org,
	David Ahern <dsahern@kernel.org>
Subject: Re: [PATCH iproute2-next 02/15] ip: vti: keep the tunnel's device on
 change
Message-ID: <ayI8PY_8wji6uD-A@fedora>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
 <20261213230529.2107201-3-dave.seddon.ca@gmail.com>
 <ax9gmPidlK5LSDKZ@fedora>
 <20261214181903.46749564@phoenix.local>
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
In-Reply-To: <20261214181903.46749564@phoenix.local>

On Mon, Dec 14, 2026 at 06:19:11PM -0800, Stephen Hemminger wrote:
> On Mon, 14 Dec 2026 11:20:56 +0800
> Hangbin Liu <hangbin.liu@linux.dev> wrote:
> 
> > On Sun, Dec 13, 2026 at 03:05:16PM -0800, Dave Seddon wrote:
> > > "ip link change ... type vti" reads the tunnel's current options first,
> > > and reads the bound device's ifindex with rta_getattr_u8(). An ifindex
> > > above 255 is truncated and sent back, so a change of any other option
> > > moves the tunnel to another device, or to none:
> > > 
> > >   # ip link add d0 index 257 type dummy
> > >   # ip link add v0 type vti local 192.0.2.1 remote 192.0.2.2 key 5 dev d0
> > >   # ip link change v0 type vti ikey 6
> > >   # ip -d link show v0
> > > 
> > > The tunnel is now bound to lo (ifindex 1). vti6 does the same.
> > > 
> > > IFLA_VTI_LINK is a u32. Read it as one.  
> > 
> > Maybe add
> > 
> > Fixes: 735793390700 ("iproute2: VTI support for ip link command.")
> > Fixes: 2f7fbec2eb0e ("iproute2: VTI6 support for ip -6 link command.")
> 
> 
> In the past, since iproute2 does not do maintenance releases for older
> versions, I have not bothered with Fixes: tags. If present I do keep them
> as useful additions.

Thanks. I'm fine without the Fixes tag then.

Regards
Hangbin
