Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479271;
	b=dnH286YZJSzRL51g46+xIJHhAZbUKUPhl5MCBY6KqufoeHFQzuHqJmwdIxR/54z6H30e
	 Bz38asEeJnz1D04ZfPS63laK+d+LwqPMRLUXJY1Ax+IEe8Hec0OVUj3jKfNR1sMsLeJcl
	 98u2q4kxKsiMeP0H/At2ZVNR/Jh8SHRi8Ghz338O1hPGqhLoL6pPYCqdNNg/NBhYqxnpY
	 +Nt1OreU4kWViZ9O0tunCjtIU+X4/EfwJmfRWu+vNpNa8aQ7WzQoHWxPZfuiKSWVJ1YrJ
	 HEbQA55kL8YG714q9e3x7V1v9OXEKv7kTSApeiqSCSEqtJ1r/UdS2MepSlkxPjDR+qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479271;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=YYisJj7TAH+myxJnhTfMuMrwoHoUmpG2i1R48AdQlG0=;
	b=uqYNvA8YIyoX4AKiMQmAvI0T1SmqLsWv6urMg/ru9+xKMIL7fBwmrpdTdXakZgmCUv1P
	 J9cbktpwYTA2uuEWcyW4r45e8/hg6idCnDOg/gYMT2vQj9e90Q7xGceomQQLTy5m98MzN
	 Bhms1cIB5ylWrIT8b2LaqH52duO/ByN2qN6fao4VaaKBhFX+LOzc2gn0ceppFghd4aMXu
	 ro6mmb8NxuPLPGoj9H91Coo0sonWo1WWSjPpQqqDRUXVhSHrCoLeKMv+6X8nHH/nrjyut
	 xehtDN6j298q+BswArivt8Y10UClCKb8CJBNJdrwnpVywBe67m8c/wvdvben7O/dWUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Zu1bz4bp;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED004606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED004606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Zu1bz4bp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797479268;
	bh=YYisJj7TAH+myxJnhTfMuMrwoHoUmpG2i1R48AdQlG0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Zu1bz4bpEnAzm2n50JTv3PlvDBBgiswWChEDVjiWiRbcoBBeznnCn3NHD0R11KLdH
	 ru1TT8OaBg/m7xv79JNkEc53OPSsURmkU0Pa9dh1kGZe4xM2JM2HxqpCVoCGKRcXfP
	 Y6pDOw88l0mHgX9khyF6nHvpUYS+/w/lBahqGIQenCfX09lnSqlvRge1TFFRwP6exU
	 gxq2aW6uYScuo/QM0aaE50DwLZtW/sm1hlk84J52uCukTqlktGGAeYTn9LenBaessV
	 uTTBGpW2jQgTwIlQ/mZ/+5zGuL9hApP+YtcN005Z3FuLvUKKxk1XmKrGWPjOH/QWqV
	 i53uZF+OEGxYg==
Received: from [192.168.72.161] (210-10-213-150.per.static-ipl.aapt.com.au [210.10.213.150])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 7E1D861291;
	Thu, 17 Dec 2026 11:47:48 +0800 (AWST)
Message-ID: <94e6f0deca43b3c9551570ef16e2211dc13f73a3.camel@codeconstruct.com.au>
Subject: Re: [PATCH net 5/6] net: mctp: serial: recover from tx write errors
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, Matt Johnston
	 <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Date: Thu, 17 Dec 2026 11:47:48 +0800
In-Reply-To: <20261216183007.55-6-ndokutovich@gmail.com>
References: <20261216183007.55-1-ndokutovich@gmail.com>
	 <20261216183007.55-6-ndokutovich@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Nikolai,

> mctp_serial_tx_work() only completes STATE_DONE. A negative tty write
> leaves STATE_ERR with TTY_DO_WRITE_WAKEUP still set and the netdev queue
> stopped. A later wakeup hits the invalid-state default, and reopening
> the link trips the WARN_ON(dev->txstate !=3D STATE_IDLE) check in
> mctp_serial_tx().
>=20
> Finish STATE_ERR like STATE_DONE: count tx_errors, clear the wakeup bit,
> reset to STATE_IDLE and wake the queue so the next frame can be
> transmitted. Ignore a wakeup while already idle, which can happen when
> write_wakeup races with frame completion.

OK, sounds good.

> diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-seria=
l.c
> index c07f6fcb4036..02a6469205e0 100644
> --- a/drivers/net/mctp/mctp-serial.c
> +++ b/drivers/net/mctp/mctp-serial.c
> @@ -216,14 +216,20 @@ static void mctp_serial_tx_work(struct work_struct =
*work)
> =C2=A0			}
> =C2=A0		}
> =C2=A0		break;
> +	case STATE_IDLE:
> +		break;
> =C2=A0	default:
> =C2=A0		netdev_err_once(dev->netdev, "invalid tx state %d\n",
> =C2=A0				dev->txstate);
> =C2=A0	}
> =C2=A0
> -	if (dev->txstate =3D=3D STATE_DONE) {
> -		dev->netdev->stats.tx_packets++;
> -		dev->netdev->stats.tx_bytes +=3D dev->txlen;
> +	if (dev->txstate =3D=3D STATE_DONE || dev->txstate =3D=3D STATE_ERR) {
> +		if (dev->txstate =3D=3D STATE_ERR) {
> +			dev->netdev->stats.tx_errors++;
> +		} else {
> +			dev->netdev->stats.tx_packets++;
> +			dev->netdev->stats.tx_bytes +=3D dev->txlen;
> +		}
> =C2=A0		dev->txlen =3D 0;
> =C2=A0		dev->txpos =3D 0;
> =C2=A0		clear_bit(TTY_DO_WRITE_WAKEUP, &dev->tty->flags);

This works well for the immediate fix, but there might be an opportunity
to rework the state conditionals here, and/or use a guard for the
spinlock. That would definitely be something for a later change, rather
than modifying this fix.

Reviewed-by: Jeremy Kerr <jk@codeconstruct.com.au>

Cheers,


Jeremy
