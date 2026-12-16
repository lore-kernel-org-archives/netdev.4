Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797430611;
	b=qxAdik3Nx30PDzRCvnP23R34xcdgynGC2Nqkz8RnhIii4sLDXgBu/znrKpd1vsIsNL1m
	 yzCqy/OD0XaziA6l4DRtl3oUJqzOb7szn7u78uB/huQLWXrtCqUTLnFYhPszcnSFBK/Ch
	 JxC/zOlyZhKLOTagS8z/RJuisCw0hdrWh7jlh/KNGNrlwnaCY7Hpn5n86DkzIVtlG7LCr
	 ZpLqDf1lxXB0GJm1+XxVKqWMGbc9FzKdpkQbQJ+F9Oi66K2m+b2B9Mty4DJGcDgcOBkFj
	 o9rJJ66GnxVmV+fvavdb8MzKDTm9wOX+EWPRAg3JHy9oXLRjjZCssRrZoAn85idHQJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9+WzaSVptMUp6URAYvP0Xzb84N0v/TFIvdMVWqEsxls=;
	b=iKm1o9s5iy6H6I4NJczngB2vXhjb36uABW+ComjiCdfnzff6FJoGN1wZXZaCIvIPq0L9
	 8ll1yEqh2FrEWhWprzJih7LWFqhydTcsBjWUFPIc4Uxq2b5Hw1VVTnGz5B25Obgg7F0hB
	 fKfBYkNxfTCYpotnJvxG0y13Y1rZkiKV3NQlVb9FkAMdtLTrrC2iQPSlvpjNe+/GXIB2l
	 fUvqlCJR3AmlxNdK1Y+ZMDwTlBY+Ce/n8SgPgPnPx0DU9Ka4qjXHStQdqpuZxPNbGrvfG
	 fRCdUKnWfSOwoROc3Vo688K7Ocl5l1iONtJM80Y0YL8rvscBU8Yw2EYQL1pL6L2A/hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyRwpG72;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A59606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A59606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyRwpG72
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so2334467a12.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:16:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797430609; cv=none;
        d=google.com; s=arc-20260327;
        b=YDnKEYzU+zV3KJ/x3o7FjTfl+8r0nNiRNy/op1zzWKo7Ej/A9F5xa/FaloMP6gJ3Ei
         phinuE0bSeV2YTWeqCIrioPXdwGxqO3/JH+bW6oyP5QanDhAQ95lraF7+W5exZrZTiWS
         FaOodyjw/GdDHXNwdXJOGG6dR6TKJqRpfpOssN7IZbxejIMTunJY39ihOzqiBMD0Km2G
         StwCwzmD4r+GJrjK6+Az9AXPr6YuS1Vxzm5c8ymTBZ9XVSBGEdb2/6L/2WdlBV3+Zonm
         pliiWthtc5k2PSsGAsFaWz6ErBUhj0ssPzxzH3JK9SZMfQWxo9bQPWoUJXq3pi46v45u
         +Mug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9+WzaSVptMUp6URAYvP0Xzb84N0v/TFIvdMVWqEsxls=;
        fh=G0LHXlBQctoEnyTNW2giGtr9i8Z8/343hKQXVSjM3w0=;
        b=ekaPFmd9Lmnl5gG4J50ifBn7McMGxN7gcmWbsz0/+FrdkTlOMpgp480OZUTYAyvxFH
         gNJ0wg7XO/Hbxh0xsXgpjYGYjWYSb0aGZuzHedTJ5dADHix7JrqrVNNdHw3zObVxbzrh
         TsS8/3lUrZDNAuoPSwJNeEqIaTt6D2kRkyLDMY6LJ286jh/GaPPpDSgXFtwlk5xbbeG1
         WC8rrBoMHs5Dn9OsR0ghP0zEE6SE/MC0vhdFmwDtWL/pPgi2meoucSh9Xulh5ZS0j/xJ
         8f/VVloda5Dz0IZIBm33XW6QlKyJgn5QuMxMTGGS2cs8tJc2wJvjfbbyTupWs2cxGxDQ
         Cvzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430609; x=1798035409; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9+WzaSVptMUp6URAYvP0Xzb84N0v/TFIvdMVWqEsxls=;
        b=cyRwpG72GkSs30wGDadCoYoORE5TLxLI2XvgWE9WXRkAziXKpXIO7bVRJaMHKJ0sTu
         H7PdTLJAwtr4cJbdUp6e+dzXhubqS/LASrptN4YQYxZXzgpofEFf/+YG9ZnM2Y2rgu5Q
         Z/ZYVU2FwexvXv3xOTqye3wqZ8k13JVJq0qwdQONhCTSya9O7XY2lTuvTq5OegACi8Af
         6EHCadcLua/p57/BRh6aovxAzze0R7SA96Y3ywlH+r1ig+bwn/Cn5BdNpoeXAAli1p4g
         M4qVrvkHDkerkr44ofylWYI1ZXiOPuillqeazR1NiQvzaqV+IcToQMcHyTwZnaEBfW14
         5ojg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430609; x=1798035409;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9+WzaSVptMUp6URAYvP0Xzb84N0v/TFIvdMVWqEsxls=;
        b=qwEuaq3DedYlmqDgUZjXbob/puudbAbNpWgeRWDw3yqND9hBKOkJ/Bnt1xQUQ0uQDI
         rzs4qFLJhCIxo+kpXMNE0L1U6eeaDt16mvfvZvt1xSgSzshxIROc79XpfEjpVtzFn4zv
         SR0XCU90IqWwFvdbSFRXQY9Fsd8oJcp6HvqDIgsjB604++OutdSPbhlBKNKT9OIpxq8a
         9l+OwTIv3f9XVn4Vt586dWc973wNyLsiMyU8bJx35C+RAwmNme+DPCXGxYPvdejJtHy7
         RcHw2t7HhP0LO6Q44VN6yxRluqO/kTwsOdkC1lN95gdTIrp8Cxvc3yshDGnN0cb0euu7
         lPWg==
X-Forwarded-Encrypted: i=1; AL+hErEwroy8FqQDhG7q5nSSgflGHL0gMa3JYTx5AyulwJ+nLO7YIssuyB5A86iCvlEIPOCPRZxgvEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvwYjTekr0KrnVmQECQRSBwnn+2j3/K5GoY+VD5r+F/J7xH8o4
	2Tau9YvwyWK8rNrnQi4mef2DPnmua6OaZM7E9iAfSAcoGVkneAFZmpGhbmahstBHfqfNE/EUGq9
	4v2Nleuh9pw8EoGCQC2Y6CZkalbP8014=
X-Gm-Gg: AZFdTZd0T9bnwYIIAtDqD5aJn5Msq5ul04Pftt6CQfZDCMtOKfx0hE7locOenjT6Pv8
	xJ9cdYYKFRaljMhosM9rsBHzrnAZqdjJiVx3kD5NodaBgLbaoL454/g6QC5NELCH7OndUGWG1pB
	FL+rR4egl7mf719YDEcCU4r10fCEx5Eq2H6+SA9w14kdneQz+pi64ulzh08J2yu3b+GUhU/tw+b
	ky0PiVs9/itjk9v0BbknGuponk8sSSLSAJfxsm8zhMtY+CPw8YsXw4UaObpjcMjHxrErkjENeFm
	jp+qIoTZckXVM1RybDCwO2DOMXNRlMYBdi76tc+kggGZvr34Xal0xDCAGvrYiHNjbwbbC/AMXIf
	YJyDalnIN3qW7V//F+fWipbXolQDUDjJLF48xGSk2oc7z+QnsooxfRhtBGns=
X-Received: by 2002:a05:6402:2b91:b0:6b4:2960:d38e with SMTP id
 4fb4d7f45d1cf-6c933ccc5d3mr2127352a12.26.1797430608895; Wed, 16 Dec 2026
 06:16:48 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213065447.56333-1-juanagusnicco@gmail.com> <179742583280.3136.8660376677476921165@kernel.org>
In-Reply-To: <179742583280.3136.8660376677476921165@kernel.org>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Wed, 16 Dec 2026 09:16:37 -0500
X-Gm-Features: Aa3M54o1WAsjybntcenKfdct1MSgQympfVfG5Sxw3SmrzV-_xsw7KL2hm1gmKnw
Message-ID: <CACQ4AcgMYuQgcSKyAZAfi+TgBQjNruYL--PjmAUdUWFyG_VRUw@mail.gmail.com>
Subject: Re: [PATCH net] tcp: fix IPv4/IPv6 type confusion on receive
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, willemb@google.com, ncardwell@google.com, 
	kuniyu@google.com, dsahern@kernel.org, idosch@nvidia.com, 
	martineau@kernel.org, dtatulea@nvidia.com, zhilinz@nebusec.ai, 
	alice.kernel@fastmail.im, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 2 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The patch leaves an IPv6 receive path that can still reach
>  v4-mapped TCP sockets: the ICMPv6 error handler.
> - [High] The IPv4-to-native-IPv6 direction of the same receive type
>  confusion is not closed.

Both are real, pre-existing, and not changed by this patch. As the
notes say, this patch and the ICMPv4 one fix the paths with remote
memory safety impact on default configuration. These two have none:

- tcp_v6_err(): on a default configuration the worst outcome is a
  connection sending 0.0.0.0 -> 0.0.0.0. Memory corruption needs a
  nexthop-object IPv6 route.
- IPv4 to native IPv6: the segments must come from 127.0.0.6, which is
  dropped off-box by default, so this is local only.

Both are among the similar bugs the notes mention; I will send fixes
for them separately.

The ICMPv4 patch mentioned in the notes is now at v3:
https://lore.kernel.org/all/20261216080634.11985-1-juanagusnicco@gmail.com/
