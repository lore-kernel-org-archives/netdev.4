Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797156399;
	b=kDZe38oD6Fw1kdxVgQh2kYJjuO/2Ocp4DzDtboG2N6Cp0XvLG/5bYlf0/bU0GM87TYlN
	 fkKVNC+79wgjhvw0cqt4QHrCNO7WTXX/ugnFOMrOKVPqJqDZPilPsztmgqV6qO5NyNU5x
	 paWL6T5E8mUm4n/GZLPqB/mwhj7sTRyAKlGdrEQki3bAxNJmeg2yE6HKEfasu37mLbOYi
	 pXmWZXVVPiHzNgx9Px2g5otFY/okIuzCrgS19Rs9R7hNufSH7+5cp3Fzc//TO055HbaD8
	 5k1e9PrLUQCvKe3nQzT89fyxhjJlRnTM+d7j9+KLuErdIOZwWXnfvARXytyZ8gJ1nVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=f6mDd4dKramPnlLAovqDAES+hdve3XUUrYOAknuREZ0=;
	b=xaCayBWR5MDOsrzCxRH5FesnrxZYBFrdectA51Myd9b7M0S6B4G9fD03s1S7POf23yw9
	 ACmuKBADr5JSss/xxsy9711rkpCwH3uzZLyqYjxLS+RmO0uDYiw6SYYKWlxJZJqqa4yZp
	 SaBxy1yEAlzvHZJ6dS5oRtvpOxpAb1pGBcL/l2rCCGCXeNbMyiheLWK3hCkqyzQ3lwoYu
	 oBQOuuh6Ll+wqqx+/2VP3o39sYOtSirtiiH8hGfDtsK40XJIOxQLRAaupzvgtG4fQNQGH
	 17Ako8N1xkFsqR2eNJgWsWQJ2LFxcCyLhCpUpbA0MRe4w1mXI89JvgwctlXHEusqt/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIjZGTj7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3D8606A692
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 10:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E3D8606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIjZGTj7
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-51f2e9e6987so1402610b6e.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 02:06:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797156398; cv=none;
        d=google.com; s=arc-20260327;
        b=lKQqKe0milRzUyCvRA3dQCr5Rwi+7WWPSUKB+3u3+MEurTWzqg+gdTN7dSbvvdnVWB
         KSlqr/fDadpmOaZs36Zl96Mu63+8Z1nplGvV8ZidspSxQ+d5nfJ22PFjVXvj1b8jeJMB
         rLkvCp3LyYwnG7phDInyLOh/QVUSAzfCg3xIxKyThjVqjIjGvd2l1zdUB9wpRSmEsniM
         lKBfrQSberYKThE7oXFp3WurzZE9yFdRqYN5dZyNz3+2yCltW14pRrvOgvdE6MNaGzeY
         eiSy5aUEqI0nKF1vxCJWyLxLD8EDWI1XMMVJeTPeu7nonB5XcZw7zklXkIdFOJAT/cS2
         7kkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f6mDd4dKramPnlLAovqDAES+hdve3XUUrYOAknuREZ0=;
        fh=O16QCut573K8eSWrpwva3b2QxqPQsx4MS0slYCS7b34=;
        b=ajo4Vq2fWUWaWmfQh7LStegFYysKyZuDUqGFFPp7iThhr3fRbeM+SwJSOnEOpneXrs
         DpHEWGw9znNQGtgg6UHLuvLZgR/A25JhsgzxU7zDnCYnL9i5KiwkjBXqzIXNrJgzlvvi
         G8/goG/oqGZdX1EbtMw8rd7mTwoS8utR4k100Df0kB1+6jexecwhdSYfhShnGd+RZd32
         n5k/ewTW5haXBjoG1pV7L0gBtbkkA8m5aVumuDOzwxkkHNujhINL31/pVS3k1dDnwfni
         XFOXtZTH3WvpLCaPntiDR5OYEotjHpb+NIlaFhY2aA8ZtkdkdpA+ZPW1UYDDh5kuOOl5
         F+7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797156398; x=1797761198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f6mDd4dKramPnlLAovqDAES+hdve3XUUrYOAknuREZ0=;
        b=UIjZGTj7MCMhrhR8zORiV8JKeAP0lgfwDWUsYBM2fvV51HQoH+IAAjuXzIfLL2NP7b
         XOWyxYS6l6R3jDUMS3nxo4XR2QW+JqvNzY1gUgFIwUYnZW7SdxZ2atn7+bS3gV7ar3D9
         Yw9WCHDVX3qlJnfy2tGjQ8BjEFfVAD3c82t6pabqvex5dw5UWNZ+TckJffFtR0F343vf
         egSABdbRVe7XCnPiG1JDyGkaP2TvsVwwHNLm47i2a57bxsvk2p/tj9HCNYVihjfVMAlP
         kvlzR+pc2SBZQQ+9mX5jmnzSriCybBnbB6nwqAmqBegNb1/4KEphuVccVhF+VaXsX5wQ
         0wCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156398; x=1797761198;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f6mDd4dKramPnlLAovqDAES+hdve3XUUrYOAknuREZ0=;
        b=qnqsBfy1xKsvJjHcEJynKTfoJFPKogNQBXNPRdESkN/BKSLCNBJ+lF2TaIlScMYhut
         zmxNAsT3UHn7oN35QN/m16h+teE+52zqOxCWRRgDFPGXilED04y+mdKCpSL+OYdr8PpC
         Q+5B/wuTr6uyg7g++u1TJspvZhIp61yWfzc3iZJW0Rlg67Fiek6RIUlM44PaVP7Rg8fP
         HYiEUyWkTGOssDV5pPmewSLJ5yUqQVmMSYpgAwI/WrlY1CUVJFnAM/dAj0R217/UXe1h
         IFE4nkcrGG7M3WJmtDgP9sPQ22iOEGLYVphEnIGk70WF/8n25AdUAVqPmCt6+erVs/aZ
         6l5Q==
X-Gm-Message-State: APuU4Z+S6PHxznbp+S0I+Bt4jb/Kh/SwydBQUo2PNHb7fOeGwSSTaWrh
	Mr7Wmfffu8+7VYt9q1eL+TJ6f+wtUC2UTYSZVSAgNCMsuguAera9C/HfzHXW87sZxcvy23FKYj+
	hnwrmFD0ZnTaYVcQ2rHi1mlbgfLX4nho=
X-Gm-Gg: AZFdTZdN2AjcR3vgWZole6Hf+XAIF6qbxd3FFvaI1vsa8AmPiRnjAt6OzHaTtxY2dmj
	X2UJ19Hjkohtyj4EkBWQ6oa1QubXWd2EAE0UMKFetwkLlS6eLaeq14tI3cT9MQ2Zj/CIRo/1rsP
	zr5HpM6v3alBdssSLRPcedctQdktITfIFUjefENDPFsYgPnnRECiM6oyVpSE2cioCmDlAsJR8Xr
	iPjHSaFwkRfKuxbh88SQxdiheUXZjgFI2AOBPapUQdx3AawRGdpG1gb+QB5oFRP8wrbCVbmzTtO
	0Ec38y0tjzWJJqw0qBMgDAffOyfuZ86xoNPDrjnbdQPg983wg+L4U+NQdKZXZeKNcTNTnb5nPDY
	bm0p4SXy/Z5j5+GoFR7FLo2E41xhu6RwXdHxv9jvy07rECJbEEZDw7E2J66GiY1E/z3A35qw0Qr
	L0fpq3fjIOF/HVXhAkc6KrRk7b0kxfUYNv
X-Received: by 2002:a05:6808:1b0a:b0:571:d883:d551 with SMTP id
 5614622812f47-57fe1682ab6mr4225957b6e.2.1797156397294; Sun, 13 Dec 2026
 02:06:37 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213094446.1963274-1-mmyangfl@gmail.com> <179715530946.3294.3717138263965331606@kernel.org>
In-Reply-To: <179715530946.3294.3717138263965331606@kernel.org>
From: David Yang <mmyangfl@gmail.com>
Date: Sun, 13 Dec 2026 18:05:58 +0800
X-Gm-Features: Aa3M54rBVe0ywLwz17LX2WuwmLmZTLXRnhZ7GvPn00o2ybsQKOHqBJAR5u-1fLQ
Message-ID: <CAAXyoMN0i30t-4_y9vrozG0zUmDKopUw=Av1+JQCw9K+2+BZUA@mail.gmail.com>
Subject: Re: [PATCH net-next v8 0/6] net: dsa: motorcomm: Reject isolated
 redirect targets
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 5:48=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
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
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Triggered on YT9215S, as stated in the cover letter.
