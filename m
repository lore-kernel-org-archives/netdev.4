Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728466;
	b=f4tllthakbZ0Gk7VjYQUEdrNqkz7EGNYT5etHMF7nVJicypwl6OmrW5WxJzIQyT1Zu12
	 ytmwziV8Px8BlWoHM72+tVWMZqKasaYIaqdkN/be5fCqfjyjLkN+gH43RoseRo5VM0DGg
	 Mvicl8HePhEvTAxlliQUDE2XvDbBp07SRUOW8gdFfHJb8SrGDjP2Esirmo/q08dhvgVkS
	 Akgu+w4DlWRsQeg6Q/O1R28XcNE8DyntByGV42zrYkCcDciHmmwgSb3YwTuZOazd5ABi+
	 0wRRdayVz7cKi2r7kpIUQtNnKLmOETej90W95M7umF4r4fx5cxKElklA7EbXRkkcgSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=rXISgIzaKAQO4a/hUY90HNwonAnWLRnCMFuB1gK93qY=;
	b=oXT+x4zxW1HlT7zRHqKf9AENb4LSilnMup75F1rfhWgRynoqg1zfkHsmhZ6YQ8vwSRWc
	 nscNF7nfTekuv2aAIkxwdAvjTU7VGlCrh0qSGMgjhKzJ3NPiKHS7nOdesO2neCcArfuhm
	 RxchcFQwe+oSUZz9zblWS7XJADClGWiBeryIU2Q7JxEcIEXZaMum5u6m8oTllpU8wV3rT
	 LIODvaVHkWaWlmGBTfnlmwYWjk4MC6CnUfjeFclekcV9Inn99Gtl4P5yoxcJwJ8Lji8TJ
	 b7allOtDjd5S6FiQvcpZWjkur2M3F8iV83o9v6iQ4hvRn0h+PXBMCa8rAvqXarS6Rhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SVWzomYC;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F1C606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F1C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SVWzomYC
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9525571f5ccso171618785a.3
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797728465; x=1798333265; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rXISgIzaKAQO4a/hUY90HNwonAnWLRnCMFuB1gK93qY=;
        b=SVWzomYC90Vxa8T9WZXRJqnbxyQ3btVh8BM48qnXjnTiDUzFGAi6W4jyKrVoS3gL+C
         xTNiSIjwgd+GDrLKDOMktUyNiOmVnEZ8AalU8d/gmuL5sNlEAXl/RcbtcrewZKOkoePd
         8ztiK0TSV3Js+bjNSJ8ie930xv0LTGOXsTVqSo2TKN24sa+Z+4t+txCJdJsYqEkW01Mw
         YnKeKGW8hPT6T8CRJxfpK5L+3h8ANeUG6lrYPCuqKyTW/7h/FR5N4hBbsaEvakp52QL9
         JnK4IImHzdZtnCliB9JfByOUtuMGCZDCCIXSND79es8xGN1hq1uBG/V5vCYwgSUYsXtj
         QZ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797728465; x=1798333265;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rXISgIzaKAQO4a/hUY90HNwonAnWLRnCMFuB1gK93qY=;
        b=oQKhQSm9htWseel0r/JxhxWJ7zrDd5D1snspPBGGvf4dvinlI31hoBKXVgppaXmd2l
         IxvHBtfTo/Fruo0KyZ087VmBFX3n2kSTpl6PefTxiI7bJOvj0Wn5iBQR6Yh3VerowmTc
         YMBRJvZ8IpyvLKgHzK8VLL0dAkmZanFZ7Zehnqi1hv3hadmDzFyQM8eYkPrp9EDPNuso
         n28Nzim9ikdLJXv+XGzk1ZCuqbvfRWu94w/mSahS2WGBWYf1FKx6IVmXZK+qKDuJBwHk
         I3myInKXk4IoqKES+2p/22v+2etfSRUpEysNuUl30uJNfxpbwtIRx53E6rUgU34sGmkL
         YtRA==
X-Forwarded-Encrypted: i=1; AL+hErEHuxMYgeX75jM+517tI4eHFeduxC2p3l7n4y75Iw82WhWybUyBjg97kb/fdTae4slUgh6qZJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwvD2OXxmP2qCBj/cv3LXuBNYnZTMCNhGl04kRsroXvjGGAPL6
	VSNkmmRX8gHcJ4eesPf9fv613uR+NYK4LmCEOhKsXw1zJsJt1HivdvkrJpGQG99PLELVmm7ZT4q
	RlFkPzCLYyw==
X-Received: from qttt18-n1.prod.google.com ([2002:a05:622a:aa12:10b0:55e:ac48:19b1])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:352:b0:535:266e:f121
 with SMTP id d75a77b69052e-5606c38e544mr43967861cf.1.1797728464545; Sat, 19
 Dec 2026 17:01:04 -0800 (PST)
Date: Sat, 19 Dec 2026 20:01:04 -0500
In-Reply-To: <20261216213505.3217962-1-mmyangfl@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216213505.3217962-1-mmyangfl@gmail.com>
Message-ID: <willemb.ac06887032@google.com>
Subject: Re: [PATCH net-next v10 0/2] net: dsa: motorcomm: Add limited ACL
 flow statistics support
From: Willem de Bruijn <willemb@google.com>
To: David Yang <mmyangfl@gmail.com>, netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="utf-8"

David Yang wrote:
> This series uses the yt921x hardware flow counters to implement
> .cls_flower_stats(). A counter in packet mode is assigned to skip_sw rules
> that cannot drop frames. skip_sw rules whose stats request cannot be met
> are rejected, and non-skip_sw rules never get a counter.
> 
> v10:
>  - set FLOW_ACTION_HW_STATS_DISABLED when no counter
> v9: https://lore.kernel.org/r/20261212231742.1908001-1-mmyangfl@gmail.com
>  - fix use-after-free in yt921x_acl_del()
> v8: https://lore.kernel.org/r/20261211202402.1381466-1-mmyangfl@gmail.com
>  - reuse counter for shared TC blocks
> v7: https://lore.kernel.org/r/20261208190947.629582-1-mmyangfl@gmail.com
>  - do not assign counter for non-skip_sw rules at all
>  - rewording
> v6: https://lore.kernel.org/r/20261205053825.3798821-1-mmyangfl@gmail.com
>  - fix extack message for double counting case
> v5: https://lore.kernel.org/r/20261203175220.3567678-1-mmyangfl@gmail.com
>  - warn unsatisfiable stats for non-skip_sw rules via extack
>  - emit warnings only after every fallible step
> v4: https://lore.kernel.org/r/20261202140644.3402265-1-mmyangfl@gmail.com
>  - do not accept DELAYED stats and do not assign counter when DISABLED
> v3: https://lore.kernel.org/r/20261130164502.1863422-1-mmyangfl@gmail.com
>  - reword commit message
>  - fix configuration checks
> v2: https://lore.kernel.org/r/20261128031905.1355254-1-mmyangfl@gmail.com
>  - do not assign counter for police rules
>  - reject explicit delay request
>  - update lastused only when the counter changes
> v1: https://lore.kernel.org/r/20261126060127.185631-1-mmyangfl@gmail.com
> 
> David Yang (2):
>   net: dsa: motorcomm: Refactor yt921x_acl_find
>   net: dsa: motorcomm: Add limited ACL flow statistics support
> 
>  drivers/net/dsa/motorcomm/chip.c |   1 +
>  drivers/net/dsa/motorcomm/chip.h |   4 +
>  drivers/net/dsa/motorcomm/tc.c   | 215 +++++++++++++++++++++++++++++--
>  drivers/net/dsa/motorcomm/tc.h   |  19 ++-
>  4 files changed, 224 insertions(+), 15 deletions(-)
> 
> -- 
> 2.53.0
> 

The block freeze sashiko finding looks legitimate. That logic was
introduced in v8, with fix in v9, so makes sense that it did not
surface before.

PTAL at the findings.

pw-bot: cr

