Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559257;
	b=JKpqHQmKISjp77m/f9y2pzdTyKoUIpWXgjrMZT0LgAn6Nv7c87yn+NZvjKOO9DJoA9OZ
	 2ObJ6C2mxRv//Jkgjlv5Uu0qUfUyrJKeB9zlWP8qxESCe54NU6XgjCdYoNIBNAtctUnt5
	 XEU7XjUv21SsohQ0/CzX4qwRQ88ns7sH9WkRmqWI55wro16AyHmojJWVs56V0MQZulxA+
	 XG6UTUpwXUtO+QBz+Iu2zVmxtRfQSHZWhtPdHEiceDOoIrs8K/fvfm3AsDxf/lqmU3FEr
	 5Muqq6VTEjv+wpafwJeSSQzFYi04/L22h6IOg0itlWHkLTEN7iMJ7+JGV/Qbmfn3SPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559257;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wBm04neQ9YSW3VYZ5ZZNqUanrJaUyJcBXemFP3Jw6kU=;
	b=1gZswoNXiLP4elWrSyEAPvx7IVPj9ujT6fba5Ere7tJFySnl9XjwP59tG52+H8oDEF96
	 nswp+a90cTQcE7SQgwUcGIF9cft0rKWvaC1XbWdKL2uVAF8vCGkmIZkSuZ0j+qdix7Xwo
	 39elvsVQMJFJ5SwRk3+tNXufoMwRQ8/TiXzChLQpeizTJtOUglrBt0xWEc71U/qSnv6kv
	 EG2j5Mofws7j2Z/SGyA/5xRHSYQHOSjnvdTSJRb+814Ac8NVhZRvoSgnMqoIpOt60peIn
	 cHhSGndMc2OoZPtLfYFSD9yyfauB3Tp6zfKMb0yVDxwtYusMSSDZfIC0wDp5w7q8zug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LYG/mAWh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638A8606A6B7
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYG/mAWh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F4511F000D9;
	Fri, 18 Dec 2026 02:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797559257;
	bh=wBm04neQ9YSW3VYZ5ZZNqUanrJaUyJcBXemFP3Jw6kU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LYG/mAWhM0IkfqU+OzeTHp9Sr3YEudx3QS35XRHQjZYmsdT7KhXBl5iR3LMtDKxLG
	 rjreDlifd5bMxzuukeg/70kR86U6ij408SA6p/KoI+FMzjJy1S3oMRqz6VlUgCHB85
	 0+yId1wtrrz/lZUVL2eLGkO0EYr8/q4ku9cXybVZwECNwGD22EvWhfM4uizfKElAWu
	 f097eJx2jvo/XBBfTkBb4DWrm29mr9Z1zyTXNVhWtSKO69H64MgUcWLivqZBqGp/nj
	 gyUefGNX1VNbfw4hkA0bhrmvvZQKpArTdLhJ4iXKZPGQR/Ek9qS9CirdcMTb3EMfNy
	 lkkHiP9nd1PRA==
Subject:
 Re: [PATCH net v2] net/sched: cls_u32: balance hnode reference in u32_change
From: netdev-bot+sashiko@kernel.org
To: alex000young@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org
Date: Fri, 18 Dec 2026 02:00:55 +0000
Message-ID: <179755925595.3147.7441248670853087804@kernel.org>
In-Reply-To: <35c80f3904444a06a38170d715c25878@kernelpatch.local>
References: <35c80f3904444a06a38170d715c25878@kernelpatch.local>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

--

net/sched: cls_u32: balance hnode reference in u32_change

This patch makes u32_change() take a reference on non-root hash nodes
before any path that can reach erridr. The goal is to stop a concurrent
RTM_DELTFILTER from freeing the hnode while RTNL is dropped to load an
action module. Root hash nodes are not pinned, because the patch assumes
their owning tcf_proto protects them.

> diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
> index 91f4e64587852..666013c983c2d 100644
> --- a/net/sched/cls_u32.c
> +++ b/net/sched/cls_u32.c

[ ... ]

> @@ -1122,6 +1123,14 @@ static int u32_change(struct net *net, struct sk_buff *in_skb,
>  			return u32_kid_extack(err, extack);
>  	}
>  
> +	/* Non-root hash tables can be removed by RTM_DELTFILTER while
> +	 * u32_set_parms() drops RTNL to load an action module.
> +	 */
> +	if (!ht->is_root) {
> +		refcount_inc(&ht->refcnt);
> +		pin_ht = true;
> +	}
> +

[Severity: High]
The commit message says "Root hash nodes remain protected by their
owning tcf_proto". Does that hold when ht is the root of a different
tcf_proto than the one being changed?

All u32 tcf_protos on the same qdisc or block share one tc_u_common.
u32_init() gives each tp's root_ht its own handle (0x800, 0x801, ...)
and links it into the shared tp_c->hlist.

In u32_change(), only TCA_U32_HASH == TC_U32_ROOT maps to tp->root. Any
other htid goes through u32_lookup_ht():

	} else {
		ht = u32_lookup_ht(tp->data, TC_U32_HTID(htid));

u32_lookup_ht() matches on the handle only. It does not check
ownership or is_root.

So suppose a filter is added on prio A with TCA_U32_HASH set to the root
handle of sibling prio B (for example 0x80100000). Then ht points at tp
B's root, gen_new_kid() allocates in tp B's root handle_idr, and this
pin is skipped.

If the same request names an action kind that is not loaded,
tc_action_load_ops() drops RTNL around request_module(). While RTNL is
dropped, deleting prio B (filter del with handle 0, a chain flush, or a
qdisc delete) can run:

u32_destroy(tp B)
    refcount_dec_and_test(&root_ht->refcnt)    /* 1 -> 0 */
    u32_destroy_hnode()
        idr_destroy(&ht->handle_idr);
        ...
        kfree_rcu(ht, rcu);

tp_c survives because tp A still holds a reference to it.

After RTNL is retaken, tc_action_load_ops() returns -EAGAIN or -ENOENT,
so u32_change() falls through to:

erridr:
	idr_remove(&ht->handle_idr, handle);

ht has already been freed at that point. request_module() sleeps, so the
kfree_rcu() can complete before this runs.

Can this still trigger the same use-after-free that the patch is meant
to fix?

Removing the is_root condition on its own doesn't seem to be enough.
u32_destroy() releases the root with refcount_dec_and_test(). With a pin
held, it would skip the free. The later refcount_dec() here would then
take the count to 0, trigger a refcount warning and leak the hnode.

Would it be better to reject foreign roots in the TCA_U32_HASH lookup
(ht->is_root && ht != rtnl_dereference(tp->root))? Another option is to
release the pin with a dec-and-test plus destroy.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/35c80f3904444a06a38170d715c25878%40kernelpatch.local
