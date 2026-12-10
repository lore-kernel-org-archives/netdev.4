Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796869543;
	b=B745WSJ2/KHiwKb/lMsejN2ZJ54s492tjohJeRmGnr2+Dl84qpICpKO8b0iOH1S2vopf
	 JR8SnJLBdtTk9gRuifuJalnqLu/rm3Gh5MLoUHuAKB4Ocf9DMhwc39RudaEQO5ezRc0HU
	 +zvgE9cLSnj5waWYmfPrqBgimlfiI36rqQNU9UpSbYlhDhEEK8k32OQubCMkQI3dByu/w
	 +k7CDLk06oPpk7sUQeucXaKCERKzXI9U1MMkPt/3n2+KT3Yzhv/JJI9XThF4H85LvFpjW
	 KYDf/BCoMhxx/su6CT1U3gSIrXjnu7fxLz3Cbdd3jXM8Pw8a1n65ycdqXtKb8FyJZ7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OnAgQFByg9qe+Oz3dhDmAnIg1sSle7frZjs9OoY7IiI=;
	b=nWG04PVNWJccKm9cVK7b/EbKEgbbNXqBJ/avYlpvNa2UBJih+VxO3xmDsWBHYjB6xw2X
	 +qsRM0wmr4TyVhPNT7SZhCuafek05m8Bp/7NAszv19silo3hmj7ENXUB31Sb1v7ZvAJrN
	 MoEVzmEyk7XTZf1WXHktRD7OK37uyKqBh8MvDxNjF7rFq/P9v9AnixLYRpkVVlzHPrCM8
	 92zggR7c05/qAlfjWvzJvLaok5hdkO+FItc1Zw4l/sg2zDLA/EHF9b/ore9vK5uPK7LUI
	 joMd0eNqS/UwTrvQe9nWy31EsqHL1/t8wIvmZXbjblHgBmjAdE0cPsdF+90ohD8BtXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mangoboost.io;
	spf=pass smtp.mailfrom=mangoboost.io;
	dkim=pass header.d=mangoboost.io header.i=@mangoboost.io header.a=rsa-sha256 header.s=google header.b=itW68DEz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC81606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mangoboost.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mangoboost.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mangoboost.io header.i=@mangoboost.io header.a=rsa-sha256 header.s=google header.b=itW68DEz
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-862bb0a189aso540693a34.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 18:25:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796869542; cv=none;
        d=google.com; s=arc-20260327;
        b=H+PkMoMRaj5v5SfoyQiCHGrFhMHtlzPOkrYvw7oMlg0bp7mip/YbwsV4wiiRuF5EYm
         /FlMSn3rBa4GtdxIy1XsCktJi4dvVqcI6iJWlNDqd5Y19S53sfwKhPyKQ9wMvi9ulPB3
         Yb7ZI7WKISbhV5G/WtkoIRMSkzIF5XVp615XU9gyMj/7Yq2PGTC7JNE9rloP2qy0kDxV
         Ufc5yftXWkK+5ndtuD/sjXpRECUQImRguD3qvccYBOPESypEg+hmB2lr4F7OqykmFMiB
         fseJXGZ9QxKk4G+JWLIakLg00An4mAOlMZ1nt8aTEMnsnl3w+6snsNiKT+YZf80BHFOd
         Ovkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OnAgQFByg9qe+Oz3dhDmAnIg1sSle7frZjs9OoY7IiI=;
        fh=cEnDzFXnLHRvdCX2uNwGlX6jtfeXHnCaXeEL7PBcBiY=;
        b=mJ2EZLdztTujBolT0uCQpGVv8/FWBgPk75vJlLcSPiwKwzoN4JqJzfWSzqFSxA6Gai
         nIynBM9yY5jrg9x1nBoXHJk1UEDcmjRvkiZ27Q53hviHzySeG/Bh8+eSmtBC0NUpHJG5
         RUSdTAxlIwmEAIWm0ZXP+7UHekGhFjKnLUvT6yf1SP1BX5cCrwXT7yUE9OimJOWsVcYd
         8ccDTColEDfYRhsJuYiqc9+s35nEHIU/3ITfUrdFZSKX9z0a7pSHvQZw+zlQ3r9olZid
         WnoP1Ciu2BcZYPEx/7kNlgLux1ldP17KI7/W+Zfy79zhnq7h0Z0Sog/RwAS+acbrFwEl
         fDcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mangoboost.io; s=google; t=1796869542; x=1797474342; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OnAgQFByg9qe+Oz3dhDmAnIg1sSle7frZjs9OoY7IiI=;
        b=itW68DEzDnYjIaHowI+nDOQCFZexH8vV5frYWpdX06seseVkel/30E9EmHVCu+aR1U
         RGdooK7G4c6xOEln3h4/eGOwvPjmYTZ2sJxkvAzDQLxnMuMkfPK962gdpks/ueRP5Eot
         T+4oExYYqv7jmnAIQ/i8wkQYmaRgdPbYfepE49uL0CjMuvEda1flL1uHHNPIMLye1TPm
         oc6OaRlXJviFVPINO+u7oopI0SuT4SYcA0ROZs8vrnhIANbikdFkGVuRi3puMXZ4R68H
         7AxVC/AT9DCt1xIfDrNkqgNz6Xrob8bHujU/T0J4bFeHm86aWZitAcHeldaLuUhJAZ0n
         sJ6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869542; x=1797474342;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OnAgQFByg9qe+Oz3dhDmAnIg1sSle7frZjs9OoY7IiI=;
        b=HpeFnadp6PINFMgxPSloJDcP2l+i9KODpfN+3KiyWxnDQvV7hqPGMpqM1QQIT/DFd+
         Nw3IAhegVDoKOXb02YwCCfe1o/dDZiJfixv/L83h2wvVejRJ8uJ60ccSk+EjhjSzWkDb
         PQtk4BO+od5nqO5zxRZRRuVUrq9Z6RfkbO9a+bbibtsFehJBdbRKwCBb7UzSJXAXW3N5
         YoEsQXNiKk0Cc4gneugV4OIHQJGUt6O6rjL/Z9edxb2phvvbi1esfJoDHgu3mKF1/mOX
         OyGavdgWNXA1KHpTgr7ymDxKn0JL0ZeLAOi2//2kqVgDMW/DXaaNfbn6/5XnpXCWYYOQ
         MiAQ==
X-Forwarded-Encrypted: i=1; AL+hErHh/fMmcupSqq8UxA0VS2eSWLnkgXGt4SmDWwrUtNrODHmZzaQoa/Jt9JbsDc7mDW9qNfkKCPs=@vger.kernel.org
X-Gm-Message-State: APuU4Z87/GMEoG7ldknWsA+k5PM1zkw11vrPbdPGnIxSfF945JxX9y7m
	r4/OnMFTF4uZPlA1RSJJGvyHbog4IzWCphIeSWqCiu25lAVNlRku30ILejH0534XBvQSHss36UE
	rdfMxyo8sLjlEwl+N3BdK4JB+0nFDB85mlRtmW7f2Cg==
X-Gm-Gg: AZFdTZdRSNSR5vAqtpY+mjDVc43hxfitIZDTOOad/XBPHasH+XzROc86tUtUQwpag4W
	wFVbr+gQKUoweIFPAnm0de3IykjegXr2Z3Bax9PLLhpvVWG6/VLQDpCwWPMw3shmN/8rK43Sbcc
	p7e7Z7GcBrBMfGR0zFb0NN7k32LjAWOBh/i3Z25ba3mSAR1RUEREDcczRBKKgZ8DY7dGPGFim6C
	Yh4b8SFjuqP0U2ubmkd6QfXgoBKxeKj53giT/rfDrPJ/b+p5+667VD/GKzpUgc4LmWjryVu+MB8
	f6DeMHlCPqzo4l5rwH7cyIFLIW3kMEBkwBdnBUDa09hJBp/zJt3T+K/0IyoXqVLN/GhAopuvbpF
	P7HqWolC5SmuRo9p6v+O6RKt+jEZpOwbWPSd+WA==
X-Received: by 2002:a05:6830:4428:b0:862:c9ab:687a with SMTP id
 46e09a7af769-8643be5012bmr3873986a34.0.1796869542124; Wed, 09 Dec 2026
 18:25:42 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209072519.75748-1-hyunjun@mangoboost.io> <1e6c1a70d6a2c5a88defc6ad676d123f5f0ad146.camel@codeconstruct.com.au>
In-Reply-To: <1e6c1a70d6a2c5a88defc6ad676d123f5f0ad146.camel@codeconstruct.com.au>
From: =?UTF-8?B?SHl1bmp1biBLaW0o6rmA7ZiE7KSAKQ==?= <hyunjun.kim@mangoboost.io>
Date: Thu, 10 Dec 2026 11:25:30 +0900
X-Gm-Features: Aa3M54r1vL9rQBgI-X67GRwMFDR15SqtLCTjJypI6rZISr8czOivz8xxtpzw4Pw
Message-ID: <CADpwsX6Nz0spfEnH0uGqquNdi=KiW2r=L2=8RD7d8gexZXnwmg@mail.gmail.com>
Subject: Re: [PATCH net] net: mctp: handle TAG2 ioctls in compat mode
To: Jeremy Kerr <jk@codeconstruct.com.au>
Cc: Matt Johnston <matt@codeconstruct.com.au>, netdev@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jeremy,

No, I don't have an actual setup using the compat interface for MCTP.
I mainly use MCTP on OpenBMC. This patch was mostly practice for
contributing to the Linux kernel.

Thanks,
Hyunjun Kim <hyunjun@mangoboost.io>

2026=EB=85=84 12=EC=9B=94 10=EC=9D=BC (=EB=AA=A9) =EC=98=A4=EC=A0=84 10:51,=
 Jeremy Kerr <jk@codeconstruct.com.au>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1=
:
>
> Hi Hyunjun,
>
> > The native ioctl handler supports the TAG2 allocation and release
> > commands, but the compat handler only forwards the original commands.
> > This leaves 32-bit applications unable to use TAG2 ioctls on a 64-bit
> > kernel.
> >
> > Forward both TAG2 commands through the existing compat pointer
> > conversion and ioctl handler.
>
> Looks good, thanks.
>
> Reviewed-by: Jeremy Kerr <jk@codeconstruct.com.au>
>
> Mainly out of curiosity: do you have an actual environment using the comp=
at
> interface for MCTP?
>
> Cheers,
>
>
> Jeremy
