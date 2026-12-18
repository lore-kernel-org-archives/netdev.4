Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596971;
	b=mCJ6uY9eo4S2AuID+Oh49eMjZyJc5GkKDYoVrGnMF51xTdamIYtgbFowFXLj+ykF7cXG
	 KYBq/9tmC4WqjYSbxwCeIIYyGcE7bZcd8r1p27/c9ZBgYffstk3UszqomGnR3GNEQGXEV
	 Ms7DB4tWd79nsThgzriEiRITX6YopS1Kw7ASnbFLh3TtgSa9xB1lv+zTllpfSQZz6PMCY
	 fEbU09Z56ypdrpdjIdrzVRnQEl3T2YB4vNZ93mfRl7m8m5LHjkGZBl0sUjlYrzNOhzbID
	 MpPx+jx5+dkd1buOZ9El/V7fc9BlFwdcTLGR0D/UyqmruLjhDCC2d4WDo7wAbeINj2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596971;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HWyrtUNVLSN04vAoXKN7DA/HNRrVzT9l0awB0UVuevo=;
	b=gpqRXP5z00RWbDutvFbpllipQf/nlLXkLVl48vRbWL0PDuIzzYbkUW4aEVz33uTA2svn
	 YTd05lpcTQnDeYCQhyxJ8ny54mBrA1O3zOyVnF+fECJlAI7X58Ry2XLdZ0ty7tcDmRmX2
	 rb91rbqBbYV9ZIMTdwhUmqpVflvPrcfAZFRXffCxm6G1CtDewxuDedyeltEtJbipIvycG
	 lFneKqkaIXB4q94fnjqz/NSXUNbVv7uwVnTtzl9hp3bnxaGMO9DfJvwUhmmtkYUqR+boS
	 rIurfyb3vxfUmkU0mzO1a7YqJKGgbjfMDXBoJ6G3kZxSUlZdV84JGenyElENGJmYfgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=V5YRnO4n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20199606A336
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20199606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=V5YRnO4n
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5208420065B;
	Fri, 18 Dec 2026 13:29:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797596968;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HWyrtUNVLSN04vAoXKN7DA/HNRrVzT9l0awB0UVuevo=;
	b=V5YRnO4niVtE3AVRRMi9wThM1uaTvMpLRn1DGVhDsa2Phksk8lxo3oMoyHEoUKO/OHiFHO
	/ZW9oIqyD6eX9IHNkJhEIFVMJA2VJcTgFxciuBglFTpEHf1nx5p4fiTfj6LApBCJ9+5VvG
	4eRX4qNAs58eLZxFv4ObE0xsS04dJVWwCWBqIUiPUL2NuOuOg2DpLJAkq/hki3TVzZoWUi
	Fzj3fkVZibn7ETrQ1M5cOwxkNsso7o//lUogp9YLKguMv0CZiCpwScPObx3AGZLYYuu6V+
	lPA4F/tttc2y70tvkKVbrKnpi/kJiVNIJ/KxFPix7OQ7Px4Ib0RuY1J4H5pbbQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797596968; a=rsa-sha256;
	cv=none;
	b=fiV2B2ZRCg1qbCv5K3PhELTUSdWmeo0a5awxFOFvh7sckhnDG78lyMPZerFfoqs5rT+yFV
	EauolYDS0MAXYlyMQPoWiqS8CVNJR34S9SD64nTa1Cq0KJPt3oL2D8MgABmPT5Of7062ih
	UwCLBEN/nLNKYHWqPJzk/DxLtHCTuAWiUliU+8iFuV6D9ABYtNYEVhKgfWF2uevpZmK/yV
	X58qIzUcDfxZ6ABZya69vKmf/0mWOmsAh6GUekPH+QZUh1wf4eDiqWYGuTj/GtzP0A5SmV
	2Z0x1YILbZZVvFITMp60ZPJeI9XfC1mogqRKEqxqOXkYfjGhn9z+iP7FMNu1gA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797596968;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HWyrtUNVLSN04vAoXKN7DA/HNRrVzT9l0awB0UVuevo=;
	b=fPBHWqqF9TUAuGpg7SwfgkkZxvIMegQCQ3TC8PcTLSet/lzDW1PvQx5FM/dfYeZeyG3NmM
	WvAgOyNuJ43QBShqKOZupnWCxfF0YfBEWOy/+UoMDsIE/T849pgrc4MPsgrWYl1IKdfsbp
	s8GK42wHejGUbaxHgUDLA59JCnBpO+cVQtLD9euku4PknUSfsVcLG3YD4F4glxlA04+215
	uH3UdsIi40Lw732/BlSjFwGVCEfnTOxttH0VKXMFpGv/Ntv45T1gpxYLlc1iK5T7d/HCG1
	gpthpThaE+Y0BobKalgpYb3jtqyoJKN514NmadeHXK/D5tExm42hr8IyzcpCEw==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 3AD8A1BFABC; Fri, 18 Dec 2026 13:29:28 +0100 (CET)
Date: Fri, 18 Dec 2026 13:29:27 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Linus Walleij <linusw@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Thomas Graf <tgraf@suug.ch>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: dcb: include all matching priorities in the APP
 mask
Message-ID: <ayUnJwIc924_XFKo@pengutronix.de>
References: <20261216-dcb-app-mask-v1-1-c362715a7c8e@kernel.org>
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
In-Reply-To: <20261216-dcb-app-mask-v1-1-c362715a7c8e@kernel.org>

Hi Linus,

On Wed, Dec 16, 2026 at 12:41:16AM +0100, Linus Walleij wrote:
> A selector/protocol pair can have more than one IEEE APP priority. The
> lookup helper returns only the first matching entry, so the mask contains
> one bit rather than all configured priorities.
>
> Since new entries are inserted at the head of the list, adding a
> lower priority can override a higher one in callers that select the
> highest set bit.
>
> On an RTL8366RB, replacing DSCP 5 with priority 7 and then adding
> priority 2 leaves both APP entries present but programs priority 2
> into the switch. Deleting another entry also fails to recover the
> highest remaining priority. This breaks the DSA DSCP APP update
> and deletion paths.
>
> Walk the APP list under dcb_lock and accumulate every entry
> matching the network device, selector and protocol. This restores
> the bitmap behavior that was lost when the lookup loop was replaced
> with dcb_app_lookup().
>
> Clarify the input argument and bitmap result in the function
> documentation.
>
> The failure was reproduced on DIR-685 hardware. The fix was built for
> ARM and verified on the updated DIR-685 image.
>
> Fixes: 716b31abbd39 ("dcbnl: Move dcb app lookup code into dcb_app_lookup()")
> Signed-off-by: Linus Walleij <linusw@kernel.org>

I can confirm it on KSZ9893, net-next d3b2e59b37b1, APP table flushed first.

The issue:

dcb app add dev lan1 dscp-prio 5:7
dcb app add dev lan1 dscp-prio 5:2
dcb app del dev lan1 dscp-prio 5:2
dcb app show dev lan1 dscp-prio     -> dscp-prio 5:7

chip DSCP 5 field: 1   (the driver's Best Effort fallback, not 7)

With your patch the field reads 7 and the table agrees, so that is fixed.

sashiko's replace case, with your patch applied:

dcb app add dev lan1 dscp-prio 5:7
dcb app replace dev lan1 dscp-prio 5:2
dcb app show dev lan1 dscp-prio     -> dscp-prio 5:2

chip DSCP 5 field: 1   (without your patch it reads 2)

Register reads only, no traffic test.

Best regards,
Oleksij
