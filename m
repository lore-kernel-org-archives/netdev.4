Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244741;
	b=0pvFIWXIP9Td+mBA4SLx2OxrBXJN45wiVHCP5T4+drw1i+WuYKYPa+nY2RwGALJvkA5U
	 85G/w5fEHS/89g06Jf7KLWz/Nfg8ncs799I7duhoBQow6YXgEI2A4XU7N5iAxcWURL09/
	 iUmzj+PNiqQcykuVAQfmXR+Ua6VReIYNXVC+2hWFHnXIUjSkdCq0Jczba7vu+jrVdM05M
	 aIVVwfUKyqTH2k4B/s2WoMZNMFBqCs+zgRIj2eleDpX6qIqBFaXXGTwzaEKqBV/U0xOid
	 ehjfNhDXLk2+Ul7W/UHiHnPTfd3Nc3wlRjRSWv/Gp6PjrFbTQ4KRTgKmERwYorJ00Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244741;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9xYITJl2o6WzPoyQXQMizOdH2bXpCCbdcDoI9slkMH0=;
	b=aeMRduQYSpEqbolgMO0TCy58pDwXR52SQavMFlJFYer5qrJlPyjrL9LjRuegmXK7vc+3
	 bbz9EQGMztmSjdZpZeAkrLegV54kWsPWNdyKC3JGIqonlCboWN45GyTGe59Ce/zuo3dT6
	 lR6iRo7W482MRKAra5PWeX4+BAgMeiV7zkXG9T6QzlVqxvjodFqzQdBbN8N9mW6Gp4xN5
	 T2MQfys+0IyRk6PoPsw3N1L9nil1wfIoLpC7mgDC5HqLjnvtMPOrM+lruImvuYQpWxhJE
	 4k1kGs7KEtg/YdVMGwfuqHJpCCCD1WSMmjQlWkxquoznLyni2Xau/pAwGz/ygIgMFOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLGluwTu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190DE606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 10:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLGluwTu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CEF31F01564;
	Mon, 14 Dec 2026 10:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244740;
	bh=9xYITJl2o6WzPoyQXQMizOdH2bXpCCbdcDoI9slkMH0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hLGluwTudd+JVZq2+5eK+dsjTiJ+GsnKH47H6iRqmPe3SN57lNsz/zFgAnoeDqtv3
	 69OP8HD710O472SOP0qsw/AUmRHN11jci3kX9yhbpKj1induWrJbVJRjtNTi+MCKz/
	 PTAPOKDWffbcoXHfzfuaQfgpKv01ugYhP7dH1ImJiPvufyXHQRHEtdlSCZjsx2cEzb
	 yTD/8eDWZ3xyx3b2kyyotu4f7I5XdGR7G3o2SifQmJHEbrn+FbPWwvMjRoRcE0z8w0
	 7FFe1Z+O2foCun/XEIQYfLbDsTT6Bu8yWbyKFnYVS4EfrCc7kZfbblf5zCMT3hdGNe
	 12FvWVecUTUpQ==
Subject: Re: [PATCH net v2] net: mctp: propagate local route creation errors
From: netdev-bot+sashiko@kernel.org
To: rlaguswns901@gmail.com
Cc: netdev@vger.kernel.org, jk@codeconstruct.com.au, matt@codeconstruct.com.au,
 kuba@kernel.org
Date: Mon, 14 Dec 2026 10:38:59 +0000
Message-ID: <179724473979.3136.7592074914393719053@kernel.org>
In-Reply-To: <20261210101617.40182-1-rlaguswns901@gmail.com>
References: <20261210101617.40182-1-rlaguswns901@gmail.com>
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

- [Medium] mctp_rtm_newaddr() (net/mctp/device.c) explicitly treats
  -EEXIST from mctp_route_prepare_local() as success: `if (rc && rc !=…

--

net: mctp: propagate local route creation errors

This commit splits mctp_route_add() into a validate step and a publish
step. With that split, mctp_rtm_newaddr() prepares the local route before
installing the EID and publishes it afterwards. Local route allocation and
validation failures are now returned from RTM_NEWADDR instead of being
silently ignored.

> diff --git a/net/mctp/device.c b/net/mctp/device.c
> index 9f76ff092559a..d73b66207d793 100644
> --- a/net/mctp/device.c
> +++ b/net/mctp/device.c

[ ... ]

> @@ -229,16 +230,24 @@ static int mctp_rtm_newaddr(struct sk_buff *skb, struct nlmsghdr *nlh,
>  	memcpy(tmp_addrs, mdev->addrs, mdev->num_addrs);
>  	tmp_addrs[mdev->num_addrs] = addr->s_addr;
>  
> +	rc = mctp_route_prepare_local(mdev, addr->s_addr, &rt);
> +	if (rc && rc != -EEXIST) {
> +		kfree(tmp_addrs);
> +		return rc;
> +	}
> +

[Severity: Medium]
Suppose mctp_route_prepare_local() returns -EEXIST. Then rt stays NULL, the
EID is still installed, mctp_route_publish() is skipped and 0 is returned.
Isn't that the same end state the commit message describes ("RTM_NEWADDR can
return success and leave an EID without a local route")?

The -EEXIST comes from mctp_route_validate()->mctp_rt_compare_exact(). That
function compares only netid, min and max, and ignores rt->type and rt->dev:

net/mctp/route.c:mctp_rt_compare_exact() {
	return mctp_route_netid(rt1) == mctp_route_netid(rt2) &&
		rt1->min == rt2->min &&
		rt1->max == rt2->max;
}

The memchr() check earlier in mctp_rtm_newaddr() already rejects the same
EID on the same device. So -EEXIST here means a different route conflicts.
There seem to be two ways to get here.

In the first case, an RTN_UNICAST route for exactly [X, X] (rtm_dst_len ==
0) already exists in the same MCTP net. RTM_NEWADDR X then succeeds, but the
only route for X uses mctp_dst_output rather than mctp_dst_input. Would
traffic to the local EID be forwarded instead of delivered locally?

In the second case, the same EID X is assigned to devices A and B in one
MCTP net. The add on B hits -EEXIST and succeeds without its own route. A
later RTM_DELADDR X on B then goes through:

mctp_rtm_deladdr()
  mctp_route_remove_local()
    mctp_route_remove(net, mdev->net, X, 0, RTN_LOCAL)

mctp_route_remove() matches on netid/min/max/type and ignores the device, so
it removes the local route that belongs to A. Would A then be left holding
EID X with no local route?

The old code ignored every mctp_route_add_local() return value, so this end
state existed before. This patch, though, adds an explicit carve-out for
this error.

If tolerating -EEXIST is meant to keep shared EIDs across interfaces
working, could that be stated in the commit message and in a comment here?
mctp_rtm_deladdr() already has a similar comment for -ENOENT.

Alternatively, should the duplicate check in mctp_route_validate() and the
removal in mctp_route_remove_local() take the route type and device into
account?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210101617.40182-1-rlaguswns901%40gmail.com
