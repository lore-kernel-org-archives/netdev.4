Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797950727;
	b=HiT47Oau1qLSqRVPYHquXYKXmDO5M7sZZX1f7N3qKj1+1ABaHxVFcGHqxOXeyQtSKsvA
	 wXWiK3OdIenkwvd/pnQJfR/arUwYPKyhswXwgXiBFnuq1sHKiJXLTGgi17j/pmo8UrqUV
	 fhfo70HRxsa+1SZDcsLwPq2xuAlMeqeW3RgDqHH2rb/A3z+f33im6pCHUzySNiqnsQZQh
	 DZjakZTSr37gLq+jj81ZSdSc9uMAwW80X270dzFD8oWJxsGD4EPd1CsPZ400JbjYtLE1t
	 0vWzWcLZzQug3K+0mIGg0dh3jQNcsi77bR8FdWD2Vygt32UgJdzSZuUXZVr5w1pjovg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v9eFGjQf4Rz4m7IT9XJeA3Td7PT8UF76vVVwNuxeFiA=;
	b=2xga2V+JBOiAzWGVWMrLSr/jP2MsV5tUuAHdB+fXBWrDtnoe/+nbsl/QFeCFbl8rxr5A
	 1chBRJuaFQDp06DrjZb+9/vr68AZ9U6yoMXcdBj3JZlZif+e66UPs5ScpQTcvE545munr
	 I9u6BFHctvKhGwM9nRZ/3pw8XLBZV+dUcYoxbgEgOr6Fw2St1oXnH6dhSar93UCkkoN2C
	 5SGAY5x3IZVcKFwfDe6Q0pRlB0d4kFd/3P9sKfeYj/ZL7IbhTbpKPJn4OUkZMurS1P3L9
	 70LNAMG8TyDZlJRqj/6arGsHJHpdQUlzblQJui9cZe8hGv4PURO+m6qniu1H728eFOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suPl98Rz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.134
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B561606A695
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 14:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B561606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suPl98Rz
Received: by mail-yx2-f6.google.com with SMTP id 00721157ae682-8b8e5ebfc0bso2329147b3.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 06:45:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797950725; cv=none;
        d=google.com; s=arc-20260327;
        b=dJCdtq9AgLkZ9G0E7gu/PpuDwaB24UMtH8S3a/WRaWFlU3agtbxc6jwRxHgBboPk59
         APgbuwq9y6bJLJM5CJ96wcv28Vsstz9eS1JiUbkbD8wT1Ski/kYBJEMeSlKzRq8cBcG4
         Rv5Y+aq3i0qUUNV0I2lufhOSdAk7AMnSYJjYx3bd3E4XCoBaU80/XcpPA4l2Zr658OA5
         HeZRp4f7YMKKSLUG3PlDzRn/wiH8G1h0I2uLyXReeUUGDxdWsqxdEvDRBLUgDv3WahvV
         iVhwT0X/E8bMOCbMSXhJzvhTs10gnQevsdchaPjf9ktMrSVqOAm+fBS4ku7gPbimp8Aw
         eBIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v9eFGjQf4Rz4m7IT9XJeA3Td7PT8UF76vVVwNuxeFiA=;
        fh=9q4uYVmealn7z4zSRRnLSvrfjHSfz5MmQTx/He5g6CQ=;
        b=gzsVwxnb2gmY73EmIaTJzEmnY8fobS2JUHUo8gMBsjxvM8iow+YtBq/Mx5SgZ/eX7T
         q3sskMSXBvzQxeTG+SKaURrM3zv/xWj7JvAI3YX0v4DksP/tt9FeeYMl4T1n80SKF+19
         nsErmxoLvx9+BqPokhwpyw2x/jY5pg5Z6qY4pqECeCQljAiqQkxbDTYdzCEtEOoyFWxD
         hO0Mr4e7rxsHTwlwJUVAhiPmylcz+DYEAHb4wLUc8CBBdWVpgwBD6sjGmslfyOiEbVTf
         SRkV/S6zP2BmmvDWxGvtsFIbqh/EgoBWiMHXjQhNL4xFajFPUijSe0DpkNnjao/qDOtQ
         vw7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950725; x=1798555525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v9eFGjQf4Rz4m7IT9XJeA3Td7PT8UF76vVVwNuxeFiA=;
        b=suPl98RzEKVkvWk1kvQYuXWqZdY0R1vdREVVRHdEZrUlVLjMi2Mc2KeGORS6QBbhqg
         wR1+8qtkMdvyIA2aHFApox0Gzb4tee9icMtIk0Em/ZOr6jJhof+TjEqy3dgbj069+zy1
         YcxeqkwV30crDqF/gbV4jVjH7XMMAp5Xsgyf7v3KxBkgzQHdsBf8EG5maBNZiitx2drV
         /pSRbzPTEwgjLIwF2deSeCUDkLfYuEVage3NUtvuHYTmjd4KbqdlAh7RPcNzzyNnOLlE
         3dCElTkGO2nwdtZNZVgjAbkJBSCm1XJA8XamyUZdIMp61viHnsErsMW9g93FF+RTivrD
         hbJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950725; x=1798555525;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v9eFGjQf4Rz4m7IT9XJeA3Td7PT8UF76vVVwNuxeFiA=;
        b=XmBZG+OduALBF8BfLAOr1gadg+1vGxm7tTbRL6Dzmhu9ZJd/Dwkwd0K02qS5GxTK6j
         mdk1hjuoSBtdB0Y6Oh5TsMPM/vnSR3pM7dQ84sl4doinJFDIY7oULajJ2nHa/OoKZ4at
         88jkBhf5dmiEIbLTrnkKseWGl/XqoulIDg4o7laJ8QkANk3lVBVuidkqYcoEmlJWu1j3
         RSzOVjsS9zTnW4Q/8EIeuwtUg7IBcRm3aUI+OMFnpDYuSiwlcPSjhvHezj2Twmnp+3vY
         tTEnV5BFP8kXZlx24ftH41a6WQf7wRaXNWTZguYVqmfGazeJe5Bs0SM4R9UcmPYXyB32
         8HFw==
X-Forwarded-Encrypted: i=1; AL+hErGD6l0reyE7Hs9kC1TDPp0STr0iZfScwn/vWx8qJ6m45fZPwLACjcVTOpL7WOyRiWg6d6csDwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXNMoTSXjPMVfS8lknrkUReyOmYqeTZ8iujsCFpkFfMEqgT14L
	4AGEjhAnlEed7DqfqiG+z66Wp66f+qMypR21O1lTNvXkDeLfZLjajMJE7ERBg6uESGahuGXgc24
	NyhGqgrFTQqpD577l0CQ37D8IglhFMgU=
X-Gm-Gg: AZFdTZfOar2dMzyhAo431ukvXCbAdu4hFY5Y7CA88olPY7pZLgZ3VGK5/BloWWmcrkf
	NInuwEv9wOlbL0qODCA8VqIYsGpbXbQvfmtl4nravjnYQVOE5HVlJ6jczUJKCNN79XVPqh22nnZ
	/SwsLE+qUpSgb47MBPPc/ZbTBpKippGvRz5hRE8PS4zhpb9daAia0sUrVYC3NSS6RlqEbSGXtm/
	XNTYXLLS4+4ggAc/DKYSaifwn+gBcyOB9DvxOiI120PaaSjat5Etuwp8UCJLFPDQB79Ku55T09F
	QCRW79odaXCnTpGJk+Aa3TzIuuMRCQdY6avf4nqJh6Xq96/SOKyWHcdTucxJ47aEJAqzHsAGRdY
	ULO48HI7UsNf0iDmWxTXCKdZCzVcGFgRkuDl9EtkedI9O7W3qBy12YFzwS2k=
X-Received: by 2002:a05:690c:3481:b0:8b9:228f:15d9 with SMTP id
 00721157ae682-8b9228f1829mr1990277b3.13.1797950724905; Tue, 22 Dec 2026
 06:45:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044056.3893997-1-l1za0.sec@gmail.com> <179792726131.28453.10068065467947831204.b4-review@b4>
In-Reply-To: <179792726131.28453.10068065467947831204.b4-review@b4>
From: Li Zao <l1za0.sec@gmail.com>
Date: Tue, 22 Dec 2026 22:45:13 +0800
X-Gm-Features: Aa3M54qJ5yvoALA16kXVSbKlO3keV7amwfMu23qjof6aQXrRtEtccZCnB56SYpw
Message-ID: <CAAwbnpfhoL-grZtE+zy1CDPj2J7sduSutBhPC5kJwzqK+X3QbA@mail.gmail.com>
Subject: Re: [PATCH] net: ena: report a generic reason for unencodable resets
To: Gilad Ben Yakov <giladben@amazon.com>
Cc: akiyano@amazon.com, darinzon@amazon.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	vadim.fedorenko@linux.dev, horms@kernel.org, itzko@amazon.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 4:14=E2=80=AFPM Gilad Ben Yakov <giladben@amazon.co=
m> wrote:
>
> > The device control register has only four bits for a reset reason, but
> > RX_DESCRIPTOR_MALFORMED is 16. Shifting and masking that value reports =
a
> > normal reset to the device instead of an error.
> >
> > Map reasons that do not fit the device field to the existing generic
> > reset reason. This retains a distinct driver-side reason while avoiding
> > an incorrect normal reset report, without inventing a device protocol
> > value.
> >
> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > Fixes: b37b98a3a0c1 ("net: ena: Add validation for completion descripto=
rs consistency")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > diff --git a/drivers/net/ethernet/amazon/ena/ena_com.c b/drivers/net/et=
hernet/amazon/ena/ena_com.c
> > index 9b14cddf4432..9f644f29fe66 100644
> > --- a/drivers/net/ethernet/amazon/ena/ena_com.c
> > +++ b/drivers/net/ethernet/amazon/ena/ena_com.c
> > @@ -2381,6 +2381,11 @@ int ena_com_dev_reset(struct ena_com_dev *ena_de=
v,
> >               return -EINVAL;
> >       }
> >
> > +     /* The device reset reason field is only four bits wide. */
> > +     if (reset_reason > (ENA_REGS_DEV_CTL_RESET_REASON_MASK >>
> > +                         ENA_REGS_DEV_CTL_RESET_REASON_SHIFT))
> > +             reset_reason =3D ENA_REGS_RESET_GENERIC;
> > +
> >       /* start reset */
> >       reset_val =3D ENA_REGS_DEV_CTL_DEV_RESET_MASK;
> >       reset_val |=3D (reset_reason << ENA_REGS_DEV_CTL_RESET_REASON_SHI=
FT) &
>
> Hi Haocheng, Yihe,
>
> Thanks for the report and the patch.
>
> Agreed, this is a real issue. Reason 16 is shifted out of the mask, so
> the device receives 0 (normal reset).
>
> The device does have a way to carry reasons above 15: an extended reason
> field, advertised through a device capability. We already handle this in
> our out-of-tree driver. The driver splits the reason into two parts and
> writes the upper part to the extended field when the device advertises
> the capability. Only when the device does not advertise it does the
> driver fall back to ENA_REGS_RESET_GENERIC. The change is in our public
> amzn-drivers repository:
>
>   https://github.com/amzn/amzn-drivers/commit/7975b2ed3235b243d6d012c3ee4=
9ce28f1a18381
>
> With this patch, reason 16 is always reported as GENERIC, so the device
> never learns the real reason, even on devices that could carry it.
>
> Thank you for catching this and for sending a patch. We would prefer to
> fix it with the complete encoding instead of the GENERIC fallback, so
> that the device receives the real reason when it supports it. We are
> preparing that change for upstream and will send it soon
>
> Gilad
>
> --
> Gilad Ben Yakov <giladben@amazon.com>

That makes sense. Using the extended reason field when supported is
definitely a better
solution than falling back to GENERIC, as it preserves the actual reset rea=
son.

We'll leave this to your upcoming upstream change.

Thanks for the clarification and for working on the complete fix.

Best,
Haocheng, Yihe
