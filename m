Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644172;
	b=UG9rhmEeBmIelR5gxBssxsu5bBDQCYtGNStnfdxHwAJ66MsF+fymECxE5BSnj2ScgSs2
	 c/7t/rw+5OFXNxAA/K2W8heKNICTZeS5i57QDgP0bGqs7Yfr2ECi/K0L2ibQYtHWe0VSP
	 MdJww8Oiy9XUoU8MoizYrPjW2uyMlTdpiycx9PModqPv1rHFtJ4I1Fwa5w+/589nLNPiM
	 Vz0OeuM/QKXAJqM1b0Ylz482BSZrGRUjBoFlXpHzZJ8lRmaEXvHRAjwrfTAuUvMvoLOT4
	 7ZG/hmIFqvZkyes9rqxLm1uR3xFRvNIZfQJJkAPScDTxHKaKxab9x++ADRJBK22hGRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xz6VdEn5UbH1/Uo1zNgXI0wvbJiBrpuKWZeYPhn11sA=;
	b=gvrckHQwJtkETj6l+Y0JZ2DJIQhXr14Jlt7AdTJZYzPyFoAYtHz27tuEQ15kO9DCm2oF
	 HZ8S/vbpXsplqfxEQANpA3FAs7q3CB8jjGMYAMUxVOEnINgrghR1qD/IJWEb/rnwjYnHe
	 r5H4YQxCFMvbG+9qf6umdyO90OnC+TeT37egO1gKkWiELcGwrK4YPww/wev1y+/YOHvli
	 U1/f/WbWvlbAeS6Zz+q1h2oQwBQYKDJetmDix3HBX+BNkqpkLc7pmuAtaU68xBoBEwqh+
	 af1ZQmMq4nRBYNqTUayX6z6rZQG8iu++8fbGKL2wVojT+GNod7tPgEowEzlgMM8PCCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cfm1mfm0;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755E7606A336
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 11:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 755E7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cfm1mfm0
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so554069e87.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 03:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644171; x=1797248971; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xz6VdEn5UbH1/Uo1zNgXI0wvbJiBrpuKWZeYPhn11sA=;
        b=Cfm1mfm0hSu+UFK6ouQIpFu/CRRgiioE5OpYQmqgOsA2fGmNLcVCg9FFCMRXQmXuSi
         ufKNoR9zeJEp5N1m4eFJsPUF+Um7kAtaRSHrDnJRnw28ukuSDZ2H361gmOboqmGj/qKM
         tl0GHWE2TkZc2C09Fypmr9BRJPrCOuNLAm+41OJWdIr+JZs5AXk50Gl/8aFh0X1UyeFY
         TL4XQnSZp+RQNcJ19Vw5UZUVJWe94Kx/aK/Kmd0AmE0445eLDYDcs/FDqqpb3Y7f1m4V
         922GnSX2cnetiFBeKgZuXoBPNyvOpSdj6PiZ+UB/4e3XvxqnU7M8hr+4NGFRWmOK03BW
         PlFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644171; x=1797248971;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xz6VdEn5UbH1/Uo1zNgXI0wvbJiBrpuKWZeYPhn11sA=;
        b=2pF9cFRRDp9YSHU/wQWHpM5vJ0M+z8PZyLsPypeMzFglaaNJYD5VogXNar+q6eSoVv
         kDPnOLjIuzNlXNbLvRehpzEJCudYaIIa8JHxXwtd3bZo3KJ40zmqnyFajDKe1RGqGUxr
         NMCvgRRNh8aSS8np1gU3mKssJXfCcdQm6XXhfW1YjJJTv+QAZNZ/m7+BreCl3oSoJGjz
         Vo8DmG+W2kEb3Dx5O09ZTKiltL0VeLxwkRkRzK0XJPtzMg/vbWIcDaUqWObr0eDIEj6e
         jPaf1DtLY8hABszu3hJy3cYx79caC/bwOLKR17S7D0bE1F9aHFgMZ3lYCvvpaZ0OW2RC
         RmxQ==
X-Forwarded-Encrypted: i=1; AL+hErEza5D3qO6jX4y89JJo8x2/iRNXZmyazmDeMJWvvNcvAEXu51mTZ7QY8da2cV92m+d88zfhi7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmM0AWcW0ljA3UuSCE7aZZOU9HZda63hC6vGD+beDg/G0NhQkw
	ZCPKSt82hkzcrmzmoaTUhtf1nVwrQmVGaeqLfnlaCYJYVGDzFshQRsyG
X-Gm-Gg: AZFdTZcAVcgEFrOaaeSGlgAS/fyi+4+wj5Ar4CUaHO1QWeg9wgAfgSKtmgvJc+7pDKO
	rqQJf/n3soeMoSPHeASR8mR+dbNcmT3xBygTW7l2xIo3TyQxo1ILQsRXYpuI+fc3CLzYyxfL6/3
	GpXyN1d8Q8s+7ZWO2Q1Z7FUXr8zFgcH/DhO/YZGCfjOO/xFWviPtJvds6JbLkfYjXHKoLWcZXus
	rTkrgY0wIeh3Ji2AGryATBBGuDJiN8NQI1zqW1JPFpn3REU7ti5e0z/bRT02vv3ArZA18GCkSxr
	pdeJOJBSuJWq2oCQKjEuufBp763h/QsZh+Ohs/mZ7ln6YUVp7DxK6XuYEjvToyGYBBdqmUNbswp
	BHjnrYfmvcTEgsItVf0aKXnDJmTrosOcIqsWDo/9/xlgCHZfdOEZX3cXs1gsSpDRG2/PuTfN8l8
	KnbVuDffGsKYQYcniM6Q41ckbNTLyma1wr9CTJnEdgzKqTBdQNUqlZ0fzPaqZEcqkpOswWj1HC1
	fkLSO4wJPyt7E9wVoN8ztHQKsDqGvfFrkybz8ZsXf6OcouoLQ6kWcjAKDvJ0EzpZ8xKbaagzI58
	Q3dYUyi7mUcro2HMaeDSCfOvDI5ZHSSTyzFr70BZPe9pCl1ptTfCUFlzuWF3wvztqgZK/szsnDc
	hBBsBvo9jBKqdq5lig0nC9EhAQeOVZbsquVRb8PxRkgK2ZJ4c5B2+sD0QdhFTgX+LHHfyfXeis1
	nxlGMFQhHbDyBrvaZ47xHSKl11qa9UVQI=
X-Received: by 2002:a05:6512:3e1a:b0:5c3:9e05:141 with SMTP id 2adb3069b0e04-5c39e05035fmr818101e87.58.1796644170549;
        Mon, 07 Dec 2026 03:49:30 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa637dsm2802572e87.75.2026.12.07.03.49.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:49:30 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Murali Krishna <muralikrishna2444b@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net v3] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Mon,  7 Dec 2026 13:49:25 +0200
Message-ID: <20261207114925.2580347-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207061625.364368-1-muralikrishna2444b@gmail.com>
References: <20261206002248.1636316-1-gabin278@gmail.com> <20261207061625.364368-1-muralikrishna2444b@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 11:46:08AM +0530, Murali Krishna wrote:
> Since that touches the same callback, would you like to fold it into
> your series, or should I send it separately once yours is applied? I'm
> happy either way.

Hi Murali,

Thanks for reproducing it. Please send it separately once this one is
applied. I'd like to keep this patch to the probe side. I had planned
the same fix, so I'll leave it to you.

One thing to keep in mind on top of this patch: once remove() has
cleared the driver data, a late packet goes to the hold path instead
of being dropped. It stays in the device resource until the driver
core frees it at unbind, so that is fine, but the comment above
qrtr_smd_held_lock will need an update, since the callback then takes
the lock for every packet.

I can test your patch on a Redmi Note 5 Pro (sdm636, GLINK) when you
send it.
