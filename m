Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796910820;
	b=HZETvR80JsCCTOun6AD+UkxxTFia9QHg5N38oHl9Mz89JAmPYnWakGillDUmCqrJ/pEM
	 8NOpzB9ihEYdrdAWLu+7vys/P8PkyFqEXDgf+weyIHVw8gHOtxDI9Wpp5YHJRL/KLh1zY
	 O/yNYfB7meC+x+9f0ttP7ULAvIMAnAw6BiOl64iaavwLcbZg1+p9RBJq1YqcbqRwtEbDs
	 PwBU52ETXIHn8aocUwnr/EX3f435fatWQ4IEI+wx58SZQ7c+LEkkxJtkE6fJ1Qps3mKAT
	 FB2AOU5mn5P0k0V57W9NN9ER5Gswo5kQMGr6CZ7ySKdDhW2CKQDSdIMuwFuBewWgHmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=X0+KNsueTRpeJrUh3RrF1kHipguGvEAeR2jFTjDP2yM=;
	b=cxdn973F/he8cEcjBk2NHP+AnaO9Uywat1zlCBsD2LdDLis/vWU9u4kxQvJ2HteLCj+U
	 r9ruHD1kic/Y6dXHMFGgCZqEIIZPDcyeFX5J4WBa545h3qOcHjeSVT4buI3tfw5BAIwAT
	 a2TxBgRlqMazp4L8JI86u9qEPtTaa/bgU3eZ5uixEpH4dfdU3RTsJwgpktaYt+bY4AD+Z
	 XSQVP2wLrSGew0v8OkJzsvI5Q2paQStIIw2NOcKwPHbGklLL6xSM0W82dz2QcYQXEUG1W
	 17aROtY3S0dSGSSBzrkzEMEI8b6lyXkqVvDqi8vDJE+rD4fc6XT+/8ovgjtJDEPnljw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PKpgqt/7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27499606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27499606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKpgqt/7
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce16016c6faso1239274a12.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 05:53:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796910819; cv=none;
        d=google.com; s=arc-20260327;
        b=cfl7Aj7PctdC0Jgax27j9dLUZvo/DZiBAB6lUozhiEQiGwHGaeqqIjZeXaBSwXBKui
         UZdwmrS3NEFXECwkKB1DDiIcxAqsadF2ZJzxsoEJ8QgCG5egsAvvRN35ihq9p6oMSwDY
         QavlGf+UG9lUKi0m5jBlVG/TfvDroPG6kLZ8IavcJC0k1f8OWIclzG3mGb+iliHp4A28
         76bonc2ynbsVWtWAF+1ruvY+1oejHXyClN/DqTuTPvsABDngHh4FeI6OorWBRmDo6SUr
         W17riv/kPYwav3A0Q09JqrAo3Xio5/VIhKTj5jkvKsy8rBduhrck2iYZj0XuUQpxXXei
         AMug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=X0+KNsueTRpeJrUh3RrF1kHipguGvEAeR2jFTjDP2yM=;
        fh=6ant/L2xOlS0RwXYAHk25JL+zwMe69xqipSceKk+arY=;
        b=nBcDTe0Obk1KcasR81AGZd8pH4qJMKXgYh5qyZH+eqP7sfjxLtER5Bo02TxEZ82XwG
         McQ+yuHLwPxvOmi78Ik7LLYbIgwLz17mbKeAxKOqEPYUEyfgY7cAZ3VqNAZrmBeXhWXA
         f91NU/81odWiTIzpwi8hhgHgaM+h9C211ngt8E3/yfy6nhobAqaJDZhcRCc2IpXL1vRj
         kFd+O90+IaWkctQsocBWl8kppU9Dy8w6YHx25XofUSoB5t/S9YU4i2Xkqv7BVKJItM+2
         INg3ieJZlZXPiW3GQh7Ob1F76zmqU4VKzuwmkgv/lw6+yQgjrmRdW8zmQFvj4ZbeAl1F
         BWgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910819; x=1797515619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X0+KNsueTRpeJrUh3RrF1kHipguGvEAeR2jFTjDP2yM=;
        b=PKpgqt/7CUVjOok8isHYYImFBqaq7lQwPgpjb+vNGaTdLw2pnQgrRi7li8PPvRZHI5
         r89A29V1gkq1qt9LYSbm11+w22eFAdqV/lveUSgl7iRo35Fi08zPTtGp4yR1Ci3wtyma
         73BXEVQex58myzj7OHLWlO0mCryc2u8peFBADElDq8G3dUGo/MgXsvK7GF2BcjusLHnu
         2wUejVCaN4zwIKg7IkKY1k9X+xKhXTeZmvYC5MPn7EB3GSzbZZYi2RulPuEkOQbgLQqL
         NTjXxCUlmFu8KqbvvCcZf4tiUZxexOEzueQAEoyAZQo7UUCp+m/eHk0FZhB6DSgcmszc
         WgtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910819; x=1797515619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X0+KNsueTRpeJrUh3RrF1kHipguGvEAeR2jFTjDP2yM=;
        b=Bu9PcglhCvY0+GUjD3xWYyK97iabr0riA70H+TJLgaiwodmT8IYwIL+cZgAQkt35zV
         5vx2d0o7yZo1Ep9ZvcwCp5TbBGvMxxLQbEkxYe2+rH8Q5cyo6pX0tyAj4Q20FPefqrDq
         PDiHxaTBs5mWUL9kbNdVdclJearIeLGj0eP50yv2MGe0UwWp0jf7igx2WdKIQ/Rkb/6N
         XG+2eHNZxOM5xBkYTxD9peBrwLl6DhP52PgGDNWe8NUSXBOzlif6CyzAdG+o/GF1bNTF
         Rd7cfWlT8nlruSeyfUhJkWEY/Ga8AAdkPoEfiN+4SeSaxUqX1Lv+9VZniL87JT23giE9
         4lVA==
X-Forwarded-Encrypted: i=1; AL+hErGTFogDSX7m3vtZ9nJEUxIJfFbFywLKZozHdjMjRdfl9VFgWFUoka4upuU5XGI0VBF6wrtM/K8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeIfzeQqTrMBdtCk96gOtATCjXwDmufOSbGnai9uzIsWuqD1aX
	u9TYNNwV4LmzB17zIwBLr4H4f47eeKsKce6zBJ6ug2l0KOh36lLX49XpbcMMVQDpnUUJ8b+61lw
	sL5pgkm5LxB321y7rEkb34JeFsXgorg==
X-Gm-Gg: AZFdTZcabs+bi1MxEN+U03zy8x3Tko1oVvIx76CR5VmXfIgAgbvcNkteF/xD8BpzdYd
	Y6zTuiWL+pjRzCc9xiI4zIF3ZWKPV1I8wwtWdkCMCbNVrJOHhwdNJkF7ssfmJMcuaePzF1LSVHM
	ua4kxKXlGE8dxdPh9Ll1ox3PVP9KV1ZDd68n/0lpSrlKL6OkkSogl94gbkBpcREZQD4dRyIwG29
	3xnriSDk+RKtju1ySO9/6eiX+CUafkTOAKDXq7n3kT/dEpIry9OGVq2jS10dyIrRcWbcxlkCvGp
	M0XtZVEj0/tT8xegjJOcYRtswKSsAijl56q2wZfuD9Dt194+bHi7LuIjj5ejqcQXeNuG+Phx2/B
	Owx/HdjABzu6fF4Dyo2PiiLqUNuVFtWAcHpef
X-Received: by 2002:a17:90b:51c2:b0:3b3:fd13:6846 with SMTP id
 98e67ed59e1d1-3b86f3cca6dmr6573921a91.11.1796910819305; Thu, 10 Dec 2026
 05:53:39 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
 <20261210-m52xq-nfc-netdev-v4-1-b757b24adcca@gmail.com> <20261210-active-lush-mussel-ddc2be@quoll>
 <8329b9b4-aea8-4842-aa97-c714f86a6aee@ixit.cz>
In-Reply-To: <8329b9b4-aea8-4842-aa97-c714f86a6aee@ixit.cz>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 10 Dec 2026 15:53:27 +0200
X-Gm-Features: Aa3M54o9-GIe9aPT-OCePhEkBwAeSA3lFWqymS2oW_Ds5kojWV5-7DJvQHT9gmc
Message-ID: <CAARotkeZCa31kd0JAp2sYXLk2Vd9y1h6i6fLEjrCWArWab4+Bg@mail.gmail.com>
Subject: Re: [PATCH net-next v4 1/2] dt-bindings: net: nfc: samsung,s3fwrn5:
 Add supply properties
To: David Heidelberg <david@ixit.cz>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Krzysztof, David,

You are right, I did not verify these pins. I took the pin names from
the list David posted in the v3 thread. I have no datasheet or
schematics for this chip, so I can't show that AVDD, DVDD and the
others are supply inputs.

pvdd-supply is duplicated because I based v4 on net-next and did not
notice that v3 had already been applied to the NFC tree.

PVDD is the only supply I could test on the Galaxy M52 5G, and v3
already covers it. Please ignore v4, I won't send a v5.

David, thanks for picking up v3.

Best regards,
Asdlerto

On Thu, Dec 10, 2026 at 1:12=E2=80=AFPM David Heidelberg <david@ixit.cz> wr=
ote:
>
> On 10/12/2026 08:57, Krzysztof Kozlowski wrote:
> > On Thu, Dec 10, 2026 at 12:32:17AM +0200, Asdlerto Korry wrote:
> >> The S3FWRN5 has several power supply pins: AVDD, DVDD, PLLVDD, PVDD,
> >> TVDD and VBAT. On some boards, like the Samsung Galaxy M52 5G, the
> >> PVDD supply is switched by a SoC GPIO, so it has to be powered before
> >> the chip is enabled. Document all of the supplies, so that boards can
> >> describe them and the regulators can be handed to the driver instead
> >> of being kept always on.
> >>
> >> Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
> >> ---
> >>   .../bindings/net/nfc/samsung,s3fwrn5.yaml          | 25 ++++++++++++=
++++++++++
> >>   1 file changed, 25 insertions(+)
> >>
> >> diff --git a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5=
.yaml b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
> >> index 12baee457..280509dbd 100644
> >> --- a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
> >> +++ b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
> >> @@ -34,6 +34,30 @@ properties:
> >>       description:
> >>         Output GPIO pin used to enter firmware mode and sleep/wakeup c=
ontrol
> >>
> >> +  avdd-supply:
> >> +    description:
> >> +      Power supply of the AVDD pin
> >
> > That's marked as output, so how does it work as input power supply?
> >
> >> +
> >> +  dvdd-supply:
> >> +    description:
> >> +      Power supply of the DVDD pin
> >
> > Confusing, how did you actually verify that this is power supply?
> >
> >> +
> >> +  pllvdd-supply:
> >> +    description:
> >> +      Power supply of the PLLVDD pin
> >> +
> >> +  pvdd-supply:
> >> +    description:
> >> +      Power supply of the PVDD pin
> >
> > It's already there, why are you duplicating it?
>
> not his fault, I just pulled v3 shortly before the v4 was sent :)
>
> David
>
> [...]
