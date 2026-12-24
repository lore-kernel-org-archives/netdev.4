Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103210;
	b=seiN8TDr6KDnQflEpGaL7Es4SIXssmNGQ7IB73biDlslLpI6t8IyfOePuBxNqGgT1D7S
	 OudIIDRw0XOvdV5N/363J7WNAa82fVYOvaSZKW+L0lAQ9iVEBpdzMtqIWbJVacaEBM3yf
	 7Ol+VcGu2sYDAnJfQyUeqV8S14Jg5TzAtKh5PMNitTNM9JMXh1bXt1dQ4KoZuRTIwBgZJ
	 fNTyq5P1jV8MQFYwgwp83SLfND0BaBCMIK0hwVNJ3M+aJlFqdZ1Jtt66g0ObC9nmmJVim
	 caWe/95BvC32XO/6X6rku2QNIoWKpQ2YsbaYCWoo3PXM/BxEMs1DTW+1M+xws3gsoUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103210;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mtoJ3c+pSXijLTGSHZvUQcFV+PYPZvH+qhPiUm8aAh0=;
	b=U2O5omlmYRYBSzYflHlcA7F9aIxcYEMqvSlYUEzCXV8o3r2QPK3I9AlRIjiqD93Ito07
	 BaFHF797ugaaXqXuzfmnr+kRjQRXkPpE4xRGTznRcHLmu7pWZnbofoIgaTXqRrkjdX8B0
	 hsHZSLz5GTqwH2N1sOMDCUvjkjDQLFPCL/1N9ZR7Su9vrVIn50g0FlJe1FimcKiYBYtYG
	 WH65VQETDuJBaE3L2pirpFGNyR05yDQyZJ3eBKdk+yB+a9Q5yqpUEFbTG+IdcEEMOjHNW
	 CsMba6CjUjkGFQbQpFMbShTEE5mTTLjb5g4Yhauab1aOZC3QIhootI29SSSl/1pO+iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bzldT+0k;
	arc=none smtp.remote-ip=91.218.175.39
Received: from out-39.mta0.migadu.com (out-39.mta0.migadu.com [91.218.175.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56291606A333
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 09:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56291606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bzldT+0k
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yYlDkrIQi8K1qOnpENFWC/39lAeKQGKslh8cHe+BU8E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798103207; v=1; x=1798708007;
 b=bzldT+0ke7XI72spnFnMmm8wBlcOolBJKz+ZYJwwQodyTeD1o9po7sm40XQJhlHXmvfLHUWe
 1KHLI7rFiTGsWdBhNU7qDa1YQL/VdKrsW7jSPjmwTw1jyykp8zKl3yaGPGSFT/DrogdduwspBQu
 PSG6DHVgm1Npg4zb/H6hnBF8=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id a604cfb1884efeea;
	Thu, 24 Dec 2026 09:06:46 +0000
X-Mizu-Trace-ID: a604cfb1884efeea
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 17:06:35 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Qipeng Ding <goodmandqp@gmail.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	shuah@kernel.org
Subject: Re: [PATCH net v2] selftests: net: propagate arp/ndisc test failures
Message-ID: <ayzgm8O3v1Dr4KZn@fedora>
References: <ayx9Xleg8a1r-CaI@fedora>
 <20261224065001.652-1-goodmandqp@gmail.com>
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
In-Reply-To: <20261224065001.652-1-goodmandqp@gmail.com>

On Thu, Dec 24, 2026 at 02:49:52PM +0800, Qipeng Ding wrote:
> arp_test_gratuitous() and ndisc_test_untracked_advertisements()
> print [FAIL] when their verifier rejects a result. Neither records
> the failure in EXIT_STATUS. Both functions then clean up and return
> success, so the script may return zero despite failed tests. The
> kselftest runner consequently reports the script as passing.
> 
> Set EXIT_STATUS to ksft_fail on either failure path and return the
> aggregate exit status after running all requested tests. A later
> successful case must not erase an earlier failure.
> 
> Fixes: 0ea7b0a454ca ("selftests: net: arp_ndisc_untracked_subnets: test for arp_accept and accept_untracked_na")
> Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
> ---
> Changes in v2:
> - Move the shortened discovery and test notes below the separator,
>   as requested by Hangbin Liu. No code changes.
> 
> Found during data-driven white-box semantic reconciliation of
> structured protocol data reconstructed from standards with open-source
> implementation and test code, using AI to perform the comparison.
> In this case, tracing both [FAIL] paths showed that neither updated
> EXIT_STATUS and the aggregate status was not returned. An isolated
> reproducer confirmed a false pass in the kselftest runner.
> 
> Offline reproducer (from tools/testing/selftests/net/, before and
> after the patch):
> 
>   d=$(mktemp -d) || exit 1
>   cp arp_ndisc_untracked_subnets.sh "$d/test.sh" && cd "$d" || exit 1
>   printf '%s\n' 'ksft_skip=4' 'ksft_fail=1' 'EXIT_STATUS=0' \
>       'setup_ns(){ :; }' 'cleanup_ns(){ :; }' \
>       'slowwait_for_counter(){ :; }' >lib.sh
>   printf '#!/bin/bash\n[ "${0##*/}" = id ] && echo 0; exit 0\n' >mock
>   chmod +x mock
>   for cmd in id ip arping tcpdump tc; do ln -s mock "$cmd"; done
>   PATH="$PWD" /bin/bash test.sh; echo "rc=$?"
> 
> Four [FAIL] results, rc=0 before and rc=1 after; kselftest runner:
> ok -> not ok. Both pass bash -n. No live namespace tests. ChatGPT Dot
> assisted source review, the patch and the offline fixture.
> 
> v1: https://lore.kernel.org/netdev/20261223020359.543-1-goodmandqp@gmail.com/
> 
>  tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh b/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
> index eef5cbf..f8f0202 100755
> --- a/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
> +++ b/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
> @@ -151,6 +151,7 @@ arp_test_gratuitous() {
>  		printf "    TEST: %-60s  [ OK ]\n" "${test_msg[*]}"
>  	else
>  		printf "    TEST: %-60s  [FAIL]\n" "${test_msg[*]}"
> +		EXIT_STATUS=$ksft_fail
>  	fi
>  	cleanup
>  	set +e
> @@ -211,6 +212,7 @@ ndisc_test_untracked_advertisements() {
>  		printf "    TEST: %-60s  [ OK ]\n" "${test_msg[*]}"
>  	else
>  		printf "    TEST: %-60s  [FAIL]\n" "${test_msg[*]}"
> +		EXIT_STATUS=$ksft_fail
>  	fi
>  
>  	cleanup_v6
> @@ -281,3 +283,5 @@ do
>  	help) echo "Test names: $TESTS"; exit 0;;
>  esac
>  done
> +
> +exit $EXIT_STATUS

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
