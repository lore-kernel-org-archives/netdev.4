Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175703;
	b=EErEKX+cKsKS1uZ6jg/0vuXBrn/S6WNo7yCZ9fylTHJDmzBKw6I4j/ZLEu7llqaY1me/
	 WW9OhTT1Df3GnuH7eziu7TucUXT8Q5p2EjAXb2zBfp987fuTbAbOpo/XloXaID6yPYzz8
	 zHgnRVWD3bz+HSbZIksOSKrAwZB1AgDN3p2teQOamwrUZnDklN818qgNwgetIuPEw51rb
	 Hp7hAdtluJ5fe8zbwf0j3pQRsVvCt3oNWZCRtjBi85d9xs8dDdbuEIpPdFU9aPsfdLDfS
	 oLSDn6B8IB97HzYZI1vqWINCLgBss0e9iiv/NIsZ1eNB6wVTt2sjMXwTM9/I3cp77mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=V4AxkktINZCnv+zL2UuOFapTBaWH5Sy2/SIsNsy9iGI=;
	b=MPRHmOg/XvcjHh3JhTY4cAxxSDRBCsNbnXpNnqS0LpkztcBrpVdsXXsthCdi0F2tEXaG
	 zEbDYW9gyk32FHznXKW1dnMJviJZ9bAhsSI+FgLmbg33ajGxc5queANovDDtEdR8IhxRa
	 wlIpl/I0CY2001j8lBq3f00e5spidqz4Kpf+2/pklV48ZO+myac9hZ6Ayp2/agqv1pgTR
	 CEKrJBCFFB0+wfpT0JPB3438bP1V6wRuAwqV+lsWCFfmkvqOtmCKhiD6Y8kGEBdQ5gEkw
	 EoP+r4Y9fED6kOJ+to2RYYg3dD5rgljsevugGOIStStFxAkpFx2yYeR8+JYB3lfVC3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0iThfPW;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10145606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10145606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0iThfPW
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1311602f8f.2
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 07:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175701; x=1797780501; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=V4AxkktINZCnv+zL2UuOFapTBaWH5Sy2/SIsNsy9iGI=;
        b=J0iThfPWDa7s1oJaeDxLtK/KEGWfgufftc0JPv+7n/v9fZvWO1dRbPwdOSX3tPcTlv
         LMyXHFEnioaM0IBlGGdn0Udmav+DZD5LN/vSPfSqGhEA3m7D5/wRVXH+GnB3+AosZsuW
         9cd0oCI+513Fs3KuuCyKVVkAXXKTQXIE0YfIO6bGLKrh/pCuvTpgvm2HaxPY/UsKVcQ7
         ZTV/vx4nnlTqFqlf1NvDM9WkiUBtkM4XZKhThNRChhJy6s4+ZqEknTSSgSx5G6qGdfft
         SwNNKvgKf4WZIsP1b+QCCwI8RDDisMqLBgolBeil+F8uiasmi6SwK/d+csEiABaey+9p
         5Msw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175701; x=1797780501;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4AxkktINZCnv+zL2UuOFapTBaWH5Sy2/SIsNsy9iGI=;
        b=jWjtAQ4xDz2EZVG9wTlHLLS1n0xmPysmavnYMJLveVvAaOqTm8MPXieadi+dROvy1N
         3KbBR7EPqM2ckEXwLkG7nO00GzmJeZNrFPLK+RKr0I1LZ1O7+SflvnkbPq+D4pYnVC51
         1urBFRK4C+UvenekRw6ZahmR8aQy89LY7+IOgdNmNZC4MeSga8GfhKEmF6HzfRELOsgp
         h4P4ix5YOy7N7KDHOFa3ClXTllKFAxQUYOyD+/m6PL77F0msDvI51XSD6OeejsVIAYj3
         ae/zF7uQkWN/5PqN9k6uUPhDh6Voz8VsQvnUu3Bcx7xfST2jOavvHqvDKestvWgt89pJ
         Y+2A==
X-Gm-Message-State: AB4q+uFRZwDB6JWOTunc7MyhQCVm6XCgu320RKN4vKeiWagISHz0w1sI
	G5CzQThOMOj9FoKhjvh35YowYFhN6ck6hdo3bOI0lXUd1y9u8Dq8hm37
X-Gm-Gg: AZFdTZcdJfy0qM+QO/j9ecHyIgOECyk8vPnT6M9q1hW7FhQvkxXFniHsoNVaaLpeYQ5
	OCROyWT9j64XSjJY69j2ptAmt8wtNj9rML+686kr+AuLYu1VmHA9dhTjHpQfl57IX2BrehzDKiT
	i6zsAAnzj9nwCKOgtUM86p3ve5rc2lc2pug06lBsikDcbKdQe/DC9enxiyhEB0LOUShXvTBOwXX
	jpb/lrE8nrgISdWC+U4WjrML5EpXxF0tl7voUTi+jGnu2ub2VfuGJOS7xcj4hDZKgOsmXFM7Cpz
	V8WHcFGsemBs96bqC0Xnh1jip4KFRjfcq5FlbFiDt9ntYeZmBD3UWXruHoR8+FdS+kjeEm8KQYL
	SnXeVyomuhpb0GOjcb8umhty3izM2FLKRQECZ45LhI77tcACUtN6AlJG7zwgBwF/2e5LwxTLy2s
	SomC/lkh4bXgrahyN3KgF6OrOhJuiPjrAD7LLqT6llxW0gohe0nN/mbj3VO7K0D5xFQlrgKtnIB
	4btrX9LdC0Px0qESoSh7reNWIjUyXXSb95P+GIGys61mLYIjn8HhPJA9w3r+eIHxqMMDWzSJOYk
	GelciAS67VCI75Sgsgi2pE0Idt0e/95/aOyq
X-Received: by 2002:a05:6000:184d:b0:487:b50:101c with SMTP id ffacd0b85a97d-4e555145bc1mr5249601f8f.5.1797175701260;
        Sun, 13 Dec 2026 07:28:21 -0800 (PST)
Received: from smtpclient.apple ([45.128.223.51])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209450sm4190493f8f.17.2026.12.13.07.28.14
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 07:28:20 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH net v6 1/2] net/sched: cbs: use signed 64-bit math for
 BYTES_PER_KBIT conversions
From: Jack Wang <163wangjack@gmail.com>
In-Reply-To: <179716596537.3136.4026353927045629898@kernel.org>
Date: Sun, 13 Dec 2026 23:28:02 +0800
Cc: netdev@vger.kernel.org,
 andriy.shevchenko@linux.intel.com,
 davem@davemloft.net,
 david.laight.linux@gmail.com,
 edumazet@google.com,
 esalomatkina@ispras.ru,
 horms@kernel.org,
 jesus.sanchez-palencia@intel.com,
 jhs@mojatatu.com,
 jiri@resnulli.us,
 kuba@kernel.org,
 linux-kernel@vger.kernel.org,
 pabeni@redhat.com,
 victor@mojatatu.com,
 vinicius.gomes@intel.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <57D5A616-4BEF-4478-BCA1-4FC731FA20F9@gmail.com>
References: <20261209121301.66308-2-163wangjack@gmail.com>
 <179716596537.3136.4026353927045629898@kernel.org>
To: netdev-bot+sashiko@kernel.org
X-Mailer: Apple Mail (2.3864.600.51.1.1)


> - [Medium] This patch does not finish making software CBS correct on
>  ILP32.
>=20

Noted in the cover letter, Mohamed Dawod is doing this fix.

> Pre-existing issues:
> - [High] cbs_change() in net/sched/sch_cbs.c (lines 406-409) stores =
the
>  user-supplied idleslope, sendslope, locredit and hicredit from=E2=80=A6=


Jamal already pointed this out before, as noted in cover letter, I'll do =
this in a separate patch

Thanks,
JW
