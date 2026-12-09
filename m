Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801450;
	b=3pbAbfFHPFj5s/apVjitJBZj9SdWVPwSHSPh9lOj3tmc836ZOKH2wCsvzCRBLxcLqWzB
	 h4Y/eKF+zEAJMfPKzfHtms0wfNlGhQRWS8dTKQxaACNVG6oKVjmmA47RZoriF0FIU1XbT
	 3bIWEcPhUPTrQ1B5QlbwmfaJchYYypK9A2Mbizd0HIBdIb1swLrC98lIx5kxE/GXh4KlI
	 l1Ehj6Td8Rrr2cOplhk5VnFqd7mIGkMHT+UUeiW0OW7DCQs5xEQXa0GsbCM/8GiukJ4ia
	 FDPLaqTVo76hhukVE8jfkYbHKodyohAJ7hvFgva2xWnoSjF9agwjVIZ5PpPNhwHUaVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801450;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=+n6Tet0gK8bAVqBYsQK2di56rVzJ+y/n4Hy7M9XAxgU=;
	b=1lbtte2rsyaKb29IXMP0ORhZoAKVFgaE2bWwLq8QHQSM/dMudXVbfpy3/FehCHAByhrN
	 38wJL2MxBr4jf+dEfTDB6VoaZeE1dqJPKFAstHDyX1H6Avs9D6y+zqUFKSId2Ua9H8P5L
	 DDsh162kOjZCRKgN+TK+IU0XsWRcU089xvp+/1SC2zI5nmwdYxhvwD1HP8flGtn0BBcpx
	 hpO9wzankyGebDtNNny7wzQtRBN/prXZ9GhllTztqCiwECKXUm+OpocfhcwJs8mZtcx3d
	 71BtfyR9d9HnXM7ZvqkJO/XlVQch7ooTwtSXXd+R2U4WHtkrVeMEGdYvaQYhxcbWcRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=F+f++GC8;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1543606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 07:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1543606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=F+f++GC8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796801446;
	bh=+n6Tet0gK8bAVqBYsQK2di56rVzJ+y/n4Hy7M9XAxgU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=F+f++GC8/J3W6m7oKwuvXG44zzGW2AoRjNbslkTn/KJ7ynr1wexIhqKRWMDNc5DkD
	 SW/SWiny+j/nCG3naTBPB0btbc9Or/mQFohTLZIxtelYgKCZwy8XITMIhIE3trnedS
	 fY3Go7ELbRlaBT23SDq2X4ZGW0XFVRv2+v+rUCXEkTwCjmrp/OeAd0WMUnmNX5/Oru
	 Ux4eeL9tVuimjemKVAprty2fDSdFfdCSayCdqPpPCxsD+dzdCyoefZBPZLCe7+3xWl
	 vwScIMqf1w+xsLFEkMXA2S8Qs5DIv0rlUTZp0nAkuHM5CLwVZFWQzcC+FCIIG6SFIm
	 oYo9vr5WMntlA==
Received: from [192.168.14.220] (unknown [159.196.139.42])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id D972E6062B;
	Wed,  9 Dec 2026 15:30:45 +0800 (AWST)
Message-ID: <a01db2494ad1aa8a87be910e8e5245f0457cfbab.camel@codeconstruct.com.au>
Subject: Re: [PATCH net] net: mctp: i3c: fix deadlock on device removal
From: Matt Johnston <matt@codeconstruct.com.au>
To: Sam Agazaryan <samagazaryan@google.com>, Jeremy Kerr
	 <jk@codeconstruct.com.au>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>,  Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Leo Yang
 <Leo-Yang@quantatw.com>, Bart Van Assche <bvanassche@acm.org>,
 netdev@vger.kernel.org, 	linux-i3c@lists.infradead.org
Date: Wed, 09 Dec 2026 15:30:45 +0800
In-Reply-To: <20261208075450.3594767-1-samagazaryan@google.com>
References: <20261208075450.3594767-1-samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-08 at 07:54 +0000, Sam Agazaryan wrote:
> mctp_i3c_remove_device() takes mi->lock and then disables and frees the
> device's IBI. Both wait for an IBI handler that is already running:
> i3c_device_disable_ibi() waits for pending IBIs to be handled, and
> i3c_device_free_ibi() destroys the IBI workqueue. Since commit
> 2d2d4f60ed26 ("mctp i3c: fix MCTP I3C driver multi-thread issue"), the
> IBI handler takes mi->lock in mctp_i3c_read(), so removing a device
> while one of its IBIs is being handled deadlocks:

Thanks for this fix.

Reviewed-by: Matt Johnston <matt@codeconstruct.com.au>

Cheers,
Matt

>=20
>   INFO: task kworker/u16:0:510200 blocked for more than 31 seconds.
>   Workqueue: 10-20a0168000f i3c_master_handle_ibi
>   Call trace:
>    mutex_lock+0x3c/0x50
>    mctp_i3c_ibi_handler+0x124/0x2e0
>    i3c_master_handle_ibi+0xc0/0x150
>    process_one_work+0x178/0x3f0
>=20
>   INFO: task sh:526818 blocked for more than 31 seconds.
>   Call trace:
>    wait_for_completion+0x80/0x160
>    i3c_dev_disable_ibi_locked+0x7c/0xa0
>    i3c_device_disable_ibi+0x38/0x70
>    mctp_i3c_remove_device+0x2c/0x90
>    mctp_i3c_remove+0x34/0x50
>    i3c_device_remove+0x28/0x58
>=20
> mctp_i3c_remove() also holds busdevs_lock, so the tx threads of all
> mctp-i3c buses block behind it, and MCTP over I3C stops on every bus.
>=20
> Disable and free the IBI before taking mi->lock. The lock only needs to
> keep the tx thread away while the device is taken off the bus list.
>=20
> Fixes: 2d2d4f60ed26 ("mctp i3c: fix MCTP I3C driver multi-thread issue")
> Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
> ---
>=20
> Notes:
>     Tested on an AST2700 BMC, with a test-only delay at the start of
>     i3c_master_handle_ibi() so that IBI handlers are still queued when
>     mctp-i3c is unbound. Without this patch the first unbind hung, with t=
he
>     report above. With it, 16 unbinds on two buses completed while handle=
rs
>     were queued, and MCTP traffic resumed after each rebind.
>=20
>  drivers/net/mctp/mctp-i3c.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
> index 5f225999d715..15a2d670cec8 100644
> --- a/drivers/net/mctp/mctp-i3c.c
> +++ b/drivers/net/mctp/mctp-i3c.c
> @@ -311,13 +311,16 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
>  static void mctp_i3c_remove_device(struct mctp_i3c_device *mi)
>  __must_hold(&busdevs_lock)
>  {
> -	/* Ensure the tx thread isn't using the device */
> -	mutex_lock(&mi->lock);
> -
> -	/* Counterpart of mctp_i3c_setup */
> +	/* Counterpart of mctp_i3c_setup. Stop IBIs before taking mi->lock:
> +	 * the IBI handler takes mi->lock in mctp_i3c_read(), and disabling
> +	 * or freeing the IBI waits for a running handler to finish.
> +	 */
>  	i3c_device_disable_ibi(mi->i3c);
>  	i3c_device_free_ibi(mi->i3c);
> =20
> +	/* Ensure the tx thread isn't using the device */
> +	mutex_lock(&mi->lock);
> +
>  	/* Counterpart of mctp_i3c_add_device */
>  	i3cdev_set_drvdata(mi->i3c, NULL);
>  	list_del(&mi->list);
