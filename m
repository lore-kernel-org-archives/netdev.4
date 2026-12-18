Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621360;
	b=uKLT0oGubJe+pYPhCHKRaVUjCFENXxMA3PclnrOyj5E8U0NpsRM43z2clAyDn2GiFqsX
	 gHt74IFfQl6wEb/Y9IJyHBTNVB2/g2DHvUKZM8kOCf68sCbnqTOpKFIyAtvYlBjFuilvM
	 a+WYokETuePHvNnTzhvvwkUX8dRVfiRqmOTqL14o+XF7Su4etKtNsqAgJUByrlazhEBJX
	 NstE39yU0/MgpQKjTTqkCGng2/10KC1HYmpjlHeQ0ijCj9YyFNxrX3xGHBAwi8hwY9iCD
	 S5wXS0ljztY4xebcRzVcErqJH9YoXJ/aYkBEj+ihrAPWS5QUJB70OMV5Y+AXONeZLeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621360;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5WqZ7UX8M9ltXCJJgQVejIpvoTpTMkmxwmT68oiQoHs=;
	b=HRzn7mZzQYU+Bd68LGgo0BEI7tDhP9cr26xFm4J9q4x6S4z0mj5y0yipV8gFCIQbAIbZ
	 7E5BQBksmIDdLCQC8MUHqw2wIN4E9xuEwoqizWB/kxhbk2hppLZRNKwU99LQfzjM9ScRp
	 W4CFAROp9nehUtcy68ZI86P5Wmb2Kgos9rYw6OFnFPgzKqTjbsHFDDk5v75ie1GMgzeC8
	 ziPPWJX3mx4Dt66g5DgdqA7w7D/iMn+IBTOC+8MsUcJY/GMHeE1hV/ZWm3oKBk7ajiv7Z
	 QyLZ5E0txgR+JY3X/aibfqFdPpjeGM0Le+LSD3GGDqPu7kJA8VGljkzRr8kQuCtbIZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EIs8oloc;
	arc=none smtp.remote-ip=95.215.58.144
Received: from mta1.migadu.com (out-144.mta1.migadu.com [95.215.58.144])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0079B606A680
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0079B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EIs8oloc
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=n/JydVqbA/Zaf4MxmvieXCf7l43LQA0s0lVceualJWQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797621357; v=1; x=1798226157;
 b=EIs8olocfMewTK8LKhBQKBdT6C8CSVc06H9zCS1Wu3DYMS4eT4aY+domZ0HciTZNzMyMZCD0
 ZLtMVnRZaqFI1tQFHgp4mEIWv30qkymmVU5fQ1+4jon+Ry1o+kYIbsPQk6UF9/CZr8bq1wH1ZcB
 /otcy0quAeQIQPB5A69Gawx8=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 107dd710f4df6e59;
	Fri, 18 Dec 2026 19:15:57 +0000
X-Mizu-Trace-ID: 107dd710f4df6e59
X-Migadu-Flow: FLOW_OUT
Message-ID: <bfa73688-429a-42d0-afb6-8bc1be443fe7@linux.dev>
Date: Fri, 18 Dec 2026 19:15:56 +0000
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
Subject: Re: [PATCH net] net: phy: microchip_rds_ptp: remove matched rx_ts
 entry under rx_ts_lock
To: Junlin Li <junlin_0118@163.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212105433.82915-1-junlin_0118@163.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261212105433.82915-1-junlin_0118@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/2026 10:54, Junlin Li wrote:
> mchp_rds_ptp_match_rx_skb() finds a matching entry in clock->rx_ts_list
> under clock->rx_ts_lock, releases the lock, and only then calls
> list_del() and kfree() on rx_ts_var. Concurrent callers of
> mchp_rds_ptp_match_rx_skb(), mchp_rds_ptp_match_rx_ts(), or
> mchp_rds_ptp_hwtstamp_set() can corrupt rx_ts_list or double-free the
> same entry.
> 
> Call list_del() while still holding clock->rx_ts_lock and move
> netif_rx() outside the spinlock, matching lan8814_match_rx_skb() in
> micrel.c.
> 
> LLM assistance was used for code review.
> Runtime testing was not performed due to lack of the required hardware.
> 
> Fixes: fa51199c5f34 ("net: phy: microchip_rds_ptp : Add rds ptp library for Microchip phys")
> Signed-off-by: Junlin Li <junlin_0118@163.com>

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
