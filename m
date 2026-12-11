Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007434;
	b=Lsh9k4LNDkPvbPLld27kBnSZH+VgaFpobgrF6KELVQgiANBBDhL7xEcpz12B4nueGsMO
	 PWfkB3zNh1OhVStBy3War3c03yOFAk+FdWtUHk5wlk3028lN26jB6Jb0+h39k4NqY2+Hi
	 Fo+aeOl4cUqjQLn34nluLh82ckMvR4WAaIs5zTOl0RZwGZefE8zbdW61O7kHH4S1TquRX
	 YSsBs5LJA0Hk87ihkjdWnHNEYonRSvAHuZwR0Cv2c8W5hyi9HNuUhXxzHtDHXanw2/fiw
	 3dzi39uq3j0vZi69W/JUJ7DWjvoxhv/vcs0UtwShW/CmvpT2Rj+0pfkhgYHQVk9RxkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=km57+1xIVeUIAXqdwePzaEgVSyFn2x2BLD9IsJCtffE=;
	b=ixWp1C/GZBGocali+guOZZUQ2SSLx6dZj0quQpsJaBt3I+TR99x/px4IViVVD5okHau6
	 otGV2AkDDBcbQGZgDd0CQNcLWQB8q+cgbAe9VXSS2tHWpROOrFJclHGQ9J+06gPRgVF9/
	 s33Ieh7/3rwC0jnfZEvY93TLN/FLiMqFQhOGPXCUh8Hqj0WKsIGwberz9t7k7r9Wka1vd
	 2dcyEqjxNTwu2h3Lu1p33/7g4cqNMj3aNjfmVHUqQdQTX0Dy54Dknr2NQ09QfGDdE0+TC
	 A2WGOP3TUCdcUWq1xuYUAFb78ShyNHmujpcwOndYYEZ9jePJkvpHgO8pbm7YqK8pihw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxO7PU4I;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19AC2606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19AC2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxO7PU4I
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso5075905e9.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007432; x=1797612232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=km57+1xIVeUIAXqdwePzaEgVSyFn2x2BLD9IsJCtffE=;
        b=gxO7PU4IYmV4FhPHNlXLs769OPl/3wFlgjO9tl5jixU1XNWkpDHCuoWKb5SqA6v8k0
         xfmwsgaLmz1AE5RK6BNtEBGctRK+5kSgHRDEJ5Mv5SFtJsfn3W6AK0jtPx9ZApBphJ9Y
         989CzoK7mhC8PdRkX7Ctvpjk+6b4f9SJdcYjhEvSP6LuFbhwoJTdST6QFThK2WlB4Vw2
         lV2quLFWfhpNMALcObOdY2O7ZIOEW5xfVctDJWyAjC/0gmz/CGcEyOOeqsjAt/4mqZeM
         6XmosIDgaY6Aj+1adZVWsAu6402fDNl4gwXUIM73WbjU7NEe9IgrC2apDOA6va8Ddk5I
         DGsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007432; x=1797612232;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=km57+1xIVeUIAXqdwePzaEgVSyFn2x2BLD9IsJCtffE=;
        b=JxdT7GxeMaN0pXkMlRG9Sqvu/alMdDFye03T7sFVMOCtBLUnjkAC3px1KC82ZX9dYp
         xMXiFosMsLaEv8IDaceG+871+owT3g0AjD3uoEolC3cSPJhfzCMhsQ9R0M3liHIfOTD4
         ocqwXUzm8bjxeSZUxUWnT8chTLhwyd5TEbeEuxAhwXMjI26sw5BeK7J6NIVyJTOMCavG
         BDRsKYfsR0K8zRlt7mEiBIGSEfu843TGhdoQJeTC4lEGmx6+5BorkZuQXdeGxaXjXp7m
         qnwLQ+NuIcG3sVj5r4DUD+coGNvQ9QtE1eyyRMYIvvNHUKSBFk8VB3QEGLE6G5f6XPmV
         IZ6Q==
X-Forwarded-Encrypted: i=1; AL+hErH+8fxrX9abayRtnkSR5/r5p8pS5JhayEzPsbVMBVOBic9FOWkO+/wUIFD4sq0i7XUw6pi7bGc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8c/JUWIURLuta1R+Um4gOhGZYdhg9HaqGxEDZ76VmM7R/UloZz
	Qw072GQEi10FMZSJKeQkPg36IEQp1DF4G5iyLUX/q79qSd6mNBfxKWd2
X-Gm-Gg: AZFdTZfuueupi7jLOK/DZc0zBVgq0V1xgzm4W68UDoZKEwa1Nei9fEbXde4WFpRD7TN
	Elhhs7GpTi2do9J/X2XDFV3ZjToExl0dQi1Cwx5RbuyRIki0FRiY1ZPgSGrZtZfyPHw2+ILcea/
	LHOX+FIV9sGQwRR2rgzPIqRJBtQmZ8LSFI9EwN6QbvAFDAVmWCkPByeOhPR++TqikuNXoep5m/T
	XDht2wU6lr/1rwHlq8LH2ufkeRuJyOs5LS69scmJMaWczS59/9ifVGFMzUXj1M+pOOn7yhCo5LH
	OPtYL/oYaGiburLYOakNxXTJuMKnQZLDJKLcQ8FyocF+I4iB9cDUE8TxODgvRvwI64yxPOQcMml
	YW1emd0IOH9Q37DlUinSsp+Oy2nE1B0Ited07PfB7iURVi2KcmSyIIwHA8nOxDQf/Kzz2F1yRzw
	xKKpqtwRtFJxlSgANSgXB4JVeVLBShs4f35sRet5KoCIqIeh5/JMWKsKLja4iW645RO7qTiQqLc
	YZxo+5GLyPZNxqg5iGHyAuQfkXbHRLdNt/blNmuNiK5PeWgu5Ozi/2IvxJNnbBWMacUSdfKMiyX
	eDg/XS4wbqYIBswjoiLJ8WOx5WtDUehEAhClVoYlVmUT2iiSFO2SvjSdQaFuaYoGdA==
X-Received: by 2002:a05:600c:4f95:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc2c80de06mr43559735e9.3.1797007432264;
        Fri, 11 Dec 2026 08:43:52 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e65sm6738456f8f.17.2026.12.11.08.43.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:43:52 -0800 (PST)
Date: Fri, 11 Dec 2026 16:43:50 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Chris Mason" <mason@kernel.org>
Cc: "Christoph Hellwig" <hch@lst.de>, "Keith Busch" <kbusch@kernel.org>,
 "Sagi Grimberg" <sagi@grimberg.me>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org, "David Hildenbrand (Arm)"
 <david@kernel.org>, "Josef Bacik" <josef@bacik.io>, "Hannes Reinecke"
 <hare@kernel.org>, linux-kernel@vger.kernel.org, "David S . Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Willem de
 Bruijn" <willemb@google.com>, netdev@vger.kernel.org
Subject: Re: [PATCH 1/3] nvme-tcp: copy data if splicing it fails
Message-ID: <20261211164350.26b2008b@pumpkin>
In-Reply-To: <bb67cee6-3294-4556-82c1-fbba56794847@app.fastmail.com>
References: <20261210192717.31744-1-mason@kernel.org>
	<20261210192717.31744-2-mason@kernel.org>
	<20261211064715.GC26950@lst.de>
	<bb67cee6-3294-4556-82c1-fbba56794847@app.fastmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 10:00:13 -0500
"Chris Mason" <mason@kernel.org> wrote:

> On Fri, Dec 11, 2026, at 1:47 AM, Christoph Hellwig wrote:
> > On Thu, Dec 10, 2026 at 02:43:02PM -0500, Chris Mason wrote:  
> >> nvme-tcp corrupts data on disk when writing a page that has reached the
> >> folio refcount limit.
> >> 
> >> TCP refuses to splice such a page, so nvme-tcp sends the PDU header but
> >> not the data:
> >> 
> >>     nvme_tcp_try_send()
> >>       nvme_tcp_try_send_cmd_pdu()   /* sends the header */
> >>       nvme_tcp_try_send_data()
> >>         tcp_sendmsg()
> >>           skb_splice_from_iter()    /* -EFAULT */
> >>       nvme_tcp_fail_request()
> >>   
> >  
> >>  		bvec_set_page(&bvec, page, len, offset);
> >>  		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, &bvec, 1, len);
> >>  		ret = sock_sendmsg(queue->sock, &msg);
> >> +		if (unlikely(ret == -EFAULT && !copy)) {
> >> +			/* TCP can't take a page reference, so copy the data */
> >> +			copy = true;
> >> +			continue;  
> >
> > Meh.  We really need to fix this shit in the networking core.
> >
> > The callers literatelly do not give a f**k if the underlying code does
> > zero copy or not.  We just need a notification through say
> > kiocb->ki_complete when it's done.  This whole mess of networking core
> > randomly refusing operations for no good reason just creates masses of
> > boilerplate code and bugs in the callers.
> >
> > I guess until we get this sorted we'll have to live with a fix like
> > yours, but this really sucks and probably shows up in tons of other
> > callers as well.  
> 
> I'll do a search for similar problems and see if I can mock up a networking
> side fix.

I remember some other c**p being replicated from TCP that strongly tied the
callback for an skb being freed with zerocopy.
The latter requires the former, but isn't the only plausible reason.

David

> 
> -chris
> 

