Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798281417;
	b=bPOrdFG4F0X4xhgp4QTEVjuQ+EABU9h90WqECG4DfZEGbupqcZIvVssvcX9RiT07BA3O
	 PdYuMlaMxPVcnD07nUooYoooLrVUjnrqLhfC/+6A0/AqcJGDSyRWDZF38VM6yh/d4UOy1
	 UcipE1+sYyhhc0dhG03j6L9lp1OsqsIL2G1s9KVOHuuRzDVJ7rFDd9xgViUrFO52+6cYR
	 KdpsyOKHChF/x6wMpuNx6+S+Oa9ZpiEdcaBiqg7DHOREqeu+RTWZRUoZvq7bXJ4385/rH
	 k42a2xiv+RCAHE8h0i3UDwLzm1OhluWX7QBe1m2sGyp9IVIbyXl/Bj+WWSf6Js7vGpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281417;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=WBQXHyBdoItXCzMY0mG9uQ9fY78E7BuwgOYGOKlTfcA=;
	b=Y0GeRrmI+QwRAAZ6aXiaL43zzOkRsVfWuEHvdlTn7IXHZgEXk2445xUTOmvmy5eKp1Dt
	 t1W4udVz40HSVM0iEzXoK7BQNdv8Rka222CeqsomCXnfoJ54Ve9HN4yIjt3tHm47WDekL
	 j/P1geVyJM4al0ycz03kDbItKYRyyqB9tNdePfw+DfncJEOlUNVUDNbpIzVj9m8rBfYdf
	 1+JAfDulJr3upqbrBOl5I8Q2EKOSSQ81zaKr/H7rRXjxqpiHEWT3aLWDNrnlj/iQyalz9
	 hPqMTOlvFsnolrCEFrOPduZJdA5+tULUoElM66vXOTedPZURvya5arr13uLZy7/m8Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=I0cGpotJ;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C4A606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 10:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=I0cGpotJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=WBQXHyBdoItXCzMY0mG9uQ9fY78E7BuwgOYGOKlTfcA=; b=I0cGpotJSJ4XSscA1/lUVYdn5A
	LlfUGFj2s/ihBdZvEpOnqOV5d/tNyIpRkNYcPgrw4q9aOInQLvjixoSLEmP3eF8SMUb47sikCiA9b
	tblXwxyPbi4sS7XjINezuicZSari09rIDcxC9WYGWNNWXooIjZyniQHYWM3qjhcu294o=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xhP8w-0077Y5-7I; Sat, 26 Dec 2026 11:36:54 +0100
Date: Sat, 26 Dec 2026 11:36:54 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Ioannis Barkas <jnyb.de@gmail.com>
Cc: netdev@vger.kernel.org
Subject: Re: [RFC]New driver for Intel PRO/100 Intelligent Server Adapters
Message-ID: <178c63b4-99ec-4c80-910d-a1a5fbb63e30@lunn.ch>
References: <CADUzMVasFDJQcMxy86j+0aZD5yXjR0i=Jnk-575bToQBPM0JOw@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CADUzMVasFDJQcMxy86j+0aZD5yXjR0i=Jnk-575bToQBPM0JOw@mail.gmail.com>

On Sat, Dec 26, 2026 at 10:10:06AM +0200, Ioannis Barkas wrote:
> Hi all, happy holidays!
> 
> I have prepared a new driver for the Intel PRO/100 Intelligent Server
> Adapters called e100s.

What is the history of this device? Given all the AI script kiddie
patches we get, we don't really want to increase the attack surface
area, unless there is a legitimate use case for these devices.

> Close to 7k lines in drivers/net/ethernet/intel/e100s/ (10 source
> files for this card).

How much overlap is there with the existing e100.c?

Tested on kernel 6.12, 6.17, 7.0, 7.3 at 64 bit
> PCs and 32 bit PCs. I plan to send patches against net-next.
> 
> Firmware:
> Card and driver needs Intel's i960 firmware (v2.26), file E100S960.IMA
> from 100vw2km.zip Win driver. It is Intel's file, I cannot
> redistribute it and it is not currently in linux-firmware, so the
> driver only loads it from /lib/firmware if the user supplies it.

We generally don't accept a driver which is missing firmware. You
probably want to reach out to the intel developers and find out about
its license.

> 3. Is there an Intel contact who could submit this firmware to
> linux-firmware so that redistribution is allowed?

INTEL ETHERNET CLIENT DRIVERS
M:      Tony Nguyen <anthony.l.nguyen@intel.com>
M:      Przemek Kitszel <przemyslaw.kitszel@intel.com>
M:      Jacob Keller <jacob.e.keller@intel.com>
R:      Dima Ruinskiy <dima.ruinskiy@intel.com>
L:      intel-wired-lan@lists.osuosl.org (moderated for non-subscribers)
S:      Maintained
F:      drivers/net/ethernet/intel/e1000e/
F:      drivers/net/ethernet/intel/igc/

	Andrew
