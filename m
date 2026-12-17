Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467653;
	b=vseuY1f3pUiaXHgtRwpV3yTmpE5TK1VVWTo6Qcr4Pqu1qS8/c37Y1lh6ghWdmDB8RmJ9
	 UEqb4+vscA/idYyT/QIT095yCdtKPRaRzflS1xzKcJDZdi4bODmos3Z8ZUk+1edybtXoy
	 vHziLmVxakAPHy1HwW07m/zq7rcCbVbPShGVSABJrs+k1r1hNejV20/+sPnEDvWh4qJpK
	 E1UVTTCaWqWBHejIpYNJ5SJzGSQrxh4Wj4EwFIDDyNvuRb11jN5CA/whsJSgS3kxHuHgo
	 +D9+PEBpofrNHSd+3fpD1zkgtG9COU9J6VrF+Go9OJ1jeS4g8DrlRqAj5E8v3staUIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KvtFwVHuF+CIHgC42RqXORjepeLaXsTJWk69NW6tvu0=;
	b=DSrqkb+ZJUcO5JGxHuGircXaHHLxPTa07TxrQLcqHHfWwx4sCVdTz9JhIthS0A8XckTK
	 tiAmKQq0vjGq48fzkX1XC1OyUWBLSq+nrJ4zYI1ollHMyu+JxOtcIJj86n85EjSmVrPHB
	 C+FMyRpbAd11OcoyzZjYkt7enAH+G5PGC1+ttf6j0wyKCV013Fi1FN1Ak3n/yMVM+dWF3
	 v2I8F2Jpx6ml+D3ZRQztBcfn49isQxdRfIQvOMj94z5zjn86P+dFbpZgaC2GffX38BEHG
	 lb3HzCi6J/ujEFVlJQ33bIRCwL834p2A2tB1vhcTmJMPhKZv0ySiz7OLqEf5RCBlRGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YVpbeFuD;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488A0606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 488A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YVpbeFuD
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e82c0d587so36337485a.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797467652; x=1798072452; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KvtFwVHuF+CIHgC42RqXORjepeLaXsTJWk69NW6tvu0=;
        b=YVpbeFuDtcZsGa5gtLhCiWWOglC6HC25lUqgNYEUR5DxVRKc+h82UHi7j0yBblia9J
         F0w0pXwkwecBWWChNEPQUZXWIPyBMqfr4MNq0JdR3xHOWIduBMaeORDmrmHBukkr5pU3
         PeN+tWgULP9qe4URIHksgjRQKziq5A4GlqSa8cmvwqL3z6qdUGebjRTCkZMA5/wtH0iW
         nBINWC8Lmw1NHJhUDRgJDxBRnTsx+uyhZelzzHkwbPC4lOvkvTAIM2jQpyo3NGNt/EdW
         7DaMgmuIvmNqER8x56jx3CaNR6qt+fLpJOXjzPICPTS84PcH8dRqjr/xBZS530nryrWD
         FcxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467652; x=1798072452;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvtFwVHuF+CIHgC42RqXORjepeLaXsTJWk69NW6tvu0=;
        b=BRynXz3n7T5UwDbCkiYQTv3WtVPKIbL0frAOKNERzWAG96T/jKdelNYqYF+MFN+xOr
         J15OF/6Hj9bFpg2/Gjlqb3LCpEmNkxjDHxZkqcOPykcjlXmwbLHo7F456h0Km8KBQQF+
         Qe+hKpFugFOox5NjNESKK2LIzTxId7kfu64oJguA7KkexFfZEVAn6ldBYysxlblj/gcM
         JUifsuXNcw3ue0StR0OZ1//0KUhtIMC1fwbegGeVtnNTuah/2MP4er8sMb5Kh8Qdbtna
         jS8lqznMKMqVT4PUkmKfN2NCRZp2E1myQWQUBJ3HKiL2kq1uxuSid3o+H9URTEENlx2x
         n7Kw==
X-Forwarded-Encrypted: i=1; AL+hErHEuhWzP36xLFLWob1LDORwsR6C2tUdA9LzqlptnZN3KCFWPzYGtolri0f0DmadoudCBGQU6EM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6h+rXFdNhOURBzy8fEtCCLZn6/5Sqr6nyhqFCkmBmoefEb5QM
	JvrRhEfV5hr0Afmzx6EdH7IMxp+lHbMWutiNKIzCjtpSnyPeKKWE2+RMHDbumMHCdFvQMWpwwMY
	5MTqw0fJDBg==
X-Received: from qkbn1.prod.google.com ([2002:a05:620a:a3c1:b0:94d:fd37:df11])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:540e:20b0:94e:92a0:1556
 with SMTP id af79cd13be357-94f11f0124bmr7401685a.40.1797467652084; Wed, 16
 Dec 2026 16:34:12 -0800 (PST)
Date: Wed, 16 Dec 2026 19:34:11 -0500
In-Reply-To: <fc51fe4f-c526-486c-b44b-1162a3bc0205@broadcom.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208225422.120694-1-rosenp@gmail.com> <179711679394.3136.2649760394069043582@kernel.org>
 <CAKxU2N8x7Tn8XNoghDGWjwk2XZ5E9UOpV=sN3FMeZYvG1a7dqg@mail.gmail.com>
 <willemb.1d249a6e694f4@google.com> <1ccaa146-c980-43a7-83ae-e7a69af18ce9@broadcom.com>
 <willemb.188cb6b9604c7@google.com> <fc51fe4f-c526-486c-b44b-1162a3bc0205@broadcom.com>
Message-ID: <willemb.2025348482f5a@google.com>
Subject: Re: [PATCH net v8] net: bgmac: fix RX frame length check
From: Willem de Bruijn <willemb@google.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, Willem de Bruijn <willemb@google.com>, 
	Rosen Penev <rosenp@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: rafal@milecki.pl, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, nbd@openwrt.org, 
	horms@kernel.org, bcm-kernel-feedback-list@broadcom.com, zajec5@gmail.com, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Florian Fainelli wrote:
> On 12/16/26 16:06, Willem de Bruijn wrote:
> [snip]
> >>>> Florian: feel free to ignore this.
> >>>
> >>> Apologies that you ended up battling the bot on your own. Fair to be
> >>> frustrated and good to raise. These situations are rare, but evidently
> >>> do happen.
> >>>
> >>> The one Medium issue would be worth fixing, but occurrence is rare
> >>> enough that we can leave too.
> >>>
> >>> Florian, opinion on taking this as is?
> >>
> >> I am really appreciative of the 8 iterations that got into that patch, I
> >> do feel like it's a bit much for a fix and would have probably tried to
> >> split things up, fixing one of the Sashiko reported issues at a time.
> >>
> >> Since this will eventually become a prerequisite for the Flow
> >> Accelerator patch set, I dont' mind taking it from there.
> > 
> > Sounds good.
> > 
> > A third option is that we apply v3 as a fix and leave the rest
> > for that series.
> 
> Yes that would actually be sensible, do you need either of us 
> resubmitting v3:
> 
> http://lore.kernel.org/r/20261029173122.29636-1-rosenp@gmail.com

Not needed. I could immediately apply it. It already had your Reviewed-by
recorded too.
