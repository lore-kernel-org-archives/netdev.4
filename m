Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798685625;
	b=1tiotUyg0jWS/gcD2n7VitvauXuKVHK+zRdwt3OSpMYE+ecFv1MZcgfVW3jXbiN4dJXS
	 DcJDyXOEJulJK+KWxyYgH2mZpHbywt1lDft/9pEX8T1YSA54vDJR+rUWF6pS0C1Cy8rk4
	 HsI1qwsGzNh57+MVDz1yyI4jSbLWrGYoIOQjzQyrnlcxQUkJHQy8zF5Kcv/K/neivQdqg
	 Jp60Wy/YradujixPMVw1o0WpUiU+OggKOpd2212VUA+TDgpsIr/mfq07MkPjGlLFst51r
	 9V4+svCcivCglV1O6zTYauCAw0Xw+B1EtoEf+RmQS0KvU1QdMKpWYpox8SSyMbHNnRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798685625;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Message-Id:References:In-Reply-To:Subject:Cc:To:From:
	 Date;
	bh=aYVoPM9oydHLpdELCq+foAPNvQ8HiM9IcFgeY8QXy6M=;
	b=Or/FBRu7UNnZAdWIzsMSAA0+7TrNlsYjZhEhBt835h+hNZnWlPjg3PUMul5Wg3j8RgEL
	 4bKuTNtYKX17HKnAnco4Js3VnTHDYddbk+2cJZZfF1qCUCWttFtow+VgOMoI0lrrOffTL
	 W/lZL3Ekp4Rj3J8NdZ5baBbTeK8aCTX0xUvdnSaBjWq+DTzcE0t4R3pNBQyFtPU9wIEca
	 3N7cbhhrzlpjNRVjKZ3rC2qIW86Oh+zN9FM/6SWe+308X3DRRvMfIfUJOXER0N98deV8w
	 BVb8hlV6xeSINM65WlONCAzMk5g0Ht1tc1K67XcN/Opb4F+2BEMfPwZLlbvBXG4vOZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="G/kTNb8H";
	arc=none smtp.remote-ip=91.218.175.235
Received: from out-235.mta0.migadu.com (out-235.mta0.migadu.com [91.218.175.235])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F6F606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 02:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F6F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G/kTNb8H
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jIkW+77qotpXQsPachtTJmwf6SvJvirsjz+qHXUjiK8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798685622; v=1; x=1799290422;
 b=G/kTNb8HQsM22TZiHyd9CnRcv07GinGPOak+Lo2jeuMs6LMpDWsaF0i035C23TJZlpDnK2aI
 cnTU5KxjHwbJx42P0LbmaQ7IijXRrrk7tPdL79yGz7qmA1QvrsbTUzMJ97wefP/Aia2em/Fi4CP
 uWfO3BhPlcmBP2uildO/pH6k=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 673c0b611f5d28da;
	Thu, 31 Dec 2026 02:53:42 +0000
X-Mizu-Trace-ID: 673c0b611f5d28da
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <DNYKU7CGOLHL.1CC6K31WKGT4V@alps1.migadu.com>
References: <9f7deda5-d509-450b-8ebe-64b9b4475545@nvidia.com>
In-Reply-To: <9f7deda5-d509-450b-8ebe-64b9b4475545@nvidia.com>
Subject: Re: [PATCH net] net/mlx5e: kTLS, Prevent RX offload from using
 removed channels
Cc: <netdev@vger.kernel.org>, <linux-rdma@vger.kernel.org>, "Tariq Toukan"
 <tariqt@mellanox.com>
To: "Tariq Toukan" <tariqt@nvidia.com>
From: <gang.yan@linux.dev>
Date: Thu, 31 Dec 2026 02:53:41 +0000



On 2026/12/31 02:00, Tariq Toukan wrote:
> Hi Gang,
>=20
> Thanks for the data point and for the patches.
>=20
Hi, Tariq,

Thanks for your feedback.

>  > The stream never recovers.
>=20
> Right, and my commit message misses this effect. The TIR of the
> context stays on the direct RQT of its queue, and after the reduction
> nothing moves that RQT off the drop RQ.
>=20
>  > The device does not need the channel the packets happen to arrive on.
>=20
> Correct. The binding to a queue is the driver's: the TIR of the
> context is built on the direct RQT of that queue, and its params and
> resync WQEs go through the async ICOSQ of the same channel. RSS is
> not involved, so the indirection table needs no blocking.
>=20
>  > +	return priv->channels.c[priv_rx->rxq % priv->channels.num];
>=20
> channels.num is zero while the channels are closed, see
> mlx5e_close_channels_post_sync(), and the resync paths can run then.
> The lookup is also still not synchronized with a channels switch, and
> mlx5e_ktls_add_rx() folds against params.num_channels but then
> indexes priv->channels.c[] directly. I would keep the lookup of my
> patch (under RCU, with the MLX5E_STATE_CHANNELS_ACTIVE check) and
> fold inside it.

Yes, agreed.

>=20
>  > +	unsigned int rq_ix =3D ix % mlx5e_channels_get_num(chs);
>=20
> mlx5e_rx_res_xsk_update() redirects only the RQT of ix. The RQTs
> folded into ix stay on the regular RQ, which
> mlx5e_xsk_enable_locked() then deactivates and flushes, so a folded
> stream stalls again. They need the same redirect.
>=20

Thanks for pointing this out.

>  > Does this direction looks more acceptable?
>=20
> Yes, I prefer it to refusing the change. It also removes the re-check
> in the preactivate hook, the one Sashiko's last comment is about.
>=20
> I am doing further investigation and testing, and will post V2.
>=20

That sounds great to me.

It looks like this will be split into several smaller patches. If some
of them remain substantially based on my original work and do not require
major changes, would you mind  leaving my tag in them?  Please feel free to
decide whether to keep me as the author, add Co-developed-by, or add
Suggested-by.

Thanks
Gang

> Thanks,
> Tariq
>=20
