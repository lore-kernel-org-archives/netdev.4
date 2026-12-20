Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729432;
	b=HYUVuz8YLL1rL4B8/uazZQlt8NEjtqZ8KRc0s5ULjithdabd5A4rJZgxXdLdA+nJLDnW
	 btQSkOgq+dbICOqm8bl2R+ovEPZRUnhkmGE+V+JThn9J79Kqju15dx20nrN+md0Su5yPO
	 NP5uvNVnD7s98+QzqYmrkeSP1LHzQ/X4vRvagascuzdLaPIPMMkoLgfGZNF3gZO7tg8it
	 viblKIoAsz4LtsHGStfg2oO5+NlQ7rmwMDrYOel2WbGLUrctK2ukOmtwS5EObXwcx3bSV
	 UVxkPunQ9BDC6oSMH3jUcpyRaHvKAfRlhblweoLWl7uFgm1rOdF5iBsFyahAj5my2LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=1jfcKXJKNSmf9YHR69suUMw+eBQGlSskVcUGelRNDvg=;
	b=1CzG7YA3OJpq4naap4tLmUmOFPlrE7IMX5P8b+q8agbT+U9/RP+tT9Ne+yg38wrQ6Vvi
	 qJSxxl5xJdSxn9VBebdVY+PRa3HPgDMkzaCc4UnK7My170LF4GuKtdMxuqY01Sm7g7rlt
	 4BjlXO7mQzJbvWNsYZtds56Vh0XkWGmh3r6y1MBncml8nMKzpJ2Awdx4Rf6p9WDw7SLrU
	 L3G/bgI4XGi+PYHjF1GQ7bE/YFHImqyYh00dM2pJ7mTcg3qPwW97uzxJNMnWF6u2bwK2G
	 6GNOJaukFS6CvfmhZnTk3pJhn9LWKT3TrN25BpA95MlE+FmeQRNy/vDArQfiWng5F0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dmr8XZZq;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9516606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9516606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dmr8XZZq
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9247ec54d55so7352256d6.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797729431; x=1798334231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1jfcKXJKNSmf9YHR69suUMw+eBQGlSskVcUGelRNDvg=;
        b=dmr8XZZqqIZn7r0MWacWJyhWWDePaJNinBewJiBmjiYnDvoPGiwA2OA/7j3Z3KQK86
         h8zPRdLuXI1AL6EWK3QqbeSMeJW4FP+oWKI160Gv/jyRyVVtuWuSvZ9H/Pju+rZdQvif
         k2dnFlHbXsqw9ZAn/0E5XlR9PaXP8SKuRqY+qc8DVuYcpksDPk5ri9M5dxAo62SYuaQc
         785kqvcsWfDW/Msi1dQ6dKhj9f3cCx6FMeKi0o7SU3vObocnlqDKa5BF/iQ5ATaINcjt
         rwPysYEylGq6iejDL+J6ZGBFTJlYtQZVvTAXq54BCfENdwPyyzH3kgMDSTahcfd3x8XH
         PVgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729431; x=1798334231;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1jfcKXJKNSmf9YHR69suUMw+eBQGlSskVcUGelRNDvg=;
        b=xTRkUt/VoV5R9shqdPHouqZtBdqxIJG7a7ukA5PBTzSMz/Vy8VLzehf/3jzlQKJiHy
         F4Y/DBCwfhrj1DFHuE5Y6qhIepHT0P9RxAFD4KuswUECxmNcm4ZLXh7vQe8DK4lE0V6J
         wZcei0r7HuC3ntKY3NRwJHQ+Uf1+WtqxZ9Hv0vNc9FYARIcuOfsd1WxL6DXD1fNJvMFg
         fBzFuUSJOzSM6I4lRhjemubR3Dnvg4ZdUYh6q1SPQePZPpbWxAWj6MsMadnPxPL/63NV
         tJFjApYQzfCr6bXKEZcp0poSTlID72pKhmQhPHiosNBuKQyHeIai8NWNuiEIwQSG5YE/
         dq0A==
X-Forwarded-Encrypted: i=1; AL+hErEHpHrLQeDeq63SdKFS5B19945Yi4RbrlOoeuB6ZbZVFiGm5IZy00x6dvpLM7cYf8hfJAE4ZEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcqUPjfjTvhI8eZCeVI9CUzHjEFf5Or2guW5iPYtB8JQiIVwrG
	b4IMjATxKeKSrfFXxOLgHVD0soB1XQFQpLbeJwPZRBOm7a6FbtDTDObLc6KYlf0Kg6Mk0NDcx3l
	SYSJE25fUPw==
X-Received: from qvbna2.prod.google.com ([2002:a05:6214:2d42:b0:923:b615:d53b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5f04:b0:921:dfcf:981a
 with SMTP id 6a1803df08f44-92471d240famr52328176d6.42.1797729430669; Sat, 19
 Dec 2026 17:17:10 -0800 (PST)
Date: Sat, 19 Dec 2026 20:17:10 -0500
In-Reply-To: <179772730472.3147.4282749215905339617@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216032654.2892229-4-shaojijie@huawei.com> <179772730472.3147.4282749215905339617@kernel.org>
Message-ID: <willemb.719792063a97@google.com>
Subject: Re: [PATCH net-next 3/3] net: hibmcge: add RX recovery via RX_DROP interrupt
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, shaojijie@huawei.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, andrew+netdev@lunn.ch, shenjian15@huawei.com, 
	liuyonglong@huawei.com, chenhao418@huawei.com, yangshuaisong@h-partners.com, 
	ningwei15@huawei.com, fengzheng6@huawei.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 2 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] net: hibmcge: unmasked RX_DROP IRQ and no OOM backoff cause IRQ
>   storm

Follow one of the common patterns in other drivers:

- Allocate a new buffer before sending an skb up the stack.
  On allocation failure, post this buffer back and drop the packet.

- Schedule napi from some delayed worker, without NIC HW IRQ.
  hibmcge already runs a periodic task, though at 1 sec interval

- Tell napi to repoll immediately, though that can cause frequent
  rescheduling.

Please also take a look at the other Sashiko findings for v2.

pw-bot: cr

