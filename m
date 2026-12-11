Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959932;
	b=UZua0jpjnYvwWEE7fg4WfoXFsrItiBYr9vDpOoHCnFW9Rn+HOfkDUtPq2llNq5bKYZ4+
	 1xZFha3ngcUxDUB0akL8G7601J6YFCWvjD1zVyU/N2p3SsSsQ3JH2Y3ror4Z1LDwf8Dtx
	 Ee50oDMJ11VwH23eRooK0syfWRc0LGst36YrBJfHIenug+KUb8oPudTfXtXR4pAaZNDA4
	 +WckIeQAN9u0lRaY0fI0FaH+3b2qH7RVOPJYkD38NdQQlEk1VTa3i7O4O4bnDBedQsygu
	 YWb0/1+OzEqjyCZsIiPdAr2JBWuRu3T3C9cXAIALqj1AG+1id1oIf8XDRFmrKPCQBjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959932;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/5c9GfujOjOoNCwov7dnFB5oYuojUYcC47t7GZdjdFs=;
	b=3dO+QSrxVNw5XPLZoiMZdhCDQwDVRmRSypmZNmPp+MzdZhxRBxM+6/YqaGBfQ4KVibCB
	 mYoC4qIeKNJQBzrdEpWxelxF44ANbGry6K+pr5uz3bqjvDZSyoDoa2r0ehuCVaA6Z47WN
	 dllbfyKwJ1AAc/VUTNuK+G+LcKQjvRxOPLDzQCPatp4H4TqsmSiyK5QU1qO/PaSk0mTxI
	 3MVr8irf0wbMX/KKllM9jHFk0Bxd0aVLA4nmZotDJPlFD4IXFSlr/ELVdwB1bHnJ/kLaA
	 puMhIlCk6pYhmMXtbqSxpLeZDASt0fXSsOTz+aUXc8txOqlWkvGSOFliM1npK8hLJmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hoXhpL8S;
	arc=none smtp.remote-ip=95.215.58.199
Received: from mta1.migadu.com (out-199.mta1.migadu.com [95.215.58.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8464606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8464606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hoXhpL8S
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=K5uFDlvJ5qT804PgJckgkWyN1Hs35JfN0qyLVmOyJ90=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796959929; v=1; x=1797564729;
 b=hoXhpL8SY1A4+dmbBAoGpiFp3O67BXr/xEMsLo3gEEZD/VNAAxrtzupcviXVLlUVF3eeJft/
 q4yHv21cVoCN1z1qle3M2c5kyl7AMPEUV9AmwzzgKlTyi+hFSG8oVZ0nAEyqSL8QWZs2m0qQwoH
 YpE6MZ2l6qYt7ymCZ1v0eZAw=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 53140e823243fe54;
	Fri, 11 Dec 2026 03:32:09 +0000
X-Mizu-Trace-ID: 53140e823243fe54
X-Migadu-Flow: FLOW_OUT
Message-ID: <df3d1413-0d97-4ca8-b7d3-6ed288d9bae6@linux.dev>
Date: Fri, 11 Dec 2026 11:32:01 +0800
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
Subject: Re: [PATCH net] tcp: roccet: reject bic_scale values that overflow
 cube_rtt_scale
To: Linkui Xiao <xiaolinkui@126.com>, Eric Dumazet <edumazet@kernel.org>,
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>,
 netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Tim Fuechsel <t.fuechsel@gmx.de>,
 Lukas Prause <lukas.prause@ikt.uni-hannover.de>,
 Linkui Xiao <xiaolinkui@kylinos.cn>
References: <20261209023559.39919-1-xiaolinkui@126.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261209023559.39919-1-xiaolinkui@126.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/9/26 10:35 AM, Linkui Xiao wrote:
> From: Linkui Xiao <xiaolinkui@kylinos.cn>
> 
> param_precompute() computes the scaling factor for a 100ms RTT as
> 
> 	cube_rtt_scale = (bic_scale * 10);
> 
> bic_scale is an int module parameter, so the multiplication is done in
> signed int arithmetic. For bic_scale > INT_MAX / 10 (214748364) the
> product overflows, which is undefined behaviour; in practice it wraps
> and cube_rtt_scale gets a bogus value. For example bic_scale=2000000000
> produces cube_rtt_scale=2820130816 instead of 20000000000, and
> bictcp_update() then computes the cubic curve from a wrong scale:
> 
> 	delta = (cube_rtt_scale * offs * offs * offs) >> (10 + 3 * BICTCP_HZ);
> 
> CUBIC rejects such parameters since commit 7d52b5d16afc ("tcp_cubic:
> fix divide by zero and endless loop on bad module params"), but ROCCET

I think I missed this part.

> uses the same precompute code while its param_check() only rejects
> bic_scale <= 0.
> 
> Add the same INT_MAX / 10 bound to param_check(), which roccet_register()
> calls before param_precompute(), so module load fails with -EINVAL for
> an out-of-range value. bic_scale is a 0444 parameter and can only be set
> at module load time, so this single check covers all inputs.
> 
> Setting an out-of-range bic_scale requires loading the module with a
> custom parameter value (CAP_SYS_MODULE), so this is a regular bug
> rather than a security issue.
> 
> Fixes: 819d59638796 ("tcp: Add TCP ROCCET congestion control module.")
> Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>


Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>

> ---
> The Fixes commit is only in v7.4-rc1 and later, so no stable backport
> is needed.
> 
> Verified with a userspace reproducer of the scaling arithmetic: the
> old check accepts bic_scale=2000000000 and the product wraps to
> 2820130816, the new check rejects it, and the boundary value 214748364
> is still accepted (214748364 * 10 = 2147483640 fits in int).
> Build-tested net/ipv4/tcp_roccet.o; not runtime-tested with a live
> module load.
> 
>  net/ipv4/tcp_roccet.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/net/ipv4/tcp_roccet.c b/net/ipv4/tcp_roccet.c
> index 04b9e5246612..23230e315bbc 100644
> --- a/net/ipv4/tcp_roccet.c
> +++ b/net/ipv4/tcp_roccet.c
> @@ -196,8 +196,9 @@ static int param_check(void)
>  		return -EINVAL;
>  	}
>  
> -	if (bic_scale <= 0) {
> -		pr_err_once("TCP ROCCET: bic_scale must be positive\n");
> +	if (bic_scale <= 0 || bic_scale > INT_MAX / 10) {
> +		pr_err_once("TCP ROCCET: bic_scale must be between 1 and %d\n",
> +			    INT_MAX / 10);
>  
>  		return -EINVAL;
>  	}

