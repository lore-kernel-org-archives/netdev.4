Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671834;
	b=4rtHSvvVOpkuOML44kH10GlaXEXTWSvSnvOU8FvhQpx6helZetZ+T5Px1C3jM1HfMwSr
	 MpUOmPThRXhYLcswnemgnDH3j+K4Cxs0h26uq+X+nCRUGyzhA5DDTcl7MEC0+lZADCGG3
	 YBcSvbwWScMHYS9h6KV0KfjOml7IER1fwPXrbC52rV5Xqp5yRLPMeu3v8UQrH9Iw0ZHCq
	 a3REF6TACrnX7A9vISIjFLI6HSoUv474qLjdDW/T/oBTkTUI7IvUey3yG5y7QyvRF/vE+
	 sBJPF69/vkvIfovA/xiHsCLSd40rXmKVB5/5EbuCyCNDZm2qtPFUKHSfQ8BXGKGsgiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jO6arJdLX2KRR3XecmeTvarLlvia6udOTfLVbgbcywc=;
	b=RFV6U6Vo7W/i6IDQQXo5F5WGHPmK89EGCKxQo3D7qtgzIJVe8N3PTgXes4phhN87uvO9
	 dzjzxAiSUhprfaiYF/QPwQaoElvIKfukIrV8iosmvrXTSZOsdKYE9DnYQy7vZf9dqLqy6
	 C7qPrZxGHs1giEbl+8IVAqZ21EGLeUFSas8sDKU1Goeq325vFVWGDiLCBFhjHCnkJbITC
	 K9GEoUuJbxXYZySWfUiHjLELdFInJwm8zH740i4iJh+yyR5jvdFrlt2e9U/3GQ6GPc47P
	 oK6f2oIxkLnt1HEEmcrx6bFrcqEwX0ffDHDMfqa7NwS1Ua7rVGUFxMeuxun57DeA/SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKJVcbqP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC07D606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC07D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKJVcbqP
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-681ddeef490so50661d50.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 01:17:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671833; cv=none;
        d=google.com; s=arc-20260327;
        b=GmgkGBxmY/KHIs050Kc9IC8659sKJJPmNOcfWbm25E/yGzdqWmjosvp80v18z4duu3
         cccv16slDYedCJzS7vYKMgeaPHQMiLD28nGT0zFyIJPVkFPOYd0xcBZ6KUzowTioAa1N
         EqYN+OZrAlESRSOe+H5p45s+F4xN/5rADoPsdZ4cprYLenLf51EiGLP/X3fDSMOwOtkt
         zxDBTy48TODxtofEMbtxBCZyPf/eeJSGH+J2CxeMPWSQXqSOweoxhc8DNJSHWPA84BMB
         YFqMRq07w84sgMZkj1iBNCoupd6IqY7Echs0IrfG+Ge8oULBTai26P4EPsY+0sgSy8Ik
         b0cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jO6arJdLX2KRR3XecmeTvarLlvia6udOTfLVbgbcywc=;
        fh=CGRJPyFg4qfXokVR8uzgQx+iB1fnXBUiDllKhDcaSe4=;
        b=BXjcW5NGLIjhGjhBQxMKm0O8qeWWkrxzgBBXbNrguIaUgcApXTzSC5uJ8+9ypucNWw
         BaRVMlWQAqniy/8OjXGPsGDt65SkKiCuuuJmvT41R3oxzGzlENPX5v/+YJ9ddWSIYakk
         XPKI8xgfo7wT3DjCOtHLpnHlhd+wAha9ywFSMzF/6GDmtq0ymkvWffzuDuqMbCUEKEti
         zwTEBNkCJOGOKMFvWTusZ1NKVd1UkT4vpGrd1lOqHJbNjHtAGRqCR9RpVMfIDfs6Syl4
         IoxRiB9FqA9kpMk9/A1aF8xfrR/mBfTUiyzAvMmwXE1Ms9sFKm6Qc3bYzJNvGv7fIzWW
         yHBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671833; x=1798276633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jO6arJdLX2KRR3XecmeTvarLlvia6udOTfLVbgbcywc=;
        b=aKJVcbqP7NUNe1UMb/lnDtZ+wm5t595gWWd5fi1HosN9vQC7oAe3suLinGxxGdOpVU
         2NYPdidexh4jEO7XeBnwA+qPUXdIekVVKxdKscHqba2oWlt2a/YsAf1o4Ujw2aOWGUYZ
         dgck+Ht3zndjtZPwv10dwhPI/YZSBbcxu2yJEMAMthLq7xlwV1KPb0rRgNOLwYxzCfbX
         zCOT2fL4WBzv0P6vc4HGZkfiCDBp0dUrL1UW2RKS8ZzZwMp+GpmSv50iqkJTOs+WOuI1
         JbzohK/MDoSBQCUtFXB9BnQjOklAbVGLLZQHJh+xGhHoetraZVWuBEIZSealu1hbeGuV
         kjdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671833; x=1798276633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jO6arJdLX2KRR3XecmeTvarLlvia6udOTfLVbgbcywc=;
        b=q878x6cYUzuzaP1fuM8tk2Ahx659Vc8OENXZ+4Gw6VI0OkfMz+b2XQM/HDPoe8BxdI
         +ikoWoZ6/WnjAVk/yJcZReMgAyuaYVJ6zCltbn9XYL+TLYWGP3Xs//Pdxko5yIz4NUtT
         iiAZsZqu9/bhhPgvAC7TSvryphsksQIUwdtpS8JcxhEN+9E6MAJUi1bXaeSSzOAQju1/
         03wBw/1V5dSs9T6lHsLfnUbIgH5cXw4ccHcqrTSiNiiVYUpluhPGEcbQ44u364wB230w
         pf4j+yyz+9ArJ9rfQHZliOTMguJQQhxzeIUenMaU0cIBw745ZyFqBzCbS6JV5OCV2UPl
         DwEQ==
X-Forwarded-Encrypted: i=1; AL+hErFuqcNAfy2WRsDtoj9XRkehdtBDDCKwbxCWM9CaIPHwQlEV24KHXHTdkDNYu1mjL6oJRsyQt2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAtp/XV8Zb1cTDKTbtDOjAcVfxI0iXt3rxaHNJjX2+rP29Vocb
	PfJtrUA1xAlmdRhVR82axLXIYOH5ucOk03kwXCwLRUp1ljLAOaktK47PCU2B359KOZsmg3oTLcc
	XMvedYX3SXPRg/ihzahdwIXuCYVzgETo=
X-Gm-Gg: AZFdTZdlMNv2h+8bTw0NyvNgNjX5THLGR034rLTJyR/H9vATZy2MEFworRIAza23Y7J
	iTfCvc3/msZbZbWn8zs+ggohsGyZd4Y13Y94tpqrJ4wEQbQRC6sYp75NcBuqwl3PsopA1IsDzQB
	Bv3lRyIl+F1TtAeqFgXnj/Ig1iYFGaP3HbirO6WGIkVm5CUDmE4usTnXgijFbgQO93MYN+n+0Qb
	as25xSTfXjSpDePlc75SbWCbdnvy7KoryC3Hxq4QRXjzhTAZWmsNHGVKUxvtds4uFoEwmwAW/9y
	AkP7rpgDokiXZ2zWw01ZDYR2PQtJWYAM5GvcrcYIAdT0yaMHlR1W12SJVQ+t3hoQ8WxYt2QgndX
	Cwl0LIxuVlW1E/el4GbBBXZ59WFdivLItSl1Eb1qjJ2BOFgkWbyqkdC1pqNZR
X-Received: by 2002:a05:690c:e1c9:10b0:8b5:94b8:a17 with SMTP id
 00721157ae682-8b8e338d19amr3239297b3.37.1797671832926; Sat, 19 Dec 2026
 01:17:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044818.3929348-1-l1za0.sec@gmail.com> <179765608625.382735.7220328433113036104@kernel.org>
In-Reply-To: <179765608625.382735.7220328433113036104@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:16:59 +0800
X-Gm-Features: Aa3M54qoUBmiehQVWoWWWRwpyLvxRfCZa3aud1hTcXVxjv-SXlKNpOQ68TZHeZo
Message-ID: <CAAwbnpd9COXBYisYfpnFnqJvby3j6CMQv7iHLUbccbn3m7q7tA@mail.gmail.com>
Subject: Re: [PATCH] svcrdma: allow initialization when sysctl is disabled
To: netdev-bot+sinfo@kernel.org
Cc: cel@kernel.org, jlayton@kernel.org, trondmy@kernel.org, anna@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	neil@brown.name, okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, 
	horms@kernel.org, yebin10@huawei.com, linux-nfs@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:54=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrot=
e:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Hi,

The issue was identified by a tool developed by our research group.
The tool combines static analysis with LLM-based analysis to identify
potential bugs in Linux kernel drivers.

These issues were identified through analysis only and have not been
triggered or reproduced at runtime. Therefore, we do not have runtime
symptoms or corresponding kernel logs to report.

Best regards,
Haocheng, Yihe
