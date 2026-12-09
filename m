Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783918;
	b=M0rrO87DVmu3BEmzQZVsZiUylVGPHBnYQ/741xQH0NmQARgDPuj+oivybYMtmP8ubj4v
	 rHG/JbsWANJGkNHTR8G2ep/TZF8IARLzv2e/IIGHlETV1OIq/UcxIb9QDqo0hGuYyx0ht
	 EXGVyqqMEAxrwWJB+kVBDfOWKP37VkOs0fqbML+mdrhCYb29YG01+LeK1TYmPp0UJJNRx
	 5OlEnLmLdMXlOee+jMkXlArODjdOxzEyVEB7wCBuhhyOy3hvsru/8M1CBG7GBWilbA7mk
	 RIOrff+Sm+4sPGnWgrq6RS1ZgufYqSCWV2D52ETUOtzAY42MO5Toq6xHdWxx3yw1mFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=VfVzs7Dt8Ng5ZAyiJDNZCT/M9+GnNeoWjIg4u/mT8g8=;
	b=AKMRKWc66L4+ge2jY9lVUQUMpRc/ESoHQ7bRuE/updRC2c8mLkHtJOW2jYZNkU6ufu68
	 yHL7Azx/7i4z7XJuHr9geRMHHq/GmfLlb/8giVcdcogQ5IPMugmhxUwAFjNUe5jQ2+HL+
	 RhUta8vYcu/QcahVUHwm1FUXQyacH3ATJbRz97tZ+rhYaZ4TWgnMPtpOb2kCY6XLg33Ws
	 cn18zVJOGqx/a/D1CydsgZywQ+z7BjPir1S17iW6FRbIjR62lvTw9UwFIzxrLEcHAqITP
	 rOB2MAkXZqfkcyOPtG4Gx6giPzvkLnCAzEmrXutzvnzl2d+SGNxUzoEyao8PQ3+G2FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8F3fsRb;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2561606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 02:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2561606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8F3fsRb
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-389b2887035so499506eec.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 18:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796783917; x=1797388717; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VfVzs7Dt8Ng5ZAyiJDNZCT/M9+GnNeoWjIg4u/mT8g8=;
        b=y8F3fsRbBZYyU37Jz4KvsVd76QdYS7hMYqAhO4WGF08nz5pohDDkGoYnYI/8Qe0AOS
         ZMpx51ftZQ9ivS5KpgjtvUwd83a6QErmftVmMsch340MghySQv6lK3MKbu37KXEvil3y
         +4ntw2oFj5o7kfWNyLxyr3mkt/QX7BpYSY+7w9HzgAfH5jNG6WaBa3SQVEBVPKDAVEIf
         Cv2Lv3xL81WJq1sZDGvkYDEXNV9fnSpsGN9C3GDNVQINoEg4b4gWhaGbUh6+1H5JHZH/
         s8a2hf68unE0NT6BGLCNOnFyH+Erox8+kBmeG2sr8mdSGs3vBMaz3jaoxRUtr34wtEZa
         oFGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796783917; x=1797388717;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VfVzs7Dt8Ng5ZAyiJDNZCT/M9+GnNeoWjIg4u/mT8g8=;
        b=qOFZV+AcY3IVCvfnd6gKzoCBUKU94qTKlL4tfjo53rnpuzPkRcfq/nJkyD1CWCn+2I
         l8JTzW5Frmb2AKzmutSDLMqgobdDni7m2AVzXIfGkeSIhTJt5Di2iEjM4vqqqvgfscL/
         aCU6CVsQbalwfCkOddz89FINn4GJD6fmNDEXQPQ+DMUvVoezk4OLIZlKQX0YCnij7/xb
         kmKlkKb6zid5+RunOTfhcpy4YmuQ6ebg/Jja6z3sLXhR433Haae7dX1teIyTN7BGyonJ
         qsdjkZS/UrLMGXX3r+5CHYpN64OZqwEJwlC0crDZNE2l55hQ7m/gp/RwK/SR3wAKd/L8
         NxYA==
X-Forwarded-Encrypted: i=1; AL+hErG8PehG8PTy6wLyZNrarBN8DueiroJHPOdO4NZiOB8vw9Xy60kpNNkD3wrw0Kg+SloBALtCAzo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwDUUScGddxomB3nakZP21UhEEvjoAdMCRvjj/wxwujIICIQye
	PVsTzaL8jyMAxACcXcF3KMppdlYVT4Uj5H+zu0CqCxtGt5/CO2BCoMCq
X-Gm-Gg: AZFdTZeWINFGHIhQ8khVy7AKLhcHA3Em8dm2dLJC21anpRM0pTbnqwRgEXhLbfmAPiI
	6qDDAmKXGvwOBv/99XU94RAl5Q/ughclZjch43OvzBONhfp29sUBtbFTdpEEDwoGU2Ow5uMNNUZ
	ik7CwYJBPdy+cCcOXXEUhtFnvAkMYlYUYTv1lFHM2MDEB2C2Tfk5KcXfqTdq0/OGTECmcNm1Rsm
	Hk+aG9/nzM6LDGojT+FgTGco94jj9uucIh++Q6paCZlDLwiExFML6eQcK4sm6souIEupFN8GeR0
	pHBOFaANpOoegpPnwCksR1kQN5P03e4ED29CZPtR7rcK5DphfncIa4EjtFFLv1tbVGfpRq2Cvig
	HRF+IICZa57m6uofAnM+CEm67rIUIfPlZsNhTs9OW9aQDu9gSh+7u4p5K6MAIKWyK7WFQcAhf2S
	JGBe2iERkg/ATUUdX6C3BqpfBiq5IJQJ0AZRYIJ30VFEN/M2fxBpnOWAxg4A4O087EFkyL2rjao
	RIV3fLQjiPhuvTeLr7r3XhHc13pfwZGzhNxP8RzEyWrJ1i2ELMKufUL1gR40CxtXY+/zsii26JH
	k9mfqq3B22t7q7juYfQN0wV66En1sRjV3ta4+Ic=
X-Received: by 2002:a05:693c:65c3:b0:387:4b14:5d43 with SMTP id 5a478bee46e88-389bc550c14mr1265853eec.10.1796783916583;
        Tue, 08 Dec 2026 18:38:36 -0800 (PST)
Received: from [192.168.29.85] ([2405:201:8026:213e:d3b7:c0af:e2f2:3d92])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm2287228eec.23.2026.12.08.18.38.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:38:35 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] net: cxgb: fix uninitialized variable in
 mi1_wait_until_ready()
From: mdshahid03@gmail.com
To: netdev-bot+sashiko@kernel.org
Cc: mdshahid03@gmail.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch, 
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
 pabeni@redhat.com
In-Reply-To: <179645158599.3146.11396515266545524981@kernel.org>
References: <20261204061548.59242-1-mdshahid03@gmail.com>
 <179645158599.3146.11396515266545524981@kernel.org>
Date: Wed, 09 Dec 2026 08:08:17 +0530
Message-Id: <179678389718.9478.18224210546643885860.b4-reply@b4>
X-Mailer: b4 0.16.0

Hello,

Issue reported by Sashiko is indeed a bug.
My question is whether mdio write hadling issue should be addressed in 
different patch ?

Thanks
Shahid.

On 2026-12-05 06:19 +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 0 · Low: 1 (1)
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The fix is incomplete: the same uninitialized-value bug after a
>   failed TPI read of an MI1 register is still present a few lines…
> - [Low] net: cxgb: commit message misspells __t1_tpi_read() as
>   _ti_tpi_read
> 
> Pre-existing issues:
> - [Low] All six call sites ignore the return value of
>   mi1_wait_until_ready(): mi1_mdio_read (subr.c:299), mi1_mdio_write…
> 
> --
> 
> net: cxgb: fix uninitialized variable in mi1_wait_until_ready()
> 
> This patch checks the return value of __t1_tpi_read() in
> mi1_wait_until_ready(). When the TPI read fails, the function now returns
> 1 straight away, so it never tests the busy bit on an uninitialized val.
> 
> > diff --git a/drivers/net/ethernet/chelsio/cxgb/subr.c b/drivers/net/ethernet/chelsio/cxgb/subr.c
> > index d4488e400bc6e..bb42155d273a1 100644
> > --- a/drivers/net/ethernet/chelsio/cxgb/subr.c
> > +++ b/drivers/net/ethernet/chelsio/cxgb/subr.c
> > @@ -255,7 +255,9 @@ static int mi1_wait_until_ready(adapter_t *adapter, int mi1_reg)
> >  	do {
> >  		u32 val;
> >  
> > -		__t1_tpi_read(adapter, mi1_reg, &val);
> > +		if (__t1_tpi_read(adapter, mi1_reg, &val))
> > +			return 1;
> > +
> 
> [Severity: Low]
> This is a minor changelog nit. The commit message says:
> 
>   Check the return value of _ti_tpi_read before using the value
> 
> The function whose return value this hunk now checks is __t1_tpi_read().
> It has two leading underscores and "t1" with the digit one, not
> "_ti". As written, the changelog names a symbol that does not exist.
> Anyone grepping git log for __t1_tpi_read later will not find this
> commit.
> 
> There is no runtime impact. Could you spell the function name correctly
> when you respin, preferably as __t1_tpi_read() with the trailing
> parentheses?
> 
> [Severity: High]
> Is this fix complete? The same uninitialized read after a failed TPI read
> of an MI1 register is still there a few lines further down the same MDIO
> path.
> 
> __t1_tpi_read() only writes *valp when t1_wait_op_done() succeeds:
> 
> drivers/net/ethernet/chelsio/cxgb/subr.c:__t1_tpi_read() {
>     ...
> 	if (tpi_busy)
> 		pr_alert("%s: TPI read from 0x%x failed\n",
> 			 adapter->name, addr);
> 	else
> 		*valp = readl(adapter->regs + A_TPI_RD_DATA);
> 	return tpi_busy;
> }
> 
> mi1_mdio_read() and mi1_mdio_ext_read() both declare val without
> initializing it. Neither checks the return value of the wait or of the
> final data read, and both return val unconditionally:
> 
> drivers/net/ethernet/chelsio/cxgb/subr.c:mi1_mdio_ext_read() {
> 	unsigned int val;
>     ...
> 	mi1_wait_until_ready(adapter, A_ELMER0_PORT0_MI1_OP);
> 
> 	/* Read the data. */
> 	__t1_tpi_read(adapter, A_ELMER0_PORT0_MI1_DATA, &val);
> 	spin_unlock(&adapter->tpi_lock);
> 	return val;
> }
> 
> mi1_mdio_read() follows the same pattern.
> 
> Every caller ignores the new return 1 from mi1_wait_until_ready(). So
> after the TPI failure described in the commit message, execution goes
> straight on to the unchecked MI1_DATA read. The uninitialized value then
> leaves the function, where before it only fed a local busy-bit test.
> 
> >From there it reaches cphy_mdio_read(), which only treats negative
> returns as errors:
> 
> drivers/net/ethernet/chelsio/cxgb/cphy.h:cphy_mdio_read() {
> 	int rc = cphy->mdio.mdio_read(cphy->mdio.dev, cphy->mdio.prtad, mmd,
> 				      reg);
> 	*valp = (rc >= 0) ? rc : -1;
> 	return (rc >= 0) ? 0 : rc;
> }
> 
> The PHY drivers (mv88e1xxx, mv88x201x, my3126) use that value for link,
> speed and duplex decisions. They also use it for read-modify-write of PHY
> control registers.
> 
> It can also come back through t1_ioctl()->mdio_mii_ioctl() as the
> SIOCGMIIREG val_out. That would expose stack contents to a CAP_NET_ADMIN
> caller.
> 
> Should mi1_mdio_read() and mi1_mdio_ext_read() check the __t1_tpi_read()
> result, or initialize val, and return a negative errno such as -EIO?
> cphy_mdio_read() already expects that. Should mi1_wait_until_ready()
> failures be propagated as well?
> 
> [Severity: Low]
> This is a pre-existing issue, not one introduced by this patch, but none
> of the callers act on the new early return. All six mi1_wait_until_ready()
> call sites ignore its return value: mi1_mdio_read(), mi1_mdio_write(),
> mi1_mdio_ext_read() (twice) and mi1_mdio_ext_write() (twice).
> 
> In the clause-45 paths, the INDIRECT_READ or INDIRECT_WRITE phase is issued
> even if the INDIRECT_ADDRESS phase never completed:
> 
> drivers/net/ethernet/chelsio/cxgb/subr.c:mi1_mdio_ext_write() {
>     ...
> 	mi1_wait_until_ready(adapter, A_ELMER0_PORT0_MI1_OP);
> 
> 	/* Write the data. */
> 	__t1_tpi_write(adapter, A_ELMER0_PORT0_MI1_DATA, val);
> 	__t1_tpi_write(adapter, A_ELMER0_PORT0_MI1_OP, MI1_OP_INDIRECT_WRITE);
> 	mi1_wait_until_ready(adapter, A_ELMER0_PORT0_MI1_OP);
> 	spin_unlock(&adapter->tpi_lock);
> 	return 0;
> }
> 
> mi1_mdio_write() and mi1_mdio_ext_write() also return 0 unconditionally.
> A PHY write that failed is therefore reported as a success.
> 
> The existing busy timeout (return busy with busy set) was already ignored
> by these callers before this patch. The patch only replaces undefined
> behaviour with a fixed early return.
> 
> Could this be addressed together with the fix above, by returning -EIO
> from the MDIO accessors when mi1_wait_until_ready() fails?
> 
> >  		busy = val & F_MI1_OP_BUSY;
> >  		if (busy)
> >  			udelay(10);
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204061548.59242-1-mdshahid03%40gmail.com
> 
> 


