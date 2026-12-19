Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677842;
	b=jSoRrRLHMVr5mqLniholC/a2cFANaRWcowHHock5kYJBrN88n4as1w72fNEwxFfmZCb2
	 4xPfVdKH2PFeO6ah7OD/mrl96vNavmTd3sy2LIweWOrMQRzt30MT9dXjJFICRBb6rZ1xf
	 Nj6LLdnq/G+nzvviDtCLtQ8VIwNLHHpsW22lEqyAvfcswH1T+l4Dc2abRClp0i8c7edA9
	 DQANiVIETySV1rbtm7XQaPz9OpI7dgu1zEbzl5y0lbZl8NmRfhBkU/8QHw+nprR4irNNu
	 q0RBcqz6lkxkpRwgFV2wCOjsyp9IO9/Teu3zDSODMVPXDofwzAQ8XQpRB9SsTTuvjEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MXIaHqE04swzCSIe9XZK7GrldJ3kWEs1PngSuv6qSKk=;
	b=v8kF76OMv35Cx+VAAedmY7hvhPHqPrExwMdKBgSBhTagFgXCKMtkFPPP/P59dWei6mrf
	 WaeQYeMXHJh3tj7d2FSNPjGSLrnqvdd6TLOpIp3rldMcpi/3yNX+9iCj8CfLVSiezXDw6
	 7/YMAoMhdkue7fCxwBJhaeWszK+XlZghiFW+k+WjlK5FbrD8UIMnq+hFFJ8RXHeuvjq0J
	 yJl3pZRoqF2MtwKkHbS6DMieetOz45opO0RIKnCA2mJO5Z59UP+w8yGSB89kxIwTxgcF9
	 xnY4GA6YbvvH4LUZNxvMdIwCvAwTGn+zV9qMx7/73mf/zPMN1ss9HhNRZR4DgBuOSmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azIhlmI2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016AC606A331
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 10:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 016AC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azIhlmI2
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so3058547a12.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 02:57:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797677840; cv=none;
        d=google.com; s=arc-20260327;
        b=kCg2uPTiZmig+B79sY82gGhXg/PQAG7czkcAlDsjUcm5emfkxbDT9V3ThozX+BsijF
         NO6783OrRpl/FaUhP6JZ+ivH8G+L5iicwTnmUzajYk8fU5n9girHKln5c0Lm2rvg6QEQ
         D2J8JvErYAIFuZATlvumEzX2E+e8Vu6nIdXjj1Y7RRL6Q516hIFaP8Az+4hQXgd8eHnz
         PZF5McHgbU51OKipWa/c6utMIzLxfCnpcQcOXE5u5ibBOUjiWbXIOKWO+7te4NAPxHlQ
         HfSA7/JdpdWl+gyT9K7NilY7tiFAER8rNAEW368vm4dD7K/c747RuyuVF06SJadPip+D
         izHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MXIaHqE04swzCSIe9XZK7GrldJ3kWEs1PngSuv6qSKk=;
        fh=cVkbY1A9t6AaQMC2juuOAVYQYk2Xz9Fhxp3Bv30t8ms=;
        b=BSxaMd62uLTOoJq0yfOc5nanQggyTZ/ZQsSVv2wTlovCyodxetcyeUtBLn5n7StZbC
         Y3dNAs326ExqAXaiIQNNpcLdhWaWAxjS/Qf9V5cP6qR4ICRKm17koNlaboni706b/nEj
         JcgPwNCv/z7Y1hPSgxf17N87hAuldjV9ld3eaN+mbHkuShaA47EPTh5lWzDJJ4yffdn1
         ZuGOqTD+F3U47rzY58J23KMkdtg6JepWRKHS9twX01G9hbSk3foEL4GEYNZTRriE4zzR
         7JWXMUq6Kx7hTpKQqJETAPRODcNeUy8Q5TVOOvfiFwKiOKSkhqnQ2tyX8fAYGRRHVjde
         U/QQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797677840; x=1798282640; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MXIaHqE04swzCSIe9XZK7GrldJ3kWEs1PngSuv6qSKk=;
        b=azIhlmI2lBS5GLbXqENw8ZW/gKIsy2gkqPhVoz4nV5Z5aEGUNx+uKd/19Z0eI8x8S5
         NwONXTkgxJ5TkdH/pP3C720MI59E0vsYqFmXG/uVFiZ2ybpkVkw2wMyg6WFC0e8NJC3L
         prJQt5Hjd8bLucdYHw6Y8K0PEfgkXnPz8GiO4BrdKUdseeqxijIV6nZ4EISboYC1eYgu
         szQfbI+XuMO82UqTMUBGIp94OlhzHcIckKw/vVKeVRAAvb8mkOEL6v1vvBcnSpbobWyq
         Lyl1oZSZYejOVj88VAlwaQRkevs9YcUHSFYgxMTCCfDsRQkQuiK9rMvabDqrJToUQBwN
         LYMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797677840; x=1798282640;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MXIaHqE04swzCSIe9XZK7GrldJ3kWEs1PngSuv6qSKk=;
        b=F9zF50XbLbKUOHwGVNlaAnMO4As534Z6zYkGGbgQ7BllK4x5n6EXm8qJHBVnfreMbu
         fbMravqj5sQ2P7CiZlf2++CxGe+AGSTKYl9x0svPqixHjjUETzb29CPMbwcYq/TICF2u
         riBXRqHEQkkhb/2CoEfe7YHYabT10GA/K+rQrHk+5naKcqxrJpv/Ya5nNL+eS6Dmmxje
         xnJ/rnR55eTP+uz4KF8nWsKe3AXGheXmdV209cWm4K40Rxd0VvpEMzYICj568IkH5T7T
         X9VI2V/szzBCv0C9hnYQNTlOOCuYd7+gasMpVobcCqSLmLRJPkuk9cohA8lz3rR30eSq
         2fNA==
X-Forwarded-Encrypted: i=1; AL+hErHVyOH2OvPtH18RRItBk9Va0UJaOZTR3kcQDQsptiislauKPCRjSLYXp71OmQMWBQMDA2zO5MI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9xDrdTovERRqHMjK+0gSrdzo08/3YDaag4iQ+862xAAYxaKCV
	0y2OYjXLk9xxgmW6bFlr5et57izb1Rj06XUOzFkVGQa/0mToaRiQd+O4KUV+XS93I/lFduQ5wut
	mBRoARbOR5aBxRPMThhlp2zsXKabod6I=
X-Gm-Gg: AZFdTZegatVzinWwFau77fQyr7ci0STopOfXD6VYlNC1koeQLRsNUNsDbX5X5JLhEcR
	E1kbP/2pNwlS4onPxbUuhR7Ntzz9AK0Q9ddS585K8HksvylNOTDXNlnlNq1G96ESEbIGR5HpCfz
	nmARDeftDuwly1b7zIjbH5D/4PAKvSYIJVU7kLRcYAik7Y/ZblDaXi20ZTYVNAfhAsMX0fyw64i
	gqmx3YrwZGxeHoLc5e7zDSdq44RKud4Id1NKIXfRyXY0XJu+CWbhxVLX962A4w3oEDQMJ0FQtDB
	QL3zbRJAPCyk7W2Ts64thRjN2W7dLJJCqAL35uRbjsX+psE0RYWc+rdOzsfIUSIu6rOfhVTgeEw
	OybG1qbmjQJom2Xchtqbpz2svgd2Lq2vMJ0ITC8WG4IfYTUUANmcerE9Iwwm8YsTosZ8JG/ko2X
	8Y1Ypc8Hg=
X-Received: by 2002:a05:6402:28c5:b0:6cd:f3b2:8e21 with SMTP id
 4fb4d7f45d1cf-6ce6543ababmr529119a12.38.1797677840075; Sat, 19 Dec 2026
 02:57:20 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217194500.1004935-1-matthewmckeever767@gmail.com> <179753701737.3303.12472617319776034737@kernel.org>
In-Reply-To: <179753701737.3303.12472617319776034737@kernel.org>
From: Matt McKeever <matthewmckeever767@gmail.com>
Date: Sat, 19 Dec 2026 05:56:44 -0500
X-Gm-Features: Aa3M54qJC6YVNOT2Wz2NBjDeeCtwBJzGxkPbeXTRIZKdAdLWkfx7Ayiza4eL6wY
Message-ID: <CAHemDTtj8uAZgykBxhkwKCPQdQcxdAGau_wXRdT1GA==bDSBLQ@mail.gmail.com>
Subject: Re: [PATCH mptcp-net] mptcp: diag: do not dump a released subflow context
To: netdev-bot+sinfo@kernel.org
Cc: matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, dcaratti@redhat.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:50=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

Resending in plain text, since my earlier reply was HTML and did not
reach the lists.

Discovered using static analysis and developed a reproducer with a
KASAN crash. I have discussed the bug privately with the maintainers
and Matthieu confirmed it on his end, and he requested I send the patch
publicly. Let me know if you need anything else!

Best,
Matt
