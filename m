Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356783;
	b=5U/dR6fvOxwrd2S+mChKYsTfvoKJDfdDrOOb72KhwIjPlGP2go+Z05lUamqxIvnInUij
	 s8aC+b+DYoJvVIzHaiBezcOqkScw3ElwjbC9W9iiL/wruVm9JCo487S4O62ptFNuR7eOm
	 cEr3eioMKXWSvoeIpO6bk32Zh8kWORkeJSVW2qxsJycLLdG4nJs0CE0pqSZGuyf6q15C1
	 Qkn5O8TONrEkgo+59BT/381b3zlERsTepXZ9eGwkZdaovOsvGWDPcu6tBbWvuiFJ613Jj
	 4nQse9iPu4xF0YySL6JBEw0Y7TAAvz7WyjtpgDuwux7atQbcw5y5tjahsX6J0QvS09w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356783;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vQyOYA1ejo6dmtB7xnlU+zzQLIy+G+magDPQtCBtr1I=;
	b=ca0Fp1a5OCUTx26FdbPTviLpDwFZXmTQs6rENhrqw9gLvQgwPYToQ4G6FHI9UYvUV9JA
	 ok4859jyQnMcQ60q0TC+jGczA8d0NTQjvF5G1uZMdvjaZmjr4zNX9IgJu56esiPKe/wEb
	 TsIXcz8EeT54VLQDrGsKCgIOlr+fTOp1z2apH7cYjUbzjVXCZSF+sabCTszBFspOL/mfi
	 yRlrPAkO1UZ1JWFqgex9IulXcnBHoQ7SN+fYHFJZ7tfDQpWTO6XVgFM9O8DpgWWtfiZfv
	 BRFnBfCHR8Qiazb39BMWf+sfKxbrzCDPAZMm1ZkLGifxhn1LTR6Ck//r8MIBOKB7rYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BT8ldWbI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D354606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BT8ldWbI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAA271F000D9;
	Sun, 27 Dec 2026 07:33:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798356783;
	bh=vQyOYA1ejo6dmtB7xnlU+zzQLIy+G+magDPQtCBtr1I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BT8ldWbI3cgQMiVmvCMtvPmuZUK14SPDRZm7zTyweOJ/+Yszy8cIwbIWQnVy2VYFX
	 XoSm11LmvA7Ce0fKEH38ql4MBvfqZwoOXamgchVPpv3UA2oj59Cs66kYpCDi72pQKX
	 rFnVLgWmq+4mWJ7LCyx6EYzGGKWd4wmaymxvlz+1k2qk5DGqPozxd6PiJq1thlD4qy
	 5kep1ktNJMbrCEo1Mi0tWO1MgdSRpNLBZiiUBBtKJq09gkwsVjCezyBA0fSBAlzCly
	 410euQ2QxhU4EAUJ/mYKFffBp/R31cmnZQXmOLd4cT5NzTYBKx+MJiAo5ld8IOBMOA
	 VfpjBa5j/NDng==
Subject: Re: [PATCH net 1/2] net: arp: let broadcast replies to our requests
 confirm reachability
From: netdev-bot+sashiko@kernel.org
To: michele.dionisio@gmail.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org
Date: Sun, 27 Dec 2026 07:33:02 +0000
Message-ID: <179835678220.179043.5561526470899926072@kernel.org>
In-Reply-To: <20261223065811.94575-2-michele.dionisio@gmail.com>
References: <20261223065811.94575-2-michele.dionisio@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 3 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In arp_process() (net/ipv4/arp.c), a broadcast ARP reply whose
  sender hardware address differs from the cached one can now confirm…
- [Medium] The commit message says the change 'does not make cache
  poisoning easier: whoever can send us a broadcast reply with our…
- [Low] The commit message says 'the hardware address is enough to tell
  that the request was sent from this device', and the comment above…
- [Low] The commit message describes a user-visible failure in
  arp_process() (net/ipv4/arp.c).
- [Low] The new comments in net/ipv4/arp.c overstate what the code
  establishes.

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but arp_process()
  (net/ipv4/arp.c) reads n->updated and computes 'override' without…

--

net: arp: let broadcast replies to our requests confirm reachability

This commit lets an ARP reply received as link-layer broadcast set the
neighbour entry to NUD_REACHABLE when its target hardware address matches
the address of the receiving device. Previously every broadcast reply only
set NUD_STALE, so peers that broadcast their replies as described in RFC 3927
section 2.5 were never confirmed by ARP.

> A Linux host talking to one of them never gets a confirmation
> from ARP: the entry goes STALE -> DELAY -> PROBE, the unicast probes are
> answered with broadcast replies that are ignored in PROBE state (an
> update to STALE with an unchanged lladdr keeps the current state), and
> the entry ends up FAILED and is resolved again.

[Severity: Low]
This isn't a code bug, but is this change meant as a fix or as an
improvement? The text describes a user-visible failure, with the entry
repeatedly reaching NUD_FAILED in neigh_timer_handler(), but there is no
Fixes: tag.

Documentation/process/maintainer-netdev.rst says that for fixes the Fixes:
tag is required, regardless of the tree.

The skb->pkt_type != PACKET_HOST condition in arp_process()
(net/ipv4/arp.c) dates from the initial git import, so a fix would carry:

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

If this is an improvement that should not be backported, could the commit
message say so?

[ ... ]

> This does not make cache poisoning easier: whoever can send us a
> broadcast reply with our hardware address as target can already send us
> the same reply as unicast.

[Severity: Medium]
Does this hold on 802.11? An associated station that has the shared group key
can forge group-addressed frames that appear to come from the AP, but it
can't forge pairwise-encrypted unicast frames to another station. With client
isolation, it can't get a unicast reply to the victim through the AP either.

ip_rcv_finish_core() in net/ipv4/ip_input.c already refers to this case:

	 * this is 802.11 protecting against cross-station spoofing (the
	 * so-called "hole-196" attack) so do it for both.

The DROP_UNICAST_IN_L2_MULTICAST check there doesn't cover arp_process().

Suppose such a station broadcasts a reply with sip set to the gateway, sha
set to any MAC and tha set to the victim's MAC, and the entry was last
updated more than LOCKTIME ago.

Before this patch, arp_process() in net/ipv4/arp.c replaced the lladdr but
set NUD_STALE, so the new address had to pass a unicast probe after its next
use. With the patch, can the same single frame replace the lladdr and also
set NUD_REACHABLE?

Repeating the frame would also refresh neigh->confirmed and move the entry
out of NUD_PROBE, so can the failed probes that used to clear the bad entry
be held off indefinitely?

Would one of these work?

  - don't let a broadcast reply both change the lladdr and assert
    NUD_REACHABLE
  - require the entry to be in NUD_INCOMPLETE or NUD_PROBE
  - limit the check to link-local sender addresses

If the behaviour stays as it is, could this paragraph be corrected?

> diff --git a/net/ipv4/arp.c b/net/ipv4/arp.c
> index 3bc8db6ccd68e..26f6c2b3b7f3e 100644
> --- a/net/ipv4/arp.c
> +++ b/net/ipv4/arp.c
> @@ -698,6 +698,22 @@ static bool arp_is_garp(struct net *net, struct net_device *dev,
>  	return is_garp;
>  }
>  
> +/*
> + * An ARP reply received as link-layer broadcast may answer the request of
> + * another host, so it does not show that the sender receives our packets.
> + * It does when its target hardware address, copied from the sender
> + * hardware address of the request, is the address of this device: then it
> + * answers a request sent from here.  RFC 3927 section 2.5 requires such
> + * replies to be broadcast for link-local addresses.
> + */

[Severity: Low]
Is "then it answers a request sent from here" stronger than what
arp_bcast_reply_for_dev() in net/ipv4/arp.c establishes? The helper checks
for PACKET_BROADCAST and compares tha with dev->dev_addr, but nothing checks
that a request was sent.

An unsolicited broadcast reply carrying our MAC as target also ends up as
NUD_REACHABLE, either on an existing entry or on one just created through the
arp_accept() path in arp_process().

The new comment in arp_process() has the same wording ("answers a request
sent from this device"). Could both comments describe the address match as
the criterion for treating the reply as a confirmation, rather than as proof
that a request was sent?

> +static bool arp_bcast_reply_for_dev(const struct net_device *dev,
> +				    const struct sk_buff *skb,
> +				    const unsigned char *tha)
> +{
> +	return skb->pkt_type == PACKET_BROADCAST && tha &&
> +	       !memcmp(tha, dev->dev_addr, dev->addr_len);

[Severity: Low]
Can this memcmp() in arp_bcast_reply_for_dev() (net/ipv4/arp.c) identify the
requesting device when several devices share one MAC address, as with ipvlan
in L2 mode? The commit message says:

  the hardware address is enough to tell that the request was sent from
  this device

In drivers/net/ipvlan/ipvlan_main.c, ipvlan_link_new() gives every slave the
address of the physical device:

	eth_hw_addr_set(dev, phy_dev->dev_addr);

An external broadcast ARP reply is then cloned to every slave that is up, in
drivers/net/ipvlan/ipvlan_core.c:ipvlan_process_multicast():

	nskb->pkt_type = pkt_type;
	nskb->dev = ipvlan->dev;

The master gets its own copy because ipvlan_handle_mode_l2() returns
RX_HANDLER_PASS.

So the helper returns true on the master and on all of those slaves,
whichever one sent the request. Any of them that already has an entry for the
sender IP would move it to NUD_REACHABLE, possibly in another network
namespace.

A unicast ARP reply behaves differently here, since ipvlan_handle_mode_l3()
uses ipvlan_addr_lookup() to select only the slave that owns the target IP.

The practical effect looks small, as the slaves share the same MAC and
uplink. Could the claim be qualified for shared-MAC devices, or the check
narrowed?

> +}
> +
>  /*
>   *	Process an arp request.
>   */
> @@ -935,11 +951,13 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
>  				      NEIGH_VAR(n->parms, LOCKTIME)) ||
>  			   is_garp;

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but can
the override decision in arp_process() (net/ipv4/arp.c) be stale by the time
it is used?

n->updated is read here without neigh->lock. __neigh_update() in
net/core/neighbour.c takes the lock later and doesn't recheck LOCKTIME.

If two CPUs process replies with different sender hardware addresses for the
same neighbour:

CPU0                                 CPU1
arp_process()                        arp_process()
  override = true                      override = true
  neigh_update()
    installs address A
    neigh->updated = jiffies
                                       neigh_update()
                                         installs address B

Would the second reply then win, despite the "use the FIRST one" rule in the
comment above this calculation?

>  
> -		/* Broadcast replies and request packets
> -		   do not assert neighbour reachability.
> +		/* Broadcast replies and request packets do not assert
> +		 * neighbour reachability, unless the broadcast reply
> +		 * answers a request sent from this device.
>  		 */
>  		if (arp->ar_op != htons(ARPOP_REPLY) ||
> -		    skb->pkt_type != PACKET_HOST)
> +		    (skb->pkt_type != PACKET_HOST &&
> +		     !arp_bcast_reply_for_dev(dev, skb, tha)))
>  			state = NUD_STALE;
>  		neigh_update(n, sha, state,
>  			     override ? NEIGH_UPDATE_F_OVERRIDE : 0, 0);

[Severity: Medium]
Can a broadcast reply from one address now confirm a different, cached
address? This looks possible in arp_process() (net/ipv4/arp.c) when sha
differs from the cached lladdr, tha matches dev->dev_addr, and the entry was
updated within LOCKTIME, so override is false.

arp_process() then passes NUD_REACHABLE without NEIGH_UPDATE_F_OVERRIDE, and
__neigh_update() in net/core/neighbour.c refreshes the timestamp before it
rejects the new address:

	if (new & NUD_CONNECTED)
		neigh->confirmed = jiffies;
	...
		if (lladdr != neigh->ha && !(flags & NEIGH_UPDATE_F_OVERRIDE)) {
			...
			} else
				goto out;

For an entry with cached address A, the sequence would be:

  __neigh_event_send()
    NUD_STALE -> NUD_DELAY, neigh->updated = jiffies

  non-gratuitous broadcast reply from address B within LOCKTIME
    arp_process()
      neigh_update(NUD_REACHABLE, no override)
        neigh->confirmed = jiffies, address B rejected

  neigh_timer_handler()
    now <= neigh->confirmed + DELAY_PROBE_TIME
    NUD_DELAY -> NUD_REACHABLE, still with address A

The unicast probe is skipped, and traffic keeps going to address A for
another reachable_time even though the reply came from address B.

The reply would have to be unsolicited, delayed, or meant for another device
with the same MAC, since no request is normally outstanding in NUD_DELAY.

The ordering in __neigh_update() is older and already affects unicast
replies. Before this patch, though, a broadcast reply passed NUD_STALE and
left neigh->confirmed alone.

Should a broadcast reply assert NUD_REACHABLE only when sha matches the
cached address or override is set?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223065811.94575-1-michele.dionisio%40gmail.com
