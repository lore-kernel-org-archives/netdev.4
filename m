Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617057;
	b=sJtft343I2iJLWjjyECTZuOhGnhrmLQqNzDkL+9aWf19/LuE4hgrFXLt/532m58RcHKo
	 Qx5YExLhz0/erFUAF/l6wYIPAN/vbu2oE8iJk791/VttueRH63nWcdc/lkHqohIGAbzEO
	 8d/5AgVVKFSQ33jGNE/JmXdlDi7+ZO4DLAhQJpLRx68BQOwCSNRix+8e0HVC5JOmXyg1W
	 fSDEu1mYvKgtg9elYoNbPxh8wczx8XPD88Ad4XZAdmREpHOSnKld7w0/fHGPYe23oO2sE
	 cnH0fuj58DOkS1pOk+bWNVuuIgef4ee8haKY40rrYGmlIjb4ltqh48vZCvagTbHArZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617057;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jtH3pw+UzJJX93uC4e7QdCjeFABqadw6drDG1Y1/dZs=;
	b=oePYcyDB0RQbMbPmZcWvexptomYSCZAALJWBbtjLytYmiPs/4TFIPBSs42U+8QPHbf7x
	 4vI2Xcktjit7wbJ0qZPglBZLPOc67DGRBchbX6RlD5Dj9qyjIs+EnYpTMWwFMl54br1RL
	 EMndTQRCsm7eUsPeLyl6CFqEdffWiu4QAuDCLwL+TpHkbrTY7NhiG1yhg8UcDB7oGMl6Q
	 ApeyCjiKqjVTcoTh/gfuthBUZ1iuGYivO9MstqyyrxloF1PGJydi8bmJmIaUBSjnX6ctS
	 7tNpaU0axVPuUHtkpRFY1A8+b+bzQQUzXKZfuxT0woCZpeuN1OJsqfcPkdirRzdXneQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gEv+yEya;
	arc=none smtp.remote-ip=95.215.58.225
Received: from mta1.migadu.com (out-225.mta1.migadu.com [95.215.58.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A251606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A251606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gEv+yEya
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=P4QjZlU7agZrdzN13kxgvr49QQvusAykm0+alrH0cfQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797617054; v=1; x=1798221854;
 b=gEv+yEyabf+EHeUEsvTMcEA7HfRgviy+WndCH3HFTFtRviznk/eDaXONLRz9rAT44cQKxZ4+
 oee4aIIr6CX+flHFFy9o5sga2DZ7rOzfomn+sbx2J71VfNU6CJsU94C1VyMrTN8E4vH0tsYywNG
 ehAbsLXI47mnL76L/LxNyuxk=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 58f84c9a0cb2caa4;
	Fri, 18 Dec 2026 18:04:13 +0000
X-Mizu-Trace-ID: 58f84c9a0cb2caa4
X-Migadu-Flow: FLOW_OUT
Message-ID: <818e8736-975c-4bd5-86ce-c49617c42b1f@linux.dev>
Date: Fri, 18 Dec 2026 18:04:09 +0000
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
Subject: Re: [PATCH net-next 1/8] sfc: collect PHC registration and teardown
 in their own functions
To: Alex Austin <alex.austin@amd.com>, Andy Moreton <andy.moreton@amd.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, linux-net-drivers@amd.com
References: <20261217-sfc_extts_upstream-v1-0-ea14ecbedc61@amd.com>
 <20261217-sfc_extts_upstream-v1-1-ea14ecbedc61@amd.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261217-sfc_extts_upstream-v1-1-ea14ecbedc61@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 21:52, Alex Austin wrote:
> Move the PHC registration and teardown into helpers, so that both ends
> of the clock's lifetime are described in one place. Unwind the PPS
> workqueue if no PTP clock, for instance if CONFIG_PTP_1588_CLOCK=n.
> 
> Signed-off-by: Alex Austin <alex.austin@amd.com>
> Reviewed-by: Andy Moreton <andy.moreton@amd.com>
> ---
>   drivers/net/ethernet/sfc/ptp.c | 70 +++++++++++++++++++++++++++---------------
>   1 file changed, 46 insertions(+), 24 deletions(-)
> 

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
