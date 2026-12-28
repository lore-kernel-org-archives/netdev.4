Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471317;
	b=Hd3sd1OJikgXmhjw1JE1+OR/4auUHwhbzUZj2aySNy11/34lCzotf3mGCzozrfL8Cgpg
	 gl2OgIB6fj845nyNXIxzK12lRANiYMWG50fVJMRMdYCxVYCZDr1jRVqkqIz6DSiq4s4Y1
	 fl9rVcEnshZ319BcPoAchORUD/VpMqggaoyrwB34jFC3i/B99zeFqQfdvyoIP5DmdXhmo
	 uRUe+bOvGt1MoVBUWJOhusX+hCEJrtJUa3C1UoMZzdNb4c6WCuXp4w07AAL/iyzlR6UXS
	 uznF6io8vpOyi1kqv41AoaDyTHC3Ryv58YKDDZEz1oL4CJxcJaK7vt24E3NwZVoagNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OzUkBBNiCfubkTgL7TTP0l5BaSVXqXDpiwgEutagKnw=;
	b=G42oujsGPSmgpFoOUu676/XtHvFX75k/pqQZ1Mn77D2OT9OS/+Vq8nUs9B5A4Q4vAriC
	 wadbsyroA7hyBE4m+VwTvdIyJNOu+zT8SNS2LGoxwwY79RyzmQP7rJ1aghIXtrF2ND44P
	 sC2a8QoYNLl0swonMHolMOqeMkCStsfXos+P1Q+a2WU31TpBqv/QGmwJd7SDl6SUHYEYU
	 t31A1MZDtBJToDXOKaHwG6FZrZzDwnDrPZX8mP6xPfQGHbnupQLymebz0I70X+eTl1R7R
	 DD7ZwAHNTzrDQfGS0tKFHOAOwAXuGPNEUnhcNlpMx9Eoharz5/BykmUfMHjtcg6D6MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xq+mCKhu;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C04606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 15:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C04606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xq+mCKhu
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f738ca2c22so31932435ad.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798471316; x=1799076116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OzUkBBNiCfubkTgL7TTP0l5BaSVXqXDpiwgEutagKnw=;
        b=xq+mCKhuhlW4dOkK9WyWvhs8uFMctA4EVDnQI5KG4cVkdbursEjkaHHJ53c0r28HYZ
         s/8YgqKwNjeVdSY+Vw8h9lvuWqmarEeznkLy+nsq6Hm532HaIFDJ848rNeV26TN87Bq7
         8e7pwwuLDrpj9d8mlkRCehTioznHyvl6mmJyPTiJHu/m6x+MeXPKExhNLM31DgscyU52
         LLG2/pJTApLi+JZhM5vkxGojTJjbfkG6eYmcBkNshPsC13l8VPRqYEbcmXDuY3dsaYd8
         VVlgvrt4SA5cJCZoF0myLa0it2EbXbtiW184mmrNDKhFOGqsdWpx/kKDMR45NJcfRKTm
         KGag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471316; x=1799076116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OzUkBBNiCfubkTgL7TTP0l5BaSVXqXDpiwgEutagKnw=;
        b=OGATMfI34KOG50P7f5C8ZYkCmW5KyfdXnajLgk+qRFP23PQSUVft4uVE9sKCxjE0Bh
         kqW7687LcVNfwEgMlwpTsAeVPM6sLh2mj9sN+eNY1lUyFP0BFgnrxpCjWK/YMkVWGMRM
         W9IM4/nPbLh0BCL5zYUvNjb8zprU+GM2dZNr3aLM32b+MGKZ1keziKd9tOUwxNX9GIG6
         vPJzu0Gk/xWOG+9Vs8H4IvcjxZEY8hYCtsP/KO0BjIM0+9ColQ6NODgyaQ41lYNWLHpP
         6XYKttHyZMNbTgawsUc/m74M7mU++2+rjKYG973KzTTDp2rVxexfQmh7EsA5vjTFvWvn
         zY0w==
X-Forwarded-Encrypted: i=1; AL+hErHG7m2PmDrqGXqovG3MPzmCEpatCpnxvdxL+PrFjFZ5zgBjdSjQ/O08jfEnbtVbu7p2KljGJVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvJhlaxtOo0JsFC7e3s3dAK5DcsJ9/exxmx7ooVAXyCz95UsEy
	9kXoLuekFRKDN97upTzkAlVvNZA0KVqZDAP988LPNRrtgfynbYiQs92F
X-Gm-Gg: AZFdTZdgy7GIyfZiY5eecD72Pa0DTobOhIXKwdTqkIOQNDEPHdGJESJuDqyN3Jl2QJg
	3feoj0bgRqZ/9Gmvu9lylePvu3Tp0I4PFTioPNB1XdXOE+HG6/EKocy5xbNr4fF/MZusO+3QUoV
	pUhJmot3kEI+8g/Bw3y9VcsELJizBR7/hWlYtR///0wZXxJJaX0NvKFPKEYTOybe47Z23DCxkw1
	bVFe9kk27KRGo9akfzt3sKIirJuTGuGN58BAQauryNbYibgas8yIcHeFH9doRaXKCimINPKplUZ
	RTBl1w385CZ2dYUlCPidwFTp1yAtB4fdtNGfzg/UXSUAkQeiyeh0Y4njQ8kdnymg+b74Q6sl/YI
	XoE1a+8JtxGUOt9zfASVtBH9Q+jmarx0o9RwuNiCl9RCpiK/qNGyU0oUTblUojs2hmuRKEZiz+h
	bT/WJPIzQnpBVkBGAvAu5ZoD+3I6Ni0f7B0obR2P1088ZeQrZco9imKjV06Pccuy3PKEeziXNa5
	kQHGUb60pO1tYig7VY5EXXxv0DphAprOcUZezj4CNmWbGbWu0z8a6CGqfJ9ejRKrNJIaM8SRXgk
	LqHzYA74PNuEsxM3qW5w0omE1zrkgdOXInr4Qhh5BM1Pqrtdf7sfuO82GkRpZz7sAw==
X-Received: by 2002:a17:902:ce01:b0:2f7:6094:2dba with SMTP id d9443c01a7336-2f772373407mr168927875ad.57.1798471316513;
        Mon, 28 Dec 2026 07:21:56 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f76c346984sm135667845ad.43.2026.12.28.07.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:21:56 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Victor Nogueira <victor@mojatatu.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net/sched: sch_frag: fix use-after-free when fragmentation is nested
Date: Tue, 29 Dec 2026 00:21:26 +0900
Message-ID: <20261228152126.1660-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <18a2a619-7896-4d16-b160-eb388eb693ab@mojatatu.com>
References: <18a2a619-7896-4d16-b160-eb388eb693ab@mojatatu.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 28/12/2026 Victor Nogueira wrote:
> I believe this one was already fixed by Jamal in net:
> [...]
> Can you test your reproducer against net?

Yes, it is the same bug, and 11329569f37b fixes it. I had only checked
mainline and stable, not net. Sorry for the duplicate.

I ran the reproducer in QEMU on net main (38541e187605):

- with 11329569f37b: no KASAN report, it runs to the end, also on
  PREEMPT_RT.
- with only that commit reverted: KASAN reports the use-after-free in
  dst_release() again, and PREEMPT_RT hangs after the recursive locking
  report.

Please drop my patch.

One thing that may matter for stable: without the fix this is not only a
wrong header or a deadlock. The nested call can drop the last reference to
the dst that the outer fragments then use, so an unprivileged user with a
network namespace gets a use-after-free write.

This was tested and written with the help of an AI assistant (Claude).

Thanks,
Minjun
