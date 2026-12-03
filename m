Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310863;
	b=G0NbYAJ+Ma70nP0BH5WwwvsdfRr7PqMXxafZh5GSja+crDiCUuVr9l4Av4PfZu7MB+WT
	 0uO85BZRrKTJ2HqGkHNO3+eDVKqa8fXZaTEipPYUFIuMj6uLe7y8TrUs3xtFMXXxon6mZ
	 UxJtBYmwDrT/WHnNd6vOVJ9ut02u/pzRjIwdrX29aN4xmAVoW5TqlJaz/9spyHptBo24l
	 3nNsBAtntMDW8E/FiyIixsvKMQhLZsGwjac3cfOLCU3w10YCQ3jzqtjOzxqn47Y2x3P2n
	 j3xyAg6OWadTWiRkFQJf20BMEnFQTDg3ljBI3quGl0MwVNPvv/zmuXcCW9T5w2jhL9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3KiuBeIMFJi+jsvOFtDEOCYDLr+2GbmcU8WiIMu9i2A=;
	b=bftE/X7GEDCHmTSYqJ1g2Iabb0Vs5Mx+yq3fDjnD4oQ7bNrF7hykg/NiRekbY3wkf5+h
	 ualkaA+Ptv/rUxmNV1dctrAxJtudPh9+r8m/1uG0kA8A+Jv+A0Sy/T7n7srHs87AE13AJ
	 PYmUF6jlCaYRnIu8xPh8YmQ1ef786jE9nWKLFHaK/iD6c+sbvM9Mwm0Ltel/LpwmzTq7u
	 YLXdB1QR41NFW9lePdqwBbiordTivjrs8G0SKRwJ87ZuTlU5GXBVMz+YBR4E99HVzdYPu
	 6wlRCi5e/aYEQ4Ba6R0aaeaXlJkwufsMDtiF11F1nK6AtYlATmVz8dLjmox16P4Ztmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwDqWUFZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1D0606A682
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 15:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1D0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwDqWUFZ
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cde84cb8803so4595780a12.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 07:14:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310863; cv=none;
        d=google.com; s=arc-20260327;
        b=ln8xWE13UU/zWx2GSL5THimfng4mP8igngH0ID407/rnL4RdwQH7FPGI2Mv51sMwbt
         yvN0ThH7hZIalU6UUcZaGAqhZhO7NJCCHpdPYZWbk9FNU9qCWBPBFrGLLnxu62bRHaLR
         TqM1Jst6HRNjJ7mlJiPH3JwXFjLpaAHASwZTNvw4c2qX113VB0iA6aD6/5seMQA/0wUJ
         9krpDlYyn6rn1ew4UasL5iirliDyYE86/Xdua8d4hWdirEcifAqhrVxtqZ8NUnyHX7Oj
         CLL6MyKF13AX1PZadLdVNvKr0BwutTy/Cz0xmNuUFTg707sUkatD4Bt7a2S9nbPRvsf8
         s7sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3KiuBeIMFJi+jsvOFtDEOCYDLr+2GbmcU8WiIMu9i2A=;
        fh=h2oWKMIjKchcQBjzgtvB07lVFP+OHuBvAsc22fuUWSg=;
        b=Wk5H/eGa+b78xZn357YRXqBNnlvMknpUVyPW4TtBPwDXaLVdWeBm2GyA5t0BvezTVV
         UQno3H7wuAOUz42AfHVQxPLT1ar7nhfsm5cpSey/zzvOCHK/CWLsaYkojdD8hmzXN2ix
         /goQ3TA+q4gpbYDeYCTtIhfVCnigFDQpJG6tQk6GDli6+9xo7jaKGKWac+QVPgJDFK5s
         57eyEn2RvufcsJboZlv/Ft5xEX7DPquunN/ciurSYuX3VSX8mWMOostST7j/M28X2w+u
         z2tN2t+8OiVZz3Tf0v6SC0MYhzBVECLcbNk1/e5Okv+SMun1trE5LV/Iho/tsSypP3W4
         aUQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310863; x=1796915663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3KiuBeIMFJi+jsvOFtDEOCYDLr+2GbmcU8WiIMu9i2A=;
        b=pwDqWUFZptzNjoPTkUUk/5JzCmXs4pcXSaKTJEKCdCOqE4ivWArAg/s8qnXXmjtQ6x
         JEUmwUBToVqzh48Auj1NgdS5EHFHakleILoQfEQ9bLC8hPqYH3qB0t0qUvN4W3BSdOby
         nD/BL+L3oZzEt6ojEH/hg8H8wydIiKuGR4g3QLGX7btZd+3YXNW50gpKZteS6OKyuxbL
         ZaNuqffEz6Ujvxhz7ORa5M030ccEe+qHE8146s4c9BZJLNnAaICmnyChUYIGTsJGBD9p
         kL2EKmzKcwnRJ6CRyiVYGjsKrNGGR8GZVROjmmnRFQwzICy6XBUcP2VAC+w0erMAgOBT
         3ppA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310863; x=1796915663;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3KiuBeIMFJi+jsvOFtDEOCYDLr+2GbmcU8WiIMu9i2A=;
        b=s0dYYIvRopAPt9CMDluJsQxUFxE4cLfBqWcMZM6U2e4XdNGupE/FVJV0lh6Xv8owm3
         iXxvEIt/AmFjReM0pXNMAIyd9VRhRzFkzfPnOZ6RKfQ5rbQbDwU+O2O4VG9YvV4vPomq
         3FQKwKHFcXv0NRCho6GCL5WAchyKXVNIVu9zyOIUE33LFfCiLoQbJ9Fi6FjXy4WaCRG5
         6Qpf93cPEKKXK37hXbvafnxE6wzVvxyI+vG7w7SqJtiBfYCIOMHEqggbGuzlRmkja4MV
         gkfWuD1dpXRJeGa9nsMlR4x+//cEnp6FuZvmQwxF4ZKeLrcX6zwxfJLR3kJcWvnkkKWb
         V73Q==
X-Forwarded-Encrypted: i=1; AL+hErGygY4oUCBWxM6t+v9zxx1+tIbn4YAVuQaAu4/eyaaxW7CKK+SiF9IAMbVHjDEgJgmUCy0ry4s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3eQ9fYc+qfcSi62kWkt316EXtTcfpUepc0QwPcT83xhsHSeOf
	3T+A5bPcTxk77fO89Fa66aCMCA4UlNv7rmdekEtfSPOIiHb9GWPbnq9O381UXcoTasKENmiC07T
	SdPUdH2C5VHSfXoHE6e80UgN3GuqcSg==
X-Gm-Gg: AZFdTZcWnuADkX+C1aM4Ppv+2LMURbVyS7bq68jze0m96KyBfms4bHlt1oz7+K11cMy
	kD3BQxW7QP6uIItKGmRg87Mlr06pNDujDkiYj65iGCQZoUp8X9Atq1E2zodVGAGSpvgfsnXBDRT
	/dthVvERlKZyFvy8WMvKH/DXBb5LJUAMRked4GXer0EOzqz+JK6Vq/yHkVLIP8UBHr6QCqB2cui
	APfioLHs4ITW9QE7xWtKCBcaxzhCaB4fsZt/qt81WlFhlTaAfofrcy5GXZokRHc6gdgUaP9Epj9
	VmcYP2IH2hOZhEyF0EtbvlcL5i4GCmDFV3v39JUOeBKQ1GLWw7Itxm1zNuuua/S47xDplUneboi
	2TV0EIhPyXuL/mQCwMdhR+GZKHr77TZvsV7X9
X-Received: by 2002:a17:90b:17cd:b0:3b0:99f8:eba8 with SMTP id
 98e67ed59e1d1-3b41c97c45emr45948373a91.66.1796310862650; Thu, 03 Dec 2026
 07:14:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112-m52xq-nfc-netdev-v3-0-725a61ce4148@gmail.com>
 <20261112-m52xq-nfc-netdev-v3-2-725a61ce4148@gmail.com> <5b31dcc8-8fc4-40ad-8c09-aad8d77965f0@ixit.cz>
 <CAARotke1QDxr1XAHZhDBtq8nSqXzrbZk8pmdyy7ceK9ObBHNWw@mail.gmail.com>
In-Reply-To: <CAARotke1QDxr1XAHZhDBtq8nSqXzrbZk8pmdyy7ceK9ObBHNWw@mail.gmail.com>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 3 Dec 2026 17:14:10 +0200
X-Gm-Features: Aa3M54o_yBOpLPyDaSYlr0cIN0k9s0y18TjSwopV9y9A-cWOCLVJ-o2AW53yYjM
Message-ID: <CAARotkfmv3=4BtFCmXS+gDxv11ikFJUo3y-gE3Tviu7GzEa6Rg@mail.gmail.com>
Subject: Re: [PATCH net-next v3 2/2] nfc: s3fwrn5: i2c: Enable the pvdd supply
To: David Heidelberg <david@ixit.cz>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

a gentle ping on this one. Is keeping only the optional pvdd-supply for now
acceptable to you, or would you like me to change something in a v4?

Thanks,
Asdlerto

On Sat, Nov 14, 2026 at 9:03=E2=80=AFPM Asdlerto Korry <korryasdlerto@gmail=
.com> wrote:
>
> Hi David,
>
> thanks for looking into this and for the schematics pointer.
>
> I don't have schematics for the Galaxy M52 5G, so I can only go by the
> vendor kernel's device tree. Its NFC node describes a single switchable
> supply: PVDD, a GPIO-controlled fixed regulator that the vendor driver
> turns on before enabling the chip. None of VBAT, AVDD, DVDD, PLLVDD or
> TVDD are referenced or controlled there, so on this board they are
> presumably fed from always-on rails that the OS never touches.
>
> With only pvdd-supply wired up, the chip probes and reads tags fine on
> the M52.
>
> I'd rather not add bindings for supplies I can't verify on real
> hardware and that no board would use yet. If a board turns up where
> e.g. AVDD/DVDD are switchable, they could be added then as further
> optional supplies next to pvdd-supply.
>
> Does that sound OK to you?
>
> Thanks,
> Asdlerto
