Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107928;
	b=D6tEHJ/ju/D1qLQckTYEbDmHAIum0U7E4yw7huR5C8fr9cUZUvZB7UGA6C1xK3x4kSb0
	 t4WIZSZwvvGV094sZ0l3Olgq5q3rizqdhR5xij68vYrkVFwILtH3NsvnonTyZoN0A/TwY
	 RlcxNd9DTJPYR+m+FInD+Z3loH9OzGDoujMUOJLWz2/PdnKGkMT+0nTQiafCqWwkmwhph
	 SlqdkZx3etser6wy4IFM19YLZcxEV1rBPJV5jgO8UEohMN0lo7QBl+BKq1MtOeCY38uV6
	 N/wA5H3JssyVvAsfF69TMQ9dBKBW1G9c7Dr6X74JEqD8sbFj84GDP2vUobWD7XTNxYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107928;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BtfWyPtzvNnI+SDs3PY0GQxZbbegh5Rvnr3W5CyV+W8=;
	b=OOd02BkyxxbsdfOZYzwYxTpdq+C3wbZf/2meEl71mInuuEs2w5oIz+UXQJp3kVdoLNxO
	 qzSm7JhI1mmYJl4547OB0pE1zWupGTJh1A9Tt+SAhlZp5+z/nEiXuwmm4pc8lQTtHkOB6
	 OzrL1WWJ1eKf8Z8fnFnyH+vFRWsV3yYbH0SOqyZTe7OXljoFUUNMMKX6V80i7YJKhu3/p
	 dajpB4TQIQCbno/YiCsRTtE+ycN8tem0cwlfxquxrH/STGTGhTr2yJTCVlI7EjEXVflDB
	 Z4x/fyFVvdFVbcz8cx4mvnyxaP6s5CIEiYBsMsceDFt6g38uQXDlqP6sMui2GXBYoeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxM1C7JP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CA1606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 10:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxM1C7JP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 085971F000D9;
	Thu, 24 Dec 2026 10:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798107928;
	bh=BtfWyPtzvNnI+SDs3PY0GQxZbbegh5Rvnr3W5CyV+W8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IxM1C7JPYEEaTKc7USKcPeJ3t6u6vRn6TgLXGnlDPxCE6FuH+OdiaDO5rgg6D9TkM
	 ZSg0jrZi4mrwFzqTrOKYLd82jbxYlrqXSSzfHTeqJGqxF19MHZReItsOEmJ+zMPOHh
	 7f5F/6O7Q5JbgTuhAKKVFlJ9zTYW6e9eUx5Z4LWWdtaDkFXwGKdS5GlI4QjyuCD32q
	 x6dsHvTkp5GUgi2pyY/g6mFUVy3NUuajMo/7W+1aUB/pkyieevDUNRrCDK9ib4bx/p
	 ySczHyOTATRIj+4VLqv3yKamKYuGMQZdrD5nfNyWT1s1hL6kVz7R83K2IFn5PV6QUa
	 AGv6QKuDdwRnQ==
Subject: Re: [PATCH net v3 1/3] net/sched: act_ct: restore tc_at_ingress and
 nf_skip_egress after defrag
From: netdev-bot+sashiko@kernel.org
To: z2ad0nam@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, aconole@ovn.org, echaudron@ovn.org, i.maximets@ovn.org,
 netdev@vger.kernel.org, dev@openvswitch.org, marcelo.leitner@gmail.com,
 paulb@nvidia.com, yossiku@nvidia.com, zdi-disclosures@trendmicro.com,
 aconole@redhat.com, echaudro@redhat.com
Date: Thu, 24 Dec 2026 10:25:26 +0000
Message-ID: <179810792653.179043.4102981057409315689@kernel.org>
In-Reply-To: <20261221222319.9125-2-z2ad0nam@gmail.com>
References: <20261221222319.9125-2-z2ad0nam@gmail.com>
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

- [High] The series fixes stale tc_at_ingress / nf_skip_egress / tc_depth
  only when act_ct (this patch) or OVS (commit "net: openvswitch:…

--

net/sched: act_ct: restore tc_at_ingress and nf_skip_egress after defrag

This patch saves skb->tc_at_ingress, skb->nf_skip_egress and skb->tc_depth
in tcf_ct_handle_fragments() before calling nf_ct_handle_fragments(). It
restores them afterwards, together with the tc control block. Without
this, a non-first fragment that completes a datagram inherits these
fields from the queued head through skb_morph().

> diff --git a/net/sched/act_ct.c b/net/sched/act_ct.c
> index 7602733d7f6b3..dfe4a94eaa968 100644
> --- a/net/sched/act_ct.c
> +++ b/net/sched/act_ct.c

[ ... ]

> @@ -873,12 +875,18 @@ static int tcf_ct_handle_fragments(struct net *net, struct sk_buff *skb,
>  		return 0;
>  
>  	cb = *tc_skb_cb(skb);
> +	at_ingress = skb_at_tc_ingress(skb);
> +	skip_egress = skb->nf_skip_egress;
> +	tc_depth = skb->tc_depth;
>  	err = nf_ct_handle_fragments(net, skb, zone, family, &proto, &cb.mru);
>  	if (err)
>  		return err;
>  
>  	*defrag = true;
>  	*tc_skb_cb(skb) = cb;
> +	skb->tc_at_ingress = at_ingress;
> +	skb->nf_skip_egress = skip_egress;
> +	skb->tc_depth = tc_depth;

[Severity: High]
This restore only runs when act_ct is the one that completes the datagram.
What happens when act_ct queues the first fragment and the netfilter
PRE_ROUTING defrag hook completes it?

Both use the same defrag user, so they share the reassembly queue:

net/ipv4/netfilter/nf_defrag_ipv4.c:nf_ct_defrag_user() {
    ...
	if (hooknum == NF_INET_PRE_ROUTING)
		return IP_DEFRAG_CONNTRACK_IN + zone_id;
    ...
}

The IPv6 hook does the same with IP6_DEFRAG_CONNTRACK_IN + zone_id.

If act_ct on clsact ingress steals the first fragment (-EINPROGRESS),
that fragment was queued just after this in __netif_receive_skb_core():

	nf_skip_egress(skb, true);
	skb = sch_handle_ingress(skb, &pt_prev, &ret, orig_dev,
				 &another);

So the queued head has nf_skip_egress=1 and tc_at_ingress=1.

A later fragment of the same datagram may not go through act_ct. For
example, a flower filter on L4 ports only matches the first fragment, or
the later fragment arrives on another device. That fragment reaches
PRE_ROUTING and completes the datagram there:

ipv4_conntrack_defrag()
  ip_defrag()
    ip_frag_reasm()
      inet_frag_reasm_prepare()
        skb_morph(skb, head)

skb_morph() copies the headers group from the act_ct-queued head,
nf_skip_egress included. Afterwards, ip_frag_reasm() only puts back
skb->dev:

	skb->dev = dev;

When the reassembled packet is forwarded, __dev_queue_xmit() clears
tc_at_ingress. However, nf_hook_egress() then returns early:

#ifdef CONFIG_NETFILTER_SKIP_EGRESS
	if (skb->nf_skip_egress)
		return skb;
#endif

Would the nftables netdev egress chain of the output device then be
skipped for this packet?

The next patch in the series describes this symptom ("A first fragment
queued by act_ct also leaves nf_skip_egress set, so dev_queue_xmit()
skips the netfilter egress hook of the output port"). It also names the
PRE_ROUTING defrag hook as a user of the same queue. However, the series
only restores the flags in the act_ct and OVS callers of
nf_ct_handle_fragments(). A restore in those callers can't cover the
case where netfilter completes the datagram.

Would it work better to have act_ct not leave per-hook state on the
fragments it queues? Another option is for the reassembly core to put
back the completing skb's tc_at_ingress, nf_skip_egress and tc_depth
after skb_morph(), the same way it already keeps that skb's dev.

>  
>  	return 0;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221222319.9125-1-z2ad0nam%40gmail.com
