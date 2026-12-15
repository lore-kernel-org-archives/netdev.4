Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367308;
	b=kKQ3XpZYnJgnHBoqwXDdpBZd1q06gWqiTMXonpWehllgNmDGFmbo9K31/WPa5s6kB4aW
	 SRcOaE7NrR7PSclIEEijXgEDI6QKqXe0AYAkRpjCLATD14sZ1dhsD0Sl6vHzaQ4+SOKvh
	 qoCtGe12pAQ5tVJXoRBfT3BUAvE1HJODJ/t6lIOGV887ebou1MTEZ1bjc/Tp/TZROg0RA
	 XU1dGj/TPFxryvzTY9FZpyuNYOd0YxcEwhJmDiwcG2KMpmSZc3llvXCCm2OHwOd8tjYXJ
	 2LiBGeNM9EXfrnSXwhBcQKVJ/pnUoruFFcBflkYlmZgqcpgW8ECdjC+niwE8QfafRMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=FrNFY8FDPhw3omAqkZu7AndPeqRcYoh8MZZLmj89tZk=;
	b=N4FG/K8mnbjMZkU1kE0zRWUH2iR3jgNljh6w0qlHk2yRBkNHc8ExGSIKRZ11pjm1kRHY
	 Vw+a1ZKiAFYLX0petBjM5to1eiWUe+/RKJfvKFVh6mhEAyXLXmlLdPvCytTAdIUAO8Tp+
	 RpVp6Rf7YXngiNfWX0SrzO8lyOS6SQhmOjHNrla4lY9AfIZ4U4cLPw1SYbKH1fbFOmzws
	 n5ci1aMAf8AfZeCA40t2nl2FAyLqN5Y+/Q1AsZ7jHlpBb6RGD8/DI5zZRFySP2BhNko/b
	 8B12P1QnSDUfZY/AnNv6fFlTu5ITmozIsEKBsONX2etchQrUKON9PC4tFnBZJazbo4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=Fmepxcrd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2278606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2278606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=Fmepxcrd
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4c685c751so11985017b3.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:41:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797367307; cv=none;
        d=google.com; s=arc-20260327;
        b=hLL23BpWmKkLuMiNQ5eigoDk3VoNlSD+T311mqJhXZuulkF3nDewv8yHBVqXIXv68d
         79GynIj5BJoEE1/x/AsB1Rv2sjqRsQdVs8Jy6NK9mi/H5NNZQmIlf+HpJtTz18bb2ny+
         gPNPE+9WPLPIFIkvwOSpRiKJAY5rnyfs4NbtSkMRwHTxpGAGA5IJ/eZCl3Tq/QBwHYco
         eA8sLTcyeQsO/pztHhZyFwteLRuzBX2JyCZMrfbtt9a6VR8QuJ9Tu8Hi1j7Rp24Obuay
         esx4fclzFGQXigEOP7BxSHw1S1182xKnitrTY38JYF6b5SKUC/FMR3QwwwVUnClavOhm
         trzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=FrNFY8FDPhw3omAqkZu7AndPeqRcYoh8MZZLmj89tZk=;
        fh=MhaZxTsY/E1ZZ85jiexC4lE46jNxxtL/eCM1r4z3Nz8=;
        b=TORK6Yk6fu2P5afYk7HAB5A/i8ChokepAlx5vyXjTLSnxSaEBV7BSXZwwDLYCQpEo2
         EHcuwd10RUhfObVPbEvAuPMPiiTXT3WdRE7+h7qGQWMbFjvmmedHgBvV4p0GVZup6csx
         3vDfU/dr8BU3IZqtIus+5KvOqfn50OEpBAzzVfvcUwNYjgXsHyehvCtK8N1YZep9ItOB
         VSqpoCswl4xV40kIClzEVckFhohn4oSfcVe3NpvwAVuEmNoky5KzSSEsgnQt1uK1ZR5o
         KOUPm4Jq3pyJ+l5drPDjE7eAxM7C7IAET4DlxgpYGnpOnlX27/zpjo/6/QW36AC7/Z1k
         ajLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797367307; x=1797972107; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FrNFY8FDPhw3omAqkZu7AndPeqRcYoh8MZZLmj89tZk=;
        b=Fmepxcrdm3oGlZMKUI0CEh/DwVZdrjQCRLDf5YwGCXD2SmU4oJ6rNsCfyGUVlC45b6
         RlKA7+lLjjKWGkUJr/+JX3Ls7ZK4YTg9RqQmYy8OFl5pQ9JRmZvW8cehcA9r3BGnHjv7
         XopY42nDgtdD/j7jGw0TX3QGvo89a9Ykyzk/g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797367307; x=1797972107;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FrNFY8FDPhw3omAqkZu7AndPeqRcYoh8MZZLmj89tZk=;
        b=BaphcpuTTfvX9Ixfr5NzxI6s/OurnfrRi1N9j1M/RzQL65pn0hkBDYSMXDSn7xXlEP
         bGtd4HskhjUeRgWEFxRRwc8c4z0ZuhgXGW/qyDkpM0SXxiA7esRsiEb35zq42gWgzKFX
         +lyiHWcq/nWPVTxAqekRnI2vrfIjnCLjgn4Ek+JqD8LPj//QUBbBH1rhOcsVRGRsHttT
         uTViscGEZSY1+iNRFPyPchgLKh902rU/bExnVfZq45IZmUBcmwqpn7jU585RPHq2cX8E
         xjOkqtPiZcCW8x/8j/35bl51qr7BNQmCuhFilIU82V09w585QO5UyLJryJIkkmGx/th3
         CHVQ==
X-Gm-Message-State: AB4q+uHoEoykscTTv9mtJkcM5fuSU07WdjaRov1a6qKBboX5cGEFYZJb
	h/DLK3YfwC8kFEn0N0YaLdnpJTB+4E1a/wHNSptn28+L72Jpo3SRYfzwI+UHYwuHOF7mWSlJMaT
	xcNgV6f2CyWhRQzNYErws8dDeI7tdeOCo4nMFH5y2cA==
X-Gm-Gg: AZFdTZfpX5QPFc+jazxBfWelPNa6Tf2cZf/9FMy93ybi0QARM7MPY2GnUcOoGdUq3Lq
	BfhlVlcA8ZBzhLq33qk9oPWGEMM2bf35cYLj/RJekYNkeRENleBtsPRjNSsL/b1ixxQLgpZFLr8
	dXnmYY3TPYAN2AGRxUjObLMBqx3eTV6Kpxo+c5kITf6j9slc5WHD38udSdRNMs7A8cKeoyaUDGr
	n7XeVasdnnjbT7kRcsrGgl15anRuUBwvIITtBHcyBdx7AK9RWOWKf7i5AyaDBI7jk00igIKS9uk
	7IJk++VAN+Y9NT+s08MX831nCSeQ29Mlg8927TEu79WlnwM4kLk8PYMTY2gb1P+tH4aeqZWGb0X
	EEc4Ao+iCAZtCDiTDOEXll7CrVsZ5++d//jNWNxTOy2+MbHGGGjXXBzXah5CduSH4Ja0podWaWK
	1nK+bz/vJQlW3b2GRpBbvYemc2gVXckoBwcYXTUtOtjiXJBG3F3b58YFE19A0SUIUDTlaq05hja
	S+811nhU029M1Qu/U9ftWEqPHCiNOS+pOx6xP9dmKBSJg3zKiN4CpyWPg==
X-Received: by 2002:a05:690c:6f8b:b0:8b4:d26a:aa7f with SMTP id
 00721157ae682-8b7bb0609a6mr1077807b3.34.1797367306858; Tue, 15 Dec 2026
 12:41:46 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 12:41:46 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 12:41:31 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 12:41:09 -0800
In-Reply-To: <ac44636e-ce46-4fd9-809d-24db069138df@kernel.org>
References: <20261215-tls-peek-rmem-v6-1-7fa5151a02c1@certik.com>
 <ce58ccb6-e173-4f3c-9075-808f887f061a@kernel.org> <CAFaZ9eqJ7-sCRo-xmJ2uw-At=V21RcmmnJFAp6sZxV6RKJfEig@mail.gmail.com>
 <ac44636e-ce46-4fd9-809d-24db069138df@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Tue, 15 Dec 2026 12:41:46 -0800
X-Gm-Features: Aa3M54rHOPk5Fdk2eglgF7KUrnQ7v-GcBTYWTqNGdEqsbYiLhL9Gz05RmANEo8Q
Message-ID: <CAFaZ9epVxs40Tb4b55H1ppQKJ8C7KMZTUcf6i1T+MLAVOda0ew@mail.gmail.com>
Subject: Re: [PATCH net v6] tls: charge decrypted records held on rx_list to
 the socket
To: matttbe@kernel.org
Cc: netdev@vger.kernel.org, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Kicinski <kuba@kernel.org>, Sabrina Dubroca <sd@queasysnail.net>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Vakul Garg <vakul.garg@nxp.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 19:59:39 +0100, Matthieu Baerts wrote:
> Thank you, but you are supposed to send new versions after a delay of
> minimum 24h, and ideally not before Netdev Sashiko did a review of your
> previous version, see:

Sorry about that, my mistake. I'll leave v7 as it is now and keep to
the 24h gap and wait for Sashiko before any further version.

Best,
Dickson
