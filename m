Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633129;
	b=a/0y9SiebkAD8rB0nT8IF8Z5DnzkAXoh0gXhVUwQ46aoSiovB+IyZUheYKsOsqcXe5FJ
	 IbPfqO8tTxFmMpuU3NWHfD1Cpp1BG/LK7XlyWjYPd2FICi8avPUF4tjDPAHW8r90g/yFd
	 vMMQs62vE3gCM77liCOw0B1O/oWhqiNArYELet+3yPP7vdDonKUg9zYLS9RRg9fTYeRe8
	 gwqYrCnCNC1z3K/iahovGxWmHoDBB6c+2VYcPDxjkmJxpMowAyR4Fb+r+ZH4xTFqM3+X3
	 hPb5NdRobM70KGAZ1PRnCgE8wiVUfxcBSFH5qm17Vm98ByiW076ISwT+gshyzK0Fb+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633129;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wN8nHfQx1tvor92w/wKFnpWY3CZGpTs0HFb9sRuwRJY=;
	b=WIY52Z8ixUX7X4oD6eTPwqLAsjEuWaqngZLuHXSWA2xC9v36uTIQvJrVgDi0YctGsUst
	 1RcMGU3CwYqKX1+2yKhb5tgiLnWznzB69wImH9MA4HlP2+c+hPWyZY/bf0zRiez9KCXhb
	 8sRD9VYeMH99yCw1UP6eyjuJppP83YEGFYZRVsBhR+FE+X1xMGuI6xPoGKBlAU8Z4veKx
	 /OuxKr7h16xzD6dY867iTZHYxGdgqNa3D8l3AsQIk301mUy8ifWmLSKf5tHCipA3h9Zsp
	 O72xo0dFkxUp/LG+zVe0eUhbRQKzpXia0jWecjNyzXEDM2jIeabdaYDVXyle/5GKINg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oTDCe6t1;
	arc=none smtp.remote-ip=95.215.58.44
Received: from mta1.migadu.com (out-44.mta1.migadu.com [95.215.58.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F334E606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 08:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F334E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oTDCe6t1
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=U4e40SKd0DZfDRi49mJfFDL7qyU2QLQm0iUhjCGYVKI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796633127; v=1; x=1797237927;
 b=oTDCe6t1MB91wt9/sYi1ABnc3DNb0ONDDwhqVFKs3IMD19GBy6r44klbjebkDCBZiKVvhD+w
 BtZC4CPYJtHXXRnVgcWU/vkcgk2BhtHAwMoJNvBe+zJZdI+VjJEiNVlNghaXPoVbwqHCQwWSfFg
 Zxe9CW9OJNvTYlv4Y1voyGME=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 6cb5baf9202e15d6;
	Mon, 07 Dec 2026 08:45:26 +0000
X-Mizu-Trace-ID: 6cb5baf9202e15d6
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 16:45:16 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Tim Menninger <tmenninger@everpuredata.com>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, horms@kernel.org, shuah@kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] selftests: fib_nexthops: Reset rc before the no
 valid neighbor tests
Message-ID: <axZyHMpvjvy_9WuA@fedora>
References: <20261206154325.791727-1-tmenninger@everpuredata.com>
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
In-Reply-To: <20261206154325.791727-1-tmenninger@everpuredata.com>

Hi Tim,
On Sun, Dec 06, 2026 at 03:43:25PM +0000, Tim Menninger wrote:
> The "Multipath selection with no valid neighbor" tests in
> ipv4_mpath_select() and ipv6_mpath_select() don't set rc themselves,
> so they report the result of the test before them. Reset rc first.
> 
> Fixes: c7e95bbda822 ("selftests: net: Add test cases for nexthop groups with invalid neighbors")
> Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
> ---
>  tools/testing/selftests/net/fib_nexthops.sh | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/tools/testing/selftests/net/fib_nexthops.sh b/tools/testing/selftests/net/fib_nexthops.sh
> index adbec51917eb..264ac202d188 100755
> --- a/tools/testing/selftests/net/fib_nexthops.sh
> +++ b/tools/testing/selftests/net/fib_nexthops.sh
> @@ -814,6 +814,7 @@ ipv4_mpath_select()
>  	done
>  	log_test $rc 0 "Use valid neighbor during multipath selection"
>  
> +	rc=0
>  	run_cmd "$IP neigh add 172.16.1.2 dev veth1 nud incomplete"
>  	run_cmd "$IP neigh add 172.16.2.2 dev veth3 nud incomplete"
>  	run_cmd "$IP route get 172.16.101.1"
> @@ -867,6 +868,7 @@ ipv6_mpath_select()
>  	done
>  	log_test $rc 0 "Use valid neighbor during multipath selection"
>  
> +	rc=0
>  	run_cmd "$IP neigh add 2001:db8:91::2 dev veth1 nud incomplete"
>  	run_cmd "$IP neigh add 2001:db8:92::2 dev veth3 nud incomplete"
>  	run_cmd "$IP route get 2001:db8:101::1"
> -- 
> 2.53.0
> 

Each run_cmd will reset "rc". The later checking only make sure the
system works good.

        run_cmd "$IP route get 172.16.101.1"
        # if we did not crash, success
        log_test $rc 0 "Multipath selection with no valid neighbor"

Thanks
Hangbin
