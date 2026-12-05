Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796513811;
	b=Ugd0ggM5MZHuC8YSeZDhsSpsRsa4I+7WkCVoCCYHBqTcIkppvhjzcJ5OaLsWrZqh3z7o
	 7k7rAB2Fiz/nyWvcukphkO7c2Xg5EA3zGabLE4u8wK5AtghNJd3UA6+mv0F5dXlRuewtr
	 Ff085gObwTB0IfAtMCUg3/41ccvOF0ZbcbpVxBmPTs2pdKhdEE7+16+qihZTIlHX6g0RU
	 FYD6x9X1zLAckvXLZXFloktGX+ZBQ6cEGKi0YLUpxexKjbvUOfRzPvHPNpK/c0Z6X3Za9
	 tbLxu2Z/FaRUvgx3I0/l+BEm00MsUsKs/Nw2qvgp0Q0gaFuU5JxDyiv5mJqUQtOMtpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tnj+dh7QOpTQdwo4ftri+Dlo2YTsD9yqTB645Af8wk4=;
	b=IaV3EXqh4t2uYLBwcunq7bm4fPMUJ6kY0HS6187m9sPSHVRD5EzCQpliupTtjKdfixhP
	 4Cnon2O43D1czrEO5OUrA5Qg7QmvkkJaEpUAew1iSpCpwEAHXZQALqElGGuoTwfrizxbk
	 BDg7GDRbr86MgyMwNLoQGr02rY5UiI48ex0JLE+xNPWgyRJ0B550PrdLWf0oCU+pvynXb
	 GmHRECDvcLbXcZ98KejyTxNPXh6lunLZFH163A0qvSecgDaaOiBzGqj43p+mwDqsCcPc6
	 zi4gmcStgCAgMzfMGLxEOSv/Gb4q9WXH34RqkSdCGOr6tQvnEACrHx8Zvt8ncmlWjlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+QKvD71;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.137
Received: from mail-qv2-f9.google.com (mail-qv2-f9.google.com [74.125.230.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568CE606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 23:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 568CE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+QKvD71
Received: by mail-qv2-f9.google.com with SMTP id 6a1803df08f44-92116014bf5so23859976d6.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 15:36:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796513810; cv=none;
        d=google.com; s=arc-20260327;
        b=i97U7V4Tzwr3m/Lxv0/50VK3sQ7EPYl2LzhlIn+0n7ICYQdWZERxdskDA0dgRPpYOM
         K1nXcqgAml7jmQ0hdfiHc2Jbv+5VEcQdkdGNlz52hI5Ey9Scl911FdeCrtnL2pqbbOSb
         YkB6z61t/XZbjxI0MJT4ZRH02lxBh+1uDqzEfJMLJa9qPxe+5kaHO5DLaR5YZxq1+9tH
         qQmzzGYXcszNtlJ4s84ICrlPIZFQ/87+yKk2pAQnrlZd8xcyL/tnIvr7aPha4BrdOXS7
         UoeH4xEmms0iW6lXYfh9av1VFvAEIm+QfFfLd4SWUk0j5joWYlKecnEqyHCxTTUGwl9W
         Yj/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tnj+dh7QOpTQdwo4ftri+Dlo2YTsD9yqTB645Af8wk4=;
        fh=Yk0fOXaARS/Bgsr9LPGKM25qz9PExq94n++UnW5QWgo=;
        b=ooET7dVlmyMMj3oZxkzuYOvj92ydSV0rWULyc3Z1GaAgQZEnxXhvJSliQxjwApJbW9
         qdFYqVhBrPaDsAcGfnqZFoAGHoqVe5fuiOEnEYlJLlL/a6gnZbXxwszmR051o3kN4LJh
         BiUeMY568HA6JtKmRiboMhbufZ5l/R/Qj1l/u+v8yENGB3h6Ov/OwiIX6+su9oUXyNPo
         KqMQINaJiPWM0wo/Vf2gCQg/zdWTTxhFa81edeTmfOyDpFJydl52k4V5uNvK0D7dhbEs
         t+BN5doYz7JuPDGXx7zuyvVpXJ4JwyZiRvOVr8Z6YjVpnLogf2QH2hCMIu5jjgQ/znmr
         pqrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796513810; x=1797118610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tnj+dh7QOpTQdwo4ftri+Dlo2YTsD9yqTB645Af8wk4=;
        b=S+QKvD71GFn6Vddyd5cmTMpPnrI6JLvLEXhjP7MkL+NUUjPMNs+fYn9aptX3etFuMi
         YJeruryxBYnafScvE4Aeah2C3etZVVuanQQcgMCNvecAq05YA0OYMxmUU2lIXu0SZBDO
         oRsRgwGQYe2DUh2wWuZepKLc+g6Ztw1g1BJf4rZ9p+ihlja0lKuofJnMM2ZRo8uhRgIW
         aa0rEay+pBwI14WnTz5Atm0kiCbH8ZQDcteQOJWxYKjeJd/6WW///+V9c7jbbcng6+Dy
         BC824cMeAUUbvX3pEZZ6SfqbDqc4iHpKd8OaJIbbTymffCa8u2gVe/62aFnAkI11gQdx
         O9aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513810; x=1797118610;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tnj+dh7QOpTQdwo4ftri+Dlo2YTsD9yqTB645Af8wk4=;
        b=R2xwRVX0YyUCBE3Z4o/Bv42PZEsj/v9Q57Clzpr3u0uOpTo70MO9jQ85kRma4h7b93
         wRaGmkTlxMH7lLYWB9CKjwgzQFfBplRhhoI5PZwnvnIYYHVdDGfvwGwgdqRi1VWOGZxl
         4tVyd+LtQ46MA0X/pBARwTFpU7ocyyFvUjz5z6nK0a+v4RHsh5kRC/oy1z81eWR+2v6x
         ZgHTL6pihKH+8RmIpVwiMkY9YKDpbvch6r086byt6R4waZrK13RZbky+0W37/PYxHbrn
         Rrm7ptTUml2ubugxCyavmoM0YRoYenExCOZoEjS66gqJ79Xy+SmxPIQPLjT9onokuw3N
         PzlQ==
X-Gm-Message-State: AB4q+uEZQVIqffJ7p158QUQKtDwTB0EI1KcLOXVhhekqVGqyE8JCpB5g
	nvwM/KjCV/PhFgJS7tkCQZmsTp8ygpK80JRBi3K39pKw5z3+lCYuaqvZhn0/6esgTOtxrRsL4XQ
	TPjBalVdVhfpg6onXSAm4Ot9Gti6b2As=
X-Gm-Gg: AZFdTZfq0fnGVR9dxDUjh/EeWiajbq9cE4N6vw28EAwZayEmDQhTsucGNtKXCxCo98z
	x5bUi1v//f0AUZBoE7Y74FEW8Tyw7NfKAfhCCriH0H0buE224D4BDCDxSPhzKa65rRcIE/EOHom
	ZELeXNbHp7d3l9dZC5PR4bUKVdh6Xqc7dnl4PLO7Uu55rG56Q7g5+5KPmgraNG9AOqIZ+w2VvNr
	B+tzZhRFQGC6SFtApd1W5b1p61yNJF0xPPZIE9h+XNq3Di3OJPuJcf8H8GlXUkcNFJExSMqZ0KC
	G8/MmJJtHGl5AiXKehJ4I06PsPAYgbQgc7gw0n7OmWvIuKQgC3d0seDxmHs8kx+SbxnzsATUKpi
	7w6y6tnmGKPbrYyK9PhR2rDTYKNQSCRnH+jF7gCSfWskOJYwJLqoSOOmAKqi6xJ+pChNmPqdUrv
	dsRswDDziyrJXHnpTacmMXbA==
X-Received: by 2002:a05:6214:5094:b0:921:d069:4ee7 with SMTP id
 6a1803df08f44-921e2676b3emr99206886d6.45.1796513810311; Sat, 05 Dec 2026
 15:36:50 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205220304.399676-1-enelsonmoore@gmail.com> <179650849788.3307.7597125778374170796@kernel.org>
In-Reply-To: <179650849788.3307.7597125778374170796@kernel.org>
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Date: Sat, 5 Dec 2026 15:36:39 -0800
X-Gm-Features: Aa3M54oxidh2qco3OagA5pi9e9TxvZbf1DH2rrZBw88Byg742PB85djqDwT4d7g
Message-ID: <CADkSEUh47q6Vsq5P+o-jWz2JUfwsDM-R8ow05S0rzedPLYQM_A@mail.gmail.com>
Subject: Re: [PATCH] net: arcnet: fix packet length calculations in capmode/rfc1051/rfc1201
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, stable@vger.kernel.org, 
	Michael Grzeschik <mgr@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[resend of message accidentally sent as HTML]

This issue was found by (human) inspection while comparing related
code across ARCnet protocol drivers as part of refactoring. I do not
have the hardware necessary to confirm it, but the original fix was
clearly based on real-world testing, and it was simply never applied
to these protocol drivers.

On Sat, Dec 5, 2026 at 2:08=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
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



--=20

Ethan
