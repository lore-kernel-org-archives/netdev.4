Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585502;
	b=EMSUOwENa79UsoQGicWYn2HNqSbOZMtFJWpJ28ZWcPURaaJsG6ldPGHwB0WsU9svxvBP
	 g7ABMUsQdJcZxmprmWM6oUWzgZJh+RKfQmgHP0S2+t4QK1YDDLHfD1aNMI1G86P4KXb0y
	 rBVDi2h4WGe/AF7w5W78+1vGSy9fvFYUf14L2O2djH3EjxWMNtLGR04ozydGqlrlI2k3P
	 LE51pbVNTplQo9mTYCQge/U1q5jEfHCzLN5LWCVpRhtQhilB4ODefDjONHFgqKZu0p87S
	 V8Rhn+aVi09myligpWzUY8HvnuiNMRTbwl9B21fjqTVkihbBNpMGDtjKIshEcgZmgBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585502;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=E+Hu7ecou065+7/3aHcBVTN3VWLF4vk0H2OOI0Y+G2Q=;
	b=AdqNgD/k3zdmsMle1sf5OJBee83fIVzYd6qq5YWrcXdtnSwrHK4KMV6Ds3edGZbuZ1du
	 nr4tZPjhU5n3TO6HzZplVVVEH4t4tZVtK8NUWoWvixGnNvSrCNboEmSGmVrbpL4S9Bu/e
	 U87HaHb9bclZ8Bcq91AO0+3QnBdGv3wrwpw8uixNyJa0AnOD7vWTlkq1Z3pK7envLk/sU
	 7JU+U17/CdJcaeMGedxTTtJpQbhNSuyU4MvMj9GhSu97Shx84dTm/vWSRMg9GcUrisgpa
	 QhaeZg+Gk+2x9WUVXfvIT2AhaabEh3CPlaJ2s3RQoh2TKT91BPCyrSH5GhM/lc+aZLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONS9U1d3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955AB606A689
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 23:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONS9U1d3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F6E1F000DC;
	Tue, 29 Dec 2026 23:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798585502;
	bh=E+Hu7ecou065+7/3aHcBVTN3VWLF4vk0H2OOI0Y+G2Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ONS9U1d3CXvFJJJAePFWZGBoFtroVfuztIoSxStCSc+j6MjKeOAVHaoQCTfDYXyQ0
	 OXVsxzFAo9qC9637iDuqd5K6qsA8tk9zMov6UpkCCVCNWhkSbPpPdEPZTmIYMT6VeE
	 lSYJ2TWkYYYEM0Zc/aYm7xX9fPJRffQoaCB3P6L0554CAu/dlrL7IEgPKvOpzZGMuz
	 cAXRINtd+TDLI1b/ElOjS6Vw5y7n7JTa13xSUSeoadMCVIn1PmaFSFBkoCY5ieLCWr
	 W8AjWOOdmV0ILFcvLlBVATaqtrDl8dx/Ztql218idE2rtrfT2eXuhNL18XwT4yxsy1
	 8hdmnbS9BLJlA==
Subject: Re: [PATCH net 2/3] net: dsa: mv88e6xxx: only let user ports reach
 their own CPU port
From: netdev-bot+sashiko@kernel.org
To: rosenp@gmail.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 vivien.didelot@gmail.com, tobias@waldekranz.com, netdev@vger.kernel.org
Date: Tue, 29 Dec 2026 23:05:01 +0000
Message-ID: <179858550137.2435140.14761150576662914923@kernel.org>
In-Reply-To: <20261225225030.435296-3-rosenp@gmail.com>
References: <20261225225030.435296-3-rosenp@gmail.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mv88e6xxx_port_vlan() in drivers/net/dsa/mv88e6xxx/chip.c
  restricts the CPU port only when dev == ds->index, so only the in-chip…
- [Medium] In mv88e6xxx_port_vlan() (drivers/net/dsa/mv88e6xxx/chip.c),
  the dsa_port_bridge_same(dp, other_dp) alternative is evaluated…
- [Low] The first comment added to mv88e6xxx_port_vlan() in
  drivers/net/dsa/mv88e6xxx/chip.c says 'Other ports use the switch's…

--

net: dsa: mv88e6xxx: only let user ports reach their own CPU port

This commit limits the port based VLAN map of a local user port to the CPU
port it is assigned to, so that flooded frames are no longer delivered to the
user netdev once per conduit. Standalone local user ports also use their
assigned CPU port instead of the switch wide upstream port. Frames from other
switches and from DSA links can still reach every local CPU port.

> diff --git a/drivers/net/dsa/mv88e6xxx/chip.c b/drivers/net/dsa/mv88e6xxx/chip.c
> index d7c6457231141..2a6ada147c80e 100644
> --- a/drivers/net/dsa/mv88e6xxx/chip.c
> +++ b/drivers/net/dsa/mv88e6xxx/chip.c

[ ... ]

> @@ -1568,18 +1570,30 @@ static u16 mv88e6xxx_port_vlan(struct mv88e6xxx_chip *chip, int dev, int port)
>  
>  	pvlan = 0;
>  
> +	/* A local user port only reaches the CPU port it is assigned to.
> +	 * Other ports use the switch's upstream port.
> +	 */

[Severity: Low]
This isn't a runtime bug, but is the second sentence of this comment in
mv88e6xxx_port_vlan() accurate for bridged ports?

When local_user is false, upstream_port is only used by the standalone
return:

	if (!dsa_port_bridge_dev_get(dp))
		return BIT(upstream_port);

For bridged ports on other switches and for the virtual bridge device, the
loop ignores upstream_port and adds every local CPU port. The second new
comment says the same: "Frames from other ports can egress any local CPU
port."

Could the first comment say that the switch's upstream port only applies to
standalone ports on other switches?

> +	local_user = dev == ds->index && dsa_port_is_user(dp);
> +	if (local_user)
> +		upstream_port = dsa_upstream_port(ds, dp->index);
> +	else
> +		upstream_port = dsa_switch_upstream_port(ds);
> +

[ ... ]

>  	dsa_switch_for_each_port(other_dp, ds)
> -		if (other_dp->type == DSA_PORT_TYPE_CPU ||
> +		if ((dsa_port_is_cpu(other_dp) &&
> +		     (!local_user || other_dp->index == upstream_port)) ||

[Severity: Medium]
Can flooded frames from a bridged user port on another switch still be
delivered to its netdev more than once?

For such a port dev != ds->index, so local_user is false in
mv88e6xxx_port_vlan() and this condition accepts every local CPU port. That
mask is then written to the cross-chip Port VLAN Table (PVT):

mv88e6xxx_crosschip_bridge_join()
  mv88e6xxx_pvt_map(chip, sw_index, port)
    mv88e6xxx_port_vlan(chip, dev, port)

In a multi-switch tree with PVT support and two or more CPU ports whose
conduits are up, a broadcast, multicast or unknown unicast frame from the
remote port is then flooded to all CPU ports of the receiving switch.

On receive, dsa_rcv_ll() in net/dsa/tag_dsa.c calls dsa_conduit_find_user(),
which looks up the netdev from the source device and port alone:

	list_for_each_entry(dp, &dst->ports, list)
		if (dp->ds->index == device && dp->index == port &&
		    dp->type == DSA_PORT_TYPE_USER)
			return dp->user;

so every copy ends up on the same user netdev.

The same seems to happen when each switch has its own CPU port. The frame
leaves through the ingress switch's CPU port, and also crosses the DSA link,
where the other switch's PVT entry lets it out of that switch's CPU port.

The commit message says that frames from other switches keep reaching every
local CPU port, but it doesn't mention that the duplicates remain there.

For a physical remote user port, could the PVT entry include a local CPU port
only if it is that port's dp->cpu_dp?

>  		    other_dp->type == DSA_PORT_TYPE_DSA ||
>  		    dsa_port_bridge_same(dp, other_dp))

[Severity: Medium]
Could this dsa_port_bridge_same() test in mv88e6xxx_port_vlan() put an
unassigned CPU port back into the map of a local bridged user port?

It is evaluated independently of the new CPU port check, and a CPU port can
have dp->bridge set. This comes from reading the code and was not run on
hardware, but consider a hash-mode bond or team that is already a port of
br0, alongside a user port assigned to the first CPU port.

If the conduit of a second CPU port, with no user ports assigned to it, is
then enslaved to that bond:

dsa_conduit_lag_setup()
  dsa_port_lag_join(cpu_dp)
    dsa_port_bridge_join(cpu_dp, br0)
      dsa_port_bridge_create()        sets cpu_dp->bridge
      DSA_NOTIFIER_BRIDGE_JOIN
        mv88e6xxx_bridge_map()
          mv88e6xxx_port_vlan_map()   user port map gains the second CPU port

With an ordinary Ethernet conduit such as mvneta,
switchdev_bridge_port_offload() then fails and the enslave is rejected.
However, the rollback in dsa_port_bridge_join() notifies the driver before
dp->bridge is cleared:

net/dsa/port.c:dsa_port_bridge_join() {
    ...
out_rollback_unbridge:
	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
out_rollback:
	dsa_port_bridge_destroy(dp, br);
	return err;
}

mv88e6xxx_port_bridge_leave() therefore recomputes the same map, still with
the second CPU port in it, and nothing remaps the user port afterwards.

Once the second conduit is brought up again, wouldn't flooded frames reach
the user netdev twice until a later bridge join or leave remaps the port?

Would it make sense to handle CPU ports separately, so that bridge membership
can't override the upstream_port comparison?

>  			pvlan |= BIT(other_dp->index);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225225030.435296-1-rosenp%40gmail.com
