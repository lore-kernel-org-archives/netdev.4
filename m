Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462277;
	b=xXgWfq3PIYGhJn6SvcFBwfc+Tuhrvx8vI8hHkPjZnBkW6mGyj3e6L96DSw3GYf1ad78p
	 fYjszz6Hbz37O336RqMMTEXR+gnMLmDzv2cHQUoIo/uRS1dhRH0diGVxp14ZczWMB7pCk
	 FzrBOFmAycXOE8r+RV/fQ9Xl2tV6aR5X73YYhB1zG8qHaC+f60tkrhefde5pa/nJrqNLT
	 DZ2xRenBicmB3BEI9Vdj15nZUWBFy3ry/2MtMFXHidhAFp+fuYxgUaixTWj7fOGWzn6au
	 VhvJBclJv/ecX0VLPw0Vgp8dMGGlLYVAffshQ1cyUJaCf9235xQv1m61VQ8kgO+rBZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462277;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=07K8ff4nnuTVz1YeYaI2NWrDpGvNcHCk5oKsXUpZ/Hw=;
	b=2Z+Tj4N92VoU9ScEpyIVeUTJ+h0Tf1VRFLdl6t1ADP5LisGb6pMtAxSaw2VFBrudXlxf
	 T3WRgEYItZpUdYVJGJ6mJ1whR7Eq3IlEViGDLU6CvZnKQQgZJ3CoLKvgzXzMkJhWj86HN
	 z9JTVcFkggasIKHcYIMRVRmaAWUfLmCpitBvyC6PhA110XS7wgv0/40PYFVHp0XV5Ztol
	 OCZK+FVztzg4SUlwwkgmWhldtMN/bjoRtdOrTRCbUit4+fq0dHuTGEfImAhavmw2ig7dH
	 R8i7Q6nV74kF3u6Vpp+pwXnpKTVQEFJ1VGiC21HS6gssLU1yjmq+gXt5+Fs8i80XGGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4MOeiD+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D03606A332
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 09:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4MOeiD+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BFC21F00A07;
	Sat,  5 Dec 2026 09:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796462277;
	bh=07K8ff4nnuTVz1YeYaI2NWrDpGvNcHCk5oKsXUpZ/Hw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P4MOeiD+sOcUzWsSvT50QSBvDtc4QzH6EAzk2I0VmRdPT2fGBzb11mXPlZyZFfwGf
	 hg3UPE5/AiTblIL+MGM+QwuiG5vWbqJRw+gWw5P03DdAvHGx05vqosq1m5PS0wdxfR
	 wgxUMVmnHGXtFKqWNLzolYfifkWKsR7CrACtqYQonn2/zh+6J4kgWyn8un4c2kaF17
	 WNpLJkbIbmlEMF36q6jqYpZHcD1Yb1YQBLfzCPTNZzK1XkoORZqYAeUIVCjRGtPMyC
	 c6uQ7i/ddETNPrAWl4sUNGh8wEG08LlwwhcoYuI+fuUBNpjEn/88l+P2uQorvfJdJp
	 fkb9KscTgSyEQ==
Subject: Re: [PATCH v1 net-next 09/10] selftest: packetdrill: Add tests for
 Generic PLB.
From: netdev-bot+sashiko@kernel.org
To: kuniyu@google.com
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ycheng@google.com, kuni1840@gmail.com, netdev@vger.kernel.org
Date: Sat, 05 Dec 2026 09:17:56 +0000
Message-ID: <179646227612.3146.5859028652873706023@kernel.org>
In-Reply-To: <20261204085551.1518105-10-kuniyu@google.com>
References: <20261204085551.1518105-10-kuniyu@google.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The three new packetdrill scripts (tcp_plb_loss_rate.pkt,
  tcp_plb_loss_rto_suspend.pkt, tcp_plb_loss_tlp.pkt) check the IPv6…
- [Low] The header comment of tcp_plb_loss_rate.pkt says Phase 2 will
  "Record non-app-limited plb_max_rate, then drop cur_rate".

--

selftest: packetdrill: Add tests for Generic PLB.

This adds three packetdrill scripts for Generic PLB. tcp_plb_loss_rate.pkt
covers a rehash triggered by a rate drop in fast recovery, and
tcp_plb_loss_rto_suspend.pkt covers suspension after RTO. tcp_plb_loss_tlp.pkt
covers TLP: a spurious TLP must not rehash, while a TLP that detects real loss
must.

> diff --git a/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt
> new file mode 100644
> index 0000000000000..2e81fde34e606
> --- /dev/null
> +++ b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt
> @@ -0,0 +1,83 @@
> +// SPDX-License-Identifier: GPL-2.0
> +//
> +// Test TCP Generic PLB: rate-drop triggered PLB rehash in Fast Recovery.
> +//   - Phase 1: 4 Fast Recovery rounds (< 5) -> no rehash.
> +//   - Phase 2: Record non-app-limited plb_max_rate, then drop cur_rate
> +//              upon entering the 5th Fast Recovery -> rehash.

[Severity: Low]
The header says Phase 2 will "Record non-app-limited plb_max_rate". Is
that accurate?

In tcp_rate_gen(), plb_max_rate only goes up. It changes only when a
sample is more than 1.125x the current value:

    (u64)rs->delivered << 20 >
    (u64)(tp->plb_max_rate + (tp->plb_max_rate >> 3)) * rs->interval_us

The high plb_max_rate is already set during setup, by the ACKs of 1:1001
and 1001:3001. The Phase 2 samples (9 segments / ~10ms, then 1 segment /
50ms) are too low to change it.

What Phase 2 actually records is the low non-app-limited sample in
tp->rate_delivered / tp->rate_interval_us. tcp_plb_check_rehash_loss()
reads that as cur_rate.

Could the comment describe that instead?

> +
> +`./defaults.sh
> +sysctl -q net.ipv4.tcp_early_retrans=0
> +sysctl -q net.ipv4.tcp_plb_loss_rehash_prob=255`

[Severity: Medium]
Should this script set --ip_version=ipv6?

Every outbound packet is matched with a flowlabel. The rehash shows up as
the flow label changing from 0x1 to 0x2:

  +0 > (flowlabel 0x2) . 5501:5601(100) ack 1

The script has no --ip_version line, though. ksft_runner.sh then falls
back to all three families:

ip_versions=$(grep -E '^--ip_version=' $script | cut -d '=' -f 2)
if [[ -z $ip_versions ]]; then
	ip_versions="ipv4 ipv6 ipv4-mapped-ipv6"

So the script runs three times. In the ipv4 and ipv4-mapped-ipv6 runs the
packets on the wire are IPv4, and IPv4 has no flow label field.

If packetdrill rejects or fails to match a (flowlabel N) spec on IPv4
packets, would 2 of the 3 ktap results fail for this script? If it ignores
the spec instead, the IPv4 runs only check tcpi_rehash.

Other family-specific scripts in this directory pin the family. For
example, tcp_syncookies_ip6_9k.pkt uses --ip_version=ipv6.

tcp_plb_loss_rto_suspend.pkt and tcp_plb_loss_tlp.pkt have the same
problem. Both match flow labels on every outbound packet and neither has
an --ip_version line. The later ecmp_rehash.sh change in this series
doesn't touch these scripts, so the problem is still there at the end of
the series.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204085551.1518105-1-kuniyu%40google.com
