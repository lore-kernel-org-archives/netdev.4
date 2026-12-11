Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982248;
	b=IYUDRnE/p4iZnalOLgp2R4sy70Y709Jn+FL58SbPHmsHzpzn2xINzkFe0M07LkAJDPZr
	 9xdHdNKvshPOk12D2rstj/SKIhwZS8rACvp19ucOg1DAnK6QKH1bWMn0ESS2U3jR/oRko
	 vXV6fM9v8npPmGHwjV89TyLRGCV1bj99okxt/zighsoEzMdn7PEKYqZjkt+/2NyU1xsyh
	 BP8/wt1f1+orIjbJFUTVXPwgKj4XKMUH7dr7P44DK6pkf4wlj4dFzr1wv/bgTJUhuO1xx
	 vlvJK3uSuVc244x8WfXKN9qqEenhSJ4uxVyiC0NxJRovuxhvtA+Mzdkraw9zY9LFaKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982248;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IePrKJxYDwnPoB3IQa1j+DVHb6eY4Dn71qpXc1ULT4c=;
	b=mgkbDAP/QIWBGglgpxxqSUe3HF5R1+ntE0necphMhon7h2am58Uvzp3rbNAcHsByXN+s
	 258X5MEwZ3Xkex8bhmbkUmJxysr/BSY25LX4GO4cZ7o/MBtPKZ5XUBjkbrH4JhOImkFvT
	 nUmR0eiw16IfE6HZftaRBPm9yXOpCSmPl1zlxQC7RaEQ+HzzBY1d9op4dfUUxA41deqHO
	 VlRvrFBsoBvW3Tyks4rpbkcmvyHjoQAvUy0NueIHbMnvSEmrqBuxCuwAYBmOZ7IePc7B4
	 n3qT+yAOsDpuZCKc20paPCm3jSaOEM/3Ae2kcmbMyjEIk1zlllAhDMSGPdzQEJO5jYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tZHmblxB;
	arc=none smtp.remote-ip=91.218.175.89
Received: from mta0.migadu.com (out-89.mta0.migadu.com [91.218.175.89])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01FB606A686
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A01FB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tZHmblxB
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6bZ6EwwJqKnMzVrtVpnN5xsUBsn0zngcSxzTyjbbfgg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796982242; v=1; x=1797587042;
 b=tZHmblxBdc1Ed7M23ovkCtKcfL8pq8KtaavIrpVkfDGEuq7Ru8PNluRGdlxKYlWhrs5FpB5d
 VwnkuCohIkXdMiiuTSl733a0jZDsP4oEe4kBbvwgQrdLTV/AZR5JBVvXz6/QE8/lBDgF+VbekSZ
 MFSnW07gPemtgil7BGttMIxI=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 935a3a2a7a6b13ba;
	Fri, 11 Dec 2026 09:44:02 +0000
X-Mizu-Trace-ID: 935a3a2a7a6b13ba
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 17:43:49 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Mariano Baragiola <mbaragiola@linux.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	shuah@kernel.org
Subject: Re: [PATCH net-next v3] selftests: net: hsr: reject duplicate ping
 replies
Message-ID: <axvF1SBktkS_joxj@fedora>
References: <20261210101706.2637760-1-mbaragiola@linux.com>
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
In-Reply-To: <20261210101706.2637760-1-mbaragiola@linux.com>

On Thu, Dec 10, 2026 at 07:17:06AM -0300, Mariano Baragiola wrote:
> The output normalizer in do_ping_long() discards ping's duplicate
> counter. A summary with ten replies, one or more duplicates, and no
> loss can therefore pass even though the test says that it rejects
> duplicates.
> 
> Gemini 4 Neon in Antigravity CLI found the issue during code review. It
> was not observed during a normal HSR test run. Reproduce it by using
> netem to duplicate replies on a live veth pair, without changing the
> kernel:
> 
>   ip netns add a; ip netns add b
>   trap 'ip netns del a; ip netns del b' EXIT
>   ip link add va netns a type veth peer name vb netns b
>   ip -n a addr add 192.0.2.1/24 dev va
>   ip -n b addr add 192.0.2.2/24 dev vb
>   ip -n a link set va up; ip -n b link set vb up
>   ip netns exec b tc qdisc add dev vb root netem duplicate 100%
>   cd tools/testing/selftests/net/hsr; source ./hsr_common.sh
>   do_ping_long a 192.0.2.2
> 
> iputils reported 10 received replies and 9 duplicates. The unpatched
> helper returned success. Reject a positive duplicate counter separately
> for both iputils and BusyBox formats. Keep the existing normalizer for
> other ping summary differences, and include one more field so an
> explicit zero duplicate count remains valid.
> 
> The same live reproducer failed as expected after the change. A clean
> veth run passed. Live BusyBox duplicate and clean cases behaved as
> expected. Eighteen format fixtures passed. hsr_ping.sh, prp_ping.sh, and
> hsr_redbox.sh passed against the host kernel; hsr_prp_redbox.sh skipped
> because that kernel lacks PRP RedBox interlink support.
> 
> Signed-off-by: Mariano Baragiola <mbaragiola@linux.com>
> ---
> Changes in v3:
> - Target net-next and drop the Fixes tag because the issue was found in
>   review and was not observed during a normal HSR test run.
> - State that the live reproducer deliberately injects duplicate packets.
> - Move the duplicate pattern to a local variable to keep lines short.
> - Start a new thread as requested.
> 
>  tools/testing/selftests/net/hsr/hsr_common.sh | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/net/hsr/hsr_common.sh b/tools/testing/selftests/net/hsr/hsr_common.sh
> index 1dc882ac1c7..dcffc40b43d 100644
> --- a/tools/testing/selftests/net/hsr/hsr_common.sh
> +++ b/tools/testing/selftests/net/hsr/hsr_common.sh
> @@ -37,6 +37,7 @@ do_ping_long()
>  	local netns="$1"
>  	local connect_addr="$2"
>  	local ping_args="-q -c 10 -i 0.1"
> +	local dup_re='[[:space:],][+]?0*[1-9][0-9]*[[:space:]]+duplicates?,'
>  
>  	if is_v6 "${connect_addr}"; then
>  		$ipv6 || return 0
> @@ -50,9 +51,10 @@ do_ping_long()
>  		return 1
>  	fi
>  
> -	VAL="$(echo $OUT | cut -d' ' -f1-8)"
> +	VAL="$(echo $OUT | cut -d' ' -f1-9)"
>  	SED_VAL="$(echo ${VAL} | sed -r -e 's/([0-9]{2}).*([0-9]{2}).*[[:space:]]([0-9]+%).*/\1 transmitted \2 received \3 loss/')"
> -	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ]
> +	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ] ||
> +	   [[ "${OUT}" =~ ${dup_re} ]]
>  	then
>  		echo "$netns -> $connect_addr ping TEST [ FAIL ]"
>  		echo "Expect to send and receive 10 packets and no duplicates."
> -- 
> 2.52.1
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
