Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290158;
	b=F/Rl0oJiGlAkqyEXTezkck1H8hj8CgSrn4HdS4XOAdHqsNBCSeCQTUEx2fMC7MI/7TxK
	 dU4eBbIFh258mGVrR7I6nfdJHKJ6zrZ14eYNG7Zqjzp1jYVI6VnNpyySNqYQRS0bljytC
	 Rzk1cn4kcchb/4kU5ZgNqVLj7LcYtQtVNC0ZF+BiXIavUYLTJoCfg5n3kMBiN7GlDosWb
	 s6umtkChORaOWPa1eTl/4nGHxoc4cr+GzhlP3mtBL+K7+DnxiTZDqqelL+r29A9NQMKfK
	 mmeVPsqllwFOwKM/OZxYP2xqeNyoC1f+ON2MjROO7ApFrkkrr/WGLnB74GfKLcQHjIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290158;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oGfbEKbrEZVtN82fh30HqWhOEBQ5+as49FmKXz0oB24=;
	b=pKsD0Mg2eid2NpZ/5Z9sQ+UYyd2VEe8WzM48l7I6DWO4ppNdHAbw0cRiNiQqBxnBaEFm
	 EULataa6MtghyfZjtM7rdVXc27YZj8n1G7VJlgdDxm6mC0eb6kDW/goli4KR9DxZcRkVv
	 IIIrUT/YqHcK8vpoM0Ze4SEQcei22pED0EXBh3uFSGWOl2NqrUey45XV2TXJCyd/669y7
	 eKdWfAjXgPoeig6LSb4AVmzBOD5ZG+SrwDPZI3gBGZ6kXedwyzQPxT47KOI9NKxIc4eai
	 diUC8BUi/8vcGJRdeHc2lcHRZX9X0EOxyBA/oXCOma3VLgsLYr5YM0kR0AbU5SO32Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iZgRfKY+;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iT1XyUwJ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1109606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 09:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1109606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iZgRfKY+;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iT1XyUwJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796290157;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oGfbEKbrEZVtN82fh30HqWhOEBQ5+as49FmKXz0oB24=;
	b=iZgRfKY+60d03jY+zBqufd10TCYUf/+RBb86/DkCOu+pNobGwR4G3ZtlTS+UUkvwrcPAVd
	yiUtt111x0E/kCGU4YddSOTGFk6DPWn5aIIABbjd/5VmiatV9qTIc5q7/4HL2tJp7fSk14
	sahK48FzFADk42DseN2H1GvR/7KAJxk=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-537-jFoKo6FPNt23Dt7j6Xy4Kw-1; Thu, 3 Dec 2026 09:29:15 +0000
X-MC-Unique: jFoKo6FPNt23Dt7j6Xy4Kw-1
X-Mimecast-MFC-AGG-ID: jFoKo6FPNt23Dt7j6Xy4Kw_1796290154
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bbdd4beae6so3232405e9.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 01:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796290154; x=1796894954; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGfbEKbrEZVtN82fh30HqWhOEBQ5+as49FmKXz0oB24=;
        b=iT1XyUwJqJ/YWK03gvJJbTr1VtJ+6pbj268iizOtAOD+kJ6HQiztzb+25dF6mYyk1p
         NEIIc7RsePFrSZyTSsWPOoq8JCrNNP1jTDKdeUixwT8kYt12DCV3Eu70VqGpjcUTRyM1
         9J9wsICEH4cfEK9gu84gtrFXu6AWxqftJ+0P+prWFFPcsADsc5n761W1TTkcgnJN6+0O
         H4JmLT6NuRQYZI88ta1Gsjz51DDfyPHNmmZe/VXn3FltHQdaZZxonVS6yc5u9b/VZBP+
         csuT2kTWSSHcmf4M+IkXST+MmZbgoKF802KyB+npU+v8ULIvT7yJs+Gv/W7vDIUdJ7Z/
         ydew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796290154; x=1796894954;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oGfbEKbrEZVtN82fh30HqWhOEBQ5+as49FmKXz0oB24=;
        b=Xuc03e9XlCFxlGS5a6QWCTQFd7CVe92f8GcmiDoD5WXzFSC9r4cqAZ0nAKsU9g20Z4
         DjcUCM5hRcFYAqQrLohnzlpyCGSWTkB5DtqyChHPcxxOWuaP11cinvkQyOeUI9BesNFw
         JYAFGk2dyRwaP+aivipew3TER2rTsLnEkbmnKs7vpE3zE5PPQFAWnobkqwnBo+hi5vKk
         ziQbTpkpIG/D7QiK5+r0upRlM/7mzKmhB5JB6q3K1FmPg8rqqoFrXfvoPqLlJejjMz2l
         jeV10BK6QpRagtmFkDHglAtLUMTCM8xpOV43q0+3G+hdjW21OK+XVO7WrcIUE1a+Lkzn
         KURA==
X-Forwarded-Encrypted: i=1; AL+hErHK7DrZvqc68/z8KwX/l3AodbG4FZr1TzCR2uG7yeb5IVgKhBXd/rySeTjOaa8SJfcbPyzbgSM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/D9GVxu83vEYP+LHfgiZx1h83S3vyTru704c99Tb9ojVHL9TLX
	hcnBBL4palbD1+BGXuuw4jFGMOOqa6AxuZTdMPxN6cVYzaMtQJH1CghvGUvyFfTyYbUJ24UXC5Q
	Fpn47ni+hqboAcbTiS2JbPRdwsI8uXztqNEFD4aTcvp0cDiAYvHypxu2Usw==
X-Gm-Gg: AZFdTZfX6sSdnyp/nGgC3ON9rdG3MxjLJ35xrv9RC9dcAnBLFkyRL+vrc0b64DpFxOE
	boIlL0toM0uXgexgNbZT0QWDaZ89v5pcvXCbPkO2rFsxXwv/QmJh12Y01VoNjlRxanyC6f+y16U
	VPyu/p41q/npXvOns8SElyhh3nLAIH7fk9KQhV4UzCAo2D9+LObHxAEtCFwE0bzFHPtG+K4n01K
	DIE9Kg+OcHkG7c4FhQqAmOprdNfaSvB61wwDwsNt1OeUGeo3hDsUYDJmEadFM9N9az+6cd0txfY
	RJhJQU1Yv+QWry/l2bAjyZgFBe6WMP/0WJNsCGzXx6iYOp7zVuy6I5zx9iB5ztgHlK5J74GNb/e
	ztW/AFWHlDUtB/CObtcG1U6O/HyG4mCcui/0610kl7LCkn6YqC1GZnLOTC1dWcBldQxYaxxOvZs
	PIS+QTE6iAxm45yAjsYaKdttCRdNO8HT10JjYHONGTezA=
X-Received: by 2002:a05:600c:4f08:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bbe197238bmr26172065e9.7.1796290153985;
        Thu, 03 Dec 2026 01:29:13 -0800 (PST)
X-Received: by 2002:a05:600c:4f08:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bbe197238bmr26171185e9.7.1796290153455;
        Thu, 03 Dec 2026 01:29:13 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0032819sm53999035e9.3.2026.12.03.01.29.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:29:13 -0800 (PST)
Message-ID: <8a69bc6b-b00b-4906-9be5-b2ef633825d8@redhat.com>
Date: Thu, 3 Dec 2026 10:29:11 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 0/3] net: wwan: iosm: send the host sleep message
 on every suspend
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: mail@maciej.szmigiero.name, Sergey Ryazanov <ryazanov.s.a@gmail.com>,
 Johannes Berg <johannes@sipsolutions.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Abdun Nihaal <nihaal@cse.iitm.ac.in>,
 M Chetan Kumar <m.chetan.kumar@intel.com>,
 David Westen <davidlwesten@gmail.com>, netdev@vger.kernel.org
References: <20261124172627.41847-1-davidlwesten@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261124172627.41847-1-davidlwesten@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 18:26, David Westen wrote:
> On platforms whose BIOS doesn't select D3L2, iosm tells the modem about
> system suspend with the FORCE_SLEEP and FORCE_ACTIVE doorbells, which
> the XMM7360 in a ThinkPad X1 Carbon 6th gen doesn't survive. Patch 3
> always uses the ENTER_SLEEP/EXIT_SLEEP host sleep messages instead, as
> discussed in the v1 review. Patches 1 and 2 fix two bugs in that
> handshake that so far only D3L2 platforms could hit.
> 
> Changes in v2:
> - New patches 1 and 2, for issues the AI review of v1 found.
> - Patch 3: rewrite the commit message and remove the doorbell path with
>    everything only it used (Loic).
> - Patch 3: fix the Fixes: tag and the comment, and describe testing and
>    hibernation in the commit message (AI review).
> 
> Tested on an XMM7360 with suspend-to-idle, including overnight. Not
> tested on the XMM7560 or on a platform where the doorbells work.
> 
> v1: https://lore.kernel.org/r/20261122050039.861287-1-davidlwesten@gmail.com
> 
> The investigation and the patches were done with an AI coding assistant
> (Claude Opus 5.5). We wrote the patches together, and I ran the tests.
Loic: could you please have a look here?

Given the 3/3 size and the possible behavior change to me this is net-next
material.

/P
