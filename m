Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523846;
	b=03hyUVrXWbvHfAjMbaZdbTWRfpCE6FRFLzLKGGCuu0oIaI6bMjjA0pu4sC2oLQvYQ/Zi
	 Kwzm64pgHPgWIS1IVowBRv0p+NMsVQksu7/OSfe2jIb/iPMBhUbukJCC3a0u1JDKnNFfE
	 CFIKzfqOM8A/SP68IalFNkWshOAbM9ZRbdUsIDekWWwDGJlFXXNPkVWexBghXMxL/B/jo
	 bpreUcdgyY9R+nsnal8Hx3XnQz37vZpyOl+m4WewyHWHnRECvVfTXfzkC/+j9rOeJ+9XL
	 TPegG56xZlS2zgVe7yimgySeDuz7CVhTQfaTIUpUFArjARDPHauFWXhRrL5Pt0A8ENQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523846;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=EO9oqa7n3XDrpgdNy/sdV+gawRn8STSM4FhziZE3E6M=;
	b=cBahmv1glqwl/ACEkJx2+7ItCeBeMU09oQPkSg1T8YZhtq19Go3ri94L0QPasliNGCth
	 tJv3lgOcDtqw2CW6PO0W+WJvGWyBjKpGDl6EswW4NxCLDbxz31DSjoVcywy0TPDV7RR+J
	 nEBfZBCuuzQHWAYCaW/YzshkHk6lgSJkYk2XeVTXVFJYIbwfahI5895gemf0/FlmldqbD
	 TzdR48h9OJCRDt1OySJz0PPTBpuWHljPuwCezgOYjkA2uZG/PRebIiNbD/Jx7hTfqi/VX
	 kJ57HbxyTpsxYTxjQ4wgdoGxKwLFos46Ris+c2V8mkpViWb9fxmDcuq6PJzsE3dBctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvGwZXGM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D294606A336
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvGwZXGM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC3B01F00AF2;
	Thu, 17 Dec 2026 16:01:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523274;
	bh=EO9oqa7n3XDrpgdNy/sdV+gawRn8STSM4FhziZE3E6M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lvGwZXGM0i3dM3LWbr12FVL5aQfrvV78y58g9CiWlLOVV0dvsfNBQzTSpXHm3ADlY
	 yqiCNTts4W6XVC7ssM6TDex5AQpHqydLliUE6ZZ0BKplaz4mWKaFr4ZIGwNzsPtV2i
	 R5CmcUpavk5rXsinV8Y7ghBlV5W/w1ISXZflbfh3hLc+hsQRY2BbtDd/wILhCQCYms
	 ADb5aTeUslCPb5WGXWxf0xUCmor8B7K3zlen9Ju4akjOmcQlthescxF6NFvg7XC2CR
	 tG7fjPWueOmIuUB/8Js37I4GOWsi245Zd+neoH/+HpjgoA9LuX5oMcg2qXjq4oXQ7m
	 EvguA8F3IcxcA==
Subject: Re: [PATCH net-next v4 4/6] net/sched: drr: skip empty rounds in the
 deficit refill loop
From: netdev-bot+sashiko@kernel.org
To: victor@mojatatu.com
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, willemb@google.com, pabeni@redhat.com,
 horms@kernel.org, jhs@mojatatu.com, sashiko-bot@kernel.org
Date: Thu, 17 Dec 2026 16:01:13 +0000
Message-ID: <179752327334.3147.9754310940230553395@kernel.org>
In-Reply-To: <QDISC-TIAE.v4.r0.20261214094809-4@mojatatu.com>
References: <QDISC-TIAE.v4.r0.20261214094809-4@mojatatu.com>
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

- [Medium] net/sched: drr: wasted O(N) scan in drr_dequeue() after
  servable refill
- [Low] The commit fixes a user-triggerable stall in drr_dequeue()
  (net/sched/sch_drr.c) but carries no Fixes: tag.
- [Low] The commit message says 'Some context: a class quantum is changed
  under the tree lock, the same lock the dequeue path holds, so the…
- [Low] The comment above DRR_SKIP_ROUNDS_THRESH in net/sched/sch_drr.c
  says it is the 'Number of one-quantum refills in drr_dequeue() before…

--

net/sched: drr: skip empty rounds in the deficit refill loop

This patch adds drr_skip_rounds(). It finds the smallest number of rounds
owed across the active list and adds them to every class in one pass, so
drr_dequeue() no longer spins one quantum at a time when packet lengths
are much larger than the quantum. It also takes the tree lock around the
quantum update in drr_change_class().

Link: https://lore.kernel.org/netdev/3ab59725-e34c-4243-bc72-d93f837bcad1@redhat.com/
Link: https://lore.kernel.org/netdev/CA+NMeC_kwd5yihR3SSqb+Z8wX+NuobntbvpKtAyOwjZ1Xa4mVg@mail.gmail.com/
Link: https://lore.kernel.org/netdev/CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com/

> This is a followup of commit 8f735d64382d ("net/sched: bound qdisc_pkt_len
> to prevent qdisc soft lockup") as reported by Sashiko.

[Severity: Low]
Should this patch have a Fixes: tag?

The commit message describes a stall in drr_dequeue() that a user can
trigger. It has Reported-by:, Closes: and "Conditions to recreate the bug",
and the stall can be reached with CAP_NET_ADMIN from unshare -Urn. But the
message only mentions 8f735d64382d in prose.

8f735d64382d itself has "Fixes: 1da177e4c3f4". That commit only bounded the
refill loop and did not make it cheap. The one-quantum-per-iteration refill
in drr_dequeue() has been there since DRR was introduced.

Without a tag, stable tooling may not pair this patch with 8f735d64382d.
Would a Fixes: tag naming either the commit that introduced sch_drr.c or
8f735d64382d fit here?

> diff --git a/net/sched/sch_drr.c b/net/sched/sch_drr.c
> index 8621d057edd9f..af2c99992a7f9 100644
> --- a/net/sched/sch_drr.c
> +++ b/net/sched/sch_drr.c
> @@ -98,8 +98,15 @@ static int drr_change_class(struct Qdisc *sch, u32 classid, u32 parentid,
>  			}
>  		}
>  
> -		if (tb[TCA_DRR_QUANTUM])
> +		if (tb[TCA_DRR_QUANTUM]) {
> +			/* The dequeue path reads the quantum under the tree
> +			 * lock; take it here so that a bulk refill uses one
> +			 * quantum for the class.
> +			 */
> +			sch_tree_lock(sch);
>  			WRITE_ONCE(cl->quantum, quantum);
> +			sch_tree_unlock(sch);
> +		}

[Severity: Low]
The commit message says:

    Some context: a class quantum is changed under the tree lock, the same
    lock the dequeue path holds, so the rounds and the refill come from one
    snapshot.

That reads like a description of existing behaviour. Before this patch,
drr_change_class() updated an existing class's quantum with a plain
WRITE_ONCE() and no tree lock. This hunk is what adds the
sch_tree_lock()/sch_tree_unlock() pair.

Could the commit message say that drr_change_class() now takes the tree
lock for the quantum update? The "one snapshot" argument for
drr_skip_rounds() depends on this hunk. The v3 -> v4 notes will not be in
the applied commit, so a backporter might treat the hunk as unrelated and
drop it.

[ ... ]

> +/* Number of one-quantum refills in drr_dequeue() before drr_skip_rounds()
> + * is tried.
> + */
> +#define DRR_SKIP_ROUNDS_THRESH  8
> +
>  static struct sk_buff *drr_dequeue(struct Qdisc *sch)
>  {
> +	unsigned int next_skip = DRR_SKIP_ROUNDS_THRESH;
>  	struct drr_sched *q = qdisc_priv(sch);
> +	unsigned int refills = 0;

[ ... ]

> @@ -402,6 +459,16 @@ static struct sk_buff *drr_dequeue(struct Qdisc *sch)
>  			return skb;
>  		}
>  
> +		if (unlikely(++refills >= next_skip)) {
> +			unsigned int scanned;
> +			bool skipped = drr_skip_rounds(q, &scanned);
> +
> +			/* Bound the cost of scans to the number of refills. */
> +			next_skip = refills + scanned;
> +			if (skipped)
> +				continue;
> +		}

[Severity: Medium]
Can drr_skip_rounds() be called here when it is already certain to
return false?

The one-quantum refills in passes 1-7 can make a class servable. The
refill adds the quantum to cl->deficit, and list_move_tail() puts the
class at the end of q->active, but nothing records that len now fits.
When refills reaches DRR_SKIP_ROUNDS_THRESH, drr_skip_rounds() walks
from the head. It peeks and divides for every class in front of that
refilled class, and only then hits pkt_len <= cl->deficit and returns
false. drr_dequeue() then walks the same classes a second time, one
refill at a time.

For example, take N > 8 backlogged classes with the default 1500 byte
quantum: one class S sending 1500 byte packets and N - 1 classes
holding 64 KiB GSO packets. After S is served it stays at the head
with deficit 0. On the next dequeue:

- pass 1 refills S to 1500 and moves it to the tail
- passes 2-7 refill six of the bulk classes
- pass 8 calls drr_skip_rounds()

The scan peeks the remaining N - 7 bulk classes and does a
DIV_ROUND_UP() for each before it reaches S. That comes to about
2 * N - 5 child peek() calls, against N + 1 before this patch, plus
N - 7 divisions. All of this runs under the qdisc lock with BH
disabled. S is back at the head with deficit 0 after each packet, so
the failed scan repeats on every dequeue until the bulk classes have
built up enough deficit, which is roughly 43 rounds for 64 KiB.

The same thing happens with N > 8 classes whose head packets fall in
(quantum, 2 * quantum], for example 3000 byte GSO packets. The first
class refilled becomes servable, and the scan fails behind it in the
same way.

The cost stays O(N), so this is a constant factor. But it shows up on
common mixed workloads, not only in the stab case the patch targets.
Would it work to check len <= cl->deficit after the one-quantum refill
and, if it fits, disable the scan for the rest of this drr_dequeue()
call, for example by setting next_skip to UINT_MAX? Or is there a
reason the scan has to run in that case?

[Severity: Low]
This isn't a bug, but the comment above DRR_SKIP_ROUNDS_THRESH seems to be
off by one from what drr_dequeue() does.

refills starts at 0 and next_skip at 8. Passes 1-7 each do a one-quantum
refill. On pass 8, ++refills == 8 calls drr_skip_rounds() before an 8th
refill happens, so only DRR_SKIP_ROUNDS_THRESH - 1 refills run before the
first scan.

Also, when drr_skip_rounds() returns true, the continue skips the refill
after refills has already been incremented. So refills counts refill
attempts, not completed refills. The "Bound the cost of scans to the
number of refills" comment has the same imprecision.

Neither correctness nor the scan cost bound is affected.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com
