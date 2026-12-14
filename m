Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267576;
	b=KA9IQjqJZH/tyEa5yLnaw2hB5R0sdvGf9KXrMlFeBYkqQx/pBBNlIhRXJqCFdVrHOOd2
	 18Aoboupx+w0KNz2iy7XkWQpS7Tz+yLkl2LUzwYyFfA6dJRVZVf7f8daIIqOD4KPX9ySk
	 ZjZNCtyDLYISHnjSNoCRLTTEfJZjGkE+QLIEeMMyXE/0G0cTgTYBmxWqVHoTXRQiqFRka
	 M+Wd9myw+udFXcZ29DkI308gOwEJRuAHrYsyg6xXYFlh5BMUd32tO1f5ulMGY9hL+7iZR
	 a0jYGa6fSfpSl5fK5LPNlpfNluoQw56bPdoWV5BwtwgBs1Kzmkfj2pJpXb7mrEL/JCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267576;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cj4QDY2Jg2H1QmU/6dQToyKy3TeTDqB17kYkmf76TEk=;
	b=jT43O436qCd7c8LyYiQeC5ZJIq54AFEvqTfXJNE1zYYXalhvjxEvS3W/v4GNZiKT4Jxz
	 bIu6JHfaWKmB9JgmJ1kcJr1Xd8WcDLFNaCmKXiS/jyDKQsK/0SrU4u7Sjpcbw8Rv+CWn3
	 hzk8e0xvN5isknwPN3aIwkR7qwmDlXkXOLPEe5rzixX7PvNfcVE0IQZIIwI8zXt7JjmkD
	 d3oNHwl63O4U0QnMIzxr3YOxIyaYRv3gbx1IO69najtn/K8SY3hYBKteaA0Ay4kM6h95x
	 G8e6RAxKj7GV88mXomber5QL1GtRKC3SNs5CgBoGf2eO3JKgI+5aTa84PwFD2am5Hjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wWup7qxz;
	arc=none smtp.remote-ip=91.218.175.168
Received: from mta0.migadu.com (out-168.mta0.migadu.com [91.218.175.168])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC38606A338
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC38606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wWup7qxz
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=m+tCJSGB353VtoqA+/FBS5XBsCX8J9FTCq3GsE3kvWU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267573; v=1; x=1797872373;
 b=wWup7qxzhyLLq4WqyguzYXHg15fQnewK0/fewvBGLFiL0diWjbsJlO59NS4o/uJL2W8R+W5y
 dyHp5YsJBEPIXfW3WnKTt7vN6gF5GMC12EK47mQ7o2iO4T5duuS4lFsyb3T0qor3RXPxVZ0JtrJ
 LQCzLogOT/VnKpgmPSR62S/Q=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 3bd7935c75656fb6;
	Mon, 14 Dec 2026 16:59:33 +0000
X-Mizu-Trace-ID: 3bd7935c75656fb6
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: David Laight <david.laight.linux@gmail.com>
Cc: Al Viro <viro@zeniv.linux.org.uk>,
	brauner@kernel.org,
	jack@suse.cz,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	hawk@kernel.org,
	linux-fsdevel@vger.kernel.org,
	driver-core@lists.linux.dev,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	kas@kernel.org,
	harry@kernel.org
Subject: Re: [PATCH 2/3] seq_file: let the opener choose the first buffer size
Date: Mon, 14 Dec 2026 08:58:50 -0800
Message-ID: <20261214165931.3288986-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209112535.1abd1229@pumpkin>
References: <20261208222408.67218-1-usama.arif@linux.dev> <20261208222408.67218-3-usama.arif@linux.dev> <20261209112535.1abd1229@pumpkin>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 9 Dec 2026 11:25:35 +0000, David Laight wrote:
> On Tue,  8 Dec 2026 14:23:33 -0800
> Usama Arif <usama.arif@linux.dev> wrote:
>
> > Let the opener set the size of the first buffer and have sysfs ask for
> > PAGE_SIZE, so that the default can shrink without every sysfs read on
> > 64K pages going through 4K, 8K, 16K, 32K and 64K buffers.  Unlike with
> > seq_preallocate(), the buffer is still allocated by the first read or
> > seek, so sysfs files that are opened only for writing, or never read,
> > don't pay for it.
> >
> > [...]
>
> If you make the function allocate the buffer then, IIRC, all the 'pre-alloc'
> code can go away for readers.
> That would let a whole lot of 'slightly dubious' duplicated code
> be deleted.

seq_set_initial_size() doesn't allocate, on purpose.  kernfs calls
->open for every open, including O_WRONLY ones, so an "echo foo >" to
most sysfs attributes goes through sysfs_kf_seq_open().  If it
allocated, each of those opens would also allocate a PAGE_SIZE read
buffer it never uses (64K on 64K pages, zeroed with init_on_alloc).
Today those opens allocate no read buffer.  Checking FMODE_READ would
avoid that, but for readers it only moves the same single allocation
from the first read to open, which is what seq_preallocate() does.

seq_preallocate() is in next, from Christian's procfs work.  Moving
kernfs's ->prealloc reads over to seq_file would be a separate cleanup.
->prealloc was added so md's userspace metadata handler can write its
sysfs files without allocating.  Reads share that buffer only for
consistency, so the write side stays either way.

> Once the buffer is allocated (by open for pre-alloc, or the first read
> otherwise) it isn't freed until close - so it doesn't really make much
> difference to the amount of kernel memory a user process can keep allocated.

Right, the series doesn't try to change that bound.  What it changes
is the cost of each open and read: 64K allocated, and zeroed with
init_on_alloc, for files like /proc/<pid>/stat that return a few
hundred bytes. 

Thanks,
Usama
