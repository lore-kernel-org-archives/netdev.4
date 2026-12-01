Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128878;
	b=DBmvxGncLvTbxIy9hw23fUIWXmfJLF89t0HGZlwVvIGIY1Vv1NJs773Gb2+jcKB+R0oJ
	 PoC+Ap0EhmqNCl3EtuvXMiYwPMnOsMXuZg2bawKRKig/8hQAmSfLLxQ0dCY3gmNp7y8fh
	 VckxgdHA1rDfWraaP63Yn0+OQoikqXl8UfeTcwbyJLcvqVBf+8ZWrnc51iu+0f+VbOVZ1
	 bz5/Fj8x+icJ4JA90HuD8FDPdO1Yub0kK+fQe9cD3Z9u68OYeVV/5qLh+C4yvjD74Gxqw
	 nOZTVQkyktnwEcsbkpw88zSb9gSDdj+h0Hgbqjc8MOUMUVo59tfKjm/pfudyb3AHurg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128878;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t/KH0pMOVfHR5Pv29TeEh4/xOEwThWWYkGFdIQLHKnI=;
	b=gECQyeUT3VI5rMxURN7ZaJsFyhAB5dJsOiwwK3v8ayIYehwZU/yhet2rtPafcJ3xKYLI
	 WYEYH9y46ZQJPAlNtDLW7oXaYrK3eL1SkA2eUsaKCVhyIte1lHfrvMhDa34aAnGQnPHx/
	 cmu8HCPve0hUlMbOq96gd34p+3zBktawRF7v1xk4Xwj1QC+jIqOilicD2fIZyuNA9MsVN
	 431UXdScKWSJ7RC46FPzFLPgJekaThik2BTbQf+7lr5RxBSmYNUkZT9LLlj+RS99hg12j
	 KLs1KQDuzt1ZKIPY7paeAWN2va94qkNwftKrk/9qptq1cSjEDRERFSOjj/5H+DYjUfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0FjijdO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31A5606A330
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 12:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0FjijdO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD231F00893;
	Tue,  1 Dec 2026 12:41:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128877;
	bh=t/KH0pMOVfHR5Pv29TeEh4/xOEwThWWYkGFdIQLHKnI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E0FjijdOOJuOTlHrWhFE/hUFM27mUusHY1EOqHYDKPUalk9ar4lustM18NN+atkfA
	 IucFSEvYGHzd24XTPlvLp1H5QS0ZJqW2hyUsQKG4+SGPiCr3Ywg6zoI/83EOZ+U9KX
	 LNMEyrR14xQM8GtTLv/dV13e7UxWrX5RlMYvuUbsWDpXkrW9Y0/fbNqbuOsdBLvUx+
	 9Oq2Eb8anSx8KCuoXGQW4SeN72tjoHjDGObnYB+/4JSNmG6fgc/EgmzSleCC46dUPA
	 jitUHdiIlVU5tsoRrKk7LrSgEfvpmYVFlNyQhIS3vpjD9G8O3MOOMUW99WW9NvP6EP
	 N4IO3eu8Wem3w==
Date: Tue, 1 Dec 2026 12:41:13 +0000
From: Simon Horman <horms@kernel.org>
To: Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Alexander Duyck <alexanderduyck@fb.com>,
	Jakub Kicinski <kuba@kernel.org>, kernel-team@meta.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	=?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Mina Almasry <almasrymina@google.com>,
	Dimitri Daskalakis <daskald@meta.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net 3/4] eth: fbnic: wait for in-flight xmit in
 fbnic_queue_stop()
Message-ID: <20261201124113.GZ804035@horms.kernel.org>
References: <20261121033215.1020506-1-dimitri.daskalakis1@gmail.com>
 <20261121033215.1020506-4-dimitri.daskalakis1@gmail.com>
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
In-Reply-To: <20261121033215.1020506-4-dimitri.daskalakis1@gmail.com>

On Fri, Nov 20, 2026 at 07:32:14PM -0800, Dimitri Daskalakis wrote:
> From: Dimitri Daskalakis <daskald@meta.com>
> 
> fbnic_queue_stop() stops the vector's Tx queues with netif_stop_subqueue(),
> which only sets the stop bit. This races with senders who are already in
> fbnic_xmit_frame().
> 
> Use the new netif_disable_subqueue() helper prevent freeing rings
> while senders are still in xmit.
> 
> This bug was found by AI and verified on HW.
> 
> Forced by adding a 20ms delay in fbnic_tx_map() on Tx queue 5,
> binding devmem to rxq 5 under traffic:
>   before: BUG: kernel NULL pointer dereference, address: 000000000000002e
>           RIP: 0010:fbnic_clean_twq0+0xa8/0x290
>   after:  fbnic_queue_stop() waits for the in-flight xmit, no crash (10/10)
> 
> Fixes: da43127a8edc ("eth: fbnic: support queue ops / zero-copy Rx")
> Signed-off-by: Dimitri Daskalakis <daskald@meta.com>

Reviewed-by: Simon Horman <horms@kernel.org>

