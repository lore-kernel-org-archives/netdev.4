Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798919041;
	b=RDaVITc10h7CwQIYjFeVA676bCB7IMebideORNQczCeEJAx2QXWarOH0jbnTdltwHiCK
	 d+4wlOXdL/sG4d5eBOnykrCvXcr9/0PofvFuyBKjaCcxmSmbPwyXL6e405n9PRmnJ16lh
	 VRgxSWZLoVP7NEsNehevBVxLQQkB5ka7PxCrFopq3mAH3pA1iHcPx6s2RHCfS1JnOI3S0
	 Erp4DdyDUOvNEHiVnlzCYqggKBwGMXcZjx5gkd7welLA9e0bxdu+eXnSVngAXpqi+BBqC
	 eDdPn3DKVmXUx2/D28eK692es8d8nkse0p/VITMMDf3kvysdvXjvjkewsd8VezZGs9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798919041;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=OEkPj4PjYth92879bxQ8kiYVv3ODOEvNEkMKQaEOUIc=;
	b=Cfi6ntVuhRwvfQ/gKUnDo/VVZpVh0ndAKR0TrdUdab6VXaJ51MyXz/4xUcPqFrj/VW4F
	 SA2BYPrSfk0wZVaosSEh3qIVHjyaC6KjMXBObbvQvOQNhNTg5Aqaf4Z9304DWbh9oneWO
	 4XWZh5sjfv94ZYeIY8Oa2h616FyDeG2sLXdlJzYQMj81/XPZGwJdeNrywwF3fRUoKCQ8/
	 WQSqMmyIxWqh6/HiF9WVU4/MaTCFSzxOYfIv8rOxR/JWeHTVp9ysOwQgIg8MJiCZUfyOy
	 gH7Fq4UrJ4nL5Vdn272GtLTZaTzVaYwmWMhN8z47jAtvJe++VIZthzh0qqhwX+dfjLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="mKLza6/J";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F63606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 19:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F63606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=mKLza6/J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=OEkPj4PjYth92879bxQ8kiYVv3ODOEvNEkMKQaEOUIc=; b=mKLza6/JsLLB3D4jaXhVbqfQK6
	AH/L4SB4AniPk+XlwB4Rjp8JdknSTnNIHJzUyEI2sDDpkAJAnxo9dXBaLVqdyjh8iaxa+R80C/tai
	WJig7G8Qrj16TfEqGTQisld2FlYIe232b+36b3TXbFvgUNb9ccnpo23vgbjSFmzC9DuU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xk518-00811j-PN; Sat, 02 Jan 2027 20:43:54 +0100
Date: Sat, 2 Jan 2027 20:43:54 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Victor Irzak <victor.irzak@zomp.com>
Cc: netdev@vger.kernel.org, linux@armlinux.org.uk, hkallweit1@gmail.com,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com
Subject: Re: [RFC PATCH net-next 2/2] net: phylink: fall back to 1000base-X
 for SFP modules
Message-ID: <4863d52b-07c2-43c7-bf28-76bd66265f7a@lunn.ch>
References: <b27c32ef-4e46-4c62-9633-874d3a0c36fe@lunn.ch>
 <20270101224430.419577-1-victor.irzak@zomp.com>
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
In-Reply-To: <20270101224430.419577-1-victor.irzak@zomp.com>

> I ran that from a watchdog script before writing the patch. The drawback
> is that each distribution would need such a daemon, with its own list of
> affected modules, while the kernel already identifies the module and
> knows when the link is down.

Yes, this is why i was asking about the user space stack. If you were
using that, it would of been a better location. However, you are not.

It is a lot of code, and it is not simple. I would like to see what
the LLM review bot makes of it, have you correctly handled all the
corner cases, the module gets hot-unplugged while transitions are
happening etc.

	  Andrew
