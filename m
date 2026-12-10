Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937003;
	b=XsPGBRHu7t4nKvqgfS13p523u8mM+amOU/quPP5kqSlpbOXcrse9Kofq9Gh2gMAzg7hd
	 Jsez6srvWeZBYOzAMhGLxBGwdbe297QBxSSU/YLiL+3EtY9kTDUi/+Io12gb1H9hkMs7S
	 UmsHDkQVdvT0VJya/IEue99auvWyqcrtQTC+ipGhY3DaMjJuI5Z/VuDvI2Rq0xFm8qVX6
	 cgp4MBFbBp65e/7bwHFi3Z2TP3CcfrUaXjFGNFRbs5kzA3vHG3dk1yLWPVsFNIRwqXF+B
	 6gJAjxdYpWA9X/PXZhDuJm2UMyiFxVlBN55HC4g5txLXcpBRqy8VQFDy8ded4pREacA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937003;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6Aa7NRwE6BaW0X7gLwj2UNRiyfJA+KnFkH8agjLWlHo=;
	b=Q8SSr8ekPyUJbnZX1aNAGT0+8+bg7CfrJUEO0xbsKhrokpln+MgUh62Dex4Zm6KLuah/
	 zbyvhrQVh3MOUVYHBdf+9sYAbVDCeo+NalKCOn9WW+HhminiHwFP0FrlwHAhaprVYhk3x
	 H1LTd3RrpEA0nbgJGlwEfB7AyCZMpwagT22MQNyAcgDLTQxyz9Vb5lx/Bcr+11HAkkO7s
	 Qq9/mkRGPPChFg073gvOisaMrRxnZsl7IfRMJuy4Lqb8XAuxY/G0jkDoODmfsFxX6lpw2
	 O+J8kPcadw0ZajHQ/em6Wuv3E8CEUIrqKXipb6RGz21Ikz6SLMiG3qWXsxqLl7FruKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSqGe699;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A159A606A32E
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSqGe699
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D71B61F0092B;
	Thu, 10 Dec 2026 21:10:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937003;
	bh=6Aa7NRwE6BaW0X7gLwj2UNRiyfJA+KnFkH8agjLWlHo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GSqGe6992pBeQ905jl1EeUYMILV4GDWeBzfoPQsDru/PQLJnbuLbeBglIcvNkDYW4
	 FviuiQEFq8FM/A7dK1BH5wY5lsQxBaDC+WO1UuDXwT9jJbLEKHAnWuFwNE9XXS0ow0
	 Q99Q3ssA/io6q0Pouo/oh2PppCxz1ynRIlT93Lq+ebOtDOBcHgUTU2vfGo+l3n2vzd
	 RRYvI1Oz2x70oSamCcXYez8SdKmMJdthWtzvOpxVlI8ptfoikeSX79XG+K+pL2njr3
	 crRyH58MHsGmX3GMLn3fCqChQnBlEbgxbVsGW1pVa5Z4VZLjO1Jr0ZPLjpY2bdKgyJ
	 FnK2U95eNbTIQ==
Subject: Re: [PATCH v3 net-next 09/10] selftest: packetdrill: Add tests for
 Generic PLB.
From: netdev-bot+sashiko@kernel.org
To: kuniyu@google.com
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ycheng@google.com, kuni1840@gmail.com, netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 21:10:02 +0000
Message-ID: <179693700238.3148.16901738282399287707@kernel.org>
In-Reply-To: <20261209030745.2198852-10-kuniyu@google.com>
References: <20261209030745.2198852-10-kuniyu@google.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] tcp_plb_loss_rate.pkt says it tests a PLB rehash triggered by a
  drop in delivery rate ("Drop cur_rate upon entering the 5th Fast…

--

selftest: packetdrill: Add tests for Generic PLB.

This adds three packetdrill tests for Generic PLB. tcp_plb_loss_rate.pkt
checks rehash on a sharp delivery rate drop. tcp_plb_loss_rto_suspend.pkt
checks suspension after RTO. tcp_plb_loss_tlp.pkt checks that a spurious
TLP does not rehash and that a TLP loss does.

> diff --git a/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt
> new file mode 100644
> index 0000000000000..3b32807a528f5
> --- /dev/null
> +++ b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt
> @@ -0,0 +1,84 @@
> +// SPDX-License-Identifier: GPL-2.0
> +//
> +// Test TCP Generic PLB: rate-drop triggered PLB rehash in Fast Recovery.
> +//   - Phase 1: 4 Fast Recovery rounds (< 5) -> no rehash.
> +//   - Phase 2: Drop cur_rate upon entering the 5th Fast Recovery -> rehash.
> +
> +--ip_version=ipv6
> +
> +`./defaults.sh
> +sysctl -q net.ipv4.tcp_early_retrans=0
> +sysctl -q net.ipv4.tcp_plb_loss_rehash_prob=255`

[ ... ]

> +// Rate-drop on 5th recovery triggers rehash:
> +// Fast retransmit has flowlabel 0x2 and tcpi_rehash == 1.
> +   +0 > (flowlabel 0x2) . 5501:5601(100) ack 1
> +   +0 %{ assert tcpi_rehash == 1, tcpi_rehash }%

[Severity: Low]
Can this check reliably catch a regression in the rate-drop path?

With net.ipv4.tcp_plb_loss_rehash_prob=255, tcp_plb_check_rehash_loss()
applies an exploratory floor while tp->plb_rehash < 2:

net/ipv4/tcp_plb.c:tcp_plb_check_rehash_loss() {
    ...
	if (tp->plb_rehash < 2)
		floor = base_prob >> 1;
	else
		floor = base_prob >> 3;

	prob = max(rate_prob, floor);
	if (get_random_u32_below(255) >= prob)
		return;
    ...
}

That makes floor 127 here. Suppose rate_prob ends up as 0, for example
because plb_max_rate is never recorded in tcp_rate_gen() and max_rate
stays 0. The 5th recovery would still rehash with probability 127/255,
which is about 50%.

The (flowlabel 0x2) expectation and the tcpi_rehash == 1 assert would
then pass in about half of the runs. A broken rate-drop path would show
up as a flaky test, not as a consistent failure.

With the current implementation the test is deterministic. The drop from
about 1125B/10ms to 100B/50ms pushes rate_prob up to the 255 clamp.

Could the test be set up so the outcome depends on rate_prob alone? One
option would be a case where a 5th recovery without a rate drop is shown
to rehash less often.

The Phase 2 rehash in tcp_plb_loss_rto_suspend.pkt and Part B of
tcp_plb_loss_tlp.pkt seem to have the same property.

> +
> +// Clean finish.
> + +.01 < . 1:1(0) ack 5901 win 320

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209030745.2198852-1-kuniyu%40google.com
