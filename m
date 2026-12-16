Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391634;
	b=ePfHbDMfMX6kO2FfEUxvVBW0GQJJbzt0mdVt3nLs5LHCx0kQAWv4l73KVdnzO/VFa8xe
	 Dw3tAenF/RN12Dt8J6GdHnJ+i+bPlonW7IGKKL0ann0nVEW3UJsVEqi0dScTt/hsg6fOO
	 FFyAovRCvkAszWKEye6QUndz1GKI4gPFhUCBpxmfqFzwmu8awJXSnzD/txQ+Son4pO7y2
	 zS8CgZdguSmU8ER5V5eJU+SBr66ALIdAoT/YExKaOlFutWyMyA8W88shnZ4QyA79OBiCR
	 NckBjbEUuKj6V9FI+jt2qbfdT6Hdex5sO0aaq20yHzVJMab6kT35AXsvfBcd34Q9d2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=dIuJAOlbu6mPKOo2qG14W2LegNCHgsUIKqhp1AC4TUo=;
	b=j6dQLDOAdOAreLoLxzFtWPZ6uCnpVtg0kNSIVchS9qg2X2G4RYDoxc0v/ZIRlKa0hckW
	 2EG0L748jU0+kmR7VhZijcRm9/tPAaSejcvru7+f8YKKt53AsyR4IdpkYzMSDLeVkTA3O
	 UMb2/CS3Zrm9OgwEc9AN+xJw3fkAgOYNqvXoulX1vlphZiQlQcxpHLMKC5EViEkECkScB
	 KDNADqXlFZj1qIaHa5gCfR1ioBFi53i5Q04rxiNdHes/Z6Abm/IHkTABuUNRwcXre31fN
	 kemiA6eJnIwPoi1jXmp6QgOF2J1nG1v5DujwTX9n48LlQYSZTwnDctDRPJvHzX3iJvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T+WY/7s2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DDA606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DDA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+WY/7s2
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2128826c88.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:27:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797391633; cv=none;
        d=google.com; s=arc-20260327;
        b=HV0DynRTcDvH/sFfr+kQCyhH5J4xu5znOSXxZhCFWtuUXExwgCMScaEcFpvzqrIrfK
         ypXkUcFrR+oOBEjP1WRCXnFS4WoMS5GDwclTQGeOfT8iwOPfBSQ14fGG95YjK5rBph+A
         XpFspZsoD/SN5I7kuNCK96MNbgX9oZtr1mdxoix5YHAFUTr5SLcfZL4AQeHd8AK0aUfT
         MKPY3UcfkJnG3kz4qmBf3+l4pHZgM8Hjs5fV/Ck+HC6ymKpuBiDT9k2tqaQDqV73ND5l
         ZNeGa890T6YvyF8SV+WLL2uxjiyvp9ezn6EkpJRfiy+I/l7Sb8SQoNdNHC1FiKWNykmV
         P70g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=dIuJAOlbu6mPKOo2qG14W2LegNCHgsUIKqhp1AC4TUo=;
        fh=BWsyqhlxORk4W6hGUIqyotno5w+5zihzDjS9U5kbvZ8=;
        b=VE++I7ojY8QXFYJDb3ApPmlCTwMHkj1NWCLZPxXKjWY8K78a2aVyDL65ZbzyQYsKVN
         lJ+Xtdl3ordM96r5o8TxEd0pdm3GObWTEyG5wo/zib4+FZt48QUz9x95TNhlaaudDGjl
         OsL2TXEqwInPinYDh+O46sQhgrO1zwrlI5Zcf2IuDI+IfL3TaPnRwG2xMFtd+fuhfzJ/
         jUH5G+QpJb6+KLu6wIJ70mFKYcuAC92XXu0A/qhAC3px8hJu4BThdDm13lMguQaCCaOo
         013+dKBRJlhel0Ipu3m1yYUXLhxanx/IS8iJ1zXG7nwDaM75X4QH4i6J9LRkCwrTOX6b
         KDcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391633; x=1797996433; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dIuJAOlbu6mPKOo2qG14W2LegNCHgsUIKqhp1AC4TUo=;
        b=T+WY/7s2VaCfqT4D/TFT2WB79qQGJFq4xGqedvv9KBfKVmGlzMsoLYUlqBulUk4tTK
         tN84pk+UDgGc0SigdM9Ou9x1rvnYCv6nO9YY13zpPwq3GO9DCV3SIy6GjQCnMmScWpcW
         avXQAFmzNvClRi/NBgoXdZbjLqDFlDfrmY5FTgrTSFeqJUwoUoWMCrfly7xL2+0xFuIE
         bn9zCjpC8dBSK+nXOG7Gd3BSD/ZSlCW3Vr1iUrUrC+N+iNUEVuxxC1JzlXUsc3KCTF5e
         yuZGjWTdjKN7ZcZiScJf37jbCDIE825YQUMuIjKsL69A/5h8YM03nMW29Ty/ZfnOigJ3
         WwpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391633; x=1797996433;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dIuJAOlbu6mPKOo2qG14W2LegNCHgsUIKqhp1AC4TUo=;
        b=uan0ep5JIduVKMPk3drjLQkgK4jgS/Mnbq75ADNqG15Uww3ystjyI2mxdatZm1aZVO
         jUiHeegpuOHoaxG+I9edh5KbV0OwcJM82Z8I9A4khBGGKwUaJN1LrB5AY65ze5LZbAvf
         ZneS13Jkm3IOO2+r+FdrEEDCDuCa9SRRQjnfMXQQgt6/KCpe8wzZ4HTw3Q3VsLLrmp1w
         VCwLhmiO4DKvdTBBN73wnQmRmPr7eWoQSKZ15/M3yzq8VgswZj27Xa9ZrCh3oiRfGDmg
         JFDZG6P7I6Fo8+W4VZal5qFr8LUzF0dR/FzDTQc9SWZUgsKJ7jgHqgDys+0ZRdbyxDW7
         r6iQ==
X-Forwarded-Encrypted: i=1; AL+hErHz8+n2t5FO1BB3KNFhB5aVFzake18tpQSAMBd9yBqVVOX7JW3ASSVWWyWMpe/j/YUVhJh6/3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxBYRRlDHG/mvy737LH6rqf6wHKPS5u3AaETPpfExxE7n6Iy6/
	lv5jLN28yiz7Amv93WJa6rd/n6u8bVlR9YenTufvqOTr/bgd7dPymVYfTX2k1AFqbPT5Lux/0kA
	i9QOq1Ckn03DM17k5X8fJQRCJzx448PNhu33pF7sMyA==
X-Gm-Gg: AZFdTZc/tnYDyOQsvI93lqLbzaYfwi4223Q/dDNrJCrB4vJkqucWpaYiMXhWCU7Y5yD
	WAJX04nKSSfKQgrm1e/w7qSt6c53euliHNKF5x9jYkd7dHpKDnrzEPQEr/0mabK+YIjilBRcUqE
	8dEigw7GeIMCkPa6tLUGRY08IIAZKm8eUlikhmGvu9B+yGVC3R5ra4UnJ9NU6oiwNwgz322kroG
	IeuMXtGKmhZfWyadXQZq4Z9YbEfSvKauRF/Lp8R7yrepvE8vGvdlVi8nT2f5W0lUkGDNEMaI511
	Jem6M6bNVzxVtDUOYgsfLaWLYNZtohTOrAUdZWF0MIA2QgF2gTzBQpFZs++AH9g0VS+w3lEcBym
	RgQqTgLQsL/Qo0s4exD4aUiPuejfzEDW0AStoaFSTRhFRy+D9nQRFOkyb7CpX2wG0nJ3NNZTBj8
	UlZ5A7
X-Received: by 2002:a05:701a:cb88:20b0:141:5281:8a41 with SMTP id
 a92af1059eb24-1b8ebb0cfd5mr864288c88.9.1797391633134; Tue, 15 Dec 2026
 19:27:13 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 19:27:11 -0800
From: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:27:11 -0800
X-Gm-Features: Aa3M54ruB2nxNbJynF_eIVMdUXyeuQs2FBFA82SqgEsWSIIl1oNtmCvtXomtUW4
Message-ID: <CA+TLk-61DEen-uLmZv4em9-AGUsBpvf80cuQw8ani6pxcCmvrg@mail.gmail.com>
Subject: Re: mv88e6xxx: ATU devlink region snapshot can write past its table
 (code-level, no hardware test)
To: Luke Howard <lukeh@padl.com>
Cc: Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Luke,

Thanks - yes, this is the same issue as the July patch you linked:
https://lists.openwall.net/netdev/2026/07/03/134
I did not know about it when I sent the report.

One addition from my analysis: the region size is declared from
num_databases as well, while num_macs is the total ATU capacity and a
single FID can hold many entries, so sizing only the snapshot table
is not enough. The table and the region should both be sized by
max(num_databases, num_macs), and the walk should fail with -ENOSPC
if it still exceeds the allocation.

Andrew: understood that a report without a patch tends to be ignored.
If Luke's patch is still queued, I am happy to test or refresh it
against current net-next at the code level; I do not have the
hardware for a runtime test.

Regards,
Hanyang Zhou
