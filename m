Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727567;
	b=veUhK7jqscyoU3VhtfpSm9xTzxOd7r+kUY85GbswI7TAyEdCPfVrMkfK2RxKKl9a/jd0
	 0FEuAK0Wli9LkWcSAx4Bj5rMo6XbROg1myd8Ys+NsNOqxbMQGsWV5yUXbpY5GRdERUKDN
	 HMh/BOnBZsPZfIogYTDp/GruAhJAgRM87do94rB+4YHOd8F5EFTT5lBaqw4vMMhpa+cl8
	 y5eqUfmNYy+JDt3CtFlGDbG9gHc1bqKPiEw5vAF75jy8vr6wsGfNTtjk6sWV56coJo0zw
	 70h5xr2s8yXbzyr9MSKE9+pUDTY0j2VogVA0lhCwUrUgzLJQztvJvCOT1MJAtYf5MCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727567;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=E7JZICmyshZTrXa+AwtS7RIe2S7XoG3FaHnkf55Raqw=;
	b=vIXHYz3OZ5TvOborj4xpkXCvxKYQYhwfkQL76scKFoPKmZBFtsSgc6Xb58zgnsgpEMfI
	 QxkUuSaDd1fZO+/9Xp+k1GcWKzcB04bKsQJ+owZ6CjrXPXR6psSHY8vwIl1ozYS50ZoKt
	 c3UxzfjzizfKxWeEZmzcT2wn3N7W1ollLu7v/6B2qssWD7uVVpJQwNddQeHuLAxc7wJSi
	 ORk/Mv7WsTHg/z3p060eg9fFA1sedJwqvGRrYahO5dvaHwaSi6ggVQB0j+fU2H4/5KPke
	 Nj7f99rGyZtZBDwYR0R2D1sVpwmzGwGHTnx/kpsRKH38xSm/NX+57x/tmU4Uf1RUfmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGzrHoDT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E95606A33C
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGzrHoDT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D49A91F000D9;
	Sun, 20 Dec 2026 00:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727567;
	bh=E7JZICmyshZTrXa+AwtS7RIe2S7XoG3FaHnkf55Raqw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iGzrHoDTpvOTJU4RzCnWmnMwiHaYIyRpp5Isb0cMK14KLymb/W7F/Cqy612VsRTO7
	 V6nNBSrfZ3c/6BMzgkM5SsqHCXSA4p6IwGM4CPysyRUz/ZmFyAq5kOerEyy5VXdWoh
	 +Eb6DMkpWVvesBHYGDmUXc5GACm1FO4hGLuDyz7o/lfcig/4w4QIjOxdljiv+7ibth
	 HYbvFcXV7b+Zg54U6DhGlxDnJuYX6QpWr9UV+bwWkZB13KkCXsCU7JoSJNGBcIA2yW
	 CI3yydKrmQNT1QcbR3m3BYjOuVdK2IStROJSBB2MULaG4w0VxCZuC3cRTIzAU0IIKZ
	 cfn2+sANDS0Zw==
Subject: Re: [PATCH net-next v19 4/4] net/sched: cake: resolve the flow only
 after the split is admitted
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, jiri@resnulli.us,
 willemb@google.com, toke@toke.dk, victor@mojatatu.com,
 stephen@networkplumber.org, vinicius.gomes@intel.com, sashiko-bot@kernel.org
Date: Sun, 20 Dec 2026 00:46:06 +0000
Message-ID: <179772756641.3147.5689762966463005941@kernel.org>
In-Reply-To: <QDISC-BA27.v19.r0.20261217123841-4@mojatatu.com>
References: <QDISC-BA27.v19.r0.20261217123841-4@mojatatu.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message's "Conditions to recreate the bug" section
  shows no bug, and the patch's new root-level split refusal is…

--

net/sched: cake: resolve the flow only after the split is admitted

This patch splits cake_hash() into a key extraction step with no side
effects and a separate flow resolution step. It also moves the GSO split
in cake_enqueue() ahead of flow resolution. A split is now refused if its
segment sum would push the cake backlog, or an ancestor's backlog, past
QDISC_MAX_BACKLOG.

Link: https://lore.kernel.org/netdev/179231933068.3135.80340792633077986@kernel.org/
Link: https://lore.kernel.org/netdev/179269577270.3135.16072065138845192450@kernel.org/

> diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
> index ea9df977219dc..e731354a68628 100644
> --- a/net/sched/sch_cake.c
> +++ b/net/sched/sch_cake.c

[ ... ]

> @@ -1785,12 +1813,52 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
>  	if (unlikely(qdisc_backlog_overflow(sch, skb)))
>  		return qdisc_drop_overlimit(skb, sch, to_free);
>  

[ ... ]

> +		/* The split books the segment sum; one copy, see
> +		 * qdisc_ancestors_backlog_room().
> +		 */
> +		skb_list_walk_safe(segs, seg, nskb)
> +			slen += seg->len;
> +
> +		reserve = slen;
> +		if (unlikely((u64)READ_ONCE(sch->qstats.backlog) + reserve >
> +			     QDISC_MAX_BACKLOG ||
> +			     !qdisc_ancestors_backlog_room(sch, reserve))) {
> +			qdisc_qstats_overlimit(sch);

[Severity: Medium]
Is the root-level half of this check in cake_enqueue() stricter than the
qdisc's normal admission rule?

qdisc_backlog_overflow(), called just above, refuses a packet with
len <= QDISC_PKT_LEN_MAX only after the backlog has already reached
QDISC_MAX_BACKLOG:

include/net/sch_generic.h:qdisc_backlog_overflow() {
    ...
	if (likely(len <= QDISC_PKT_LEN_MAX))
		return backlog >= QDISC_MAX_BACKLOG;
    ...
}

So a normal enqueue can cross QDISC_MAX_BACKLOG by up to 1 MiB.
QDISC_MAX_BACKLOG is defined to leave 4 MiB of room below U32_MAX:

#define QDISC_MAX_BACKLOG	(U32_MAX - 2 * QDISC_PKT_LEN_MAX - \
				 QDISC_BULK_MAX)

__qdisc_calculate_pkt_len() clamps the stab-inflated pkt_len of the GSO
skb:

	pkt_len = clamp_t(int, pkt_len, 1, QDISC_PKT_LEN_MAX);

With split-gso off, the same skb passes the guard and books 1,048,576
bytes.

With split-gso on, the new check drops it whenever the backlog is between
QDISC_MAX_BACKLOG - slen and QDISC_MAX_BACKLOG. That happens even though
the split would book less (66,316 bytes in the example) than the unsplit
path. Should this change in drop behaviour be mentioned in the commit
message?

The commit message also says:

  # Send 32 frames for the ring and 4091 for cake, then the split.
  ...
  for _ in range(4123):

and:

  #   - 4091 frames queued in cake leave 1114031 bytes below
  #     QDISC_MAX_BACKLOG.
  #   - The split's segment sum is 66316 bytes, so it is admitted.
  #   - One more frame queued in cake (4092) leaves 65471, 845 short, and
  #     the split is refused before it books anything.

Does the script reach the refused case? With 4091 frames in cake, the
split is admitted both before and after this patch. The script never sends
the 4092nd frame.

In the 4092-frame case without this patch, the backlog ends at
4,290,707,520 + 66,316 = 4,290,773,836, which is QDISC_MAX_BACKLOG + 845.
That is inside the designed headroom and nothing wraps.

The unsplit path for the same skb ends at QDISC_MAX_BACKLOG + 983,105.
That is much further past the threshold than the split this patch now
refuses.

The commit message already describes the ancestor-room half this way:

  # The ancestor-room half of the check is a defensive bound, not a proven
  # one: ...

Since the patch carries a Fixes: tag, could the "Conditions to recreate
the bug" section describe the root-level refusal the same way, as
hardening rather than a reproducible bug?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-BA27.v19.r0.20261217123841%40mojatatu.com
