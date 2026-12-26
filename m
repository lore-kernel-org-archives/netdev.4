Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798287986;
	b=lpvche/oGlSg1PA7YhNKycJSEs6iyczSaUwAxcQauTb4cEQVFlhhhbmEgC1W52aSoEvR
	 qwxrAqcTvNbMXoDqOe8Pr13H/wPnLnbm6urQM93ZLescbTTJ3F0wIas5lJ8IjSZuhE3v3
	 Du7Lu1VgN4T16rpjZ3dMNVWZ7DtNK21MX3KVuR9hRPVgJXUPFpPkJVrFfP67yBRNqDR88
	 yNQyGXUeCdZVuULjmxnRYTP7BhSHnrnFy/2ERpbxAAycOatlK60mUNmfZ7K/3x+uxWUZb
	 QPZ42JqKaWBCV5u10/CX9imkh8+mcqpNbIwrFu4CIJ3qYPgEvKTfSds8OuCDIGDOGLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=sGzkJoeJac3XXmQfJZMJ8u4NrOOJvPCaUrukNOkQ8aM=;
	b=dBccpEr+jyDwLmZctMYHQaqIOJ+pDCOMt7JPusozY3saWMGPV7QgQrlbqiFXd4hbkVm4
	 CCS+pdZ7HEdEipXlO+exKKqYAjP9IKiz/RvSKGwZ8MlN0yBeh1tkeAOpEQK2uQhWEDj72
	 Gf1EX2L00xHqwYJ3AJGMIP/UhglLTIhGoPIX0BV4cfrYx6jHqqISyXLzPqPWKNXI6/7JW
	 kRuDUKuJmhV/gO1IP3wngsRbB9FvS23ZetcMB4YQZMVibaZdJQiDXmyR482dMAxI/Lqyl
	 ayPLM7qt4vJvaW8X1VED4Jg59zVNOYjctpmcEa6X8ALswD1CI07JTcJUzzQY210XXlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=byWjOrgQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C78606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 12:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=byWjOrgQ
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-68226988f6cso2060497d50.2
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 04:26:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798287985; cv=none;
        d=google.com; s=arc-20260327;
        b=DVkJjkFsZThw3W3yTOtC/v00u3OwxwRLyJPTKmXt5fhKy5qDoGEdhCPEXmRiubSpkA
         m9RjNCve96u9E8Ixw61Etgu/k81YrjrdklBEltljTbF6jJd8AlAc8zrqBokCDVYOLTRV
         Nz0H4UDeTmeK/olOg5wcJJ4WyORNPhgHIs2gmr2p1F24JpSbO9/E1UFm5+pOw8s1Ld2z
         N/lbeXDHt+OUB98+amnaD3nMx/cN0x98qWGuA5pR4IMUeo1LxyGJuGWHZphiObbxhLNX
         WJKl0QUbKRFW1KlwPkzewrHeLaVH2JXZKJ1PTjsNU/9fHu35YKrPIQLaxdg6NbVdwzYk
         v3DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sGzkJoeJac3XXmQfJZMJ8u4NrOOJvPCaUrukNOkQ8aM=;
        fh=djS1gFDuGon9/+MpMoEsAUSINA6rZCVCQuIXLk+kXtw=;
        b=I3N/IulSId6BoytHPJPBWQCJMikB3cl/SQZWDNIg64PtNCuRNloRUMvbDbLb5PdLRs
         bk8MVgoHaKmVxxg19zjan87hW2bWj9kr9vN00FdV7PjMVLzSfDHmx/lK99scRINwDIOZ
         Sy/uD+yCPqCLVWPTBOATJrOU0P++LZIuNErDMIcX62esN+p1kGWtE5CbUxnt2dA4yL97
         ayHNw517oyN5MRnEdhsF7WfQi3Harr7791UXLwZD/1OMQuTv3MCAyRvVvZak5OZbAWpQ
         qYtekuHmaTzl508RZOpa2WLdK0R8qwIQ+hcKmWEcVR5GQ+kIi8pp7qlvWKNHhElF3/wa
         SnPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798287985; x=1798892785; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sGzkJoeJac3XXmQfJZMJ8u4NrOOJvPCaUrukNOkQ8aM=;
        b=byWjOrgQ+dhNgEpvEGN2n6ZpL+aBYMbj4M8dGirBafrH7pxbApMo8avbIrKsMsa8KO
         JZ5yznttXmnGCFqm2EuvZfahon0c8vNnb3K/PZMFxNXL6N7YM7YnfgvsUJst9nzD8at3
         53C2ahTXVvskUSTEh3X32/g49AU3b7b/uSjrv03gIhGLz6c442cOuKkCccZH0djXqnNZ
         WsoZzkFv8ublTzZw2ji0KKK2SVn3TlTSFegAHjHrxLIYG0Cki31AgVXty6IEmGJudPVL
         6qkP983uzxuKwr59RrT0nXLbLmSnBFTIZT8z7d9WjxVRVivpMDNURB43B6153brMDsTj
         3/pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798287985; x=1798892785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sGzkJoeJac3XXmQfJZMJ8u4NrOOJvPCaUrukNOkQ8aM=;
        b=T6WePqCf9JLOgL4VbLl6iXHQsKT8/F1bTA3MsNPvzIDV+XjGR+9OHP3lwrcwJeZtsD
         6bUfzN/kxhc8w3kDxJZHpv6RCTN0/3fpwMvu8IT1IvV+ykoHU7MaRBV4qjvwKZSpGzzL
         1DsV8CtwpH7eeb/dB+pRiQBfc/ZV1mkzos0mZF602xxOYOf5+ny3LcD6SsdcPbW7tIqz
         gskUU+A9IL8k+hBQ1q4azMe+2Q6fHqOqEAfroFDOR7yY4qO0rnf6+W7KJYn650W936zm
         tW+R4rGOeCLoin2rkrAARb3yprIPz4BKl+cO7pB8+Qy3CioBuaP5YtJxQe92OsnXFvQ1
         BvKw==
X-Gm-Message-State: AB4q+uFbkRWoRlrPM31+KSG70BUNh7R976QCV/O1MtcTy1I/V3GRZ0Qa
	Fxo6aOn9aBaGMBBhnLiLo8OoJU28fzv0lhifuprcW8F2rcyNIAziXEm8DnWa1fTENz5y+aCzNe8
	fZgR1iaEVgRLKUyBqpDhZ70lhCbFQWtvNk+dbci0=
X-Gm-Gg: AZFdTZfbgLt2snqZ0hMCk4RB2z+pGtg0UwY0vjtlk3hylUswkUiRvQd+98swXYBG0Iu
	uyAQhJ0QzvWxD/anpP+LhnttEITeT1XnqqjH0+dFi00sagq/WKHXqD3xgYSGgm1DjtRkrLDh7/V
	TrI+TMxgzIfM2Oja+t52091pin5W2ZVfWf3zLa/G+3Gi3t5UcSQDL10liLPFtjTYZACjdrd8Wr0
	LkNW2BqXNLf55cJ1JPWY/0l5j7H/pAxdkDCNVoYOY2pL4BTBj+uDoNgoHvMNRUz0SAD9JUFUXH0
	Hf+25ngYx/kMEHp5Or+Wz0Y6sx2GNMm3X5F7WgCGgtJ3Iz1ZY0nFMwY0eXkbcGb/vGp3uGh2IDw
	50PgbAtL7KEOHKtJ6UY06sNJVc6GVIRaZ+T8JCWvWtKNPGWeszB/1ZCjTJVL+3gzyobxzPfGpEN
	o/RPnteYvOFPWz8ew=
X-Received: by 2002:a05:690e:408a:b0:681:e4bc:9b8 with SMTP id
 956f58d0204a3-6820eb2452bmr4185103d50.39.1798287984731; Sat, 26 Dec 2026
 04:26:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CADUzMVasFDJQcMxy86j+0aZD5yXjR0i=Jnk-575bToQBPM0JOw@mail.gmail.com>
 <178c63b4-99ec-4c80-910d-a1a5fbb63e30@lunn.ch>
In-Reply-To: <178c63b4-99ec-4c80-910d-a1a5fbb63e30@lunn.ch>
From: Ioannis Barkas <jnyb.de@gmail.com>
Date: Sat, 26 Dec 2026 14:26:17 +0200
X-Gm-Features: Aa3M54qIiJXF3nDrAMX0LTAvPFWwtyDLFFintx4ugqiLmoE7S2cLZDBOfsyLsM8
Message-ID: <CADUzMVatL04us=thoOmV9A4brb4F3Y0XAgbukY3K=FYncdUnSQ@mail.gmail.com>
Subject: Re: [RFC]New driver for Intel PRO/100 Intelligent Server Adapters
To: Andrew Lunn <andrew@lunn.ch>
Cc: netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 26 Dec 2026 at 12:36, Andrew Lunn <andrew@lunn.ch> wrote:
>
> On Sat, Dec 26, 2026 at 10:10:06AM +0200, Ioannis Barkas wrote:
> > Hi all, happy holidays!
> >
> > I have prepared a new driver for the Intel PRO/100 Intelligent Server
> > Adapters called e100s.
>
> What is the history of this device? Given all the AI script kiddie
> patches we get, we don't really want to increase the attack surface
> area, unless there is a legitimate use case for these devices.

Hi Andrew!

The story is that those awesome cards never worked in Linux. Only in
Netware, Unixware, Win 2K & NT3.x. Hopefully a gap will close with
this driver.

>
> > Close to 7k lines in drivers/net/ethernet/intel/e100s/ (10 source
> > files for this card).
>
> How much overlap is there with the existing e100.c?

Code coverage seems to be less than 5% around 2% that is why no driver
supported such cards till 2026. i557 is driven by i960 and its
firmware. That is what my driver does.

Thank you for the sharing those contacts, will get in touch with Intel
team. Hope I do not need to create replacement firmware! Also need to
verify 2.26 is indeed the latest one.

Best regards,
Ioannis
