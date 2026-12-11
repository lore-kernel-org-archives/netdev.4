Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005620;
	b=wQRryme2uYCk9BV4aDOGmGJNGYY2PVBoER+PD9NsgbqkTNljKy3Iw3KiO9jOERQdbV9W
	 yXuZ3nl+uQoHLV3JYXb86509FlmBghOotnGY/AvVApPV7m8nQpkrb5ZmQgKKbrzvxBwIN
	 t3FS1+Qi2K6YWSImt5iCS7QF//FIEsfF/2sj6p+xlAotjaETA4eYTdTTg9p9JyBt4/NHv
	 UynFP0LxJV0XjFahESM1r/khe7Puj4nuwlwFag4TUth/6zXH732Qtimq6Do+ShoVO6Je9
	 PHFgavYR656fbRbC6r3/44iWaIBveUn1Q6Htymd0HfcT75VJxo5u1URtP4wbwIr/ihA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RkIyz9jaDvx6OpQNszz7Z9nX2eMi4jUlEHfzfUVOqDw=;
	b=yZRtJoZp4pU4RywSS33iMnTTFJFZ1odaVam91N7PrhZR2s3j2F2H0c3GhS3wnDGXB/lA
	 xvqPZNcMpC/rGTf+FpfTBoRPv+xCtNZqAr2WuWaA+F70YP4R8g3Uf0xxilgkTjomF4W2i
	 hlFiWqh0U4yNdNl1Day2ND3GFFD2bbURLKPpSvcM4H4U3P/qQukB3nWfGqIhp3ODuw6Q6
	 LusmXAfg4EFC51d6fXM4qUCRUOb+1poMgE9QVIml1lxVzIVZfljbRJPMKgU0ALjNwW9Gr
	 /6out8A6BWBAD8uM/QU0NM3jD/1X75A0hc1LYqRAi8UZAPRR8Ld88s692W4/goXpMvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQnFVlyA;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26ECE606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26ECE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQnFVlyA
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso551031f8f.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005618; x=1797610418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RkIyz9jaDvx6OpQNszz7Z9nX2eMi4jUlEHfzfUVOqDw=;
        b=CQnFVlyAwQYTEMP4NV3j2ookxI03iWZUDASqZc6QJwrVUbnDxNoBmxPsPTC8ZHgBSq
         eT534EeHipA3KxzkOF2k9KyT2yGBkGQSoyQXDpvtdA1SvS5m9QjTAEFiKjCWbFd2qD57
         LTK2Q5dEYdBBuiuNjLRhLkbhHwioBbnrhuE8MGby2SZ/Ku8Q1MayU3sG1+5liepEzxKd
         nUKr8YSkuyQqgjC0wXWLllIhOzaj5JPbaO+uoKRPrg0n8tJUpzNH5hUfTjnNg+wK4d40
         ePvRTlTM1lAte8CSrJRoMd2YfNtZougNnITtlPJwIYgrOsIGJFQmQ0Zih7nL/HkLTtD8
         lXeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005618; x=1797610418;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RkIyz9jaDvx6OpQNszz7Z9nX2eMi4jUlEHfzfUVOqDw=;
        b=SmR8Fa7AFApopBT4IZtTftDzojrXMnS5p9hertNBvgiG5m1ZfUjcthg250/fpZF2kd
         S00v5h7NgYQrH4yTjhVBZPsJPI/eAmFG4vHQjKUHx/xgJsZx5NgR+56kq2s8TyJS1XHt
         E72bS6Nb4FCa/wK+DnV8s8f8Cb6yAJO34OTtPpAHm9fSEjRcv0X56aQNtmnRZRNt0ZB1
         XYS1bt/r0zz68Au0mm7+80tkh58DV85CoexjTadEiTunP1UJAEDcWfSO381zB2ThbnwZ
         YNIOxkUJe8QxqHaYEpnA7WDdpap1fkCmXJ2wgfYYRQ29780f2KyO5+EZT660O8+fKys6
         Cyeg==
X-Gm-Message-State: AB4q+uEth3+IYKtls3xprupAH2SlksSiaXCrSSJy30kNVotnEeV6X2w1
	Iki0Lan4VpA4D0mHH5gEwQ+pC8xQxsLoJhA33NMzdD2SyE4IzseS3nP+8XAk4dLz
X-Gm-Gg: AZFdTZe5g3D1MDH9nzojB77LmumOaBjwJcYU8ewIOdUh9re60tgXPGkUknEHtkDIRdj
	YOR1wHXSuKqPPSl/lB2Ioo5J+Y/BeA36q0WWJpFICY2ORnKoG9nHfm3HUgFNdWUkoMXZ6HTESpw
	sX+jW4R9VB7MQFHdSSid9sUkJRcDAGSrvW77i+TlreJjRV5T9fLr6dH6mxshY5BXpKqVGSgAFCu
	IERDjzl00v+An+9CzwvqVpZxHhXUximDbl2jE92SVCCarZYBJcMOlF7lu6ucWLp9DjArFdMiKR/
	awRbrod27o57hWrA6ApJ9HsMLfQdKrYsMTNPnmcAdPbLRSZxW4C9XCgt+02CfKVsI6jb5x8HnXx
	M8kp6fLv1u5TL5dWZ+INwo0s/Tm1nMSagkK5ADfDuPz8n1M7ZoPDjF74tbFrM5syJu6mrQLL03t
	3SRHFF+tDgqdpsMau0RmtOj9yIh7MJXhsQxtL/xDFReGtwSuMBmNwy1vgj4wbagdjSsOmeviAND
	CE2bPr5T4xikR/WiizIc6IpoGQUUmc3v9ZLI6CsqRiPXhTZ2itKnZ5es/bozJnB9+TdfqHfoDi6
	TiVDl8TXza+KIgvvDnpueFsJkmxO9OEZZHcjCqtm5jsEkvWrvy1C41+NH/8Cn9ipow==
X-Received: by 2002:a5d:6f1d:0:b0:48c:585b:8825 with SMTP id ffacd0b85a97d-4e39aa5f93bmr4594348f8f.18.1797005618389;
        Fri, 11 Dec 2026 08:13:38 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3423487d0sm6083184f8f.34.2026.12.11.08.13.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:13:38 -0800 (PST)
Date: Fri, 11 Dec 2026 16:13:36 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Martin Belanger <martin.nvme.dev@gmail.com>
Cc: netdev@vger.kernel.org
Subject: Re: [PATCH RFC net-next 1/4] tls: move the key install out of
 do_tls_setsockopt_conf()
Message-ID: <20261211161336.784adbdb@pumpkin>
In-Reply-To: <b8615862-4ffc-4cd8-927f-caacfa661183@gmail.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
	<20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
	<20261211151259.0f86d8da@pumpkin>
	<b8615862-4ffc-4cd8-927f-caacfa661183@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 10:28:07 -0500
Martin Belanger <martin.nvme.dev@gmail.com> wrote:

> On 12/11/26 10:12, David Laight wrote:
> > On Thu, 10 Dec 2026 14:11:28 -0500
> > Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org> wrote:
> > 
> > Can you loop at this? (a bit higher up the same function)
> > It seems to be an unbounded copy into kernel memory.
> > 
> > 	rc = copy_from_sockptr_offset((u8 *)crypto_ctx + sizeof(*crypto_info),
> > 				      optval, sizeof(*crypto_info),
> > 				      optlen - sizeof(*crypto_info));
> > 
> > David  
> 
> The copy is bounded. Just before it:
> 
>         if (optlen != cipher_desc->crypto_info) {
>                 rc = -EINVAL;
>                 goto err_crypto_info;
>         }
> 
> cipher_desc->crypto_info is the sizeof() of the cipher's
> struct tls12_crypto_info_* (CIPHER_DESC() in tls_main.c). Each of
> these structs is a member of union tls_crypto_context, so the copy
> stays inside crypto_ctx. The check came with commit 5f309ade49c7
> ("tls: get crypto_info size from tls_cipher_desc in
> do_tls_setsockopt_conf"). This patch does not change that code.

I should have checked again.
I only saw the:
	if (sockptr_is_null(optval) || (optlen < sizeof(*crypto_info)))
check at the top.

So no need to panic :-)

David

> 
> Martin

