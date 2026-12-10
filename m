Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796939566;
	b=nKUw6FmU8hyVqB/BvHvnk02ZsgpcCb5x1XiaruW8O1W+pdtBr4TjbwdSkJMC1WayUy+u
	 3+jj1qOFuWSkhnpMSaGTyLRzSzPFClFWQDPsEpUQPoLL8eQX9ouUYKqKuxo6dw9ttoOxA
	 x8iKeReJ7kpU/6ufopALBR7sg72lJ9hOqRhQ1QIvTmem/qwrVqKeSJQXnclWhE+K/bAp8
	 YjRJ2q5eUiMOkfa32o7N4Jo/wr0l2bbGyA1CyyjawlprIbYjgh3/tSLIilDwYk1NlGcUL
	 Q/LZBFL0dEq9gK227MMnWCYjSRD9pHphUq9OW3kU0jExM0UEs/TOiTs4D29gOSdEYAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bBYyrDzNEwoUVe0mwZuoJgetm8vwCHXbQ6X+0zXXgFo=;
	b=U7NCTZvDoIws2tVNlinPiR8ooqwC85dVQu1Bgzmhc+Bo6jiK4PvtS7uYoLiy8Zqz0ROO
	 MDYYVDyz9V00kAV4Nc5OyNA7rG3x9kPrraXdInpW7aVsZemgDYMnc9dB5wZ9BEpmaIxWm
	 nsQ+oSDVje10m8+Xo+uVNmuXHs4qBj5DH3lYPWrA5U5JqLQrKewEaPno7uTH13PHEkXAC
	 p7u2LFAKkP0EjAiUQyWb6y60pFzeBveIXiH29o6nl7M87pDGcac+fzGb+0LEEMz2LendA
	 Uxp4o6wPOM9ONJBd7GgkrapJx0VI5ow0Q5xvJTVGh2Hdo/V9dU2oNAZ/jhDDo3Ttx0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pz5j1FZK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873B2606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 873B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pz5j1FZK
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so1268a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:52:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796939565; cv=none;
        d=google.com; s=arc-20260327;
        b=m2RiAdHUJq1byKxuHmOVsGg3wPAr/6/9Q8R/Hpu8nmRVYotK34wp/kE7ATUgRE3UKf
         64hlxfgtZYEIQTsZtxMkzoPtmZKUtuuR9V8Yd5LGNi0kuIC+mRvTRHEHb/qD41YowISi
         HpQTwWO01TsmspyZInDohz409WjJfAF5XRO7NJv+74QcZr6BA0UsxVgrEzrrvgX9K2vS
         sQx26DXcvyIEBZBaHh+JrST5Z5hY2So5z1kUf0mWayHWMdMXvtZckRMd7ALsmsZ510px
         DJkCUz84Ih/8JltpLoviJPQXxUDdGDeyGHM+nkDRwzpikeU/LKleYRe8k4MUABWQvhWI
         7SsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bBYyrDzNEwoUVe0mwZuoJgetm8vwCHXbQ6X+0zXXgFo=;
        fh=eYQbgD2hQXTpZvmlbqNTgPrbJKgoOo+k9N2IeBTxNuU=;
        b=Zg8TyaCarnGNzFVO8KrtB4e21nRUfq2+KKhh9iEbJphlNuvppD89HNx0neTFhH+xRT
         QBa/F7Q3nUBIvFRPj1DcFa3btuLzrY1CRu3NEfrmcADn5C4SoLDYvSjNgU+LvUCiZz5m
         SwWVI2DxA8IJqvrArOUUq51PYpgirHUGBaiN88bwRiHtz+6eB9JoiEzpMfV5xK4QcXRb
         1+Me9GRlr899GO6fFS7cX2V8jENrbso4bsF9jW5X43algL7JUMjWnQ3zoCTN91CdRzid
         oOKxPDWguV00kTMpqaFk6rYni4R8W2CRpYRIJVksATnFWTaLTmDbXVW7xDahS0mwycGQ
         4PbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796939565; x=1797544365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bBYyrDzNEwoUVe0mwZuoJgetm8vwCHXbQ6X+0zXXgFo=;
        b=pz5j1FZK0I2roqN4HxCIW9cXpj4r4Cm+NI+mDkJtgLcyWNKfEbZOATsnIxKj2cdDdq
         TowtAgPvXPizp/xxBQ703KDrwT0DlDYs61L00/FxTOR5pahpnF8atJ09WrHHNi3KoNJg
         WHEhPXcmMMZFCB0OZPr2vlXpNqkZ//v55m+Unkdbg/EIryCJ7RjcjLLHcWVh1OG27LPg
         2SQl1NjxQumuBRkl2RRAwjIhV3G55TfURS20nUgQqAvmQCFA0bbSYPbp4vkvYEM9Oad9
         dQ8552APQ0/o61/lHSzZwVBEYz7t8N7QkGJ9K5C07KHJGWZE+RITEEjqnsz4BKTSM4Qp
         fKWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939565; x=1797544365;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBYyrDzNEwoUVe0mwZuoJgetm8vwCHXbQ6X+0zXXgFo=;
        b=fH/UvDokY0b6boEBu4EbAsQ/5rWDRuc9tgtgAq5L17uQbKFJpHCdna6bIP8l5BCJLH
         ZH0E24QEsu9wYfCqTnKvRIslq+Y32zhRWUENr74+JF+jK1k59MmnTqJLNzUHdFUhaPWm
         08PK6rpRXn+QBkVg+iVhXXxYqoOgfQLuJGclFKaltgs1ma5GeLQDgSE+gjWCWn+b0ARV
         N7zlRY0wO9VDdMe6ZGEPxddKXzQfa8LYzqyBGKUm68/OAamDytskbZopiLCvxQhH5xTi
         enJLmZewMnrWMm2Ju5ST5HlrP+biBP0u/cDXYXJ0xYFfvlCWSLQRwFxKERBAhHIpqN4Q
         DKxA==
X-Forwarded-Encrypted: i=1; AL+hErFoZx2HdFBnksp8b6gcuTYqzDCeGehlIMsm4Ce4HVNe82dTAlXct6eGrqJkLrfV/odaT3S7cRg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdUJLsuUABMJ35YIF/oIF/PnZpiXzhOo2QnHTnBn1sl7tnmAhS
	8K/MI+/VLhbUeeVwcJsf/BcVa9uL9bHjazYo1b66y1FjBSVgIruxQGeDxpVBc9T7d8O0bfmEW26
	iWFQA378N+qtwd3CsCOwUVmcY6UGlIo7xBiW796bUEluj/GXF8t8IzTBI
X-Gm-Gg: AZFdTZd5Z/AQDqoI7zRNzhL/ra03pn8KyYVtqNRCvXaOJofxN2U8Ht5GQ1BtH5lBtgY
	4VVEAYwwrJbWddxkwV4dYYM24eoi95B+JKYDDJ/Fi+bLAUpvq+N3V1OB45BlHmnouHqaOIM0fl0
	H3k91tU30ig7iNrf+L8NNe26rERVlYt16kdlMZqtmZIlwGiuqTmxLJZ2Cz86iCUD6nEagaFdTYy
	gAU4+bSA+bQI0P6UNCI8EXsFTgkolkOETQ+ys1yw+mItVOWJGib2JxoA5FxjcoHIQN1LdFI/62q
	FArZldGj4MHctdsFoFtf8BFXH5fPnaEBcm9q96VlSQ9aRnj2Q0QrTD9KOHVwzgwolEZVvdERtaz
	Wo/h+04yMmNJTZUH4b7mq2g0iJzFrYUhinKh6ogCtYN5NpD5ZXAOKWGU2Mw8oziyc+njF/eO0N4
	9OQcYg8SkpJToagAPNclTrliL5E8By+YbbRw+s6M7xD6fXkCN3v7SGqmq7WpNjW7B1L2KSgHovd
	2TmUFTBH/9mrO/fryo1
X-Received: by 2002:a05:6402:2389:b0:6bc:c22f:b487 with SMTP id
 4fb4d7f45d1cf-6c1a385a064mr3351a12.22.1796939564467; Thu, 10 Dec 2026
 13:52:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-b4-netdevsim-rx-uaf-v1-1-d314e4a9b303@gmail.com>
In-Reply-To: <20261206-b4-netdevsim-rx-uaf-v1-1-d314e4a9b303@gmail.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:52:33 -0800
X-Gm-Features: Aa3M54pWn9HOnT5HsSaFhIeveCxek8mmKR5pk8tRwG_s0X0q0RI5NZzqOCeSLHQ
Message-ID: <CAHS8izMeQDChJSD-QdsQdbdErDBqHNrb8VSs8+7YcBpe5k1GtA@mail.gmail.com>
Subject: Re: [PATCH net] netdevsim: fix use-after-free of skb in nsim_napi_rx()
To: SeungJong Ha <engineer.jjhama@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Breno Leitao <leitao@debian.org>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 3:40=E2=80=AFAM SeungJong Ha <engineer.jjhama@gmail.=
com> wrote:
>
> nsim_napi_rx() reads the skb's queue_mapping after skb_queue_tail()
> has queued it on the peer's RX queue, where the peer's NAPI poll may
> already have dequeued and freed it on another CPU.
>
> With AF_PACKET senders on one device, threaded NAPI on its peer and a
> 2 ms udelay() after skb_queue_tail() to widen the window, KASAN
> reports it within seconds:
>
>   BUG: KASAN: slab-use-after-free in nsim_start_xmit+0x693/0x6c0
>   Read of size 2 at addr ff1100010124a57c by task python3/200
>   Call Trace:
>    nsim_start_xmit+0x693/0x6c0
>    __dev_direct_xmit+0x2d1/0x420
>    packet_xmit+0x195/0x2c0
>   Freed by task 190:
>    kmem_cache_free+0xf8/0x390
>    __netif_receive_skb_core+0x2155/0x2e30
>    ...
>    gro_receive_skb+0x4f2/0xb10
>    nsim_poll+0xe2/0x420
>
> Read queue_mapping before queueing the skb.
>
> Found with a prototype static analysis tool I am developing. The
> analysis, the reproducer and the fix were written with Claude Code
> (Claude Opus 5.5).
>
> Fixes: ff2ac4df58ad ("netdevsim: implement peer queue flow control")
> Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>

Reviewed-by: Mina Almasry <almasrymina@google.com>

--=20
Thanks,
Mina
