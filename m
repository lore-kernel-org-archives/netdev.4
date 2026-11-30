Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045845;
	b=ZL5XKynPu2kazvKGCqQ7a3IZIFebN0Up/s9Ib7Um1+MYEIlwq7WJUhMCLsI8uYDIgrYM
	 ek8lzAb1V1axKBU0ZGarSrJ6rZMbG/uJM7BmX8akPZ7n79bMqiLIOLfo/rhftuHwXtqQ6
	 DNxkQScsLS5GkyJDVy5nsvxjAUj7m0xn6l8fQulyByggNt5cnTLOCx6MYCBPiUNuC7ztY
	 OLaWZ+aWY20Z60yS7VMKBsc0G3/gDLQvazYoNPCkjXhh2aqKEftgncr6Ggffivfby2dit
	 rytHZJutLRkRAsbSnrM0YKqFYHh+ehxdKzy4eCLBwjKnIV/jpwjPukX3fPnEA+b1tzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045845;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=MnqDT4j1U6J6pZTIJVHaUcn1MzMZ3/3X4iTSvrDovV8=;
	b=n0iuZ9Po4tJXfSKVYfTH0EuVMz53JcrE8XB1MZt/a6NGyEdzfssGnVX6AvBhe2ZDRXZ8
	 jFxHe0TamQ+9bNSVkseR23VTGr8AvXOh53RCcvoTgluhbNWRy0p1oTaSiWoTiZMxC3MPl
	 CFYERsCU9/bcBXe+yAP4ll5bEbed1yjw+gaEHa1kGMB7AkPegQDm8YF6NadzuQy7/xrSr
	 1C+UEDlkxicvYeGwSuLfdE+l7HiOVtCjQS9brjwRaHnlEXP/b0JdyVLknoAVhdqap0CJx
	 WmtCQE30nlUomaYHGUHU2lSMiWmg2169GJjIgui+yO6fX7qG5sDjh1YZRDQsXeochaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=dpQEEqtW;
	arc=none smtp.remote-ip=195.10.208.50
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org [195.10.208.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF87606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 13:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF87606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=dpQEEqtW
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jdQ6z25g0z9tJw;
	Mon, 30 Nov 2026 14:37:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796045835;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MnqDT4j1U6J6pZTIJVHaUcn1MzMZ3/3X4iTSvrDovV8=;
	b=dpQEEqtW9+eCLRcl2WoLg23fUloQ6SK/UiQuDOqVvxu3ANmM0vkpP7/UzUcYrqLLbPt9F+
	GV3kI/2g0mIj9GL8X8MzD0exWd7GT/Ftn4dbPbJGNAQ5S4hRKf6aUyhYyuKZGcZ5NzKzJI
	m3FM7X/4/L7eGVvm+htTWUZiHrAkXd2esRV6EX1TRvmQufXKKAHb7Hclg6SnMXqktsO2mX
	XaBHQZlUeNSZMA5yxC3FBDR8viWIBhz5OhD8fYwUX/Ls3MhkglDiMQWJtLht0TDH2dlgOJ
	TuFOQ8hZrv8u9MkZ7DkJLWZPrNndEyg3mRbI4lvgnoc7Qx3TpfIE2lrgPsn2nQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
Message-ID: <bf0d2024-1069-4d17-bb41-79caf3002c20@mandelbit.com>
Date: Mon, 30 Nov 2026 14:37:13 +0100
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
Subject: Re: [PATCH net-next v2 1/3] net: qualcomm: rmnet: recheck the
 aggregate after flushing it
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, subash.a.kasiviswanathan@oss.qualcomm.com,
 sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dnlplm@gmail.com, koen.vandeputte@citymesh.com,
 Jeremy.Jean@oss.cyber.gouv.fr
References: <20261127150827.785753-2-antonio@mandelbit.com>
 <179588035206.3135.9208603226356983404@kernel.org>
Content-Language: en-US
From: Antonio Quartulli <antonio@mandelbit.com>
Organization: Mandelbit SRL
In-Reply-To: <179588035206.3135.9208603226356983404@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jdQ6z25g0z9tJw

Hi,

On 28/11/2026 16:39, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] In rmnet_map_tx_aggregate()
>    (drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c), the retry path…
> - [Medium] In rmnet_map_tx_aggregate()
>    (drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c), the flush-and-…
> 

Yeah, although minor, both are valid..
Will spin v3.

Regards,

pw-bot: cr



-- 
Antonio Quartulli

CEO and Co-Founder
Mandelbit Srl
https://www.mandelbit.com

