Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797361029;
	b=B40Y+3C7ShcrZnK/UaVVjOTIyXu4bKUoA9DIR6fNsyZzskKG/EKfkt+qumiRqlDfhTyJ
	 Ypwsg7UsRz9t4MvpArutOfpFO+REM2XcX8akiNWNYAL9yuER5ATapQoIGIC2ISvryaxef
	 +fwZy6O+mo+t7VVV99cn5VlPNY4JN3pCgdSmSBfnyPRZ2WG06hi4eQtxd6WVJ8y6XDc7P
	 p1/lm8lkLwAc0vEdy7dSaF8uiTAOQim3mwp2z3S5Vbz1mC26C++m/1zOq3D8mUtQ8j+R3
	 1dpASoDGyXGLcwpAhIYgGey1tJ6WKejfQ0VP1sD8Y2BhUts5pNldyEq6yQ2QR5O3QaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=51kkGzTgXB6hA8RCGoNr+ppftqRaYRFByQwPa1WXqsw=;
	b=Paj8SbUmBJHCn6RsaGa03o3dvvWh5pgp/eFM7OnDxm9QTejNQ2agoG84X90WYRE1Q2Zf
	 Hz3ZKCLun1ajC5a9xBD3BsDQ47iARo79rwWA8XqiIznThI7nhCv33rhFJEG5HLQie938J
	 r7nMrWVeZWmJuiyStQ/0htgf8lXud4K6eYzNmD8SPLKmNCgbCUpt/LtK6IOsFsHubS65C
	 ttpwrgKgrvCN4QAIp/guhDjr4ScApLpRAwgx3oBpJX5bmjfR7CqWCVOz+MOuLVUxUNCdL
	 VQqlG9VLL6HAEyqE+mUuGMOG30zLAImRMbrvESVqsGVMkjWpvEyg8+dOaN0qteSj5EA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=TP27zSSK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1524606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1524606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=TP27zSSK
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b3402105b9so9982057b3.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:57:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797361028; cv=none;
        d=google.com; s=arc-20260327;
        b=ctvfv0NUSa5OSIZTkGG72UN2kEuzoW94NgaCCCitW3ckEDVhfK1ItN/Ine3vdrpsHr
         wyJ1NScE5r0232wRNYwMWsDn5fPtr1kUD7tKaAy0GeMuKbplvTOWWt2N0MazebsFa+kI
         tm2cCQlK8Kkpy9Ggg+e/OVz1+mOfVw6Uw6Tz4JdcYf1yYiWY4AEJnS2YUko4cfROyydL
         CENw8jCaRLo43WsFauiWLaS+HRmLI5y1hvvpKn3AZ93MEIs1xs1DHw0xTXgL0TFNhEeF
         rtS1bZ9JpUY1ob4TtwKUTxin6BC5MrnVF85ud+NnyTH5Nq1hYX+g8rrTLTJ1CWRoBy2W
         DCMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=51kkGzTgXB6hA8RCGoNr+ppftqRaYRFByQwPa1WXqsw=;
        fh=MhaZxTsY/E1ZZ85jiexC4lE46jNxxtL/eCM1r4z3Nz8=;
        b=F9S0pHKmbliHweClz5XtWvPSF1UMmkcBYmv2Zw91KzgihSBUNGJ8Yn+320lZG13vHr
         wc9kf6+OXhBRw+yBvrGPRoSH9Ol2J4DrW+H6gPr9WHDNLwP9nMofq4Bw/a9qQd2oX5i5
         McLMf1ORAv+F/myk2oZx6ROj5HDzNTBVLkHKwX4KqiI6cP2m4eKyM1FE1JYnAbN2Zt/k
         S6aEURNvcuSsr8Ra9Al+Eq5N68MPvHWX9kUX5Q9+LZFWyCrm/KwEEmetnMM7ivzGWMkZ
         tU7gdnA1eyuw4TRElG/0Ql56nYPrqCFGq6FiF+6sHwQoga7tlS+77LthYbaHMR281kls
         I54Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797361028; x=1797965828; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=51kkGzTgXB6hA8RCGoNr+ppftqRaYRFByQwPa1WXqsw=;
        b=TP27zSSKEu2A6hj0GaxEZe6EI4nvLyec4QSi7J9zbZDVBo9UFJalcUHUEu/y8Ovgy5
         NSFq2i6Px3C22qf05EDeiDF+J/iVb2adjWxbQDjmd78wZEy17Csy9FKtCLvBu5UiR11g
         AQ2m54TA2ju9PfBefDaPAfzEN94rcfk/21kb4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361028; x=1797965828;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=51kkGzTgXB6hA8RCGoNr+ppftqRaYRFByQwPa1WXqsw=;
        b=EBEZeQ3o37sZCbUFMGV3VEdeBKBuezUp3CQrWbZYt2vXXzmEX90XR9okjdH6t0b6yQ
         1Ii7yxocQqm80C+WPNtJ+CBHf1yN5HxEoMO49tkveXJ7bzTrxSytWyYA7SGf8ocNMdud
         Ke9zNmLfB+OsoNf0oE9xqPRJ4rUwSr3IvM2uN4i3rfRjh/SCCxhIzqM9NgQC2Q1dh0Nm
         jOYhJ0BIdrd+gcACZzSE+7dD4R6PiX3XlwOiZA0fQBMxIrmyt5+JT3+lp2z+9dZr+GSW
         N0hBj38w4EK+sAYqdcuCvP+DhwaqM3+uniPWxF/IUKg+eAEIj+mh/HsJFoy3XOHRs0cC
         8+AQ==
X-Gm-Message-State: AB4q+uFpMoT3Mk1nF5m9jvSq1wzESZRm5v5tH5G6bGYg6DiVBO12y5t1
	3D1UNDzulLg++/SBFvFCJR9dQurpHnPGGG7JyvWvHoecouiYaR4WuqPd9+hry7fSWpauMxEjiin
	sis0Mcu9JRnU+WluuZ6QymwToq57GUoPwEVzzS28tSA==
X-Gm-Gg: AZFdTZd0A6vmLVlaUua3FuyXcqCIHCPXqRZrU0xhQHH0+lHZx/NOla0LmUE6uR2YYad
	DqDaOt03HwgREtrSRQ5d4tVQ3RKgkbHIXOZMbqOngWZG0fw8o1IYRLAylmQsENNNo4XdaKYHSxN
	YGuSDPwoz54zsxAOOn55BwrwOHONPfNWE1gRw65Idlvrflqf3UWosoeN9He/v9pWZP+5LnlccoA
	t+UocoSxBCmooOZHhlu6kI6XkkqExF3Is/gx2q+9+BdJYy9LkY4uJxP/it8RLZJI6gDJTJk0ggB
	itlQh26WX/NDp5+0WGKkVzoF2sO/To9FbCTdDf9laqKa9fD2E/f3Y2f6i/0nNllgtYwIMS8trNt
	mq8HdZwPAg2i5FHAf6tmR1TwIJPqP+z1mK+U3QGbAuWOPHWF7FXwc6gpN/SzLC7facOazA1lkA4
	g7IUog49Vw/mL4hOuPHZ9iV+RV0V5DnSqr9lDLdUoiYy4JoXQNK+O2TmIE4Hfa5T+ukZrFVuia/
	dM63u2aFnL5oErI4MzsiLjscrTXc9Tb5CTVRgfkFyfPc4q0EtXPL0TIRQ==
X-Received: by 2002:a05:690c:6893:b0:8b5:6ff3:3414 with SMTP id
 00721157ae682-8b7bb106196mr217717b3.53.1797361027656; Tue, 15 Dec 2026
 10:57:07 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 10:57:07 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 10:56:58 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 10:56:30 -0800
In-Reply-To: <ce58ccb6-e173-4f3c-9075-808f887f061a@kernel.org>
References: <20261215-tls-peek-rmem-v6-1-7fa5151a02c1@certik.com> <ce58ccb6-e173-4f3c-9075-808f887f061a@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Tue, 15 Dec 2026 10:57:07 -0800
X-Gm-Features: Aa3M54omy-sckuuzloa5r-aZDKl8vvAHx9zDswBiyLnui2dECP26bjZlhioPERY
Message-ID: <CAFaZ9eqJ7-sCRo-xmJ2uw-At=V21RcmmnJFAp6sZxV6RKJfEig@mail.gmail.com>
Subject: Re: [PATCH net v6] tls: charge decrypted records held on rx_list to
 the socket
To: matttbe@kernel.org
Cc: netdev@vger.kernel.org, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Kicinski <kuba@kernel.org>, Sabrina Dubroca <sd@queasysnail.net>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Vakul Garg <vakul.garg@nxp.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 10:38:23 +0100, Matthieu Baerts wrote:
> It looks like there are still some issues:
>
>   # tls.c:1154:tls_peek_blocking_window:Expected get_rmem(_metadata, cfd) (2099350) < (__u32)rcvbuf (2097152)

Thanks Matt. The extra bytes were TCP ciphertext queued after the peek
returned, which the patch doesn't bound, so the test was checking the
wrong thing. v7 asserts the retained plaintext bound instead and passed
50/50 on an x86_64 debug VM:

https://lore.kernel.org/r/20261215-tls-peek-rmem-v7-1-3d3de3e690c7@certik.com

Best,
Dickson
