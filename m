Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036757;
	b=VkY7P32MAgjMDFzN4gbKnPJwSMHJMmUAwGrkOgGXvkgoTnJWqYeAuJtOa+s6Fb+ek31a
	 RQvO67pT8mG8khGN/KyVQJja37Nv+4V5OSGKlo1/M8/2LQdv8R7hPe1ntVJJYO8epncp3
	 RMFJAye2ta8Jfoo6BAJu+7uZPvGYiLhhX3sZ6hsyM5vb6rE6BhTJVEFYr6VTMqgBrfoet
	 f70GHIKcM9anlqAXzQ8PKZbmdKwpOKZNn04Onxsh29xZNc8QJbkprtZKnHJliPjLBl1/w
	 Hw3HkZqGrUoCnn98K+K5GAHhIfSHfnK+qR4tgCC2Y90lulcrHhnr40Nnh6x6aMe87Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gTDXehxrN7Tidcwpa6+eeukbc76ReKzteg4yRJFw7ZQ=;
	b=qB1ntmDSwJGUA9Sle1Z201HrX0LZhkB8wkfk2seyCy7+DKnYEghbx8tiRyvRojsqSd5+
	 cZrHnxUPJDaeqmR5WeZnS9gf4sbqT+t6djkLHdIwuHW0Iug+88SjeHxXKT/9H7dMR73fL
	 eqEggGJEgoIO1yj+bjYArRtRvDKYVJDTjPOBgS9cXsuDs55rpQbpZMwmu/rOtlFYcOxhC
	 5xeN39HZyhzw6LSfL2IxhK3XOaY4s35udSP2s46wRGOD0U/Ipq1a35FJ8l6j8+Gm6iMZV
	 FFe5xW8JW4dFx/RdGuUJ1Jh9MHN5H+RajUP57c91TZSLMW/W3XFzyLrdOBLac6M+JZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d/kwC8un";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A6F606A332
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A6F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d/kwC8un
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso13563146a12.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:05:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796036755; cv=none;
        d=google.com; s=arc-20260327;
        b=r4yk4b3nJry5Ym8W0tAJyFIQ6KtMedCZpiYeCeFe3lt9QF3857XKon+oN35dp/QqiI
         AJWndiUOYvehuy+FeNha289m5XREljhs1GNANS08kGZjSvWbv6EMe1mxkgjqDWFmdbb4
         x4bY9245vO5BwVbv4mqyEFkHvmLsJja4D5OEiuzHPEU/h0xVIUXFqkvZKnU+CDwEIZ1f
         fafO5QQpLDPcmdydrCOLS4rxtsQLbqPRJibbfOwrHv8fXho3fvVPQUBy0DX48yl3CFmW
         vHm5hEjwTrJEMHX1hbBl6mLlaL5+FIs/AY0zLHYIV9m34KeS2D9xhAhsxLUmVmI9P5EJ
         MroQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gTDXehxrN7Tidcwpa6+eeukbc76ReKzteg4yRJFw7ZQ=;
        fh=HCEmsS10e4bCJX2ly5cQM3wmelQQrqk/z0r+Ww3b4Ww=;
        b=OI30vkrhgkibX9qiH8qMzOrFM1D2pkjwFfqL58/N4erbdflhPwO1JX3DyPpnRH5Gvk
         wJrWhTgrG/CfLy3pVKvSGkFLC7cb6Bchzsvz+BijfWpj3tg4//D/5dU4AAes4xvqdnLY
         O3gpsLIr/i47PtbUQwW5VEbtV93CqrkGT8RhLl4xKylZ2hvDTA7apgPCcUf0i2MGn4AG
         RUvUfasXUAFAIBQHwydgfXbWPGSZ7VTLaC1bqcOxkVuUBpgWymPcewewfvclMzg8oxey
         RIWHVLf3efrYirGxee3ufrcfudPHj/a+KRMqNSAuKicKTqn5rj3PmtKgYM7/O3Hw8wZT
         hE9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036755; x=1796641555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gTDXehxrN7Tidcwpa6+eeukbc76ReKzteg4yRJFw7ZQ=;
        b=d/kwC8un3h+wj0eefBuCBwcNTqoYGPNZ2eW0wh1pNlAsdoF1QTls/DvQ2/gEC8KbSR
         qUHgK1xtdSBfhkj4uwAEWLwwuTzloAuXrwB/hv2ZtzJ3N2yKQQgXir/M9HaPTEUJGC2I
         2lTYOmBQHA6KYcBAO9/zuTl+ezO+kSDKlt3frvy0EhkodmMr9WXXhGVAf2rPs+giSD5q
         /XCBtGZDNb0rUjb62EFm5YkZQ/5MxGsypj2SQPT+/ElYSbBEmYkR90/oBVQTa+rsOc47
         wkptK/ce8tofSgACeyjQsdpIWr2/XNB4NrYdxRrvrneyF+nLtF/3fRghbRFlZY0bHLd7
         Z2ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036755; x=1796641555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTDXehxrN7Tidcwpa6+eeukbc76ReKzteg4yRJFw7ZQ=;
        b=N0y0VmXzZGopRTiFhHpdbSwn0pb5KAxrg/RRkEOp/ukzz1ASaKZbxUYV7DNQ/SlxHZ
         kKh1zzUmLxpWcLVVBoTf4pV/MbrpHVMBruGLIuy7vT/sTADZzEKb/prrsj7zbxLahAZw
         pVABS4PFpx7vssKEZvWR9OXHMZQV39ZIdRPiNAk8RIf8e0nmgoP1cgw9abPI+Q8fxI2G
         LVfRm0HLfgcHuzRbuiAO4I6GEF1A7Upj8NcFueUP8B/Mo0axo/nIap6nugcJCwqZqD6X
         6FIAuI/ZnsjuyQPL7o8xsuAWa1MeOSt96C/7BB5DVoJ33UQGrg5KEGa/mu5g664QZuVN
         Gkug==
X-Forwarded-Encrypted: i=1; AL+hErEzVl/9h3LTQFR/V/vDxFSEsI5+p8pIPVKHlUPuAstyDu9Ife4LYy5ZTfaTxMZDuDf+zjqX8hY=@vger.kernel.org
X-Gm-Message-State: APuU4Z997zF1vX0+yTkc5lluOSTBrzxihSAfV44MxMLzpONHX+CtCkqS
	sGkFaaLMSXQ06GMPj5e4KBcoOPcwJ7BvgmTWLlwkgjZWqvJYjcXeTvlMdT9B5G7vpdCIffJ8dU3
	q9qpxvO4GjFS08xuHGzu3Yp6mVYp4JBs=
X-Gm-Gg: AZFdTZelklvGAlUoPzUFkeCVvHIJDoJlDXwX0UZjKx+5r7vpJL7BFkLvIY/V4Rwg65I
	tQ88xftnpP3phO6YrBv4Dq8hOFhhaB4SYfxtAxsiRmVmFS921USJq9rfBGT6beQuA9B52B2t1DV
	15oQwY41uooZ6tzzFC6Oo1oCrEq8zGlZeNecDrbqOYi5hPbaVH3neSIt8U1JL6qEI2QVhJ9ya1G
	hGPXIrw2PnW7ZEN6MSNiluWNUvHzRTwaIH+OAQH7Icw/GO6PzctRgpNO7p1D1wmFMK6RHgEve6o
	tS8gZysioNHsUfMMcL/OWEua1o7llTwNq/vvyZi2MYgIGBVwshpl6oDWA2KqaL78pLqnG/MRa3o
	V0MajvrrMrHVIHA3N7JKj4/7rzoD/Jq1eDMbKKPwLw2FqdO0KJxOiB4oC2HuY91wkD+pkxw==
X-Received: by 2002:a05:6402:3553:b0:6bb:2049:ca92 with SMTP id
 4fb4d7f45d1cf-6bb2049ce80mr13584995a12.18.1796036754765; Mon, 30 Nov 2026
 03:05:54 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130082634.2750846-1-rw@kernel.org> <20261130082634.2750846-3-rw@kernel.org>
In-Reply-To: <20261130082634.2750846-3-rw@kernel.org>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 12:05:42 +0100
X-Gm-Features: Aa3M54oRZEsPaJYYq8glMcjXSoZ_73gLNnka3EQNthtE0nuUtWTzzJS06xf1QbQ
Message-ID: <CAOQ4uxg_9wvd0KqX=DTUXs2Ky1500TY_YZ6YhrSbg8_9qZZ-nQ@mail.gmail.com>
Subject: Re: [PATCH 02/10] fuse: Add a public header for users outside of fs/fuse/
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
Cc: linux-mtd@lists.infradead.org, fuse-devel@lists.linux.dev, 
	netdev@vger.kernel.org, horms@kernel.org, pabeni@redhat.com, kuba@kernel.org, 
	edumazet@google.com, davem@davemloft.net, miklos@szeredi.hu, vigneshr@ti.com, 
	miquel.raynal@bootlin.com, david.oberhollenzer@sigma-star.at, 
	upstream+linux@sigma-star.at, Richard Weinberger <richard@nod.at>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:26=E2=80=AFAM Richard Weinberger (sigma star gmbh=
)
<rw@kernel.org> wrote:
>
> From: Richard Weinberger <richard@nod.at>
>
> A driver which implements a userspace backed device on top of the FUSE
> transport does not have to live in fs/fuse/. So far such a driver would
> need fuse_i.h, and with it every internal data structure of FUSE.
>
> Add <net/fuse.h> and move the bare minimum to it: the request arguments

Why net/fuse.h? Why not linux/fuse.h? or linux/fuse_types.h?

Thanks,
Amir.
