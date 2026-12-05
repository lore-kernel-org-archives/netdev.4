Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796442914;
	b=WOiU6xtXCx7JyUPCoBW/Vg7v0BirDWr0PII1lXRXIFsunpwwfNFu7+cguU6ws/FroU1+
	 GDu3W408fZdh1zaXmZqcJkpNBMHLk77nncwNSCpk6ulrlr6M3d2HWeTdpb+xQJpjF/k2f
	 LC16e/5v4Shx2Idd2WBM4onZpWyv+weGHs11ng6QDHtchFDm1qabysyPe+psua8/kEAZe
	 7UNrnM2cGzlSzHVgo1/czV73VVmlsS0BJW/OEGVYSTZ2kK3RAm1Fv8xohPCptWnQ5gmd2
	 DjvU7adzl6pqh4rtoxRbpqIpLyXeI+ATwrkgAlojR5HKjSwNQoxZ4kLoGR8pAtY+B2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TSC8t2IinID/S1rJYlxSRy/QsBJ73UQPZN1waZrncb8=;
	b=V7GDnK9wqb42Fg4mer/Je0QR259z3TE2WNEx2MlJMhO8UKKdKvmC6RLKMnOuf8EsPsH/
	 SZTw7jBVAQZh7BP2v+d44bm19iED+FxbgrRDkkOfqoNuVoFh6ECP3GMF3KIA8cDovWUDi
	 paBhy/7otw+l3ylG4vJXfZNqG/9SuL6Ub0K9tBfVlgrwBTRXCasDR5mrXg/uOprI5qOc8
	 ayEN7NGCpw7dw2FZgQ5PUDVzT0sydf6mvXBWFqQLUnhIHptW3UbhQYE5JeflySCgdq8OB
	 XVAeV3RuQFOOUIcOP/Tq/Udg4Lb9wyYxeSiOm2Sc80x8Vli/iaaSykpYF8G1nXN1aZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YtQcu1mx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBCF606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 03:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDBCF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YtQcu1mx
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c344258d79so2363846e87.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 19:55:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796442912; cv=none;
        d=google.com; s=arc-20260327;
        b=bt5uUUKiSYreJbkKrc3j+v7NVMWkXw59FGWVUbUBE700BnZr3ww0Q5gWt2uOlRZL3A
         L3Ilya5nvpFYchQmpkHGa0XuBcbscuhL86K3gmpEe90fP239HgJnlDPCyJnyn622f/6o
         /bzIMjsTQ7W/IJyBgR8qecc4Ly4/KWO8glcfhPZ20smjZ+wcXLpOvXqNPiDQoVXZcxZE
         H5YNRet0ck9JIWnlNzlx6g59U54SO8KfxXpklXTu9tcp6sUxzlF3T5Q0JMEOymaeZACP
         oC9xQJCsMZMjpsAGIzngLLXvf+xfdx8SMcDiN4oWcNn9kqbS9XrGHu22HmhXG7yfYcOS
         HHxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TSC8t2IinID/S1rJYlxSRy/QsBJ73UQPZN1waZrncb8=;
        fh=mkZhRw6Gqu8pBjyZtG53OKmb4C9UQ2VcotDgysNEpi4=;
        b=Alkh2qmMZJI7E/Zrw2TA/OW4eSvSWdwA3kb0/SQOxMJLTehrHGcBjBJmTri+F+95KT
         /lqsDkbAUFgo6U/qN0FI/TyoXhSWIjumetfpl+xoZ7oyKDk/OMD47ZzABsBnOXDiZ41g
         kACtHfYjCNUQTvvomIav2osWOnGg3H5CpX5HOd63UE3EPVA9l5gVoztm54sXk2dCLCCp
         zx3rsniCJgg0qydLuyPQpSvTwj74i9EaDZmmzjIGnbEpaN1gndUWkthzg6RHukVVkHJ4
         GWiIa3OMV1kXxX6ZRQIMM/s1BI/lLc0uRZD+PZhwJY/iKg2YVCn1gHQ4y5NQDK7e1C7m
         61eA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442912; x=1797047712; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TSC8t2IinID/S1rJYlxSRy/QsBJ73UQPZN1waZrncb8=;
        b=YtQcu1mx8p+SoQhXEpMgQOisqpXP3LyAt07cJ0oxXB1CSCYTfRXK84ncsFigjcsqox
         HDa4GWN9vinde++TOsm8yjaR7mu5jQbn0mpNOW9thu3ZsL0DXrYoUo8JmTgYqc0AUJSN
         L3Qt6oartZZj1v5eb9bg+5iTmtUBlQAmRUBreBbJBc+UKWmtJybuWyuyTOJxfuNujypF
         HK2bfmvBCS9AuvN/gNpQv1jPL44cUFugAgluwiWaysdIM+uic91NaMh7vCxR/AJL0eNG
         1eAh1sH12raRTgLApVm3jBem7WumohB7bw4sUP/0oyN3XDsk9wpXFAW6k5gcnQpr/zKq
         N1OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442912; x=1797047712;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TSC8t2IinID/S1rJYlxSRy/QsBJ73UQPZN1waZrncb8=;
        b=2x2Co/va6Ofl1i5nHAoJtxDzfoGiujZOuGoG8NElJ8TzwW9Emd55lk320YgM6GFIzP
         llJF9ySoGqxLbGJv2KhoU8RAA+g9qHUxb9ehWmQBttOOaO6i5sc9A/J2mMDYcfZhR/bg
         qGkw8rwZoKgMadDQ7ml14aKcTk1ahtrvvQ3ZbUQl06PpMlOTUl3MXbkgVOLUPyVnZSX3
         Dclwt4H0tgrvi/TB66icHisdC0/z3xZJYQPFDVpvvmY6qCoWcUQ4fNFOeaYZKBPTb/wP
         QqaD7RCU2knUVUFhyzBUucBaVfnF3Lfk/3dnWSc7N7yckUqd8hQrAF6U6KPmuSN73Qyu
         NBVw==
X-Forwarded-Encrypted: i=1; AL+hErHmZHd5oJscd1s+gp6nlZDnOooiDNIXLLY9CLI3V+mf9Wap8qzEUEYEf957ilh5c2+qLDPhZ6U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4YjHfZUtL6XtRNTIh7EdgfBEbMubx+S6nLT+1o+C4t9rowJ0k
	gQ6m9jMQOLwHmxqEktx1iKpT3xpGH42LS6PUhInBS43c0pG2wZlSV61DXafaEI/MFfomS29PddF
	fCqpNrE+fts3L9eTtI6EPV71lf7JfTxk=
X-Gm-Gg: AZFdTZem6Rm6+4gfulJf6K6aKz/nRdO3fHsoRUFlg0Ivmv7aH5C96oZdzg/ki9crJDe
	OCYq6kKCWJ0vQEEMNisvDY/WVJFxaL0NYF69EqDwLNCOKUTK+Pplh3Doc51dtdV4u4lqWoRnrTR
	xw5BRWbB0D87uclXUk4+11F+1hWj5J+3dXj6QzguGvXyuV5KRd2zAv2tXSjODsKQ3yLKxQfUu3P
	kH2MH34rVfFMGfFZiCDUHfHxVP+FNjqhFSa4347SczyNX6jUBbiTNIEpmwKxWmjdrsjnh76JX0S
	VAfddsIcCqgl7+tKXyEeKfBtcQXVDwv0N8rghtmvrAkpUgmlbHxasAf/3VoCkaG9IHOsa/Z3++v
	gtNKuhX51ZtOTa+x3Q3YSjmvkXXILH6Kw5rjxTg==
X-Received: by 2002:a05:6512:b86:b0:5c1:a96d:9120 with SMTP id
 2adb3069b0e04-5c3861c6ad7mr869110e87.19.1796442911738; Fri, 04 Dec 2026
 19:55:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126141137.1261866-1-graypanda.inzag@gmail.com> <31bc4b3f-5ffc-4a31-861a-48e00051a0e0@redhat.com>
In-Reply-To: <31bc4b3f-5ffc-4a31-861a-48e00051a0e0@redhat.com>
From: Junyoung Jang <graypanda.inzag@gmail.com>
Date: Sat, 5 Dec 2026 12:55:00 +0900
X-Gm-Features: Aa3M54oKqasCvPNe2gwEcHjBntnoXsQQ6n_TzvHq_lABNQ8YIlzKfQIrzCmYV1I
Message-ID: <CAO7ntTSoMDCs3kBHTv56q=Vsq8+vLjQjUQCM9BiN6Np2MHwabA@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: sch_choke: fix skb leak on packet ring wrap
To: Paolo Abeni <pabeni@redhat.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Gwanhyun Lee <gwanhyunlee@gmail.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 11/26/26 20:19, Paolo Abeni wrote:
> On 11/26/26 15:11, Junyoung Jang wrote:
...
> Sashiko noted the above causes a behavior change:
>
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261126141137.1261866-1-graypanda.inzag@gmail.com
>
> and I think we should avoid it.

Thanks for pointing this out. I just sent v2, which sizes the ring for
holes and compacts live entries before wrap so admissions below
q->limit are preserved:

https://lore.kernel.org/netdev/20261205035232.2243251-1-graypanda.inzag@gmail.com/
