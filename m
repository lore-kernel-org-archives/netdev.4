Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065540;
	b=qZJUJ1gF1UH8sVJrMAqmWowThGkeJFv4LGvtoegX76w54yzVjh2UQ4x+JxIImZATQHbm
	 4xDGIuZxU7dnIcbRtXH0o5AjEpNXI739VJFKhleKDDhJiFY1z4nq06WG4NJrAoDnRBCn7
	 Ztfya0NWxxSwMEhatSQq+1WYDM5GUgqvGzxpf3whFbNgTJiIalidDnrC8UFyuvSNrjsbV
	 +AF7GTs3DRXpRCLpbbdfODsotv5+/NrNyQDSmPNS0Yw3nWdPw5C4YKCvraUteBdw2waxZ
	 ycFbESMNzIy+YfRAVf7R+HeqVRvvLb9a9PANmZ9VYDJujm+i3hiAl4OIyl6tgVPOYvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065540;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=W4IPMxwnMYuL8bLb3icb24QgNwAX4+M9Zo9K41MiKpM=;
	b=IbPriteboH1j6gXF/7ulMjWEbVJ+zvyMH35eDWPIn8moonrGYhZAoWcGu/CNPPCzz7HG
	 eCibn+oyIqGEOQa9iOapXHxlF02TYSSutcCB+Asy+O+Lg6oFY5QmuR7oMGXtkgP8WYFwH
	 LKNOvzrAHuhypffaJZa1Tck1/OLyi+aqTeeP6bt+JpMzPZi3gdDvvAfUWI+cY4K8Olo6z
	 MRdIbkaLCjT3SMMdsQQTfbu8gqRHhXocZw2C7R0NfGgclJ5fG2llex2fPhk2ZjMtMu+2P
	 ma5MFtz6NExL0jFFbouBjrO7pat6kYfYL4+8S0V+LEzkNfi44zfvdL2fe+x/eT4mdPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mhXgnsRG;
	arc=none smtp.remote-ip=91.218.175.200
Received: from out-200.mta0.migadu.com (out-200.mta0.migadu.com [91.218.175.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7FF606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 22:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB7FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mhXgnsRG
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QhS3CpJPQijTnCTHjX26tSAsqQXfnDYhInxGWHNCL5w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798065536; v=1; x=1798670336;
 b=mhXgnsRGkee6haN9qu8HH0+4n9feDxDT54zzMp2/FDJyAFLRBOlMuR0nOWOHUXNOC6ACnQzV
 AduxQoBJ7Ri4sonhUTTfQ0GQrYeBPjJW35T8YYF+tUoW6P0dvZXWuSrSXeT0ZrXzHBAMi5gedTb
 81xxhcMZcpUo/YgHyd/mO7wY=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 206415ae6791c2fd;
	Wed, 23 Dec 2026 22:38:56 +0000
X-Mizu-Trace-ID: 206415ae6791c2fd
X-Migadu-Flow: FLOW_OUT
Message-ID: <9b55fa2e-2ce1-45e0-993a-81d8d820df9a@linux.dev>
Date: Wed, 23 Dec 2026 22:38:54 +0000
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
Subject: Re: [PATCH net] net: dsa: sja1105: unregister the PTP clock if the
 PTP reset fails
To: Alex Guo <alexguo1023@gmail.com>, Vladimir Oltean <olteanv@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Paolo Abeni <pabeni@redhat.com>
References: <179801222589.3130495.14977763803577291865@gmail.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <179801222589.3130495.14977763803577291865@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 23/12/2026 07:50, Alex Guo wrote:
> sja1105_ptp_clock_register() registers the PHC with ptp_clock_register()
> and then returns the result of sja1105_ptp_reset(), which writes to the
> switch over SPI and can fail. In that case the clock stays registered, but
> sja1105_setup() treats the failure as 'not registered' and unwinds from
> out_flower_teardown, skipping sja1105_ptp_clock_unregister().
> 
> The PHC and its aux worker are then left live while the driver's private
> data is torn down, and the ptp_clock object is leaked.
> 
> Unregister the clock in sja1105_ptp_clock_register() when
> sja1105_ptp_reset() fails. sja1105_ptp_clock_unregister() is a no-op once
> ptp_data->clock is NULL, so the later unwind remains safe.
Well, if the PHC is not usable until sja1105_ptp_reset() completes 
successfully, then it has to be run before ptp_clock_register(). The
better fix would be proper init/publish ordering.

qq for Vladimir:
Can we get rid of extts_timer in this driver? AFAIU, it's only meaning
is to kick off ptp worker to check extts status when there is no packet
timestamping work scheduled. It can keep the same (((jiffies / 
SJA1105_EXTTS_INTERVAL) + 1) * SJA1105_EXTTS_INTERVAL) pace by return
value, and extts status will be polled more frequent with RX timestamp
request kicking the same worker per packet.
