Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422859;
	b=2+RBeVOrEQI70qS3L3TQaU6eIIuYIEFijMdfS47gZZalGMY/ALgQoWe+t0dq1+zWWMq0
	 MkVfZhZEhJRp+z8PNE/NvoYuYWV4Zt87CTIfq7GcT/PXjfB6BHnE9TXOrrIksbdxY8XC2
	 JeiDpKMsC+UqJOlmdMi0VtHfpJN5SYe+t2FIDsOiX006uJwxQcZ5JrNgNrwV/j1XI4ig5
	 /zYdtnnB8+8pYKLXCoGJzCMMNqhtmqWbwzMOsIaV90wGcTdkOu9jm6lkK64+Rr4XTmFAC
	 Hql///l62lobZDcOmqIf53mnNiN4O3ehuwleTpZNphNG2r4iSn3fdrB7yQmFHRbzqIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422859;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BE6aAShQYiK+c0s8vs1Kg2yU6w3u+GO1WI8ncCkP8nk=;
	b=L0qv/tHvO3Nr30olM6tSTazpeADTu188rQUwCsmeezbkoEog3EfX6NP9R5SkjWIBpI+o
	 zlwL7ihdeHi3Nul2mKLqR50jyXM4fvnoMVCYHPLBIev2FNMyRsJP3rCda9qy8+cHq6VXe
	 /Mmqa7QiSRet1QSE7z6sX8nqOxbgkZKwxy8vw3l0cHtL2QJwsCQTj1XvILWGMvna0I6Q/
	 1UY3hI5orybv3qydJrLZBgGIde+Ph0K99WiLkCf69vN9WGX7oHIfSP9BDp0JYqkfTjyPI
	 j0FZDt3Z2uKp9WoI5G0GTCQMsWK5aKT8KJOHz/j0LBM2INZevfOK3f3xdcRQINWWFJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKE4g4mb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3607606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKE4g4mb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF8271F00936;
	Wed, 16 Dec 2026 12:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422859;
	bh=BE6aAShQYiK+c0s8vs1Kg2yU6w3u+GO1WI8ncCkP8nk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UKE4g4mbwt6bFoT/6r1hEbyO6JdC60cJwMcgbL87pQKMolZAC+uKIB1vbIV666usp
	 FrxFK/aUrPe2PYwgCeFamI5Sip7HKSgttqHkZweU8h2KzlJ5K3UHEbVqq+zpNlizkV
	 ZdaMqifZt6fWndCU8AnmMMOjOWS7bIHfgm47ofi9zT15FIpezKx09Mlyzz/MVzFFOJ
	 V+YYWhVMemULxMKUiWi1NESLlVLEpQARTq++9V/RpLtgbTMy/so0ATkAco/tEUrtj9
	 ANvfE5+stSRq+gdCdjIarJTUPYN0XvrxFFMXUs7fi1yIaEMsDSFs0hyOi1vy0g++97
	 keo2xZhnhkqLg==
Subject:
 Re: [PATCH net] net: dsa: qca8k: do not keep a stale PVID as port default VID
From: netdev-bot+sashiko@kernel.org
To: anhnh.4work@gmail.com
Cc: ansuelsmth@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 f.fainelli@gmail.com, noodles@earth.li, netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 12:07:38 +0000
Message-ID: <179742285833.3136.2028456935353499752@kernel.org>
In-Reply-To: <20261213-kbug-l1965-v1-1-7fe3b3884257@gmail.com>
References: <20261213-kbug-l1965-v1-1-7fe3b3884257@gmail.com>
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

- [Medium] A non-PVID add of the current PVID VID now clears the PVID in
  qca8k_port_vlan_add() (drivers/net/dsa/qca/qca8k-common.c), and…
- [Medium] net: dsa: qca8k: stale port_pvid on error in
  qca8k_port_vlan_del()
- [Low] Speculative: the patch uses default VID 0 to mean "no PVID" and
  relies on the commit-message claim that "VID 0 is never in the VLAN…

--

net: dsa: qca8k: do not keep a stale PVID as port default VID

This patch tracks the PVID of each port in priv->port_pvid[]. The PVID is
programmed into the default VID registers only while VLAN filtering is
enabled. When a port has no PVID, default VID 0 is used, and
QCA8K_PORT_VID_DEF is kept when filtering is off.

> diff --git a/drivers/net/dsa/qca/qca8k-common.c b/drivers/net/dsa/qca/qca8k-common.c
> index ab978cc8367f7..f567b246c4497 100644
> --- a/drivers/net/dsa/qca/qca8k-common.c
> +++ b/drivers/net/dsa/qca/qca8k-common.c

[ ... ]

> @@ -1014,19 +1064,13 @@ int qca8k_port_vlan_add(struct dsa_switch *ds, int port,
>  		return ret;
>  	}
>  
> -	if (pvid) {
> -		ret = qca8k_rmw(priv, QCA8K_EGRESS_VLAN(port),
> -				QCA8K_EGREES_VLAN_PORT_MASK(port),
> -				QCA8K_EGREES_VLAN_PORT(port, vlan->vid));
> -		if (ret)
> -			return ret;
> +	if (pvid)
> +		return qca8k_port_set_pvid(ds, port, vlan->vid);
>  
> -		ret = qca8k_write(priv, QCA8K_REG_PORT_VLAN_CTRL0(port),
> -				  QCA8K_PORT_VLAN_CVID(vlan->vid) |
> -				  QCA8K_PORT_VLAN_SVID(vlan->vid));
> -	}
> +	if (vlan->vid && priv->port_pvid[port] == vlan->vid)
> +		return qca8k_port_set_pvid(ds, port, 0);

[Severity: Medium]
Can this clear the PVID on adds that are not bridge PVID flag removals?

Any add of the current PVID VID without BRIDGE_VLAN_INFO_PVID is treated
here as "PVID removed", and vlan->changed is not checked. 8021q uppers
also come through this path. dsa_user_vlan_rx_add_vid() always sends:

net/dsa/user.c:dsa_user_vlan_rx_add_vid() {
    ...
		/* This API only allows programming tagged, non-PVID VIDs */
		.flags = 0,
    ...
}

and changed is false.

dsa_user_check_8021q_upper() and dsa_port_can_apply_vlan_filtering()
reject an 8021q VID only when br_vlan_get_info() finds it on the bridge
master. A VID that is configured only on the bridge port is therefore
allowed. For example, on a VLAN aware bridge:

  bridge vlan add dev lan1 vid 100 pvid untagged
  ip link add link lan1 name lan1.100 type vlan id 100

The second command follows this path:

vlan_vid_add()
  dsa_user_vlan_rx_add_vid()
    dsa_port_vlan_add()
      dsa_port_do_vlan_add()
        qca8k_port_vlan_add()   /* flags = 0 */

Because port_pvid[lan1] == 100, qca8k_port_set_pvid(ds, port, 0) writes
default VID 0 into PORT_VLAN_CTRL0 and EGRESS_VLAN. The bridge still
reports 100 as the PVID of lan1.

In SECURE mode, would untagged ingress on lan1 then stop being classified
into VLAN 100?

The same thing seems to happen if the upper already exists when
vlan_filtering is turned on. dsa_port_vlan_filtering() first calls
qca8k_port_vlan_filtering(), which programs port_pvid. After that,
dsa_user_manage_vlan_filtering(true) replays the 8021q VIDs through
dsa_user_restore_vlan()->dsa_user_vlan_rx_add_vid(), and that resets
the PVID to 0 straight away.

Real bridge PVID flag removals come through nbp_vlan_add()->
br_switchdev_port_vlan_add() with changed set to true. Could vlan->changed
be used here to tell these two cases apart?

Before this patch, this configuration already had wrong egress tagging,
but ingress into the PVID still worked.

>  
> -	return ret;
> +	return 0;
>  }
>  
>  int qca8k_port_vlan_del(struct dsa_switch *ds, int port,
> @@ -1036,8 +1080,13 @@ int qca8k_port_vlan_del(struct dsa_switch *ds, int port,
>  	int ret;
>  
>  	ret = qca8k_vlan_del(priv, port, vlan->vid);

[Severity: Low]
This may be speculative. Does the delete path keep to the commit
message's statement that "VID 0 is never in the VLAN table"?

qca8k_vlan_add() skips VID 0:

drivers/net/dsa/qca/qca8k-common.c:qca8k_vlan_add() {
    ...
	if (vid == 0)
		return 0;
    ...
}

qca8k_vlan_del() has no matching check, and VID 0 deletes do reach it.
On NETDEV_DOWN, 8021q's vlan_vid0_del() calls
vlan_vid_del(dev, ETH_P_8021Q, 0). Also, dsa_user_manage_vlan_filtering(false)
runs dsa_user_clear_vlan() over a vid_list that includes VID 0. Both
paths end up here:

dsa_user_vlan_rx_kill_vid()
  dsa_port_vlan_del()
    qca8k_port_vlan_del()
      qca8k_vlan_del(priv, port, 0)

qca8k_vlan_del() then does a VTU READ for VID 0 and marks this port as
NOT. Unless every port reads as NOT, it writes VTU_FUNC0 back and issues
a VTU LOAD for VID 0.

If the hardware leaves VALID and stale membership in VTU_FUNC0 after a
READ miss, could this install a valid VID 0 entry? In SECURE mode, a port
whose default VID is now 0 would then accept untagged frames into VID 0.

This depends on how the VTU behaves on a READ miss. qca8k_vlan_add() uses
the same READ-modify-LOAD sequence for new VIDs, so it may be fine on real
hardware.

Would adding the same "if (vid == 0) return 0;" early return to
qca8k_vlan_del() make the code enforce this, rather than rely on how the
hardware behaves?

> -	if (ret)
> +	if (ret) {
>  		dev_err(priv->dev, "Failed to delete VLAN from port %d (%d)", port, ret);
> +		return ret;
> +	}
> +
> +	if (vlan->vid && priv->port_pvid[port] == vlan->vid)
> +		ret = qca8k_port_set_pvid(ds, port, 0);
>  
>  	return ret;
>  }

[Severity: Medium]
Can a failure here leave priv->port_pvid[port] wrong for good?

If qca8k_port_set_default_vid() fails, qca8k_port_set_pvid() returns
before it updates priv->port_pvid[port]. The deleted VID then stays
recorded as the PVID of this port.

By this point qca8k_vlan_del() has already removed the port from the
VTU entry, or purged the entry. On the bridge side, __vlan_del() only
emits a br_warn() when __vlan_vid_del() fails, and frees the VLAN
anyway. So port_vlan_del() will not be called again for this VID.
qca8k_port_bridge_leave() does not reset port_pvid[] either.

The next time qca8k_port_set_vlan_filtering() enables filtering on
this port, it reads the stale port_pvid[port] and writes the deleted
VID back into EGRESS_VLAN and PORT_VLAN_CTRL0. That can happen after
toggling vlan_filtering, or after joining another VLAN aware bridge
without a PVID.

There is also a partial update case. If the EGRESS_VLAN rmw succeeds
and the PORT_VLAN_CTRL0 write then fails, the two default VID
registers are left disagreeing (0 in one, the deleted VID in the
other).

The VLAN is gone from both the bridge and the VTU whatever happens
here. Would it be better to clear port_pvid[port] in the delete path
even when the register write fails? Later filtering changes would then
at least program a consistent value.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-kbug-l1965-v1-1-7fe3b3884257%40gmail.com
