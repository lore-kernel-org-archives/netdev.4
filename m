Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899190;
	b=FHgdoi1hLSks3x3bSRff/1Pme3NlMFBmzU0Gi7a8kvXC/rZsIj6Dvd0vg5SZ1/QIlLj+
	 iHzFUsEXCM7Vs7PaRaVcd658oNnfAhat+5WCBUrXphaa8fdz7o9FjlTOm8TdQK2exGHZ/
	 Pxj/68BojTmugIeome8td1S2HbhUewBTVDw7at1aBrKbrga5W/KzNfaoU4PM2qxrnHlmw
	 elw6Y5z6NjMB2nG2zd31l9Ff/6WV4U9gu/4IlqmwfDDMxUZMhYAgyrWdNcy/H5hnZcc2Q
	 D8QpDa+P4+RtbCDJqYNkLGHfcTL+NV5mta3MJUwQhUS7AEy7w/YizQUqrJmo8ZTj8Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pT0mD+xmhOrYifRJR9cldnZFLudBhZ7NGcC897wW6Ic=;
	b=Qf8sAgYkrr5WN5SoJ1stugAdJcgiUii+Bpxz5bZmy8EypScpX8J+gGiTATsc9h+coLUs
	 VqABeY14pd+8PUDQFkonRa2cIGLm390BUe8FqHF8CNYbLM1hwb2g3Z3jMVJWH5L0TvcFY
	 zgsKUXv2OEIGpw9vcSwP/NBXVN5+BQr3Stp6Uuv/N4gQzggvDB5V4BGCCtjBue45yH5ps
	 pxCC60olkshD9GeNyrN2rsQBUgXXJt/mf70KJ0bhVQdpMiMWq7UFqch/M3xuDtbQxEgMV
	 50S+yB5XXJUwwYzGWHJob6qKQXkbQqdJSj6wnZWUSVZEbUA/NYSys1M4d/PPO4SLTSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQGCOzOD;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468E9606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 468E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQGCOzOD
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso13720295e9.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899189; x=1797503989; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pT0mD+xmhOrYifRJR9cldnZFLudBhZ7NGcC897wW6Ic=;
        b=iQGCOzODKnLY8oeP7A6Lzi19ZOletydKO0DNqZhrQFRNvsPtY4DIb1LglY6e3md1k3
         8NobGUuBDlzmAz3iIj1smTCQyPVH/Wl2CiXQ7ezMWQ7VsmBMkHFfQAF071KU1gdfN0sl
         +otpjSPgk0GykRypQpoYSmgyZYM1gmD7TNlSK5fJlXxhrPHxflP/FcKogHLbx5xqQoqZ
         X9tTwaYQGGwlgm74TH54Czjr4dNfd0t/6f3y/QIYdpE8QQg7JyVAx8rLmTg9uHSLiLM0
         UCoXfNO7op7bjp5tywSS77ZTG7VRBM/Qx0B3KnOleS76arHNm+OTRQ/jiR58NhQhhL1S
         wbzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899189; x=1797503989;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pT0mD+xmhOrYifRJR9cldnZFLudBhZ7NGcC897wW6Ic=;
        b=cxrj8Tkate6CCdrrFiuTqKpCAYELA8IbmNfp8QpsZ2ljCVEc7YTvQTaWAqpP0BfkSD
         MTEehsoVMvq0LA8fSzFo8MvP9SLqsdaG7FoVVh1zI0VIHCFrd6L9D8MYygyquy1qDsoK
         duMZ0aXku+Idcg4F5Axg/vBYAdNegcIcdDXWpaSavnTxs7KklgA04jtMs08hyNlaXTGi
         /0wLgueGTm47QQngr7rbPBUKRzTzprZrTWLjf+vpLc7KJ5GYdWspDKOAVwcRGz5gATRu
         CSZU2DF6DBEPAbwBKOaxndFPbHZOL4yl5kpRGtM00e7rXnKC52QHO/Kt9BD1pYrAZGDE
         yhIg==
X-Forwarded-Encrypted: i=1; AL+hErGI3XNr59Upcx0FxMtfkqK/1o3kXcRjZO9CpZ3shylgQ/gFPiqDqY9AMfyfr0rDZhf4So00OEU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oul6VCtsXi6mFhRocRNui9zwfYNzv2U9QyiJLpeOD+T/uoDER
	mZ9183TCIcaMWo4wI6SApbA63/LNgWgvwEH4Qc/cNZtoz14TUMLcjQal
X-Gm-Gg: AZFdTZcKKnIpuU1S8be9MSMfe3OYkYpt8AFMlLWuLb+jkoUd+RC/6y79NwtswnNLNeI
	1AC66E3Fui8aRHr58z2XQ2bkv+Y2eY++TtvIGSXFhSWHYOwSYK+j/w/QLFExki4VCjXR/oIOkVi
	z9OIE9RpmViO66p78n6JWGC2dMMRtOmZK+E5mtEGDIZx0vdQgu77QwygrTAIMiT/9stA0uTDMD1
	hZa1jBGh4Wf1hK4fcDNsQLkDCdqG7/oFThWfFwa91mtnMcLjvzKsuN41LF5wkbPX6CPYM0VhGgi
	/8PrdCaQhiN8FFzisPwhX1jLbt6pS04opB5qwN7OsbgCRCRxNE/Q9uxm8GLWZGO178fNDm01dvc
	iKGgF9pJ9LPv51uXcDgToHct9mEeNgebdHfMBAWMyRyx+MlZyCCfIoLjZfySB1rfbnxg9XRlE/1
	emqmr9TCCbxi5ro+2B4z7AM4yCJ8r4l55WkouibeCK8+DgqMe+SZC/6JELQnAqBzgDbQWJHBLvz
	/R5pTP3JIqYImLtN0P6PZdN1fLWFrpauncdAXnVJe6MQtMlUVNFiI6i8BlaoS5qexV4DV43LDjs
	RuVegUrNh1dkSlVUurffYIVMZyeYcDGn0WvFNBeCyuK2ZIJBmVP3LqtLg22ILc/14g==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bc0ed5d961mr105524545e9.34.1796899188556;
        Thu, 10 Dec 2026 02:39:48 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4c3b95sm51899235e9.10.2026.12.10.02.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:39:48 -0800 (PST)
Date: Thu, 10 Dec 2026 10:39:46 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Usama Arif <usama.arif@linux.dev>, Al Viro <viro@zeniv.linux.org.uk>,
 brauner@kernel.org, jack@suse.cz, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, hawk@kernel.org,
 linux-fsdevel@vger.kernel.org, driver-core@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
 harry@kernel.org
Subject: Re: [PATCH 3/3] seq_file: start with a 4K buffer regardless of
 PAGE_SIZE
Message-ID: <20261210103946.7ba754b2@pumpkin>
In-Reply-To: <2026121025-yield-irritable-e7ea@gregkh>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-4-usama.arif@linux.dev>
	<20261210091812.3323044b@pumpkin>
	<2026121025-yield-irritable-e7ea@gregkh>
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

On Thu, 10 Dec 2026 11:11:11 +0100
Greg KH <gregkh@linuxfoundation.org> wrote:

> On Thu, Dec 10, 2026 at 09:18:12AM +0000, David Laight wrote:
> > On Tue,  8 Dec 2026 14:23:34 -0800
> > Usama Arif <usama.arif@linux.dev> wrote:
> >   
> > > The first read of a seq_file allocates a PAGE_SIZE buffer: 64K with the
> > > 64K pages of arm64 and powerpc, 16K with LoongArch's default.  With
> > > init_on_alloc, all of it gets zeroed.  
> > 
> > The sysfs code may well zero it as well.
> >   
> > >  Most seq files are far smaller:
> > > on a 72-CPU arm64 host with 64K pages, 99.4% of the 125K seq files
> > > closed in 10 seconds had returned less than 4K, mostly /proc/<pid>/stat,
> > > status and cgroup files, yet nearly all of them had a 64K buffer.
> > > 
> > > Start with 4K, as kernels with 4K pages already do.  sysfs still gets
> > > PAGE_SIZE, which sysfs_kf_seq_show() needs, from seq_set_initial_size().
> > > A record that doesn't fit grows the buffer by doubling, running ->show()
> > > again for each step, and a read() of a multi-record file returns about
> > > 4K at a time.  Both already happen with 4K pages, where nothing changes.  
> > 
> > I don't think you can change that copy of PAGE_SIZE unless you also change
> > all of the other places that PAGE_SIZE is used in association with the
> > sysfs_code.
> > ISTR that sysfs_emit() relies on the same allocated buffer.
> > So the PAGE_SIZE all need changing to (say) SYSFS_BUF_SZ before the value
> > can be changed.
> > 
> > Even after changing all the snprintf() to sysfs_emit() there are a small
> > number of files in drivers that need extra changes.  
> 
> Yeah, let's not go there please.  sysfs files are tied to PAGE_SIZE
> implicitly.  Let's not change that unless there is a real problem here
> that this is causing, which I don't see happening here.

I've a local branch that changed the argument to sysfs_emit() from
'char *' to 'struct { char c; } *' to find any places where the pointer
was misused (etc).
An awful lot of changes to get a kernel to compile, but I didn't find any
misuse (apart from some crap an amdgpu).
Having spent ages doing the edits I decided not to send them!
OTOH just changing the names to sysfs_buf_t and SYSFS_BUF_SZ would make the
code clearer, even if the definitions can't actually be changed.

Someone would need to do a scripted patch to pick up all the sysctl
functions that pass their parameter to sysfs_emit() for Linus to
apply during a merge window - otherwise the 'patch kiddies' will keep
generating patches.

David

> 
> thanks,
> 
> greg k-h

