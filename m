Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563410;
	b=2q6DjwG86l41qXk4WFriqChIjkFs8r+hG3kYTMr0FL1a4sbgFRsrP/UmzkswtWhOxvo+
	 rjSeoIdNgbqh5o2XE1+tluLxRPqkBeaCXxEX73akNoHq2OQXnRDRe5TsISAyLny4T/XJl
	 v3QVqXazuu9TLEa1JJ9t9xOMoSniiFKwcCWxQ138mYi1IwXMD/j8JzRbmb4anYMwgxqty
	 ZQ9b0cTNKPE9RAngGmLwHu+qVfRhIrf4gKP58xAYUyOPIKt0L9lRMi1DOYuBq6uCEn4JQ
	 TykGDt1japck+DuK2ITvWU9LjeQufauXebTifY7oay5i8CK9fRwwgIdnrDQq5OCCprg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563410;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=sXid/qalWdhCZXjoUuZExDMxZ41oHK5+hdUbMfIY0WU=;
	b=4Phsqk+61mErzAi3AwnRdVGnGfXto3J8aeWu9owtdVlFkiylU42A2VNMeVcxgq818QK6
	 x2GZhytumKlmDDz9zTmOktwvyzzIBA8R1HhV/eytLwMahhxKP13xFBA8pTrDU8d/vGj6h
	 ZtHLARP25PfjvK9T8BDWbHi3L6nnQP0yNDBrN4gNRZM9nH7nCLZJz8ATri9KYTn4Cj887
	 iTRtcdoySfdsCX04IBH2jNB9ITT01dwex/0gbw4aG6+NX+elHmmKno7jzXa95J5UVB1O4
	 +JPOYCEAiGhyw72kxkHKS2pxsUP2ySS0vUKFD4SuMeh/9w096g2awYI2/8uj6diZkYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=f2z6LzU6;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B76E606A683
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 16:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B76E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=f2z6LzU6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=sXid/qalWdhCZXjoUuZExDMxZ41oHK5+hdUbMfIY0WU=; b=f2z6LzU60BDtCB9dOy4wiplUQ6
	hcJtxM6Ks5ani4ctPzAjsqeycICmVVTqY0LEhF/Qts2MH65C8ozhvmTZbZ7PTNyfz2puVlxEPfopR
	plDsuW9OJT7BOm/TyDAywK1CyCzq2+0SsmCLiHg4r3mEihhASYhOsmqHPl2tY3G7myeY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xiaUo-007UB6-5h; Tue, 29 Dec 2026 17:56:22 +0100
Date: Tue, 29 Dec 2026 17:56:22 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org
Subject: Re: [PATCH net-next] net: dsa: realtek: make variant structs static
Message-ID: <597cbb6e-e807-4ae2-9f07-409ee4cfdbca@lunn.ch>
References: <20261229-realtek_cleanstatic-v1-1-acda02f97f66@gmail.com>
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
In-Reply-To: <20261229-realtek_cleanstatic-v1-1-acda02f97f66@gmail.com>

On Tue, Dec 29, 2026 at 10:35:08AM -0300, Luiz Angelo Daros de Luca wrote:
> rtl8365mb_variant and rtl8366rb_variant are only referenced within their
> respective source files and do not need external linkage.
> 
> Mark both definitions static and remove their unused extern declarations
> from realtek.h.
> 
> Signed-off-by: Luiz Angelo Daros de Luca <luizluca@gmail.com>

We are in the merge window, so you will need to resubmit this next
year:

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
