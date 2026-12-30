Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624952;
	b=fyeuNdO3EBsUBdaag+V19jP7GbY97UpC7zzQSFwxQZ5mH1ooNbRsDs1EY4x6Ykma7ota
	 zzjcbnqlCnIiDjqxlBrQHlHFPFrXMDLAcXbfYdiWUkIpNozAy7BAhM2CM9XxS93TQNc/s
	 0Guh50gTPd2wvtXG3tfL0m7qDXqnNrT0Py6xaJKv9phuUUb4HoFuHSqjJbTJHpySs0sAs
	 +lPLXgDmd8k0shmONDGp76DmPyDogVh8deoBh14sKAFMBIjuSPdmZK3yWvSwAdePdqPP8
	 3qUWNHyNTjzwtHroUjSLZ6FWPHfkhaETKQGy4FMHyd+NUm3MbFVm1f7MMyR8RiGPDaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YiwY39cXkQ8TCxy2UO+LN3GIml4UVqX8JZlBeYNKUcI=;
	b=t8msG9qh0nt82Qmx++rNja9ILDM7Q7OeiqEuPFMtuND2Gt9oXZ4KkSa7Q/C4ZO6ckdYu
	 AfUeL/bfApeRszIVsnhc/SdcAF1olvJDgkf28X3hPNawcdAVYdVFteR1chMXM2UQ9IiDd
	 L7jYQucUMiYtu185vwEOCACNNTZ+4K8xVZfjyFfMp02SQeFVRsVo1sCWk5hOEjhyT3/x0
	 cs6rnEy2U4AmRFa8z2Pp4UcAm8klx5uc5jXUVaVey57gWVXKoEnVmSGSozTeWPZS7M279
	 2fMAochdL4oB8V1XFN5aElZFXv5zVwViOgloJEkWA2+JM2Cu+omaoDPdLn5O+54AgHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CIkEFIea;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDAB2606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 10:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDAB2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CIkEFIea
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so62960105e9.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798624950; x=1799229750; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YiwY39cXkQ8TCxy2UO+LN3GIml4UVqX8JZlBeYNKUcI=;
        b=CIkEFIean6JGXs7TzzGgt9/2fFi+B4smCTtR130lHYGnzP0wBOG+lIuNxr5h3DPuDg
         qtOxajtJcOdTKJHYGsW7o0xDF5PYvx76XYsVQUNuktykq66RAj2198lkPM5jXDpo0Avd
         NJzLJOeoJFAmmuQVt/h4Rj9IwfK0p3XX+uC8dNycKMnkYWA7mVWDt+ct+c350IlP81nj
         8BE0gUkKP5N8YLf+LWmiJjHGOgV6Q3K6NcXRGsA//75j0t8l6qLUiiEiLC4f88RmPrz5
         6dSuDVDb3h0wz6TSVRgV6q+05bzwAAv+mlDA8paLtey/ckGgqB5lCqm4zQ6gz5Soh0R4
         aB2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624950; x=1799229750;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YiwY39cXkQ8TCxy2UO+LN3GIml4UVqX8JZlBeYNKUcI=;
        b=KBP1tXCOnQoI97x2KA5R6Z1PU7SJ5JIYgXOSJu9aahRIRqno+V8qX4JiQDnC6l7hDA
         5DnU/G/o0XrrdmdS8ioPy6BC9whRgX2KQqCA1MP6J4JxrHNVqVUQX9jWC58X3GlGPqog
         rX3lsP0tq+O5UnNvvZR4yqQ4KZvIWUTDRDEtU2QuIj9BDF2YPLl1fxvH6w5DPRoz96Y9
         UtY6x0gn9FnjBEYaSdbhO04TjkggAOARSsWuZW0M6TXwPCYOVhUhtd9xW6Yi5FjGocX6
         f+oyWllYDLF41gRMH022HhfSeGYUbyOm/mhp+yEELMW+OwcpN6hq1p1LLoCigArm/mzC
         I4yQ==
X-Forwarded-Encrypted: i=1; AL+hErE1z2q7pVPkkc+OZax1yqQVTpylfp4Gf7ETWO1MAUjdwN+OcfBTLioMoJ6H43FvY7LwvLlYVbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHCh3kXyP348A1jSvNCzH4847/DN4g4qQVFGdMkpHGzNq8QQxn
	EUJSewkE7cbzA1QSF92v8XT/oPbcsmDPiO3eVoX4b+fmXbv4qAEBKykht8xYpyJFjHA=
X-Gm-Gg: AZFdTZf0Oi6DtyfFiwoDaJYFSeV6x/KU7VZZ5HWU8n2Rt3N+XZ5UDdoHPr9Gjl5REJg
	PrSptJaTe2JVfh5T2b3xYLQ01JAr5CA3Fs0U3t9ukgezPkMkXCOif/l+0cUHAn5+fljpbeol3vx
	fOpo6BD9PDcOYJQfw9jdNu8by7VN7bwftAzXAEsHQywzzVWV4TMxbc2nPf2GoPby4YjpChOAw5+
	1wxCi2EwVw27x5aRQ/bkVtPyTwzyQqjtC1AY/APS0DZkky9xPrdkT7lWP3yaIPMXkKEZ0l9S3Yd
	OGbchZe2JyWafrgDw+4CPXUIDW5+jBTHOKfjDLlsTG0aKmg3yWtM8/lnuocRTOy1USSokPXj2um
	MaeLWpqNLW7Rw/BrZtd6kmYAtkHcGGjT3xu7sA/GlbmRFiryxzCeOiCtTjR7ERRj+AbUcKek18n
	4zcTMaY4vIZC76V5Y0SR6aEQ29YDmC0fPZTDouu8C54NR2ixK6EaTawcnKZq1UF65kfnF2Yzvff
	3kx9yvHcLvEYoMCZM/jtMrNY2Ks4dQbwf0rnxCGzZp0AlYQax02uOOHV/zxI/+2KZ/Y+7aUxH9p
	DbXPCwUboNR+gD9TXIzV6xVkrWpBhcY7NA6tX4PHPct2RXAD5oGPknIVn7HuLxeA4A50Qg7G7Cr
	eT0Fv5lJu72nhnHA=
X-Received: by 2002:a05:600c:4688:b0:4bd:b775:74f7 with SMTP id 5b1f17b1804b1-4bdcf8b94ecmr420373635e9.5.1798624950412;
        Wed, 30 Dec 2026 02:02:30 -0800 (PST)
Received: from ?IPV6:2001:a61:13d0:5801:c7a:d8f8:a0f5:f179? ([2001:a61:13d0:5801:c7a:d8f8:a0f5:f179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm534857915e9.10.2026.12.30.02.02.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 02:02:30 -0800 (PST)
Message-ID: <97d0ffe6-a9b1-4e1d-9428-2ab5d4aebc4c@suse.com>
Date: Wed, 30 Dec 2026 11:02:27 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3 2/3] net: usb: usbnet: preserve EVENT_UNPLUG across
 usbnet_stop()
To: Yaohan Li <shunsheng1218@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Simon Schippers <simon.schippers@tu-dortmund.de>, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222084816.1993819-1-shunsheng1218@gmail.com>
 <20261222084816.1993819-3-shunsheng1218@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261222084816.1993819-3-shunsheng1218@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 22.12.26 09:48, Yaohan Li wrote:

> In addition, usbnet_open() does not reject opens once EVENT_UNPLUG is set,
> usbnet_start_xmit() does not check usbnet_going_away() under dev->txq.lock
> before submitting or anchoring a TX URB, intr_complete() does not check
> usbnet_going_away() before invoking ->status() or resubmitting
> dev->interrupt, and error-throttling in rx_complete()/tx_complete() (as
> well as the rx_submit() error-retry branch) can arm dev->delay or queue
> bh_work while the interface is closing or unplugging.
Hi,

thank you for checking this.
usbnet is written under the assumption that unregister_netdev()
would make further calls to open() impossible.

I am sorry, but is this assumption wrong, or are we talking
only about drivers like acq111?
I am afraid that is a basic distinction we have to be clear
about and also mention in the commit log.

	Regards
		Oliver

