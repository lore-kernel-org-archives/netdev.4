Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797786686;
	b=tlBCaruNPvskfv7/bJ3UvRXZCc+fvusKREbXl3gKYyuQk4UcQ9IHcdepvsJKhpNd7G3g
	 dKj7eyCL3M8KAl8qNZ78BNUivm0ggUo+Ufli4pwunPnolk+K333VXiY7ZaKzG84ugCJRT
	 ZD3VhVPXdosQXgi0AytwYyZvdJQ4PduffRLSS8JCoJggAwCHse//u1WKe+IY919G6O9c7
	 Phj3mTE3SmsaWOGm3eOfy9kfmDYEN0qkrs41tofL2uYvPwYk6+Q1H/uDlFvsosG85UGIJ
	 7tskcI24oVQJzhVhFqLgTLGFxopMYVQhcducbXMfpTHBoCH/HObdaV6gFLAqCe6rLsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=AwfTaUTvBu5Iy0qW07Mxvb6RLm3EeF6+2V8oSafPFgg=;
	b=OJEzv+DjmHU9TZO0vqL92Rf7kl6mM0Bf1EV9Kw5fH29dE2PrbmYQ42LzpnO1OnWSWTQU
	 Aul/S1+fVu8fA9zc4xqyXh5kAeZ0unrYGxvCOTeDIlnOtjEwvqYeTB/w+O9lt2wVoD6I+
	 HYPlT2iMzX2sySSQowfxKwH0270XPGpvrKTPLeFZUvvb/2hnJZ9ZP+T6qJFmy4xwYgYAg
	 4zIGd1moP6lypPE36oDv51ht1KtZTaCvtbHyaMg5MR9iSibmNPtTnN9C3l9JwHFuB5SaY
	 40DzhsQgXTI+sAw3Fk3RV8dzlb7QKO10S84q7NiPCHrRHr/BbzKxrTS2m5c4SxFei4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+Aei2nT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839E7606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 17:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 839E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+Aei2nT
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3be8dc1fb92so9410331fa.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 09:11:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797786685; cv=none;
        d=google.com; s=arc-20260327;
        b=gcJBMZKpU/mAH66ISmaQ9BQ8osTlloVtcCPeCOKbpolpjfy8wcn9d3wLUhN1Es1GcO
         oHocKCUDQfTHmdWC7PaEaPhMIXGWYnqZt3pahT8Hr5KWqp4EFQD2opNz4pTyYC8YjuJi
         EkCLJ+vnUvVkTuvXR/2/jkWoczLHpA93b1RxcsYrxXfaZ1cQewNV+oJbtjAcI9CWzRUI
         jGsCPzcWxHQ+MvhVVH1tFzLP+8kNd28r2yDff7Gq/zyonGpEHDOMkERYhtKTPw6oN68J
         7GnZ6vpAm2E15Bl7nb58egfy3cHwmJruRcQ07VWRsrWW+u+JjMzdC43stgCjSCc1SO72
         yINw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AwfTaUTvBu5Iy0qW07Mxvb6RLm3EeF6+2V8oSafPFgg=;
        fh=ILagw2ezPJnI6A2wvFQLotf2dzrWIMIk8JFDpuY5nKk=;
        b=JrkTlJ641cl6h3fqJC3wD9S2Fy//kgaCvwsDA4WDHTqiHXLxLP6ARCHaAWC143V8B1
         R6+Jm2zTr8jHfG46Mh4JV/gi3b+3kZGxD2UCfTO+ibcfscPpuyV4+9lPxYDoTj/LCVwS
         B8KwUJQmRhNC0axw6EIdg4lAnzFArFRV3IKc2vlaFin1WrvpFnEh9Wrwiwr3yiVffFEe
         rnUJ2oAPazzU1GWTooN3Brei19lotZ7NcrTzBe/G777l9JfegYr/luBuJgYHnQZrBMsj
         hmeWvavEE/V+h4H6ErqIoS1kGCPELJi34mCNA1E3ozQ4o3cvbvO5YcP1uX7GnKG1u+MC
         /ozQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786685; x=1798391485; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AwfTaUTvBu5Iy0qW07Mxvb6RLm3EeF6+2V8oSafPFgg=;
        b=Y+Aei2nTozNxJ28sDktPZOh37WK25lFO4+r3Sw2bQlGPXuVNFD++xnwTEc0QKyZZXS
         yiWSu7X631ZYtBVRfsbo34A5gGwlNhHHUY14S836f/ubGBPy5rwGpgbwtQgsNBopPi2D
         EMNNuYB4kzUtaeMIEjXQvbJUSKExQL7u0jz07oGdSdjT6Ss4fs2eNSuZtUVwxa1DNesc
         UokWvw8Uje8v/4BBKMmO0sqPL+KAq6MTJYloBVI1Tk+uAS6EUqQQkRTMAS4jbvXrFsHF
         wukPfw5QL+qjEdJHPk6O+dqE6klM4uyXzfhaw5p+azXE/EUWbIn/GonGb84Jf/E23s2M
         PIUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786685; x=1798391485;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AwfTaUTvBu5Iy0qW07Mxvb6RLm3EeF6+2V8oSafPFgg=;
        b=hPdGPbCmnKpOcZ5nRu+Wh7ypQDlZjyoUun9IB6HEEMd6aCL9ENv9GQMspCcW8NexUl
         P8BjlLRv2YWdkQUPFTkN+jDl17LGSCRdeNrqDqeaB/xM4PQiKVhj1hnfez/KrAaWKyI0
         aOIX6GCB7N2FlL20i1wt0lDAU8lb35pftUkXvUWH9vXJLvVFABTFsLU6pm9FheiXTEkK
         cj/qjqUyZxmz2+t8PUFyhZwkvNAYqpNkHY7iw1S+KBXFEfTZIV4VFb+ddbX1QdwDxzoF
         5JHr4WE/XId9oBYjiR18VWnvlIftJXHZllzjoeGAyrphzaZf8UxBtSCpxWRy/Wf17+oC
         GwAQ==
X-Gm-Message-State: AB4q+uFTyoVQ6zBSG3AWNq+0bV9g8yMWedlJUC7v70WFD6jQdtCLsIPf
	nKKuH86c6GzHd50W6qLiVtqi/p1+C/aZMVXbO0Iaj955XFtSfIs3bpwnLi/qdqaiKiQYAuwMqTR
	AL7io5ezAINuHXQstVBqig+5mSzsUbUo=
X-Gm-Gg: AZFdTZez76EvHhFsKHyp0OQSVzvw1vXrLtivh+yvIjs+jYilZqoqzQ3uVVFbNhFuFQ+
	AVfvSQlKVZ0qoF0LTn1VdAvMkHu83h8JNRhYhsCknuiHScEL1xUGULbr8C5J+kSS/RS7HXqtXVp
	tNc3IgNxMMum0fxtcQrFd4gLig70Kfd0AUTXvJFdfNRZmH/Ah7G7Q9d1w6JSBL6jbCgdHaAb5ji
	mS7I00qBDqshKU/rfC4EJspL3NbCbBojoFb5ySdqGmg8lCljBBkn7E3WZSKxt2ABMBkohAW3vVe
	6iscXjuaXpdlQ0dILGQIe0WrTKSWhxxDgWqQQZsHdslmyvHLKSRPbFXQ90U2z4RDigRkhY5l974
	3Wd47usW3PVoQVhQgGQMNVCuqKbeZHlEP6Asf1IC9iop2sypI69nGKW6+QpCTEOQAzO6PjwiTAC
	gDGZKlBV7vYE9gRGGMxHDp6X27fHBDsiNnwaH64eP1j3TygnfjoaJEUFoNcAOL+3Y24WMb10pKv
	058sWMztK0S2O2B/7mgCg==
X-Received: by 2002:a05:6512:2313:b0:5c1:581e:6f81 with SMTP id
 2adb3069b0e04-5c580a7f7aamr976112e87.67.1797786684548; Sun, 20 Dec 2026
 09:11:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210170758.5783-5-ahmadexp@gmail.com> <179726813809.3136.12431593508751972760@kernel.org>
In-Reply-To: <179726813809.3136.12431593508751972760@kernel.org>
From: Ahmad Byagowi <ahmadexp@gmail.com>
Date: Sun, 20 Dec 2026 09:11:12 -0800
X-Gm-Features: Aa3M54pjVU49v9nCxheBObUnb5E62deEBQK3PdU4CwhYIl0uYY32KLVpk64DfPc
Message-ID: <CAOQiBWNv9Vwu0erxKAYL6OiMLnc8NvLSkP=y3_2euwLutCJRnw@mail.gmail.com>
Subject: Re: [PATCH net v9 4/8] ptp: ocp: preserve auxiliary SMA routes on
 DPLL changes
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, richardcochran@gmail.com, 
	vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, horms@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	jiri@resnulli.us, arkadiusz.kubalewski@intel.com, milena.olech@intel.com
Content-Type: text/plain; charset="UTF-8"

> Should ptp_ocp_dpll_direction_set() keep the auxiliary routes as well?

Yes, when the requested direction is already configured. v10 patch 9
makes that request a no-op. With modeled registers, the combined
PIN_SET retains TS1 in either attribute order and programs the new
frequency with one write. Repeating output also preserves the PHC route,
and repeating input does not enable a disabled pin.

https://patchwork.kernel.org/project/netdevbpf/patch/20261219143319.46964-10-ahmadexp@gmail.com/

Patch 4's title now says "on DPLL frequency changes"; its diff is unchanged.

Thanks,
Ahmad
