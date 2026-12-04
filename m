Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796376580;
	b=w3Df+Lx0+xuo+FePdMzOQhttdAOW6jI1aMzoABcBF30rqIHYF9Gr3cemz0Ifj3+QWBHS
	 DU8dgs/wg9nRVaH+z64OGNVJj8kpoE/cFif1Feqnxqy55TlboLkY/akhx0zVhK7PONkYx
	 qe4nbi/CEcA7pIiJ9zmomMb7/rg30SqFZEnh56jYGJwdnh2g2tnny1Qlf58G0gwNWWIle
	 M8KS9M4hqEUQbHFG2AhJjtxUChmpNmFkhNGm7PAS/TvLuLI7q+Z2nDQUen3L6syJdooPy
	 TvLeZfPBUvyuAoHmj1sv81jOzhhe76bNEUnp+AXFczgVgPo4nj/mWw9Xu0/lz2b0UMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zac4m+KVIYCsLS/0aUd3a8FA+CBQGHCT4w5b5F1m9nE=;
	b=vYETgOTZ8eK7N0ACvteeVCnGFCIDmy/N1eMrb0soM+2all/Tc2jlsAyAg98XhNZv72vI
	 aJ7m/MvamCFktOmkx/z+3fnFFshxv6ABzc/A90Xq97rE6RWm35KfnvRdGLuJFfqplBvU2
	 TGWlNE5/DGkBq6/es+gocrGft2ztiUjTj5uyM8PxjGyWJfQnC6yuVHJc6h6GE6pvGjenp
	 EpI2rUopX7PdCzNsnwYihx1plKSR3rRfoskEnlPImhDHltaIb5gggUQEo+VZIXkZev4bt
	 2gh2YdkkcQxEJG/WSPovlAmCUWdX/c1f11qYajUcHCLnstqrqXFYKOWrID/zm6oVCOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OTK9AFbZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF3D606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 09:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF3D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OTK9AFbZ
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so1053611c88.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 01:29:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796376579; cv=none;
        d=google.com; s=arc-20260327;
        b=qtJrSi7DCEO5e/pAmbw8g33SZEAl3eSmDuSfE8rsH5ofQMgw17ImeJ0eYsIi1CmJ1v
         QeHrM/XZCO3Bn/FSdlSoj+n8Uz5FpH/Z/rDkuGIyE+b6/BtWzRhCI63m1QT9y1qQeSf3
         t3/Wowj7kewkKUPWzg5Yz5drsDwzTbVqE7WEU9s1KHgkSDeyrRVAH3ByjMwH0goGqgg2
         wCg6ZIbAcQsFjB9ZyCB9W6QZN2b0FKEq/NXh4mxgkJXUoEL0dHtGOPwTm8S4pmn4csHD
         AjstT71pccmn6mRqohtZj7f3A0iN3Oh6YSkGWqKMh5uaDWaYC0Cux0FSZi/0alQBEXbJ
         bXqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zac4m+KVIYCsLS/0aUd3a8FA+CBQGHCT4w5b5F1m9nE=;
        fh=EOTYhsxiIjXXvoiE0U5xu8BR9aQPu/+XbCu7zGTpO3w=;
        b=sTlBVpXxKiF1RSMFzeMI0jKlJFEQh4U6wpT37SB6Dlp5++3rkrG4jlNOOJfAovc0Ud
         dHBj63girXW0YkeIIm5/hceDMNpgjsrGQq9XbWbbBq3/HSVbI0MOrdND/cBeL2/5gSo+
         UFX1Y7hLZ/3ofNVXDS/kCSqLdAIBtZUdEvQikZMwmuJH3NEiHmLm6D8fI97dF9oU9ryQ
         l9B8dlPJ1TZvMOOLdztTenVJTnJUYNQsUBahlmGgSco+Xa7GHlE6+O+BCyyS3vZxRB5K
         4Og52V+o8CUPs8PvdzyqCKGuvBF3fPVZgd0AyCX7Ll8qfVR9VJDRTj8A0EdND8Qo2b5v
         G1dQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796376579; x=1796981379; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zac4m+KVIYCsLS/0aUd3a8FA+CBQGHCT4w5b5F1m9nE=;
        b=OTK9AFbZCHbepHvah6JuUDVaylNl59WHPT9y/trVHTr7QlId0iQJoX6me9FIiu7qyn
         K254D0/1KIqXgyzEHILY7RNcJxifGJ5IsFDIwKLjbckxzh5nr5qzShMnpqPZQ22aunN2
         RYGn/p2zPjw/fcJg8I2qqzEUzyp1cwXcRfPARJi2XHPpfs4xUgCvlihEqub8xelYtq56
         oqkAhHS5u1Xnfonhq//UKQwmsX6e8V8/5uIlHU4+VvBEqqsrZkQ4ytnCyqtTKQ8C9PtM
         O/vR0tJznY4IPQv/I8aQ3PeCDUSl9QQkwWOhYy4wSoMjrHj+OyvjSwShL7N6QyJcDHbV
         BAkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376579; x=1796981379;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zac4m+KVIYCsLS/0aUd3a8FA+CBQGHCT4w5b5F1m9nE=;
        b=Fk7cFxWv1NnUi99xyC+BeCfFjCTWZMfpAHNSHAVj3TRScgM/wjr8sJrO+eBKJrd4P1
         Lt/6BNlm4X7+1u/ybneLUxtwzhRwVuT2tqb+k5by+NAxATKUnOj98A0rIjr0tcEhVc6w
         LaP5fGMlJQGrgs6HR9ZJ1ECPHLXDk/tdjk6+9VxV6WBVVwJU8z3jHU1HWsXkBY2rXDTK
         YohusftGjwhz9ZJokxDQGkdsE7eEs+bPs5P4djfPb3oZl+hab1VqQJimXYX3QfwPsL6h
         3+0RbrbHwndlC87K1ynLYqB1nqAPVkUPUaljR7+4ytuUxuWPUaUP269Xuxli0JVpZw2m
         5EWA==
X-Forwarded-Encrypted: i=1; AL+hErFoV4T6PQkzqdZ0aEgRigWa7ZAcEo4VOxPZbhENLYj736Zu2CZ6W4wkJMMt9YDzeohmSRw6p1I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bwyxAW/JFjVz0ca5Fu5RNplwnAdFEU92vNDAnRtX9/zMW2CBG
	HhKsoniqGOVQnDevFCnbml54yYsNIIL+hVM2AbOVWz5u49O/UUX6sVQjBkZkDLO20acyiVW+tWo
	k8ns6A9bweqViVcLE6Y6mSVQysL5r2BZOkVWXmX7z
X-Gm-Gg: AZFdTZdURMq/9PEAwqpVrkaIrx93KMBRfaVxHxIAHvTwTAhGxYY8aMHJZsyET8FsbJh
	fL/jOnmmKtyi7U7cgxYA2Ludg0FUAaMMwl+RlY8G2pPS1a7tlqHqipeXJYGNUvzmjiuqXyBAsqE
	eyShw03aFGqy8e6lV5C1DE/NYb0ZKzHBLrxKRunC+7UdvfTEuigoD5ITOPC5m5Bimtw4ByZmQPF
	5VIiwPgqQfDl0Qb7Z1ITHvt2GHwiSMZ7HviHIt1T8WZpUAflStKx3LBovA0+sX/ycCIQBltkCDR
	sEkCIQ/JJx8yaJGym5rzqwNuQvlEVzCBKoGzndYSeuitk80LRmhOaNEoMlgNWVbDAaSkxNsfByv
	HSdt13TTwYBfOZxgF5tdQ91R+hixYEuvNHh6L1FYFhJzf5uZhAxiw2JOAkXhhUGkdp/CPwNEUHw
	a0+Va6O6TZqY6SGZByvDzbXxBVnoC8BwuQn25PTUM92YjRcNWUFGMEPH0KVHboVVT9sK6sZQ==
X-Received: by 2002:a05:7022:b1cd:10b0:16e:c820:b20d with SMTP id
 a92af1059eb24-1b5d70644bdmr1455395c88.5.1796376578726; Fri, 04 Dec 2026
 01:29:38 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204085551.1518105-1-kuniyu@google.com> <179637498290.3305.10993390163216673188@kernel.org>
In-Reply-To: <179637498290.3305.10993390163216673188@kernel.org>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Fri, 4 Dec 2026 01:29:27 -0800
X-Gm-Features: Aa3M54pjEf4c5eSAIs7_k5O4HG3fbJu1ep-0shLvxCxTtpA_S7tkVc_GrK1lfMw
Message-ID: <CAAVpQUCLi=ZtXNB9eNObT2PNN7MUoeGX7WhVG4-CpMhuE_tM6Q@mail.gmail.com>
Subject: Re: [PATCH v1 net-next 00/10] tcp: Introduce Generic PLB.
To: netdev-bot+sinfo@kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 1:03=E2=80=AFAM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

Found by Sashiko review during development,


>
>  - Whether the issue was actually triggered,

and it was triggered.


> or is only theoretical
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
