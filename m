Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672184;
	b=j+A2a0xumgI7I32FVNCeNcc3H5O/7AoLXlRgBIia6OmsRER8FrUba/JVyGOH07sg2zj9
	 jRxL1CAh4OC1trvu2buu79im0Upo/fcrvJ2FbYoxA8PZ1REImUBgSwebtmQqXU9qWiimG
	 BHbFzh+AGz+WR18uLXhcKxl1fNHTjjVSwKPU9WhjcKOfsihgrdnr6GUSCdKerDtY76/CQ
	 xvp5pW6heSLGJh6f9WcPe5GV1jrgB5PginI9J5RDiW2shpf5In3oKr6twY7+3iCzRO3Kw
	 l+uyjCf93Eatug86KnyRuI+uJIDt/e4cadK5TG8GlP+jE7v1zn12aNl5AHglcu457BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672184;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ud8GxtloqSrQQVqOlznOrE5gMCY6ic9bP2BCSTqRmPE=;
	b=FNHyr9Qa48PZrwYexD/JSu3YJwewB5THAs5pWwx//kFtqswa0U9iNVHtfFL+/3/aj9JX
	 rhA2WRKgUxcC60XLp3/57czB3cmILKjup79qWQJ9fCm+G0pU2Ha+lylpjvGvxCloCjAb3
	 brHA9Hsj2QVHw1OugvIi57NHOSONLKPP2CDCu7JECRTJJ2FqrsNWiRw9l7x8youWsutRO
	 nknOKGA1Hb6b5NNwEmQMdNncXIE/2lIfZxhwBrikrcctwI4Y9rBdIkHLvRysR8Qr6mTPK
	 8uWge9yMd2OtRxHELbp1l5mG6qI2Dvga3jnvJEMy6aMLN0uV35rMT338Y98KW0sjEig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=k+Ht5WHV;
	arc=none smtp.remote-ip=95.215.58.34
Received: from mta1.migadu.com (out-34.mta1.migadu.com [95.215.58.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A7B606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A7B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=k+Ht5WHV
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dpB1qWnvMkrhE1QDbr/Mw6iWTOWPghFnSr0wD24/ZDg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796672181; v=1; x=1797276981;
 b=k+Ht5WHVmuZhFsk5HJZeLOsXinn00GTCNDVpHOtqReD0dwuz1+i5L08wjMRmm/Mrpcg22PuF
 pp914/d/wv2VUoOPDLZV6ylpUCqwzTjFOyUUAvjGPHdcdQENa0sQe8FpBChOaPN4bLfp/vYWp/Y
 7PA8mcnT+1p5CruETlmkpn/Q=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cc234d0b452d5e74;
	Mon, 07 Dec 2026 19:36:21 +0000
X-Mizu-Trace-ID: cc234d0b452d5e74
X-Migadu-Flow: FLOW_OUT
Message-ID: <172a7492-06ab-440d-998e-a651f1ca465b@linux.dev>
Date: Mon, 7 Dec 2026 19:36:20 +0000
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
Subject: Re: [PATCH net v7 2/2] ptp: shut down enabled unassigned EXTTS
 channels on unregister
To: Ahmad Byagowi <ahmadexp@gmail.com>, netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 rmk+kernel@armlinux.org.uk, vladimir.oltean@nxp.com
References: <20261127-timecard-core-v7-0-ahmadexp@gmail.com>
 <20261127-timecard-core-v7-2-ahmadexp@gmail.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261127-timecard-core-v7-2-ahmadexp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/11/2026 19:20, Ahmad Byagowi wrote:
> EXTTS requests can enable a channel without an assigned pin. The
> unregister path only disables assigned EXTTS pins, so an enabled
> unassigned channel can remain armed when resources are released.
> 
> Track successful ioctl and sysfs enables under pincfg_mux. Clear the
> bit on successful disable, including when changing a pin assignment.
> On unregister keep the existing assigned-pin cleanup and send one
> disable for each tracked channel, before disabling PPS. Do not send
> requests to unassigned channels that were never enabled. This avoids
> calling drivers that can change the pin mux on an EXTTS disable.
> 
> The calls still follow POSIX clock unregister and precede PPS source
> release. This patch does not change any driver or any pin assignment.
> 
> Developed with coding-assistant support using the v5 and v6 review.
> 
> Fixes: a60fc3294a37 ("ptp: rework ptp_clock_unregister() to disable events")
> Link: https://lore.kernel.org/r/179579937848.3135.14198689317939903929@kernel.org
> Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
> ---
>   drivers/ptp/ptp_chardev.c | 53 +++++++++++++++++++++++++++++++--------
>   drivers/ptp/ptp_clock.c   | 11 ++++++++
>   drivers/ptp/ptp_private.h |  7 +++++-
>   drivers/ptp/ptp_sysfs.c   |  2 +-
>   4 files changed, 61 insertions(+), 12 deletions(-)
> 

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
