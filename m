Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657601;
	b=ITnV9qMD3DVmCFYwCd8x/OMb/mBfHwWhtFLlQxUg6YgS5MTejn3w1tXsLvLAA5bW4AmB
	 k4HqDKNrn7IIaE1fzcdT0TzbOFyMci8jM9YzRM33kiYTbN/UMcAaGMUG1J2kZmAO8NQnC
	 y5k/IY5BO5vJBGHyLm37jmDd9tsIFjYI7or4DbUgwFpNBPXwH4i6FQ3WeWC3mQ+kZJ5q8
	 thipVlqkL05tp0FoFuOGsEAL9/aOEtaPqlU+8sp0txTnXpWTD19YGOGB/l8ppiLecSfJh
	 HMS8JkKIXRROfL+f9qovghym1AHdW4ZyrnQ//tpfnIhAAP7OlEOdWcsd1ExGdLoIbcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657601;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sYU6FOAZ5FqkDOjlYNO1TxFg9bfGDImvEiLXhTCw+q0=;
	b=WLOrUwVyHJFxzvLwnF1m52NQwXZr7P8s8r8Uz0wWMRZunheDToGhY+LsjFPdhCfvdOBW
	 VeVljBclwfXDrqH2pl7827PIYqVaVhNhb0fc43XA5BEbHgr3rbQXqHQakRfwonn9sqUUM
	 D/QGbum4hxO4JN2rovCJxzTrZOHuljZLRZl0vfhveGS5V8azPAYeTc9qqL1HouWsKHAck
	 pXAs+hmORflS6kI90ZiLDo8l3nCL2jUwbc58QSm2yN1KZlYAo24vX2tdrEXyfWWiWJtor
	 M2iLCskwrD9cUNSBJf1ndRtqAuQqv+LJrVaFojGCZzLHRKW2kY/N4K2uq+oLMtxhg8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyvBEtFX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E684606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 19:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UyvBEtFX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1C221F000DC;
	Wed, 30 Dec 2026 19:06:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657601;
	bh=sYU6FOAZ5FqkDOjlYNO1TxFg9bfGDImvEiLXhTCw+q0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UyvBEtFXcyNPXq6wz3wxmiCSBAcQvWDpK34iWoKIS8hQ6CSk2Rb+mxT0sGchOLjV0
	 xR4/GYu6Zt3vygdVunYfnGIyz85iZcwAnmaMukTMURh7a37dKzPKuFlT3ohXeG2Dee
	 AEKAV/dfDqg+RsScD4A20OfwTFjhlske7E/Kq/IALd1J8mJM2ID/07BiKAOoCZcXFR
	 3E71QjSeQ/kTO9FOzo0mDDxnT4adrmSRjf/fzRs9LnhT7eI3dhlb82zyz0itUe3HSA
	 IENqm8iSw8fQ3RKcnpV5gU4OHWaxRza+c6SrQPKOR/0MZwXpHclNJoV8W2qZd1U8eM
	 VI/ecoxlkZgxA==
Date: Wed, 30 Dec 2026 11:06:40 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: James Clark <jjc@jclark.com>
Cc: Ahmad Byagowi <ahmadexp@gmail.com>, netdev@vger.kernel.org,
 richardcochran@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, vadim.fedorenko@linux.dev,
 julia.lawall@inria.fr, lkp@intel.com
Subject: Re: [PATCH net] ptp: annotate the EXTTS pin configuration lock
 contract
Message-ID: <20261230110640.5e628b8b@kernel.org>
In-Reply-To: <20261228014446.762342-1-jjc@jclark.com>
References: <20261227-ptp-extts-lock-annotation-ahmadexp@gmail.com>
	<20261228014446.762342-1-jjc@jclark.com>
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

On Mon, 28 Dec 2026 08:44:46 +0700 James Clark wrote:
> On Sun, Dec 27, 2026 at 12:47:17PM -0800, Ahmad Byagowi wrote:
> > Annotate ptp_extts_enable() and propagate the same requirement through
> > ptp_disable_pinfunc() and ptp_set_pinfunc(). The sysfs and ioctl entry
> > points and event teardown already hold the lock. Keep the lockdep
> > assertion and leave runtime locking unchanged.  
> 
> I built this on net 38541e187605 with gcc (arm64, W=1) and with clang
> 23.1.5 (x86_64, context analysis enabled for drivers/ptp). Neither gave
> any warnings.

Same.. I'm going to say: let's hold off on this.
AFAIU the compilers can do deeper analysis than spatch and don't
need the annotation? I certainly would prefer not to sprinkle
these annotations if compilers don't need them.
-- 
pw-bot: defer
