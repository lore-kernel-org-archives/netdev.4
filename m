Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796501864;
	b=0ngw4IdzahldjmqeSJVnEcKmT0lGXyJz4IGWlulFb2pGgQHC0l4oXv5+98DSNinpLpbc
	 5Lot+keuiW4L0yIhnpKqp0WLMhKjwu01Q80DpguL776xnZSHvH7iGD8lWUQPnWo19w95X
	 1UcMM8Q/8UQGXkmDZ4PfZ2CmCF/zp0gjR1MM/6izMwvc5RiAxry75yJc7laqQUw7Kalzo
	 KxYtrxx4wbRkuYDGmTjymOk5KUt0tecsUuD1KVNVDyhj2+JiTriwlL0H0SGMSdmg82WgO
	 KOOfyF4FjMOgi3J8pMxGq96LdmSkoATZ9AYSOu5JtVskUN3pISUh0Y5zXMts1PjouLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=YzpgHPFhnbCs4X5mqkwj8OJuB3YKkRRmErcOpmoSguo=;
	b=MN/C5cklyFOPsU+JD1XPR5ZtM2QFFzccCO0I89WdRhAcLmgaz3G+o6jplzlytTHSUiTI
	 EYC/iCTOXXfj7DWfIh6haf6H8QwhtTqhDudOmDTz9afwfyinUCgXWECFPD/xcku/LS28J
	 uKSv0Kk8cJnCP8AybHnPsP9YD/xCUXSbgmn/w7I2u8EHFbdW26qMHNvV7tM3kbzI2KjUC
	 tdYrffMkNVnGhH7CG8fc36G3yaSHEOobjRTrtkIKONnP48hRgzlh4tEPGlsX/IZ8OQlEj
	 wCTpZ0UaWQxjj74KBrJcTNaMLroIVrxLfItqJPZ/ZIrOouFEhUrAY9A6yfs/m+YXnjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=Irin9hUQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04093606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 20:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04093606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=Irin9hUQ
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-863fb92df84so851279a34.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 12:17:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796501863; cv=none;
        d=google.com; s=arc-20260327;
        b=eERQgKNJaQtXX62/BAfBVfwvHbtWd01TeyxmFZaKT/omhQ7k4bft1uIQ19Cb6PDLH/
         O+oNWedXbShaqTPkT4H0b5HjDyTZLZvVvL7Baqszzesl4ZylWt9AGbvoj4bietQVAndR
         Ne8DuHcqy/EYEv5iYG0MpbENXw16QSmB14bqFP9vKtJuJFwjFrkap7MsOotdnqcpQy9h
         alRn0sTy7AkKTi55mQ1qFD4sohJq4SHUuIGEjfpGf6b/obdsfB8N12KkOG+quPFU1OIy
         macOWCsEq/ft7RgYiz8borkc0rS/kPwsb6BePgIEphzKxbnBumax+JzF7oMOIUprqFOF
         G6Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=YzpgHPFhnbCs4X5mqkwj8OJuB3YKkRRmErcOpmoSguo=;
        fh=5gWR+3u3Jel2pBsH7JkDNa+ijN5dV7QQs20NQpKDM+o=;
        b=qdmoId/PQCHXFJ6WUixcMn3ogTLOePl/yXnMTS3LMPNspFTBZ3qQ1A/HyH07CvacmK
         iGA6z9J+jN0HaatT9sq2Z75BldUSPHa317q9rSSnameDnXLuxA0erzQX8uQ0A5Tc9gpW
         FWEaH7OYdrHQ3ltWc2ixzDFgQKCya844x6/rlfs7urMPfayW8TX4uwSZLpaa70KwSmQ+
         bqmLt2+I6vy8us5eozaKTTOB6bU1uFyaKar4Zr68jA+FIKJ6CcGl/ZKzHZHnZREUoOfw
         ARmuvLN46Ml+JFAyzA/DC9ZL8gvaIzcM6JrjOsGwRW9lh31kSScos0zNmIgNRO57FhnN
         8Sig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796501863; x=1797106663; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YzpgHPFhnbCs4X5mqkwj8OJuB3YKkRRmErcOpmoSguo=;
        b=Irin9hUQl4I4HrveFF2pdk/v2R15h8DX2USDoBOsULQV2dPEtvBMQVB+fcsq7oFaOr
         xFMA26Jz8bgDhZR1fqgoHcbvqXWjlI66NYDihCyTWto9YglHchGQtCuf5x7AFbNJeImw
         9uzbpIYbsPE5r5zo5s35YDepdtfEf4W297KU/iWfU1j1CawyWnIqZOGIJO8vyN7IOLMk
         HxW8OnxqatX/8qNTo8ngjfkEoB2I3mhJRuIYKCoy1xtdevZ5SfJUPjRjN6gSfS5+TPax
         SjqFufPJTe57d/9BomkaNLjGs2k8naKXfUySWCoyRef4qtUCLGkwvF4cgffRxQUqAWyo
         EpGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796501863; x=1797106663;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YzpgHPFhnbCs4X5mqkwj8OJuB3YKkRRmErcOpmoSguo=;
        b=Kc7TCtTNYYYr/IhhhxAfs4dKDxp0WJhsMkGYcSZAs9UYt4sogE3BCGH40qwifqxvWh
         6rQzhgMdChqUAyeq5CjfV+ZK0jllSKAF1MTliAH37HS5KMKJ12u9Ej0G0bD8rPdBHzHh
         OH/3QE1yT5iyNkoK/kMl9m8HO5Ppb+1RjRMIE42wXhWafiDTtqR64IhrrtmYTw9IvaeB
         S4IyFBmNFsqnYN3vxcyclpTydzRDLiM1VnfV6b7haSrBZlgtblfjAkhQQrGdVAVGwBGq
         yDsL+H6BiPV6BvNvjVOs/q6wRqy9DINBXgWy7Vt6ZrUrH9kSCGlzG8Ls0IZ+sRISr4ux
         fiNw==
X-Forwarded-Encrypted: i=1; AL+hErFyIuUNt9Ff5HcWwsZoauZZAzcNPkPYVC9MaEKC5blaBFcFTZxAdFI8oV/9LOpORzXxyvWBOVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NzNaEx1Z4QxOYqN6HsAc+/ZTHyvudCgB7ZNEZy5c/X2zzFUFO
	x0p1yvOeE+9rLEdXMevo+JA+2YHtWurFWtVMuQOPMieFuYe5FvLanIDhPTYJtLxPg+uTZdqb9o+
	HQAeWgWjV1krcr/rvkIS4vlwYh0EGAaxX80UeMZmSZq8=
X-Gm-Gg: AZFdTZcSWJ1FAfYFbZbFrYTByKgLTjbwTptmoK0tBwLdZwiBzZAVw1M3d5zpH35FY+L
	W2JaijsRTBztovaVTezjRm0xKzGenZtghkW54rKIJTUENgpLpdOq+n7JztKs5tV9ic3DNReTrX9
	D5Zty6sXAXQSZfUF4G/GIcbvgoVAo+SjqKLbdkr/odZyTlBhXzXIfoEXavPGzBeizqlXUpg0rpI
	63/n1+BYhJv9Z9UoCPqt8XSUbNTo+Zdr1mkeKTucB2WMpmcqWa9j2AQEx33R/nafQakHwXntwF7
	Ha7ApuwALrKVc8GlNKDbtwVaN+8UtB+ngW5rBptdonqQIn41ykcH99aottpmWfIcmBr4lLuF1YR
	QSy/0ZN7BSanOvdTUC1Ay3H18H+Tq/h5oRlQWQrtVuZIQZ6+WzO94B2i2FNhiMfGzfA6v7eCEYU
	tsdFsLxZIE+/T8ebjDYoG14PZXZyeoGyNTJdiDvyKT+/TiMzTKFIYE
X-Received: by 2002:a05:6820:169e:b0:71b:bfdb:92e8 with SMTP id
 006d021491bc7-71bf207195dmr4623001eaf.20.1796501862890; Sat, 05 Dec 2026
 12:17:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 5 Dec 2026 12:17:42 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 5 Dec 2026 12:16:00 -0800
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
 Sat, 5 Dec 2026 12:15:53 -0800
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
In-Reply-To: <179648865425.3146.7234122413294045831@kernel.org>
References: <CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com>
 <179648865425.3146.7234122413294045831@kernel.org>
Date: Sat, 5 Dec 2026 12:17:42 -0800
X-Gm-Features: Aa3M54rUi-bBl1E60k1rkSAeF9Amg1EResYOg-eWDmBHse4fWwmxlc3rji1kTDQ
Message-ID: <CAN2NGG6mpeJrOi3ZE3KTtR0dwecUAw0O6kKAbYiDnCz_EpDc0Q@mail.gmail.com>
Subject: Re: [PATCH net] vsock: avoid narrowing the receive queue length to int
To: netdev-bot+sashiko@kernel.org
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	arseny.krasnov@kaspersky.com
Content-Type: text/plain; charset="UTF-8"

> Would a similar clamp fit the SIOCINQ case?

Good catch. Yes, SIOCINQ writes the byte count to an int, so clamping to
INT_MAX makes sense there. Agreed that it belongs in a separate patch.
