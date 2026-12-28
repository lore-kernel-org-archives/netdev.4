Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450747;
	b=f8hdi7szw1cmrkSSkD2DaiNVcMG235FvRgLr5HLASOqpXCNOCFyqE8klA43E4fblraRL
	 pEh58Ucp0jOYtRxEXK3i2gyYMuoqoRqZNivvyYfETr9GkF3Vrwd7f0ILquVFi5k0OXfOE
	 i5LzRYCXkPbxP7eegFLp0MGPF34JNQ7z1Hu87iubwGAeqdY7tWTlzcHpRZ9ZVF99cPlCq
	 PnNK+Rwt6g5a3KOdCacN0yj6m3HVH7zkm6/TYMey6rd+DuuakRJqE2qPhn7gLSf8ERhRj
	 f9bLniLlBZYhYvsrCtkcC6TBbSRlmZlCB02iyw5pD604q2j4hC4PiO0Z9dlLqZS2baw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=NOX4/sAcuEtsxFLJNny4GoN7WtVRxl9ZiJ1/a4m6aZs=;
	b=mWDJ3AAftABJ3RS6hvJaP264bWZPs+TabkIrEDHe/kj8k6up7sscEKvYyyGmQqufk80S
	 rlKrCCwe4fUUZT+d0OE249yjNKhYb5TqS9TRNTWX93dN74L9sIzlp/+g2tYH3tBpXq/oc
	 B6cTryGtOvA/UeakskUFBj6SzAlsOKml0wsK4zkkRLDuQb1up3D3r9gRjxhBElBezlg5w
	 fZYb9ng8erFxJ3GqBdmoO1Oqiar9BXj+6K2WudZJfok2R3QgyjHKmnDKnEKzVJBK/A8f+
	 YhcTDgleQL5/MJKhZBgRhjfvwX5kcX3biVtBVnzvplOh5t6rE0xJxSPoG/Lm/YoT1Ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijbsR+6M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEE6606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEE6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijbsR+6M
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-6df5e315bd1so6169486eaf.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 01:39:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798450746; cv=none;
        d=google.com; s=arc-20260327;
        b=fUXzD6pIFW8S3WqVsFd0keaXWqctNU/J+x0KjXXOu30+dYaWBAfktc8hp4F0EJX0Cb
         xrYPL/TCllv11weWqspJBIPOWhASkARSv4wRuyOtMCZ0LmgoMg6qr7FLklYt88mG07Ej
         N6ctL3c6DIxWtoXdCPJXMvSpFhXAYlZ6VhUVMLIJx/yeHNz2UpWMH6EDMWGdSa7TK6gl
         /8A5y+Aeieh7K+GVLqi2QnVoy2ErHlu0Y52RxJuiePwBGQEpQOlLFzV8kBuWLo6scuey
         JHsn6qc/b/zyhZg4l7+tAAFhnyWcwJMib/KxMPn6JffYqP8gZZ+EfDkPTVzQD9Lvm+XW
         mNqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NOX4/sAcuEtsxFLJNny4GoN7WtVRxl9ZiJ1/a4m6aZs=;
        fh=FzbyDSzzdLbpbGIJpL2Bzd/p30YIggZJmpz/MR4LRiY=;
        b=ePAV4U8YPDg22GgVEguJuOLdn/9qNrjgPjm4iXc4zoiAFpo6eekcmPgpu3qXO/4Kur
         8Y/9WBzbFEaFc3EIgbXkLN2xiSmXV2oEckI4sPSzZkQVbhKnmHaw4yUQnHBkYQAM7g2F
         Z6HAvQeD4ntu5ZIUMuKleNtwYiyy65NPIPabntVjvgdGGhl9pmJHHCIUDtBzKWjO1kZC
         ORbCzgaVTzIh8ehHVg8sShWXCw987FcWq/RotYETtqOE9w/R88VTFRtEzsu4tJamueVT
         vM5dyWFdxPxDmK01gYCUiJ1F56qho7TTXpvUf/hz1tbc6XGVK8oBYxnsR4ddrvNwmpnU
         Szaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450746; x=1799055546; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NOX4/sAcuEtsxFLJNny4GoN7WtVRxl9ZiJ1/a4m6aZs=;
        b=ijbsR+6MtwRKsgJqGiSW9p/tZJ+zXttZO1aati+7AF13ecBD2eeW8YPq/3kOddcazu
         VQ2SGKNCvdeama5jQU8vQMTJXJ7Q3BcIDtZj9apcyaQZmbE0N3/rwV3SduzuO7GJuhYL
         9kSFFqYeVCzD+Gg6vapd2OOxTIgdfbTtfRi3iuBIeI5MHwdMOqgN/24t4xe3KA0X4QTw
         B+KMZZJm6rx8/9yhwsSN6nm+2mZQZwZQ3ndTxSbaA5ZhdKLeLSQxdWmj9pllreZWyicR
         m1cokom5eNn1rjGFCOfsHDgOjot43fA00p81au4QjMwwXLBd8GY/7sxZZXF6/tNWnZjC
         s97w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450746; x=1799055546;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NOX4/sAcuEtsxFLJNny4GoN7WtVRxl9ZiJ1/a4m6aZs=;
        b=d/OC3v3kjDkrfIIjCSh3qXGLcpnd9cnmWaE/8HHn8BY7EscWVhj3sginzeaGHk7Dtz
         6X3GKdLhyfPUfLJP3sMIR/7djMOOFLVxDNhxGTEJnuocArEg33NzkPcsVrYO+CrEYeFa
         AvnInEp6MLSUZoyY4W41VwYMi7YH2uCknDyMBNCfX9HFpztRHls3thYMGJqwzQGRiGzo
         it3mU4xqWnL15pNZ0D8M8O3GHEFH6oYwRYuwbjd+jcwuQt3jN2cmbDkqIRBygmpHwHuX
         QgS472uc3e8BON9VvQFJiV2S6Kc/6f0mAApaH4RGu+MWvyy40HL6L4XF1C3y+KF4sUEe
         oFZg==
X-Gm-Message-State: AB4q+uFXjBBHILN1KOFHKkj7QzUKISKu+Do/OOGWbzR09YoR2uIsgTMg
	26QA9jdAaxBGzeGpTO4eVzROYSge7GCjdRTlfD+Y7WjKXuL8JZ9T9aUCayv/yYhtiOHGXzBN/xV
	CthUhnO4Lz/J3dDYF07W1uqkGIiJSRpIfLviH9t4=
X-Gm-Gg: AZFdTZfMdqzWVeHk1SLnZmsImvoqnqVr+HiDAYBufDdf/50KYknX0FRAoK2JZ/3me5V
	TFldNk0GX/fQf5wa5q6OQcfdAbRD/E1YnHGE8m8QRrUcGh/FC8pe87xkYKT8CT0QCEVqyv+fFfw
	DbIYKiTeKJuv4ldHSE+qgReklK+5MnCCRIkY7eCDOzpLwG7p6XyMSZRJTm5Aupw/oA3khY+pBH+
	R/pGr4j1D0TstsqKq4WsLMiyx1R5SDasTfEa3A1JO/WCs1A6FVzwBBT6EW7bDDetkbTbF/4ucYq
	bzZ1nF+7Gp/I5cjoa3VS2YczZYatn7gxhwbDutVuaY0s1FlgO7Dmr822lUPrbt4AxBSI11D1pG2
	WpACiScfdiItqWHoU7iFQcQQvxOhxISjWPHIs1ExxFDRjDXWo4aC1P3V0JQ==
X-Received: by 2002:a05:6820:1794:b0:727:f320:2108 with SMTP id
 006d021491bc7-73ac49a28dfmr15015413eaf.27.1798450746088; Mon, 28 Dec 2026
 01:39:06 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223065811.94575-1-michele.dionisio@gmail.com>
 <20261223065811.94575-2-michele.dionisio@gmail.com> <20261226123109.GA3435677@shredder>
In-Reply-To: <20261226123109.GA3435677@shredder>
From: Michele Dionisio <michele.dionisio@gmail.com>
Date: Mon, 28 Dec 2026 10:39:01 +0100
X-Gm-Features: Aa3M54oFpOeuIi4Nv0jD61HY66i6S7hK7Gc_rFwdCEcDduMHOxumVbmbKcdSgnQ
Message-ID: <CAFwEtmqWtShTzyC+e5qg8gNv9+3zXTrvwS+06iP0uynRvV-ZuQ@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: arp: let broadcast replies to our requests
 confirm reachability
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> This is not accurate. On Wi-Fi with client isolation a station can inject
> broadcast frames using the group key, but not unicast ones. Please reword.

You are right, thanks. In v2 the paragraph will say that in this case a
spoofed reply becomes more effective: today it can replace the lladdr but
the entry goes to NUD_STALE, with this patch it goes to NUD_REACHABLE
without a unicast probe. With the limit you asked for in your other mail,
this only concerns link-local neighbours.

> This tag can be removed. See commit 1e035297ffda ("docs: remove
> Assisted-by references").

Will do, on both patches. The cover letter keeps the description of how
the tool was used.

> The diff LGTM, but the subject prefix should be "PATCH net-next" ("PATCH
> net-next v2" in the next version) given that this is not a regression
> fix / security issue.

OK, I will repost as "PATCH net-next v2" when net-next opens.

Thanks for the review,
Michele

Il giorno sab 26 dic 2026 alle ore 13:31 Ido Schimmel
<idosch@nvidia.com> ha scritto:
>
> On Wed, Dec 23, 2026 at 07:58:06AM +0100, Michele Dionisio wrote:
> > When an ARP reply is received as link-layer broadcast, arp_process()
> > sets the neighbour entry to NUD_STALE instead of NUD_REACHABLE, whatever
> > the sender IP address is: such a reply may answer the request of another
> > host, so it does not show that the sender receives our packets.
> >
> > RFC 3927 section 2.5 requires ARP replies for link-local addresses to be
> > sent as link-layer broadcast, and implementations that follow it do
> > that.  A Linux host talking to one of them never gets a confirmation
> > from ARP: the entry goes STALE -> DELAY -> PROBE, the unicast probes are
> > answered with broadcast replies that are ignored in PROBE state (an
> > update to STALE with an unchanged lladdr keeps the current state), and
> > the entry ends up FAILED and is resolved again.  Without confirmations
> > from upper layers this repeats every few seconds, with extra ARP
> > traffic.  This was observed with a Linux 7.0 host pinging an embedded
> > device that broadcasts its replies: the capture shows the unicast probe
> > 5 seconds after the resolution.
> >
> > The target hardware address of a reply is copied from the sender
> > hardware address of the request, so it tells whether the broadcast
> > reply answers a request sent from the receiving device.  Let such a
> > reply confirm reachability as a unicast reply does.  Broadcast replies
> > whose target hardware address is not ours, e.g. the answers to the
> > requests of other hosts, which everybody on the link receives, still
> > only set NUD_STALE.
> >
> > The check is deliberately not limited to link-local addresses.  RFC 3927
> > is the reason why such replies are sent, but what shows that the sender
> > receives our packets is the target hardware address, and that holds for
> > any IP address.
> >
> > A pending request (entry in INCOMPLETE or PROBE state) is not required,
> > because it is not required for a unicast reply either.
> >
> > The target protocol address is not checked: with the default
> > arp_announce=0 the request can carry a sender IP address configured on
> > another interface, and the hardware address is enough to tell that the
> > request was sent from this device.  Devices whose ARP packets have no
> > target hardware address (IEEE 1394) are not affected.
> >
> > This does not make cache poisoning easier: whoever can send us a
> > broadcast reply with our hardware address as target can already send us
> > the same reply as unicast.
>
> This is not accurate. On Wi-Fi with client isolation a station can inject
> broadcast frames using the group key, but not unicast ones. Please reword.
> See:
>
> https://lore.kernel.org/netdev/20261217063105.1117356-1-starchang@google.com/
>
> >
> > Assisted-by: Claude:claude-opus-5-5
>
> This tag can be removed. See commit 1e035297ffda ("docs: remove
> Assisted-by references").
>
> > Signed-off-by: Michele Dionisio <michele.dionisio@gmail.com>
>
> The diff LGTM, but the subject prefix should be "PATCH net-next" ("PATCH
> net-next v2" in the next version) given that this is not a regression
> fix / security issue. See ("So please, people, the ..."):
>
> https://lore.kernel.org/all/alpine.LFD.2.21.999.1806242116240.20621@xps13.linux-foundation.org/
>
> net-next is currently closed, please repost when it opens:
>
> https://netdev.bots.linux.dev/net-next.html
>
> Please also read:
>
> https://docs.kernel.org/next/process/maintainer-netdev.html
>
> pw-bot: defer
