Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595615;
	b=KhIhtnh+G5kjzBRDmNQ7sgYATzPZY5ANO90M13sxA3rm8cbW6QaQpnOtvjHYhiwf0nZd
	 70YL59PegSYJNxXU/fd8kDtaL63DPqNd/N7j+fGpn6BZoefsoFzgngIGRMhsVwSuxTLB5
	 supxjE5YcfgRmlz3It3qiRazPUo9EoJ4pfIx11N4OqiHpQYymDJn7N3ae/M2OnQrvFzYC
	 gMOXx1BG69ADnUaWmUEDZqp8putJ4tZk7L1dQ7wAY0lc+ktlNKB7I1/9iQzj1jonX4bSA
	 jpJdwhxYcQ9DfFNOZ6g2u4czIEfqFZlyOmyowJdlsqatzpdraI5grAziDfYvHrQt+1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595615;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=v3TxlM1JRC8SYhRTXscev/FCh4xMl6lhjSt0T4DDexU=;
	b=oY2G45DNwTvY12FvG4Qxw7lm7UOYeVFM90VYZkcFWawfro0HyxS1HXi69xKKjtH+PeqF
	 sOKwrgbo5fKeU+9gU+ciBpeWk39PU5IwjBKOgbQW1F2SYcUW67zbqo9m9xNJLHK4Q+slv
	 EyEQ35vDTswAjyglTnnfkDtQzbDALnUIBgVxd3uriBsMoHw58SA3RqnZIDObc5DVSq9Vs
	 4u02EOmcDeoRnnwdVQi3F15UMilVh5MxSfMiE5OZaKyZF7q7eb5LeIB/OyWcOWxeHt6J/
	 N4yFpE+Ri5kdGSLmljD8TTR4TTk0AXFShQHoRt/lojYBHEzX6G3Ui32bBb23SJzOubQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G3sG1v/j";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA101606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 01:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3sG1v/j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39BEE1F000D9;
	Wed, 30 Dec 2026 01:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595614;
	bh=v3TxlM1JRC8SYhRTXscev/FCh4xMl6lhjSt0T4DDexU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=G3sG1v/jdKes5Dzk1AaY8OqXQaOn91IVKi7CiP+7vHK3rxavnF8mQtfRuT/+0eFyC
	 27kv15aSCkdfNRqM1XPrObf5VFXePiCoj23UdVvQ4oujOK8YK2ZSTRLZRIBuecbaCq
	 ntu9XlbnL01n7QDieiw+mKYaSOqiFkvkey2ijG+OcyH/3IptbNQOGLVZVENMnFDjfA
	 pjt8tpU8lPPuhP1cxyhInGLYHFT+MKEevVTUcv53XoLG+O7agJksu5cz7/TMWVqpDv
	 pc8KH6kxFGZbiOBaouE+WCl7gkTn+xJb8CiDtseQ+7uBjvpfP8eDTUEZ4d+xZsucjl
	 DMXiAooSan7OA==
Date: Tue, 29 Dec 2026 17:53:33 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev-bot+sinfo@kernel.org, Maxime Chevallier
 <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Peilin He <he.peilin@zte.com.cn>,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: restore xmac RX checksum depth limit
 for DWXLGMAC
Message-ID: <20261229175333.67734c21@kernel.org>
In-Reply-To: <ayvuBsN6YQJSIVke@lore-desk>
References: <20261223-stmmac-fix-vlan-coe-dwxlgmac-v1-1-f02b13b92346@oss.qualcomm.com>
	<179803234069.3287.10655544732108432756@kernel.org>
	<ayvuBsN6YQJSIVke@lore-desk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 16:51:34 +0100 Lorenzo Bianconi wrote:
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> > 
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.  
> 
> The issue has been reported by sashiko in
> https://lore.kernel.org/netdev/179772814015.3147.13873630655765076704@kernel.org/
> 
> > 
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages.  
> 
> This is a theoretical problem, I have not been able to reproduce it since I do
> not have the specific hw.
> 
> > 
> >  - What hardware the change was tested on. For driver fixes please
> >    mention the device (and if relevant firmware version) used for
> >    testing, or say that the change was not tested on real hardware.  
> 
> I tested the patch on a Qualcomm rb3-gen2 board.

Could you PLEASE start adding this information to the commit messages.
