Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607711;
	b=HmcdHSvfSf42iExn9aPBduE5D4hN0WxVq9zM5KC54SuVSPDwJ3LUJeIFbw49cWPmC+5y
	 N+IS0NN4lQI7By89Bya4Qjvy7+tbrPu2zT0xXfCpF8VJ1B/W71E8MHK979oYRbuuc0Dyn
	 Ecd48YUpMdTRkG5oAerceGR//H/EKmKdtl2kKygq8cyXwMyofisyyygGd7OPTh/vdTTF2
	 IOYtZVM1DZenqkUVrah1Ea+NkI0nX7F0/j/sJBg8SFAZCbtUN37ClHdTUSXfGKbWpUGk6
	 d7eDCZuHLy1MqTP7w5zSJkYMMRb5BJjofQdQmQ0GHVtsEgsJSFfPfInk5xDFnIhWN4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=Kkc7awXuHRFpLa3MItBJRgWXuyHzuu4Dj56n5PJoFuM=;
	b=dEbWsy8pi/DmpdIwjbuclmXZsMPABdvOU2yko+AOiYqUubRAmZbqVKQRFC1ndy0vDDSQ
	 9IYrYUTYTAWh7kALibpqmnzDihwVlA9TUsG9LhPt3+Kzgyn0SAD/TZZBSNLXNhJGVOiBs
	 jBuknUvV9VnVSLVq7SGaopRwDDkr9bwHyC6UbBfQoSepbAyC1YAiOO5MjARRKKkaLv2sF
	 eDa4l1w1EY3SCFShrzbc5FlttNdmRTHcoxE50EWhyJHQlcvJZkDTDRSXOxnfbuXxJp6Fx
	 AJMhDRNgiixhSifsEFxr5lL2yw2aBfejvfTGa1zqUVl7HFwCxLnewQBDS4U8xLfn0Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Z2ethneT;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD99606A685
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD99606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Z2ethneT
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5552e47aa3so298025466b.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797607710; x=1798212510; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Kkc7awXuHRFpLa3MItBJRgWXuyHzuu4Dj56n5PJoFuM=;
        b=Z2ethneTslwtanhHAWhpeZ9XAwqmH3mB8xmtVoeKPKJyYsu/BRSoZlIUwt8xWksRQO
         ngZxOv+0D+WJ6fHGsdhMZ+KVpbky5zHITdt9k5ScjvcDfLCmXhCBLE8GSSV9z3yTHcGk
         H4FTZ6/mM46IvRjtWOYzFQj4s30nhIoZK9mdb3kNu5vL3unZmOriwXJtCMrgvmN5LKKl
         740wIjqi5qT35IB+TRBdJ4yaaChFkpTMDHco+lUevLscndGkaaaft3TxY+X9etOHOFrH
         rdMFVV6cb/IjoohaLikvGEKDSfj3s1zRkMKLs8ms7w8C+aWgFQKzwGxsx4CSpAR/v9rd
         Rm0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607710; x=1798212510;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kkc7awXuHRFpLa3MItBJRgWXuyHzuu4Dj56n5PJoFuM=;
        b=Di5c+yFuVVkj8hp6GIF4yStdBq5FO8WtW+z579SvjqkdFTRTgZYhrAzdLulkMWujlr
         KDXW5AFl3inUwFaMSJYzmZ1M9tNENGSZX5+ua5BjMQl8iLd9vKUufVWZ7mTopqNqV+Tb
         D2Hm5CFxwUDYZEOyyMSq9LdvaA/INp7iabLOSMFAV21ABFbvQ3eUU8ErJTmDiLHWCLbL
         tmfMJypHU9mHmaOumTRYDR0ZYxCQYS42nG3ENREtAuVGwambdoZHbSPRK7+EasAyjvuY
         E4B8epSgCxuBTsHqKqZDHO6L4YEyk+ffXdJFOZ2DJYRjBMP/CdPU1EUMAWNseecFxP0l
         ta4Q==
X-Forwarded-Encrypted: i=1; AL+hErEZeUwHWdzIdAFSWVkwb51hCAWON6TuZkcVhC+APtGxAmnkCpNN2QKkJ/SBO9KpIIAE488lFV0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpy8Sh+0074KInni1lPYcYK7oQ+THdgURz2BrpZipzYojw0eWv
	ZDbFUJuyZLDGp+ukdiq5EQC9IiHC8SNlRcjs2BP10F5KjcaAw65l67wC6u9TV0ZJzw==
X-Gm-Gg: AZFdTZdaU5buIgkdLU6pfKPL8iR4bsNTSxxpo3gHTykwCW0C2J8lqGoazVoXsWqY+M6
	iLzjc/EKWJmfoBizqJS9SWsWakN1yfpgWPbrL7PUi4IaWPgsrjQWkC8JkPrgFtw0SOTfPW+E6KF
	CNjvFGiCYFOoB4Xzhu83/4DgkeUGz5o+uM6cwGf3vPWrJCgQEC6qdFwPpH4/l0pUMBagT1xJPB5
	HsykkU9GSdACn9fh3VAEjDGIVhUZuKJorpPpilVBlbDVlj5P1cI4P4eHAKGpqQsUIRsX1jfaVc+
	Pqy8ih8ygf1n0cLqz1wVfDSr+sp0qixO7Tm39cZ7ZFrmpK/ozhUWZ8ivxLuef7PHC8dgfK28wMm
	9R2N1gFwY3ak2VQljl+/rzRwCkaFz1tlA15GtAZYu7/AD5L2AsOp5NYhTqzHsaRIUmWHBWcwi1h
	xRedISB5wJpSdqocq3cnruFWkycm4IH1gQo+aNHUJdvVnzdLlw5Fw0kfI111kS/aPGJV+HGrP3e
	khHcmlpHQ2gGesjDR2sNdBYqbXffcDHIBaUXglh3TZpzOG5O88Kilpv/i20j+C48RdpEMvDYtSx
	gEZnMxOe+uFiHAdHEw8IV2w1hReXZky7liYvznUsybDcBWeOaQpmLGVC3L5Z
X-Received: by 2002:a17:907:3f1c:b0:c50:4a70:b7f5 with SMTP id a640c23a62f3a-c56bf84198emr209588566b.17.1797607709704;
        Fri, 18 Dec 2026 07:28:29 -0800 (PST)
Received: from localhost ([2001:1b81:8ef:a200:250f:209f:fdf4:5c77])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e901f1sm270943666b.19.2026.12.18.07.28.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:28:29 -0800 (PST)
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
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 16:28:28 +0100
Message-Id: <DNNYR0Q61041.ZYYF43PNR2AI@9elements.com>
Subject: Re: [PATCH net-next v4 5/6] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Po-Yu Chuang" <ratbert@faraday-tech.com>, "Marcello Sylvester Bauer"
 <marcello.bauer@9elements.com>, "Russell King" <linux@armlinux.org.uk>,
 "Tan Siewert" <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>, "Georg Hackel"
 <georg.hackel@9elements.com>
X-Mailer: aerc 0.22.0
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
 <20261217-umac-v4-5-5b09ed224277@9elements.com>
 <3aa94eb9-14c9-426b-93dd-518b8c2dae88@lunn.ch>
In-Reply-To: <3aa94eb9-14c9-426b-93dd-518b8c2dae88@lunn.ch>

On Fri Dec 18, 2026 at 11:13 AM CET, Andrew Lunn wrote:
>> +	umac->phylink =3D phylink_create(&umac->phylink_config,
>> +				       of_fwnode_handle(np), umac->phy_mode,
>> +				       &umac_phylink_ops);
>> +
>> +	if (IS_ERR(umac->phylink)) {
>> +		err =3D PTR_ERR(umac->phylink);
>> +		umac->phylink =3D NULL;
>> +		umac_cleanup_phys(umac);
>> +		return err;
>> +	}
>> +
>> +	if (umac->use_ncsi) {
>> +		err =3D phylink_set_fixed_link(umac->phylink, &state);
>
> With a fixed-link node in DT, you don't need this. phylink_create()
> will parse it.

Alright.

>
>      Andrew
