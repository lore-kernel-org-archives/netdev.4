Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728199;
	b=DGvmnsOX5F/sU5Y85mx/P7TSXqC3G4sahkhCKHUFEJH85M2Lsjyz0vBs/933+vTJAIDJ
	 WvEo4o5vfOc+1qj1eHRP89p80DRPOiQI9yLPgEqO4ZeDeOYNH/HFsQlNuUg31bQ1YCbiQ
	 pDFHlkQCTZxnfrjPhEalSzU8nCG/Cun68NCxf5S+lAognm6psl7pkdVqZyy5e/Lu3l8K2
	 MxG4dIjCsKbD8l1HWJJ/r17V4AEDDvdRn8e+/1jmib0FB+otZ7AA82ZA8Tvls9p+Kpu7u
	 CAZuubrf6j/qbjIh8AqsSvutdmB0TcnZu/oRGKS5erDTHB3nv1x6g7imuk8Qe0rfi6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728199;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ze/GaTzU2TmulHDCzR53exLb44KxwPkom6eHVLOrxo0=;
	b=iKb2ImC9m9Y+Rd9XSoHKCUiKSPao8ZvwGCda9+gsEM5vVsHgvP/51mRubZnbkIwbTthe
	 WxdyREXOq3H26BreEh+sL7eMZHAE/mmYKk6A5SkPS3EsjQGUFunF1lZffPJxk/5PRzT2Z
	 Lag/4ZywuWw3cuB8u35mre0JSLc2adBGr51j52B5l+l5jSXIOFHBDRXvdy43eJq0sTzYe
	 9h20jInhiHlTdUrcTqIInCHdx6EQIzVjoxy7S2JiDKkwZAFzZ53zZfyi+MDu3nusQ/9TZ
	 vPmi8r70SXPQUgq484hebvkWvudf+cBid6VzAb8JzB5tkvj7Qf1fi+oaBBYSHpfopGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jK6yEwl5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD92606A33E
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jK6yEwl5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDAB71F00AED;
	Sun, 20 Dec 2026 00:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728199;
	bh=ze/GaTzU2TmulHDCzR53exLb44KxwPkom6eHVLOrxo0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jK6yEwl532jpCp8UMNlsfioVzCNX/Jgbqv98x47liJpKhM6NvTaAWcj833l5OqARS
	 P7OdnyfCd3k8qUv9ZBgXQfBk3GXfh5mmqvRMjW6RkpBp8NBRt8kjIUqmLJ3a2hvJZd
	 sMKJuVSlNwJ39nLQM03xijG4ut29juz4tidsDuBNqxvPKf2kMfCdzfUUVYTwvSY/Bm
	 56ME3mj6IknHNDwSU0YTomQqIU3c8REAURRFEnCB/cMjMkk94sB0GojBpGvh9WTPEb
	 mM4mQE3be9WrIZm9j+ChZex1FIKXyY6ic46CUEiW6s8X6pfOgVaQs9ZAgzxpp5p6dC
	 6er4NVNdMi57Q==
Subject: Re: [net-next PATCH v2] vlan: netlink: Reject unsupported NIC changes
From: netdev-bot+sashiko@kernel.org
To: phil@nwl.cc
Cc: pabeni@redhat.com, netdev@vger.kernel.org, hangbin.liu@linux.dev,
 kuba@kernel.org
Date: Sun, 20 Dec 2026 00:56:38 +0000
Message-ID: <179772819838.3147.725621125456765962@kernel.org>
In-Reply-To: <20261218114220.4080339-1-phil@nwl.cc>
References: <20261218114220.4080339-1-phil@nwl.cc>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new vlan_changelink() (net/8021q/vlan_netlink.c) rejects a
  changed data[IFLA_VLAN_ID] or data[IFLA_VLAN_PROTOCOL] with…

--

vlan: netlink: Reject unsupported NIC changes

This patch renames the existing vlan_changelink() to __vlan_changelink()
and adds a new vlan_changelink() wrapper around it. The wrapper returns
-EOPNOTSUPP with an extack message when IFLA_VLAN_ID or IFLA_VLAN_PROTOCOL
differs from the current value. IFLA_LINK and IFLA_LINK_NETNSID are left
unchecked on purpose.

> diff --git a/net/8021q/vlan_netlink.c b/net/8021q/vlan_netlink.c
> index 8c0c33cff4539..0bd5d23953f15 100644
> --- a/net/8021q/vlan_netlink.c
> +++ b/net/8021q/vlan_netlink.c

[ ... ]

> @@ -135,6 +135,28 @@ static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
>  	return 0;
>  }
>  
> +static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
> +			   struct nlattr *data[],
> +			   struct netlink_ext_ack *extack)
> +{
> +	struct vlan_dev_priv *vlan = vlan_dev_priv(dev);
> +
> +	if (data[IFLA_VLAN_ID] &&
> +	    nla_get_u16(data[IFLA_VLAN_ID]) != vlan->vlan_id) {
> +		NL_SET_ERR_MSG_MOD(extack, "Changing VLAN ID not supported");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	if (data[IFLA_VLAN_PROTOCOL] &&
> +	    nla_get_be16(data[IFLA_VLAN_PROTOCOL]) != vlan->vlan_proto) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Changing VLAN protocol not supported");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	return __vlan_changelink(dev, tb, data, extack);
> +}

[Severity: Medium]
Can a request with a different tb[IFLA_LINK] still succeed silently here?

The commit message says:

  In theory, there are also IFLA_LINK and IFLA_LINK_NETNSID but iproute2
  sets the former attribute only when also setting NLM_F_CREATE (i.e.,
  with 'link add', not 'link set' commands) and the latter is irrelevant
  without the former. So just ignore both of them.

For iproute2 that is true. 'ip link add' also sets NLM_F_EXCL, so
rtnl_changelink() returns -EEXIST early.

Other netlink clients (pyroute2, ynl, hand-built messages) can send
NLM_F_CREATE without NLM_F_EXCL. In that case the path is:

__rtnl_newlink()
    if (dev)
        return rtnl_changelink(...);

rtnl_changelink()
    if (nlh->nlmsg_flags & NLM_F_EXCL)
        return -EEXIST;

    if (nlh->nlmsg_flags & NLM_F_REPLACE)
        return -EOPNOTSUPP;
    ...
        err = ops->changelink(dev, tb, data, extack);

Take an RTM_NEWLINK request with NLM_F_CREATE, ifname=vlan0, IFLA_LINK set
to a different ifindex, IFLA_INFO_KIND=vlan and IFLA_VLAN_ID equal to the
current id. It reaches vlan_changelink(), which returns 0, and vlan0 stays
on its original real_dev.

Nothing in net/core/rtnetlink.c reads tb[IFLA_LINK] on this path either,
so do_setlink() ignores it as well.

Isn't this the same pattern of ignoring an attribute and still returning
success that the patch sets out to remove?

There are two related gaps:

A request that carries IFLA_LINK but no IFLA_INFO_DATA never reaches the
driver at all. A complete fix may therefore have to live in the rtnetlink
core.

vlan_changelink() is not passed link_net, so it cannot reliably compare
tb[IFLA_LINK_NETNSID] at the driver level.

Should a changed IFLA_LINK be rejected too, either here or in the
rtnetlink core?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218114220.4080339-1-phil%40nwl.cc
