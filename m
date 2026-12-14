Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283223;
	b=PeZzJVLgCY5pJq56VAHSzfjfgygJDIoHnLAIIT4BmWggvAgSCXzlMBhjyLqXgYH5YQuQ
	 IC6O6d43IKrhR+o8Nsok50F1pHi05JarXzD5h8BVA8zDjRXqbOLZxvjvVr2niTfyzXKMG
	 XOvAkDcXK00T2BPbK4IzaAjMixUV3uAND4m+rPShXpiWBvWXarRPNmNdmtums+9Elhfqo
	 /sT2PMuMVYdhrb/0kAdbwyQ+vpqL+wLkPKXJB+iBOL0xJWTGTCz7zfJMPVVeZduc4iBsa
	 rTNrVKNh3wZeIs/0eKxMKpjmdkzHy7jYP+IH9mNHrTNmp+Y5xlsEQ87x910WpbMI1LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hghI5v5ABICHb1cTi92t3mzvTDh6K/Btyr2oMu20bzM=;
	b=F66iFuDkq5Fjb2masggDtpkA0atYp6tp+S+87NV6VODYsZBQMJeUGU/XGQ+fw/0T44bd
	 z3DcZ7jukWQW3KlCha0PvF9c800baZVH2ex3nmnejyOl4QxnKFEo5CoMLP+8NGx+2ScCD
	 TMT6MuAm5Sn9SArW3MuM9GdznJRNLKvp4eoqEdIzAmHF0XvdHrPCZI7kTN7KKElzTHb5I
	 HwmBdfU4W0LCkV98QKmPU+Qhq2ngeNdj4CWPNwKvkcnCd3jXcWDOexJFmiVq+N3VucQ13
	 /w6pwf1w0e47ESlEWAhgsCyAX9BRg4Hi/iCTy3yeivfIuCbr69G2BAz21cztm1byzSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egX6U13n;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429C7606A321
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 21:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 429C7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egX6U13n
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so744105e9.3
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283222; x=1797888022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hghI5v5ABICHb1cTi92t3mzvTDh6K/Btyr2oMu20bzM=;
        b=egX6U13n0oCXxl2jgV1XGzUrKCHRs3w2Ra+f/QsIck1uSZIwdLnloYsIUAwii3+Vn4
         LwESUuUT2jwTiEsBLHFP0TsN/t9nMc83Mb96ELPxTMJkWrUztfFs+1aMKlQ2Cj3K0oev
         GfMTw42Z4TA1BhSAHVJanlyVjt9mjoBSQRZ7SoJMAoOgwx8w9Ah+qCdM0bOx7VLqEG6x
         OCXnVZwyPTB22vkTIEEWM9FPvLwTS/iOfTLsh0k8Sb5T4KHaFAILpzxzT35nl2t+zpGL
         1oHEQrwU7qS5U1yxeMWaniXYZQj8wnBGzAS2dmI7xRFH20X2R4WzuY5wuNYLf4fQQjI0
         tYOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283222; x=1797888022;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hghI5v5ABICHb1cTi92t3mzvTDh6K/Btyr2oMu20bzM=;
        b=VllqBmXkGRXHjO0mbUGWtKUXtRXMYBr1UC8kU6HLDw4w2xOYWnx6uND2rvr4xvfT0D
         mq6/Jqorqk/CGVulsYdw4j4IhaNv8xqadLVWjnsl6zCs4XXysT9SO2OZWnU2JTMZqHu+
         20ZYJNSeuX870m2STXv4jbAe+fNctc7nK4dqzHOyPQADmAyn0TpNGfRlQeEs7ImkQoBI
         riYm0ZLkRVC/wN2jXAdEdQOIKC2Vg/g2uGMrIIQGFPFtxvMpM0fpb0F7ZMPqjdC4scQD
         zDG5L2P3gs2U03Uf7Oi/2xuE3sgI7dyZ7MOuMLNmEWbD9mR+CIjpcCJbF4z6AC2Sougk
         nxvA==
X-Forwarded-Encrypted: i=1; AL+hErFxWs3QH1Xrw1DmKNSUuRWZH1sKv7j8hMJIwPweelYWScWNfMi23z0aR1CVSFdBSTrJPiTbzTY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WZbBPL4huchgbacQgA0vrO8SDemPDKcDMsEd4D/gGpWba3LTe
	ueBeOqOxU4Pt/TtgMzdHOpV8yFJC74W5Cr6+t179QmmB+KD5F0r7uRSg
X-Gm-Gg: AZFdTZeNH8ptG+3qKBdqXZHtMAaxkMrGx2kQswGmO2HoPV6Hc0w2QirAOwDgwsFkgMZ
	7WmEPJHAuPVN38qYRs2d70eH4pGZMNaYjx+Gl/mTMPGFpTbhk18UyWvdiAcHzAT5IcgA46tSrn8
	6uS9brRy6dl2FR2DIwTnyLy4pP2I4tv9OeBvEIEnRHt2VCimT2AJsURvl2t1gDjLYSDyRf03Ybp
	AM33BydYKLIQYdUt4Qkm0ubdbzWgMbBDqUL+bbIQxc4HXijF1zpIIffr7GOSYBGwTicdgh56YHx
	K07mHRp6fMKaMZABZy1dc3CJd2R6nhBUFXAhnIFm6N/rxp1UyXbolOyZKPuJCreM4pQg3z2GAiE
	C8G8VoSYITGxp2ZSlRWsf2QIoEZXxYtB50lW78BeV4tLrmuUYm/mEbqmM7mJ8lELnkQ8DwrYyM6
	75+gAnYE39lARU8jc1k9KBq76X75978QPBA+zCIeUM+ElZxN4YidZHArz40072My0rvpAFX9GQ0
	GnjrpQwzu8g4k+oBCjg2X17X36J5zHSJ0s8BH+0HXfUYfbwW9nvRhyJiwIIG+ECqLgVxDLQcgCy
	odS03EtW5bxDrPyoWrzMNK2Qw+MUEq3OylVG+QcouZ6voLSfw8j3guvxJ+CzOVDukQ==
X-Received: by 2002:a05:600c:4f83:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bc368b45f7mr125804635e9.20.1797283221198;
        Mon, 14 Dec 2026 13:20:21 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm24967075e9.6.2026.12.14.13.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:20:20 -0800 (PST)
Date: Mon, 14 Dec 2026 21:20:19 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz,
 gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, hawk@kernel.org,
 linux-fsdevel@vger.kernel.org, driver-core@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
 harry@kernel.org
Subject: Re: [PATCH 2/3] seq_file: let the opener choose the first buffer
 size
Message-ID: <20261214212019.596f77d8@pumpkin>
In-Reply-To: <20261214165931.3288986-1-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-3-usama.arif@linux.dev>
	<20261209112535.1abd1229@pumpkin>
	<20261214165931.3288986-1-usama.arif@linux.dev>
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

On Mon, 14 Dec 2026 08:58:50 -0800
Usama Arif <usama.arif@linux.dev> wrote:

> On Wed, 9 Dec 2026 11:25:35 +0000, David Laight wrote:
> > On Tue,  8 Dec 2026 14:23:33 -0800
> > Usama Arif <usama.arif@linux.dev> wrote:
> >  
> > > Let the opener set the size of the first buffer and have sysfs ask for
> > > PAGE_SIZE, so that the default can shrink without every sysfs read on
> > > 64K pages going through 4K, 8K, 16K, 32K and 64K buffers.  Unlike with
> > > seq_preallocate(), the buffer is still allocated by the first read or
> > > seek, so sysfs files that are opened only for writing, or never read,
> > > don't pay for it.
> > >
> > > [...]  
> >
> > If you make the function allocate the buffer then, IIRC, all the 'pre-alloc'
> > code can go away for readers.
> > That would let a whole lot of 'slightly dubious' duplicated code
> > be deleted.  
> 
> seq_set_initial_size() doesn't allocate, on purpose.  kernfs calls
> ->open for every open, including O_WRONLY ones, so an "echo foo >" to  
> most sysfs attributes goes through sysfs_kf_seq_open().  If it
> allocated, each of those opens would also allocate a PAGE_SIZE read
> buffer it never uses (64K on 64K pages, zeroed with init_on_alloc).
> Today those opens allocate no read buffer.  Checking FMODE_READ would
> avoid that, but for readers it only moves the same single allocation
> from the first read to open, which is what seq_preallocate() does.
> 
> seq_preallocate() is in next, from Christian's procfs work.  Moving
> kernfs's ->prealloc reads over to seq_file would be a separate cleanup.
> ->prealloc was added so md's userspace metadata handler can write its  
> sysfs files without allocating.  Reads share that buffer only for
> consistency, so the write side stays either way.

Wasn't the write-side buffer size and allocate added earlier.
I thought the pre-alloc was done for reads and always (currently) uses
the default buffer size (probably explicitly).

In any case being able to request the buffer be allocated would solve
the problem the prealloc code fixed without requiring a separate interface.
(But I haven't tried to code it.) 

Maybe I need to re-read the code - especially if there are changes in 'next'.
I had some ideas to make it all a bit more 'driver friendly'.
It particular auto-removing trailing list separators and adding a final '\n'.
But annoyingly I found one place that puts binary data through path that
usually uses sysfs_emit().

David 

> 
> > Once the buffer is allocated (by open for pre-alloc, or the first read
> > otherwise) it isn't freed until close - so it doesn't really make much
> > difference to the amount of kernel memory a user process can keep allocated.  
> 
> Right, the series doesn't try to change that bound.  What it changes
> is the cost of each open and read: 64K allocated, and zeroed with
> init_on_alloc, for files like /proc/<pid>/stat that return a few
> hundred bytes. 
> 
> Thanks,
> Usama

