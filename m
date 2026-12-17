Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475358;
	b=zfx+smRDEyOIT+Pt4z8unhPcMvKrSXHyfELnLAMxZc5E5rM2MQ8Lc4kp/ZsIuTBjeBFh
	 LNf9/0dV4QMp3YLNABhtOxLzlauP/sA7D68CIwtIIAt13sqbOcN/F5tHVBsZbaLw/6yXH
	 pdcFb2Omi5m7YafkTO5HVP2il32HNh6ykSe7W8Qy0GkA1bBEP9Q5AWqjSqcyb2FP9CsWn
	 7bPC2vpTrqaRIVLZi8Y5qszOd3h3SSKiL/GVGqdAvOSOu3GgZwtMEcSYLisYp3tqq3du/
	 6YnXISl0K9SN7JDaETsbHGIiejKzo9hdvaJo2PjEVcBRbhJwSUX0qdcz98XmLsrHCZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475358;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=GO6JGnKJ/w/Y5dAl5GeF8Wx9UEc8NLZZzz/x0xd6GJA=;
	b=2YM6NoGcHqtgkbz5wnVi8cJsKzJQbE50qVpmRU0rYkndUD73yz7jzw6okBIHTGJi6qwU
	 wXJJVZrq3OWeSUx2iS6QcN5MMKFbzaujiJS2dnvK+pNSLknaU1lgRnuLS+ymeFDM6RjhZ
	 X0eI7GvAD3x9xa+APeb2TEIh3PidRCKiHlnvYR5sQP7wJErnRDZorok8QZZGDWWhWQqM3
	 D9EIc3iCKuZLuijaaVnI1kpGa/U1qmK9fOezV1CcG/Wsc1bEHGg/duavJj05pdvJ2bljq
	 cZiZw/aOw5bS33PoVVMUYwr3dBSIdZSNGkesx2FloIuXylJwFl0j7JQ4sTy19/JA4Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=DnQYvEpU;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D30606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=DnQYvEpU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797475355;
	bh=GO6JGnKJ/w/Y5dAl5GeF8Wx9UEc8NLZZzz/x0xd6GJA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DnQYvEpUY+6g2Vl4IwzFLH8kxfcoSYYMRhi6eswaFidSsQ3aNj3rb9C5XfRrHIfMh
	 uvniZta01hrbP5PA2ibW8GZbvBEoeB7l3dANWVpUQhZ86GH59ZYVcG0pYsc8eDSeXS
	 bQBVN9XVs6SofCPYCWpTvbxLEpsdgVIfI06CqHfomdZJUT8qWeIvRzRvpIrdSh9zj6
	 pimxHizL/NumEZSc7woDGI7izGOwv9bzJs0ZGMJjurVB64r4JfUBgw5mQwRQl1z2TN
	 UHGCwvCDnGt7PWmrtzF3BvtYq+kI/o9Zbf4fRaJSnm7Quoq9crXKvgQmEB9iObAJfd
	 EIx5v6VJkjNcw==
Received: from [192.168.72.161] (210-10-213-150.per.static-ipl.aapt.com.au [210.10.213.150])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 8542661709;
	Thu, 17 Dec 2026 10:42:35 +0800 (AWST)
Message-ID: <c23be1f79231788352d15393f9d65443e1ad75da.camel@codeconstruct.com.au>
Subject: Re: [PATCH net 3/6] net: mctp: serial: fix tx state transitions
 after partial writes
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, Matt Johnston
	 <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Date: Thu, 17 Dec 2026 10:42:35 +0800
In-Reply-To: <20261216183007.55-4-ndokutovich@gmail.com>
References: <20261216183007.55-1-ndokutovich@gmail.com>
	 <20261216183007.55-4-ndokutovich@gmail.com>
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

> A short tty write can leave the transmit state machine in the wrong
> state:
>=20
> - STATE_START resets txpos on every entry, so if the header write
> =C2=A0 accepts only one or two bytes, the next work item restarts the hea=
der
> =C2=A0 from byte 0 instead of sending the remainder. Move to STATE_HEADER
> =C2=A0 before the first write.
> - STATE_ESCAPE only leaves escape mode when the payload is finished.
> =C2=A0 When an escaped byte was written only partially and more payload
> =C2=A0 remains, the following bytes are also masked with ~0x20 without a
> =C2=A0 leading escape byte and excluded from the FCS. Return to STATE_DAT=
A
> =C2=A0 when payload remains.

The latter isn't restricted to the short-tty-write case, right?

Either way, looks good:

Reviewed-by: Jeremy Kerr <jk@codeconstruct.com.au>

Cheers,


Jeremy
