Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797945100;
	b=GGHpbuIBC3WcvGxHs5pyEOhi2BWDYrbZZ1d6zjggXOI3Eq0HAPl89MGHEOg9WXDVMqyK
	 R9Qc9zRUo9Kdo655neh00ZmWq8i+O3v+wZYrQi8LPoOv+a4mZ1NueELvighbnVTcDt0Ul
	 r3EHTJXcSflF7LwyFrBaaSa2N4Ya9TCwMiomcb88riTq2joiQSCsr9dzDCg2MWb2wTQhV
	 L/tD17+YvPYRf05qKLdoZtX+mAJko4v4i+DBHu3g+D7J/GTtrrJaC7Kr2y8ZKlCAJh4eA
	 buroa3jpytcwqtzqMFZeZuXvlcTKBm8BxImGkUWnhgbglo1S335N3VNuIKaMIkpLzHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7lJMTKo55P+MVs3l186oMNJw3rkPBWBwXfs4zJey8SA=;
	b=b4CeXtbLCOTF1p0XDq75MaKyDlfKEyNJ1f8oC0L9BNfbCYOmJrmVh0+wX4EJyjZxIbc7
	 TILKCSA+sTlrU2/7Ul66whMFPU+RH+I9ZdJVFtmeYU5XqX50gVVk42TS0rCHlpLHifkfC
	 otOtiRI23ko1XqYPNTe31J5uWQzFQDdexi/lDVAqyOgCyCCsmj3NyKTDPdIBWglJuqxEH
	 S1ydTtA8hpBLQXHB7rmhOKuAb5xh0puTcEkT6aderxz2Afepo0aR0KoWn8AZnce5x9RnA
	 FvTEtzaLLEP+Su///5XeNkchkHD6Jz99f6ai6ppDIJFPiL/d4B72VNokowCG1iGh/kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjfS+kzv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F88606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F88606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjfS+kzv
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so1028596a12.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 05:11:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797945098; cv=none;
        d=google.com; s=arc-20260327;
        b=T2MIxQRsa77vfHAnb7+0xtmqy/m7DVeLKRR2vXBzBrSyJMElHtfpntY14ct7gNyKZb
         17jGdvhgL1h8lGFiuJaxKrrx9xmdOoYi6IfFgXLDTGVbIWxDMbF//N8HDQwAzFHoiO89
         ezC+vGWHda2HHtmyVUok42+9xSNRJiOW7Ty7HfWQGjYxbZF0lOf7yId/y3UPzr73+wkP
         ndppoJDk9HS6mvb/fRXaQ5YAmFu/0kSgv+P2RUcj8cSQA2UGiPeVil18inAE1zYFkqDY
         oQ38CgllHiJF5EaT5jaIGg5F321Ndxx1hjSDmK4KSmpWAAZRsBCiEuJfGeUKU1qJA5j2
         51NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7lJMTKo55P+MVs3l186oMNJw3rkPBWBwXfs4zJey8SA=;
        fh=Nvki7eGB8bVoCQqyuK0htREc5k/P4k+XbeR+2kUpfk0=;
        b=YTSYQkBjkyLa9B/jl3i7XjFIZdnOgovgxmTpBT9HUvK+e2Vji9D83iVJAtQQq3kBpj
         6xFl7oHyhqJkqQsLAB3IM0oSZsSmq0AChKqTfutd/olvQxUnZe69rUti5f/xvdU6Y8CZ
         m7vb2SKZFruO3A00m2vo+AB8g3V2jW5JLjlQsLug4OV6k+if5YeCCtAGY7ebug+yKtKU
         KBOaQrQkBShNQVEIv0jsbbOdCqWXlSdSnpjvlGZT+WHVJyYl6z/6hXPBzACdo8I36QsM
         I3bIFUgiCVQtfgXMrzdYpoN8BnyDEOoOCiuJoYwn3ImaQbyIV8wfE32FBHYcIFchDs7O
         LuQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945098; x=1798549898; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7lJMTKo55P+MVs3l186oMNJw3rkPBWBwXfs4zJey8SA=;
        b=gjfS+kzvRtQqqLSirRGCVre5T7IY1fOlUT6541DpKyOnSyBT7hTGm612qJv6TlQd6C
         DUS4MNS8nBfFWVYIRAeDFwR7SXY32/lNR9PB+QvtTO3T2Zrh6AaEP+zCcLN5DmyrhxkL
         sSWMztNDhEAhk3vgztLGUzn+Nm7E7JRj5ZyLb1mICE6u/TOPomT53dSLpVwhtcvaWsuc
         IKp4ioGln75Ucn9cUll3ektBU8nz7z2TRvWxIp6pcypE/9zkIrYSAl1Kc1Q8JWFMPuYg
         JeJ9e/nukYsgUY7xhuH1h1S8hNMm1KnOdmuW9p3c7urfRyKZB/5fybh/iKpFyQ/MVm80
         mj3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945098; x=1798549898;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7lJMTKo55P+MVs3l186oMNJw3rkPBWBwXfs4zJey8SA=;
        b=GFlES3XjrtlNQBe9mQt3j57AK48Zf5ph7HOZ5ouUA/uiU68DuwnoCEovF9xOqbE30i
         /EZdL8eoSqgy+5BY48aWTsF8V4mhcmsEamlNkeBnheJ1/F4xP0TqghCGrEtykQLqQRua
         mm5N05WpIMH7K6MKYM6zfMLj8jz9xsAZXo27XUT0CDONwpmVEO29jJw1yYUU4qUBfy6Y
         kLYLoRVpMaM3E3qHKvbywH3ZBV4uhTn3AHdH9gy50wXiWMIOscnBkYtOVWCfpBUUskd0
         nAWJEnNH8pNIPmkOCA9wvG5Nxti4+DY0JlE1cwy1GAjtrE6jiyYtLRsh6MxeciUI+345
         Brzw==
X-Forwarded-Encrypted: i=1; AL+hErHPFnjbmmvEbafWwOemRxpaAXhLkZiN5KEjhJSvlx3W/TpK86HTwVFlaKH2VdjvvihegVlTCVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9LP0ZSLJ5/wcmp5D3vYqZu53TL+gf56ZwLBkIzzNUlDOX2nNR
	5KdHQk/EKRwTDPr97+WUu1Ct2+MppkDHCSFyt2hljDvCDIgvX0gPjt91ABJK+TJPAp7yCJMeoxI
	YkGnCre8U5hfWHKvgF4MHgJ5R/0FzGno=
X-Gm-Gg: AZFdTZdJt1z5m7btU4xB5EBNNwfGrYrb/5q6WV8GVVXGfYz7d+TLGLuq11ZWgQtB6i4
	OZsuS35pUmq62MKz0RfaG630H590xZ3/1jgWJZeIC/7FGYC8Xw3anxQmD2GnmMTTlskbiUnYjIr
	eNYg+zB9vVGeG5dFyOSx/fhp9ZfdJQ4QRjaODssyDB3pvUujhJCtYsgMq3Dz43mxgStzSYQdlFs
	P7pEnfepu4o/Gr4frn39NlwigAT01I28BQxFg3lagsLHTnHpGnj1vrlV/5fpmjQJ9irl82OT6gc
	IzD6ZazmZRxrCiLFHJmBnIvGEk/RMZS2Ri4/sIfLz4MV3A0CqpCfB6m/k8xK0HU3Sam4ZQfuTel
	Ci9/6STOnhputIAUOPcg6rdsPTLm9eRpVDnhyyahULFhd5Q+gKrSeIgTsiS2nnGBaipVWHgHDqt
	yQKiRY
X-Received: by 2002:a05:6402:4594:b0:6d3:641d:c2a7 with SMTP id
 4fb4d7f45d1cf-6d3641dc3e2mr955353a12.5.1797945097860; Tue, 22 Dec 2026
 05:11:37 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221210317.1610900-1-matthewmckeever767@gmail.com> <94b0581a-25b1-4d75-8a57-ada8a3ee391e@kernel.org>
In-Reply-To: <94b0581a-25b1-4d75-8a57-ada8a3ee391e@kernel.org>
From: Matt McKeever <matthewmckeever767@gmail.com>
Date: Tue, 22 Dec 2026 08:11:00 -0500
X-Gm-Features: Aa3M54rRvuFv1b7A34Bid0NmE6I3rcx-N-5BAngV48Mm2HQ-nxW6cbtGipzMfnI
Message-ID: <CAHemDTuQ5uDbC6_NjY6Zdb+99PtV+0u08uX98DBcfTT4oS9VCA@mail.gmail.com>
Subject: Re: [PATCH mptcp-net v2] mptcp: diag: do not dump a released subflow context
To: Matthieu Baerts <matttbe@kernel.org>
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, dcaratti@redhat.com, netdev@vger.kernel.org, 
	mptcp@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 4:39=E2=80=AFAM Matthieu Baerts <matttbe@kernel.org=
> wrote:
> Thank you for the v2: it looks good to me:
>
> Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
>
> @Matthew: Please next time decode the stacktrace using:
>
>   ./scripts/decode_stacktrace.sh
>
> Also, next time, please use 'net' prefix: mptcp-ne(x)t are only used
> when patches are only sent to the MPTCP ML (e.g. for new features or
> complex fixes), and not Netdev.

Thanks for the review, and for the notes. I'll include the discovery
details and a properly decoded stacktrace in the commit message,
and use the 'net' prefix next time.

Best,
Matt
