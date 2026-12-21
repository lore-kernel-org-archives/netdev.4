Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882901;
	b=ExAgGCukIb+BmWiVtNz80l/i8LNqqc9ve2ZvEC0zZzo/oNQsyGafDpuABW6prHVjxDk5
	 Sb0qfoI5JstwgNL+tGr7tfv0Ulo0YU251r5KHQsSSRWrS45rb/JQBxpbUA8X/cvut2iQJ
	 RiM/c2LOMZxvmXMBFrZx9iu7L4gL8QdUi23oxpRg2B1XspKu7QzcJEaVgxpQifuS3j9xD
	 Lv+uQsgA5BWS63AxkVagwclFw1jCcSmb6RTsU1hh8lMCHrrfekyDZQL8jqKv5q+yCxxru
	 NmeivRpsmsyQYlqx2aWaHB7G/BLMGj70fkLRX4zv81lqqFTVsD1/W2XSE4+pIrFAedQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jp7eaGVZiN+OlmQ4mFBheWleRh83YB8MNGwNJDjU7fo=;
	b=b9s8q/O1icA5FmL7JlHUsg6jb3GeyKTal9PfrFGA9m46ZPAG2quRS8UBUx3fgV+L35jl
	 A5cNVJKiS9TUEAbjA39v3DB0F29YUIfqeM/BOnkVhkSJF60CZ/W8yCVZvFr1lZFD04w9L
	 up/jMLWDkZ4NM/xL52KZm4kM9B8ISal7dKx4x/GUKO84+KM7R59HnEeCZjEU4veWM9YKw
	 upLULqzAsz1FWXw6h5g5jVYiCj/pPR73m+Xv0Qwb07pvJZ8mP7teWNvQo6Gi2pba/9R/Y
	 9LMk4jckz9X1MMw5vxx3ZS4lsJPFV1mOKnFmVuiUjvP/nqzzCISljwGCqCpVjqiTzyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Pndx4Ppo;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9BE9606A336
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 19:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9BE9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Pndx4Ppo
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c598afac7ebso22433066b.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 11:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797882899; x=1798487699; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jp7eaGVZiN+OlmQ4mFBheWleRh83YB8MNGwNJDjU7fo=;
        b=Pndx4PpoW7VnOTLAMPQKuJSJ2CcMePV/N7K1W/mPLfSz6OuUv1FCITnwPFi0qXWacL
         kfIInxUmA1wsl/iyeJpvfgD01KMe5wm0jA6Kh1h+fOFptcpuNsEyPj6RMnQytS1qdsHz
         N0caIQASzXxOJngxfOM2vnDjky2GJ+pCYG7N8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882899; x=1798487699;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jp7eaGVZiN+OlmQ4mFBheWleRh83YB8MNGwNJDjU7fo=;
        b=AWxGKL5r2waGtcyamsgh8mDOAWWJZzCebw/8ExUw48IM8QYartGIR84Ou5t+GUxIiS
         8tbQ3XktX1rRrHttpNDubtKtx+sbOzX08xIhwoASXmmoeebvcajGCXCLZXlvLej6/Wy/
         /QaEF5q2x4+ROJ3VAz4y9VkXBXXiL1Pd4VPaFlhLm7Jx2nWNV8MkOEU2pjpEufItiRdW
         ODJ+RWPzELs3UH/apxwUq8PSL3zCiP/KdbcColHsSH6NxwgR9otzLWzBn0ycXJnfLenq
         bt7IrJc76XlWZTg3pJiDFcJhfrT8gbphf5/ewKiZXCT2otezhb5VhZKcaSB6Gt2ptwGT
         BtHQ==
X-Forwarded-Encrypted: i=1; AL+hErG8P8CP1h8CIHT4JTad0GFefGkGvjI1xHyZZ2mxFIAlH5LlVdlQiV4bJgSdi9UUo1WT8j6Q7mU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaL3DasQsebYXa5xmanZz1ep9tA2mDJBiBM1DkblmE7knvJh57
	SjMx08+Y54G22rVmJjoKrHSEV4wQVzGh/d+0e0i+VT9ZIg3i7zS9m/uqRXf9P4jdJDSNGpouCP4
	yBgJ9OF0=
X-Gm-Gg: AZFdTZfZiHbIXxyPWHNmVIWC3E5xTRNd8gmN6Wl9p9PgXn95tvdn5Hz9C+E66MDrQOy
	jOtlV/oS77TB8WPLo7IZkyUcVywN6fauBjLrs4kJN+INojnKrWFZQ2WTvopj8D90bgAIbQp9HCF
	AFh4H71wU1m1m2DW89nanRrcA3UYQBMFpcyYyDCvN69Z74h+UlHVJYvI7iKyW+oVMCciLW9nbPR
	OpbkJMXqZPoAJbMEUmVNgT6ZQh8IPHMX3/1mgqyKSgVyrhuH4l9sl1xsk9s1Ec0TJwxBHP4KTWm
	f0jRwH6omZwihxp5WJBvzMBn6WcaMix/hr2tsUkuZUUHj2eyXIIBbwgZ7y+q6A/2RKMeplqdQzO
	oVXRphz77MKG7eqzqeso4doc4AJS0h+4pgWSxbiMfCcHN+Mdhm842+VSF2z/G5Ias5/sL6rQhcs
	S/Fe/r41iFPrKS68eFfW5manwWOu6reHcrVmeNETiR59qWjoIpYKTwUEcDgh0CsIx1BRF7tjNk/
	hdIMc5C7Gk2+8652jf14fXMdivu7AX0Yr1gV3mDOhFWYP2eNFyC4+JYROjXgatBgFRj8T3G9VJ2
	KLq8c+Q5RPsgGV/86QRuSPkSbb4D5CnwZzjvXJTSX+kFI5cJ3VGrTwU7h8iYqSsA62Txag6wf1B
	eXb3BT9usffljKTqfggQYuFiv
X-Received: by 2002:a17:907:86a3:b0:c52:7251:15ed with SMTP id a640c23a62f3a-c599c6e9b75mr535737866b.32.1797882898684;
        Mon, 21 Dec 2026 11:54:58 -0800 (PST)
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com. [209.85.208.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de39sm193687466b.73.2026.12.21.11.54.57
        for <netdev@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:54:58 -0800 (PST)
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso26805a12.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 11:54:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHNyhYTQfUZyKpWxZ1jhr/RCnEaFqIY+nnhGTf2FfcQTe3MVj/exDNw41j1oFBnDy+D8OljUx0=@vger.kernel.org
X-Received: by 2002:a05:6402:c952:10b0:6d2:1dbf:49eb with SMTP id
 4fb4d7f45d1cf-6d21dbf4e31mr883890a12.23.1797882897745; Mon, 21 Dec 2026
 11:54:57 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220222308.3384451-1-kuba@kernel.org> <20261221185453.GA3464525@ax162>
 <20261221114912.0eb5b8db@kernel.org>
In-Reply-To: <20261221114912.0eb5b8db@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 21 Dec 2026 11:54:41 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgn+wu3fWZze1HAwmhhdc59Or2GRxNM6zg1YOfuhZxA4w@mail.gmail.com>
X-Gm-Features: Aa3M54pnZcX6VusSDq98xp97KgwNclq_pfHCp4vbJW_D-lVW1FOOZzyvJJPhkQQ
Message-ID: <CAHk-=wgn+wu3fWZze1HAwmhhdc59Or2GRxNM6zg1YOfuhZxA4w@mail.gmail.com>
Subject: Re: [GIT PULL] Networking for v7.5
To: Jakub Kicinski <kuba@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, pabeni@redhat.com, willemb@google.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-bluetooth@vger.kernel.org, rosenp@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 11:49, Jakub Kicinski <kuba@kernel.org> wrote:
>
> Linus, if you care would you be willing to take the "fix" directly?
> Or feel free to slop code your own fix (pretty sure the posted
> patch is pure slop given the author).

I'll take the fix once I get to the networking pull. I'm working
mainly on the -tip branches and some core kernel stuff today, I think.

              Linus
