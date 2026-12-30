Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591921;
	b=NtG/S5i7nCG2yDLoYKaETHE5H+Zzr2chj3/DiNycmEdkgFbvIyvZrCIu5QsPpe4eZoZI
	 VLQom9dXGQ7oqjoW27ZrxuKUlKJz5EsUjViWuAiXcSwIWQ7FUJoODaY4F/ugROHHuxVF2
	 VRCpj0mALSf4hA3JVuvUPdV9bdq5oCcX9A7wDkVf4UKZoRUiXaHmJy6a8RusmydRPTiYR
	 SUaL3kzGRJ6exXuKuSDbyqHq68itPPah7VXz23K2Z7n9JgKiWN9Qkd9FycVBSXeorkZmw
	 lomh8NxIy4RtvJpxRnV+umUQcFCS8b5zpixM9K4smk2sG8hQagfIctvm/BKweOk0XDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591921;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tuTXMUl7PvhOtwEJ8OjsiVqZ/L9boe9/zbef8sxkGhc=;
	b=O0Yh79Yfd6KwzzMEzn7QBPxHbZ29CEjesgxny6YD2jq/9StlJNQKYyXa/b5f2wS5TXai
	 DP1Tqed8u+FjfV/2ojGriro3rDk21Rs/Antc88KdE6j6F146KfpClM2tE6hYh/iW/VUN5
	 ZyIC0R5cBjUZR9APLDowUs48dhCUFiSTKXs4hbToxmx8pB0VcJWsEJeTa75oNu0IjfxXq
	 goMCZkXbVp2WmIe7Y3GEeW+Av5LT9OZbmC/MESiwMR8TfAnsVos0K5CDi7ZGdeMfa8HPZ
	 Y+kYEgIajhsWkK2ToQJ/QKYpBlDna4s2KCio/gI+MLcV3rcwXsQhpqX1akpo2RpQbbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pnw1nR47;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92D4606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pnw1nR47
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F4811F000D9;
	Wed, 30 Dec 2026 00:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591921;
	bh=tuTXMUl7PvhOtwEJ8OjsiVqZ/L9boe9/zbef8sxkGhc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Pnw1nR47JsECD1SQRwbU/PhH7Ax1wZCijE4cHw/QAOlYyL8shQSnf/G8uVugIqnSj
	 0YobTAfl/oYz2qpavuOH2GJcwhy1HlIJ5JlFApADRF2f/RZaOyg1IjsA3v3yUJoAju
	 Dvc1fiZkkHg8AWyKoKq/JugjsP2uIYgRQqUZc9pm8HyIfCQPzrR3LjJaylY4y7NCum
	 /b+6/yl/JMyIvS4vhZ5N1FYjcQOqzH5aGj3DkD0twsqSL+yRS1nDUjTMx5mYXD+tUM
	 ViPFAXI4e/d1l1QifaavmvVz6YIzVk+7F9TKng+3Hn9KORmgsw6Or2WD6Wn+448g9L
	 +X059drlVaK7A==
Subject: Re: [PATCH net v4 1/3] inet: frags: keep the tc and nf egress state
 of the completing skb
From: netdev-bot+sashiko@kernel.org
To: z2ad0nam@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dsahern@kernel.org, idosch@nvidia.com, aconole@ovn.org,
 echaudron@ovn.org, i.maximets@ovn.org, netdev@vger.kernel.org,
 dev@openvswitch.org, marcelo.leitner@gmail.com, paulb@nvidia.com,
 yossiku@nvidia.com, zdi-disclosures@trendmicro.com, aconole@redhat.com,
 echaudro@redhat.com
Date: Wed, 30 Dec 2026 00:52:00 +0000
Message-ID: <179859192008.2435140.2714617438183468613@kernel.org>
In-Reply-To: <20261226055012.2343-2-z2ad0nam@gmail.com>
References: <20261226055012.2343-2-z2ad0nam@gmail.com>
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

Critical: 0 · High: 1 · Medium: 0 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The fix restores nf_skip_egress only on the reassembled head, so
  the netfilter egress bypass described in the commit message stays…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  inet_frag_reasm_prepare() still takes skb->redirected,…
- [Medium] This problem wasn't introduced by this patch, but skb_morph()
  in inet_frag_reasm_prepare() also replaces the completing skb's…

--

inet: frags: keep the tc and nf egress state of the completing skb

This commit makes inet_frag_reasm_prepare() restore tc_at_ingress,
tc_skip_classify, nf_skip_egress and tc_depth from the completing skb after
skb_morph() has overwritten them with the values of the first fragment. The
stale values could lead to a use-after-free with a mirred redirect in a root
qdisc filter, and to forwarded packets skipping the netfilter egress hook.

> diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> index f809ba8b5f7d2..4f10e26db9264 100644
> --- a/net/ipv4/inet_fragment.c
> +++ b/net/ipv4/inet_fragment.c
> @@ -606,6 +606,18 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
>  			skb->destructor = NULL;
>  		}
>  		skb_morph(skb, head);
> +		/* Where the packet is in the tc and netfilter hooks is a
> +		 * property of the skb that completes the datagram, which fp is
> +		 * a clone of, not of the first fragment.
> +		 */
> +#ifdef CONFIG_NET_XGRESS
> +		skb->tc_at_ingress = fp->tc_at_ingress;
> +		skb->tc_skip_classify = fp->tc_skip_classify;
> +#endif
> +#ifdef CONFIG_NET_EGRESS
> +		skb->nf_skip_egress = fp->nf_skip_egress;

[Severity: High]
Can the other fragments of the datagram still skip the netfilter egress hook
of the output device? nf_skip_egress is corrected here only on the morphed
head, and only when head != skb.

__netif_receive_skb_core() in net/core/dev.c sets the flag before tc ingress
and clears it only on an skb that the hook returns:

	nf_skip_egress(skb, true);
	skb = sch_handle_ingress(skb, &pt_prev, &ret, orig_dev,
				 &another);
	...
	if (!skb)
		goto out;

	nf_skip_egress(skb, false);

A fragment that act_ct queues at tc ingress is consumed there, so it keeps
nf_skip_egress set. inet_frag_reasm_finish() then links it into the frag_list
without changing the flag.

If the datagram is forwarded and the original geometry fits, the frag_list
fast path sends these skbs as standalone packets:

ip_do_fragment() / ip6_fragment()
  ip_fraglist_prepare() / ip6_fraglist_prepare()
    ip_copy_metadata() / ip6_copy_metadata()   <- flag not copied or cleared
  output()
    __dev_queue_xmit()
      nf_hook_egress()

nf_hook_egress() in include/linux/netfilter_netdev.h then returns before any
egress rule is evaluated:

	if (skb->nf_skip_egress)
		return skb;

This looks reachable in three cases:

- All fragments go through act_ct at tc ingress and the datagram is forwarded
  to a device with a netfilter egress chain. Only the first fragment is
  filtered, and no mix of hooks is needed.

- Fragments 1 and 2 are queued by act_ct at tc ingress and fragment 3
  completes the datagram in the PRE_ROUTING defrag hook. Fragment 2 still
  skips the egress hook.

- The second fragment is queued at tc ingress and the first fragment
  completes the datagram in PRE_ROUTING. Here head == skb, so this new code
  does not run, and the second fragment still skips the egress hook.

The commit message says:

    Fragments that stay on the frag_list keep the values they were queued
    with.

but it doesn't mention that the egress bypass remains for those fragments.
tc_depth is left stale on them in the same way, as neither the metadata copy
helpers nor __dev_queue_xmit() reset it.

Would it make sense to normalize these fields on every fragment in
inet_frag_reasm_finish(), or to set them from the head in the ip and ip6
fraglist prepare helpers?

> +#endif
> +		skb->tc_depth = fp->tc_depth;

[Severity: Medium]
This isn't a bug introduced by this patch, but should redirected,
from_ingress and skb_iif be restored from fp here as well? skb_morph() in
inet_frag_reasm_prepare() also takes these from the first fragment, and
redirected and from_ingress are set by tc too.

For example, with act_ct using the same zone in both places:

eth1 tc ingress
  act_ct queues the first fragment, redirected = 0

eth0 tc ingress
  mirred redirects the last fragment to ifb0
    redirected = 1, from_ingress = 1, skb_iif = eth0

ifb0 clsact egress
  act_ct completes the datagram
    skb_morph() sets redirected back to 0

Would ifb_xmit() in drivers/net/ifb.c then drop the whole datagram?

	if (!skb->redirected || !skb->skb_iif) {
		dev_kfree_skb(skb);

The direction can also be wrong. If the first fragment was redirected to ifb0
from eth0 ingress and the completing one from eth1 egress, ifb_ri_tasklet()
looks up eth0 from skb_iif and sees from_ingress set. It then passes the
datagram to netif_receive_skb() instead of transmitting it on eth1.

A stale redirected bit can also affect generic XDP. If the first fragment was
queued with redirected = 1 at the tc ingress of a mirred target, and the
PRE_ROUTING defrag hook completes the datagram, the bit is set again after
skb_reset_redirect() has already run.

A later netif_receive_generic_xdp(), for example on a veth peer, would then
return XDP_PASS without running the program:

	if (skb_is_redirected(skb))
		return XDP_PASS;

[Severity: Medium]
This is a pre-existing issue, but does queue_mapping need the same treatment?
__copy_skb_header() in net/core/skbuff.c copies it explicitly, so skb_morph()
in inet_frag_reasm_prepare() replaces the completing skb's value with that of
the first fragment:

	new->queue_mapping = old->queue_mapping;

Consider a clsact egress filter that runs skbedit queue_mapping N followed by
ct zone Z. For the completing fragment, tcf_skbedit_act() in
net/sched/act_skbedit.c sets the per-CPU flag and the mapping together:

	if (skb_at_tc_egress(skb))
		netdev_xmit_skip_txqueue(true);
	skb_set_queue_mapping(skb, tcf_skbedit_hash(params, skb));

act_ct then completes the datagram and the morph discards N, while the
per-CPU skip flag stays set. __dev_queue_xmit() goes on to trust the mapping
of the first fragment:

	if (netdev_xmit_skip_txqueue(skip_txq))
		txq = netdev_tx_queue_mapping(dev, skb);

If the first fragment was queued at tc ingress, isn't that value a recorded
RX queue rather than a TX queue choice?

Something similar can happen when act_ct completes a datagram in the RED mark
qevent. red_enqueue() in net/sched/sch_red.c passes the reassembled skb to
the child qdisc with the first fragment's queue_mapping, after the TX queue
was already selected. This only has an effect if the qdisc is not bound to a
single TX queue.

The value is capped before use, so there is no out-of-bounds access, but can
the packet be sent on an unintended TX queue in both cases?

>  		rb_replace_node(&head->rbnode, &skb->rbnode,
>  				&q->rb_fragments);
>  		consume_skb(head);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226055012.2343-1-z2ad0nam%40gmail.com
