Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783475;
	b=guupCvclIHMWDLBhztwPdEH9/2+JRU+E+GGsYMFLSijn+2EBsoYKzhArMab/Es+Sc5Np
	 VcZx2VW2QKpPg78GSWANoXMwNS2NcpngAg332Ter4nWjkYW3y2CGBFTq00HQtE4vW7xkS
	 alhwJJa+G/J3puqK4vkqjzAs1M7MT5g9dGVJTbusVm9g/JCWdy8uUKuPctZSUwkTI4dvF
	 yfSvXjpi/KdjCitwfGRzKmZDqLbKYUtujsw75c2SlFkUHqL89y/ONWA2zfyPnYKwFKQ5y
	 BomT5xx21pYYsn/IBgrITYGT8vHsnWAAE+Y4f8Mq01gocErRM7A8P60znFhJA57b7Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783475;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hVf/WNMcUJfLXJy7weeznRj5G0Mgc/PvbAAqLDpWotU=;
	b=SKlYiE3bpLpGW0E/MWSvFY45cwClp1TW/Ps8ZV8Gu1knOSEhSBdVV5iGn/zCXPMZ2n9J
	 AyuJebsxHIq/+RAeeKyrLPXO7G+uMDMjGVrpUs0k2O2NLRuWZ0z5SsYF3+VH7GgmaYcD1
	 mkBNX5gHC+Cbxdfg4G5Dx8dlFODXP2lq74/eyVUwWKngHbvw+sqyaUimMIbmHkOtTqLeG
	 OZlBEIknZpeGP23w2da05WbINurxdfaurmtNbr9/1S9UgPmcdF7+iiayIrHfM+ZSbqYHC
	 5dnV9NRectUiTzONAdbLaQXJ8hvFiH6pqGaetkMXd3iCHOOESl+8auingLaFuL7sp+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naL+Nc7h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05322606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naL+Nc7h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AFD21F000DA;
	Sun, 20 Dec 2026 16:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783474;
	bh=hVf/WNMcUJfLXJy7weeznRj5G0Mgc/PvbAAqLDpWotU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=naL+Nc7hhOjTaE9cpVge/yk/cAYvRCbOKTVe9vhAhX4w+PlL0kbs6El91TJkBpOyw
	 7l3qKYHwN8c1aSxsIxuQ/ksQnGUPaJg+OM2075EZcuVSyBvPk4Alw8yt88xjs0cIsm
	 UBaM4ynhyLyGKG4NFQXUWQ3hVE4A8ifxWXJ9xHz6MuhTj3ZJnBqJ5mzSetHElS/XjU
	 YqtPpxPfThC9V7iXlYqKVoymHWHd2o2tzSAuzZwdVtpweRw+bEyvJveXpPEEauTxWA
	 ybOP4PAEdIwORaBpj8VfAPj1Tl39WyWHYQr1aMgt+tZ0Ejs6XGLv2S67X5HvGTfOjE
	 KZ+3NCwmUsb/g==
Date: Sun, 20 Dec 2026 08:17:54 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean
 <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net-next v9 0/6] net: dsa: motorcomm: Reject isolated
 redirect targets
Message-ID: <20261220081754.29409532@kernel.org>
In-Reply-To: <20261217180916.3472398-1-mmyangfl@gmail.com>
References: <20261217180916.3472398-1-mmyangfl@gmail.com>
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

On Fri, 18 Dec 2026 02:09:07 +0800 David Yang wrote:
> Port isolation takes after REDIR judgment, but software delivers such
> frames. Reject such offloading and handle bridge changes.

I can't find the responses to all the High issues here even tho they
seem to have been raised before. Not enough time to investigate now
so this will have to wait for 7.6
-- 
pw-bot: defer
