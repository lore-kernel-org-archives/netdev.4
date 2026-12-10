Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869716;
	b=lX48bwIQp22fYrkQfPsrGzWnJ+WpUsMhkihKOoDTkQKVpAWdO5VUEqbzmemMpxwjxSpM
	 9+CfJVjWPc18xWzI6yzn/jHNXWkrh1ybWJ+E3hWuqd9VMfdero5XfCDc6i2CjjLxNAynh
	 WouOOAT+twVMWISkM48LWQ6P8WEzG5NVWMSH33iYuu3GEoe4nx9zkz2RcY7EfTacodVmp
	 QKsUQ17Q7P2A6okHXSj5w/mtv9i1ckNV2zLyNmol7uoUgxPslVLt32dUnC9Or1dT8CX82
	 gi3JJ19+xBRjQ5R+/bt7ZO65OTHbAlVhV0CE+L2e/7iOdofgwknwuXRqmVCzzFnr25A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869716;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=966zKulb2+KxUfiQWXvH77dlH+Yf8+fIpGUNCF50pt0=;
	b=U0BBh+Wx+gn9VECpJK2uhG/nrzynevWwUNuIVWx1Zsf/L2wVB1Mrq4t7AL5BDnuUjZRm
	 kyQ3TLSSbohvk27g2A7MfHUaxcdSe0eQ2ypwQNLddAAp8N1nTMA22tg4r21ty0zgO574t
	 ETdB93BllQJ0SqVtBKZrcx3LJ/EDeExKo8rEFKUYR7jzXg8GRuybBWgaTAc06IFofzJoi
	 BrylCRMT/GUj0Q2L/XvMGokmDlzbjO8TLRPzugzLbfmUycyv81J0Wk85BYVkyJfTH8s/6
	 IjbZKQViH9xwXJ5tKzWGFTMXjlFZhT804mCbksoJv2hVKWtLzuQSG3crBIoz1IOHvqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODD0nOUW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C160F606A339
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODD0nOUW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FE481F00A10;
	Thu, 10 Dec 2026 02:28:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869716;
	bh=966zKulb2+KxUfiQWXvH77dlH+Yf8+fIpGUNCF50pt0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ODD0nOUWdLu25cEy+qgwyk4qyI/l/RlxFxlJDIfTHxcXFjHsy+f1V0wuxCkn2LvHG
	 L4e2SsBh8gG0+05OliOKvcB5Die0yCkOO5MsTBJmpbBp/YKVikFnkxSyrZvIH9J8PQ
	 +/kGAfspvWmMZb4iZatYCR5PbpMqBFJUs4QIF4g1DdqmqtM24i9pY7Ubclk6JLiLC+
	 b7YxfFopiFVXV/koW6R1ufzij7zl4yAy2Qs/GESZ8qPn5EtDwgTvxW0/xj82tHnrYm
	 0pZggGSMncbUf3X/J/dZW7aOy2jj2E9YYkXYpBKvZh/HLaNAlO3m2/oSTQvE4vAHm2
	 XPwFDZtp1TIXg==
Subject: Re: [PATCH net] openvswitch: unlink GSO segments before freeing them
From: netdev-bot+sashiko@kernel.org
To: ljp1205831794@gmail.com
Cc: aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, steffen.klassert@secunet.com,
 netdev@vger.kernel.org, dev@openvswitch.org, jiapenglin@tencent.com,
 corvus@tencent.com
Date: Thu, 10 Dec 2026 02:28:35 +0000
Message-ID: <179686971511.3148.17326825099949116690@kernel.org>
In-Reply-To: <20261208022724.7530-1-ljp1205831794@gmail.com>
References: <20261208022724.7530-1-ljp1205831794@gmail.com>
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

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch stops the use-after-free, but every OVS action that
  runs after the userspace action now silently loses all segments except…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the same
  assumption in queue_gso_packets() (that the original skb survives…

--

openvswitch: unlink GSO segments before freeing them

The patch clears the ->next link on each segment in the release loop of
queue_gso_packets() before freeing it. For fraglist GSO,
skb_segment_list() returns the original head linked to its segments. The
unpatched loop left the surviving head pointing at freed segments, and a
later output action then walked that list.

> diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
> index b2a0b09fd4a56..bcff6ac0f2f5e 100644
> --- a/net/openvswitch/datapath.c
> +++ b/net/openvswitch/datapath.c
> @@ -403,6 +403,7 @@ static int queue_gso_packets(struct datapath *dp, struct sk_buff *skb,
>  
>  	/* Free all of the segments. */
>  	skb_list_walk_safe(segs, skb, nskb) {
> +		skb_mark_not_on_list(skb);
>  		if (err)
>  			kfree_skb(skb);
>  		else

[Severity: High]
This stops the use-after-free. Does the original skb still carry the
whole packet once this loop has run, though?

For fraglist GSO, __skb_gso_segment() reaches skb_segment_list() through
__udp_gso_segment()->__udp_gso_segment_list(). That function turns the
caller's skb into the first segment in place:

net/core/skbuff.c:skb_segment_list() {
    ...
	skb_shinfo(skb)->frag_list = NULL;
    ...
	skb->data_len = skb->data_len - delta_len;
	skb->len = skb->len - delta_len;

	skb_gso_reset(skb);
    ...
	skb_get(skb);

	return skb;
}

The UDP length and IP header of the head are also rewritten for a single
segment by udp_set_len_short() and __udpv4_gso_segment_list_csum().

do_execute_actions() keeps using the same skb after the upcall and
ignores the return value:

net/openvswitch/actions.c:do_execute_actions() {
    ...
		case OVS_ACTION_ATTR_USERSPACE:
			output_userspace(dp, skb, key, a, attr,
						     len, OVS_CB(skb)->cutlen);
			OVS_CB(skb)->cutlen = U32_MAX;
    ...
}

With this patch the head is unlinked, and segments 2..N are freed. Those
segments hold the rest of the original payload.

Would a later OVS_ACTION_ATTR_OUTPUT then forward a non-GSO packet that
holds only the first segment's payload? The rest would be dropped with
no counter or error.

The test result in the commit message seems to show this:

    the patched kernel delivered all 17 segment
    upcalls and two output heads without a KASAN report.

Only two output heads went out for 17 segments. Before fraglist GSO,
skb_segment() left the original skb intact, so the output action sent
the full packet.

The other caller, validate_xmit_skb(), consumes the original on success,
frees it on error, and never reuses it:

net/core/dev.c:validate_xmit_skb() {
    ...
		segs = __skb_gso_segment(skb, features, true, max_segs);
		if (IS_ERR(segs)) {
			goto out_kfree_skb;
		} else if (segs) {
			consume_skb(skb);
			skb = segs;
		}
    ...
}

Should queue_gso_packets() keep the original intact instead? It could
segment a clone or copy, or avoid in-place fraglist segmentation on this
path. That would replace the approach in this patch rather than extend
it.

The commit message also says the original head is "left detached for
later actions". Should it say that the head has been cut down to the
first segment?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. The
same assumption also fails on the error path at the top of
queue_gso_packets(), and this patch leaves that path unchanged:

net/openvswitch/datapath.c:queue_gso_packets() {
    ...
	segs = __skb_gso_segment(skb, NETIF_F_SG, false, 0);
	if (IS_ERR(segs))
		return PTR_ERR(segs);
    ...
}

skb_segment_list() clears frag_list before its per-member loop. A
GFP_ATOMIC operation can fail inside that loop: skb_clone() of a shared
member, skb_unclone(), skb_cow_head() or __skb_linearize(). In that case
it frees the members and returns an error:

err_linearize:
	kfree_skb_list(skb->next);
	skb->next = NULL;
	return ERR_PTR(-ENOMEM);

The head's len and data_len are only adjusted after the loop. gso_size
and gso_type (SKB_GSO_FRAGLIST | SKB_GSO_UDP_L4) stay set.

The skb now has data_len covering freed data and frag_list set to NULL.
do_execute_actions() still runs later actions on it.

A second segmentation attempt can come from another userspace action. It
can also come from output to a device without NETIF_F_GSO_FRAGLIST,
through validate_xmit_skb(). Can __udp_gso_segment() then dereference a
NULL frag_list here?

net/ipv4/udp_offload.c:__udp_gso_segment() {
    ...
		if (skb_gso_fraglist_ok(gso_skb, features, sizeof(*uh),
					is_ipv6 ? htons(ETH_P_IPV6) :
						  htons(ETH_P_IP)) &&
		    ip_hdr(skb_shinfo(gso_skb)->frag_list)->version == (is_ipv6 ? 6 : 4))
    ...
}

skb_gso_fraglist_ok() only checks fields that skb_segment_list() left
unchanged, so it passes again, just as it did the first time.

Now suppose the output device does advertise GSO_FRAGLIST, as veth does.
skb_gso_ok() would return true because frag_list is NULL. The skb would
then be sent with data_len > 0 and no data behind it. Could that later
hit BUG() in __pskb_pull_tail() or skb_copy_bits()?

Segmenting a clone instead of the live skb, as suggested above, would
also close this path.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208022724.7530-1-ljp1205831794%40gmail.com
