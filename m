Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798387148;
	b=nqaC/XsaPkN/ffYeu9aidOXBP2xYiSG8qLMLK2PB1mFaTLNfEF8GDcZQFxY1N5RVZeZW
	 x6PZ7VXC0lOhJmnTa9qQwB8PP7GbjtZ59LOD5IW6RImZH+52NY+28SKlbDuBC8TI8DwCm
	 bufTPskYZOZFeWk6xDnVweawEaOU4jXhrewMJZmVuQImlPXQ5STNCaCH3XUmQlTZfxC52
	 OLOVhk1bvKujrGbTZZo2VXEl2W9V5nzYmUURVessOW/UndbTSy60DMi/6V8YK1kyDz6XO
	 JXypXJUv0CtfEqI8rSIUuXPzHl7PPnOAOak57gALZZ+fW9b+GvR+PVMJTa91m8wpt6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798387148;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5N3yGavHklG2FX2JSwKxW0tPNE/vDPV/D3FfVAT4PCM=;
	b=xTC8t1sDijU/3RkMC2+1/ZOX2M+hg+iubxe4wAr2HaEZLBvh3jgq2MrRvCZd6OCBmGVb
	 UPwKcYlayJ8Ja6DqAiYsbvEbA5H1n02YOP6IOhc/q0AVS+R9pn2jbFD/BSletsGTLvO7/
	 586hc0EObtuJHLGGXhEfBPJ0zmrinNsxWwL0Z7F2QDwYC9rw0YnX1GnetQEawM9v0ojWp
	 s4bH/qART5J3HdqtmmOeq4ib4DD9K8y2WxcUqrRqWWwQy+7Gg3R+bT2JBDThg68uXOm3F
	 TSq03cUAtGJ45wUhApwfB56t8GksMJVRuxh802sydU6ng9KySAWHkdZSdVGk5t3h6NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTAJ73Jo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C18606A31A;
	Sun, 27 Dec 2026 15:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTAJ73Jo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A473C1F000D9;
	Sun, 27 Dec 2026 15:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798387148;
	bh=5N3yGavHklG2FX2JSwKxW0tPNE/vDPV/D3FfVAT4PCM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FTAJ73Jo4BBtUnneKeuvoXh3ed6Vd2PjVThVKmILPI+NPMgJp1YwpQj/e+pdsvbKs
	 7NXK4oElW6UcOQRartUfUpqPT+Aonx2G432UyRbn+s29OAlfztzbweg+VONS0VaXrK
	 2o6iqAmuIjqRJPz3VIclA9f+59dQBHdgB9SoeN+cdQRD3FPUULMy+3I0AWjVvwe1UA
	 NE6oimLhJmyGnunADzh4P52+Fly8BueGOUWq8R5u3OsYW7IWo/HiAAGY/i1nzCda5L
	 I+9T/70j88lXeMcsjAElFCsHDl4OmuMWB5yBbq0E3jaWDSWd4Fw+mDL1GVUl6kYTaU
	 jrbTnQ51gEpcg==
Subject: Re: [PATCH net v2] xfrm: ipcomp: clear SKBFL_MANAGED_FRAG_REFS after
 trimming skb
From: netdev-bot+sashiko@kernel.org
To: pointerliu@126.com
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, ipsec@lists.linux.dev,
 netdev@vger.kernel.org
Date: Sun, 27 Dec 2026 15:59:07 +0000
Message-ID: <179838714720.179043.13824931848088259788@kernel.org>
In-Reply-To: <20261223154912.1027400-1-pointerliu@126.com>
References: <20261223154912.1027400-1-pointerliu@126.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] xfrm: ipcomp_post_acomp() skips skb_zcopy_clear() after
  trimming skb

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the same
  SKBFL_MANAGED_FRAG_REFS page leak exists in IPTFS output aggregation.
- [Low] This problem wasn't introduced by this patch, but
  ipcomp_input_done2() in net/xfrm/xfrm_ipcomp.c (line 108) checks the…

--

xfrm: ipcomp: clear SKBFL_MANAGED_FRAG_REFS after trimming skb

This commit clears SKBFL_MANAGED_FRAG_REFS in ipcomp_post_acomp() once the
original fragments have been trimmed. Without this, skb_release_data() skips
the unref of the newly attached compression output pages and leaks them.

> diff --git a/net/xfrm/xfrm_ipcomp.c b/net/xfrm/xfrm_ipcomp.c
> index c2cc88c8c360f..3ebd6aacb4c79 100644
> --- a/net/xfrm/xfrm_ipcomp.c
> +++ b/net/xfrm/xfrm_ipcomp.c
> @@ -63,6 +63,7 @@ static int ipcomp_post_acomp(struct sk_buff *skb, int err, int hlen)
>  	dlen = req->dlen;
>  
>  	pskb_trim_unique(skb, 0);
> +	skb_shinfo(skb)->flags &= ~SKBFL_MANAGED_FRAG_REFS;

[Severity: Medium]
This stops the page leak, but should ipcomp_post_acomp() drop all of the
zerocopy state here rather than only SKBFL_MANAGED_FRAG_REFS?

After pskb_trim_unique(skb, 0) none of the original fragments remain,
and frags[] is refilled only with private pages from dsg. The ubuf_info
in destructor_arg stays attached though, along with
SKBFL_ZEROCOPY_ENABLE, SKBFL_SHARED_FRAG and, where set,
SKBFL_PURE_ZEROCOPY and SKBFL_DONT_ORPHAN. ___pskb_trim() does not clear
any of these, so it is up to the caller.

The leftover state predates this patch and doesn't look like it can leak
or corrupt memory, but it has some visible effects.

When the compressed skb is freed, skb_release_data() calls
skb_zcopy_clear(skb, true), so data that was not sent from the user
pages is reported as a zerocopy success. io_tx_ubuf_complete() then sets
nd->zc_used instead of nd->zc_copied, and IORING_NOTIF_USAGE_ZC_COPIED
is never reported. MSG_ZEROCOPY senders similarly miss
SO_EE_CODE_ZEROCOPY_COPIED.

This also differs from the skb->len > PAGE_SIZE path in
ipcomp_setup_req(), where linearizing goes through __pskb_pull_tail()
and ends up in skb_zcopy_clear(skb, false).

The user buffers also stay pinned until TX completion even though
nothing in the skb refers to them any more.

Finally, the stale flags cause needless copies of the private pages.
skb_orphan_frags_rx() in deliver_skb() and dev_queue_xmit_nit() will
call skb_copy_ubufs(), and skb_checksum_help() will call
__skb_linearize() because of SKBFL_SHARED_FRAG.

Would it work to replace the open-coded flag clear with this?

	skb_zcopy_clear(skb, false);

That completes the uarg as copied and clears SKBFL_ALL_ZEROCOPY, which
includes SKBFL_MANAGED_FRAG_REFS. It would need to stay after the trim,
since skb_frag_unref() relies on the managed flag to avoid dropping
references the skb does not own.

skb_zcopy_clear() does nothing when there is no uarg, so
SKBFL_SHARED_FRAG on MSG_SPLICE_PAGES or sendfile() skbs would still be
left set. Should that flag be cleared explicitly here as well?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
the same kind of SKBFL_MANAGED_FRAG_REFS page leak happen in IPTFS output
aggregation?

In net/xfrm/xfrm_iptfs.c, iptfs_output_queued() only checks the destination
skb for a frag_list and for being cloned or shared:

	if (shi->frag_list || skb_cloned(skb) || skb_shared(skb))
		share_ok = false;

The skb_zcopy() test is applied to the source skb2 only, so a head skb with
managed frags can still become the aggregation target.

If the first dequeued packet is an io_uring SEND_ZC fixed-buffer skb with
SKBFL_MANAGED_FRAG_REFS set, iptfs_consume_frags() then adds frags that own
their page references to an array whose existing entries do not:

net/xfrm/xfrm_iptfs.c:iptfs_consume_frags() {
	...
		iptfs_skb_head_to_frag(from, &toi->frags[toi->nr_frags]);
		skb_frag_ref(to, toi->nr_frags++);
	...
	memcpy(&toi->frags[toi->nr_frags], fromi->frags,
	       sizeof(fromi->frags[0]) * fromi->nr_frags);
	...
}

There is no skb_zcopy_downgrade_managed(to) call before this.

It looks like the appended page references can then leak in two ways.

If the skb is freed while still managed, skb_release_data() skips the unref
of every frag:

		bool skip_unref = shinfo->flags & SKBFL_MANAGED_FRAG_REFS;

		skb_zcopy_clear(skb, true);
		if (skip_unref)
			goto free_head;

If esp6_output_head() or pskb_expand_head() downgrades the skb first,
__skb_zcopy_downgrade_managed() takes another reference on every frag,
including the appended ones that already own one:

	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++)
		skb_frag_ref(skb, i);

Only one reference per frag is dropped later.

This looks reachable with IPv6 UDP SEND_ZC over an IPTFS SA, since
__ip6_append_data() enables msg_ubuf zerocopy when the device has
NETIF_F_SG and csummode is CHECKSUM_PARTIAL. The socket would also need
UDP_NO_CHECK6_TX, so that iptfs_first_skb() skips skb_checksum_help() and
the managed frags are kept.

The packet must also fit in the IPTFS mtu, and the next queued packet must
fit in the remaining space and pass the share_ok checks. This comes from
reading the code and has not been reproduced.

Would a separate patch make sense here, either calling
skb_zcopy_downgrade_managed() on the destination before appending frags, or
clearing share_ok when the destination skb is zerocopy?

>  	__skb_put(skb, hlen);
>  
>  	/* Only update truesize on input. */

[Severity: Low]
This isn't a bug introduced by this patch, but is the sizeof operand correct
in ipcomp_input_done2(), which calls ipcomp_post_acomp() on the input path?

net/xfrm/xfrm_ipcomp.c:ipcomp_input_done2() {
	...
	return ipcomp_post_acomp(skb, err, 0) ?:
	       skb->len < (plen + sizeof(ip_comp_hdr)) ? -EINVAL :
	       ipch->nexthdr;
}

Without the struct keyword, ip_comp_hdr resolves to the inline accessor
function in include/net/ipcomp.h rather than the 4-byte header struct. GNU C
evaluates sizeof on a function as 1, so the threshold becomes plen + 1
instead of plen + 4.

An inbound IPComp packet whose payload decompresses to between plen + 1 and
plen + 3 bytes would then be accepted instead of rejected with -EINVAL.

Before eb2953d26971 ("xfrm: ipcomp: Use crypto_acomp interface") the check
used the struct:

	if (dlen < (plen + sizeof(struct ip_comp_hdr)))
		return -EINVAL;

Should this be sizeof(*ipch) or sizeof(struct ip_comp_hdr)?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223154912.1027400-1-pointerliu%40126.com
