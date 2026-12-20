Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743331;
	b=08iFYvruONfoZcVnaYxYZocS1yEUadt1SzYSvEBipF3Ye2YQ9mb2qXkujluXPnrhwjzv
	 J9Nz3I5SzNIthfjTke97TXzDnUg/7R4zhcaHSb/j1oH7YJuvSzegQOscz0ov9FluIZxc6
	 ZZUmxk4NcMZk2hvioUtI40ihWU8DcXBTl8a8e7MhF6YXaglQV6/PEsnYLZaklnxQ61peJ
	 9gIhiAlRb4v8/bjCOflXnG6f0Xkeu9PH4lEpN6NnmoSgRbVZ4R+0ZTJXh7PYkAc9atzEF
	 lmwZZxspSvcPl/8jEbc01oN8UkUDChv/wLzQK7hHY6gT1szaNn1JYkcp0WE9VkpFQ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Odd0kLSCJk+tPYwQXc16AFJSEBQ69NzUQ0cf9MiXgKo=;
	b=RK9O1ILbOjJCQuS8tXbJYKe4B4Wx8jfDnHD5YEgBziy5MNGzhuWYpjK/JlRbrBj5Zu7V
	 vQQUmjO8VN2EAOd3i7XNUvGDgIf2ab+8P7/NzfRq5Beh9s6DCHm1/GqT8mD2XS6H2zvCJ
	 3mTVLmkMRwFb6zl7hnf1VEt02rfD4AogqljVUPUrELtDw2IgXgQ3sN9Qp3Ypv6yVWmuY9
	 eqpksjFLndc6HM+CNsh6m0+4Q7jVuV0PNWe8GWMg5oeVTuiMe5fFRA8vqYZ+RLMlxqBXe
	 ppkyW9lSWX/mhXz7J4k7lmULcCr1MVQzbYznhPhAFTzfO4uFLKByGTvS0U/IAdWiqMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvHoUcxq;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437EA606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 05:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 437EA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvHoUcxq
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso1997640e87.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 21:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743329; x=1798348129; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Odd0kLSCJk+tPYwQXc16AFJSEBQ69NzUQ0cf9MiXgKo=;
        b=tvHoUcxqW8VQvIu8Na+lkM7+t403ocZzFnVPf1eIf+pBsiiUjfrr9apQcMnrw0E3IP
         ocW/BUiXMjYrOKznq7T+AyKbEELWRVryE+ZTLDdkx4f3fqgnu99yDwcRAlsEf4Fls53v
         6X0d99MqoPnQXHRBCSPDefN4Edx69xnHaof1sIr5kJBCcqJbHwaSKdUjWpn+WHPKuKDv
         CEegBDVR/M24W7uCCW18qjnN7WVH/UtRxW4yXMT+Hdlf/CF788pWomHK1DiyvjysMHx9
         OgBNw7TzanD8Jcc9daT0dEnXwjNysO8fx4Wj0zTdO3ndmP0anc9+FbSWddcP/uqXzADe
         8FbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743329; x=1798348129;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Odd0kLSCJk+tPYwQXc16AFJSEBQ69NzUQ0cf9MiXgKo=;
        b=hfSVUzAATZXcJvaisBT2T80jnS8Ihm2BE0AgQSM4Se1jn0A8Fe26cJlYM+GOs9MLws
         Fc2x1I6UvzgTC2r3RdXs3x0UZ7ttFnBOJLbDDl8Ty9UvExRhDwzTXqqXNTDLDYgc23xk
         06u7Op06ZrbKqoJ7wI4hr5M2T8UuxnAjQTERyZW0n5iTg66W/gfsZU14gNHaarTS/eEt
         qXXrP2Gaup8iwosvWORX4rI8N0t8NrBea13vC2loSiG1JJaNHrgpCyd+qrds8rL2tpNQ
         +0nKeKwYwVd+4rqv9ivwdxfCZvaNbk4OQpze1l8ctNeTF0uDofRIQPZblEcuiLHpk3GQ
         InbA==
X-Forwarded-Encrypted: i=1; AL+hErHkM7PnTDTJpR0YgXSJnxgftQDflAxuFKdzkMOvoTzCKiZeQ4snHt5uqq+wKrph0CwIBM9pEKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEF0CXROGvRk9DYF62awuNoNOEhPKYdq5aSKf46NAbdQxDImc/C
	7EJvxyeHr6D2fWPInzas92tc8KWR4HSTXJQhHmoMuqSUaZ5XdU8nOLdJ
X-Gm-Gg: AZFdTZevfr/36m7Z/Qh6VcJDhju8L6dQMF5MtujlPtRcCBwlF+WjS/BZp/S5b17FGdG
	h/KfDpVEURE+uo4jZNnPAm61lwH2t5GJ0rvtrnAwJ3nLx9L3Vga+CisAHhxFt5kCvmXVh8dGubX
	8j+dN/vXemfE1ttzBFNCtVxbF4UpRoXIDlbh/C244j8AUq0Bb+XNgrQNAWosGKjyRrB+gEiwvKs
	wCxKhXFw/Yg+W9K56YxYaBYbA4PkGSIQpXgQV2lY4JJp4j46O5ZUlDF+6YUalI714FmGu0trajP
	cospqzCVtt0DZdK4S9bJVYBeuTrfyoy+QeyVrmkbL/cZG9cxNiZoC9VF6a3NqYRXAQHCXV+OeKL
	efgGEjqdqmVmTkykPIb7G1iqf46HhtVHDiyQPCCgGUmNgCLU+fpp72Tuc877sXDmEnKmYsoxNXd
	lp8jAhtvEnKLHhTEa8A9Qepw/eAhNxv4LBSfDlX/6opbwt8ff8N+o8OvIUhZVMXi6mB5noCaDMm
	XLHnC967s/HXuv4p2SNDBx515BiBrk6flaJIRNs3vI1OISDnAORnECc+nuyRzhbUV/pI0xYYbZN
	1Jc1CmVpMDhfiDbKtxo3YNuVDsPYPqpH5aMsFJR80QkErUhc3MIbhNJBi5Kz+RKDZEcjiunyGP9
	0
X-Received: by 2002:a05:6512:10c1:b0:5c5:7880:49f0 with SMTP id 2adb3069b0e04-5c580a53e9fmr527400e87.45.1797743329314;
        Sat, 19 Dec 2026 21:08:49 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e5b69sm699575e87.34.2026.12.19.21.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:08:49 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v16 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
In-Reply-To: <179744727884.3136.18156986134418819983@kernel.org>
References: <20261213-b4-cs7542-ethernet-v16-1-0cf059deb94b@gmail.com>
 <179744727884.3136.18156986134418819983@kernel.org>
Date: Sun, 20 Dec 2026 08:04:54 +0300
Message-ID: <179774309438.12.18076991162549466005@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

> Shouldn't the binding describe the hardware, rather than the subset one
> driver uses today?

Yes. There is no existing upstream DT to preserve here. I've removed
the three-interrupt fallback locally and checked that the schema
rejects the shortened lists. All 14 interrupt lines must be described
even though the driver only requests three.

The reset header comes from the CS7542 global-controls series. I'll
make the dependency explicit and check the example on the intended
base before resubmitting.

The three WoL interrupts alone don't establish that the board can
wake the system. I haven't verified a wake path on Almond+, so I've
left out wakeup-source. The board uses non-coherent DMA without an
IOMMU. I haven't identified additional clock or power-domain inputs
to describe.

Thanks,
Fil
