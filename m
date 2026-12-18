Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582959;
	b=bP+wyBp8FqvHdB4imWd3gPk2+iQJ2n+6aFsqq5zzJ2jOKIzbwkYM33NRCnr+anJ/TdMh
	 ZciX7wfkqKp+60cDhoDD2Vy570KhMDOuD3oH98GXJkpwJdccv63ZtfJhL3p6xz5p99J2J
	 Ss0mo0CagSJEqiOEP3hypmW9/0MH9it+BEtAHdTedFf0cQTSWI4MH2noS97Zq3/HTGxzB
	 zPLArC8FylTWt4XRga2jJOB0nHFxHswQIBJ7XmVhUT+AlP9qW/WfmGJdbKXNfuZnrUf21
	 83y+TIMosz04KRvNMR25OxzRrAsqonTwmJeQEohgVPkG/sHvrUHjJzwYKzYV4fgQPXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582959;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zOktXDwzY/BVVJhuPlzAzhG7qQbHdLUonKJO2RufSBQ=;
	b=S+oD3k9siwI6i61IDU5WzLU4CeJUblhjBoUs9s6k36vI9r7j9aN44ruz6Xer3PLgTGKC
	 qQgeNuKZunxVaetq9hY9GPrwqZkwqL8AuAoGpp78Gar9j39YQWeTxjwZzOcwxxJpIDRtZ
	 eT72tJ1v0K0ehPi0wVPxXWcaO+ruSh0PC97piyqRm+lqxC4CyeT88SrLstTUjw7Ndr6RL
	 oPa7ytzSyLmd7HZkSBG8uFcgMhOpi0R8HxWpM63TJ/ehKSoibQ0MI9OMADSf3Sxw7lRlf
	 dUEYvDv6BXBagz7Q7bHSj7RXWXhqr0C9bOPlS4Bay8wmpzZhVOZLYkZDxyVBtozVw9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFMKuF68;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7689606A332
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFMKuF68
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDD481F00AC4;
	Fri, 18 Dec 2026 08:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582959;
	bh=zOktXDwzY/BVVJhuPlzAzhG7qQbHdLUonKJO2RufSBQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IFMKuF68dyAC8292W2ZhoL09AfdQUReuj/X+AFKYKGUSA4vb6HosgVZACUWh0mBDg
	 kQibHBrpeiDEdYSN6mnBS1FrIyXa46YromDYMyxphf6iEr1QhAxX1MihwK35391sRf
	 lOaOrbIl9FhM8yXfl3vMOnuP9qqkyFrXpANWl7MC+SweT+lUZM5r7i+hEoXqAk/w5W
	 FglqNNZHCrk1xZSd/pinSTSSxK0rGtnE+Kh18+MxAESH9/NEVumJX+Ne0F1yM0RSRw
	 sO87ME+DPfMW+GWkR+LQWy2t6kaFinQFCRVoQfQ0IaHeoEjMyXdVNBpbGWDNV8fG99
	 KGCh8FwP1Ejow==
Subject: Re: [PATCH net-next] tipc: require global CAP_NET_ADMIN for netlink
 configuration
From: netdev-bot+sashiko@kernel.org
To: tung.quang.nguyen@est.tech
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, jmaloy@redhat.com, horms@kernel.org,
 tipc-discussion@lists.sourceforge.net, willemb@google.com
Date: Fri, 18 Dec 2026 08:35:58 +0000
Message-ID: <179758295852.3147.2533726762119153554@kernel.org>
In-Reply-To: <20261217083628.193036-1-tung.quang.nguyen@est.tech>
References: <20261217083628.193036-1-tung.quang.nguyen@est.tech>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In net/tipc/netlink.c (tipc_genl_v2_ops), every mutating op is
  switched from GENL_UNS_ADMIN_PERM to GENL_ADMIN_PERM:…
- [Low] The new carve-out in tipc_nl_compat_recv()
  (net/tipc/netlink_compat.c) and its comment ("Keep the historic…

--

tipc: require global CAP_NET_ADMIN for netlink configuration

This patch switches all mutating TIPCv2 generic netlink ops from
GENL_UNS_ADMIN_PERM to GENL_ADMIN_PERM. It also changes the legacy check in
tipc_nl_compat_recv() so that protected and private commands need
CAP_NET_ADMIN in init_user_ns. Three legacy GET commands keep the
netns-scoped netlink_net_capable() check.

> diff --git a/net/tipc/netlink.c b/net/tipc/netlink.c
> index 4a861a7eb3f6e..cc940a021f50c 100644
> --- a/net/tipc/netlink.c
> +++ b/net/tipc/netlink.c
> @@ -157,13 +157,13 @@ static const struct genl_ops tipc_genl_v2_ops[] = {
>  	{
>  		.cmd	= TIPC_NL_BEARER_DISABLE,
>  		.validate = GENL_DONT_VALIDATE_STRICT | GENL_DONT_VALIDATE_DUMP,
> -		.flags	= GENL_UNS_ADMIN_PERM,
> +		.flags	= GENL_ADMIN_PERM,
>  		.doit	= tipc_nl_bearer_disable,
>  	},

[Severity: Medium]

This reverses a choice made on purpose about six months ago. Commit
86b0c540e2ea ("tipc: require net admin for TIPCv2 netlink mutators") added
every GENL_UNS_ADMIN_PERM flag converted here, and its message says:

    Use GENL_UNS_ADMIN_PERM, which maps to the same namespace-aware
    CAP_NET_ADMIN check that netlink_net_capable() performs, so the
    behaviour matches the legacy path and keeps working for CAP_NET_ADMIN
    holders in a non-initial user namespace (containers).

That commit has a Fixes: tag and lists the author of this patch as
Reviewed-by. This commit message presents GENL_UNS_ADMIN_PERM as the status
quo and doesn't mention 86b0c540e2ea.

Could the message cite that commit and explain what changed since then?

After this patch, a process that holds CAP_NET_ADMIN only in its own user
namespace gets -EPERM for every v2 mutator. Examples of such processes are
unprivileged LXC, rootless Podman and Kubernetes pods with hostUsers: false.
TIPC_NL_BEARER_ENABLE and TIPC_NL_NET_SET are two of the ops affected.

The same process also gets -EACCES and TIPC_CFG_NOT_NET_ADMIN from
tipc_nl_compat_recv() for legacy commands such as TIPC_CMD_ENABLE_BEARER. The
compat path has used netlink_net_capable() since d0796d1ef63d in 2015.

Should the commit message say outright that root in a user namespace can no
longer configure TIPC through either interface?

There is also no Fixes: tag or stable guidance. Stable trees that took
86b0c540e2ea will keep the userns-scoped behaviour that this patch calls an
attack surface problem. Is this meant for stable, and if so, should the
message say so?

[ ... ]

> diff --git a/net/tipc/netlink_compat.c b/net/tipc/netlink_compat.c
> index d9a4f94ea2d43..3a9b8e8a64086 100644
> --- a/net/tipc/netlink_compat.c
> +++ b/net/tipc/netlink_compat.c
> @@ -1306,7 +1306,16 @@ static int tipc_nl_compat_recv(struct sk_buff *skb, struct genl_info *info)
>  	msg.net = genl_info_net(info);
>  	msg.dst_sk = skb->sk;
>  
> -	if ((msg.cmd & 0xC000) && (!netlink_net_capable(skb, CAP_NET_ADMIN))) {
> +	/* Keep the historic network-namespace-scoped check for the three
> +	 * protected read-only commands; all other protected/private commands
> +	 * now require CAP_NET_ADMIN in the initial user namespace.
> +	 */
> +	if ((msg.cmd & 0xC000) &&
> +	    ((msg.cmd == TIPC_CMD_GET_REMOTE_MNG ||
> +	      msg.cmd == TIPC_CMD_GET_MAX_PORTS ||
> +	      msg.cmd == TIPC_CMD_GET_NETID) ?
> +	     !netlink_net_capable(skb, CAP_NET_ADMIN) :
> +	     !netlink_capable(skb, CAP_NET_ADMIN))) {

[Severity: Low]

Is the "three protected read-only commands" wording in this comment accurate?

tipc_nl_compat_handle() has no case for TIPC_CMD_GET_REMOTE_MNG (0x4003) or
TIPC_CMD_GET_MAX_PORTS (0x4004). Both fall through to the end of the switch,
whatever the capability check decides:

net/tipc/netlink_compat.c:tipc_nl_compat_handle() {
    ...
	case TIPC_CMD_GET_NETID:
		msg->rep_size = sizeof(u32);
		dump.dumpit = tipc_nl_net_dump;
		dump.format = tipc_nl_compat_net_dump;
		return tipc_nl_compat_dumpit(&dump, msg);
	case TIPC_CMD_SHOW_STATS:
		return tipc_cmd_show_stats_compat(msg);
	}

	return -EOPNOTSUPP;
}

That leaves TIPC_CMD_GET_NETID as the only one of the three exemptions with
any effect. The other two are dead code.

include/uapi/linux/tipc_config.h also lists nine read-only GET commands under
the protected commands (0x4003 to 0x400B), not three. The six obsoleted ones,
TIPC_CMD_GET_MAX_PUBL through TIPC_CMD_GET_MAX_SLAVES, are no more
implemented than 0x4003 and 0x4004. Even so, they now get the init_user_ns
check.

The error a caller with CAP_NET_ADMIN only in a non-init user namespace gets
now depends on which list the ID is in:

    0x4003, 0x4004:  TIPC_CFG_NOT_SUPPORTED / -EOPNOTSUPP
    0x4005..0x400A:  TIPC_CFG_NOT_NET_ADMIN / -EACCES

Would exempting only TIPC_CMD_GET_NETID be simpler, and also remove the
nested ternary from this permission check?

The commit message also says:

    Read-only netlink queries handled by the legacy netlink interface
    in tipc_nl_compat_recv() also remain unrestricted, except for
    TIPC_CMD_GET_REMOTE_MNG, TIPC_CMD_GET_MAX_PORTS, and
    TIPC_CMD_GET_NETID.

These three commands were never unrestricted, and this patch doesn't add a
restriction to them. They keep the netns-scoped CAP_NET_ADMIN check they
already had.

Could this paragraph be reworded so it doesn't read as a new restriction?

>  		msg.rep = tipc_get_err_tlv(TIPC_CFG_NOT_NET_ADMIN);
>  		err = -EACCES;
>  		goto send;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217083628.193036-1-tung.quang.nguyen%40est.tech
