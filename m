Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135615;
	b=2rqIMDpXuJru1kJcFR9EnYFmJe6J2tq2HPCHUqvbVhru1qyB+zIn36IcfSz/BQBUq24s
	 fUunjJMmbR3EqNuuJfG54+XSzq5GJFu91BkzqdXrP5K0IRxo+d8XiKIs2Hxgsvr/irJp6
	 6xoQcYIIPpUfJvZoaED4CRroUbJFPVNAP4nEONAEOrASewjCddBlWjB8KIKkoUIqeFxwq
	 2OPR/DSb4bL6GW2U9GYorCeZoY4OhTBg6mqAi3xyHROiE+hgDiu0+kJ6jCFRSS8TsIVI3
	 SopRdVylQoTzOM5So637+H/QxhMscoYzNBhOaDwZ8Jk6jOZH8HbRFqAH9ohYV6MoO7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135615;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sOQxGY8u6M3QCAyBYbaLZTtxsYDzPocj3wVjb0wtlMs=;
	b=A+n3P4E/THp8/wSVTnyUxEw8SU9yMWwfYQUvc+gNIlZZpKIQyNb531I/J9FaDH3uJNN4
	 txygkQUV4lzGFEu6Exbvjd2s8DnoDec3ZtF5QN1jqHOMGW+iNPK3BkWeKVX3wgZ+cXs1P
	 miZVONilSBee7M7BAfSdrS9SNx5nCx+3qhEJZ55YKGccDtVj0v3ISuIB6VmDkHqmm+iLb
	 Eoos1I4poQQwgTKYmgamu0QxOYo7CdY4DW5+AZwAS3Zr0PsBOorB4L2zonuUjrB9SuB2N
	 n5w7U2b9WWj9L9d/v1V5+D3odfxfn42Fqpnvv6N1Q1yeKY8v9Jilg0MXLRWx5jVm5Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvZvz2N1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D9C606A684
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 04:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvZvz2N1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 250BC1F01565;
	Sun, 13 Dec 2026 04:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797135614;
	bh=sOQxGY8u6M3QCAyBYbaLZTtxsYDzPocj3wVjb0wtlMs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VvZvz2N1M9tt0ijTKoCGMit2dCLMAKV+eU7h+rCC6Xj7AKqqJD2666VQMfBoWlMP0
	 hjIEJ+YL0V5Ax59L806l4nLWsC+bsu32I/XOJyNKOPHZ3OicNphrEmKVnwjey9xJcV
	 t7jTWav14Vy8//dSE5RTHEAEFZnvSSeuiwWOdJlOPr4o9C8CDhLyJPwnow86Xdrl+7
	 FmtyGW3v4fTjtHXWcL7RQVU0Ouba0TwSdeK6ZCeTlLUr4F829Km0nw6uYJi+A+UTgC
	 SJRE51clwC85PyBXBrHtU04iM+byFXt43x3wyE+3w+cOWx5wCt8nXvpTSuYH+26BtG
	 ZCYQ9vQopLYCQ==
Subject: Re: [PATCH net] net: pktgen: fix overflow of pps and IMIX bps in
 show_results()
From: netdev-bot+sashiko@kernel.org
To: anhnh.4work@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 stephen@networkplumber.org, richardsonnick@google.com, netdev@vger.kernel.org
Date: Sun, 13 Dec 2026 04:20:13 +0000
Message-ID: <179713561370.3136.13689931850378119972@kernel.org>
In-Reply-To: <20261212-kbug-l1941-v1-1-95ef3442ce5e@gmail.com>
References: <20261212-kbug-l1941-v1-1-95ef3442ce5e@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The IMIX bps overflow can still happen after this patch, and
  the IMIX sizes it is computed from are not the sizes actually sent.
- [Low] The commit message does not mention a user-visible change.
- [Low] The changelog says "Found by a static analysis tool." but does
  not name the tool.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is in the
  lines the patch rewrites.

--

net: pktgen: fix overflow of pps and IMIX bps in show_results()

This patch switches the pps and IMIX bps calculations in show_results()
to mul_u64_u64_div_u64(), so the intermediate products no longer overflow
64 bits. It also resets the IMIX count_so_far counters in
pktgen_clear_counters(), so IMIX results no longer include packets from
earlier runs.

> Found by a static analysis tool.

[Severity: Low]
Could the changelog name the tool?

Documentation/process/generated-content.rst asks that the tool be noted
in the changelog. This credits the tool and helps other developers find
out about it. That document also lists "What tools were used?" as
information to provide.

The AI-assistance note sits below the --- line, so it will not reach git
history either.

> diff --git a/net/core/pktgen.c b/net/core/pktgen.c
> index d63eeadddfccd..58ed2b149045e 100644
> --- a/net/core/pktgen.c
> +++ b/net/core/pktgen.c
> @@ -3194,11 +3194,15 @@ static struct sk_buff *fill_packet(struct net_device *odev,
>  
>  static void pktgen_clear_counters(struct pktgen_dev *pkt_dev)
>  {
> +	int i;
> +
>  	pkt_dev->seq_num = 1;
>  	pkt_dev->idle_acc = 0;
>  	pkt_dev->sofar = 0;
>  	pkt_dev->tx_bytes = 0;
>  	pkt_dev->errors = 0;
> +	for (i = 0; i < MAX_IMIX_ENTRIES; i++)
> +		pkt_dev->imix_entries[i].count_so_far = 0;
>  }

[Severity: Low]
The commit message says the IMIX counts are now cleared "with the other
counters at start". However, pktgen_if_write() also calls
pktgen_clear_counters() for the "clear_counters" command:

	if (!strcmp(name, "clear_counters")) {
		pktgen_clear_counters(pkt_dev);
		...

So writing clear_counters to /proc/net/pktgen/<dev> now also resets the
imix_size_counts that pktgen_if_show() prints.

That is probably what users expect from the command. Could the changelog
mention this user-visible change as well?

[ ... ]

> @@ -3354,8 +3358,8 @@ static void show_results(struct pktgen_dev *pkt_dev, int nr_frags)
>  		     (unsigned long long)pkt_dev->sofar,
>  		     pkt_dev->cur_pkt_size, nr_frags);
>  
> -	pps = div64_u64(pkt_dev->sofar * NSEC_PER_SEC,
> -			ktime_to_ns(elapsed));
> +	pps = mul_u64_u64_div_u64(pkt_dev->sofar, NSEC_PER_SEC,
> +				  ktime_to_ns(elapsed));

[Severity: High]
This is a pre-existing issue and was not introduced by this patch.
Since these lines are being rewritten anyway: what happens if
ktime_to_ns(elapsed) is 0 here?

On x86, mul_u64_add_u64_div_u64() is a plain divq in
arch/x86/include/asm/div64.h, so a zero divisor raises a divide error.
The old div64_u64() behaved the same way.

elapsed is stopped_at - started_at, and nothing checks it for zero. One
way to get a zero value is to start pktgen on a device with carrier
down. pktgen_setup_inject() does not check link state, so the first
pktgen_xmit() stops the device right away:

pktgen_run()
    pkt_dev->started_at = pkt_dev->next_tx = ktime_get();
...
pktgen_xmit()
    if (unlikely(!netif_running(odev) || !netif_carrier_ok(odev))) {
        pktgen_stop_device(pkt_dev);

pktgen_stop_device()
    pkt_dev->stopped_at = ktime_get();
    show_results(pkt_dev, nr_frags);

A count=1 run, or a stop issued right after start, takes a similar path.

With a coarse clocksource (for example clocksource=jiffies), both
ktime_get() calls can fall in the same tick, so elapsed is 0. The oops
then happens in the pktgen kthread. On the pktgen_stop() path it happens
under rcu_read_lock().

The commit message's claim that "the quotient is bounded by the real
rate of the run" also seems to assume elapsed > 0.

Would it make sense to guard against a zero elapsed time here? For
example, it could be treated as 1ns, or the rate calculation could be
skipped.

>  
>  	if (pkt_dev->n_imix_entries > 0) {
>  		int i;
> @@ -3366,7 +3370,8 @@ static void show_results(struct pktgen_dev *pkt_dev, int nr_frags)
>  			entry = &pkt_dev->imix_entries[i];
>  			bps += entry->size * entry->count_so_far;
>  		}
> -		bps = div64_u64(bps * 8 * NSEC_PER_SEC, ktime_to_ns(elapsed));
> +		bps = mul_u64_u64_div_u64(bps * 8, NSEC_PER_SEC,
> +					  ktime_to_ns(elapsed));

[Severity: Medium]
Can bps * 8 still overflow here? It is computed in 64 bits before
mul_u64_u64_div_u64() sees it, and so is the entry->size *
entry->count_so_far sum above it.

get_imix_entries() only enforces a minimum size:

	if (size < 14 + 20 + 8)
		size = 14 + 20 + 8;
	...
	pkt_dev->imix_entries[pkt_dev->n_imix_entries].size = size;

On 64-bit, num_arg() accepts up to 10 digits, so size can be as large as
9999999999. mod_cur_headers() then truncates it into the __u32
cur_pkt_size:

	entry->count_so_far++;
	pkt_dev->cur_pkt_size = entry->size;

The packets that are actually built use size mod 2^32. show_results(),
however, sums the untruncated u64 sizes.

For example, an IMIX size of 8589934656 (2 * 2^32 + 64) builds 64-byte
packets but credits about 8.6 GB to each one. bps * 8 wraps once the sum
passes 2^61. That is about 2.7e8 packets, or roughly 90 seconds at
3 Mpps.

After that, the printed Mb/sec and bps are wrong again. The computed rate
is also not the "real rate of the run" that the commit message describes.

Would folding the 8 into the multiplier avoid computing bps * 8? For
example:

	bps = mul_u64_u64_div_u64(bps, 8ULL * NSEC_PER_SEC,
				  ktime_to_ns(elapsed));

Capping the IMIX size in get_imix_entries() to a value the packet
builder can actually use would also keep the statistics consistent with
what is sent.

>  	} else {
>  		bps = pps * 8 * pkt_dev->cur_pkt_size;
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212-kbug-l1941-v1-1-95ef3442ce5e%40gmail.com
