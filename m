Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691179;
	b=fwF/mgAxRNF+3zY4THkpyTMZnH2K6iLqCQL0Im3knW5iHNpysQ+O7TQZc6x2MGQUBWYC
	 zljPU2YLtvlCOP+9MhQ0/jXKepv5DLfL3SGtNKyIAkbyNgL10OblAtfVAGRyS4HlP6awL
	 uqsMaLma32+C0cccsHapda5Xp5Ftdyqx9++KHCCSyvECjJZ3vVEcrxIoDDzjqzopnWl0n
	 vLVrF8p4r0W7OOo0QMtrDwNO5PEAAMVl9jtp2crL0cHhhWU+pAQrn2DZe2DeVVJUj38C7
	 55uL+q7+mnQomdW4TampDt9b0JltjTBOL6gYZ4RT19qWeoa5WHTEi50rBB6qKr4a0Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691179;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GWNoW6SlCLoxha8XWjiEZSfX/WFPcpODKklos0nET44=;
	b=0Sa4zcjcrfJTfoT3cML2AMcrCJAYWQbveKUFXlz2zHha7Hd/RG58JW1bvB/nYhvnKWN/
	 qACa5usjcuykfNq22MX6ftl8sM5Lun9YQ++n46sR4ahHfo9CngC/BC676rDAoc3E0zcXS
	 /uOIsC63viZxPEA0WWhhwg1o/MRse4NiS785rSc98rz0c7GQXGOy2q5RCqZNagvEMdPD+
	 6MSOt5UprabxF2xWywIHhmiInlDRJOjXytJpfcW3BzmWrjj3dPlVaXH/EZUp9gF3q/DIs
	 jQ1c8Ws7paTVUE0CzMnqcyhnDKYUMUKfS/+wKP9XM59/gKlSCtHTtJ1Vr3FuuauQw6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmBOAEt3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910C7606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmBOAEt3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB1C91F000D9;
	Sat, 19 Dec 2026 14:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691179;
	bh=GWNoW6SlCLoxha8XWjiEZSfX/WFPcpODKklos0nET44=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UmBOAEt3+p+p7uPSHVGAYfLFVpVMwXCtTzENzS6lOMRiWSAS8yEOHeROI1bOerMF6
	 rLraftgIlFc6xGqfIxdyPbvYOhoiJtf9ni3fjFFXkPUbF1PCyl1PPVpzCh8pX0AepB
	 89iqwmFlIdVtg5xqlNrrh5XmrD/sWJGFFeJUDLEZQ6xOlfuZBDszLbibey6DXqoP5n
	 X1vqNuBNzW/ho/TxEJqemXSSRjhXiulxpAZ3aR28KCeLhDV22RFse7nl63zNxWAp6P
	 6mWDvLVOiLReI234dv9Ufx0m9arhZsADhWU/ha7R14KBAtVMC6Z5T9DtzmsGnB5McR
	 zf4Vz8i7NUT/g==
Date: Sat, 19 Dec 2026 06:39:38 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Willem de Bruijn <willemb@google.com>
Cc: Ido Schimmel <idosch@nvidia.com>, Fernando Fernandez Mancera
 <fmancera@suse.de>, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org
Subject: Re: [PATCH net-next v5 00/16] Allow compiling an IPv6-only kernel
 network stack
Message-ID: <20261219063938.29ef2848@kernel.org>
In-Reply-To: <willemb.332bb7b19078e@google.com>
References: <20261213142444.4623-1-fmancera@suse.de>
	<20261216113212.GA1917794@shredder>
	<willemb.332bb7b19078e@google.com>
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

On Wed, 16 Dec 2026 17:56:43 -0500 Willem de Bruijn wrote:
> > > The main structural cost of this series is the code movement from
> > > splitting IPv4-specific logic into new files, which will make git blame
> > > and bisection across the affected files more cumbersome than a purely
> > > additive change. Where possible, IPv4-only branches were expressed as
> > > runtime IS_ENABLED() checks relying on dead-code elimination rather than
> > > ifdef blocks, to keep the preprocessor-guard footprint as small as
> > > possible.  
> > 
> > Not only. As I mentioned above, this series will most likely increase
> > the number of failed automatic backports, which will reduce the
> > stability / security of existing systems.
> > 
> > Is this series motivated by an actual production use case that cannot be
> > addressed otherwise? So far, neither the security nor the size argument
> > seems to justify the churn. TBH, it looks like the goal came first and
> > the motivation later.  
> 
> Thanks for asking these questions, Ido. I've had similar concerns.
> 
> This is a significant amount of churn and needs a matching utility.

Are you both objecting in principle or due to the high CVE count right
now? The fact that we support IPV6=n but IPV4 is always there feels
a little backwards in 2026. Maybe we can set a timeline for revisiting
the refactoring? Certainly doing this sort of reshuffle in the LTS
release would be slightly helpful (so v7.9?)
