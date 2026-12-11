Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013375;
	b=0dOwaWUa992+kPgZUcyrHkiiIEBiVRHKjxZTvskySWoqKKU5zXF6xafbhX/WKEeKIFcm
	 +yhGMTF0HoVrIcwuTmzqfbB74SDVhTWTMj4w1XNWojGvURv15JnMnZ3mDr7GD/saAhls1
	 Eon1s9wldxAJWKEeW1sIJ1SfSVDGuCG76wZP3LJlu5V+DmNfCRc6VuZGv6yQxa9XXl+Tl
	 DZQ8UJdRB98yPKVYDzJF16OZbd7NaV8JyJEM0ca8wQZPF8c2xiKSKoZ2GRFzK5WNkerM4
	 ryKf8f4AmEhTWCcQAhvGUUJU2V632yzzlNWf6BUMJsLYE9p0nOHYvHWezxTr/4VilAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C0YiNRRyYEVMGtNvNNCMo9jiQj9xRNFMtj39RcnIUhY=;
	b=dkEAjxy73b5diO+mhjFiYDeYenEt9wCJ4Teom+SFCpxQfCvw7v5AgaxWEQHFCQPOgODi
	 hv5yJzXb7/v7GTuY5ixZZMLmaa/J2H/QiQkvWlDaIm9dkBiZao5cQsIEqjMCD4NyvlmuR
	 tzyTTVrLEWXJIkhiuvp/vH5zjg3QOS3khaH3s7OT68Z1XPLEWlM8F4J2yqNfFtWgSc4WL
	 m8DjrM/bFvv1XgcRzc2gwe04BA1QUtn7oEKMsbdpusgtxO63YpGhBiSA5K6KvrekZNGvv
	 ZjpCiS476KsF4dav3MNcjCb1y89PcVweMfBLO0Whice3z/Qv+E4JwNzva9n9oLIvcHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ajHGMamg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A616606B509
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A616606B509
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ajHGMamg
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7dad1e3e649so483102137.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:22:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013374; cv=none;
        d=google.com; s=arc-20260327;
        b=EuVMMpI4s6Iqm33SAG0lFSWaZSsMewSY3mtI0XAZBcwJyWJOFYjhtylE70Fi9oYYQU
         VlfPzhp1KSZ1PgO/np7PddfgvCBRuQi+ZtoIJoMP0EAgs7HiD3YYfvtb7bpm97h43s/O
         kDqRvOl3uZFxAFXfiMwUrFuxN/8wYSfgp4kwqh/55wf0ghRgBzp+sE9kj30TWliRQDyK
         7jQnTicR2PQEb6RyjtCKVtc+2qsNORXvVcQcugDGMknR45DtgI971L3XmLMczQMYu6OX
         NowLzrKtGwXavAWKrPxQTxEnSjWT8gtbwvduRAet9ZwlCRqdj7qFTNkrgQp6Adw7nzaU
         2OVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C0YiNRRyYEVMGtNvNNCMo9jiQj9xRNFMtj39RcnIUhY=;
        fh=VIb9QdDStZ+HzfQAB0Ems7LxQb9OUzlGyIQTVI+Exd4=;
        b=ZvXKQ4NUmif27AenHXl8/YNHDwL4MqzwHBhPdMIxmL9BUQyVmnNt8P3Ofohx4Nqgfa
         bf1mxIigNqTcoYOLhOiEsz1e3IuWnrA9igPfh3MW0k5Kqx1C2rzylrAYL921hlL8DK8j
         9ECuoFSbK/t5mYcG0LZbwBBAZYsxVgE4A8tei5lgbcWReLverEencodWC69tkOwhQbMq
         IkZrfHwU2+VUSDdRA+oW5tknB89XN3OYV+yTHjJDwgpa7bEZTXXPhH/aIC8SjC7kytXg
         CUAio1pn6U5H0E6e4T4AIUE0wdI5b0spG6r4YtvjoFpPhYVaWqYVlv0sWeP22orr5D6Y
         CY7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013374; x=1797618174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C0YiNRRyYEVMGtNvNNCMo9jiQj9xRNFMtj39RcnIUhY=;
        b=ajHGMamgNeS9gtl1J33fHOquJiJRcjXx8+Xjqg3buRjv/XDjs8L+Asv2XWw9NiZLUd
         WSpM0ufYBJGTkFJbKlzVfsttBsf+Z2rnIyp5J3gwkIEmW0ne/Qjs8s913Gx41qUweehX
         GaDHYXfJ5aRfpBLU8GbYs1sox9qqzPrwlDTo6eK2o3Ro5VW0vLB73u0U3xlDwmI1kVrn
         +ouLKoFi5z5PtWTC0llZOECXx/rXNZbIw9pepmQJLSg+dDzcCqAewJU1U2vQvpfQ9saS
         UEZYF/jqfdDkrGZqU06MNPxknnXJOxtHLzXuhIrQTqHRDuAQgxbVbJE/+u76Sc+DcfIa
         Ne2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013374; x=1797618174;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C0YiNRRyYEVMGtNvNNCMo9jiQj9xRNFMtj39RcnIUhY=;
        b=epC6iP7W0jIuj7vfrhKDc2ufQj6Q0yOKWRimZy5h9yYq3Y+joHE95wsc94Rdl/Nb3O
         +MT2e+tVw/0ENSCfpU76Ryc1ExT5A4J4Um+mOwd2tmJOb3RudILxotGulc2soQE8MeIQ
         ilUcUaqD8+d7RudH2hQNEkjJgJG6snPTBhk+R+kbBgM/NoskUzE2Iwy58EmwgKhvw1ve
         ycfblC8CoWj+DQr27ojMmdtq2QWeZwc0pN/mxYWTbjo3WMTJWmvfNxpIqVeV4o6CzoEO
         TVq/e+S2/zlhrcaZGdiWwJjOVT/J1I42tseIQHwsGKGjL6RN+I0laXkqhnQYSnXQudbs
         7OIw==
X-Forwarded-Encrypted: i=1; AL+hErF8zviXgcKWbiXxhcLKHgW8515Szco0XBe5ap2s3ltpdoPk+DhqJYKSD3iFlZoG7FR1hEki7+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfC1hblSu2RaIgG73wF+0doLaLilI4lpakAprsbkNaARFz2S+A
	eUMFtXGU6AqgFSR1dkvZ6W2Wxwf9PZUgcoKZaMq9wRkxtFcwwADejClCA0SKfRV7Pol6UojYV+Q
	t+n3J7mT19FRIPF8BFkJo2x9hcnLmCfnC/z8xr7MT
X-Gm-Gg: AZFdTZcgSqv4Ysg68qoQIXJZbI4ekxfPVRpx7k0tmqOQk+pU2pBB1WC+GHK27PRp9fp
	cmiWOAAkm78U9ptshwxwbqL6wvWu8L0sPCZeCo86iw9Eic9gCU5RFpLLK3zYI3AjtkMqedVR1fw
	L5HfVe/tl0yuylH1b4Fon5lPkInmNEydSwmJDzywHmrdG8Fi342HR0Ultl8axnSePYefYVnQy2B
	z91FhuDsNh/ZhvK0bExZJgzTpZdVLF4cas0ntb+zDPqm45NZ88zpC/WVbiG4UsofYF2dvdxkRek
	eAOh+5jd0ux0nK+7UzEH9PCI2GVjAXpmysm3AzAfq1Lm7UdLk/wHe1NgcBxxJUPDux3GbRCvW/H
	FGgHzacW/luCdk5RhjBsSvXnKnqLFDx2XmYP2tQ38BYUX7/6OTVrxyxKgQWG4pRUQpKWRtGymqJ
	9LgXo=
X-Received: by 2002:a05:6102:951:b0:7d2:7dcd:7c99 with SMTP id
 ada2fe7eead31-7db73067cd9mr3222212137.7.1797013373724; Fri, 11 Dec 2026
 10:22:53 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209164955.540174-1-brianvv@google.com> <179683520995.3307.16552705368429260373@kernel.org>
In-Reply-To: <179683520995.3307.16552705368429260373@kernel.org>
From: Brian Vazquez <brianvv@google.com>
Date: Fri, 11 Dec 2026 13:22:42 -0500
X-Gm-Features: Aa3M54qcwMDzULBf-U-3BpxS7NXtRswT9SBsb8U6erK2oszXrSUNeVJF8b6j0m0
Message-ID: <CAMzD94SLkPw=f4MiK-bL1B_36Vu7UxSmDm7kBhju4FJD+JOL4A@mail.gmail.com>
Subject: Re: [PATCH iwl-net] idpf: add read memory barrier when checking Tx
 completion descriptor
To: netdev-bot+sinfo@kernel.org
Cc: Brian Vazquez <brianvv.kernel@gmail.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Pavan Kumar Linga <pavan.kumar.linga@intel.com>, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
	Madhu Chittim <madhu.chittim@intel.com>, Joshua Hay <joshua.a.hay@intel.com>, 
	linux-kernel@vger.kernel.org, David Decotigny <decot@google.com>, Li Li <boolli@google.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:53=E2=80=AFAM <netdev-bot+sinfo@kernel.org> wrote=
:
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
Manual inspection while debugging an orthogonal issue.

>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>

Hard to reproduce, but definitely possible on weakly-ordered platforms.

>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>

Built and booted on IPU E2100 (8086:1452)

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
