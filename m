Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920153;
	b=P9op/Vw+VQM0rDBkMtWqKF7xZkjybcz0Q19ygeAiBwy55X/nG1IGlBfrIpckduZ2nR+z
	 GtIvWrp7ZSuYTBqHwCxL3jhf+Li2lybcKhxVrpsYDXiC6xWyoP/BxCedoMveSNYXs4AQ7
	 fjPnDv8EsmwsPJ03f9gxZhtxfwqwW4mdNfeIZ57b3v+kgp+RRJqycdCdsY6gfYe06mjBN
	 D82tVQpokyHV0BDvF5CuacxTgOXrLjgMo+0HPtK3DrOo+wc+CBOUlpT42ulTebFGgaVnF
	 Awsp+5olahRKOLVVzFKeLaNl27SlvxChEZ3f9F6iSlSQ3Ex1PeSrRDxzuEp6S+Pmjcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920153;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tFKocVwJ3xoW74S/ma3iwqLYNUCnlQuA76Y7O1BMlN0=;
	b=hD7dwTJngdR5RCv0uiAqsxwKKniwb5/qA62x1nmAtgyCzNSoiNrQwcR0vg/sZrULsu97
	 eJYh09icJyXglFaKMsk8AXG3QDhztf4W4iIhlTLgn2tVrtGm/7orBRMI/3E4EqJupgytD
	 EC7FdRTB0KAg4ANleb58djZSN+a6lqd7hvhVmi/XVdQOOKBF/e+IrdIBfz8OTM0p3dOOg
	 wRZuJosqaSS99dUmQcVCwnAdXhcmI3yflS+bOFNLJKXxnzW7d4zeQPF4bQ6fXt2b6uNnv
	 FqYqzI1XWeLD6XSXM5wnqiGv2SGjXdpdPuG9r/b2QaW2ypSbLEi5zCirrOtq4VLJ91g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrgAm3ua;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E512606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 16:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrgAm3ua
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 543861F00936;
	Thu, 10 Dec 2026 16:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920152;
	bh=tFKocVwJ3xoW74S/ma3iwqLYNUCnlQuA76Y7O1BMlN0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=JrgAm3ua0Y3l2/DQktOXdviewc8YfUiIBPoZ/HKBemCo32KmfpH57z7nowF9wNQ1+
	 8IhnjfNuogc3UMGf+bWyXz1Mtnq2X+IcGvUdVtbBWYcTcVvRIvz+MTzLosDv+6iB7z
	 aZp2erqxwjJIUUuynXzZfHSeK3u4nZ2XP1/5c29LSn0wTRmj67wAx/mCR9JirfGXX0
	 BJspaSn4bFo7bhmlqaiDZj6yWiU0gv3Wat2l0Ro7DiQZccqitQKi3j5m62MHbNWLX6
	 uExG4XmrLvOzAciCR/lFAxPXNnyCfP2giIiC5JLF8Es6PZwj2/VOOcW1ZgkNie09ns
	 v4Gjq7QhQlx9g==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>, netdev@vger.kernel.org,
 magnus.karlsson@intel.com, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kerneljasonxing@gmail.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Subject: Re: [PATCH net-next v2 04/11] ice: add USO support for AF_XDP
 zero-copy
In-Reply-To: <20261208120959.1194255-5-magnus.karlsson@intel.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-5-magnus.karlsson@intel.com>
Date: Thu, 10 Dec 2026 17:29:09 +0100
Message-ID: <87ld5xumju.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Magnus Karlsson <magnus.karlsson@intel.com> writes:

> diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ether=
net/intel/ice/ice_xsk.c
> index 0c1ce3e86a45..7d4a09c6da7c 100644
> --- a/drivers/net/ethernet/intel/ice/ice_xsk.c
> +++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
> @@ -153,14 +173,130 @@ ice_xsk_pool_enable(struct ice_vsi *vsi, struct xs=
k_buff_pool *pool, u16 qid)
>  	    qid >=3D vsi->netdev->real_num_tx_queues)
>  		return -EINVAL;
>=20=20
> -	err =3D xsk_pool_dma_map(pool, ice_pf_to_dev(vsi->back),
> -			       ICE_RX_DMA_ATTR);
> -	if (err)
> -		return err;
> +	/* No header slots are allocated then, see ice_xsk_cfg_uso_slots(). The
> +	 * pool flag is left alone, as copy mode is a fallback if this fails.
> +	 */
> +	if (pool->tx_uso_supported &&

Curious here; pool->tx_uso_supported is announced/true if the Tx
headroom is enough in the setup/bind. A user that don't care about USO,
but some other offload will still pay for USO in the driver.

Reserving metaspace is not the same as opting in to USO, right?

Or maybe the cost is minimal? What I'm asking is -- does the user pay
for USO, regardless of use?


Bj=C3=B6rn
