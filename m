Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797786682;
	b=2eL9jkvxuYSG9UhkTeGDP/CLBT8uNGYS7dpc8NPBYyd+87HyerhVXPfzu8Mh9HcO1Bi2
	 C3xSqUUReum87hJ/XbiJACDV9GeGdYDiJthNjd1W9oZ2cNElLXsPMyJ0RjWgAPMvjWrip
	 i6WS3uZyxyLxo8LPaKFeCNXkn9m4ilxMN++7Xr2eWc2n88SwQygNmlj1r3mHVNxdKQX11
	 kE8aU/s2ZkUJiYYF1n1l/pxFxESYVJ0E85ZqiwsyRim7l73uc1o5ZqiMMCgUROtTHQhgO
	 F0TOTrs8mSF7u5cr+f0WbuEena3R8LyI+LBnHH4xQyDOfYNviyy5Iz77q55AFqOk0jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=4YSgK55/wZGEYeg+xf7QFOWNRgRVMMzkHKzNw8rBEzk=;
	b=bASaCTSKsp0ltPX6KgGvhOyHEOD5pBhF8ZB5pJhGFctcXyawlMqnzGZgYmikD61aBBqu
	 9PJt8NlKhQ6RD3in6b0NSTXFBBvS/5cqX41CcHDsA9738DjgNEP537xC1Y2saPBREYEay
	 bMC95EM3D0oVYVEOQly3CAOShJkQSuIppWghAJWOjYYUKSYkXGi62wb6avNmceV4Ub+aK
	 3jx09taE0ZDfwKm9Wp91IgTyuRro2pcUW6d3KIp2BDvmb4i2UWzHIolWTbmPPHC3oKThM
	 gB4BtitdARGZe/ySSDN1dPm0FZVlQsrJS2pCjW5xqxXtk8RA3rXP2SACxbpNprK3j0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=liFBT6mD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F8E606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 17:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=liFBT6mD
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b008db1662so24936941fa.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 09:11:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797786680; cv=none;
        d=google.com; s=arc-20260327;
        b=IpA7XerEczcPY/gwE162lupr9VuQ7s8nGC+qP2ATJqlGZjcU7iVr5eaC8SDONy8Tf6
         FhJ16H+Yu28c1cc4URnt6wYE+qRgrYzSkxPtHHPAnhGwFWE1oDjeTTEwxqBOEtjc7GRy
         DcK1YpNYcvUeg6uKtLCjTz5dWvetLyBWchwnL0qI/3BbGCEPdvbM/Hl2g+YHS+4X5YI1
         vIV7YSGLFM/vCJBAebTccNGXvs+9oVPjNflc+Xj9R4n6Fj+wU9EhNeO/fyWeHXoZ7H9f
         4MCX1J+ZOeUjbCxoXNZFo5apQZ/jS8TLpKhXdTf6VFQ5S+CLNOPqoGh4zndqz/Cp1L8r
         grgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4YSgK55/wZGEYeg+xf7QFOWNRgRVMMzkHKzNw8rBEzk=;
        fh=ILagw2ezPJnI6A2wvFQLotf2dzrWIMIk8JFDpuY5nKk=;
        b=Jpyt4GXbFi46jJJKtxUuSqndepqpBgn5I07H9xySEf7fCDxfktb7gKdAMSPFnMLPqK
         nCATJJvoxzVuAn7w8cHnetcxFvq5opprf+BE2Wn/79apBnll4duWVV/FPsnRxq/XTqKK
         lVi0VbzGfc3/ar4W/DJD8OTiXV4QeRj1VxijsQxkVvm4eWNCImS4+keeQx+94ktnGkDH
         9qrJuvyDNzyoHvYQP6OWU7DKGtHHInkdf92fRwFwae4S+GrKNvZvsYKkHglyG7yI5uEA
         NM+SLGKxm5cBlv+FDJ+d5fvWkonqUdeJLs1rjUQSb2zZbeZmQ3/vKB82fMYtTs7QC4zl
         ZNmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786680; x=1798391480; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4YSgK55/wZGEYeg+xf7QFOWNRgRVMMzkHKzNw8rBEzk=;
        b=liFBT6mDX7Be6gM0X8MxsqRk9pVA+3V0/LYoG4lCnEN5BTKuR++CQCBTv1f1LGKgrm
         OoIBTPcXWA2gMmcP38fXDJ+kQ78mUGCQL3su2yEOorr6yBYm9q7nSUat4yglXDOmLv4W
         Whzn/8Y8uyeikFZnGf5x8ruAWjIBbEtZZs9lwD7THCVVNqNrM+j6xcsS9RNMl5DxmqSu
         Mz1mg+Q1NzjnTbAHBOzhtLTghC1JA2xC7oGUmGr+XzpQ2g8FbLyikyBe/uhoHHgQEvD/
         41j+WHMYmOUKg8fc5KyDggyo5WDNM/lU+fRE+ID0gf69qrc18E5TJzZfJoEsTDVOZzAb
         PvZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786680; x=1798391480;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4YSgK55/wZGEYeg+xf7QFOWNRgRVMMzkHKzNw8rBEzk=;
        b=i0BYpvBXd+i+CYALd7VUdAXJUQGSXkWamYUuU2WqjkXKmQ0JdjxPnrs8+3RPbkZA61
         xy2QZPq8ijAQVTpabW3PNhEoWXDtp6SacdlHmX70NPN1Qbwxo4VsxICGxCuHxgAxTZ6x
         9V2Bvzmq5xHFt0cmhr2J2+bY4ElIeVH53E2ZU1XS8zKoQUcvIvObYME7tFw+8XW+coXn
         xkeYgO6TPf1V+o5lcurnCzL+dCMJw7u5afO5nt0yjUJqLndTuXeiN2PfKqnzTaTHJLM8
         dXd2hTJ2D2I/q3kfadu2V+WuCSQVRZgiV/1uMw/nBoq/iqUVqLytEtx7/ayiGFBuiRhB
         GL9A==
X-Gm-Message-State: AB4q+uH/ymRgeSyBYKW5LmUYubnox7+eLwSohNx/QP7etVEQ+pxij1qu
	rTCAvvCUzcnHnKAWxCx7T7T9yU0s7lHQm0SvGNYsrKOe7yNNb2IiytLF5KDtLCoRyG9bAzKTBKt
	tjLCIc+2uuyhkvKoFx2oKAJKZHcu/tvY=
X-Gm-Gg: AZFdTZcH3aI6QaQfqUaTZdib0zjM2KbnokkJEeZNzuFM/kZq1xy18/tTicdM45iXW0f
	cKFdiXDM75wmDtIE3tGgjFHxDA1HIbZvrsYmhjXdeUqDMDzvsFgxII3c24cfgp0C1PGTNGqsR5w
	mdEv42rg0fo2uea8MYDxs3EtvH+vODle/CW2xbIDYT6jQgBpq8huOmk2kVAbDZSn6xLVtpM49wQ
	Rw8GKYU4AymMrg1n9LIwHSt1reBL46hWSjxoywu4+SFYS3Owsm/KDTpgKPuwVgBS0hAMnku6Ufk
	MSMPx1myEw8yEcg1zOsAv3XWtpyGfOETHwMmEhJQQSn71qn7FmjK3eHY8gU3huwB9zeXufWmllK
	NEu7g514yQF/+AKuOiEFPv38SabrvoBnBVni2zyK5/G30d+FeKmOX5/4sf+V2IyX8Sr9dsDJvia
	lRRp92Uejzp2NDZGyeo4t8Q4C1l+skWuyC4mdALxbXdk5odMYdUO2LE95XkuszQn1R+DfyEU6s
X-Received: by 2002:a05:651c:23d3:20b0:3be:735c:d289 with SMTP id
 38308e7fff4ca-3be735cd460mr5341091fa.10.1797786679774; Sun, 20 Dec 2026
 09:11:19 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210170758.5783-4-ahmadexp@gmail.com> <179726813678.3136.13059919118511456939@kernel.org>
In-Reply-To: <179726813678.3136.13059919118511456939@kernel.org>
From: Ahmad Byagowi <ahmadexp@gmail.com>
Date: Sun, 20 Dec 2026 09:11:07 -0800
X-Gm-Features: Aa3M54pobZpRq8MDqNIxzn4YZxOhKoSLE1O9LlDsrzsAIhNVG-KzoTa1jVzBF5k
Message-ID: <CAOQiBWN7vC=fU3BA8Mmg6kJs01pytSubWX4Yexv4R9pwge7PEg@mail.gmail.com>
Subject: Re: [PATCH net v9 3/8] ptp: ocp: decode SMA selectors before
 reporting DPLL frequencies
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, richardcochran@gmail.com, 
	vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, horms@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	jiri@resnulli.us, arkadiusz.kubalewski@intel.com, milena.olech@intel.com
Content-Type: text/plain; charset="UTF-8"

> Should SMA2-4 still advertise 10 MHz once this check is in place?

The generic FB list can still advertise 10 MHz on a fixed input that
cannot select it. The v10 readback test covers 16 empty-input cases and
confirms that an invalid zero-encoded selection makes no register writes.
Patch 12 corrects the ADVA lists; the generic FB list remains a separate
follow-up. Removing 10 MHz from every SMA2 through SMA4 pin would hide
valid output routes on switchable hardware.

v10 readback patch:
https://patchwork.kernel.org/project/netdevbpf/patch/20261219143319.46964-4-ahmadexp@gmail.com/

v10 ADVA capability patch:
https://patchwork.kernel.org/project/netdevbpf/patch/20261219143319.46964-13-ahmadexp@gmail.com/

Thanks,
Ahmad
