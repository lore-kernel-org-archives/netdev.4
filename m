Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352100;
	b=fnmTKk8h+d3vQyn5Uy6IItfW0LqdOnCfbwh4j2ViKUz9UKpI10qojF1fNZRSNlSF4CZI
	 pjMvNTp/tPXw+Ree5fCu/T5lT/xq7/AvlFswxPsv+CdiTiM/fH/d6/BGlayiNxp2ZOidm
	 S/pNCno8dxFTarIwN/ymqkl/MEl3UOFxupxKcqDHEliJcenL+WU5yDYbKLKnFzpNWD2/v
	 n70J/TkfxdIipTZSmOTZOrtT1pEJBQC07JTnKoZZRnNBwcc/DX7JOiBNC9EYBf+h+YTDF
	 pIU45uPwqFu0wW9ouVMvauEduKLr2cUkfNV07PETWVJbNw+ZIdME/dT+LNoEDWGa1IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3Abc2QjGo8ywXHzmIKeN4NPj5irIWTykpyD5uyDp3wA=;
	b=s+GmLp0w5gtAfZ7szGDOv8aFRizjBiSJATNk2P5ZpZJHoi6ZNMPSROExIUTHdon+zqNW
	 VIBjH5+0e25svAVzEStj5mQ8ZUJMA8hG6Hkii1WQ2GfiZmH3VZ6tItqFBqyduITy7BfZg
	 EB3u2b3ea2ncXEtTgyWnst7+DhlspG9DfUdcTW/XdCy5CKnGbR/rhgl9LqMTmqv2a4YG6
	 fzH0mX7lJpBRyhPnTo6qpIXLcOcbC9xciEWYXHah0xcw7iGqu+ceDQbSs64FxgoWSIKP7
	 JRgLqBqHgWDBjUmM6INZ+Y/z4eUOb7ejDhU8KFuktg6j2h3QZA1iI65sACPZ5rmB8Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mrkO+HrE;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85908606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 02:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85908606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mrkO+HrE
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so334982a91.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 18:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796352100; x=1796956900; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3Abc2QjGo8ywXHzmIKeN4NPj5irIWTykpyD5uyDp3wA=;
        b=mrkO+HrEr8u55ww8LvvzNwFxvHxmWXc39IzN1Amw3KB4wOd7EIjS79KeUYUzSalzRM
         vqyLAzjILTLOko/Sgy9zE5KtqEC9P1NZBS8iGBcixrqv7rXkWZ7RkaDxFn0m0EDXjW/Z
         Xdf5N2VKZZLNh6wJbQReFqvdOMz0r4XOPDcPPvhbMbrlogeMEwU+hJAx3k9CfDecE9QR
         QjNuZ5ThJlIxNO3NSEGaRM3NlKKdeGBVFd6WCdjelJQH53yC0HngGicRkbvEI3wsaime
         LS8EEe+jrNG3hLOtFrXXLoTd6qBDG07hF5qZcFG9BtvkCedHu1ZuMWwMxTMHGEMzPiwX
         UoTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352100; x=1796956900;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Abc2QjGo8ywXHzmIKeN4NPj5irIWTykpyD5uyDp3wA=;
        b=DFgxw5td0YPtYMOaFV0vFv+q6hh9u5NTySAi701CBi85aXMbYhAU2EI78s+OzzXWOv
         AMfcA2OuaXF9QQclwC51wXcoyDwBw4RrNK62+5y4z1I/WrmMk1HvXCezBMOrxZ2BXnL3
         TaXHgyO7ZVIpgEQQShMwXRDMcQR8JAB0Aiue0qK+68aZ3BP/ZEBawy4adAHXihCuyfxT
         c6jaPfOoDc2Boh6awrf7cebdsjbRAEHrWt15gJOltA0uoyUTykNagLRPvfySTqQMzrAD
         dNYwttHl3drGrTQ7vPGUUOtDlHyPM1vq5hoN1s/0C+uOI1JwT6k8rHhHB9Undfvy9Tzg
         w3Kw==
X-Forwarded-Encrypted: i=1; AL+hErGxDQpCzAc50cZ6KcWlT1lgnFkoofdDMhP6zubT6OPP9vwFr5+6rACG7lCdfz6iKsbtyYLKppc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XwLzCWDF3Yl34a+s7sdPn6eyeGJJsP5jhewKVKy2S0N3/yOCy
	cY6P5jGilrwLwzUox/QFLQfvCl73t08XsaOJIawBZQ2YvUCO7E6t1U64
X-Gm-Gg: AZFdTZcuEQuXhvqIByGrnIqminh+wznf80zaF1+TxGeAERISEXQMHXl2SkSU7VV7d1T
	yS3OkjADXGpP/b68a39nXnd9iUsaNiMu66/lVS9MxlEot4r2avv09I8IG7gUYp7KsCoStoiDriD
	AVJ+f0yQhNczJpGQR4s+ODWLqd+ENngcJBVI0Suw39MTPeZN8asncrJprwoPGEIW0/q0ruw7fk3
	wuxXWfrnXS1H2shZ0q8p3STUnXw/6D4wcIyER6UMCnPNCYv1Vsyn/mQ7/+BdlKfmIUnzUwQVl5Z
	FbLzKKMScN7krZDHJLvvHi+cfENgvUNfqmNwha56tTTL4/cwZulYxHzApz6ZspMxVVgrgKS5VOT
	rkSfNhYSoDvrUcKPXsvopHfZDc2wZBd0C5CMrJ24K0IzGJQpkecfOW05jo7pf0MaykUdkuW6CBG
	rWzk+EVAKXvLdzKW+KcrlRxaZou0j3ErlKLuto5pKba4fE2fmehmeMXddBenHSND8dnplkSHWoM
	+WLbW4AeNtQWEEpNB1ciBZjL+xQDjYgWcYbYsEHM4hG5mlJDu6nE6Pozm1MBexx3u6FR7wP4lxY
	Rwv4v+uCRIq3ojh459PFO4UEdg==
X-Received: by 2002:a17:90a:dfcc:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b5e05533b5mr470529a91.3.1796352099684;
        Thu, 03 Dec 2026 18:41:39 -0800 (PST)
Received: from archie.me ([210.87.74.117])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12eb003esm513677b3a.37.2026.12.03.18.41.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:41:38 -0800 (PST)
Received: by archie.me (Postfix, from userid 1000)
	id 037A442527D6; Fri, 04 Dec 2026 09:41:34 +0700 (WIB)
Date: Fri, 4 Dec 2026 09:41:34 +0700
From: Bagas Sanjaya <bagasdotme@gmail.com>
To: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	mchehab@kernel.org, aleksander.lobakin@intel.com,
	aleksandr.loktionov@intel.com, tudor.ambarus@linaro.org,
	bvanassche@acm.org, takano32@gmail.com
Subject: Re: [PATCH v4] docs: kdoc: fix struct_group_tagged() parsing
 regression
Message-ID: <axIoWDmi87DtZbq4@archie.me>
References: <20261203211616.10272-1-emmaonana18@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="PXx+mgj6iIx53kvi"
Content-Disposition: inline
In-Reply-To: <20261203211616.10272-1-emmaonana18@gmail.com>

--PXx+mgj6iIx53kvi
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 03, 2026 at 10:16:16PM +0100, Omokefe Emmanuel Onanaroghene wro=
te:
> kernel-doc reports struct_group_tagged() members as excess because
> the macro transformation rewrites it to an anonymous struct and drops the=
ir
> member names.
>=20
> Keep the tag and member name when transforming struct_group_tagged(). The
> nested members are then recorded as names such as fast.order; accept the
> existing unqualified @order documentation tag during validation.

Works for me, thanks!

Tested-by: Bagas Sanjaya <bagasdotme@gmail.com>

--=20
An old man doll... just what I always wanted! - Clara

--PXx+mgj6iIx53kvi
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSSYQ6Cy7oyFNCHrUH2uYlJVVFOowUCaxIoWAAKCRD2uYlJVVFO
o85kAQCzrgWzR1Aclr/6gIbIOs0oorZ416VLiwIbjFtsvDyj9gEA3p5L3+j7JI0H
LpTecRx7t+yZbPa4iIaC33oSbDontwI=
=v2e8
-----END PGP SIGNATURE-----

--PXx+mgj6iIx53kvi--
