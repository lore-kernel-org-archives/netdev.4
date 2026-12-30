Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664209;
	b=iiFskH36HDAlHLfkCTsarVXeMy46mvYpp12qgXuxO/XVwxRCs55Ykt53nmrJX7phh3wW
	 doh7/pBeXtrkfq4mP5cQOP5AolwVv3AvwnjvMXzjZtaZnwLwGc5nxgbgsnAhpnkGIte9c
	 3kN9gdzP7emhhPvVG0olAxbHuEjYOB5OwtTrrr0Uc3CZGbLQUXh5fdgvjFsF7e4nxIgUl
	 eZf9aIegLNAFvwHwQih6Ie4twh+V5O2Eqy3+SvAt4WtjQ1yrCjHxgDcOZRdnbaJfJpjXc
	 UiYH16hVeAmfnFC57M9Rt/Fin2UqdJmZmo68TUse3+nQY7Ot+YXDgJO0OrY2xdxyNYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664209;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MVhCXWRhPhHSjfmoSzWzQhWl+qq+mDWr1QtArQ9Xr7A=;
	b=TveeN/ErM0XbTYMVCwtzhSXGnwSydeQ9aVEa4OhtXPpv/aJTxjK/4Ha34wggn0+vWDau
	 r5NXDrZ5tkC/hflrpBgG5GPLOqtKI/mxTeUtg4MgdtkNIOMxhuF3ciGrmmlZnruuzE1fc
	 7fLnSFCWKcE5oX4GwxDoEHXvU6jHgDs1uTA97wyO3Gl3+FGVByZ5hTcklzLNo/nJb1gUX
	 oZf7FO3AxzY1iIPLSDeWV2fPgfdorKb5qeOSVTKS63xGX+3NA4dS+VDgN0xRbqvhoLDAy
	 dJzDr6TK0fAgw/nJtRfA67qW1sqNr82YlLQqo+FL22WtndaD6iZ7RX/sR48EK2vJjgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgcatwxR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94396606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 20:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgcatwxR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2459F1F000DA;
	Wed, 30 Dec 2026 20:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798664209;
	bh=MVhCXWRhPhHSjfmoSzWzQhWl+qq+mDWr1QtArQ9Xr7A=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PgcatwxRsLgbJsE05NuCvxYaspJURZzalILnwkAiemtNbBZRIUT8pgcCczp7vQUb0
	 PNXy0P8W3dr2BGkcy8SHMtt5tyQ4xZLH5tM7fGCA/FxPaQu7uLVlhFAefpwjy/JjzC
	 Rx4UyL9ErI5BR0Pj3tpvPHSFNT2c/PXNbBNK1+A6Bt68x2HrR9NytZa5dmS1/xLRfb
	 RU5UNE950joTVU9fEM8OmwMyPMc09DeqS3iETR2E/oUWh+whFZWyC4XMVSd2y64+VQ
	 45aU1OcFo4KbO1p3doYDBTtUJlYw48voFS2efTw9kV/jG7Wls470o1UuCxrxpwZpCr
	 s8vsrw7g6WSzg==
Date: Wed, 30 Dec 2026 12:56:48 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, "David S .
 Miller" <davem@davemloft.net>, Simon Horman <horms@kernel.org>, Josef Bacik
 <josef@bacik.io>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH net] net: kunit: align build_skb() sizes in
 gso_test_func()
Message-ID: <20261230125648.50cbca03@kernel.org>
In-Reply-To: <20261224030047.407161-1-ebiggers@kernel.org>
References: <20261224030047.407161-1-ebiggers@kernel.org>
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

On Wed, 23 Dec 2026 19:00:47 -0800 Eric Biggers wrote:
> gso_test_func() passes misaligned frag_size values to build_skb(), which
> places the skb_shared_info at a misaligned address.  This causes a crash
> in frag_list_non_uniform_sg on ppc64le due to a misaligned access fault
> when executing atomic_inc(&skb_shinfo(skb)->dataref).

No longer applies, please rebase on latest net/main & resend
-- 
pw-bot: cr
