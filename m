Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799581;
	b=XK4LLNNKFIqvbuFZ9Sp6NfXYVj/hrw465spitO9AqM1OgDWkuClmWoco34c4whWVtGtN
	 DB/PyiyuPtpbxMofJJdemHefT67eXwXcGvz5UqbdAkFjtYCWorTiVqTfp05qZTdXhMMjZ
	 RDNwQJz/RoDl0TVCRzVRdRFoRlBY8Ote7biGS4vhp6wy+8dMhw1wwjH3H2X/bHJEnNEf7
	 aW5c8OZpRcGMdf0mw/hB2WuW4zeOSmNT6eREBVdEe8LMWK/ECszEFYXprhS3ta8Y+RGDc
	 1EbGQyNhVaRREO2OXY2rWIt8JcQWD9WcHZz25h02QvPZ61gc5Mrg1SDpcaEobi71tgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799581;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=MYmgs1QAQQTAV/T+EEXq2uYfULtIxOJ4mmKJ1cmF+Xc=;
	b=CrtFtGQ6YVdcKZ4j30tR0HyeWN4bMecqzD+Eh2opluWCVLotS8FiUtGlqX9/uXnmGeD5
	 W28sZZG2+d7ZxqjvMAQR2+MwHElSziHPV/GhXaZ9arOUErk5Lmbuc+TRffjBbaq4JaJsG
	 2lm2JGDZy5iKVa/bRMPlPedxyPGFjERSRe6SWpSgRCW4l/rFjLElfMgb2CsrzYk2DABop
	 szpQ6fjr/jLoAf0iPVJFKfbbGcZOLw6tL/Q+Hr45HZxaM/JtZhBNvd2YzkmQE/T4bDxmO
	 DHujsKEVnJAJFgwFQ+QiDLTnypGXveTjQP4i8jVL8k8duxLvipdhPaoA3LSfDqdaX1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AVhQJuCx;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5AD606A68E
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB5AD606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AVhQJuCx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796799580; x=1828335580;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=MYmgs1QAQQTAV/T+EEXq2uYfULtIxOJ4mmKJ1cmF+Xc=;
  b=AVhQJuCxxJzVuIrQCqzwLotuUpgpiaf6JqZ4tgYOxSlxUZZ4oAmDM8DD
   +bS2oCR8rNgbxJEtl0h2rwzMn+nJQld6wYXoyKgDbisNwq8H630Qfe8vT
   HFzLZpJ3YZeO3fR0LZOt9EF0/H1+3UkKkiB73L2402neHfA4AWkh8Gbo9
   IKiBVZH9JLtsSTdCCA6tDT3QEY1XwpasAbYSNvtM1cprfqJOIqE4Cu1lg
   ALUHIYoB8YEbrapIqY7AMQgr3HmB4H0/Q+pTMj7yBsh/6G2KTppk3qJ70
   XLN93YOVVj4Dmo6chkbcGe0KtSzTiCUXIcIK6K6+HahE+/p2NcJ0yZaeL
   A==;
X-CSE-ConnectionGUID: uSnVZ7tuTSuGvQDP4RpKVQ==
X-CSE-MsgGUID: PNKB5A31SIWqHdKOzfvMRw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5781962"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5781962"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:59:39 -0800
X-CSE-ConnectionGUID: +ynOK1ZPTHm4YdA7m3Sp2w==
X-CSE-MsgGUID: ISLDSIobRFW7P941QPwKag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15309808"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa008.fm.intel.com with ESMTP; 08 Dec 2026 22:59:38 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id CDF1599; Wed, 09 Dec 2026 07:59:36 +0100 (CET)
Date: Wed, 9 Dec 2026 07:59:36 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Sanath S <Sanath.S@amd.com>
Cc: westeri@kernel.org, YehezkelShB@gmail.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, netdev@vger.kernel.org,
	Basavaraj.Natikar@amd.com
Subject: Re: [PATCH v3 1/4] net: thunderbolt: Fix race condition when the
 link is torn down
Message-ID: <20261209065936.GH210128@black.igk.intel.com>
References: <179612746262.3146.10789958014998165383@kernel.org>
 <20261209064038.1771630-1-Sanath.S@amd.com>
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
In-Reply-To: <20261209064038.1771630-1-Sanath.S@amd.com>

Hi,

On Wed, Dec 09, 2026 at 12:10:38PM +0530, Sanath S wrote:
> > [Severity: High]
> > This isn't a bug introduced by this patch, but does this release block
> > still assume that net->remote_transmit_path is the HopID that was
> > actually allocated?
> 
> This one is real. Seen on two AMD USB4 hosts, next-20261204 + this
> series: a test build on one host sent a second login request naming
> HopID 13 while the connection was up. ifdown on the other host:
> 
>   ida_free called for id=13 which is not allocated.
>   WARNING: lib/idr.c:594 at ida_free+0x183/0x220
> 
> and the next ifup:
> 
>   thunderbolt-net 1-2.0 thunderbolt0: failed to allocate Rx HopID
> 
> Only reloading thunderbolt brought the link back.
> 
> How about remembering the HopID that was allocated and using that one
> at teardown? Something like:
> 
> 	/* tbnet_connected_work() */
> 	mutex_lock(&net->connection_lock);
> 	...
> 	hopid = net->remote_transmit_path;
> 	mutex_unlock(&net->connection_lock);
> 	...
> 	ret = tb_xdomain_alloc_in_hopid(net->xd, hopid);
> 	if (ret != hopid) {
> 		...
> 	}
> 	net->rx_hopid = hopid;
> 
> 	/* enable/error paths there, and tbnet_tear_down() */
> 	tb_xdomain_enable_paths(..., net->rx_hopid, ...);
> 	tb_xdomain_disable_paths(..., net->rx_hopid, ...);
> 	tb_xdomain_release_in_hopid(net->xd, net->rx_hopid);
> 
> With that the same test is clean here and the link comes back every
> time. I have it as a tested patch on top of this series. Happy to send
> it, or feel free to fold it into v4.

I think it can be a separate fix.
