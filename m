Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351292;
	b=IS6ojvndL/bTQd8IKTe4JeIpmTyTFurw8Dr200bNrMgYJIrGTPjMKf6h8hWrf4YVzSoB
	 O1m9AVUJ5Fi3df040GoXtM6crcKepR1KId1rZYkbKh4ftVT9Ib1VIP7JlSSMzaExQGllt
	 NLwW0ne79zaGMEfVSHhR3puGN+1ZGFLmWj0AruMITBKUF3cEaYm5+RakAA85VNPhscuMk
	 edf61OApxwuZpiyYeXTFxnqP6U/4rTEchoanAgjmeDq8vUOl2mF8Dm7IMm9Zbuer1UEne
	 JISixLo6SluBAPL4kVrIcDaZHkd64i1bNERi2140fhYrxl+BuX1w2OhaPnOTljXN90Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351292;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=WUrNyHLZ/l2xZQ9YwWQBty7zyrlsBwotZa3buEN9MCI=;
	b=CNQY37V9ls7qU849xug9+9SF+tE3eHWW2CXmP+JJwLIC7qT40NTKLBjWpDrNEcV62knJ
	 4S8YQFhGuoY4e2z/xwGJFeStrK+dnVRjxS1dHdQLo0eOETM2coQNcq+v/5guGYS5CMyee
	 YFbCjSGrXljkdo1g3oYIRRBRH648JO+u1y6lwEfymTPnX6cvgQ4W6EpXRLGYfWX8yuyEa
	 PWIB/TsGnJKXhnEZZW9/PqwhUNv5Oy8ZU1r0w1jTVkI5IFCFvDbM0FWncYE+UcC8AOGX0
	 b6IVZjaedz+cPZNHLUt3EHrVfTuBDuPEayyDD6wX7sRgPhVp5v8LzGQBETlWVkGLR1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hFjjlg+C;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F97606A327
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F97606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hFjjlg+C
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 834A0C07284;
	Tue, 15 Dec 2026 16:14:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B09B660080;
	Tue, 15 Dec 2026 16:14:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 48948103C10B3;
	Tue, 15 Dec 2026 17:14:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797351281; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=WUrNyHLZ/l2xZQ9YwWQBty7zyrlsBwotZa3buEN9MCI=;
	b=hFjjlg+CAg+HyM0v2Fjpx4NwszrXaBZMVKkYPRoSqXyLLsjxs5LAv9G2Z1uvlXrfKUvxfN
	WhLmXyYblwKcpjC+GUNhafBHp+SioQ3gRhB4f3sIkyg6oMJA/UaG25eKmOiO/PXZXfgX6r
	3q1+Kov6uR9Mnm9+3K5kKT/VmAgH/r0chHo+BdLZZkwadBrrQq279CEoRWJOr9ChqqV3tg
	Im6C0I4PxkWZ+os6ZGVYcAuCgUbFdFHS32j0lJx6oHZ5RTnW6qEJpN3WRebyOefSUI9dvs
	gGiSIdb0jClEjNvQ9W0e7M4gDTML8SQ2iI/vdZnZt9+MaLsITL0dM98Kf4Dy8w==
Message-ID: <a0dfc4e5-52b8-4739-8dd6-9a4849620109@bootlin.com>
Date: Tue, 15 Dec 2026 17:14:36 +0100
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
Subject: Re: [net-next v3 0/7] net: z87: add MEN 16Z087 ethernet driver
To: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>,
 netdev@vger.kernel.org
Cc: dev-Felipe.Jensen@duagon.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mohsin.bashr@gmail.com, linux-kernel@vger.kernel.org
References: <20261214152855.68066-1-dev-josejavier.rodriguez@duagon.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261214152855.68066-1-dev-josejavier.rodriguez@duagon.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/14/26 16:28, Jose Javier Rodriguez Barbarin wrote:
> This series adds a driver for the MEN 16Z087 ethernet IP core, found in
> FPGAs exposed to the host through the MEN Chameleon Bus (MCB).
> 
> The MAC is based on the OpenCores ethernet design and connects to an
> external PHY over MII. It supports 10/100 Mbps in full duplex, and in
> half duplex when the IP core is configured for it. PHY and link
> management is handled by phylink. The MAC address is read from the
> board EEPROM through a bit-banged I2C adapter.

There's already a driver for the OpenCores IP :

drivers/net/ethernet/ethoc.c

from what I see, the register layout is the same as yours.

Did you consider re-using it, maybe extending it with some glue logic ?

We have a few drivers in-tree that have that same idea of a core IP
integrated in SoCs in various ways, and needing glue logic. stmmac and
macb are the big ones.

I haven't looked too deep, but I'd suggest looking this up.

Maxime

