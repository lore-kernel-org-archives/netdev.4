Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185603;
	b=dqnrXeWf5bU+9nYutOc2bN+eE5OMMKORjPAlif3Z3ANG0rGOLGO89sP3AQW248iiKTuT
	 b9W7PtuYcndWHSBvUuD4f3yAraiXCYme6pAUcedjTu/b4RMce/jyrFaELUBxmb0KYLFrL
	 e/rSE9ecuFwbpam2EvB6QZA9QQ33xDknVaVNmF0ht5nOqasr6D6nt7Q8eusmz6EChJMGM
	 Szu/21RFZr4dfYk4pa45gRm2BXTirMzQgskrCtmw/nYrwJUz3XnqyOqa6Xtg9ggnCIBnR
	 dgCJYjvfRK6cKW0E3OW0dGiD8JGmH2LQPJmXjYWIlebMmkEytGDDX/UV/nSxjB8ws+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185603;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=+bDfucpoxlNjeAoYc91CRqe7GB9pBFBNAioOW83NSvU=;
	b=QYpnU6wV/RckMxMwCgcLLjCBMJ246GHzUHPMf8BtxSOoTgdmtDkA8R6jO181cD8fG0YO
	 xwlw0uZ4EfjYWVOJgMxbXaTkpwbaeB7YFhgSIfTxCirjdLbewwDUoLCEv6oRzyDT/xsvc
	 p4JsLCkRlR8znMcJa9QQ9K6g3mQB0K5uU7mRHSUuOC9Euz4qU1OadCOlthaAErax16y8y
	 A5XI5kCmUCxdPVO3iirwow/G+yvjYMb0kUsqR4xAtXxOgQ2+b9cae3rem13F+6PsEQ2d9
	 NdVGn4WPN2GL7Ew8E/5imyifyCOY/mrf1025teVYnXrllug3Opt+fRhq7Hmtxm9jGWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b="a/rwJv6X";
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A65606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 18:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19A65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=a/rwJv6X
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EA80610285C;
	Sun, 13 Dec 2026 19:13:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797185597;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=+bDfucpoxlNjeAoYc91CRqe7GB9pBFBNAioOW83NSvU=;
	b=a/rwJv6XztTBts1Nv+AGGBUZxwkG61eRcBksqxgF9RtBh9nI6MZewuGXUccBpd3iWU1c0P
	Hrh6rylwsg7cJyaCNzo4l8Wd2kOm60iD9hd2zCpg+5Ve77vS7Ux9wRHSJDLgqAfoFonuzA
	krZetj2D8CuncGJrHI8lxk0oZJye0RDfmLIXLd2J61Dsm02Z+6xf1GQgGiSYUlog0Fcp5g
	a2Fqd7+TQ4xa4dwvQVwW05Jr4uM6OUGmKliRQx1kfcnJGCWKpmfkQaktkyksfsEp8lwwQr
	yOfwdlQ7q0foYYGNI2Uu28YmuNJO3pT9hFsT8JiwDR9CpYHbnfqxOkVlNwxBwA==
Date: Sun, 13 Dec 2026 19:13:13 +0100
From: Pavel Machek <pavel@nabladev.com>
To: dickson.wu@certik.com
Cc: cip-dev@lists.cip-project.org, Pavel Machek <pavel@nabladev.com>,
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
	Ulrich Hecht <uli@fpond.eu>, Zizhen Liu <pointerliu@126.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH 5.10.y-cip] net: skbuff: propagate shared-frag marker in
 skb_zerocopy()
Message-ID: <ax7gObYH063kZ-Oe@duo.ucw.cz>
References: <20261127-cip-nfq-510-v1-1-100519287635@certik.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="NIcldUFBVJ/BrgR0"
Content-Disposition: inline
In-Reply-To: <20261127-cip-nfq-510-v1-1-100519287635@certik.com>
X-Last-TLS-Session-Version: TLSv1.3


--NIcldUFBVJ/BrgR0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> skb_zerocopy() moves frag descriptors from @from into @to and takes a
> reference on each frag, but it does not copy skb_shinfo(from)->flags into
> skb_shinfo(to)->flags.  A destination skb holding the same page-cache
> backed frags as the source therefore reports skb_has_shared_frag() as
> false.
>=20
> That breaks the invariant relied on by later in-place writers.  ESP input
> checks skb_has_shared_frag() before deciding whether an uncloned
> nonlinear skb can skip skb_cow_data(); with the marker lost, an skb that
> skb_zerocopy() built for nfnetlink_queue or for an openvswitch upcall is
> decrypted in place, letting an unprivileged user write into the page
> cache of a root-owned read-only file.
>=20
> Propagate SKBFL_SHARED_FRAG when frag descriptors are copied, as done for
> the other frag-transfer helpers.

This looks okay to me.

Reviewed-by: Pavel Machek <pavel@nabladev.com>

I can apply it if it passes testing and there are no other comments.

Best regards,
                                                                Pavel

--NIcldUFBVJ/BrgR0
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCax7gOQAKCRAw5/Bqldv6
8gD8AJ4wUzu7tDb94l9v3XaqX2vbF2TgvwCgpHTGct+quLyfgGj2pugnjHI/0MA=
=1SYT
-----END PGP SIGNATURE-----

--NIcldUFBVJ/BrgR0--
