Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804039;
	b=a4ZwuVX3HUHnN+di80c4a9xyhy6tGsGD+JPwbyT8HexdrGVf//DrEULuhzXNF3Lt8fLx
	 WQoGXvOO7XETK0V3ITo/usM4Y/UgxQwjpKUdMsapZv7Sad0yMiVOgq8LccHmpOt+joG1Z
	 p9ht74yejuu6H3mekgkzP245Yac0tAehDrjiCE+sstHh15LOjw1unIj3UtYvvwEuk7syC
	 vIT0xGm2PLA5Lc8FcPGjhLWR6bdH2Gkyz/S/PQf9GuA+R0y2wE/LiL/oyen6pCl/DMT9n
	 K56g/XXmzuc4ju2DmtVeRuzH3QccO3tn1AjpiW3yHHrn6B9F76P+32nA57CVQofw0xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804039;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bv3QjJoqoEOwsKBe6wAY5UbWbWKQcDSZ8lV3dBxNVEM=;
	b=qEnLDkG5aqsRfYFRiQJW7NjPYz5eVIfzHjp7WmQvJ9ejBPB2gUK2QJiOEhf3ebw46Am2
	 i0ttgYuXImRNk4MOw0pW1a3oNF17mpexyZdgvTGXc+VwNmtHWu889ZmAnYTLxzilrw0rx
	 R2dUfhAX6PMqusy2uHAMav/KG3iGEpq0paTqA0kbGLcBdENphmaL2O+HH8Vx6GaeXWUUe
	 gPPapaoRZgcNOZsnAsUHolQU6GSz7vZjsmVmG+UK8gdPDajEU0roET5xXBTLBtmtUtBUO
	 ZchcI2WzxUbHIJC8bGkn8a66rqKTULeKwcFTt+bIt6NP3wNpPVVjsZPoIOscEW1CrMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M1CC9XMk;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18812606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18812606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M1CC9XMk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796804039; x=1828340039;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=bv3QjJoqoEOwsKBe6wAY5UbWbWKQcDSZ8lV3dBxNVEM=;
  b=M1CC9XMkGzbWeoaw11hkTvHR1YUTR2A7JcCTTlgwFY0jKKxfuIx8rYOt
   QZBZl0OM7lp7WdPxl7R6tp+y7oVECRdo4E6/IiZDn2igwUE4Vs50KqyIl
   Mgu7rCvED6icJokOtv+02fGmfHQWO3zH+emLAxg+D3Q2nQtlXMXdWNveG
   lwcOEsGs5SKbZnh5O0I7whNziRb446ORWfuvssmRyvsSXxtL0j5NKVR6a
   rCyITwMuGQdGfv03oF3dU8Kz64OXQZS8cshbkVIVUX2cU4OQ0KOlVg5zk
   ynQ/1XWdTOpAuklt/s6shIve9vc6dPF5PvwBeKC2vlD5zdmjddBHGtKXZ
   A==;
X-CSE-ConnectionGUID: FHEQ1s/GS9e3G5cqtDFtzQ==
X-CSE-MsgGUID: s4Vh3ecGRly6+K7LWZBsdg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5685463"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5685463"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 00:13:57 -0800
X-CSE-ConnectionGUID: XVH50ct8RyuYemK+sHg3xg==
X-CSE-MsgGUID: uECa6TRtQ1elAjBciCiMFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15225246"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa002.jf.intel.com with ESMTP; 09 Dec 2026 00:13:54 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id C35B899; Wed, 09 Dec 2026 09:13:52 +0100 (CET)
Date: Wed, 9 Dec 2026 09:13:52 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Sanath S <Sanath.S@amd.com>
Cc: westeri@kernel.org, YehezkelShB@gmail.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, netdev@vger.kernel.org,
	Basavaraj.Natikar@amd.com
Subject: Re: [PATCH v3 1/4] net: thunderbolt: Fix race condition when the
 link is torn down
Message-ID: <20261209081352.GI210128@black.igk.intel.com>
References: <20261209065936.GH210128@black.igk.intel.com>
 <20261209073507.2049176-1-Sanath.S@amd.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209073507.2049176-1-Sanath.S@amd.com>

Hi,

On Wed, Dec 09, 2026 at 01:05:07PM +0530, Sanath S wrote:
> On Wed, Dec 09, 2026 at 07:59:36AM +0100, Mika Westerberg wrote:
> > Hi,
> >
> > On Wed, Dec 09, 2026 at 12:10:38PM +0530, Sanath S wrote:
> >> > [Severity: High]
> >> > This isn't a bug introduced by this patch, but does this release block
> >> > still assume that net->remote_transmit_path is the HopID that was
> >> > actually allocated?
> >> 
> >> This one is real. Seen on two AMD USB4 hosts, next-20261204 + this
> >> series: a test build on one host sent a second login request naming
> >> HopID 13 while the connection was up. ifdown on the other host:
> >> 
> >>   ida_free called for id=13 which is not allocated.
> >>   WARNING: lib/idr.c:594 at ida_free+0x183/0x220
> >> 
> >> and the next ifup:
> >> 
> >>   thunderbolt-net 1-2.0 thunderbolt0: failed to allocate Rx HopID
> >> 
> >> Only reloading thunderbolt brought the link back.
> >> 
> >> How about remembering the HopID that was allocated and using that one
> >> at teardown? Something like:
> >> 
> >> 	/* tbnet_connected_work() */
> >> 	mutex_lock(&net->connection_lock);
> >> 	...
> >> 	hopid = net->remote_transmit_path;
> >> 	mutex_unlock(&net->connection_lock);
> >> 	...
> >> 	ret = tb_xdomain_alloc_in_hopid(net->xd, hopid);
> >> 	if (ret != hopid) {
> >> 		...
> >> 	}
> >> 	net->rx_hopid = hopid;
> >> 
> >> 	/* enable/error paths there, and tbnet_tear_down() */
> >> 	tb_xdomain_enable_paths(..., net->rx_hopid, ...);
> >> 	tb_xdomain_disable_paths(..., net->rx_hopid, ...);
> >> 	tb_xdomain_release_in_hopid(net->xd, net->rx_hopid);
> >> 
> >> With that the same test is clean here and the link comes back every
> >> time. I have it as a tested patch on top of this series. Happy to send
> >> it, or feel free to fold it into v4.
> >
> > I think it can be a separate fix.
> 
> Sure.
> 
> I also have a small series for a few other issues we hit between two
> AMD USB4 hosts: the use-after-free when thunderbolt-net is removed
> while a request from the peer is being handled, the Tx path not being
> quiesced on teardown, and too short login requests.
> 
> Since you are working on v4, would you prefer that I post it now
> against net, or wait and rebase on top of v4 once it is merged?

Either way is fine. I was planning to send the v4 later today after some
more testing. I will CC you as well.
