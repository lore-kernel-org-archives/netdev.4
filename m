Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587758;
	b=NgeZfSZQFAfehnimh3kYbvNQZfT/XZTJNxi4tJg23KXXwB5rnWJYtwfBNz++N8xVm+ao
	 pdOAAU9H70UYdtsHr88C8sAweEY+Ri6RqXTP+VYjp/i7SuOomzvY+0wB+51cJv6cdZww4
	 9Xe+6VPr/xhNrq3ZGcDqCOVPTGN2KGKyjqHWYdDQ9i/wjtHEU5D9Jwx3FIoF9YMK3vhzb
	 w1PIOQR/DcOy/HfD/kHAOtZ/GzNp/Q9LkMVrUpzFqsLoFClYLJrV9N4m9wKvDbtZDvrPu
	 htLV5Tdlyrbh5plC7LyznZoYZ1v+y11epRWQUZvaqsJwl/IyfjlWIzQ6CUJor0IRK0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587758;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=HN0RuKSzuJZZDZ+/Wr15Tk8frF5m/YaL8vTuZQlmEo4=;
	b=tBv0AK/mfXDsIyqH7uF8ipvZ+UdRvGriCCcHApEmQkQBlsVRJePI4BhqGrm9R2cJH2gw
	 ry1qPG0iJf847wXRraT/SrEAee7PiGD3yhn/iODw096uGAxjWIAuAAk/fwcdckzG6AAyy
	 RaPVul6yzvlmgrGsZTWylgdJ3BGQWg8B+DarcvR8E1UPQMHPOi5UUYdCw5jUvjluMMTK5
	 sCzzt1HkCsd+W1ha18mKox1FpJSPOaeJGm8hf8B8JiLJyAaaUsF6dBdVMgdX31hhcGHeM
	 06j7S4WYglHyu6/9PQT+lE8mkRwdP3CTl0gZqeXXGgD1Sl9+0DzOJuSEP+A0VzLfB6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="IrfWI/h5";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2740B606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2740B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=IrfWI/h5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=HN0RuKSzuJZZDZ+/Wr15Tk8frF5m/YaL8vTuZQlmEo4=; b=IrfWI/h5uWUBOirDKGh9xeMst3
	UeboTHFW1BLxmUc0YR+yrb+MDGTzaT6jrZTRRv9Uv4sJ0ZkDISSx/WlAnOXMfYg/bkcY0gRdsUvjw
	gmqwLOTS/kKP9k6FXV2O2PqabqAjmy3xnsqPvFkt1/z4SCtTScEqIqg5NAqxNHZTqe/E=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeUgm-005rXl-3s; Fri, 18 Dec 2026 10:55:48 +0100
Date: Fri, 18 Dec 2026 10:55:48 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Tobias Klauser <tklauser@distanz.ch>
Cc: Boon Khai Ng <boon.khai.ng@altera.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, maxime.chevallier@bootlin.com
Subject: Re: [PATCH net-next] net: altera: Remove unused link state fields
Message-ID: <62186fd9-dc91-4b51-8d3f-4aabd5b0eed7@lunn.ch>
References: <20261217143643.19287-1-tklauser@distanz.ch>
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
In-Reply-To: <20261217143643.19287-1-tklauser@distanz.ch>

On Thu, Dec 17, 2026 at 03:36:43PM +0100, Tobias Klauser wrote:
> Remove oldspeed, oldduplex and oldlink from altera_tse_private. These
> fields are no longer read or written since commit fef2998203e1 ("net:
> altera: tse: convert to phylink").
> 
> Signed-off-by: Tobias Klauser <tklauser@distanz.ch>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
