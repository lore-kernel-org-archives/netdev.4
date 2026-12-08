Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769754;
	b=klJKzK0t4LmnyXptkalnKDygLoaeC+o26OuP4K7dbimDy5dLnLvjTUU6cRJjGfvwY9u5
	 unJNnqALIy8CyoF29zMGMPRwuRc/NGUSxOUskYCawR4tZw5jbj2RuQkIKXI0x8bhh2ZyK
	 37vFW43Ii2hkhltcFxTS6Q2nGMOOt1gyRoAl95WjekuM9sX/pBpC3R8E9QUpR8pk8my4v
	 vKYAwxNHWQYPh5xtLXtR3cNaHDOPAww9/VAIuFXJ5BZ5i1Yuck/1Vr5FeBrdNuppdWrGZ
	 szNkEuAXLyXa5+Icg9EoBJ2VvHNErlCkJqcwjcixM6ZEkoRXNC+39tjaIHxE5tm9UhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769754;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kgberpxm1ehXhKPGqGOVSURGzDBWOXZBG33fz8f3tek=;
	b=XDjbA5IT3ZW4rn0wnDX06RmNUjv+NuVI0cxBCICnzcaTML3aUGrZMH6RGh8ST04JN/3o
	 N2CgnciOmlr/Xx4MegWMXm+7WGCMPrYDZScydspcsdN7yUkC4ZlEQ66zX4khGnHYIRo3D
	 GRAoTMl3m2D2vZP0E8u7Ut50RhqV79RN2/9oJHggI0cYlbGfMcpS5p/BcY5QZ+N674+G6
	 TphTCzF0sFjlSApCBUWP4l7P5AKGIofvjQCv/UVcprVqxK2Tbx7yNNcHPcafAftC4jZzI
	 ay9MNYet04Jn9uLhmmuCYyy+kLNaoVNSIGBFSOfHFROmbF8wEus3oc1c/Lx1Gma9qRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="KF/3za7g";
	arc=none smtp.remote-ip=95.215.58.205
Received: from mta1.migadu.com (out-205.mta1.migadu.com [95.215.58.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74792606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 22:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74792606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KF/3za7g
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gQVGEcgDEfFwq8OqDrHTaPE16fpyj4fAAUj8kxBNpTg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796769751; v=1; x=1797374551;
 b=KF/3za7gmV8A8PsW0KfX2mA6Mys/YaYWQNUfjSfxQtH3yGt8OzxC6OqvD/e1bg5GbP3hbOIb
 jKu2vNW0VOdax1zWzFcNOsMW82TjsQgDgFPpWNrIsA+QZt1834/kF7NNJwMn4vQ3/LFmbqgyXAH
 IUM2AU7yDUXH2c1SdZXCIj+M=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ebd4020d1c47cbb4;
	Tue, 08 Dec 2026 22:42:31 +0000
X-Mizu-Trace-ID: ebd4020d1c47cbb4
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:42:26 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz, 
	gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org, johan@kernel.org, 
	pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, hawk@kernel.org, linux-fsdevel@vger.kernel.org, 
	driver-core@lists.linux.dev, netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com, 
	kernel-team@meta.com, kas@kernel.org, harry@kernel.org, ryan.roberts@arm.com
Subject: Re: [PATCH 0/3] seq_file: start with a 4K buffer regardless of
 PAGE_SIZE
Message-ID: <axiHbWpky_AGlM-B@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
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
In-Reply-To: <20261208222408.67218-1-usama.arif@linux.dev>

On Tue, Dec 08, 2026 at 02:23:31PM -0800, Usama Arif wrote:
> seq_file allocates a PAGE_SIZE buffer on the first read, so with 64K
> pages reading /proc/<pid>/stat or a cgroup file takes a 64K buffer, all
> zeroed with init_on_alloc.  On a 72-CPU arm64 host with 64K pages,
> 99.4% of the seq files closed in 10 seconds had returned less than 4K.
> 
> In a 64K-page KVM guest on such a host, the series makes an open, read
> and close of /proc/self/stat 15% faster (2840 to 2405 ns), of
> /proc/self/status 11% faster (3923 to 3480 ns) and of cgroup.stat 14%
> faster (3075 to 2638 ns).  Nearly all of that is the zeroing: with
> init_on_alloc=0 the difference is under 20 ns.

I remember someone from ARM (maybe Ryan Roberts) had a big series across the
kernel which converts PAGE_SIZE to SZ_4K for similar cases. Maybe someone needs
to push that work again.

