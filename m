Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764077;
	b=wX3nmN3qECiuM3MbmgGEp0tx5sigalKrj2LCu9zVUKCTTz76+dSotx/0nN+UlibF9wkL
	 wir04/LUN88qzv55DYQYPNbrpJJsuqSNIJ5+YPbVTWFJm1OzZol2cCpE7Me8FrK90rC07
	 /h/01PPx+w2Y+ZP5thMbCdFM5ysnpVoT8XDvNwqe3YbjCOKBjnDEy+jOsMOatGz+qJmfs
	 i1O/Fvpuy8mTiHTo8VEXYV8n/82XHZe95kWcP4gNwDjWhtwQzbGe0ywMZWz1T0F6p//bb
	 HWTS7TQVlDNYXa09vSU3DkgSEyEWInyUPddqwC57OItE7RpwyL+OLY3AlEt1kLKMC/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764077;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=IeIDGAx34WV2GlD+3jJ2KGiLA62czJjUtjUkZP9UXLI=;
	b=rJ/QiTzz/uOT9fL82FwoVi6JC2200hJxhiSY3b9MHG6wf3fIVG+YrO9LhoPnSsEvJ7AV
	 yoJEy1wWMvMPgUci0hnCtWP+7v2pjXsIXyRgBnxpc0eafJ7ZIIcnrivghBAZaH0w2JzRl
	 Vedy7SXMDqZetr9r52oHNA+K8LhFcpvC1SvlE7TcQ9hQdJl9aPDk6UGeBLOhDyp09+Tv7
	 qzfq5+pPgTWMl8NSYEGLrkdK5Mohf8HS7Ag5FB7/P3hgX5sCwaQKVQFbbWQzbHpYzs0wi
	 IT/OXEZo4pwPUKAGx26hoc+SsNYBeR2c2SiRo+kTE9UIgTwVXBsQ+M2as5doxeYx0jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="qgj93U/b";
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD5A606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 00:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD5A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=qgj93U/b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798764073; x=1799023273;
	bh=IeIDGAx34WV2GlD+3jJ2KGiLA62czJjUtjUkZP9UXLI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=qgj93U/bCVMTBEuLV345efq4RiLOszZrhpSQWsHG3i3Rdk4fuVWx/YduHuVcqbBwF
	 9m3x8Ryr8iGhhYMWRmjDY8IwPaTBjOgrNhSMDIn4AjNwkXyph+URv1HK+cuARgaRqw
	 WteQZhPIJpFOT0KVK1IOT4p+y5EKtIIoGMj1P1fmOVmfGLAnhh8MUtX1lIuCg/covJ
	 w12Pcl5RvpbJVXd87cokIyET9om4v1x2dkLi6OJJWy2RKa+Mb7Keyn3o27RM6geOGm
	 QgyRevhGCEgR0a/ZCVzFCx0GPkTnNNPgmEOGe8xQZRPwsyQOUKGT50jqUG1KLhrLrH
	 jKzj+sw04qOIw==
Date: Fri, 01 Jan 2027 00:41:09 +0000
To: Willem de Bruijn <willemb@google.com>
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: Alexander Aring <alex.aring@gmail.com>, Miquel Raynal <miquel.raynal@bootlin.com>, linux-wpan@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] ieee802154: hwsim: fix MAC802154_HWSIM_CMD_MAX definition
Message-ID: <yZXT2YPa9Klz1sX2utIS2cQEttuDwZl4lz-RlEncBnc7zyYr2ADFMtFvvw4Ld-3LHYPRCXSutiahP_Q7CtVz3RVehbYmUID9EclrLItsRXU=@proton.me>
In-Reply-To: <willemb.a3d4fd8a1ec4@google.com>
References: <179842167863.2162195.6405559542574195315@proton.me> <willemb.a3d4fd8a1ec4@google.com>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: e477f63940ca620b618d96e8d2c67cb1a7d0e07c
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Friday, January 1st, 2027 at 09:15, Willem de Bruijn <willemb@google.com=
> wrote:

> Lee Keon-Hyeong wrote:
> > MAC802154_HWSIM_CMD_MAX references the undeclared identifier
> > __MAC802154_HWSIM_MAX instead of the __MAC802154_HWSIM_CMD_MAX enum
> > terminator.
> >
> > The macro is currently unused, so this is a latent compile error for
>=20
> If the macro is unused, better to remove that dead code, for net-next.
>=20
> pw-bot: cr
>=20

Agreed. However, I'd like to extend hwsim to support TX failures
and delayed TX completion in the future.

I'll leave this for now and revisit it as part of that work.

Thanks,
Lee
