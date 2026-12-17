Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.92.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519238;
	b=J8y4y/6n9NoRHz1pfvJsca0rsD7ZM9i9USS04o7GL+FC3z+bPwbSF0NuCCMcn+PiHX5N
	 mw2q0ZkxzAxZ4t/oaZZ95B2aioUJ9brCJOUQhspbf6mIJwjKwLJmOC036NssyhKHVcVTI
	 DArNeta+qYqtE3iRLfLc6PSfk+IOFOY/1SW8tn/WbMSxflXxaMF9ObybykEPzUSRWIqik
	 iOJxvdh1OCbBqpITZ5Y09vazcGgNKND/sj5BPoqdlYn8j1IJzqgLF0GTM0WHmVbZQ4mCJ
	 58xjyRZTUkdBsiv7yro42deTVvBo/XBpajJ7k+RsoFCJ+JKLk2GwA4Q31xyFNrEwwCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519238;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=9YTWlgayAQIGXYWlLnFKANUPUVEr+oXZBi4w4wqFg+g=;
	b=zcKU7ANQNfFGnHw48E22njBfoZ4Dc8m3ClSMOhGqv1uAaEfATp6L6qflf4PltUSFvzEt
	 g3hQmI+K+tjieWh/PHc4TKCm0deBdElL7dQTpVyt/D5r6cBtH4nxB8Q+bwoUJRIEbUZ4E
	 OIHZajxrDJR6RUkTaJAUZHT4GaXWIe1tft4arYV3XAbZARsf3uOSqsIurH+qzjmQfydCu
	 cThB5VXPDA8I5d92qZKCWOv3v+bkdttsIkya8qhRW+a7jOLedIV/3fzjC5nwjhdDsME/w
	 pQPdsIj/x72U9R+LHIy16S8Lqrd0WUjyA7Vt7+W1NQpkVC8p9DcHQWnF/XLILz/XpSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=distanz.ch;
	spf=pass smtp.mailfrom=distanz.ch;
	arc=none smtp.remote-ip=178.63.92.236
Received: from sym2.noone.org (sym.noone.org [178.63.92.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C979606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C979606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=distanz.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=distanz.ch
Received: by sym2.noone.org (Postfix, from userid 1002)
	id 4jqv1c2jtSz2Ftjw; Thu, 17 Dec 2026 15:53:56 +0100 (CET)
Date: Thu, 17 Dec 2026 15:53:56 +0100
From: Tobias Klauser <tklauser@distanz.ch>
To: netdev-bot+sinfo@kernel.org
Cc: Boon Khai Ng <boon.khai.ng@altera.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net-next] net: altera: Don't leak priv->rx_ring in
 free_skbufs()
Message-ID: <20261217145355.j5d2udx7in5rt37c@distanz.ch>
References: <20261217144423.28133-1-tklauser@distanz.ch>
 <179751899758.3303.3701336049842604229@kernel.org>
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
In-Reply-To: <179751899758.3303.3701336049842604229@kernel.org>
User-Agent: NeoMutt/20170113 (1.7.2)

On 2026-12-17 at 15:49:57 +0100, netdev-bot+sinfo@kernel.org <netdev-bot+sinfo@kernel.org> wrote:
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

The issue was discovered through manual code inspection.

>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

The issue was not actually triggered.

>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

The change was not tested on real hardware.
