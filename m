Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797851919;
	b=I2JDhzGeLhrbwF4scWJQf5cJnHgffvz8m1/3Asqiu4uFUrdHJ72vpBhf6A8IGy69pHT3
	 OsDD/sNjqJDh2DlcGL8lxWSsV+Xxg3O6xtEDw21NfaA28KcYWVckMxwc/UmPWGWMrggRR
	 0Z4ahf8EcNNdvpLe77HoB583WXf5+/iAaHkdBBY0jifR2xGLwk2fDB+2wRdaC3oj9jAl/
	 JnnPp30ypxWztR1z6256vKBy0Nz3Y21JL9CAK7P8vLl0W8eFOs8z/KTLJ4iTmrbBdtGXW
	 yMcUFPhCrS6ku4q+29NgdhpdV9+FFvDBiHcR4B483DjzmLc7KbbxwfenpSlbY/aaBFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=0tT8oO/h4BAHsIQY+x+60decQDfWAs7INer1ktyfiC8=;
	b=nGk+LhJOH/RklgKLm3H19ydWlyiJ3Jl2B2RJ2KdZ1RWKbmFxyIjUq+ecXWfp+H89Yxks
	 imZqOfiwbi/RAMVntf3lOwmpfvHtTnkCN/0KhlIsrr0xaPL/F7RPzF25iP6Kgfadr17wu
	 aCY8tsA+l1kOivUMG5PFMgv3EWoCBSdqmyobDi9MLilLOIf4xso4NTzNn29T8ttFAGAse
	 9E0W6QPmPGULGLn4mdCCLRuZ6Y5LxhbmlOy4/mN8NlU1hKJC5XVBLKlgKCDD6XwXpN44j
	 NbDLbe/AJlfKuaAtx8TM7QzUVOIfMsZtE5LLHYy3z8frJyMrBzrmznd6xOM89prQ+pA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b="AsytV/oH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC29B606A334
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 11:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC29B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=AsytV/oH
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4f4095a7aso38717767b3.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:18:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797851918; cv=none;
        d=google.com; s=arc-20260327;
        b=Dk1d+ZLi6WJkSWb/MjjCISbeRDw69Jx1kLl8be+Si5Fy+l/DA2m+6FbGPuitOENgvE
         tG3iRjjHvCDhSsPLbKS9sEK9iZ1MCq1cUSxhRbjt2ICxQgsnJosrgSM/+rcTUY+usYss
         bh8QS0BXy+FRX95Vvld3+l4xeNUtaghlHbM++Q5IHOdoH5o4xZjJwmF+ak2poU4Trhtc
         6qVkSJ92HOnrLENOILi9yLYinoDBI6sj4BI/fHgDyajivRdg9bv1W1MJJCIPsI301a0f
         Z4y0ViUFODJSiECMp3mJJSoU4Xs+dsnc3pElMzf6UmNrVEpu+HvqxH+9Ob6YcIxz4A9i
         hlsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=0tT8oO/h4BAHsIQY+x+60decQDfWAs7INer1ktyfiC8=;
        fh=pIaHe8uaQA0+kakIo+tSz40Cdg0DZ0PXZ01BqI/47AM=;
        b=TYMJW4aa1ZXdVtn+4ug3ayVKpOyYBlL/Id6VtRotjGqgsycc3aoW8oSkDm/MkdcVyf
         yagPqXkH7SgRU94c8ki/sl627LwFfFPPNFRqZiekERjpkqPj2fdESw8nrijryMEUs6kz
         qEHaSl/toJHoSSUKT1MBhqIJsvE1NvNLYxP/dIIn5VkwrUjkdlG14oUXXwt6Me/QFFHD
         PCZj30RmOkuw8bEUQ4t7i1TGD8rvRkr4tPTzFTGewJgfytWuuV/s4molFFuqG6HsNloW
         DFtRLEeL7srMj2ViXTZT7eoZsOKitSnwdaOQ6X5QkRyyaY4D9q54Iy6KvNG7aNRu9Sll
         goDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797851918; x=1798456718; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0tT8oO/h4BAHsIQY+x+60decQDfWAs7INer1ktyfiC8=;
        b=AsytV/oHJ8AVlXSC+tE22qRpYpnJ0Ycto32aQGunLkqoxWqSQG7kxmhKBJwaLvHsmS
         XIVB3p25m0mWAilnVdNh9jB9GCicAJdUpQYm9wyM7XfJZgoZjWQFbNR396HnjPBrbvZX
         jDlpOv2j0og4Q3aDRFPnW3n34tepFQUZOXmeQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851918; x=1798456718;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0tT8oO/h4BAHsIQY+x+60decQDfWAs7INer1ktyfiC8=;
        b=rmmzjg3FDV5I+kCzL/ZUc0VzqsfWWof2C2UClvdX7OTBqotcc/VvV9yDN9j1CJ7a9V
         VO/p4HK8z1Dd3aT3wwY9xKF/0vWoNv5vJoWGmF7TMGJVJcnQSMIIR1wjSC8lBHemxC3B
         DTUyHeBNpK5fxirUic1+8EmhGthGIG0NxOLIop5fTI2JqdxSvA4EOkbxtyUfB2FNSmsn
         tASJ8CaPhV1zJKdeqPQQTDNUas3Em6DAuyv8v8zJIZ1+tjBXReZdn3a/QzA0DYQuSm9I
         U0t08VSH4yD9HCqIRAkp5N6kcGiFLMGPXHLYUndY24R+DSlO2PARUXM60oHSdj9TtxjE
         7akw==
X-Gm-Message-State: AB4q+uGfbteUKxbXfbr+jHZP4gFCz5+fNSUidyOewOkIOGlZKIEIXUuI
	LUcP7xrJHxUcT2O+t2J4SWDlV6Gs751j51beBJ6Tcqk4Z0z7DZL3j1uOj/r9YD/eC7IykdOFZ3o
	66fjuAFntvOvnia80Yz3jEjUeSdKiWTUV5xlDl4a7KA==
X-Gm-Gg: AZFdTZdSoJl6qJjFBOlgB4+Lpik3jqPhCYs45/i1uNegS3KbU+yg0K3A0t4HDtkOzut
	yvnweWSB8Bb4e4xsbBPmWyc09s3nxoq+XmVCl4VnbUy4SoWdjyxGKOuY4fiQMdEK2OWzRy4Kr8x
	stZGPEoANDYpJMtMTIknN/cAUseD17Lagerdn9LXKEvDsST1+t39oPqO1B4koGaLEgFhHSR6daz
	p3llJ2AkqT4pU1ZgYZsomThDJeS+Gk9C6YbOj0P7d3HxCIbtGty3h5u+9NKoxok4IYfz6pIXOIE
	WS6uaPiRPj6DtVEiWmTCsdOeTLYKdBmLfxKDjeYa91q1NwYo4Cr0zZcVAg9fMy2zKHg3+MGYkEI
	fC8avcChjYFHdBLZSnhHxv0+csH4uE0DVTV4jgUaodLcj+RG7kmUgKzb9+VDehQThRfVJG0AbhR
	WMdfDhiGGJl7MNwhG1RPGsDHDfpxx8kzseMwj1grRV8uVgWIsnsV3xloqnYTpws4j89KwYc+b7+
	CryEJm0hMddNwiWScI+w2tSza1vMY++RCF/zSQ0KwiYaXaFLvf6zLIbzw==
X-Received: by 2002:a05:690e:d55:b0:680:95b2:887a with SMTP id
 956f58d0204a3-681d9ed4720mr1918213d50.53.1797851917735; Mon, 21 Dec 2026
 03:18:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 03:18:37 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 06:18:27 -0500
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
 Mon, 21 Dec 2026 03:18:01 -0800
In-Reply-To: <179783012988.3147.8266209281648507340@kernel.org>
References: <20261217-tls-peek-rmem-v9-1-26f5a9307f28@certik.com> <179783012988.3147.8266209281648507340@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Mon, 21 Dec 2026 03:18:37 -0800
X-Gm-Features: Aa3M54olTnThLwVLDQWugTSZEBelT_-jhffeHFR8XJQ-f7O1F4ibmX_femv4LVM
Message-ID: <CAFaZ9epgHsAFpx4ABjLny8WjwK6kMbL77_WEwx-uyTHjCCwODQ@mail.gmail.com>
Subject: Re: [PATCH net v9] tls: charge decrypted records held on rx_list to
 the socket
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org, 
	sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, ncardwell@google.com, 
	kuniyu@google.com, vakul.garg@nxp.com, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, matttbe@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 05:15:29 +0000, Sashiko AI review wrote:
> - [Medium] A blocking recv(MSG_PEEK|MSG_WAITALL) on a kTLS socket can now
>   return fewer bytes than requested with no signal, error, EOF, record-...
> - [Medium] The new window-stall exit in tls_rx_rec_wait()
>   (net/tls/tls_sw.c:1173-1179) returns -EAGAIN even on a blocking socket...

Both are right, thanks. v10 only returns a short blocking peek when the
retained plaintext is near sk_rcvbuf, and it asks TCP to reopen an
exhausted window first. A repeated bounded peek now copies its prefix
and then sleeps until new data, a bigger buffer, a timeout or a signal,
so it no longer spins. The bound exit is no longer -EAGAIN, so an async
decrypt error or the decrypted bytes come back first. The two Lows are
fixed as well:

https://lore.kernel.org/r/20261221-tls-peek-rmem-v10-1-8536984c0308@certik.com

pw-bot: cr

Best,
Dickson
