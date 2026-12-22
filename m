Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940661;
	b=T1Mn4Ni0MtviEee3mtlGDUAwAo/UDl1wi3FntVWZUE7488hA4dbrOywXT08mEkmE5eED
	 JRuKh3vhloPejmhERKKcGl8GbDaHSDCk+OPtCWKmDjzBe2z7LAtl7cvDMw+30UnUufUpx
	 lrL3BD3ymcQ04N9fJtH94deXsizYxqI2hqoHStzpzr4BwLuut9Qu3D0vIs9fFhZFoJkfr
	 XxDI+lJLY/i/ZwUVo3peYRZmyiT+zvUVPkE5YRwyr2n5ty4dXwbv5+8FzO9X9cUMJ9qNb
	 0oxhcSePZ+xoWisPy1dANHsk2LG3vUlMuhkE1NlDUiZrE053Wmb24lfDY4jHOaxK45g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=TtDV+tgk8c2n30WJXoXMFOku7je4teaxFOwsgkeYLuU=;
	b=H/NJ7a114W5qQywL4eApNU40v+nSnZm8/1ERTaoxP/Di8zOvEvlTS/b9Mj1ugFBmZO6i
	 ljlSYT4MliTW7qkELJmZwG3knYxmpVL/Ow1Jkhw/hlYVV8f8GaVxKJtWxZ1HeoQ2Nmr0S
	 YY4ea/T6oAWB32iZiHg2EJfj1XrCS51/MfKO2mkfMKZtMvZi1XxBi1cIUBlzlLmO94oqw
	 tqu3lONgOJr5dZwpyAsDFv92TJqTDuxMhnszUpLrMbSPpFOYBw5xCUUSR1pOPLx2gvpWG
	 feglvj6pByqhKhz8PYP4cG+pn/l7cal8KPZSOD+xKcq4FWCEgoP47bQOzckP/8ugBLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGv0tN11;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2697D606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 11:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2697D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGv0tN11
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56081eabd66so9560091cf.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 03:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940660; x=1798545460; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TtDV+tgk8c2n30WJXoXMFOku7je4teaxFOwsgkeYLuU=;
        b=JGv0tN11wAd20RIQXp8ts65J8za7NVJ/q8AEa3UW98AdqL0JvTq8EbrtpvAAr8O920
         vFQwPOy+Fs6bOrybejE8PMXPlIQ327LfHzW75Sm7mNcrRD2TLlvbLTkl0qRcjKDOWjOU
         9hf0mFr//bBAJItXV8x2z8QY/tNSdYUCYc4gkKOwp2LSEY9Ccw+dE+XhMm3XwmyX4pAh
         wzo2+zoQh8bawxKV7O3AkXLZbF4N8KdPlWjlHZajXaTO6OfkYdItjHCy1XFRco26yWpR
         SiOHn3oYYj3Jz2iKflVNXPJkI2QYpR1bhjH/A0klHdadCQGhhf3nMt6UDW/k1zKrKgb1
         af4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940660; x=1798545460;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TtDV+tgk8c2n30WJXoXMFOku7je4teaxFOwsgkeYLuU=;
        b=ts0VTuWgcB5+gttiC2FfJ9HucL4v1OaAJ15kyxGED8BFryI/6lgg4X55ct+clDmKcr
         cOwO+Akx/zzccRUiygE9GsWcPTnITG4EhDoFKU4KbpLU4aqQlHNQ2NCrcGjs181vAxNH
         2tC6fVnAB/VRtUjfxkdrzGayVq3DXK2W8G4KQRPp7JmOC6Tew5z10QO4IHGNd60GXsm7
         4vYqmWQ3M9pab4XB117O4kXNLcK3dMIRC4Mar8HOkmnmafLq3IAl0eLfGNZcZr4qQPXe
         MNAhivlKA0AkY32RJzxkzx2puLM1eRgWKJIP1s15PBu/AYVcUpiuUXhz05EqnLkLJM1/
         V/+w==
X-Forwarded-Encrypted: i=1; AL+hErHSRJBJ/UURhXMAL/GfrSEUW4dUW0vyibsROYnRojb5L/eVLpdTnY/tcvLWT/lhBsHL1z7pJrk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbWt1aAcWk32MDt95ZLi7vgdJnfQc1pcZWqRMUO2BlJhWp2jyL
	KvDfJEQ1QgeWM0x7uxe9/EqCPRv+BlGw6RflVot7+ZoO7T8THG0TcAAq
X-Gm-Gg: AZFdTZfwJb/W0tR48sZxJaQ7D54v2rTY3XG/JipxhA65UqSRKLBW4RqF00K2M3NsFe0
	y74cneTKiBgzPHWqQmSUSfX+JjXYZm/c28Py1w+vAp/yB9wzM96tTUlP2nrcog81ifs5SW8As0w
	y5IfXHl+5Xt3mgtpuDiWyKSXiAJZWOeOL8q28mvlGRyf1qWJVjAUrCKUqcWHL44bzpmcy0Dv8Ce
	oGP8S+EBfJlXqaVPwdgSKPsyroZre5D+GpjPw0eQr5aRc9j3biE65YztbpR9rjbquju2o2G7xfR
	sGnkZZq4FmLC40f1QAVFnIo/8X7zCOQ7XPr0vtv7JNfQBa1X8XnnHhWlMsZdvVIfH4NhBBpnwMU
	6P2mmG2AKjXzYTnRLIcDmwnNzlHKIr7mpax4Gz8QEh7yu9zqIlNsf5ltsDc3ktKJaGsed7/Fe4r
	6N5L2ssHAP3iHFu9EjYSn1nRxnuiRSKcnBotMHTt7spFXnHSN1lZ5nNjX7cr6Alc3eyKDEPlcT/
	tym9F1BXr2GRxtyDHavTzxVZItQ458w+IdY8W8OxUeaAmEa49uRsRyi552/GYgfEhrdzPCL71DC
	BX5sJyww9iwT8SH/iAzBDId430hS3LwSKqE7w32pdmOI/kRR8k/6ERU=
X-Received: by 2002:a05:622a:3cc:b0:560:2a69:2aa8 with SMTP id d75a77b69052e-5608f45ffcbmr32232801cf.25.1797940660114;
        Tue, 22 Dec 2026 03:57:40 -0800 (PST)
Received: from localhost ([2600:4040:9399:4000:e553:72e5:7d37:c7ef])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606ff24b2esm78528301cf.1.2026.12.22.03.57.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 03:57:39 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 06:57:38 -0500
Message-Id: <DNR8RS40N8UM.2I3NBC5VRHPGS@gmail.com>
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: <evangao.dev@foxmail.com>, "Willem de Bruijn"
 <willemdebruijn.kernel@gmail.com>, "Jakub Kicinski" <kuba@kernel.org>,
 <netdev@vger.kernel.org>, "Daniel Zahka" <daniel.zahka@gmail.com>
Cc: "Bhargava Marreddy" <bhargava.marreddy@broadcom.com>, "Kiran Kella"
 <kiran.kella@broadcom.com>, "Akhilesh Samineni"
 <akhilesh.samineni@broadcom.com>, "Eric Dumazet" <edumazet@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "David S. Miller" <davem@davemloft.net>,
 "Wei Wang" <weiwan@google.com>, "Simon Horman" <horms@kernel.org>
Subject: Re: [PATCH net] psp: restore psd->generation when key_rotate()
 fails
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261222-b4-wave1a-psp-v1-1-d4cc416fc89b@foxmail.com>
In-Reply-To: <20261222-b4-wave1a-psp-v1-1-d4cc416fc89b@foxmail.com>

On Tue Dec 22, 2026 at 12:16 AM EST, Yu Gao via B4 Relay wrote:
> From: Yu Gao <evangao.dev@foxmail.com>
>
> psp_nl_key_rotate_doit() updates psd->generation to the next candidate
> value before calling psd->ops->key_rotate(). If key_rotate() fails, it
> returns without calling psp_assocs_key_rotated(), incrementing
> psd->stats.rotations, or restoring prev_gen.
>
> For drivers that track key generations and can fail rotation, leaving
> the candidate generation in place causes subsequent Rx associations to
> use a generation that was never rotated.
>
> Restore psd->generation to prev_gen on key_rotate() failure. Verified
> with netdevsim by temporarily returning -EIO from nsim_key_rotate() and
> checking the generation returned by PSP_CMD_RX_ASSOC.
>
> Fixes: e78851058b35 ("psp: track generations of device key")
> Signed-off-by: Yu Gao <evangao.dev@foxmail.com>
> ---
>  net/psp/psp_nl.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/net/psp/psp_nl.c b/net/psp/psp_nl.c
> index cdfc2d72f..1c9e2afb6 100644
> --- a/net/psp/psp_nl.c
> +++ b/net/psp/psp_nl.c
> @@ -511,8 +511,10 @@ int psp_nl_key_rotate_doit(struct sk_buff *skb, stru=
ct genl_info *info)
>  	psd->generation =3D (prev_gen + 1) & PSP_GEN_VALID_MASK;
> =20
>  	err =3D psd->ops->key_rotate(psd, info->extack);
> -	if (err)
> +	if (err) {
> +		psd->generation =3D prev_gen;
>  		goto err_free_ntf;
> +	}
> =20
>  	WARN_ON_ONCE((psd->generation && psd->generation =3D=3D prev_gen) ||
>  		     psd->generation & ~PSP_GEN_VALID_MASK);
>
> ---
> base-commit: 8092f60a2062c617212ef365fc78259a89286a02
> change-id: 20261222-b4-wave1a-psp-6f7f3cf29291
>
> Best regards,
> -- =20
> Yu Gao <evangao.dev@foxmail.com>

Fix looks fine. At this point I wonder if we should just give up on
trying to suggest the generation and then mlx5 and other devices that
don't support generation bits can just do nothing, and then the devices
that can support this have to fill it out.

Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>
