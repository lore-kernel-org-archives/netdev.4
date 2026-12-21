Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859425;
	b=wwo480bWZ7qlj5VUZrLWBzmEEwjU8vZzL3+GZQmWENzO2wJK1FlL5YOadU4j1i3aQeHE
	 eYlhjPjM8FvwD8Pb4KqdJysniHlQZ0i1cXhVybejcRPY4u1hAmudCyu8101ItYpCli5Rx
	 I1Doo9B+WhWbz9jWdr5n7j4Nqawfy/chk/MWnYCrdLRZgOOgj81yfp+8/L995sbkNwYC/
	 yZdyjjYNYVbmhw5FQw5lsWZRjTIBtcvn4ct/ciwRJdygLTjUxO4oMANbTZ3k2OwB0kC9B
	 YEFGAAf3ank9B9x3JZnD8VLXolK+QEIqrLNY908nBJ62d3MkDa4QzCc2NqKdv/W5VVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=T6JCJ3zWNEsvz62cZdaVRe1cIr+3Hihpy3+kYTeoM7U=;
	b=XeSDboPSzYfc+F/iUF+X56YQCNSnPnrnbQ6mJco8dFjQ/vs7j68q2q8q5fI0sstfJ5Ey
	 +tKwH+xPhjimzUCe4GZ3LkqxoNJA+aZIdtHrEIoVCYYGN4iNKpTbbS0hYlynUrKRSbgZT
	 t0gaycRaXGln6GKQYKn5/mtbQbhnCO6OjQm+75AROF6sanFHGgwp/kIbjns5764zRfSUC
	 WlFcN8OgcsP7GHjnkvsrK1Dp1ph9AuEnohFLa4pgmRYcD1U3uevc1nc2pbLGKg8071A/a
	 9lkDLQW2qMJaE0/BJY/LdtEf3+AYL60WDIzoF0AmdSG6AzYGHGw+RUKOmBzKcyCcaFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=J8qEA97Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67172606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 13:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67172606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=J8qEA97Y
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-680b930cf8aso3988241d50.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:23:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797859424; cv=none;
        d=google.com; s=arc-20260327;
        b=SB8dD0EM0Az215Stgejqv4Vd59uluyR6s7LF5umUNG79sj0P68NDm5gBmuZ2tZQ+wu
         dtmRnDs3kUoo+4qzF6fK8aD5gbGm6Y2/i+nb7tZpZYxd9fXG/bWg55WDa6S5Ht0JVzfT
         eTDOKqSwk1/ctX3H3sLb6jEJzNiaQNvwL7msMWvDZjBaBD2vNj5iUOD9ER13ipCLetoo
         7dxrdmylUVL0d5opmblo7jrUcH9QWgKKHfs5noQOUyLATwPxLHT19vvKPXlAJ9JoD38I
         RKy1TmsscKf0Y8nmxyXSdPMkjFv/I2jnN2bUv3BRlY3icRTuZVqzroTXH9DX4q0yRvyc
         zKLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=T6JCJ3zWNEsvz62cZdaVRe1cIr+3Hihpy3+kYTeoM7U=;
        fh=TaK/RukwMXDlM+q23TThwf8QplK4giiSmenxnNcd81g=;
        b=QBTwX+mWnUXwGhhMiLqlJZCR4BYuKspiu8Peh/Vr5o/8kPSCE83D+iVXE2r4RTIBKx
         ZZYjM2bOmVzGnM1gkYrk9WxgOn+wL8ZuglIfHvIud/E3CJ/9u02mSfJ1xTkh1X2DMnwW
         R8BRZNScPpUTYeGfZpOAIyXWAiKufJbPEfJBUcHyGxviWSVoEkyr4dQoGXGlmcbxWWL4
         hv5dc/xna5yasFO8oQsr9SB6svYAODo/23fPWUILB0/e7dD/Rl95gyn2kwuSm5XezliT
         tU9w6JfG0Qteq6Z0mhbXMvNbk6pSQobZ1pWH6SZKkwsWq5P9KwDt6n1CupS8KUAA1l9Y
         VR9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797859424; x=1798464224; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=T6JCJ3zWNEsvz62cZdaVRe1cIr+3Hihpy3+kYTeoM7U=;
        b=J8qEA97Y4yQpu2xMVsYShfvXNYrRhM5hg+9o7k12ODZlMETwObji0+tqB4+GLaS6Yo
         l60LELfTgygH2jyaR5uC/qFE2pKRqz7HvOtOtktaYVISSM/RlCPVPM7B78rIAivWO0HN
         DmkgWa0gAM135/8KLJuJpHgLfzm2nZCeHkdwA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859424; x=1798464224;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T6JCJ3zWNEsvz62cZdaVRe1cIr+3Hihpy3+kYTeoM7U=;
        b=LwBcMsyFG4n07I0X/90yr11Xxr13iCBsW3/fGVtJ5MQEgKUAxs0u3xtX+VDDf12FS0
         exQbtjL0HWSLT8aSc5hvjbMaWmcD4fT4TwEQGWET9VBTr8UgF97oVqqKpBw3XFFVrLyR
         GhuRsq7d7jG8bk1xPC7ZouFR1qKZU6t5w3OXlXmFaoq4E1+tFEDxuESx0x7JRzyK8mS5
         vpjGTnxnP0rstpVsPAGLyc/oWWvx1uQWg2H2UWAOxBSD4m1mhFNuslEY1CwfkslRA3ef
         B74BWavNb+/t6OWFhlWfWZoc0VFVByqb/PW1TS1gstFTLvaYf764BcSans4Pt7b95P9Q
         F5/Q==
X-Gm-Message-State: AB4q+uEmG4RK++cqALr83HSZluXvDK0fT4+DZi6yK4zmuD7lDpvvo7gZ
	XsJVSQX1S4Mqo3qfTqaptACBzGvkI2rJlt31AROArGuc9JfGm967yOjJ2iYhyMohg/Z8lLoLty4
	OfVf6icHKxuuDPsNEFWftOb36MtguoBqjzPDMqkL5fqTcfYZrVg8uj/Q=
X-Gm-Gg: AZFdTZdaFpp4hEOTf+BaWP3b5uzbcjIESuHRHDKp4QWacH4OK2VgYvRNFIht4WX/9qt
	T+7E8js9ddyd1tSnyqks4E/fgblt6E3w2Af7VzjMhY4OLcL0fDA9a0p4iAKIFLk6uB0OvcMT31o
	eUjh0xSMFpmEL7jxaDICP4QHlO8MMv3AenDAXvyUmrZ2E24F3TEQ+8c5T7pY/qeBvrvQ19ftgaB
	F+bkm6XWNNAfgmc1hU7ryU1uC0vUbT6NCqOqC8dYzYlfVCfRU4oSXidKhFitk9sd8A7HaIjGQyO
	FnELrDoCZnnKrt6uo3m5epj50A8mkS1tlkJOXDAhSgVCHbVZTG82xU0BQrYyFu289DqWeVrAOI3
	aUxvl6/Lsc/IspPaigNNQci/FlE3f9m/V36jRpNcyFz7xbv7BGZpcE86qr9evMEbvlaoJSY6rO2
	vSZVLSKEaPDmH7VlkM3Ut/RqL4EVEL+vDVPpoqyTELZzpghQe5OKddLFH6/2YakgBNyCsZYPSv5
	PSIqDrvsZcGNxB81AarpphlJvbhEQ5ETW4v9T4Ok48KFyyblj02opDPug==
X-Received: by 2002:a05:690e:1202:b0:680:abe4:d19f with SMTP id
 956f58d0204a3-681d9ef150fmr2827397d50.58.1797859424534; Mon, 21 Dec 2026
 05:23:44 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 08:23:44 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 05:23:35 -0800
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
 Mon, 21 Dec 2026 13:23:20 +0000
In-Reply-To: <179783885424.3147.15840269577965051128@kernel.org>
References: <20261217-gro-tc-meta-v3-1-de274b6c1a26@certik.com> <179783885424.3147.15840269577965051128@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Mon, 21 Dec 2026 08:23:44 -0500
X-Gm-Features: Aa3M54p9Ko7-SxKy33RYDs1fqs4lL-8j_x_s6DvaNC6o709h44Y3WwH2RZ9Y8Ik
Message-ID: <CAFaZ9eoBvhbhp0ojS78iOWVgri8dtRsq+JJeEVKKe_sbSkVtag@mail.gmail.com>
Subject: Re: [PATCH net v3] net: gro: preserve TC CT and MRU metadata
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	jhs@mojatatu.com, jiri@resnulli.us
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 07:40:54 +0000, Sashiko AI review wrote:
> - [High] The MRU half of the fix is incomplete.
> - [Medium] The commit message and Fixes tag understate the scope.

Thanks, these are right. GRO isn't the only writer of those cb bytes.
On big-endian, TCP's tx.first_tx_mstamp and xfrm's SPI cb can leave a
nonzero mru for a root qdisc mirred redirect, and tc_run() is the only
reset. The tc_ct_valid bit in v3 doesn't hold up either: later cb
writers can forge it, netns crossings keep it, and sch_frag fragments
lose it.

I see two ways forward and would like a steer before posting v4:

1) Keep this patch to the GRO overlap from b2a38f6df9da and drop
   tc_ct_valid. Send the NAT result inheritance fix on its own with
   Fixes: 6f022c2ddbce. The other cb writers stay a known gap.

2) Move the TC mru, CT status, NAT results and zone out of skb->cb
   into sk_buff fields after the headers group, under
   CONFIG_NET_ACT_CT. With my x86_64 and i386 configs, sizeof(struct
   sk_buff) and the headers group stay the same and tail moves by 4
   bytes. Configs without NETWORK_SECMARK would grow by 8 bytes. The
   fields then have to be cleared wherever conntrack is detached or
   the packet changes identity, which touches xfrm, seg6, ipvs,
   openvswitch, bridge and a few tunnel drivers.

I have 2 running in a KVM guest with the flower and RED tdc cases
passing, but it's a much wider series than 1. Jamal, Jakub, which
would you prefer?

pw-bot: cr

Best,
Dickson
