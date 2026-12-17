Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530185;
	b=Ar9K3zzkeLaDcgPvvUVw4jLTYVD1JS+8pZdH40t4IhxIaJEtXB9Pkgg95yPRsd1g4ZG9
	 GAZswqJTurX7OVfPBOZI91IpjZzgbo/BNT2PPsCytP7ao+KecrihAMoyWFbDK72pp42pZ
	 6R6yL3GeD1/QqKMgs0u4qfpL2q+DKsaPLA03B/OqS5eeuKNFBgNdnPP42RwcUb0NSWXDg
	 EA4eA87CLiWNOHfl9k2rhVFupKki0k9PrzoU+MzfVoATCJUMpN+ToaAQ0p2ydtwxl4kP0
	 AJaR172ezu2rxbMVFiXCgo7fhTv0sdq1wvADzSJ7zm2DLBH7FAPNv+FECY3ulcWOXnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VHtTGDxrHWeUoSYouP4MMSpLhAgxV3I1MnRB3xxbaSE=;
	b=iKn+YuGePduJ1RvRPdzzT6cRtemLRYge8SQhFfck9Te8cWtWURh9LD35dIri/QaZD0IQ
	 9nvSFyPEirBhbORWiNdYfGG7W3n+GbvXqHdoOuUMHjWR9rGTvkCNtAeaqWGNlSzJ7oE+q
	 vuIEPmGx58X+ASJ7E4dbcaVk9vp+xldmFX+7xgwMD3LWb9YLdHi1U+pcLt63UHcg6yGlw
	 wsLSsofE2QNEPduz45NflV1aDJzGAy/xcZ2LffAIqGbsOx4Gx+7iEL+29g1sp6Jokf7DN
	 I/4BuQs90WsqJCb12GVLMfQBW3Z7q4kAsWWvOdDa21eyeofo8aQ0egm1T+P0wmYTPyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwWzddDX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7776E606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7776E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwWzddDX
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so611802f8f.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:56:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530184; cv=none;
        d=google.com; s=arc-20260327;
        b=V66NrhPE2otVmq6SaNnQ4nilFwn+YDBQWL/rHTLKtAAL7/T7bpHP2FE+zs6N9AqCAa
         a1z2pHDpmKXEtK8Dg4Fm1+vNCBc6UZpLSjbsxKgsd619af1Kiphee6A6qr+mqJka4QGn
         INiPmWzLLKGI7ru1PKBEl9uYaJ+4FKdGK3CRo0JEgFYodsz3Sg4E+zw2BMxe4dEvH1VF
         RvkfCdri6kXd0hN0cnnNUyIBAdJ/Gl8bBzrtkMZCPuaeHEUs6Szrw0RVuCNNDDhsoAc0
         WdzQ2r7MHMkbAEvXBHC9kyW1C3kvpwNYp7ZEVoEWsssstlrnE+YtC9kU4iGr0B3Kbs6e
         oJJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VHtTGDxrHWeUoSYouP4MMSpLhAgxV3I1MnRB3xxbaSE=;
        fh=2tXb8xu/tOaHZyt2G0kJ7UEJlSOu3KEg6c8/d/uL1As=;
        b=XRXXc5nLzVukzZr6D/4ZvdehmpTTq5euT1JyRBgPFisE3+UHs/OH5hfRAaQvYfI83a
         6bbCFyusGKl+T31T3TaT951P2nt29XmNwHzzCxWwtCQjpZi7OD+aeziXOKevzWNY5str
         Na35Y5j40lbnlhb+Ag1Pu1FS8xlSvIFaA8zHquA0f9digqjbz7I4m0UnNPOpquPFxMls
         UrlmSqdAvOhS6tbU9vCYNA902hChl9GctrUXnCTkeRKXohmPzspHUzsLxpmEwtZ8yDun
         vBywafe1/Ue4G9rw5Ihj5q8NFFRB6Tp6mlJJvTNphRAdOHxRQdcGJuWTokoZJPlkEo71
         CMMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530184; x=1798134984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VHtTGDxrHWeUoSYouP4MMSpLhAgxV3I1MnRB3xxbaSE=;
        b=xwWzddDXR3nurgggxfWb9dEZl4XGMHLuYNYdzYwTQ4KnaEBwuyb5H/fl53H6NUu25d
         i9U+c8jb5oBoStj0vsd82P4DW553LN0GKuwYko7InFob4lgkoDmgSlPj5xUwsDG7MJ+2
         dAJT+Ql6wh4m9yrjaRDWOLgh0T6nz7pSDZCCI7Yy2QXCc3UUtCGyThMIK/v95owhMP+p
         e4cdYyyUh63bY1sqfIwTPDKrjU6Zmtcke9pIIBgb/KvKpBQTpK1uLCTIXavvINwbxwgK
         gZgwgYKAQEM5K07bohbnbLCuCV8SYrW0ASiwFtfhmaBn9PfyE8iEQi3IoFULCIbAapEL
         7FGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530184; x=1798134984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VHtTGDxrHWeUoSYouP4MMSpLhAgxV3I1MnRB3xxbaSE=;
        b=hVVk7CEUA4Pe2RYKC/O8OaBT7aoZ3ctzJnnYi3U94/EAFy6hf4oqQh4lKSGFmkhgYY
         xKShMzGU37Lx89J4w9YAdfWs2Nq73DXwKClIkXcn2euf2/hyUyXkejohInrRqdrhS5OZ
         KqYzOqoaggaonQew5pijLmKiwo3eH6BxjHzKSyAsnD3eH1Y+2TuUvttcZT8k6JOi9V3C
         fPh+SibNYU6YyIv7idxSs2QovRQrJuApEE2SjNiG4QG1pZctckCT78UB2QKiXoF/K2Ik
         oNurfqdjO3TC+040E7V8yUE2Z5zZrTC4c+ni2iIB1eT1AKe659ttD7Mw7wpUit2C5/fT
         8IrA==
X-Forwarded-Encrypted: i=1; AL+hErE3OPMbyoGm2kAWnZe52FIkhilRllXjoCaIqOXieiy2wYflUIRnfkvYFSPMRPQVBQ78M9MeAsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGQXGwaL7wlN2WXvlpOy3/jsGyT0zsI0NjQFm9LBsL7hp0MF2g
	aP/ze0Mk5CvDoKLoSdvibZSEZhXznoNY3Kki56IykCRO28cHCZrCC+21tw4mUXR5U5LroWL2jj0
	14gldGzDP1/IrwdpdYsIClm6Z9yVLaaE=
X-Gm-Gg: AZFdTZcZG6j4H0s+WdsAdqGUWnG0i/tWxS65PwXneCnd9XxXCdXZl0uOpjD36J/driY
	gNF0cGaZLIeaxb7ro6utUzd0JShgti8ySYaTE8XUKHl9EtOBHl3Dvm0ezDeR67c2fDNC17j+Us4
	MCvyWUOTyDrmHQCS05pdUXEK99FioBUBru7nwsh2wzMrNMDBZKZ12geiwCnLAKlacP9O+t5omHU
	ITlEPG656emmuZIYc0ZPTVF4pqk3zCK2Arokg108FaAWiL3eyYC1ubi5hG4Vf64f+IX0JedZAQO
	N5FRDqua93ZQuclxGN/gpns1Gw9FDhwSO602KA65zM3kxz4plFALMPN705G7aat4j0tyqFQWMbm
	O2BFhfKUjTmvm8lyTjVa9yLNYbxsy8Cnmh6e2t8MWa37qaw0VK0lqRYL8fDuVuWlQEW44rdbCU5
	6USq7jfMOS+OBayB+Y1/gdHZiv3HidrCHTvqI++g==
X-Received: by 2002:a05:6000:2882:b0:4eb:1759:1cd4 with SMTP id
 ffacd0b85a97d-4ec1de58203mr5231252f8f.23.1797530183574; Thu, 17 Dec 2026
 09:56:23 -0800 (PST)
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
 <87bj6l9tr1.fsf@bootlin.com> <CA+X8SdiyX-zGXcr0CL3aq22jyZXbN-=1UZ1OQAA5JEPi=LcUow@mail.gmail.com>
 <874iccdjbz.fsf@bootlin.com>
In-Reply-To: <874iccdjbz.fsf@bootlin.com>
From: Wong Steve <shyckless@gmail.com>
Date: Fri, 18 Dec 2026 01:56:10 +0800
X-Gm-Features: Aa3M54oiQySkmh7xCexQDWy17cJLKLVb6nuMqV-ouMLsS2mUQlTcWusDDBUkCpg
Message-ID: <CA+X8SdgWyTycCPU849SSQKJpWiboEQfDJZ5V+BJj--cD6=oEXA@mail.gmail.com>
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

  Fair enough, I'll drop 3/3.

  1/3 and 2/3 don't depend on it. Can they be applied as they are, or
  should I resend them as a v3 without 3/3?

  Thanks,
  Suyuan

Miquel Raynal <miquel.raynal@bootlin.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=88=
17=E6=97=A5=E5=91=A8=E5=9B=9B 23:21=E5=86=99=E9=81=93=EF=BC=9A
>
> On 17/12/2026 at 20:45:10 +08, Wong Steve <shyckless@gmail.com> wrote:
>
> >  Hi Miqu=C3=A8l,
> >
> >   Thanks for the reviews.
> >
> >   On 3/3, I looked at waiting for the worker in the cleanup, but I don'=
t
> >   see how to do it there.
> >
> >   mac802154_scan_cleanup_locked() is reached from
> >   mac802154_abort_scan_locked(), and both callers of that, the
> >   nl802154 abort_scan op and mac802154_slave_close(), already hold the
> >   RTNL when they get there. So the cleanup cannot wait for the worker
> >   before the RTNL is taken. Waiting with the RTNL held, for example wit=
h
> >   cancel_delayed_work_sync(), would deadlock, because the worker takes
> >   the RTNL itself to set the channel and to start the device again. It
> >   already did that before this patch.
> >
> >   The worker also calls mac802154_scan_cleanup_locked() itself when the
> >   scan ends, so a wait in there would have to skip that case.
> >
> >   The patch does not hold the RTNL over the whole worker. It takes it
> >   before drv_stop() and drops it after drv_start(), so it only covers
> >   the stop, set_channel and start sequence, where the worker already
> >   took it twice before. Sending the beacon request and waiting for the
> >   next channel still run without it.
> >
> >   Did I miss a way to do the wait there?
>
> It's a complex situation. I understand there are downsides to the
> current situation, but I haven't invested time in searching for a
> solution myself. LLMs help a lot but tend to paper over the bugs rather
> than fixing them, and I believe here it is one of these cases where the
> locking is not ideal, but this patch makes it worse.
>
> Thanks,
> Miqu=C3=A8l
