Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703534;
	b=ooRmarLOrBH0t9beH/ZkonUFanzcMXO885xDRGyJR3prXHIddGCIvE4/tM2xkKAnotjd
	 +y430jZnaxsUkipiWNi9t4QnuY4ukrS7Ssn4Lj4RELpwzGXDUUISlEVuaHAGGPkMCSSoi
	 3fJ1shsaywZVLp0keQRnrmadYH/tbRynkvs4ockFqKOaHV47nUDRc3cHIkEykJdt7Ms/5
	 b/TaRGQLf2ICHY3ctU6ohsfUj3JY+7sFbguht3IOWDmwdqG8zdcrh65rpyacJQ4FAOoUu
	 Nopwt0HjGjOqeB1LM7FE5lpLSBsRGy1wNdAD/fOquzgcwqh4SYOuVU/UdIk0ggMFzwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703534;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uc5Z6qlQPOA+wOOvhlSpZXRUC+7vRa2FlrQTx3IGiM0=;
	b=arKNmMfwSy2ucFNCO10s01ELWFlDHruEGvFTMIgjJnP8mKOtSE50/+hHanLx2kxt/Ssw
	 OA9+/XC24XWQBDK8PFc6FJu83aL/15Ugfr/BZ6t7S5WNbtqfRqNxVEhzkoOkKu/TF1j4p
	 9Ub9XTlQoo71EZT95G5pBB4bFx7kOWkeCJS28JGzRWVBdFBp7Ab7tXiscjhoXhaTYi+M2
	 IpgkoN1Diwd3Fyk3hjzzet4npSytXRWUYLmVkO+6QaCn1oYfw9AIFzT+PEh8cNvuscaFb
	 uZR9W70Z2Thq55rZ1De9BlwUnAar6wIAFl4TTutR1YecnHvLOVohR51RqX68ejxTLSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMlC2ZJy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66878606A335
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 04:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMlC2ZJy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B9591F0092B;
	Tue,  8 Dec 2026 04:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796703534;
	bh=uc5Z6qlQPOA+wOOvhlSpZXRUC+7vRa2FlrQTx3IGiM0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IMlC2ZJycIEJlYRGY67B2o2OUlkSiyrMegxBHULZZEDq9h48qg2GvnYsaBvRdYNzj
	 Dc9n2i3rgYkocriO8yoZ8BS4X1TRDJpTMLVHuPIi4q4YvZYzrvlrEZ1nQ0QNrQXWMi
	 eC6ho/gEZsxMY4RYDoRLClCemZKhmzD4COr7GkmPc3Dak8fLlCUG/SkQGyG7HOHKc5
	 kbR3tsy5LMvrDRP+4j9KkrC0mhMdNm5g6c9PNdnVcNauk2fd8aQAHv8UxdvxzVSpQM
	 6I5Q4HLr4XFApyimz7iqJoOJdjd/AT2UJZiaLnI+clRF9tGqRVxcKa0pJu2suuk6mP
	 osmFGqAePnFIQ==
Subject: Re: [PATCH v2 net-next 09/10] selftest: packetdrill: Add tests for
 Generic PLB.
From: netdev-bot+sashiko@kernel.org
To: kuniyu@google.com
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ycheng@google.com, kuni1840@gmail.com, netdev@vger.kernel.org
Date: Tue, 08 Dec 2026 04:18:52 +0000
Message-ID: <179670353297.3148.14292862924422584427@kernel.org>
In-Reply-To: <20261207031505.1813000-10-kuniyu@google.com>
References: <20261207031505.1813000-10-kuniyu@google.com>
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

- [Low] Part A of tcp_plb_loss_tlp.pkt does not test the path its comment
  names.
- [Low] tcp_plb_loss_rate.pkt claims to verify that the delivery-rate
  drop causes the rehash, but its assertion would also pass about half…

--

selftest: packetdrill: Add tests for Generic PLB.

This adds three packetdrill tests for Generic PLB. The first checks that a
sharp delivery-rate drop causes a rehash, and the second checks that PLB
is suspended after an RTO. The third checks that a spurious TLP does not
rehash but a real TLP loss does.

> diff --git a/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt
> new file mode 100644
> index 0000000000000..3b32807a528f5
> --- /dev/null
> +++ b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt

[ ... ]

> +`./defaults.sh
> +sysctl -q net.ipv4.tcp_early_retrans=0
> +sysctl -q net.ipv4.tcp_plb_loss_rehash_prob=255`

[ ... ]

> +// Lose 5501:5601.
> +// 1st SACK at +.05 updates rate sample to 1 segment / 50ms with is_app_limited = 0.
> +// 2nd SACK makes sacked_out == 3 and enters Fast Recovery on the 5th recovery.
> + +.05 < . 1:1(0) ack 5501 win 320 <sack 5601:5701,nop,nop>
> +   +0 < . 1:1(0) ack 5501 win 320 <sack 5601:5901,nop,nop>
> +
> +// Rate-drop on 5th recovery triggers rehash:
> +// Fast retransmit has flowlabel 0x2 and tcpi_rehash == 1.
> +   +0 > (flowlabel 0x2) . 5501:5601(100) ack 1
> +   +0 %{ assert tcpi_rehash == 1, tcpi_rehash }%

[Severity: Low]
Does this assertion really show that the rate drop caused the rehash?

With tcp_plb_loss_rehash_prob=255 and plb_rehash still 0 at the 5th
recovery, tcp_plb_check_rehash_loss() in net/ipv4/tcp_plb.c computes:

	if (tp->plb_rehash < 2)
		floor = base_prob >> 1;
	else
		floor = base_prob >> 3;

	prob = max(rate_prob, floor);
	if (get_random_u32_below(255) >= prob)
		return;

That makes floor 127, so the flow is rehashed with probability 127/255
(about 50%) even when rate_prob is 0.

If a regression left rate_prob at 0, this check would still pass in about
half of the runs. Examples would be plb_max_rate never being updated in
tcp_rate_gen(), a units mismatch between cur_rate and max_rate, or broken
deficit math. A single CI run could easily miss that.

The test also has no negative control, i.e. a 5th recovery without a sharp
rate drop that keeps flowlabel 0x1. Without one, the test can't tell "rate
drop causes rehash" apart from "the recovery count threshold plus the
floor causes rehash".

Would it be possible to make the rate-driven outcome deterministic here?
Adding a contrasting case would also help.

> diff --git a/tools/testing/selftests/net/packetdrill/tcp_plb_loss_tlp.pkt b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_tlp.pkt
> new file mode 100644
> index 0000000000000..1de36dcfc13fc
> --- /dev/null
> +++ b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_tlp.pkt

[ ... ]

> +// Part A: DSACK TLP (no actual loss) must NOT call tcp_plb_check_rehash_loss().
> +// cwnd == 9. Write 9 + 2 = 11 segments (1100B) so Batch 2 (5501:5701, 200B)
> +// is clocked out with is_app_limited = 0.
> +   +0 write(4, ..., 1100) = 1100
> +   +0 > (flowlabel 0x1) . 4601:5501(900) ack 1
> + +.01 < . 1:1(0) ack 5501 win 320
> +   +0 > (flowlabel 0x1) P. 5501:5701(200) ack 1
> +
> +// With packets_out == 2 > 1 and srtt == 10ms, TLP probe fires
> +// at 2 * srtt + 2ms = 22ms:
> ++.018~+.040 > (flowlabel 0x1) P. 5601:5701(100) ack 1
> +
> +// Wait +.05 (< 210ms RTO) and ACK 5601 (1 segment / ~72ms with is_app_limited = 0),
> +// rearming RTO while keeping tlp_high_seq == 5701.
> + +.05 < . 1:1(0) ack 5601 win 320
> +
> +// Wait +.05 and receive DSACK. FLAG_DSACK_TLP skips tcp_plb_check_rehash_loss(),
> +// so plb_loss_recoveries stays 4 and no rehash occurs.
> + +.05 < . 1:1(0) ack 5701 win 320 <sack 5601:5701,nop,nop>
> +   +0 %{ assert tcpi_rehash == 0, tcpi_rehash }%

[Severity: Low]
Is the FLAG_DSACK_TLP branch really what keeps this assertion from
failing?

The probe retransmits 5601:5701, so tlp_retrans is 1 and tlp_high_seq is
5701. The DSACK ACK here is ack 5701, which equals tlp_high_seq.

In tcp_process_tlp_ack() in net/ipv4/tcp_input.c, only the after() branch
calls into PLB:

	} else if (flag & FLAG_DSACK_TLP) {
		/* This DSACK means original and TLP probe arrived; no loss */
		tp->tlp_high_seq = 0;
	} else if (after(ack, tp->tlp_high_seq)) {
		...
		tcp_plb_check_rehash_loss(sk);

Since after(5701, 5701) is false, tcp_plb_check_rehash_loss() can't be
reached from this ACK whatever the FLAG_DSACK_TLP check does.

If the FLAG_DSACK_TLP check were moved after the after() check, or
dropped, the tcpi_rehash == 0 assertion would still pass. Part B would
catch a fully removed DSACK branch, because tlp_high_seq would not be
cleared and no second probe would go out. It would not catch an ordering
regression.

The FLAG_DSACK_TLP branch only decides the outcome when the probe's DSACK
arrives together with a cumulative ACK beyond tlp_high_seq. One way to
cover that would be to send new data after the probe and then deliver a
combined ACK such as ack 6001 <sack 5801:5901>.

Should Part A cover that case? If not, the comment could be reworded so it
doesn't claim that FLAG_DSACK_TLP is what skips
tcp_plb_check_rehash_loss() here.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207031505.1813000-1-kuniyu%40google.com
