Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797616528;
	b=fKc9pJArmNd1fGTA/Ija7uuI0CBb7ZFCOSfgWBzomxS+VQ2sZ5+q4zxvY44kJluuD6gX
	 JezTebbG0H24sBk1nGjtYqKCteEYjX3pERNZsXmDykS1HF6CyFR6vD8wgPDIBpRei9ESs
	 gEniSz5WfcPyRwc5LAQjAcvNnsR5zlNDZ5TugXgXEhdd5z2fPe4SA4b2PWBKk2XCKvBcm
	 KV3q/qkLfPb3K5UC5TbFQyEVTSIbxo6Enk4TJEDbPr/lm9De+eDzOcvdeFqKs6fnmrrlW
	 P7BgplkOIWrh6978NVGyuZfx1GWimA0NBBwtMJUVypYODaX/ALu5A16xCbmFG3d42FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MzHnF5G6Uo9NM+HrA3MTyEQQ9iT9nn+WCzIsHhYrGgA=;
	b=glshNvfFBgAN0R/dWCoCz46ZG5+aHAIguWlXT9e8bUiOncimnZiBUYTG0OOPruPpMq+j
	 y4IxgfQ9+VHxhp/4vyW2U3LxuHnnJ+67kJYu/NiPZad4PXXqWcOn+2WBcOTXnFEZdLeB6
	 CvY91YOgVedgTeFk2QvJnlSzERHUxCMxcN00kgYyWtzamJh3gDt1BTMX0z5WynrN0TlGt
	 iF5oEUYgqgU39OswZkj1ybmROwDYJkfrSEqJkO3uvzTjTaEMlbeC8KowqJ07JgGmApqqd
	 b4x5JHQYulHzHkuVukk4zZpkpCZW53+oy8kEHyHqs7+6LuH4RmZLzNtxX81xsJ9i4kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=DyhXSKA+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EBA606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84EBA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=DyhXSKA+
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7dd7a49a38eso648493137.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:55:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797616526; cv=none;
        d=google.com; s=arc-20260327;
        b=BjiaMbv2AEnyD+JW1GLjgQZTzpN8icD9OaGiYI5sFOeawEP5mDnXafs8JyWfs3kVem
         x94BncSZLT0f54R67YE0bw6zLbx+1ZMdQYX46Kz5RFNEicXewRz6s7F47Q2QSUnvCiNu
         cnSxwdKGWpzc2yHagBLjtyHFmDoRB7rYnnPdr0gP7AD9lQCrYf8rtQbyCUWbkmsi0aAT
         S0gfqNlv0brHt8yJrL3X1opKP2k6jIIAHlyXYZlt4rQVdZSHT2Z6A7cdujjFHIP9hxdL
         b/4JOQNzkl+n5Enx6nUNj9S1jogU4n8UthR9tIqKK8zGDtaxG383owjYD2YX6P7zWP3I
         4E/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MzHnF5G6Uo9NM+HrA3MTyEQQ9iT9nn+WCzIsHhYrGgA=;
        fh=7ydaQ9ymFSq3Qj7ComF7ttJTQSfmFe8O8iD2CDMmDc4=;
        b=TRgIjPvXTisdSUblfkHJXoT8QO6m4X8KFJzFq07q3765JnHuNWXcHqrhd3sC5iS8YG
         6x+T4YXekZ2MXLznO3cNaFgh1vU5hndcafaevZn6jxCKQHonl9/SC8PhQs1KmzRKH98w
         Vw5wOfV9Y4HtehVXM8tU8jxI+7f4NRv7XjVV53glZwXvbRC5iLCarC4sEoOtCBdjBnjz
         Gcp816v4kKv39FTYvuQsIKGEQGbCSQldIwDC8fUT3NcxXCE1xDTFEUmukUQrWhGvKrh6
         EjmqKU0sCCfMSozTheAIVB6BX8C2aYuI+emN1UMIVu30S7+ld9HgRaxNSGICmiBtumla
         D1Ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797616526; x=1798221326; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MzHnF5G6Uo9NM+HrA3MTyEQQ9iT9nn+WCzIsHhYrGgA=;
        b=DyhXSKA+B9pqFts0a5CZ/VDcGLDl12V3IExeiHOwxNARMwLrVdo8jrQ6WvcU8GyapO
         PCsRN2ZkocDA1kKJpDkL0cP28g1R3VqPrQc97TQ2BGcGC6ZIGrD78x8QB/N+HbuxNhSU
         YJtw0lqCEKOHNGELgvYIdIGR7ogtATiJbgaqaeYi2SgBFY8h5ZQ/QuFbwPy7zg2OqFWB
         d2kXRgWn074QrwWzUBcmPCr6KmRv4pXUDo+Xaj6RCZG0RJ3rQE9SLxHCj0A9+Rr2sPbC
         ka9tWb/PhTMlNDRr6NyHJMvpueBm+I+t8i8h42B2kpsijGXF6QIApYWt8060hcjT3V22
         LpHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616526; x=1798221326;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MzHnF5G6Uo9NM+HrA3MTyEQQ9iT9nn+WCzIsHhYrGgA=;
        b=MXsG83ZPH1/16dA1FI65lyzJEgs6OH2O7pua2OhiNxb/Hdu2UytDRbn+FIu0+1R5xA
         raUZJ4fwuSTE7ObsEKABxfcOqkUzn904/UQtm3uteQ1zZnD9fERjw6N09QiDK34Y/48b
         QII4ED3cnQFJDVQmc2x9ZA9DzL7gqYqhsz6qrrqQT9K1JMu+nCk3zRtNrP+32yAdcueX
         hIhkyTirHCoFYdF0ckfyDMCg6cCB95kb4AtLe7AzuCWSH9BaQI4VED7UuVKsxVZWPLvE
         GzfbmzSucklmEHVCoWSZF+9QIoYgnYimadwkvPaeSBEkCF70jlga+4R/HEpCw1OYITwg
         Jv+Q==
X-Gm-Message-State: AB4q+uG4Od7pFr/UUmW8OKbW7ohzIMCbJNGoZiBLylzYhLkpJzx2fkO1
	DCRa4JGBhyNhidO6ypCRtAQ9gUgThrOwj4TjYLRYYAllbCQiaAJU1/NPdy+i/rCEaM2kpQHzSJY
	DoCSQ/AYJegHLD3ObFkYAKqeBpEIwH6Xf1D1i7r3pHQDQ91ZzsYdjX492bw==
X-Gm-Gg: AZFdTZf1ouExboALqtDvbJIv26z4yPVup6JOfRqFK92dhlS2Mg2Zx16RwsCXsr18Klr
	2GgUeGdwBuIFRekloyQP9J+WnorpPxpvTobxiMNRAQfNJCFbvQU41G3JPspkRDlP72zcfmLAD6a
	7dG8uf1j3xFLWyYtx0IbkON7nPU9RCaJc6l7tV7HnF0+ll8ZGak5Mgdtl5i92hFDUqlQsCCanRm
	qzMJ53N9Ti68viHZVMC5R80O5p7B+ckR5hVHmWNX6yM5P0nHgi+yTDbO/xn3KrIE7/QcEljpUxK
	riCLSN3NNoMaUV92NFGYsKQo0sxP8zjrkYY////BATqhspV7xqR17rwedV2slIuer8qOEslWqQT
	Z7B3WhcJDuE4xU7RpKTmQoMYIyuYcpokfBUlJ27RT8zNWkSYwa+3IWnB6IXzsXme4l6b6hOkfjv
	ahK+SeIBpcCTVY5C29OQJupJpDEfszwLVmu+blbdPz2ALuRxz9jg1GY5r03gEPt3rV3oSpWFKzS
	l4YsmHDHQtehzjgeQ5ux8ma4ZOFislGZlkTRd07RCarAw==
X-Received: by 2002:a05:6102:5122:b0:7db:d7c:d5d0 with SMTP id
 ada2fe7eead31-7dd6beced2cmr3325770137.5.1797616526263; Fri, 18 Dec 2026
 09:55:26 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126014327.1638133-1-rjethwani@purestorage.com> <20261218072327.5d2406b3@kernel.org>
In-Reply-To: <20261218072327.5d2406b3@kernel.org>
From: Rishikesh Jethwani <rjethwani@everpuredata.com>
Date: Fri, 18 Dec 2026 09:55:15 -0800
X-Gm-Features: Aa3M54pvWCkZSvzQbNOW-QgScoYHHy2tHC-YHkWxy52y8mZSGbKqC_7MZv-0I0o
Message-ID: <CAKaoeS2isKrY__Qu=zERs+DXpzsa-sSAZYk4aUWC50Ms5_nyqg@mail.gmail.com>
Subject: Re: [PATCH net v7 0/3] tls: fix device-down socket lifetime and
 offload state
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 7:23=E2=80=AFAM Jakub Kicinski <kuba@kernel.org> wr=
ote:
>
> On Wed, 25 Nov 2026 18:42:41 -0700 Rishikesh Jethwani wrote:
> > This series fixes a socket use-after-free and incorrect TX/RX driver-st=
ate
> > handling in tls_device_down().
>
> Looks like patchwork archived this series because it wasn't processed
> in time. Could you please repost if still relevant? some of the
> maintainers were on a vacation so the patch review queue grew to
> a crazy length :(

Yes, still relevant. I'll repost it as v8, rebased on net with no changes.
