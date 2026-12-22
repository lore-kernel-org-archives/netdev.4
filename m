Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983574;
	b=hBkVNlU+UdcH8GYrlkMtLrBRGVXn/WoZ4cGRnE/oeVgiwb7Fc4vo0xxlJ1ErjUeRfHsi
	 QIk3Yf0sIjPbweZcRgsA04mdNipSAJNOctQK6VVZcvGlqhy3Se9pMagFM7mWe9REEQTo3
	 9e9XaEPXzd8d5yNQYh5+FGgUYd91nbC1FQoQBiTkwqLcDWJytSP6NEp7qPl634etQVTO0
	 KsAslxIhrDFJMDlyjr0xWpEBLGH6QAdG7WKPkdfb2AjQGGkobJRv+J3mcz+MMFq6wDYkw
	 dg0NLc67WJIBwZzCtCxWcN0bLDeKchrHF2IW/UE4LLj0kNgTiJ8vFlw4EWvZTBHHzLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983574;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IyL5Run+pL6mP/fz22jtQjZYaHOfYGSbTmy+oDia8GA=;
	b=ljmuBjFQUIjPdb7qPIazMpBuqt1v/Gx2zr4JCFUGGXgRrw3MZssqRQmjM/CGxAk499Hd
	 v0Feo/+Ei2VrZiuxQyi6KeuZ5ZKSYyuRFlTLHpkiowpOMAi/qnVH1NMpe2ybLFfGT1WIH
	 MmhZo2cmDa69y+YqCrEiTlxY00nmIrwWavbdcwJ2t8JWRNxKTY+5uNA7fHKw+ZmKAQnTt
	 /OQYAC3MwD5WhJCj9uTA38KXxtX/8TAJprP8rGpOXJ9j3k/K/h2qERtBhgX+VAYyhy+JL
	 NSUiFqqcTh8z2mEY6Bh6zSzpbObdKlRdmmCYfk0Y9mytEmFLPZvXPJOg2uBezMNnq+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYN8JC+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75185606A33B
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYN8JC+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA1EB1F000D9;
	Tue, 22 Dec 2026 23:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983574;
	bh=IyL5Run+pL6mP/fz22jtQjZYaHOfYGSbTmy+oDia8GA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MYN8JC+St7R1hsJCL4DDHKlJS1SpcUGh+z1QX5hF2qVwmZlUZfGR7o9ntDWJ0+EN9
	 A7H9n4RUoKy2xiMF+5JiTqyllvKpMULpqCQ3cDo9K7R3dliFt5OIfW6zsQJh8IWAI4
	 Hl8wQJi8v+glsChxs5KDTawI7fEjWJbJWG9Iy55ousI3XZ9/3fXBdTuwezvUN9rpW1
	 mq3v2U+dxEOODMUwc6atFMW/No/PcGWBf1VcIBH249aBUlQm6azt+fMUO2iRhWhMRX
	 Qkp0ksiOCl6riz9S9OZpc4PcSgq4NaNznHAqbkIy+fcWgQ4ZvjKBkOTfHRLvF1H82C
	 yP52khKh8RFdA==
Subject:
 Re: [PATCH net] vxlan: fix NULL vn6_sock dereference in igmp join/leave
From: netdev-bot+sashiko@kernel.org
To: dust.li@linux.alibaba.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org
Date: Tue, 22 Dec 2026 23:52:53 +0000
Message-ID: <179798357315.179043.7248547327376470249@kernel.org>
In-Reply-To: <20261218115225.320275-1-dust.li@linux.alibaba.com>
References: <20261218115225.320275-1-dust.li@linux.alibaba.com>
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

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says that adding a VNI with an IPv6 remote
  to a running device now "fails cleanly".
- [Medium] In vxlan_multicast_join_vnigrp()
  (drivers/net/vxlan/vxlan_multicast.c:192-228), if the first multicast…
- [Medium] The patch adds a new -EAFNOSUPPORT failure to
  vxlan_igmp_join(), and vxlan_multicast_join() does not undo the…

--

vxlan: fix NULL vn6_sock dereference in igmp join/leave

This adds NULL checks for vxlan->vn6_sock in vxlan_igmp_join() and
vxlan_igmp_leave(). On a kernel booted with ipv6.disable=1, a
collect-metadata device with IPv6 multicast groups now fails the join with
-EAFNOSUPPORT instead of dereferencing a NULL socket. In that case the
leave does nothing.

> diff --git a/drivers/net/vxlan/vxlan_multicast.c b/drivers/net/vxlan/vxlan_multicast.c
> index a5ef6f66f00d4..79f8431a1aeb7 100644
> --- a/drivers/net/vxlan/vxlan_multicast.c
> +++ b/drivers/net/vxlan/vxlan_multicast.c
> @@ -38,6 +38,9 @@ int vxlan_igmp_join(struct vxlan_dev *vxlan, const union vxlan_addr *rip,
>  	} else {
>  		struct vxlan_sock *sock6 = rtnl_dereference(vxlan->vn6_sock);
>
> +		if (!sock6)
> +			return -EAFNOSUPPORT;
> +

[Severity: Medium]
The commit message says the join now fails so that "bringing the device
up (or adding a VNI with an IPv6 remote to a running device) fails
cleanly". Does the vnifilter add path actually fail cleanly?

In vxlan_vni_add(), the new vninode is already in vg->vni_hash and
vg->vni_list, and hooked to the sockets, before vxlan_vni_update_group()
runs:

drivers/net/vxlan/vxlan_vnifilter.c:vxlan_vni_add() {
    ...
	err = rhashtable_lookup_insert_fast(&vg->vni_hash,
    ...
	__vxlan_vni_add_list(vxlan, vg, vninode);

	if (vxlan->dev->flags & IFF_UP)
		vxlan_vs_add_del_vninode(vxlan, vninode, false);

	err = vxlan_vni_update_group(vxlan, vninode, group, true, &changed,
				     extack);

	vxlan_vnifilter_notify(vxlan, vninode, RTM_NEWTUNNEL);

	return err;
}

vxlan_vni_update_group() creates the default FDB entry and copies the
group into vninode->remote_ip before it reaches the join:

	ret = vxlan_update_default_fdb_entry(vxlan, vninode->vni,
    ...
	if (group) {
		memcpy(&vninode->remote_ip, group, sizeof(vninode->remote_ip));
    ...
		if (vxlan_addr_multicast(&vninode->remote_ip)) {
			ret = vxlan_igmp_join(vxlan, &vninode->remote_ip, 0);
			if (ret == -EADDRINUSE)
				ret = 0;
			if (ret)
				goto out;

Nothing is undone at the out: label, and vxlan_vni_add_del() passes the
error straight back to userspace. Userspace gets -EAFNOSUPPORT, but the
VNI stays installed, its FDB entry exists, and RTM_NEWTUNNEL has already
been sent.

The update path for an existing VNI (vxlan_vni_update() ->
vxlan_vni_update_group() with create == false) seems to have the same
problem. By the time the join fails, the FDB entry has been rewritten,
remote_ip has been overwritten, and the old group may already have been
left through vxlan_igmp_leave().

After that, every later "ip link set up" goes through vxlan_open() ->
vxlan_multicast_join() -> vxlan_multicast_join_vnigrp() and fails with
-EAFNOSUPPORT until someone deletes the VNI. No extack message points
at the cause.

The missing rollback in these paths is older than this patch. Should the
commit message be changed, or should the add and update paths unwind on
this error?

[Severity: Medium]
Can the new error make vxlan_multicast_join_vnigrp() leave groups that
another device joined on a shared vn4_sock?

If the first multicast VNI in vg->vni_list has an IPv6 remote, the join
fails here while vgood is still NULL:

drivers/net/vxlan/vxlan_multicast.c:vxlan_multicast_join_vnigrp() {
    ...
		ret = vxlan_igmp_join(vxlan, &v->remote_ip, 0);
		if (ret == -EADDRINUSE)
			ret = 0;
		if (ret)
			goto out;
		vgood = v;
	}
out:
	if (ret) {
		list_for_each_entry_safe(v, tmp, &vg->vni_list, vlist) {
			...
			vxlan_igmp_leave(vxlan, &v->remote_ip, 0);
			if (v == vgood)
				break;
		}
	}
    ...
}

With vgood == NULL, the rollback loop never breaks. It calls
vxlan_igmp_leave() on every multicast VNI group in the list, including
IPv4 groups after the failing VNI that this device never joined. It also
never checks vxlan_group_used().

For example, take an ipv6.disable=1 host. Device A is down and has VNI
100 with group ff07::1 and VNI 200 with group 239.1.1.2 dev veth0.
Device B shares vn4_sock (same dstport and lower device), is up, and has
joined 239.1.1.2. Then "ip link set A up" runs:

vxlan_open()
  vxlan_multicast_join()
    vxlan_multicast_join_vnigrp()
      vxlan_igmp_join(VNI 100)   -> -EAFNOSUPPORT
      rollback:
        vxlan_igmp_leave(VNI 200) -> ip_mc_leave_group() on shared sock4

Membership is per socket and keyed on (group, ifindex). Wouldn't this
remove the membership device B joined, so that B silently stops
receiving BUM traffic for 239.1.1.2?

There is a related case. If a join returned -EADDRINUSE because another
device had already joined that group on the shared socket, the group
still counts as vgood and is also left during rollback.

This rollback logic is older than the patch and other join errors could
already reach it. The new -EAFNOSUPPORT return makes it reachable
deterministically, from configuration alone.

[Severity: Medium]
Does vxlan_multicast_join() leave the default group membership behind
when the vnigrp path hits this new error?

drivers/net/vxlan/vxlan_multicast.c:vxlan_multicast_join() {
    ...
	if (vxlan_addr_multicast(&cfg->remote_ip)) {
		ret = vxlan_igmp_join(vxlan, &cfg->remote_ip,
				      cfg->remote_ifindex);
		if (ret == -EADDRINUSE)
			ret = 0;
		if (ret)
			return ret;
	}

	if (cfg->flags & VXLAN_F_VNIFILTER)
		return vxlan_multicast_join_vnigrp(vxlan, cfg);
    ...
}

Take a metadata vnifilter device on an ipv6.disable=1 host, with an IPv4
default group (say 239.1.1.1 dev veth0) and a VNI with group ff07::1.
The default group is joined on vn4_sock. Then
vxlan_multicast_join_vnigrp() returns -EAFNOSUPPORT, and nothing calls
vxlan_igmp_leave() for cfg->remote_ip.

On failure, vxlan_open() only calls vxlan_sock_release():

	ret = vxlan_multicast_join(vxlan);
	if (ret) {
		vxlan_sock_release(vxlan);
		return ret;
	}

and __vxlan_sock_release_prep() closes the socket only when the refcount
reaches zero:

	if (!refcount_dec_and_test(&vs->refcnt))
		return false;

If vn4_sock is shared with another running vxlan device on the same
port, the ip_mc_socklist entry and the IGMP membership for 239.1.1.1
stay on the shared socket. This device never became IFF_UP, so
vxlan_multicast_leave() never runs for it.

Is the default group membership meant to stay on the shared socket after
the failed open? The missing unwind is older than this patch for other
vnigrp join errors, but this patch makes it reachable deterministically.

>  		sk = sock6->sk;
>  		lock_sock(sk);
>  		ret = ipv6_sock_mc_join(sk, ifindex, &ip->sin6.sin6_addr);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218115225.320275-1-dust.li%40linux.alibaba.com
