Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824337;
	b=HMPWSxF3KheITO3WAxL1gKUA7e8U4XyJnuA+Xk1GBn4EdL8saihD8CrX2Pt7NBKCeitK
	 f/qsZT+2w24qFekTB0m8ttn3L6H2RRBhpQbbDMqzLIqe3tBPGqHT10c3p3s9r87vTrnaY
	 7xjXsn4yvFoS5jzezTIf+3elF6xnncnWcU0AKVcja5YFl9S558y2iWweCzHaHLgwkVuh1
	 AvOqd3LfxWdqQh7zrcixLLy88UK19Ut7EjqF2eeowrccBBbYsfaZp18OA021w3wgQeGrc
	 mhOr2QmnCQ9dRVqUSi5OBkj3ZPhtz/Yfa/N05FB18vfyy98OLleJS0PfxP0MTeg2DRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824337;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=UAHRxtShsz6UwCmT2nFbwR/YkB70Gm7CBCSUL2F+Lfc=;
	b=v1jSQCg3WEo5YrFTC0DBQ1gSABUYZfYqhv24c80ypgCYcozEkxOzQQMERF7CfpqgWbkM
	 dBlz96wtuvhK1aPLQCo9Vyspfu7SRTEG36gN08god74E+p4axN6RXzGRmt3UDFXNHnKxQ
	 yPjKixSe2Bp5f6yICcMsUJsL4PpRTnPc5jjOgpHfx6br2tfyS8tzS5SA/Mx+BJYJ+HxBA
	 CNq7EMLns/jj5uYMY5aUQ/1R0wx4NSkLP7V0Zw0ucsLkVlXv0nHvOlBRuTDrmN0i/GCcH
	 jKFi09v1w2eZ/hcejGt7Pj0UDkY/vA/ZrS4wZtdMutAlKXSap3imAw7KNS9SXGzeciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HKHH9nJN;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A904606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 13:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A904606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HKHH9nJN
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EC68C4E41930;
	Wed,  9 Dec 2026 13:52:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B851C601DE;
	Wed,  9 Dec 2026 13:52:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4397011ED1852;
	Wed, 09 Dec 2026 14:52:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824330; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=UAHRxtShsz6UwCmT2nFbwR/YkB70Gm7CBCSUL2F+Lfc=;
	b=HKHH9nJN2f/gA8oWu99uI7TZhLzZK+VoDRY/IUNfBMeB8WBV57cvD/4JEpoCG39QaFPTrs
	haKz6aKY9BUE3T8i7R55KZxFhaPXin72fvnhP+JAdroQYQhqGD4fC3+jIPl/OrfgFJoAcb
	nJ5LGoYg9zcle/GOKDj07zHEwwDcSmQ7mtJhqzNjoIrYeOUZbW8SA7ns/OSRyZ9YIu8V7E
	Dzcua7HSihwsbvQ3kvuW/jAuKGvo3XzRPRTI8MLi+NrTR/5lp/y4aqBRbTkgGL7X97sij3
	A1AeI+C/CP9LgVwxm5QTDjg52rbXh4QFEGbkPZ/TYAElcXyk9Pqtu8By9SBpjg==
Message-ID: <75099c13-4118-49e6-9c60-c6142e0148fa@bootlin.com>
Date: Wed, 9 Dec 2026 14:52:02 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: stmmac: dwmac-rk: Stop the DMA on shutdown
To: Alexey Charkov <alchark@flipper.net>, Heiko Stuebner <heiko@sntech.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Roger Chen <roger.chen@rock-chips.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 stable@vger.kernel.org
References: <20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Alexey,

On 12/9/26 12:07, Alexey Charkov wrote:
> Close a running interface on shutdown, so that the GMAC stops its
> receive DMA before kexec hands its memory to the next kernel. Do it in
> the glue driver, as it lacks a .shutdown callback and nothing else on
> the platform bus stops the controller: received frames otherwise keep
> landing in buffers the old kernel had posted, until the next kernel
> probes the GMAC and resets it.
> 
> Don't rely on userspace taking the interface down first, as kexec-tools
> does by default but not with --no-ifdown, nor an initramfs loader that
> issues the kexec syscalls itself: on an RK3576 board with the link up
> and LAN traffic flowing, the next kernel then fails to unpack its
> initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> frames sent after the handover found in its memory.

I'm wondering if we should generalize that for other platform glues
in stmmac, this is generic enough to consider putting that into
stmmac_platform.c. Let's leave the other bus types alone, dwmac-motorcomm
does its own thing for example, but it's on PCI.

sun8i has a shutdown, it would call the new helper + do its own shutdown
thing.

Can you implement it that way ?

Maxime

