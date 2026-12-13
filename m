Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142554;
	b=EWoWycxP9RLmVlccE12Qu3CInj5E23oAQM/DXdxM25NjRvPts4uKTv0erAFVjDcKl/CL
	 /ZJtCkAdUu68Ndcc+WhEfZUQ/OmGdRhr/O8bo1qx/XGW0wAo0PJRT3PrXwwqCmFWMB/kF
	 QAwLiAsu8jrpEnK1aOOrhOfNjT40RvOZmwgnOeTzGjRRqhyTOpDzmym6E4MZZYtI5o2Bv
	 V1ePQignl4HhQ5X37wjJRyX4pjEFoSScvrLNaH0d+GWcukjlHD9V6zqhbn15eAp2Hb4ul
	 hS0Qtgoul0xbARnZCUsc9Tbc0VkTNNKBq/CapOkNxwfOEw2+f5o3LwcNm0Tda+RMJ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142554;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=AzIeEl3bljilPoDCIw6bY85+Rtk8dVw3LfkISjh2rTY=;
	b=u27/kWUAAQbtg2a5bE32eAkVqbhVUveBx/PxmZumMVzA1dSJIMjajCzsZeOZFL6sRGkC
	 6VcKHlBs3iqUZBbUu9Jl8jA3qRoDf0Q0sx5AAb986XF/7fhFGGYdFIK7i3gX2dIAHr7Jg
	 bZ6YrS2KGMZdplZ8YdCjY3XlvrcTiejERLWEBv38r2pPJxEQtHxsYhL2UXsmFIi3ud7qV
	 VA/JmHaQdB+I+cPGb4aWR2yr1V6pVff54ykYPZqpUXrRAaK4Nxj/anmZkfzijiA6R6jy9
	 Ck/wkRj1cj8RUkQoVIy5CaYiBbkgLQrCUeX0bQWFDcqkRpS9RvQxyiYFloKLp5Dl58w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JS0U+x+2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31E0606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 06:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JS0U+x+2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 257381F00936;
	Sun, 13 Dec 2026 06:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797142554;
	bh=AzIeEl3bljilPoDCIw6bY85+Rtk8dVw3LfkISjh2rTY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JS0U+x+288YXILaRWlU7OD7CNGFSBrCAnRTH1YIKsOB2tiDdKZssBZLgJmAUq55/C
	 64Z7aIGe6twNwPmcOkWePvfbEJbia8rMdPCG1Z1VqpstULd6tw+948t3WFI8k66Mgj
	 ySPhjmRJeZwLihPAuQ+NyBgUfTH95lhaHMoPyYu+A96fD/TJO4E3+EpXi+EKwPoWrY
	 hVKr8f8ua9/3J58ZRgRJXxkcbAIJ63oeGKGIbUWz/vUAF/+gFh+jaGndyGDfdeycvL
	 nu/pNwYRaae9TLzAW8ih4oVM5JgklRm6YXdaGh/AgPAJ1FtI2V9GTxy4OrzmUyUEXO
	 RFv1nu6Dzx+Wg==
Subject: Re: [PATCH net] selftests: hsr: allow expected duplicates in the
 clean link tests
From: netdev-bot+sashiko@kernel.org
To: caoping@cmss.chinamobile.com
Cc: fmaurer@redhat.com, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 netdev@vger.kernel.org
Date: Sun, 13 Dec 2026 06:15:53 +0000
Message-ID: <179714255366.3136.14287434716060537381@kernel.org>
In-Reply-To: <20261209033838.3628193-1-caoping@cmss.chinamobile.com>
References: <20261209033838.3628193-1-caoping@cmss.chinamobile.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch raises accepted_dups from 0 to 40 (10% of 400
  frames) in test_clean() (link_faults.sh:222) and test_cut_link() (line…
- [Low] The commit message's argument for why only link_faults.sh is
  affected is wrong.
- [Low] The new comment in test_clean() (link_faults.sh:217-221) says
  "Sequence numbers advance fast enough to recycle detection blocks".
- [Low] The patch fixes a selftest flake seen in 7 of 192 netdev CI runs,
  but it has no Fixes: tag.

--

selftests: hsr: allow expected duplicates in the clean link tests

This commit raises the accepted duplicate count from 0 to 40 in
test_clean() and test_cut_link() in link_faults.sh. The commit message
says the occasional duplicates seen in CI come from sequence number
blocks in the HSR duplicate discard code expiring during the 4 second
ping run.

> The shorter pings in hsr_ping.sh and prp_ping.sh cover one second, never
> cross an expiry boundary, and do not fail.

[Severity: Low]
Is this accurate? Block expiry doesn't seem to depend on how long a
single ping run lasts.

hsr_seq_block_is_old() measures from block->time. That field is only
written when hsr_get_seq_block() creates the block:

net/hsr/hsr_framereg.c:hsr_get_seq_block() {
    ...
	if (!block) {
		...
		memset(block, 0, block_sz);
		block->time = jiffies;
    ...
}

hsr_ping.sh calls do_ping_long() 12 times back to back, and prp_ping.sh
calls it 4 times. Each call lasts about 0.9 seconds ("-q -c 10 -i 0.1").

At 10 frames per second, a 128 entry block stays in use for about 12.8
seconds. It still gets reset about every 400ms while in use, so each of
those calls crosses about two expiry resets.

Also, "do not fail" doesn't show that those scripts see no duplicates.
do_ping_long() in hsr_common.sh only keeps the first 8 fields of the
ping summary:

	VAL="$(echo $OUT | cut -d' ' -f1-8)"
	SED_VAL="$(echo ${VAL} | sed -r -e 's/([0-9]{2}).*([0-9]{2}).*[[:space:]]([0-9]+%).*/\1 transmitted \2 received \3 loss/')"

For "10 packets transmitted, 10 received, +1 duplicates, 0% packet loss"
this produces "10 transmitted 10 received 0% loss", which matches the
expected string. So a small number of duplicates passes without notice.

Isn't the lower duplicate rate in those scripts due to the 100ms
interval? The chance that a reset lands between the two copies of a
frame gets smaller as the interval grows. Could this part of the message
be reworded?

> Signed-off-by: Caoping <caoping@cmss.chinamobile.com>

[Severity: Low]
Should this have a Fixes: tag? The zero duplicate threshold in
test_clean() and test_cut_link(), and the accepted_dups argument of
check_ping(), came from:

Fixes: 8908c3c8cef4 ("selftests: hsr: Add tests for more link faults with PRP")

That commit already describes the creation time block expiry behind
these duplicates. Without the tag, stable trees that carry
link_faults.sh may not pick up this fix.

> diff --git a/tools/testing/selftests/net/hsr/link_faults.sh b/tools/testing/selftests/net/hsr/link_faults.sh
> index be526281571c5..90af82040314a 100755
> --- a/tools/testing/selftests/net/hsr/link_faults.sh
> +++ b/tools/testing/selftests/net/hsr/link_faults.sh
> @@ -214,7 +214,12 @@ test_clean()
>  		return
>  	fi
>  
> -	check_ping "$node1" "100.64.0.2" 0
> +	# check_ping() sends 400 frames at a 10ms interval. Sequence numbers
> +	# advance fast enough to recycle detection blocks, and a frame that
> +	# arrives after its block expired can be delivered twice. That is
> +	# expected for HSR and PRP, so allow the same margin as the packet
> +	# loss tests.

[Severity: Low]
Does this comment give the right cause for the duplicates? The commit
message has similar wording:

  a block whose sequence range is not touched for HSR_ENTRY_FORGET_TIME
  (400ms, hsr_main.h) is dropped on the next lookup

hsr_seq_block_is_old() expires a block 400ms after block->time:

	return time_is_before_jiffies(block->time + expiry);

block->time is only set when hsr_get_seq_block() creates the block, and
hsr_check_duplicate() never refreshes it. So a block that is touched all
the time is still dropped 400ms after it was created, not after 400ms
without use. The clause just before it in the commit message ("is not
refreshed while the block stays in use") also says this.

A 400 frame ping also doesn't recycle the HSR_MAX_SEQ_BLOCKS ring (64
slots of 128 sequence numbers).

Isn't it the other way around? At about 100 frames per second, sequence
numbers advance too slowly to fill a 128 entry block within 400ms, so
the block expires while it is still in use. If the first copy of a frame
sets its bit just before the reset and the second copy arrives just
after, the frame is delivered twice.

Commit 8908c3c8cef4 put it as "blocks expire after 400ms based on the
timestamp of the first received sequence number in the block". Could
the comment and the commit message use that explanation?

> +	check_ping "$node1" "100.64.0.2" 40

[Severity: Medium]
This raises the threshold to 40 here and in test_cut_link(). Is that a
bigger margin than this mechanism can produce? The failing runs in the
commit message had one or two duplicates.

The value 40 comes from the netem loss and reordering tests. There,
netem delays of 20-50ms put tens of milliseconds between the two copies
of a frame, and commit 8908c3c8cef4 saw around 20 duplicates.
test_clean() and test_cut_link() have no netem delay, so both copies
arrive close together.

Each creation time expiry happens about every 400ms per sending node and
lets through at most about one duplicate. Over the 4 second run, that
caps duplicates at roughly 20 across requests and replies.

The commit message says:

  This was checked to still catch real faults: with both slave links of
  the source node forced down before the run, test_cut_link() fails with
  "Unexpected packet loss (100%)".

That check only hits the loss test in check_ping(), which this patch
doesn't change:

	if [ "$loss" != "0%" ]; then
		check_err 1 "Unexpected packet loss (${loss})"
	fi

It never reaches the duplicate test that the patch relaxes:

	if [ "$dups" -gt "$accepted_dups" ]; then
		check_err 1 "Unexpected duplicate packets (${dups})"
	fi

On clean veth links, the duplicate count is the main thing test_clean()
checks. With a threshold of 40, could a partial duplicate discard
regression that produces up to 40 duplicates per run go unnoticed?

Would a margin closer to what was observed, a few frames, remove the
flake and still keep most of the coverage?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209033838.3628193-1-caoping%40cmss.chinamobile.com
