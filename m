Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798917544;
	b=NvEbVPKXfYJSX1ZjHsv6Kdb7aHKYKPg2sZGBOCFrWbrgbGWB9oiOwjDcPBgYv+MGocYf
	 A8BquKyimfnDAV79N0qcrqv6UGVnt1tJqzPBjMF8QfZEZ2BzIRPFbjyMz54PXLff5qsv7
	 jqqCXNs/eCDjR3NDlyv6jb6JaMnDHEZSSwCQJDQ6nYlAB+QYFMOI8Hifbd7mctzrf/0LP
	 8N+JHE4LHMx9MRFOLqatuHH9ExM/ox7B1swuvsECTuLmcFh9jk0n+afcIeytFEZAZ88gv
	 tni+/9SwX5kPebs8LhX3h+TeeFdajhBZM/4IF4fvya5Qb2Ip6tJF8KoZVa6NCAtPN2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798917544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=lvbKneoYVL1A457l148e6/hdXCrXY9RKbDluWuGkUwY=;
	b=EeGQE+EAdolBe1CNlZ5SbtOuqOhtgb7x+bhgTKxHiNPmlhaE/pUYio/9UdtPB54aLX9Q
	 R7w34/KDWjLHV8RrXyk01bh+2YAPsICo74COxu1MSS9ElcR9aOyPfTUQPPx0FFFproNZk
	 W59mKU3h5JmNKubmLfesls3JoN5uPZjzK/lO7y4juq671JSOWcF39ddRtpWsiXB766RpU
	 6P13Y1y7AVs9r8sRyUZcDTHyhXYskdRO9nX+Xxhujro4fKGExGtaoFjzLcqjGyKnpu7oZ
	 j3JRgCYDdW8RyKEQUJFrX0+X7X/8ExONiaU5JhAf1KduiGMeNOkcnswaWf1cE9wcotw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cwasec.com;
	spf=pass smtp.mailfrom=cwasec.com;
	dkim=pass header.d=cwasec.com header.i=@cwasec.com header.a=rsa-sha256 header.s=x header.b=bTF+64ow;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA288606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 19:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA288606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cwasec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cwasec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cwasec.com header.i=@cwasec.com header.a=rsa-sha256 header.s=x header.b=bTF+64ow
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso4985731f8f.0
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 11:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cwasec.com; s=x; t=1798917542; x=1799522342; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lvbKneoYVL1A457l148e6/hdXCrXY9RKbDluWuGkUwY=;
        b=bTF+64ow/fLxWqWzYmXRmfH1Ok9XbLW1UmxBYoIpLrBP5QGaS1DK9/ESpyDCjNPBjM
         nFvXSl9YWrYasyqDf+hfx4l3pgQ05Fmf02vpmhwD3gILNCF/LS0JWEiG1xkUmUhxQ524
         EpdokeSIAa/tlwYiiYWx0J/R4q7QJeO36FJdEWst8Rffv1bcHj+QE3VNgQ39nnmAHFWj
         EXiV8lTqBucMQdCoC1LlUXstcMQDocv0z4Co2J8rB+4bFsClN4Nbdxm1iKvQ9StQclIs
         7vHkCEy5fCLFAWBA3+EDM6n2lFxR6kWLS5gdWoHEMqzYofsaAg5UxFMf58jyNZoosWKT
         iwjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798917542; x=1799522342;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lvbKneoYVL1A457l148e6/hdXCrXY9RKbDluWuGkUwY=;
        b=h6z8eBoOcTHeqPCDo+BpXq5N8Y4enV5rg60A9/r/8IEi+HiVKjxP78uTN2pGGnvldF
         lcfWwccqBFGiqC0mUXKe3GcwD/kcULSEhik88acCJHRFNtYbfADFsDJanIim9zv0XdYF
         jIDWRngWxJpOilZuMvtjMw3rwYcb0IyjMLTziI+tx4QsE1me7NidRmUCmIVgD6iLjmCj
         NrDLqQC/n1S2gL2HAPH7bFprBPDL8nOXsKkixcKP2zVK30ooYq865Zd5oqrTqiaAd4G0
         YTs1GkIEgagsHoDvPi9bLSYbo+4QRNZfDONm3J3QcxZVOvWpEDqAiZlf7fwhl2euLUow
         aqYA==
X-Forwarded-Encrypted: i=1; AL+hErGgT3VcSZaYRAKGnRBmCnhHVplzshudf11QcBOc+W6v/HRcDd+8eqJyXPQxsLiNzsojuyjEZUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFezqwzZ7jpNdy+l9JDACsJ+kNp2UcNPN7aYy/smGcVSwb8Y9Q4
	IFR7gH1uwsGSBhplo1R59pN28Nv7XXlaWIOxPb0oqC11MaZ7jrxAl7dVjtWWAwSVPmY=
X-Gm-Gg: AZFdTZeADeNwsK0WKghkT5Sjh47EM5M+uJ2G8Ef9aD4yN5u2Pk4JTbkvQ5MVi7X/Bfj
	d3M3kg1CgibiKqBblZfzaxtunklsWyprJpzUN6yOgnKHBjTZ2khGlg6EiiGrheeZj5rYk7rrbkK
	2J4YcJt/DtQdRJCDK0l7RzM6qvWesnJSIC39FnUAb7ck+nI7KpM6ZAYKTCgIoEgL3IxdAx8B/9h
	prq2d+L/+gfHlymDusUo8TfH1GnGm7BRk/4ybkmrn9ih5MvBO/9q/bMNDEgBbagazWeenxAu4b6
	22dFxCmmPvagVHacPW79D+HyDN48/F+xJYPSYGlx92Hi3NvFRG9HowegZ3LtFt/VhktK81vHAvS
	HQ/iZM3qSBxbuBtH4+qgCxfV7705OkICj6lk4LA9PsRnElXqXXHOb12vyXY29xk7BceeUSIcRBC
	znQpffsV8MuViwdvjeqTRiHTKqqWDHQxvBMTO3pWgqPu40OWwr3LkJY13zXjkmqOu/3FH1IhyGn
	OycQJ+qb6crDsp/5UyU8kinvPTfv2XEPdApmwGmzj019Jx7xYYpV/ah35xUNIo86F+Gsc2jn9gA
	JOaAR0B9g091sFZcojXBoazldjKYtVRI2azKcko4g8+CCesQE2bvOm+Av+pP
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdcf8aaeb5mr605250345e9.12.1798917542078;
        Sat, 02 Jan 2027 11:19:02 -0800 (PST)
Received: from smtpclient.apple ([212.69.59.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm745007175e9.9.2027.01.02.11.19.01
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 02 Jan 2027 11:19:01 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.400.21\))
Subject: Re: [PATCH net] l2tp: ppp: check access to an existing tunnel in
 pppol2tp_connect()
From: Adam Palmer <ap@cwasec.com>
In-Reply-To: <179891698954.3287.16680074792768718145@kernel.org>
Date: Sat, 2 Jan 2027 19:18:50 +0000
Cc: jchapman@katalix.com,
 davem@davemloft.net,
 edumazet@kernel.org,
 kuba@kernel.org,
 pabeni@redhat.com,
 willemb@google.com,
 horms@kernel.org,
 netdev@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <9B145F2A-FF8B-4008-BA4C-BBC0D0CB4458@cwasec.com>
References: <010201a2d7ca9dd0-1d5f9f5a-0c81-43d2-a6bc-6a4a723e740f-000000@eu-west-1.amazonses.com>
 <179891698954.3287.16680074792768718145@kernel.org>
To: netdev-bot+sinfo@kernel.org
X-Mailer: Apple Mail (2.3864.400.21)

Hi,

> - How the issue was discovered

By code review of the l2tp socket paths, done with the help of an LLM=20
tool. I verified the result myself at runtime before sending.

> - Whether the issue was actually triggered

It was triggered, on mainline 4282ca8931bb (x86_64, QEMU) and against=20
unmodified xl2tpd 1.3.18 with pppd 2.5.2. There isn=E2=80=99t a stack =
trace or=20
kernel message because nothing crashes. The symptom is behavioural.=20

As uid 1000 with no capabilities and no user namespace, a PPPoL2TP=20
connect() that names an existing tunnel ID succeeds, and data sent on =
the=20
new session leaves from the tunnel owner's UDP socket. With the patch=20
the same connect() fails with EPERM, and xl2tpd/pppd and the l2tp.sh and=20=

pppol2tp.sh selftests work as before.

A reproducer and its output went to the l2tp and networking maintainers
and security@kernel.org separately.

Thanks,
Adam

> On 2 Jan 2027, at 19:09, netdev-bot+sinfo@kernel.org wrote:
>=20
> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
> - How the issue was discovered, e.g. hit in production, hit during
>   development, syzbot report, manual code inspection, LLM or static
>   analysis tool scan.
>=20
> - Whether the issue was actually triggered, or is only theoretical
>   (e.g. found by LLM and not proven at runtime). If it was triggered
>   please include the symptoms, like the stack trace or kernel =
messages.
>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --=20
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

