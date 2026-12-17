Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797511527;
	b=wzWaLlxeGigrKsyc6X0Lt36zbyErhIMBhmFfAoUP4bTuvE0orRiv4PQ9mhC6mUJFa0ky
	 sxQWCYxutunqeDPA5MgC9WhMMhCOenk6jMx6nLLlCpidtE72W4DFqjvq6b7QU0vfCV55n
	 NYv4o8lVuqe2sAkDW57CLhQCni2Y7dNXxoVTRNs/jRMpVKY5qf/vukVO35/A4wj+bhdlW
	 mIfE5MZ3qTYcRbLyEzl6niD6Wy7bw8FcK19m/U4omwWbD4FgneTYX3SOq+7W5p3QC9O+/
	 QhTQ35zmJelV25EEgNjcPEfJsWINW1BPt35eCNQuZx8KOFH8qyNP/3vmZAUIOYA9Nbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PJVo6N6B/skia06cOcE2t3mmhZ3nSxBypj6Mo3a6pmw=;
	b=ailsQ40ZDcabeRaQtRnl4w8pYBLM9AVgtQuqSdw2pbcP3MPZQ1QGufWjKd4XGUs/I0V0
	 NbG1ZFHXuQZXuzgCiNLcaWCXvxOBbb1dLeRE3OUSzH+7zTOmu1BJfxDx1Zi2Uf0lajO4P
	 ejrJkNbnwin7rhtmBRKCgIIkjoUxf7xJ79h9VaAWfBw4Q4EjMd3Lvt8pezkrq9orxchWI
	 gS0qf8dke94T0xPmUsn/J4j5k0V1/zFuJNN5u68F0FiISSq4HulNtJ557ioHPSSPExXhc
	 pAx+83QdBZnYxj68BgMpXuxhtAR0SY+/kgLkKXhn+2v5ccrvfaCqxfPjmGZqdW26p5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+QFghQ2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09753606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09753606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+QFghQ2
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492690dd5daso509963f8f.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:45:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797511525; cv=none;
        d=google.com; s=arc-20260327;
        b=HMJp3n4PaxPXuoBbvc5s6/vGlNE+WciZnz1lcLGhYRQwifbxNYqW19bVCzl630+NTM
         RZUYcqkf4N6ZPI7LFrY0i+HYwWJCzkwYPnw0d7iSd+RUiRrKpTvbIPttJ7CbfFt5214i
         XYp9OLhOvQdNKvlWTycI6TVbN317JgKRM69w2OC1MPBc79+T8tzgfUhlhbzZGk3hWpBR
         /7gyI7G1xruD76fJF2CmF6F5GL8y5IqrJ/sPzEb02qjnj4HAc9DZ4qs6ZVziY3PUgAlg
         QwKKTDiWi/+dNzA3da8MQ3B9eZ+CL0mftGt7nuWPtr3D9HgMOO/pu2XvaNF358iVrR0j
         EE3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PJVo6N6B/skia06cOcE2t3mmhZ3nSxBypj6Mo3a6pmw=;
        fh=ztmsU54R1laIW5RiKdj8bAzoKDoNP6PUHxlTje8iinE=;
        b=Xl4s14brb5rMQwN4XuyRUZmgwM4tlKqRt7IpCtddeaLoNctS2okHH5tygCoVfkQosT
         8AYaJw2a1dDDl53utBZDmORPPn72B1h9jeJjjtFsQM9GxVhh5xD59mCWrzpwfDjQRB8Y
         2plcbF3CUMrnHqRzJNqqPIBU5ux5pF3o5uZbVuiNKkCm82fcst6jcKtTCirIYhEE1v7P
         6YNUDwAr0Zw2M5Y1jSHZnCAcx5qbLyMz8fG5w1xhyVorQbLfIyZErYyir2pOjsWSKOyH
         5BeKS+wHEIAgfLBjMvMxPdj3+SsQ/oshS4F0L02HfD5FgLlFIcsiiU2BvT9ti2mxykoG
         ckmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511525; x=1798116325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PJVo6N6B/skia06cOcE2t3mmhZ3nSxBypj6Mo3a6pmw=;
        b=g+QFghQ2kLBTTY0F9SB1HTiITqt+KWQdD0IDbSFz+YPjz3bMa/EWB/z3JYiFDWbiCF
         JPPaVDn5x06Pr5qfNVfofcecc6161zKnNjvJlYcrXfmcDhFd4w1PE7lKEFI34GnDSrDK
         xQZEZWl9K7EAyq6inC+UjcV/E5p4j0S6fDAHGDRE24vFvdGMuE06dKt5fAlKjs3Pp1sC
         ALAyMceZcNU+7+DSgkJKXJseNuAaeKc4aIEuxULZbAGaPTe4VK5Xhs1yYNgCSJpKY+ZE
         kIGFrdf561TCmAWk/zKpdz218MBR+80nwfOmjR1LrUgQ69cjmykxkauYU7oMG/2cUU49
         XbAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511525; x=1798116325;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PJVo6N6B/skia06cOcE2t3mmhZ3nSxBypj6Mo3a6pmw=;
        b=beo3azejVELcitW97r4/1U3nyhJK3mqmOkG+bHwTZtS14iwRujG+O/mk5jTn0BhFpb
         /m2yquf5P8pKSTSSh3/Snbg/zML2e6FSab5f0jWAdZtZ/vfrCNq48eERaMca0fulZmC8
         sX8+D1uBXU43dCVrdBaEU/3F370I6aBzVrR8SLLateZJdpvBOzlPqppgDwDnzkJW6pfJ
         L3mEaPnwQPv1stZ51/lwA5JvddVDDPFD6A2hlUqW4fWOKlX0Xuk2ps5ppys1cvbP8Rmm
         iHFNT74z6BjtfT/9OgIXMlskNqBQhMePKORufBiMOWLQfeJDZp1YkZs6usOJMqyDS/nR
         MJ2w==
X-Forwarded-Encrypted: i=1; AL+hErH2aPt75+59iRUqIaDqcWyHOjTgnFxMqjYyyAL3DuTB4bPnXV+YDtnu4A9HEZCOtgX+F9inNxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmiWrq9GarTCvgjz+kVRXNbhRpNgSUq/qGg7N/gAv4NRi8CO6O
	mEg4YMccKXicJIxJUap/C8/C+h/2GqZyAlFVtQjeisRSVOcVtI18Q6StMwA13hkv5XIMp7ybQVY
	4ARTsOdu+qJWAy5pWSbBgm6D6qU2Hs4U=
X-Gm-Gg: AZFdTZfjd4St1FONFOFZneiVJV5M+1j2BiqEUHx9nX+Cb86f203Z2humggk6JwTY2IU
	ylIm1D8onoCpQW8/d7W/z7kfpCfUXR8j8qxc26fuimeRUUstwuvPol8Joru8Fz52XaMxxuSc1gQ
	hg39ciONCtFK1dFpelaQKaTo/5AoCROLg3G43Z4h9VtrfqfqPRx3BwmOoZD3xiZwPfiKgiUDgbu
	IufMHKU7ipQ2XZDebmvbUKJhxsgqDOmIbfqQ5QtPWTyWt3TcAJZ746ktnQ1QD0EoZxGvdoMqBQl
	AGQ41NtDd1Av3iP1g8KdTH8QIM+0ynHUBmism5noC+BsSax7jh6ZXY4tuV/U8cbPKagyZhYaphG
	Gigkg9K4LAnW/t4SIaveFmAbqBugEPFkGq0MEBnqPu/ZXckguIFtsLFJwbPzjtBMKUKGsPVFQmb
	E91qyRCUbji4PVp65Ju3ztbjEJkOOWgHawj5xR
X-Received: by 2002:a5d:5e8d:0:b0:4e5:d5a4:a85c with SMTP id
 ffacd0b85a97d-4ec1f1aad83mr3596331f8f.43.1797511524973; Thu, 17 Dec 2026
 04:45:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-wpan-v2-0-c4688fefa57a@gmail.com> <20261214-wpan-v2-3-c4688fefa57a@gmail.com>
 <87bj6l9tr1.fsf@bootlin.com>
In-Reply-To: <87bj6l9tr1.fsf@bootlin.com>
From: Wong Steve <shyckless@gmail.com>
Date: Thu, 17 Dec 2026 20:45:10 +0800
X-Gm-Features: Aa3M54oiNMgpAKNffXq1FEEhYMKKLrVVncOd4g5XUplAO6DJevkkXDZB3pmZFwE
Message-ID: <CA+X8SdiyX-zGXcr0CL3aq22jyZXbN-=1UZ1OQAA5JEPi=LcUow@mail.gmail.com>
Subject: Re: [PATCH wpan v2 3/3] mac802154: Hold the RTNL while the scan
 worker restarts the device
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>, alex.aring@gmail.com, 
	linux-wpan@vger.kernel.org, pabeni@redhat.com, edumazet@kernel.org, 
	andrew+netdev@lunn.ch, davem@davemloft.net, linux-kernel@vger.kernel.org, 
	michael.hennerich@analog.com, horms@kernel.org, netdev@vger.kernel.org, 
	kuba@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi Miqu=C3=A8l,

  Thanks for the reviews.

  On 3/3, I looked at waiting for the worker in the cleanup, but I don't
  see how to do it there.

  mac802154_scan_cleanup_locked() is reached from
  mac802154_abort_scan_locked(), and both callers of that, the
  nl802154 abort_scan op and mac802154_slave_close(), already hold the
  RTNL when they get there. So the cleanup cannot wait for the worker
  before the RTNL is taken. Waiting with the RTNL held, for example with
  cancel_delayed_work_sync(), would deadlock, because the worker takes
  the RTNL itself to set the channel and to start the device again. It
  already did that before this patch.

  The worker also calls mac802154_scan_cleanup_locked() itself when the
  scan ends, so a wait in there would have to skip that case.

  The patch does not hold the RTNL over the whole worker. It takes it
  before drv_stop() and drops it after drv_start(), so it only covers
  the stop, set_channel and start sequence, where the worker already
  took it twice before. Sending the beacon request and waiting for the
  next channel still run without it.

  Did I miss a way to do the wait there?

  Thanks,
  Suyuan

Miquel Raynal <miquel.raynal@bootlin.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=88=
16=E6=97=A5=E5=91=A8=E4=B8=89 22:37=E5=86=99=E9=81=93=EF=BC=9A
>
> On 14/12/2026 at 17:26:03 GMT, Suyuan Wang via B4 Relay <devnull+shyckles=
s.gmail.com@kernel.org> wrote:
>
> > From: Suyuan Wang <stevewong@hust.edu.cn>
> >
> > mac802154_scan_worker() stops the device without the RTNL, and then
> > takes the RTNL separately to set the channel and to start the device.
> > Aborting a scan runs mac802154_scan_cleanup_locked() under the RTNL.
> > That function does not wait for a running worker, and it also stops and
> > starts the device. The two can mix in several ways:
>
> Should we wait for all workers to be stopped there before acquiring the
> RTNL? I don't like much the idea of covering this whole worker using the
> rtnl. What I mean is in the cleanup:
> - wait all workers to finish
> - acquire rtnl
> - make sure all workers are done
>
> Thanks,
> Miqu=C3=A8l
