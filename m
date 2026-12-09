Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858492;
	b=YRgtulAm1J3NXOLaGQFThyuf8QiJZ2v7hynhe8WspM6tauVO6rKgUmUTtOBMEmsRCJic
	 Cdikdj0B70o1lprG+txHHQ4HhBvLFuKFChM4i4XIWze43kgKOhfIAqENpJ5d0GF81lGId
	 9Foyr1djDDhATogGip8ZUt3YnIdYUuk5qdy8MCPdTj7RA0KkLKrUNIqXYFsYYqStbGgpr
	 AVOmUCFsRw1U8XTluEXs8cZf4AgPTFdgU8mrUaISPUUMNQ6sJBGH2Q9v8CeSmttgR9wfH
	 YJdYlPhc+HxMcgUSToxvhx2jLp7AUS7HhWILbdhYXdw7gP9SARAxovmV1CTdQ0cSzSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=E0/MpJFVh1crKvYg+5HCjwpeXLlKsiU9k00o45fvz/c=;
	b=l/xpCOFnDNWgnAZh+/Yb4mjx3t3aS9NY6IMiV56SgeKH2XoG1h5NPjQ1JFJieVjqMy/W
	 gBfH+jHXEzvrNq+SAW1bXclBOcCZGfSVbp8Lr5bY/nXDg9jJmTPO/aOW7U3AN3XfzLyx0
	 r5duzHdgugIMowqglGV/Y2yFbeHz27TaenAqP9khfFiM3KEWZ91drkK2stCGqkajs641m
	 0J/nc1HaUkFgBxugHtqoRXvrj71e1+2BwsqRj/A8WgRf2ETMA4eElEccCQ4ib3Cg8tm+n
	 2ixGaH3jtAkJicW+Rujhk9BA0iL1L+VELUZHZhh+HD4VUaIv8G/WbSqA4flPv2SstNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mgd6WH67;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8F3606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 23:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD8F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mgd6WH67
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e498d47efso1292271cf.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 15:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796858491; x=1797463291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E0/MpJFVh1crKvYg+5HCjwpeXLlKsiU9k00o45fvz/c=;
        b=Mgd6WH67UTOz3s05e7dG34sLrFKZSkItwhVX7Rie9DNiHHCFoKRFp27Njw2bUYN3Ju
         ufTc2nsw+E9tZnqh+L914E4rWMHwOFbTScR2HssWYbq1Mc59+u1hQBNT/cs5mH0YkTH4
         YrAJNwqy8AN2BRrvasnwTi9TzwBfXS6GjVd4+YSzRu6/cU/g5XiD8fQc8+0dLVFSYvIh
         HGkOYgR+UayZWrjMjRXHxXeTvalBe/rnTU/64amYIujzF2Z3cvgsV6E4EAM8GEnDG20i
         HyzSa6NFu/vplCjGwVfZ3HpBJtrvQ8DSZImkkTiXgBXz7PS2kN/qhAYGBaIblYtUoK6d
         3ckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858491; x=1797463291;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E0/MpJFVh1crKvYg+5HCjwpeXLlKsiU9k00o45fvz/c=;
        b=BF0PG0b+arTyDB3FzbVld4pdVSTlaAjy1pbHD2GD2dAdfQD3koT7KA3kwfw0JBq5vl
         vkqLKhwYylEiTEbp+KfrAj6inI5yeNef1XeH0/VOlSZgA1VjTQn/YabkJ8x1kxb/i9pL
         A7xjZMzXu05fAcnb4HBVuhrQzYWgBzHpnZg7ccZrxPJDKd1C9WGxWhh58jCEbV6o2/+L
         qSGtL9kWJQ5pz8PZNDT3r9phirykls+sBXxkJESZtDvdL3xjCrhjTLBFNMrjSGhz08pO
         xlPYO8cOvTio41Ltxc/Lw4e6le4yZ21XaCYuUe0fBBT7wcotNIubpBGo7nI7jOFmFoBW
         0qHQ==
X-Forwarded-Encrypted: i=1; AL+hErHx87y889MMNh+mcYZzJfapN95xTKthV6dnXoN2/Hm0Ect25hcHhIuYVucis77x3Qc+BDhm4Lk=@vger.kernel.org
X-Gm-Message-State: APuU4Z95QWCbjUp5EvQT+d4PGez0Ag2MBxpch5DlYryh2iOSzw7nMHSY
	NHk2C8Mmd3tllC/S3QrPG30X6vrVgFvJ/+ktVzYhDY6jjSnOP1Jw+2Rb7hTN0J8lA7WVU9v9sUj
	oLEuwYBMUOA==
X-Received: from qvbdm13.prod.google.com ([2002:ad4:4e2d:0:b0:921:d9d4:b805])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:992:b0:55d:bba2:5117
 with SMTP id d75a77b69052e-55e7da67efcmr60201981cf.57.1796858490628; Wed, 09
 Dec 2026 15:21:30 -0800 (PST)
Date: Wed, 09 Dec 2026 18:21:30 -0500
In-Reply-To: <CAD++jLkEwRDTjaTQS9OxFE0QTarWZbw9W2krHZVTEdkxc40ZuQ@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130-rtl8365mb-ets-strict-v2-0-9639f6f40499@pengutronix.de> <CAD++jLkEwRDTjaTQS9OxFE0QTarWZbw9W2krHZVTEdkxc40ZuQ@mail.gmail.com>
Message-ID: <willemb.4bbef8fbf0a9@google.com>
Subject: Re: [PATCH net-next v2 0/2] net: dsa: realtek: rtl8365mb: offload ETS
 strict priority
From: Willem de Bruijn <willemb@google.com>
To: Linus Walleij <linusw@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Luiz Angelo Daros de Luca <luizluca@gmail.com>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"=?UTF-8?B?QWx2aW4gxaBpcHJhZ2E=?=" <alvin.sipraga@analog.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kernel@pengutronix.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Linus Walleij wrote:
> On Mon, Nov 30, 2026 at 2:23=E2=80=AFPM Oleksij Rempel <o.rempel@pengutro=
nix.de> wrote:
>=20
> > This series adds strict priority egress scheduling to the rtl8365mb
> > switch ports.
>=20
> The series:
> Reviewed-by: Linus Walleij <linusw@kernel.org>
>=20
> Yours,
> Linus Walleij

Thanks all.

Unfortunately, it failed to apply to net-next. Oleksij, please respin.

Error: patch failed: drivers/net/dsa/realtek/realtek.h:45

pw-bot: cr
