Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427724;
	b=BvakWw7ehvbAP6qJYEm/niXCgN+wnkQcGLQURRbPF+lTCZ15cZw1T74GeFhS98QDrTCG
	 dl9kTct9oY1tGRUMmP988hadBenjyKRok1c7DUUTXKvT6piYBWStz+GGDH0nw5UVTQe2X
	 sWXIzyibA6mP5o4+atcpQTr4IsZW3PStIOAvUVD8hp2m7bW80/NHlVrtXlSJgVU2Ia1JG
	 El4ZmkQZSRjkhqBYRuKDjTX8Cm/BqYuI5xrKpgJP1xYtpNTjzoBTefQMRdeAYTqQsf5sU
	 2/ahMtwC5TvolcL5ZU4mJ7/zd5gcBq/gFkR7sWVVSt7Vx8w1cB//l5yjx+6a9zDjUIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427724;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nyiKI0x1yXX43BUODINHI39/XQw+54Ig8zCwLVoznQQ=;
	b=l/aJ2oEMZbtJutyw7ChCMudzhOY+lrmKUf6/mxysIaZpaXaRD2X19HV9Eg9fyAvnqKx3
	 uLRuYg+rzN5+TFGaCpsv65QFQ4SMPn/ScNstrnmWleAkav33XGLxIvJGRuVv1I2DrRRyW
	 YMypuBxm6eo1NcaYFPu7U7dNpMpnS5EOKO6vC9e+AeBZKQ18AK6O6UlKy9CeFXw7dog9D
	 TUL44Ymr38aO7vOCUm0HLtlQXz0rlqkGcysxw0QBYp/VSTZoSwP9XRVombGj1ag1+fuHo
	 jZR/JApT50V8NjCzplKN5JqKyPGv/la5a+QtWmAHqn5u0Z5SpQjKRMu5Ac+lefdGfcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DI3QovDA;
	arc=none smtp.remote-ip=95.215.58.21
Received: from out-21.mta1.migadu.com (out-21.mta1.migadu.com [95.215.58.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00661606A685
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 03:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00661606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DI3QovDA
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=o5Zbg5dOTB+O3A7HnD372xw9pQVTdNN8tULBbxHA8cc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798427721; v=1; x=1799032521;
 b=DI3QovDA0mkWQjKALLz3bb/KjTEPorljDekeEQwGRFfn+dPrVVhQCPgheJDfJNw16iNdDXq2
 083S0vI+d/fpzvfx7zZS7EhNDVDeKwwl2fHZG0beP6DUCSdG5Gjs+/5NcgbSdmAIX48vM6rg7bj
 TU65yhBdIuWdr1dzNH+ZhdTA=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 88442d0e1367c64a;
	Mon, 28 Dec 2026 03:15:20 +0000
X-Mizu-Trace-ID: 88442d0e1367c64a
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 11:15:12 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Qipeng Ding <goodmandqp@gmail.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	shuah@kernel.org
Subject: Re: [PATCH net] selftests: net: udpgro_bench: use IPv6 arguments for
 TCP
Message-ID: <azHUFJtV2BIYmrjX@fedora>
References: <20261225093925.1144-1-goodmandqp@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225093925.1144-1-goodmandqp@gmail.com>

On Fri, Dec 25, 2026 at 05:39:24PM +0800, Qipeng Ding wrote:
> udpgro_bench.sh runs TCP, UDP GSO and UDP GSO with GRO benchmarks for
> each address family. The IPv6 block passes ipv4_args to run_tcp(),
> repeating the IPv4 TCP run and omitting the IPv6 TCP baseline.
> 
> Pass ipv6_args to run_tcp() in the IPv6 block.
> 
> Run the original and fixed zero-argument scripts with a stubbed
> namespace driver recording the arguments. Only the fourth of the six
> calls changes, from the IPv4 to the IPv6 TCP command. The other five
> calls are unchanged. This checks dispatch, not benchmark performance;
> the actual network benchmark was not run.
> 
> The issue was identified during data-driven white-box reconciliation
> of structured protocol data with open-source code using AI. ChatGPT
> assisted with source review, the fix, the changelog and the isolated
> dispatch test.
> 
> Fixes: e87f53b4fab7 ("selftests: add some benchmark for UDP GRO")
> Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
> ---
>  tools/testing/selftests/net/udpgro_bench.sh | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/net/udpgro_bench.sh b/tools/testing/selftests/net/udpgro_bench.sh
> index 54fa482..2efc1cd 100755
> --- a/tools/testing/selftests/net/udpgro_bench.sh
> +++ b/tools/testing/selftests/net/udpgro_bench.sh
> @@ -79,7 +79,7 @@ run_all() {
>  	run_udp "${ipv4_args}"
>  
>  	echo "ipv6"
> -	run_tcp "${ipv4_args}"
> +	run_tcp "${ipv6_args}"
>  	run_udp "${ipv6_args}"
>  }
>  
> -- 
> 2.55.0.windows.3
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
