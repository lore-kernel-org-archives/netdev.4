Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796756625;
	b=YqHjvBFkqUaGgAmpzoGq4UDMV3iH8rZHIbkg42DcdPQF8MOf9UnvnL4SRWM5AsOu3lQ9
	 kvG1bb7NOZDm/h8p4sXJuJGaVC2V/Brf0dyp0blET+lCGJyJt3u5qxhUmgiOduyY7ciEi
	 8ciBVmQo2BSV8F+C2u+LvpiXXwbX35YHJ4dUJ/UEXEPdQE2yQM83Iuz3U2xy4yXEMkf81
	 uTek56PqYBnL6q1TcnTtmffLrDLddEICbtRM93KG/iZ9M0jLmVJpV0AjT2K5ZmQ/3tzVa
	 97waW5OpG1JKIGhD5cpipSLPXn2XCBpyB2uMO/4CATTh9vrRp2950+0Azf8IcPutZ9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rhHaflw+yOSqFeaLYtOvQkhc+Ucvo8GUpFVmezwZLyk=;
	b=hKw320+xo1hRmPwIij7pjdUu8lzfah0B3Cvtq9BaOReq3QI4OGvOy0Vdv524XS5Nq7xO
	 SbQJROjwEKHagGN28DEYY6yGI1gbvt0eyEqN1gt1T2fMF7SCRJ3YrpAdEir95KFptnTrA
	 PbEzFnq1a81SuSqgiBbbCYkPQjZWqLbx7WyHrm63XkjsepifQZLYBBVyeErf/jEZLkNTX
	 N89nKORzvXVaG8T8IhjtWU5zv0TZXYWtrDfr1siZljDnHH1VPCSr+aehk7i1A/0heRKV7
	 NBQyl4cJWsQ3Y/aeI+kml0OeK6Ne5bvg41BYskManhJrlO7nHF22YqVb/LyI0eaHI3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLeyJYWR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D008F606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 19:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D008F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLeyJYWR
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71af0656bedso57879eaf.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 11:03:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796756624; cv=none;
        d=google.com; s=arc-20260327;
        b=G2Lq7fP9FJIkZadtTM8svoOhsY7S8122G2iKZX5ZMSMVsZtsTv3VhzcHNsbxUQ+GO8
         bAcktTsDYfU5UQ2LkuL323E6jOhkGDRB/EYAp6Sheq05lR0oTADLGniIXUVvs/aN+x7n
         rRGg2GK6F3YOzDpodJUSYEJ8sZ0jpV4LCDOsfYKUqB4P7TXQ6BRATw4vpTDcAvg4nIUT
         9Zb6PK7Z5l5ItsjQdsZf8zlwps01dfl+ugAjrORqZ9p9DiiCHiqBl/Ln0OMd93yJo5MT
         hINnalShutKkpAjMmUC+tKW1PQjQ2T3Fi/rZbzyWGE0gyTgMhLZAonGSk+LzkGgaeO5v
         XBlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rhHaflw+yOSqFeaLYtOvQkhc+Ucvo8GUpFVmezwZLyk=;
        fh=ppfK109UBLyEDn8N4fPHej/YwR+ArTCPMctT7ALBN0o=;
        b=YCM7eqv7AP1eCU2e+ZLSe/LVu4cVCpGU5MT458i2l2mIA8pMH1Q+PRIgo9rTyrYHYO
         T9Po3xgkw5/6hDScAOrFgQIRQegeRQyTzZkMxLMFnqN7q/sWWyeoenzj7AoSpqyqK0T1
         wCOAPn/DMFZrNCInbN3Sb3sg5uHTEFzoWorj+8QyJzI1t1mVymhsX0MVif4g6p48Fjxb
         Fb3tp6zYXpbla5lgV8QtmCHuFj0PJIWUuWlCAcoXY3Ev86LjvrtaY4LeAgYDTDrDOMG9
         QtyTYM+qUxNFNPLzSRqMG1NwHdR4Y9vDFOZihogo0FjikNiUoszasKpkvG9vnLihmhxp
         lvWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756624; x=1797361424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rhHaflw+yOSqFeaLYtOvQkhc+Ucvo8GUpFVmezwZLyk=;
        b=uLeyJYWR/ot4iBYBcdlFgMmB4D2/1tMRxHKU07nBqbmDQ1rM4eRXTbZQPZzDS/CrBt
         VfP5QkddC5OWXiJoOgob7k0/x/7JC78RP13u6DOdDwLW2+RPzkyrCVa4G3fndTU0/y5P
         8xkwm9yuA3zjFoX3SpL7zMKO85zvFFtb2jB7Pb50VAilEgU/aQ6Fd/t197Q7tf5xXHhm
         X/tSTSKhG3QFG8d99UyKFzehu8ORIJH8aoVaG9QpR+OMfmQFfV9+mV1Irq/rh2VuIJlX
         l/BYJp6cBGEYGFvyWzt4o4cxjU2spbvEtVX8fnH3yDrA/Q/zUr/NXj/59NHZqSr1gRPs
         fyVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756624; x=1797361424;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rhHaflw+yOSqFeaLYtOvQkhc+Ucvo8GUpFVmezwZLyk=;
        b=oKkUrnVjudr2Gx5IIieRM9XTu4yMaXgFN+0vF2ga7IA8uJtXe+8Ws5eEaxRgRd9D7G
         URIqaE2LiaaCXCU2DRfgGk15/3Injjzae0He56LK2ZNpwCugFQU5xHIU25rRh+lNCcaL
         uJHNNCZeiqwLkV95PwUfAvALYSG7XSM/HGF0RI1QYaGkWNrGyjxUdRhwHR8XjumL9dmj
         UqN1ELTUi8FbwfN7qvKbuYFldoJFnLKm3s7+1tkSuC5feWcww05Nq3Nnqx979aSHylqT
         7nw+j/Tz8iA8jr2nxL4cTziv4GBN4VbkYtM7DalCqPmnuEd7KYYe8WzHjYDVhiyInjvH
         /3pw==
X-Gm-Message-State: AB4q+uHCWMMgPSZ/4KXVcm0wVghwKoPIH31Hb5WnHcgYTVPjbg8d7zix
	CoWXmEk5dXKwOLvpnBYEWKwxcscbXNZeLlYxAGLm7h97sJ8vBoGznuH2erx3QMC34LRGY3e8ATD
	sR0nyVCOD3yXqqGa009q95YABAqL7PCw=
X-Gm-Gg: AZFdTZetx2b1qUQXgDTkra50gLXunUvXeo7exf0dLEwjWFeU9ltdqnUV9RuR7BLn5JI
	L4/3yRpKB4Y3itUuVHWq6XpzxtMazzp7KjrGc0aGyidtXIw6rTrnEX5tTlEbk5sa8bJCT6hrLH0
	pWfS8tMQEqyB3lTUpEd1dnTmYfDidZPJQ4VtGFDQ+OS1hxVe4wEpqATlU0u8uCalJMUbkq5VLv0
	3C33uyNut2Ln4c/ZjFn1ziOpbGiZl6BJRKJsE4zeilJiPpg26c35DeM4LZvYQhYfgDSlXt2fVJ0
	29CiDOgAgsRiMJmq5UdF3ESeUQbnXOdr2NSdu0acEgnpYmg+ajE2YI31bHK39Jky4Bt81YpMstW
	kpXjRvCep3KZKJtg153rTF5/fDWP75IcDcOKjJsAcaAjJciNJIXEd3OLe0MPOd0IARC+yezSuee
	mgyhCm4n9cL7fBGEbM
X-Received: by 2002:a05:6808:4fe9:b0:57e:581f:f2df with SMTP id
 5614622812f47-57f93b48fb7mr361847b6e.3.1796756623587; Tue, 08 Dec 2026
 11:03:43 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208185553.621547-1-mmyangfl@gmail.com> <179675629781.3307.7780155412589179757@kernel.org>
In-Reply-To: <179675629781.3307.7780155412589179757@kernel.org>
From: David Yang <mmyangfl@gmail.com>
Date: Wed, 9 Dec 2026 03:03:07 +0800
X-Gm-Features: Aa3M54oEmh29-bxZFeXY93RnsoxQzn1XsemLBYc8B_0eWydDQjhrCn80DLv1ZAc
Message-ID: <CAAXyoMP9sS7_WkVdtTuFZya84vJZZdV830MNFYC90tWkhXD-Ug@mail.gmail.com>
Subject: Re: [PATCH net 0/2] net: dsa: undo a failed bridge join as a leave does
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Julius Bairaktaris <julius@bairaktaris.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:58=E2=80=AFAM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Two report sources are listed above.
