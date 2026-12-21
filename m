Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797868633;
	b=rdU50h9OJ8jHSG6qXwJlNxTntfABDn5MrxUDCgiIJ9jGWLighgawnhmHuwlST8BTnb7L
	 uS/tkIHzt+QUT66xRY+ZckeRJmnPHVzH5EPk3cU2OQ1v/8i6mcJohkOlgIrCjkyqdFFP9
	 PlBoN8A1gpTm4NMUNWPCOLxZlY4lzjqQY+KW+Ob12K4oTsPbKq7lQHrr87LFG8UGsBtGK
	 DlrQYLtYykBxcPYoqUuPGF8XSIkCSnW8VS9IRuCcvG+kg8/euaBGVLfrPJc6Uy8W5p7nZ
	 Bk4oGRG0UtK1LjTmdP682LQiKboc9xFItCcyFCZQVSuqbSEiLgMqY1wfNsJLg9Vwnqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=JKr20XrMLGPE/WV/BcpXSc9ecUCRYYDPk0rjpMTxXsw=;
	b=BoiOdPz0+tmOYzYWBsXw7Lc9KNlimyPM3OZ7C+/nIdgKVwWaXVyRlaxHnAtRZicRE6gu
	 1oHK6NzrTjR5dtc0C/LCjcdDIPs3oM0BOgWBt9IFgy0TtMz9oKm8bhlo9j5UxitzKpR69
	 odr5G1BSNAN3F9hhYBh2xcdrG3QmaTPl0aLVA8IHh1ggbiCaZIAQSDbtQpI/kX4OAbnF4
	 LcIZtKhzG2BE+bZl+SICnwvAP+VvZqhSBVz69ln4Tux577wLlVbNRsX/AgdeXTwyVs1Sb
	 0GCn4T5m1UI0q8EyDLIIBY4ur5tDG12pUMO1ECvexcF+QC1oI1Y3hnT6mkAWIQlsOZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=h4Pn47v6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDC1606A334
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DDC1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=h4Pn47v6
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so3072168c88.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:57:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797868632; cv=none;
        d=google.com; s=arc-20260327;
        b=X/tXJhMx64Zxa/p/LYai4gRWmJr6/gn9O7nQeJGY9tLp9KwfVrR2hHK5YcI1MnCuSY
         g+ld3FITDyqkUqa49zRfNzw9SqkWw5snZ9tNCrQT6Lp/aH/clfQMxxRqBQpT5oJyXjjK
         ocGPu7hCoTq2DgjO+vnRzOdlHjDdS1X7UB0WUDkTi4b9fGtd/7f09Xal1vstSa7rnSb9
         r0Q7S8Xcu/8PzSkoMRD7KttL+nvRiBvKIICoTqdcLiu8I4n1O/nFGEHPkl5ZbYI7SdKI
         /HK/PyXIP2X72Oietr9RDX4oqK3Mqx7ekTXmFuwMgXjqzbIEg2ennGmFdk05Wu4Y9xkh
         VNcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JKr20XrMLGPE/WV/BcpXSc9ecUCRYYDPk0rjpMTxXsw=;
        fh=kjb2CMERhgbDe/3s3IV0OnjGCx18ljQ+K93tDFZiSP8=;
        b=QvBRJjIDHusDq9MMHHJPL2PHThnZ7YnOwCGIyttKBJNlGL5zonBSeCLZsdKdEK2aXO
         RwJp/6sx9KsrAWwYA+t1r3k+WrWszjVyJ/5Caz0i/NyctUqcA6Vk3o1rlOjnnzBVV8Nc
         X6XUvI7pm/SJHeTGJOJo3qeV1P4z+VHxdONAadYnUNzNhxkJIWQT+UlpcCDfkFMX5G55
         EqHH/d12dBeTgOMPui5yOcdSelsNI0WmTLCzlHUUGw4Srk/6UX24QRbz6IQqxLJZFn1l
         bgk52/POGU5S88+l/YILDljgOwCH9EcC2LYQYG/5UtGIYWbKlQwh1h+OyrYqQawl/rPI
         vfZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797868632; x=1798473432; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JKr20XrMLGPE/WV/BcpXSc9ecUCRYYDPk0rjpMTxXsw=;
        b=h4Pn47v6szHYAAkViYy8OCHqGdQYTyWh75985ATmkvNPHKPRIZuIXoY3OAu4smcsEz
         kWb5XFcO2ZRss72WamURV0seePkh0B6xrn1n23X+cMaPBzHMuQsXKO9WivTN0fTLQZXp
         z5KPzD5AWobjGMvW+vus2zu37lly5g/+2Ly+Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868632; x=1798473432;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JKr20XrMLGPE/WV/BcpXSc9ecUCRYYDPk0rjpMTxXsw=;
        b=v28JRK0c3JFapRCy3q4+xBmHm1lAybi8baaJYIuvFlhcfl0OTNK9/fcivXLf/WLiFj
         MKNmMrfOqbQXoBbPyWRABWagv4+T5PA39VkQikoJzvRun4HrqxJom6EaKyImCWLFK400
         HrgJzLqaBTqHf/gbCrpKx8zaDlxtSmpwSzXn5BGkll4QjktLHj9h67zUFgOe4CmFrbGI
         szdA7eJk8C1ceLounV76O3WU0RatS1ohAwzSbrkTKu2PJeaOODT5gZ48n9ZeCwYuarDC
         gFdrkaaeHGD1dF5EjFpB8ApmsIQIXtjVjdMKpu2VZtrhQuCiIdeytp/CYRhbkr0g8Abf
         fSlw==
X-Gm-Message-State: AB4q+uGu8eIyp1f6KbYqYiOF6oqsguJz0K4KdWsMEkwiHl2htCL5ypFn
	FOXKAQANkYvZTXtBy/np0CrEhg29Rp3IMRKD0PiXxYlhphTWNhAa8a3bskkSwbAtuGLpMhLzR9S
	K9nwg32swcw2Gj3sOrApgtaFNKLzvchcSKaYAI0zy0w==
X-Gm-Gg: AZFdTZfDfrL1K4PGZXDtX4gGTpQSjlpBnvchA1UF5BsAdsSsokaA7POMPBYk/FBfpvi
	d/g5kWXj8tdkYIB+if4LuWwamLA0IcMqQmVAELVjRBw66Wj6livwrmXVjlq++PebaPd11PCf32Q
	acApp4aKnLd2QxGTWsvMCHnCBb2wipoAzEpkbfnA8FACYKcNs2JrKqiEUVLv4cZm0sAzhfGCWbt
	LvY3VpfmmoAgkpQ08tGDEjZ6AKjrR34w+DwwC40DzEVh7SC5bbyryz4TOiC6olP/F6Dz/wrq/6h
	+jqr0DwqtLgYA/76cjIpMWG0xED6MJGrJR9g5hC03kT3WQtSubYNEDsnwh1KMz9vP3xoXQrrkAg
	04RDec3l0BTGACFVOOURsQ1Uaki69M2jkMrgWLnbmPMhOmXYNrnz9cXZPDL0blJIOs7M+v0j9pP
	bv3QUYmtbEPB2F+bsO
X-Received: by 2002:a05:701a:cc0c:10b0:1c4:6b9b:82fc with SMTP id
 a92af1059eb24-1c46b9b8842mr4093572c88.32.1797868631720; Mon, 21 Dec 2026
 07:57:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221153550.50992-1-olivier.2.smet@gmail.com>
In-Reply-To: <20261221153550.50992-1-olivier.2.smet@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Tue, 22 Dec 2026 00:57:00 +0900
X-Gm-Features: Aa3M54oRsD2SNAeAgcrTvQu4Hka5hgYK84Q95ZlHEP7_2aDoFLDQFs7zKrTMfNg
Message-ID: <CAFr9PXkBx=Dz=FFP=RMADsA1W1Ppp8tquPqYJNJ2KRG1PDETog@mail.gmail.com>
Subject: Re: [PATCH net] net: 7990: do not wake the TX queue while the ring is full
To: Olivier De Smet <olivier.2.smet@gmail.com>
Cc: netdev@vger.kernel.org, linux-m68k@lists.linux-m68k.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Olivier,

On Tue, 22 Dec 2026 at 00:39, Olivier De Smet <olivier.2.smet@gmail.com> wrote:
> Seen on the MVME147 (GoMvme147 emulator), where a remote shell stalled
> for several seconds, for example while running dmesg over telnet. The
> code is shared by the other 7990 users (hplance). Not tested on real
> hardware.

I will test this on a real MVME147 but I can't remember seeing this
issue. Maybe it's not possible on the real hardware.

> Emulator at https://github.com/OulanB/GoMvme147

I have a working mvme147 machine for QEMU too but it needs a lot of
patches to work.
If you could add emulating multiple mvme147s on the same vme backplane
that would be fun. :)

Cheers,

Daniel
