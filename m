Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798752593;
	b=E5VzTOoUKmE7k+WZ0q9WBksTcV8z7lOx7/6dvkC+i/OCHVr4Yqeyk/JxdemKrT6Lxrca
	 +yOXxAolZCMLzlcExjOBELpinJ2YVvOz0RY9TU287i6b3pWQKxwB4nS60pB+z7AG9A9nj
	 v2X/2zlOc4OS3mn9R54uO9aZjX9kAuZGZem1RW/Gs1hy8s2gAS7xO/hiPqZpNE/PvUQnn
	 5aCIHzz4yExu1nU31JY8gEFaUy6W7vAAujilUI/Q+Okwsmbg20Fqvh7QWJHTJHvoiWW65
	 eETuIqZSwJGJFWC3gTZZUBgDABvwQwM5x1WwLhcMQa22Ov97Wr9onqdCMOh5BVUhMyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798752593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=UvU80SC/1y/ps05rB51qtGAkMJAtJIlLeXNGO2ZSSLQ=;
	b=f0Kb72XMQRthh3MY2EvNJxhXdnOZzhojNQ3b+6EP++rYfQG2NmBH4mysAu/+teeBlRNv
	 qwm8dsIApOER1pX2HCPHNwpQJM7Eewo8xbXt2roamS7LJ2jV424EYOc925BX+zrKDMrG5
	 LJgeviIryYXpWJJAd6yTTy30bhrLEzgcl7xcd5buNGHcPmMtVtQ9CY+X5EFKxKaqD1IdW
	 yvI8MdO/qCusZ9RnW+/7m4yiGHn4Xyykp+2u4yXJ5vMkEJawYxbqHvifOCJOEKex4so5x
	 xtgKY4JnQ/u5wLHIXrF71kZzVEJLhOziOWf6M2Kj3xSBEvyvQvM2Z3cqXT7xIjNhU4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k5shKiOd;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450DB606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 450DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k5shKiOd
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9531089004bso1606270785a.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 13:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798752592; x=1799357392; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UvU80SC/1y/ps05rB51qtGAkMJAtJIlLeXNGO2ZSSLQ=;
        b=k5shKiOd0OSUf4n7eN/lXhp5zXgQJ1dobZmhYdu5hYLu3WPaQi3U4qbBzmbcT6uT5y
         F9shBFIRVdbj3+prfNb9JxhZg/A95eNfifz0yQMDkhe4626YuvgS8K/yEWkX6gA59wVP
         U+x5BeoEc5KzpK6NRTsycWN1VKKVs0B5AjbMQI43d0oi6OyUyBeGFC7Vo7FAxPWX7UtF
         i09FBiSNET8/IRBnvVVcEviV++GeFPT+iK3AZXPiDLlziH2M21TVYMYUlNa8v5IK2AGD
         tc5keM7zjAMZxz+01Ro/xIB3i7J80c3F+izzcLyPGsOksMePefRz4/TYYSF7rpcY6ZE5
         T4tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798752592; x=1799357392;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UvU80SC/1y/ps05rB51qtGAkMJAtJIlLeXNGO2ZSSLQ=;
        b=jRA3uB5nGE8jqqGtuYwdH+SJmbTNfqaqLHtAyyoVXCg0tlpbKXLQfJ7y0Cn9pJndB7
         pnCAD7TlHOz6vKani/mIDK0iXQPPIFgsP5I3hpAsdUCPuDIBLmYAFQEOE21H3CE7AGBS
         UHwIdZWJR7UVrmXP7r5xNNZd4heuB5G0XCLIRPrpaOvRBuEkUeBLSenWiETPQMGE6ta6
         oP0PvUpH/Wlq0foFEDfWDvKg4jK2KT9nB9G2LzA7Ct7uZg9kUDPMB6LPhrzS8w01NSpW
         bmqEnqyf9ETpp69lFupUrOFKG8LzP4TIB/qBu96S1yrIN65Gidnxl58HIdNPDCyNnm1k
         +bqA==
X-Forwarded-Encrypted: i=1; AL+hErEez8KszP7TXkwDKYOt/EIE7KqInQWPX+Nl1Kdspspmgot5WguiRcK0RDvMkn2pAIXjSTa7wss=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdvzseZtas1k3WAueJAxI+wfFNjatDAR0HWqT8eUpW6THO67GU
	t9EQ7TPWhcgYg08PyWcHzpwZ+NCNh7BMrmyZnE1zg/t43nFHauiR/w8QGQEhD9Z5BqWOucU1Uo+
	5HWXpmhPETQ==
X-Received: from qkkh13.prod.google.com ([2002:a05:620a:10ad:b0:953:72a:3638])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:1a2a:b0:952:8fb8:cb87
 with SMTP id af79cd13be357-9562bf08a4cmr5288144185a.28.1798752592115; Thu, 31
 Dec 2026 13:29:52 -0800 (PST)
Date: Thu, 31 Dec 2026 16:29:51 -0500
In-Reply-To: <20261228202512.412685-1-omermetekaya0@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261228202512.412685-1-omermetekaya0@gmail.com>
Message-ID: <willemb.1c3090cec50f2@google.com>
Subject: Re: [PATCH net] tap: complete the zerocopy buffer when the device is gone
From: Willem de Bruijn <willemb@google.com>
To: "=?UTF-8?B?w5ZtZXIgTWV0ZSBLYXlh?=" <omermetekaya0@gmail.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Jason Wang <jasowangio@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Cezar Bulinaru <cbulinaru@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

=C3=96mer Mete Kaya wrote:
> If the tap device has been deleted, tap_get_user() frees the skb and
> returns success before the ubuf is attached to it. The ubuf is never

Key here is that the function returns success on this path, after
which it takes responsibility to send the notification. Unlike the
other early (error) return paths.

> completed, and vhost_net_flush() later waits for it forever.
>=20
> Complete it before returning.
>=20
> Found by Sashiko. Tested in QEMU with
> vhost_net.experimental_zcopytx=3D1 on a deleted macvtap:
> VHOST_NET_SET_BACKEND hung before and returns after the change.
>=20
> Fixes: 4f61f133f354 ("net: tap: NULL pointer derefence in dev_parse_heade=
r_protocol when skb->dev is null")
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

Reviewed-by: Willem de Bruijn <willemb@google.com>
