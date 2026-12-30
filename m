Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644839;
	b=tZhascO6RXNxqiX2dQuC//RBGZdcbUNz7tpoUT5ASA0BXarHZAl2dmbatTt/zSs3yhB3
	 BQ/8V+UW4eCxmMLyKrMQTMNvxKADgbiwtizojlapBaDnmfuMvpFMtDl4DSwJLURy7K56r
	 bqVggTFmwXbtpP0da4NU9j/AGoQTVFACXICrFxJ7qT37w7o23tSoUG2TEf1lPhWzRx+hf
	 /3D/QMN94WNQ9kCwxigWr6WJd8W+Rfu/onlJ6bzxO/xbSc7MtkTO/MrqFh00V1E/mKayp
	 YNmkArYO+aQ8VX1ZMbcxTVJgJylB5uRXoRzEvP1mpOWPYurMHWD0WPnJwt6m8aTzhTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644839;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PasJIJUGpdJYWYgl4EB08duU/yR9CJcdjdyUwEr94EY=;
	b=Qoe1slpkyfTkVrYpXS04AlJaBXEhTWrYdx2tpOZwX+1Qht2hTyER7uZbMtuVptOCRM18
	 8RROmoYlO3n6ldy9WtsJgsg3IF+huHrSKvgiY1SX331Z/sZbJsFSvaiUdsqk/K3DFEcUH
	 pWyoAjIdz4Z87NfXJTppPc71k9/Eeh39rhGGJM/t9qwfmGqAu4mL59fHg3Lgr3LB5E/g5
	 4wXMQCSISrnMyKTuXPiVsf936+2Z0D5CAaksoEK8T1wk1bUyAOipDEg5rBYm/XPieJKgV
	 BEFw1okW/fGjDn/l+99dszzSdl7c4xAJ0PlxgbUm/nQeYlzqADwF68tjr9FF0y93jWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIevCeAt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEEF6606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:33:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIevCeAt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0053D1F000D9;
	Wed, 30 Dec 2026 15:33:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644839;
	bh=PasJIJUGpdJYWYgl4EB08duU/yR9CJcdjdyUwEr94EY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JIevCeAtEoyQTBNlfVVQy4A3DJi7qdrjcW79wbRz4yTW0rsLSfWXLFGyS/tWRC+Nl
	 mxNpkBS/7bly7VQUiM1lj47CZDTUmSZRFeqbEhWkC6pIxEcqaBnRUzyHGYrqmzOZWq
	 IJnFR4MqWiX/wHmdrhXbbDprHHeaaObXORNX7Dn5rzsq7sJuZ2d2PxsUW9NKDLHnzh
	 2Tx+scZkCuohb7QBsCI5mKvGExLaVewGaEBBHVqM1aefgZeCIGF9X0NhZiwey34VkA
	 FhvtMx7RA1dOEJ4IAGujiADssA2Q5bodlWqPLmrMpuv6sQwd3iXogUgIL/aCCHrHxI
	 92pbQCsAL8xFw==
Date: Wed, 30 Dec 2026 07:33:58 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yiming Qian <yimingqian591@gmail.com>
Cc: John Fastabend <john.fastabend@gmail.com>, Sabrina Dubroca
 <sd@queasysnail.net>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Ayush Sawal <ayush.sawal@chelsio.com>, Andrew
 Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
Subject: Re: [PATCH] net: tls: preserve shared-frag marker in device records
Message-ID: <20261230073358.7930e955@kernel.org>
In-Reply-To: <20261230121555.690-1-yimingqian591@gmail.com>
References: <20261230121555.690-1-yimingqian591@gmail.com>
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

On Wed, 30 Dec 2026 12:15:55 +0000 Yiming Qian wrote:
> diff --git a/drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c b/drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c
> index 4d645771596..3087a5486f4 100644
> --- a/drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c
> +++ b/drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c
> @@ -1664,6 +1664,7 @@ static void chcr_ktls_copy_record_in_skb(struct sk_buff *nskb,
>  	}
>  
>  	skb_shinfo(nskb)->nr_frags = record->num_frags;
> +	skb_shinfo(nskb)->flags |= record->flags & SKBFL_SHARED_FRAG;
>  	nskb->data_len = record->len;
>  	nskb->len += record->len;
>  	nskb->truesize += record->len;

Can you just add the flag here unconditionally?
There's no point burning space in the core struct for a rare path 
in a driver used by 10 people.
-- 
pw-bot: cr
