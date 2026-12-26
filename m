Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798310038;
	b=WwEpx7GUK7PDoYDAEV9LzxNAFXEOI4SatTNx9JVgJLor8+mC2aQ4Yy64F6S/6FjIP2Bx
	 zch1iyX8SS6cXognemk8b3nfX/Rp5bnHPDsHHHtoxm5F0N3r5ZB2lJ/5mSouBibEBPHwU
	 O68A3BW+5B/NGrEFRXu/77o8ynRcerUjkPE26QWPn4VKoPMM9iiwUpOXL/RaVg15ADNsM
	 5zGEAj+SPcIRwEOsAemocZgh72bM3czQDFAiCe/sNo1PNkMXKTaRK02CFHb/bgFDvatQD
	 JEV7vDPQoz+KCt9MuiJzPDsUGlHe3dLfmKGuPQGfJEq3QZ5+i2cTme0s8zREB/HAE5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310038;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=WyjgTkjNjT2rr5dBcvis6gTxLw8WNbdfAXlFnsiEHZw=;
	b=bMQ1JPdeoGjNMYTlXI1jb95YGByTFWiv67jnUOgFmTYCsLWk7NBil5bTmtJJdkerGr4R
	 Z1ZAziDJcz46nqhKBaXfu+Dw85Y9wVuNlE+gpI6xoEKDgUHEyWKoTlVC0gfrry3nFbkRZ
	 wlIAUVsKn+FAoK0Rm4LC+IDqu4z8sBlIWGwrFHC6boFIWu/jOzQKQ1d023K4HgjXEMUEG
	 8sf63eKvkyB2XFDmqddVW44d317padXMN1wYosqY2cki3GCqpBlk9Zp4Cywb+kdi2a7qc
	 jp8M8xUd4ce4dC4JBU8KPEZqjh1pJhtB2x1ekMX59Odw5rHTDYJFwyfTAlKJME6B8fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Upi+L4ip;
	arc=none smtp.remote-ip=109.224.244.25
Received: from mail-24425.protonmail.ch (mail-24425.protonmail.ch [109.224.244.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCBA606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 18:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FCBA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Upi+L4ip
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798310034; x=1798569234;
	bh=WyjgTkjNjT2rr5dBcvis6gTxLw8WNbdfAXlFnsiEHZw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Upi+L4ipB7JKrJToQIhs2tiCnUNoNNIpWsjQz8dpTv2XEFvL04AQO/3bwvj9dE43V
	 FZS+CLmCLmzfM1lmfEV6+Vvi/w4xswNE9dA9mQHcirilu2skalYcMcnn3INiRr9vcW
	 HUGZM7fUUCaYfjdQ8ivJk8xxjcUocY5iqpXAJKHCN6tMZ7cC1Nifmpry6LM3azp8YJ
	 ieMyZEP/0aIh9HDiSbsi5s7gSY7YOlVLIvlqeIw6qNCIEWKPGgtifyJBuKDtD6g0eU
	 enmiP6wDWYx+BECOBS/BOVDYxh44eJOz8ZRZDrTv7PCJLda0z6cpnfX3NIuyCH/wn+
	 3msXfMIUhOsog==
Date: Sat, 26 Dec 2026 18:33:46 +0000
To: netdev-bot+sinfo@kernel.org
From: nasm <kernelresearch@proton.me>
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, Jamal Hadi Salim <jhs@mojatatu.com>, "jiri@resnulli.us" <jiri@resnulli.us>
Subject: Re: [PATCH] net/sched: reject re-grafting existing qdiscs onto another TX queue
Message-ID: <zjgvUBdlMZBMKCSRfQDeh7Xy8GUg5Jud_jg5Bc0Aln8lUWXUbKH1vPMjbAhiJNIcYURNuPDZsiRNgGnJPn7H63d-mwGPOsfaVV1rgKy2Ve8=@proton.me>
In-Reply-To: <179830619252.3287.2805089546122173774@kernel.org>
References: <7A-L0Vts7lD_c6_kIqAQGoW8RGKzQuxep8SUXWWuK09qoRSjTYP5xUEJ1MXu4r2g5pjlQlepGd_voPVshvTt4YrIlkDbPXfRDnI679Hiw5s=@proton.me> <179830619252.3287.2805089546122173774@kernel.org>
Feedback-ID: 178696397:user:proton
X-Pm-Message-ID: 971651d439fcb28286a8147cd6cd48723e02ba72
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

Hi,

This bug was discovered through manual code inspection.

Best,
nasm

On Saturday, December 26th, 2026 at 6:29 PM, netdev-bot+sinfo@kernel.org <n=
etdev-bot+sinfo@kernel.org> wrote:

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
>=20
> 
