Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870556;
	b=e5RhgCeOstCCghTRHeiqaX3eI+lAjLCWTNFmXYyC8i2wXDNwexnTYXmc7uYMRgB8j47K
	 8pj7nZqDvW/4DX5yHdAEkKzGhTG3MYKgNDuYO2WGYaifpY1+UAXTAv+0kAXOagaeRHmQI
	 781uSnutg6I12+mDpa0ROdvdYp/Tv+Q1jDvrLA0QNv1ZwTNkqGbn5oauKb3U9SdtGi+tn
	 97ev+DzOVMd9EUPIN7Fet1vfmASgVDXxy2h39gw1IvqHUZR/ryD4utnXSUuiokqpQz9mC
	 LpInSoHQQ8/OnS4ohaQuWPHiUsdpl9KX0XHNAm2kIiTQ0pFHRGUwapxe8TdlDYbsOnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870556;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oqwZ2l81qL/om/hjN12DlpnzI4cI92vHdN4/ksjYdf4=;
	b=x7udk9dD5V9yCQBgULziwsb2WUVZhGON2k9Hz0/EhI2L70DJ4U/Klox8M4jRx9sTMYa3
	 k9jg4aqDHDslHYLwhp0ks1sbsSSl5DSDC0iZcDwYQTWLTWTLnb5gO+eIdL1Xr0lDGZnd8
	 /bQ7752c3Fvqesphrk8QLzSN7y99Mmpyx0jyQqxj1elE+G1vMSY5+KtyTQMoXVZJyyJD7
	 lIZD2EqQO+qZkRqK+7i7ZOekdBwNZ+Bnx2D3imV/F8aHuKVnpiGTVMOf1lhBigGPXMkvn
	 WbaKmN5HJHdztKkkGNJp0l6oMvNgtMy4tFQTA1KSyWbA7wXwHowykW0Oh1qVhpn3xhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FItN3Yc7;
	arc=none smtp.remote-ip=95.215.58.36
Received: from mta1.migadu.com (out-36.mta1.migadu.com [95.215.58.36])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6961A606A32E
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6961A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FItN3Yc7
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=isJIGpKx+3CZENdYhZZnMRIdurg9R7T5x35GfQGLwVQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796870553; v=1; x=1797475353;
 b=FItN3Yc7AjeBbLWjU7fhjSW4ewTTSJceWXRjuW+FxRboHjeoYTON8BSPK5RFiNDOtKDWypW1
 1/7B1kPQJye5+x3g2nfbDyg5nz1nL2w86oW6ZPrYZ4fYcOpX9Tf3oj/M6FHKSjkQ0Fv10nijtu6
 591nTlG5CTyRrw6wXr/TDLQs=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id e6b7b78bce793ebc;
	Thu, 10 Dec 2026 02:42:33 +0000
X-Mizu-Trace-ID: e6b7b78bce793ebc
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 10:42:24 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Mariano Baragiola <mbaragiola@linux.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	shuah@kernel.org
Subject: Re: [PATCH net v2] selftests: net: hsr: reject duplicate ping replies
Message-ID: <axoRkCuz5zOkg0X0@fedora>
References: <CAEEjyQDMPn9F5sWsGYWPaOkE42vZ7VhVVfUjquRRC4J9XZEE0Q@mail.gmail.com>
 <20261209183644.2085488-1-mbaragiola@linux.com>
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
In-Reply-To: <20261209183644.2085488-1-mbaragiola@linux.com>

Hi Mariano,
On Wed, Dec 09, 2026 at 03:36:44PM -0300, Mariano Baragiola wrote:
> The output normalizer in do_ping_long() discards ping's duplicate
> counter. A summary with ten replies, one or more duplicates, and no
> loss can therefore pass even though the test says that it rejects
> duplicates.
> 
> Gemini 4 Neon in Antigravity CLI found the bug during code review.
> Confirm it with a live veth pair and netem, without changing the kernel:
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
> Fixes: 40b90bf60ce1 ("test: hsr: Extract version agnostic information from ping command output")

This issue exists before 40b90bf60ce1, right?

Did you hit this issue during testing, or is it only theoretical?
If it does not occur in practice, we could drop the Fixes tag and target it
to net-next.

BTW, when you send the new version, please do not make it reply to the old
thread.

Thanks
Hangbin

> Signed-off-by: Mariano Baragiola <mbaragiola@linux.com>
> ---
> Changes in v2:
> - Rebase onto the current net tree.
> - Resend without transport line wrapping; no code changes.
> 
>  tools/testing/selftests/net/hsr/hsr_common.sh | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/net/hsr/hsr_common.sh b/tools/testing/selftests/net/hsr/hsr_common.sh
> index 1dc882ac1c7..9c94597b0ac 100644
> --- a/tools/testing/selftests/net/hsr/hsr_common.sh
> +++ b/tools/testing/selftests/net/hsr/hsr_common.sh
> @@ -50,9 +50,10 @@ do_ping_long()
>  		return 1
>  	fi
>  
> -	VAL="$(echo $OUT | cut -d' ' -f1-8)"
> +	VAL="$(echo $OUT | cut -d' ' -f1-9)"
>  	SED_VAL="$(echo ${VAL} | sed -r -e 's/([0-9]{2}).*([0-9]{2}).*[[:space:]]([0-9]+%).*/\1 transmitted \2 received \3 loss/')"
> -	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ]
> +	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ] ||
> +	   [[ "${OUT}" =~ [[:space:],][+]?0*[1-9][0-9]*[[:space:]]+duplicates?, ]]
>  	then
>  		echo "$netns -> $connect_addr ping TEST [ FAIL ]"
>  		echo "Expect to send and receive 10 packets and no duplicates."
> -- 
> 2.52.1
> 
