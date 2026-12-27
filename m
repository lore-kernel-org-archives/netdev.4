Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798384250;
	b=FtvBvXVJ1kM2FmbxPIWgcR2PZk7vAUBfsxDxWnz87XsdTpNdRKMkB1h4D8C9lciVoTg0
	 UtXSrmVrvMpm5zbhMyJZBga9WsK+GThxpETrYzK1S6CmspSjhb/M0HADefdJwmilCMIR3
	 1Mk4emhp3YR3m3fP28hyAnT//WivvD90W9AA687ciOt9zcGMXXyYDN4BjODCF8RUIUrkU
	 PucoJHhpuozhXdGg1P/+yxuTocmQ75zwYXMCkQlLYnuvkQaekvfCXZHMIY/c3PsdlD1jm
	 3wGkmQtLkNIMNHabDr9X/wQL431D9I0pptEROb5YyD0cu1lOHbZiEYIBQ3chiDmLsrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=P5aCiQJUpOSCup7T7PKenKgYLwiaammmCzOrTFaVbQQ=;
	b=Nn5eXBnGm2TqDt9SKIOyYDmabKRy7qClGrx+/HzKP8lVmEHxokhrAsFRPC/WS0nVs5LW
	 p1rHar5PsGRoDzY98pp8wvA3KdPAbT9JWM1wgvGfCl2JqQ+1Povl2hy5yl9kHG5DnLI+1
	 kcqB2a22EKS5KOXdf9sMEnvJO9Mh14s3moRYP+MXJ3nxG7LODuiQ83TwoCThhTKtB6vlR
	 QDK043Kfi/YzhNQvRtmki+yxonXc2LVHIdbicNae5BOa3SHR6RiiuNaKs37CRzdGzRjLg
	 hUHh7dRox+TeFIM2HOS8sCzzXAMbZZxmbu75yUk4Jke6hvuLIEzmU/OhnvjeWoKmEYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrtY53aP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32C9606A320
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 15:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D32C9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrtY53aP
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so38654077b3.2
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:10:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798384249; cv=none;
        d=google.com; s=arc-20260327;
        b=IzpAYY0qFq9BDJA/QJ3Q+Dj6/afDgH65yYfIi7U7uAfTUz00TdAogkZtj2zd91uAce
         1UaIssGfZ39FW+P5V07cVCt3fzx2yP67Wnp4HSIdLpiWJZDMFlB73bCZJJXKxSWzONRO
         svboBe0TTY2HCRC9x/RfTkYZPJoBip8zoSFE28AgY0mdrINMERsGcmYGS0+nyNgZC2nN
         D7QyG1DT1jcp2Yp2jWDj2RChx2yR6+WUMNQg76CUSalaMcu8fw5c59Qykl9i6oH8+V3U
         Ns37/TgGBQFiE+F8NIC6/MF2+Uo0mmP91ITlYcIzAU9949T8Djah7Cb3ouwAh35A1aGS
         GPoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P5aCiQJUpOSCup7T7PKenKgYLwiaammmCzOrTFaVbQQ=;
        fh=JhkADXQZKZiJNsmroo/09HooEC5K3tsp0rxmRtvN5Js=;
        b=gkfTaDHOjvaZPjgGOlMjHVVyyrui2WowBlERpLoVSQPU7eQjXnup8aOvJJcVEwSKxs
         rPzwyTdy7D5cM6QZnR++B45/ixmura2VgJHrIP0fiUzkewyXd4h/P5m3/fI+Jr1y+Ly+
         f0I2wb5wZcE5Hl/t5tymuhKI+3FYPf/Mo5V5i7h/LYl5xF3vuuSqlcAOo0rHw6gB6Dve
         bScY1mf8jeD/Z4w4JzZ6L2uDCZLx2XrLUMOSTfwXoWE+JCVJCVzVRjRAnpY6he8ONdNZ
         Q/KxyElpe6gLBeu+UdhG1ZvQmhQgbvIoPSumeBktiLET1Vfzs4QdDowm/FBfrI8tsnip
         4K9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384249; x=1798989049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P5aCiQJUpOSCup7T7PKenKgYLwiaammmCzOrTFaVbQQ=;
        b=QrtY53aPBnh8shxnlQl5mHxPE41PNuNs8pHCn+69baNQaJwgNuzmnqd2M5oMYxTgj0
         gsnDGOjZK7FxMpC9NZPF/Tf5+nT+zPJwdsLleD1CR2AF/T0V8puQ3voAZhPTRsSxGtpe
         EXI9qnv4Sw7GmWhoNK5EbgmjV2bfNsoR6rnUg3HNMb5iXHTc5yvILF7QJitHsi/rMNaV
         srH8CTnNijwINKuymbLSqlRnXLZxFcpLicvYq5xD2iFUgl/GcKvV598tNg1o0W7cvDQI
         jV2Txt9QupLFPlGanysdSfr0Ho6KW5JhEXBw2sntDiUoLMC8eHDFUoXv3JvOlA4OqyLH
         Lsvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384249; x=1798989049;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P5aCiQJUpOSCup7T7PKenKgYLwiaammmCzOrTFaVbQQ=;
        b=xQeRIY8T3Oh0eh8Y/Sb+e82e4YquxTae/CUiYec/8OiD0/0A+udCWBLx4AMft7i4DM
         Uv5C8Cu1ejKLHdFWVdzvsOYQ/KHebAA9rjM1gouVc1wQPp89Gmy5w2sM99Sb/n10FzNB
         zYOvpKw9/4f1pmxqYA+OsusPPB1bgYJ1HjjuD3zQQ8rcUuL9C4OR1aVAUT3B4Crveobw
         ivzbegH/inAkJIdGzimFeHDi58L4GZtd4Ya/8j/LVlm80vJgWE114bJRwbSK8NE8RGJG
         K4/4qHi1k+wyqtaSatNJOFkjgjG7i7MH5WBmTXFgD0IfgwhsWrE15sljDnPYvh1nB3fY
         6XSg==
X-Forwarded-Encrypted: i=1; AL+hErG5dAYtah8of1svJ2uJWQkTT/ES1kqNP77h0u76psgh+aQEugAcp9C8ANUOY9t7osdDOFzf9Ik=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDyagOQNp22Ob2/elS4+o6EgOlXyBej9BDW4Q9IDDh7Q1IN72K
	Tacs8WT6Zc5CmREtX8En1aoG4y5jqtrEijJbYAOhhWH03NRFIKuRL5sFksvsbi0zd+qX478GJ0y
	qWS1Mo3S5QYEUx51dNtBkcTJiCkn4A0Y=
X-Gm-Gg: AZFdTZff58moCyK0y6Q2p0Q2G0gKtKrnu+RXxFCrIFqEJohZ3pHO/5WEGUIjlLjYGje
	y8LfDjbIUgAI8NXxpltidKc3V0va6+0OBHIzJ8/DQc19+IRjD4Je3rnWi3ajNYx/XK6/RH2iVy7
	Wx7iU7hFLlYmahIrKAQXJ236zqXsI+GcKagyl/EFc5Vyl6luLcVsz4K5fBUKm+t8TIPPcFCLJBs
	RyZmTeF4Y2r/sQROGhisOd7cBmRAgJIu5dDS8SpyxSKEWSE3yRX8n9WPXLs6khorSpjfrqxCU5S
	Ja0ShDDNj2CFNHYluDrUn+l18atVBkgeSZPiJqARrXRncdRMVXThyl69HV2b2NvEdXvst882gKw
	M1Hvi96aTgTdBvsYI/rRmgRXUMCJbvX9tbPbSQt8+4Z1J7k0YoVcMR9FF3dBB
X-Received: by 2002:a05:690c:103:b0:8b3:8d8:e985 with SMTP id
 00721157ae682-8b9192cf73amr54297297b3.57.1798384248808; Sun, 27 Dec 2026
 07:10:48 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227134418.612271-1-congnt264@gmail.com> <179837946084.3287.4778937420723909026@kernel.org>
In-Reply-To: <179837946084.3287.4778937420723909026@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gQ8O0bmc=?= <congnt264@gmail.com>
Date: Sun, 27 Dec 2026 22:10:36 +0700
X-Gm-Features: Aa3M54orOJbpqelZr5y044UEzWLzQI4ZlUXdF1SbPFOsNLdgCXUl61vJYGuX_cA
Message-ID: <CAJpJ=Gv3Q6jG5o05eB0kHxZnnto9K5BMupG7Pz5ZkZ9wpOg70g@mail.gmail.com>
Subject: Re: [PATCH net 1/3] nfc: nci: cancel msg_rx_work and purge queues on
 HCI teardown
To: netdev-bot+sinfo@kernel.org
Cc: David Heidelberg <david@ixit.cz>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, oe-linux-nfc@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 8:51=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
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

Hi,

All three issues in this series were found by manual/LLM-assisted code
inspection of net/nfc/nci/{core,hci,uart}.c and compile-tested with W=3D1.

None of the three were triggered at runtime (nci_hci_dev_session_init()
is only called by drivers/nfc/st-nci, and Patch 3/3 requires a TTY
driver whose write() returns a negative error code).

Thanks,
Cong
