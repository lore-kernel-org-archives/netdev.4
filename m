Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798071906;
	b=2dbGMakO0/1Mz5oNNxM0ME72vcfuUPppEEXSqQ4RzMrWprl/Vh5iexSFAol2Enr256Tm
	 rlGw2Hd4T3/P2arA9rVsLYCKL2hh5nj0rJEk7EKev1eDPkW9DT8yk8ftdlrPZ4O4kTtZD
	 kiVZeJ8vK3uNa+ZYS2wd1/C+OtRrSPoUAMU0yo5kXvVHq073YRVGPd0IUomPX+zLmhdtP
	 7CbxkJHyR50tIR4N6xouFM8OWDdj/4yPe3KTHYLyo9xkXWKyylsPhunoVMITs4idl4O9B
	 miRd7rIPbC3p65eirdYndFQpy4o2lDxaChWFEejlEkbHD1lPeDHuax/7HWdnUUVrRaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798071906;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JsPgXZ5nd2fcLLtO0ZiLdzzJPL5pXwnYW6UG49eF9Oc=;
	b=IA7HLQ6R/C3M1jSMRg6mO2VNehRTE983DXhXoo4PDuDu2TnysTVIoOPOKyTaS6kb1oDZ
	 6uco7Ka/GI1hkI4RWqikzDpAIA41m2xWblj5euLHotnTYHvjROCLDFp6bYtISy4uWG7zR
	 iQKsxju/LoQyKSyb4KarTZH6HMn938I0z9behUR+UsskB/9YxP6RjSqibvJlCXkMhEyGz
	 qw6t6rHd56yGUj4uUNfKgjWeYcuXLOk4kVoOMPA2P/5j9scFbdYVH/Hlj+sXQt7RClptS
	 XVh8bk9UmxEfXoPATXb+7zokg0QjdG/AuZAToh1y09d7Srio/669jfQtMPZ8Euny8sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzuUtlfb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A8B606A33A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 00:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzuUtlfb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FB7E1F000DA;
	Thu, 24 Dec 2026 00:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798071906;
	bh=JsPgXZ5nd2fcLLtO0ZiLdzzJPL5pXwnYW6UG49eF9Oc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MzuUtlfbkIEjN9quV7aZrf8Yc0iFYzJZCi8gj7pKoL2ABoL3Yb0+2HEkKvBS/59w9
	 fc+k4F4LZFH6qLwt/MJ9QqdqZ9bamN+ghJPqJVdODr9TuEqpBOfKjiZFNpfSXYzERo
	 PsXbUWYd4qVYx/d+H7BBYsx0hK5jlV7JCsNokNX4ezIu32OSB2tWWySeLU51uFQhby
	 kiz5HN6nPliPto50fKi2M+WvseACItU439zFBZ0LS/yghIdF1wT+LGkvNge73PBLef
	 GojOKnVlLRekTpsc3HG8ii2bo2/y0qrTi1BNORKDZkq/oGunDu8l/TQuJmKtoOEBUz
	 iQacSPmKb3F5g==
Subject: Re: [PATCH net-next v20 4/4] net/sched: cake: resolve the flow only
 after the split is admitted
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, jiri@resnulli.us,
 willemb@google.com, toke@toke.dk, victor@mojatatu.com,
 stephen@networkplumber.org, vinicius.gomes@intel.com, sashiko-bot@kernel.org
Date: Thu, 24 Dec 2026 00:25:04 +0000
Message-ID: <179807190496.179043.1526899249100141704@kernel.org>
In-Reply-To: <QDISC-BA27.v20.r0.20261220192157-4@mojatatu.com>
References: <QDISC-BA27.v20.r0.20261220192157-4@mojatatu.com>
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

- [Low] The commit message presents a hardening change as a bug fix.
- [Low] The permanent commit message refers to things that will not exist
  in git history.

--

net/sched: cake: resolve the flow only after the split is admitted

This patch splits cake_hash() into two steps. The first extracts the keys
and has no side effects. The second resolves the flow into the
set-associative table, and runs only after a GSO split is admitted.
cake_enqueue() now refuses a split whose segment sum would push the qdisc
or any ancestor past QDISC_MAX_BACKLOG, and tags every refused segment
with QDISC_DROP_OVERLIMIT.

Link: https://lore.kernel.org/netdev/179231933068.3135.80340792633077986@kernel.org/
Link: https://lore.kernel.org/netdev/179269577270.3135.16072065138845192450@kernel.org/

> The Fix: 3/4 bounds cake at enqueue, but a split can still grow the
> ancestors by the headers replicated per segment without passing their
> enqueue guard, so refuse such a split here.

[ ... ]

> Found by our review of an earlier revision of this series, and refined by
> Sashiko's reviews of the split path.

[Severity: Low]
This isn't a bug, but these two paragraphs refer to things that won't be
visible in git history. Once this is merged, "3/4" no longer points to a
specific commit. The remark about earlier reviews reads like changelog
notes.

This patch depends on earlier commits in the series to be correct:

  - the qdisc_backlog_overflow() guard in cake_enqueue()
  - the QDISC_PKT_LEN_MAX clamp of the stab pkt_len
  - the s64 len parameter of qdisc_tree_reduce_backlog()
  - qdisc_ancestors_backlog_room()

Could those prerequisites be named by commit subject, and the review
history moved below the --- line?

[ ... ]

> Conditions to recreate the bug:

[ ... ]

>   # The root-level refusal is hardening: an unsplit packet at the ceiling
>   # may still book up to QDISC_PKT_LEN_MAX past QDISC_MAX_BACKLOG.
>   #
>   # The ancestor-room half of the check is a defensive bound, not a proven
>   # one: the shape that reaches it is an encapsulated trusted TSO with a
>   # small inner MSS, where every segment replicates the outer and inner
>   # headers.
>
> Fixes: 0c850344d388 ("sch_cake: Conditionally split GSO segments")

[Severity: Low]
This isn't a bug, but is the Fixes: tag accurate here? Earlier the message
says "The root-level half is also hardening". The comment above says the
ancestor-room check "is a defensive bound, not a proven one".

As far as I can tell, the reproducer shows this new refusal in
cake_enqueue() firing:

    if (unlikely((u64)READ_ONCE(sch->qstats.backlog) + reserve >
                 QDISC_MAX_BACKLOG ||
                 !qdisc_ancestors_backlog_room(sch, reserve))) {

It does not show a failure on a kernel without this patch.

Here are the numbers:

  - QDISC_MAX_BACKLOG is U32_MAX - 2 * QDISC_PKT_LEN_MAX - QDISC_BULK_MAX,
    which is 4290772991.
  - After 4092 stab-inflated frames, the backlog is 4092 * 1048560 =
    4290707520.
  - Admitting the 66316-byte segment sum would bring it to 4290773836.

That is 845 bytes over the soft ceiling, but still about 4 MiB below
U32_MAX, so the counter does not wrap. The next enqueue would be refused
by qdisc_backlog_overflow() anyway.

The other behaviour change also looks harmless: a failed skb_gso_segment()
no longer re-tags the set-associative table. On the collision path of the
old cake_hash(), the host bulk-count decrement and increment stay paired,
as in an ordinary collision.

This patch also relies on QDISC_MAX_BACKLOG, qdisc_ancestors_backlog_room(),
the s64 len argument of qdisc_tree_reduce_backlog(), and the
qdisc_backlog_overflow() guard in cake_enqueue(). None of these seem to
exist in the stable trees the Fixes: tag would send this patch to.

Would it be clearer to describe this change as hardening, and either drop
the Fixes: tag or reword the "Conditions to recreate the bug" section?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-BA27.v20.r0.20261220192157%40mojatatu.com
