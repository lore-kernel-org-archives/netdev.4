Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727437;
	b=xG6syVtB9Kj0Xghxw5Dld4adk0I9Aar0CjlWH+GJrPwvDod44AztF0qEDMoW77x5N7u5
	 Blx+/sMwWvcUJJA/EapgT6jAJ+aZaPZPHLmOXGi6gX06gCY5H8E+V2t8AsPbfq60lPTYq
	 DpdsgX7NcsfcvEMAry4JUa79L4jt0Vs5SJ6lwBtTaO15eMJo0+oo5gXy2qwNdmxqfu2Yt
	 LXDvzz3/peXHLO2Hew/cwfJl9TGXxVOF10LJfhdKOV6Nngn/6qxzxhjrJD7TLvCFqo5nX
	 jHe8RHQwS+32pQcNJw5aFS70JUpH5lu0M2SyK+35FGQ16krY5VIPEIH4zYwyBi/acaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0jlLk/PNv0kueoQdd1u1KpMQGVhRLvRd+PJdXwJbumc=;
	b=htJxc8+OoKAQAZM62sZ9wC08nGwNVFS8ks2rBMGVw6V6TBoSeNZawl5D/0Q9VZ7XbcQy
	 676Y0JSEzrDqOG1ZAoBnWAFc9y1WIjuNwHlb3Z+wed5y8q/SOygzbN+ZAPVO1JTyZSXNL
	 g1jKVqwe7dxZjWAw/STcQgQZrosfnK5HhLm1gzGKssWhcED1UOPycx3jJbBzf2+khDjIu
	 Ys2HXd1ylPNC7VQJOA70ngJ/vLaBFRHTlJe66GSimOByjGca3rKxyxSXeHI8xxmP70Kds
	 tm65okJQhsa7YgH4T1YJpNVbcGxSo1LXlzZicSYWZQPgd8sbSSF0rZZonoj+7mXCEkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pgw1YGfY;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7026E606A338
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7026E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pgw1YGfY
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f71743cfafso741285ad.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 16:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797727437; x=1798332237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0jlLk/PNv0kueoQdd1u1KpMQGVhRLvRd+PJdXwJbumc=;
        b=pgw1YGfYS/yO92s7oU6hnmGj/4TE9jJkiBdoNBC9TV4CCAMxvRCbpPRAqzsWZTkUqs
         mL88lf3PRpr2OLerrI/UarNY1Rr+ra4XY8UHByvBo/bFaZq9Qz0YpWSi6R7LSa2RgJMf
         2KcrNUWpb1ko5mUEk1ARuViNnUeDdNyxpfbZo4BmNyjCiIQGPc9mYNSWoKzsJeVRskhZ
         BUodh7IPL9TLreBwI5exmYe2/VaOwgfRKtZnnTa6o7Fnqe+ze9bPK9tko2kgcbpHmIeR
         d7nxAVNi/+2dTHKZqEITsGqGT8MTcG034Ia6Z0EacPca1X6Q6x5I1t9QnCb7qemuzIFv
         iUpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797727437; x=1798332237;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jlLk/PNv0kueoQdd1u1KpMQGVhRLvRd+PJdXwJbumc=;
        b=sZN/07v/ZH+5gQ2c5gSnMqNJboqMjeAKfW0KvvSIe4h2xOaZXLjwkCO0rzgOxVV4NN
         G/uu6yCrALVR9zVqEaV7oUA5mGoSz5lwSG+MLvhTNP82+EjFYf6i2TYYyVEJ9QQfhI2u
         1QSLK2dtsptV0ju0mCypqrtDn4LQ+QLaOz+zkAu2MYdyFXIslHTOiFtDA8oN/rrSqyLQ
         IbjOaVqKOHFLVvdPc2BYs3Fgu9fO40AkJf4FN+9AzSy0mNaATSpcdForvyrkJM21XeW2
         1qhGMnEPuLVyTz/INDMysaZGegs5SWvVaV/49QA98ds+Y8akOxjaC1CJSPOXrLY8QC3l
         XZvQ==
X-Forwarded-Encrypted: i=1; AL+hErFIf4WS5Y4sYV8uIkjjXx6NW6Se6912iVZeZMupTaJRPj0G+9sljbd/kCMuR5zmU33VwV31Goc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDi5ypMBAF/2HVH+dMoJfhs03R8Uo/jFEQvva+n8IwpEn29U2K
	b9uEhSpP2WIwyqDJH5KvdWYmcFx+fO4EgJ7o4uWfeBOiYyRV6MqnWJGa86BvqwzR5Y8=
X-Gm-Gg: AZFdTZcZ1F2tYuVlmlKRgRi/BNwOIOOVY/sSG//kooZdQ5a1v0uppsXzhVL3OTdB39e
	srFEwwOvsnzMgDcLqBZEY9yi7o7FR3ZdKkdnfQpAE5YJvD40iLixNL9aqlhiTJd1fSkZkXex6S+
	iCxSecQ77wZzVYcMi6+IFZpn93dXLsimvkGKSShAGdw2EFqCzRtilbaphMYVrrCQfXDFW5tWtbt
	Xe95WvQ9WbWKrrCGJZ9ShuSdeHwbKcOWWySd03aaugnNfThxyAksUq8H4fV7BJ2sKTm8hWWrW2h
	gteH6fI3FTXWYMCJ6gD1wFQtRmcsgyKrcOa/QvAHb7XRXqOD+3VHqx0mOAt2he6PU3mnjmSIyjO
	+fAjZvnEiE7AzajJ7wID7+FujGwCuZj4OGQc/RuGmIucPk8NT4vlgMajUM8a/GIu6GgiRyNUAcT
	wjfVJ7T1c/cTjSU0Fyz9pFeb69dRkDri5We7GggwGp9T4zBA7jiuGtd+dPYA4rF5JFd1/5g9aWo
	dLh54T3OwALU/mWvLoWenLsN35b8TR+2JujPqmgD20VvLdGQnEpedUEipuWeQgpfFwzZT5YBTZh
	OgDRkofknL8ZL+1rfrROjUYyemP2rLitvSODB90l1rK2jtpse3gPwAzfZ0dBoR5ZEwVFjPUuVxi
	quHGAFiDyIOwnWKT/zQ==
X-Received: by 2002:a17:902:fc46:b0:2f0:60c4:9cf5 with SMTP id d9443c01a7336-2f590f09f90mr22061765ad.61.1797727436807;
        Sat, 19 Dec 2026 16:43:56 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52db2esm17237825ad.76.2026.12.19.16.43.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:43:56 -0800 (PST)
Date: Sat, 19 Dec 2026 16:43:53 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Vincent Jardin <vjardin@free.fr>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Donald Hunter
 <donald.hunter@gmail.com>, Nicolas Dichtel <nicolas.dichtel@6wind.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah
 Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, =?UTF-8?B?QXNiasO4cm4=?= Sloth
 =?UTF-8?B?VMO4bm5lc2Vu?= <ast@fiberby.net>, Danielle Ratson
 <danieller@nvidia.com>, Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH net-next v6 1/5] lisp: add LISP (Locator/ID Separation
 Protocol)
Message-ID: <20261219164353.19900be4@phoenix.local>
In-Reply-To: <ayccvAE0a1XrSQ_a@L30177.local>
References: <20261216-for-upstream-lisp-v1-v6-0-93df2392ef17@free.fr>
	<20261216-for-upstream-lisp-v1-v6-1-93df2392ef17@free.fr>
	<20261219151215.0591f141@kernel.org>
	<ayccvAE0a1XrSQ_a@L30177.local>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 01:09:32 +0100
Vincent Jardin <vjardin@free.fr> wrote:

> On Sat, 19 Dec 2026 15:12:15 -0800, Jakub Kicinski wrote:
> > It'd be great to get a review here from someone with routing know-how.
> > Perhaps FRR people since you mentioned FRR in the cover letter?
> >
> > Is there interest in deploying LISP on Linux?  
> 
> I am one of the FRRouting maintainers. I prepare the LISP support:
> a lispd daemon will handle the related kernel LISP nexthop.
> Before I emit a pull request on FRR, I want the kernel side to be
> solid 
> 
> Of course, I do not merge my own FRR code, I will ask other FRR
> maintainers for their reviews.

What about interoperability? If I remember correctly Cisco had
there own non-standard extensions to LISP.

What did you test with? Linux to Linux is uninteresting.
