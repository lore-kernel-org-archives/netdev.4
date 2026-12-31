Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704137;
	b=u+/6aQ2HqI4MphRjDZjjT3p0cXQBPPxp1PvaRTyPSJAbJmWjNe2UyZMX3J10yguP8kxX
	 O4yCWIoXllyCxx9KQ1nmTUgCpCaNGugOMwi2HT3PZhviHUs1NAhkdG2TNRfWOh4ConxvF
	 1OfHOwEjmN0OBih/iZAwhH32F49soFLI3DBzueUf7b+nuMLc6UiJ5GXrBafETudnGx5r5
	 wjsqmp4j169mkqI0lcr3tXwjb13BZ4qpvddZCfkHPCdZikRgn6Vqlqibk14yLLwVBXki8
	 G5FEAuYn3NffPlbORoRMUvxs+9S2jPDTsooEjzq5fjgoSPu+XEgr3ebfbV3Lx4WBt2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704137;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=/l8hpHFsd7iAUtuipA/8zffUndYVHlDW5L5Ca+z/rIk=;
	b=wxxcvRNg6hbWn9sHI0nD4pbaSIl3I/5jsLFcx0SOdrDQhEdyJnKBJ7LL4Hh/0Awg8vc6
	 oM3tDSph+gmVM6GDRYS8+lCPDCg5oXSYf3zL5IpYquNVIltHexmRwVYYZG2WKWecfh+/F
	 8M0P7GHqxFXaREfHgYo6gY93fp9eb2xkOSJqS/Lbu8+EZwqVSx950tsOon0sZ7rKn+n2J
	 1yDg81r4+P8xe3yhFPeSuNIP7PeNuXZS97wGNfkqdhPzooxXfJP+BksQPTEGE2m0ieMSy
	 aWEnK/wtIkT0ZSDcigviPtwxwUTPXmtdZ1A5ihihsgOFNOgo2ymbsMIIUGhSgosQeZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="nIp/82tG";
	arc=none smtp.remote-ip=91.218.175.97
Received: from out-97.mta0.migadu.com (out-97.mta0.migadu.com [91.218.175.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 475E6606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 08:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 475E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nIp/82tG
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pt454TAN9xEOJAMzx5lT/6eVh7v2gzzP/d4Gcc1i3Eg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798704133; v=1; x=1799308933;
 b=nIp/82tGs3ZB+TEZn2hZ+7wcdVqnMREmiXvqFhKP5eFtTU95D13U+WxgXqU2FKXedYS5w48y
 1C9yH9GSHTxwgoakvHlU0BLSWrQPvzvwh0k4xhchY3iwREOcOWqpROr7yt0aBBPfV6QSVxr7ZnT
 tRTPEhKf1uBa4kcvZ2WADOy8=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 2fcc0685f594fe3c;
	Thu, 31 Dec 2026 08:02:13 +0000
X-Mizu-Trace-ID: 2fcc0685f594fe3c
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 16:02:03 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Daniel =?iso-8859-1?Q?L=F3pez?= Gala <daniel@kinetics-systems.ch>
Cc: Jiri Pirko <jiri@resnulli.us>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] team: require CAP_NET_ADMIN to join the change_event
 multicast group
Message-ID: <azYL-83qanr23jcK@fedora>
References: <179864662381.3979270.10603040572603256224@kinetics-systems.ch>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179864662381.3979270.10603040572603256224@kinetics-systems.ch>

On Wed, Dec 30, 2026 at 04:03:49PM +0000, Daniel López Gala wrote:
> The team generic netlink family sends a notification on its
> "change_event" multicast group whenever an option or a port of a team
> device changes. These notifications are built by the same
> team_nl_send_options_get() and team_nl_send_port_list_get() helpers as
> the replies to TEAM_CMD_OPTIONS_GET and TEAM_CMD_PORT_LIST_GET. They
> carry the option values, the ports with their link state and, in
> loadbalance mode, the traffic counters per hash and per port.
> 
> Both GET commands need CAP_NET_ADMIN, but generic netlink lets any user
> join a multicast group by default. So an unprivileged user in the
> network namespace of the team device can read all of this.
> 
> Such a listener can also disrupt changes made by the administrator.
> TEAM_CMD_OPTIONS_SET passes on errors from sending the notification, so
> a failed delivery ends the request with an error and skips the remaining
> options.
> 
> Mark the group with GENL_MCAST_CAP_NET_ADMIN, as was done for gtp in
> commit db627e71b6da ("gtp: Require 'CAP_NET_ADMIN' when joining the gtp
> multicast group") and for l2tp in commit 41055751bb7b ("l2tp: require
> CAP_NET_ADMIN to join the l2tp multicast group").
> 
> The group flag checks CAP_NET_ADMIN in the user namespace owning the
> network namespace, while the GET commands need it in the initial user
> namespace. Every process that can use the GET commands can therefore
> still join. libteam sends TEAM_CMD_OPTIONS_GET right after joining and
> gives up if that fails, so it already needs the privilege.
> 
> Tested in a virtual machine: root still joins the group and receives the
> notifications, uid 65534 gets EPERM, and teamd, teamdctl and teamnl work
> as before.
> 
> Found by Kinetics (https://kinetics-systems.ch) using automated source
> analysis.
> 
> Fixes: 3d249d4ca7d0 ("net: introduce ethernet teaming device")
> Signed-off-by: Daniel López Gala <daniel@kinetics-systems.ch>
> ---
> AI was used to find this bug, write the patch and changelog, and run the
> tests. I reviewed the change and ran the test myself in a VM.
> 
>  drivers/net/team/team_core.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/team/team_core.c b/drivers/net/team/team_core.c
> index fb8ac43f4..5040cd575 100644
> --- a/drivers/net/team/team_core.c
> +++ b/drivers/net/team/team_core.c
> @@ -3042,7 +3042,8 @@ int team_nl_port_list_get_doit(struct sk_buff *skb,
>  }
>  
>  static const struct genl_multicast_group team_nl_mcgrps[] = {
> -	{ .name = TEAM_GENL_CHANGE_EVENT_MC_GRP_NAME, },
> +	{ .name = TEAM_GENL_CHANGE_EVENT_MC_GRP_NAME,
> +	  .flags = GENL_MCAST_CAP_NET_ADMIN, },
>  };

Hmm, do we also need to update Documentation/netlink/specs/team.yaml?

Thanks
Hangbin
