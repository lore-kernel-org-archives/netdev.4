Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966904;
	b=gTgmlf51kaIMUk+EDnpm6VNipXPk/EpO+adyN6QXc63yljQz0ku6kD7yH0a/m0yZ0UXW
	 E3gXBGoH3eha8LWB59bGGdhuGpHmxxmaOSz55hfvdyLFFg0xuxYriQjMoJZsuLi4iLUPH
	 hrVO2rmI/Dz9cl4Xz/7EWhqAi5B3Iqqrfv3NU6FgYWjoO0xI28jm76dX9XI2qOfPWhzOv
	 dnI/p4QSRF/dte/9sY1WcxKpO7J2huItyTZOH63l9eHu9jXN2YxSIBPv/EG+kTXVNmkEv
	 IAfBUTfrGX9CC61koD+NT6bxd2pZ9dvU6/LlssfVuSMwrHAOtD2lX1t//EgqMGlrt9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966904;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Oa2c5Djf6+YpTUaDW48xKmVUMiCPyDoebQ88SrepSKQ=;
	b=tB2bnFPMXPCczR9YpPmz/yXfVEbzFOwXdZPJzRDYsJMdcItjBAHlz5khacTeQws+6sqe
	 KhVRVG1t9UfmteqSa37WPlHE021PCA4718idRqcJ1w2cLa28Q/fzrsDKiQedu5TXkrt+P
	 +OzUvMaXu8qsWLOySS2BJwHOQ2B/hKO1tBvz6RYpn+/rwcBBSxajacQ8u3yDH1xiqmGQq
	 W1FYoYpI/Txhi6GQvII8z2Y+q2iunh3uDqCdIuYcSmmHzr4CadDaV9sll8ZCsSPf676f9
	 xO1cQdyfPXGsZZEfthUAAU3vbQMEh0B7OnCJLw2pqDd9MdiutvmZsu6EwP7rXAvCMKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAJTnKb+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0AF606A690
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 19:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAJTnKb+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B3721F00ACA;
	Tue, 22 Dec 2026 19:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966904;
	bh=Oa2c5Djf6+YpTUaDW48xKmVUMiCPyDoebQ88SrepSKQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NAJTnKb+XvjfZcD7uLI+sl74vfKec+tHHV5t+o9KXARO4ikxgofI4W3v2lTpJFSoM
	 ZtGLgVCKfn3ZB3dD5D5Rmu+CE3QzHZCPgPfoeXOHeVQEFrGfHHy13eY0n4DJt/gx8D
	 u6BWBWIGnKwtmy2E1VbzjwNVENNNgS+pnMCEoZF1OdgBKfKMXbawzUjGtggyQNGN+V
	 FsYbFAReRiNG774krn9R/VuGUrfCU6TCTyu2GPvkXWZ6fzRtuVuB/DhFEEAUQ9NKtf
	 4Pcd14O4lXBQL9yWqTlX6KTC+0QGg5XKKRjBIuOTQ9iHQvvfTIkGziFw1wedr7ZLTN
	 tkACoQTwvfNYQ==
Date: Tue, 22 Dec 2026 11:15:03 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Juanlu Herrero <juanlu@fastmail.com>
Cc: netdev@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, Pavel Begunkov
 <asml.silence@gmail.com>, Mina Almasry <almasrymina@google.com>
Subject: Re: [PATCH net-next v3] selftests: net: make iou-zcrx area size
 configurable
Message-ID: <20261222111503.054c7f82@kernel.org>
In-Reply-To: <20261221-iou-zcrx-area-v2-v3-1-ac5ae7991a85@fastmail.com>
References: <20261221-iou-zcrx-area-v2-v3-1-ac5ae7991a85@fastmail.com>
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

On Mon, 21 Dec 2026 12:26:03 -0800 Juanlu Herrero wrote:
> Add -a to select the ZCRX area size in pages, defaulting to 8192.
> Together with -d, this allows registration testing without traffic.

Sorry I didn't read previous versions but you say it allows testing
something but there's no selftest/cased added in this submission

> Cap refill entries at 32768 and round up to a power of two before sizing
> the region, so non-power-of-two areas work without oversized rings.

## Form letter - net-next-closed

net-next pull request for v7.5 has already been merged, and therefore
the net-next tree is closed for new drivers, features, code refactoring
and optimizations. We are currently accepting bug fixes only.

Please repost when net-next reopens after January 4th.

See: https://www.kernel.org/doc/html/next/process/maintainer-netdev.html#development-cycle
-- 
pw-bot: defer
pv-bot: closed
