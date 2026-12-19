Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797707064;
	b=meKytssSCbqPorDjBfmnh4w5j+GXt87jvA73/fFWXlkth3+kEkjUyhS+LurE41cvzLE3
	 FDsUBAd0QS4p0aIBXdisfkURoOW7oS46tnieuqiakfCHViuGWHJrw8PWefx0AhvK1cyUK
	 nLde8NyBGYcjCnyD6OID3Hf2gpuDRKAx6xVCculX0Dg8WAg/NI1G6lbOeVBt0jTTplmXq
	 6etWxpQxWxf4YzHOMPyWX0yX/bQKzraiwkm/FW7u0IYEHhF50bwkTwUnMlb39IBXqxlou
	 lEbV+qx3+m2dc9TzASKKbPgzdMV9R+KzsoYQSwMDE5NnGo91NyC02dOjH5A6karSVrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=f+4p1S2b9NXsYMHjDIkyN+duV1QVgRFFveMUeOGOxpg=;
	b=1EDrl/Cqtw/NQpp3mCyDwzAtjJACIwMVB58NFzuMZuh/GRBdWQF0DINMl+GKH3s9CeGj
	 l5LL1r/zqu8Wjv1j6TXWKYUOgNFMMmb0W0ldPuN4JVVLt75Z1dLse8pXOahhOdM+83J1U
	 Dzx4Xbl1I3AoOssVhEQhdO0SKS3+UVCA5upxmqBufIRtaofLO4pXFjPC5UK2vsrJvbrnx
	 a5MwojW0/22QNmAKeqpQYXRQKSl6ln1qTSGro3bwbeN5xStxbAf/JrISYPDakPbDO+V5U
	 9Z9eUNI8uOrB2dRYXJUuL0pyTOw7YuuVSQlNJeBqyT/17SohrZohA12wRtGsNcMT/MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmtNjiT2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6081F606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 19:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6081F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmtNjiT2
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so2110425e87.3
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:04:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797707062; cv=none;
        d=google.com; s=arc-20260327;
        b=TIRMVDKZG4PZgM1MbQNbY9dwUdzSKCP7v6V9yO6JpYJQpbLxr5w7PPaCTiHFV5DFDF
         F7P67RlNlmqyP0/8JkoUYUsAfOCuWIlhENPMBnlP8w1l2STy++s04cUcZ9D1CRLnfCz4
         92TpnB8GLUsd8IIIuFcRbSjC3WIpEcYz1FmjOq7ExJrgSxXEaW2uErSn/j/UQ0hNW6pa
         f/7g0w5YvT8eDE+iBUXBRmU+vDlLxQcEInpOvoasdjP5UGBJuBZJPMIm6RzoZkI0Ld0J
         4erQ+kwsalTGE5KGSk1BxAEXDq0YYsqbp9IVTg4V6K6SqIt+gcRU1ok38pdUg8M8m/Vq
         UQtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f+4p1S2b9NXsYMHjDIkyN+duV1QVgRFFveMUeOGOxpg=;
        fh=H8rmcrYS+kRxHd2avcrt0Ongssh26ZPQq5mw1l/Ys7g=;
        b=f5tHCN5eHIFVgrF+fV/UK//+DsfzmbTPuYMv3HfftK2ugRuKDrBKd02SHXaeNUowvp
         jIK6pbICwYb7V220+G5dhDE84Q1nCkHyCAaJ4I40n4+QaHgxMSxF7EFOj2xRMxZyHl4e
         erFGuofiepd8tRkG8psgr1PzyoqXKDnM5JzmTONNYU2945wrFnY0PTHM3dRw2/muSM7j
         h0pZbdngKivYIwVwWV1o6tstVc5dLUwP0gMEMEBfekPkphmIncPpWqaMw1hWHtM2CHqB
         YLS93d+nTNe6U0LgPNSdxUwE+gHVIey3EctOnJv1bSiEW83XHrQG/dWmcPIX07lxOA67
         hIBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797707062; x=1798311862; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+4p1S2b9NXsYMHjDIkyN+duV1QVgRFFveMUeOGOxpg=;
        b=nmtNjiT20dOSB2UKpApdXAxLqh/j9yA1CSHarn6caXTyg0k+ixmx4U0PlEjAPdaWqH
         9ulVgxzS4rTbzgENBN5j75tcZIslU2yncF1wAJA6zJNx9CWgp/Z8VzNYXbGzhqeXvdpH
         F8OsbCjnSSKnoO61648Cn12Pa2v9aADqzOBQxHbgwcrhOxYSmztLk0wArUYq8eqGOYvl
         8aBN1GHpOzP/oljoy/oY6VoOcRVr0qCDYx8UEW2kRKdPrQSnCSL4KkptduZTfqAh+hXD
         G30roJrZ+nu19IBepgQQi3pyBwu7qPNfFf8QHSAcCGAxFLFwhJW3btnGqlTV7LFE5JCJ
         XNuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797707062; x=1798311862;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+4p1S2b9NXsYMHjDIkyN+duV1QVgRFFveMUeOGOxpg=;
        b=weX8dWnbaRQevmiA8zoLdHLAU+GKfVoVg5zeoHiD9IVAZx7ZckU+F5kREDC5zH07Q9
         5jf3EJM7kiKahKmBcG62I7ir9wZk5yHDONLX1gU7fdXUwENYayZ73n9jY7FPwqAKQnBW
         RJ2nPFOoARrYKJ6FXtxAlSU6slE5WaB/tKcoy1ZgfiT6EwEpnXhzo0iK4kmyp8WcHi3X
         CoSKLIJA4zul6JOrAGKzaTYUhu4L399Z2WRIhQAz9xDEby65FGfQXRNz8SE2VCbrimHF
         F2Zc5vZTEpgtEPL5X0juB/ApDlk/6yLbliTV8c6wF3od5Nqw41hFzfTyu96/uEeMUqCu
         LWfQ==
X-Gm-Message-State: AB4q+uEKwKIealA9JdPYA33XTxrgUxYEunFxl32XvWm6mQnvRVFTb60J
	SRGB12iTPs9+vmPGAKq7iTkQ6OZ6nbCEHz1DegI/XqK+wX7w1mM8gozZdvycsEloeUqgVPmFSmm
	aiXXnKV0WzyyoqO5ZFeG1qMkuEPcS12w=
X-Gm-Gg: AZFdTZfL+w6p9194aSCrwdRQHeWuEUHxcHuQ9x9U/cTaWfRgLjrNIQGm2M4aQDmM8kl
	hc8IsKhQtuza9b8evbBCWFW//Wa6bWdzxIdzpiAaf/uc5OjHa/DfgDs/OsFpb1oj0LrAJOttTdz
	7GiWFbvVowzzMJ+ySbe2xmgk6ZqA7+m2vq+xwUCrlF+cR5xy2K9mMInen1U2nYebibhlzlppSD3
	xdSUqwQnAcwAXRRUsXLJ3pa+zIFDMEyZwOH0aDfciMJGrGT3/TUqysQb8TBOKVPMLkTFK5BorTQ
	rmXk3FyN/V0IEQx2cbTLaLk63cWOOnJhY9jyHZptAYKErUE+D6AQ6mW+sjrVEf7+zInAK/fcfcn
	g5clOgwA7VFNh8n3MDfxZSe8bUjoW9hmNkhEa4d5OsOga2bFcG316e/qG+CFgI/TcCSwb/EHp/1
	34ockd5llTyfdKhePZYr9ZTsGCGJu1TsHLbGatzQBkdf8=
X-Received: by 2002:ac2:5bc3:0:b0:5c5:85b8:2df5 with SMTP id
 2adb3069b0e04-5c585b83084mr184366e87.1.1797707062241; Sat, 19 Dec 2026
 11:04:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179701687884.268913.17750237306935361223.stgit@ahduyck-xeon-server.home.arpa>
 <179701723799.268913.12316404763253429985.stgit@ahduyck-xeon-server.home.arpa>
 <20261219070320.4a9579da@kernel.org>
In-Reply-To: <20261219070320.4a9579da@kernel.org>
From: Alexander Duyck <alexander.duyck@gmail.com>
Date: Sat, 19 Dec 2026 11:03:44 -0800
X-Gm-Features: Aa3M54oP6VwyxTlp8ze5AtyEe4efy5WEh-wnVLOMCNfz7pZMGEpKd_5q8zvEkpY
Message-ID: <CAKgT0Uer772YhEF0iUkhJOemtaO5J7cGOcShL0W3NS4mPDCZXQ@mail.gmail.com>
Subject: Re: [net-next PATCH 1/5] fbnic: Do not accumulate PCS and RS-FEC
 stats from failed register reads
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, horms@kernel.org, kernel-team@meta.com, 
	pabeni@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 7:03=E2=80=AFAM Jakub Kicinski <kuba@kernel.org> wr=
ote:
>
> On Fri, 11 Dec 2026 11:27:18 -0800 Alexander Duyck wrote:
> > +     /* A failed read disables CSR access and returns all ones */
> > +     if (!fbnic_present(fbd))
> > +             return;
>
> FWIW I think we should push back on this sort of AI asks.
> If the device is gone who cares if the stats flap a bit,
> the machine is in serious trouble.. Not worth the LoC.

I normally would agree, but we are now looking at running PCIe
resets/failure testing as a part of our integration testing. This
likely would have come up sooner or later as a result.

I had fixed the other stats after we had found corruption in the stats
when I was running an AER hot reset test.
Shashiko had reported this was a missed stat for that set, which I had
missed because these were only read when the user requested them,
whereas the ones I fixed were polled in the service task. Since it
isn't a performance path my thought was it doesn't hurt too much to
add the test so we don't report bad values.
