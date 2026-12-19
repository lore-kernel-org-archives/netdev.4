Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723264;
	b=wWCmz88myaaJWFZxnPWLAxCs2f/K3gE0NV6qGKcQtnFU81T7xS3iLXYH7C5Z0DZyeWov
	 pKpDaEuVVHQAvNPmds7/gZ9FhqenXnBtsu23DFl0e+E1WYSvXlekNCHZdPWPttkgDs3jq
	 ayixp8npaQcIyGqtJMLu6jFtH0wD0cKBjyn0dEyTwhG+NHk+lyUwg3CQYMoKzjfFLaPcg
	 NBAj8e5nMQlffra0AtzlC+iGvpGT3BuHkDjIR8bAky6xNSFmZ8saumtjpB6S72jvwC6/H
	 jCpxzRoqZRJwwlL972bPFyfHJVrNKgkybnTPpthoGDEwmCQZSWkobyO08uHVc/TuTMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723264;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5fJPHNwXHm5H9S16r6z+tzCjglAVh4FGSAX8NfEeEmU=;
	b=xcF2kYObKnP4KoAZnazQCGH3+zfqsxy6NLm2+JYlhyYqoZ+uNwITU3AqUYV3e+WTDT13
	 bQi7Ax6xFr5cA4Zq7EwY8NgJ6Aw4znOR0zIeoKoCxS47LVqtyZzlx11YNbz8mBuV/9li+
	 AMoZeRa7EiFaSdiX74U4EZuxnD/giAuQ06Frc/ovUsHdRdA0c1iSPZjlcopYFe7ULiaV5
	 iY71CxehEzm7yVDpLcf88OtWj37NnAybdvmNsrVKl35TRNzmx1oOpPmS2lNQOnvAVMnMG
	 m7A9jr6ksnGZMcStLa/3ZUGXcPRth2sEk7BwhRwXRgY40Hu8D53nQzKQE5PaHu8OCNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvYo7WhJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5527D606A32F;
	Sat, 19 Dec 2026 23:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvYo7WhJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 815091F000D9;
	Sat, 19 Dec 2026 23:34:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797723263;
	bh=5fJPHNwXHm5H9S16r6z+tzCjglAVh4FGSAX8NfEeEmU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WvYo7WhJytrCkAZCcd5LB2M/5Grhkuv03b8r/3MmnrFtRsbddC/P/3c/UiIVud24r
	 O61Ly4QvZBK5rqwzTqPwTL0OrfFyf39LRxIXGQ46wuFcetun7Sr/UZHlhj4Emds9yJ
	 wZf78ckI39RlScUqI6D6nl8jBhjkTxuHphGvyIxTA2Hj6/wgtnW4NpbiCresn2Uz8/
	 c0Lx715CKv++MYVl8RViX/H9l+QGuOleD17HqbdGKy5dbaGM7YX/Hc99cgDWBeHUaD
	 GAxQ7oWbZvl2Wk80k7j1v/8JSt1NjbR6sH2+DYojMUmJTaEmJp1SrWx0U1OFH4xTMT
	 Qcc1RTC/RSXrw==
Date: Sat, 19 Dec 2026 15:34:22 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan
 Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy
 Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next v2] docs: net: fix claim about
 ndo_features_check
Message-ID: <20261219153422.74efe4a9@kernel.org>
In-Reply-To: <20261216173313.3128589-1-mmyangfl@gmail.com>
References: <20261216173313.3128589-1-mmyangfl@gmail.com>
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

On Thu, 17 Dec 2026 01:33:09 +0800 David Yang wrote:
> -ndo_features_check is called for each skb before that skb is passed to
> -ndo_start_xmit. Driver may perform any non-trivial checks (e.g. exact
> +ndo_features_check is called in the core transmit path before the skb is
> +passed to ndo_start_xmit. Driver may perform any non-trivial checks (e.g. exact
>  header geometry / length) and withdraw features like HW_CSUM or TSO,
>  requesting the networking stack to fall back to the software implementation.
>  
> +ndo_start_xmit must enforce hardware limits itself: not every skb that
> +reaches it has passed ndo_features_check, and skbs produced by software
> +GSO segmentation are not checked again. Driver must handle any skb that
> +reaches ndo_start_xmit, either by falling back to software processing
> +or by dropping it safely.

Hope this doesn't lead to AI thinking that it must validate absolutely
every aspect of the skb. Ideally we'd provide the list of guarantees
that we _do_ promise to hold rather than partial list of exceptions.

No strong opinion on the patch..
