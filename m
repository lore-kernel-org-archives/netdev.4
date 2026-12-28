Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798463573;
	b=FheRW79qdHaeQ4X7fAEYOsX/d6lUEt6ydktyFLK5tmt+BxZ1AvpCq4SFwwPIawwQ5Zny
	 tK5ARi2HXtViLhYb+4HArnoC1S1gEiPUyYxmObyqScw3uN5yfyk9HhCUSfXBAorB2bQpn
	 ux9XmtHFNO859vcEiuRq4oRdYHiPb2BoAszuFufQblQCaJXkbbqq7nyz1ZIMAHSdX70fm
	 Ym8GWFgk6aOWpwlCaqSYI/JSro9VqdimAma+ro5uwIZ8tE7tJW+rp4mPJHumWrvUuGJ5u
	 caxsQ/veOfwaWAaJ5S1hHxljxbG6POvIeyrEJkM4f9zBCm7O2et/eMH7wr1XGukwTqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=aN+zzvRd1ZGwxjI4EP9gBfSjK9bpkK9PEKcrJYV/4UU=;
	b=gKVcMXhIYgPc/qKsXshcRHtlNh6NTqScOiPt3cOEkx7cD5FYoXl5J/oEjyE5R+n/fPGA
	 DvNW0i9hB24Sth7PRoMgAtWBCCvA4GUctHaTvWHdlaxVqpQRKZh42w0oF+xd2535QhAus
	 x/uUVXc3SFtWta4DkUO+DxaZpQrlD1v+KQa34iZsMm/WxO+IhGlyh42Ydce87WvWx7Mqg
	 C+1qSL02b9XC+WcKZr3QtxC4BbxBLMD3goOBAF4WhKPNGep5kOcouxyfT6I6+zd4FLaeq
	 QFnRbc83dtJAAdqIvlI73u7UDHQUyP7EZ4q81iKuQ2UtdImrHT5Sz3HD5239HO53Mpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBDHNlLR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F58606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 13:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58F58606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBDHNlLR
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c559930c761so658600166b.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 05:12:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798463572; cv=none;
        d=google.com; s=arc-20260327;
        b=CblylqP12fgreQQmFqHLyLZ8+VO9g4K1AAkyrUfpYfp5Az/9nEPicBpfQj45r2bLvl
         ikmwPHwFi7rxDtuqVQWaDpk3TwBpfjyfNBSvHcei111RuHDiCuTztxUfQoMi+qaepnSR
         dcXxOziyI7Zy5dv0NLZOiE6KrnRIXalvu8jGk4U7TpIlxpqoICZHCIcE0JhVw+M6GiOZ
         aKUTuQDj//SF3p1PxpealACYm1V0Ln1rzhKdnfaZJoqw3ljHcSurwUX/Xpt49yNV7eZK
         tsCq49HSYH6o9IiRRt4wVeY6+RvqXJP/mD3O31kzHO+jwOHU80jVAe9lqTcfhYwJaf65
         R4pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aN+zzvRd1ZGwxjI4EP9gBfSjK9bpkK9PEKcrJYV/4UU=;
        fh=nOmxacX91Os+F8THMScO7/gNx8BvyjaJ58hJqK/8Hr4=;
        b=aXeRPNpa3xHlIYJTcSCzUxf/Dqf2OlfGJ2hMpTpmgX8yzuMNoczDOLifV4RV1tF+em
         9KyHUO2vs8Rzz2w+RSmKrkZ57OpjWsA2Uq3XePYS3Ot3dvFfrxErN+y4o9Y4sFXkfn8t
         ciudI+8OQjnydQ+M+xKThSlfkx2S/BS6OIDAtEecPQRXx+ZmC/k28CKSKSF1DrLJELMl
         Ehu+yzkdKH+fvka1AHLfADqVFgujfQo4MzWoaoz3gJ1+GEgJzwIJAqBxlol92eu409YL
         +0y8O84Ai2/nX2oQxQTjpiItnGfmcjjY3FBMbSdINm6O9/0ftTKVHc8+dy2zeLydyPn1
         yIPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798463572; x=1799068372; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aN+zzvRd1ZGwxjI4EP9gBfSjK9bpkK9PEKcrJYV/4UU=;
        b=sBDHNlLRGp2TbBrtYw0Z4jawRt1WDKyJZGC5jxLiIUm0F7rniPOlDw4KovRkCs0n2+
         OkpQU5fxujA28E5+nwSnz4V0Vz7z3Ar9U2vXY0R4SCnY9Lfw+DlkYFk9PFq8hlzNMbNN
         Fyf2UnI1B+VXUaqje7AyVQ/YE91mD2bg95eXPz/oSHBEjGdMWFc+R0yqnD+FDqkHnnRV
         osUBElE5N1VXLL2pvHyUaP+s2F1ilKpsWrQy9F2aWl5fV1BKiaJs5oxLVqxCkdclZoYa
         nFF5Fa7Pd6B2jZ8AlqicxSowtdNLOVi8+kvGRbk4uX5EDA1AelrATEl8mHIz+erlHLkw
         NwuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463572; x=1799068372;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aN+zzvRd1ZGwxjI4EP9gBfSjK9bpkK9PEKcrJYV/4UU=;
        b=PPYelRfxBOK2P40jERI8BV8tPslAcaH2ZWkDM8DbF0OVCDp74FNskdhfNBtPV6AU9i
         cNtTtqYeNWkOU7VdNv6LqKgu2X6E7n5KNCH/P/651G+xbLRBhF8UeBAg16sA1kqQxe2f
         tQ2y/yDIgutW6Z1d8AGSyTcyrWYeC0yiPs6FxGf9im5qDkorxgfHzAkrwzEKWtLq/Hbv
         wVN3ojCb34vfJKL4QwSgYrAjWiZcrNylNaNbyUbUXSkVDpM4dl7rcuuCaFEnuDN3798M
         HQhOdzmN0NbhyKRHJKBH0b5PKzkfXUfgS80NCbW7NKUeKZVnqHEzOOCUKU7pPR+pkB5D
         0E3w==
X-Forwarded-Encrypted: i=1; AL+hErFMR5CkynU2Dvda+NDoZersvdN7AbntLJ0zet/WvNxQwODXgeAqMIMs/+b2yclRvSsAlHprwAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE2W5nWN5URtiBcFowrOSDu0W/UZeaAAvhMFVz9+txcq5NDecw
	avxPRxjbswa5vebu1pcxkC6p8MRDWXomYT45DY6brhkjp9mrv6VvLiI8zni304ON5Ze4sbeBKiu
	TpZbxghJH9EJ8zSsl0CE1NR/CRxlE6n8=
X-Gm-Gg: AZFdTZfWtWfB9d+5s4Rno807uw2X5LlIes6eTe51WV7jbkrhL0owv41/P1QKs5wdUQ2
	KkVT5pQZh5aJjul6G+o2uPVBdqAF4EsA0famEp/vwOLVUlXZus9bJqhFz+yMvvYIkm/0750Lyut
	fnLS5V7R1rr+H2CkS9fzg0d9qGpw9vHBZzyNx2BKR/G/e6TaMvZUW2gAgH+fLucl9nNFRJPioHG
	F20Iq+1joeWRGIIP8A5gWPztRh7XjWVfn/abNOZz+/yzgDnbIiIVrWPDNHySTjGYq7GeF9yikxx
	uIiCuk/oLEKTcDNbb2Fm6lW0HPV0FgidPPiMKbgoMhnvMoPQSPL9oGd1uuXRhYtOPugmKNKLAI2
	q4Zd7v48Br1N1grpw18fy2WLUeOK+doluVLyQWq7U6uyQzwdjDmd+orAFXAF7WZi/zMTemDOMyH
	EMEW82eGjZ3ydoEjg=
X-Received: by 2002:a17:906:7305:b0:c50:6505:624 with SMTP id
 a640c23a62f3a-c59ea93c0cfmr1266329366b.43.1798463571384; Mon, 28 Dec 2026
 05:12:51 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-rtl8366rb-vlan-15plus-fix-v2-1-1d6b03befb11@kernel.org> <20261226225837.1269923-1-kuba@kernel.org>
In-Reply-To: <20261226225837.1269923-1-kuba@kernel.org>
From: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Date: Mon, 28 Dec 2026 10:12:37 -0300
X-Gm-Features: Aa3M54pgY7qCpNB0_7VmUmVuF_Fz6efhDnKvjkgMalN794GHvq0kQuA-hYXbik0
Message-ID: <CAJq09z7+CHQHthk3Dxy+-cxdw4ukgKDL4VSdCNhmg+KLaJaGew@mail.gmail.com>
Subject: Re: [PATCH net-next v2] net: dsa: realtek: rtl8366rb: accept the
 first VID above 15
To: Jakub Kicinski <kuba@kernel.org>
Cc: linusw@kernel.org, alvin.sipraga@analog.com, andrew@lunn.ch, 
	olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, f.fainelli@gmail.com, idosch@nvidia.com, 
	kurt@linutronix.de, vladimir.oltean@nxp.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Low]
> This isn't a bug, but this removes the only reader of
> rb->vlan4k_enabled. Should the field be removed as well?

With that addressed,

Reviewed-by: Luiz Angelo Daros de Luca <luizluca@gmail.com>
