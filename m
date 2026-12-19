Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665847;
	b=XjZlW1I4Z5c/ISwnHRxXz7EbvaEyAA9R/yFr32imFrsrBv/5q9jwOcJaBJQWlBkvrf8D
	 kH/OrNUTuJbmQza8QjHHlS0taIXyZQQRpa3aQnEyV5G/26KavZatoFJGHUawxGs0SJjix
	 iGqGrMf7QdBMOzcIiU5/1gXc6EMSoNQ6R3nUcM4xxhiBIe8g2+SdV3pNahbe5mQErdh47
	 chWMREYpCkWr+sjiWtRdOtQaxxpzzU8RUvHPx8UWW2K8zjuPwyseOXdAY74yUDe/kNxjm
	 hLLjZ+4EKKZOJDN33egr69TDKC2jx6DOeFy5gvA70w0es8f3WUUgYF5BLE6UmUZNsjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=FAX5dYKeljy40XZHZG2TITgcroZa63ImP8t5wX62Ics=;
	b=k6gWjm4SaZttqmuOKIY9BCsIdddt9/afDXxjQ3+la1XqIbDzdbhR73JXX/2jcBspGy+l
	 Spc9FfZ2XOhFUa6WlTgK0pLXam9+O1Sb3pkPDyXanz/Tcl+FwGb9ZZW3XHGjl5cCUrCii
	 GtO0stPVJM2aw2qipKLlkSQ/YjzG3qbVLdepVe277dfeg1czW3Rp096JZxYMIyzfdGpfo
	 Z4+khDqCL/DMN3w0oMa14KIvcJYJvdgo3U2aIk7Wf0r5bp4c3uY3XQjSDyodIaRcYF8SX
	 wj013ICMFBmJAgQz2y61um/EY/GNLsI39zKtQNGf3sdqf25joTo/UQC3NsREU2wAQ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCiMNzmJ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E988606A333
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E988606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCiMNzmJ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1551060f8f.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665846; x=1798270646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FAX5dYKeljy40XZHZG2TITgcroZa63ImP8t5wX62Ics=;
        b=PCiMNzmJLKDnAn4gMTVjxdGd1KimLh3o6L1JF5eIVbw6ULpycMwDM93p1DSarHGm/N
         1ysvX3PtTypYu+BlwiJi+b4GsnxZON7hedexUvIKzcZmuxCHfZ+b+JBMXMlmuEIxJVQZ
         ArzSL7QBNsrtpE9o71S5TlkEBIErNVfn3wi0GlrMxznlEyxHKsRAlv4+w6UNmRIasDsn
         aXZ+bGC9yHsFiUNnvZ0xwhJBjMmbfUF3AsUYjMc9mjCdpH4DdRpwh+DdL47fbCtJt/8Y
         N7lQQtJaZjLXwSoefGDUeBIAkRV+M+TtSYatqM1ON5xleCi/ndGrwZZQljdaisGCx7Dm
         ur6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665846; x=1798270646;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FAX5dYKeljy40XZHZG2TITgcroZa63ImP8t5wX62Ics=;
        b=Li/F1G2OGKvNpvaduAib9YaaEYIdzHx9MQGoEzgYmmrYFdbdzd85mleGncSbRipj8g
         GOmIoioDNRIXSNw9lmmrOU/kWHRa5NgaanwUR27swk+QqJ+jiP5QobFxk6I1hc0buDBv
         vpLvpQrGjwGhd+UCmwSDwxjHzVimIm5CeA8MfEoCG8bQYIl9GRoz0ZpaXa0wySqk/GKL
         KUaPJCuIkDKcdgvkoDIz6ArQq9GxcSf+UUJyJNkUDLl8Tk0UZiZIQmKhnHYNGwvtgPip
         kyrDWi9fRSQyQviza9VcehqVjQJECgYZlupTnS1VIXQTgSXDzjtgggKwzCv8JBYymDnX
         elyA==
X-Gm-Message-State: AB4q+uEdx60jmHbySaNzZN6qlD6MBG/3u2qr6NfJYU0ZsxOR7vrozgsH
	NOYa8a9FniGTqXs0gbSVJkWCDEtCzW9fusj3N3Au+5Dgo9sO6YoUTPmtxBaM1faB
X-Gm-Gg: AZFdTZcY89OZ7RbV/1/kIXYtMztOV/bZ6z9jcOAiNvLxwglY6dGjo5mJvf/Ie/2ikjK
	iQam/ku4136EVd0ATEOJB/iA9y0oPp+2gj1cfDN5msb7F3Evp6aZPHYjotxAV9KaHjLfuJD7XUI
	minbAayk6Z/ujZjv+MIJ1dzEbk6aqbrdl/LAceFrNhrRJyKnl1TwUMillC+nAYtYr8SYySzZ6ud
	JTw17yauS0riLORQWcX4cSL/bPuFW7fF7Rx9VXnzV7aEN4rE5UQrowEQ0wu45tnvyufZ9OdNtib
	fqOGyVRBCkAhqwnAvm/9sWCgyMoD+RxsMmhzVVE1hA4+3hqnUeuiNH/UekT/AIc9e9Rw9a7QeeS
	w968Fda0F/KPiCfZyI28woVysDZ/vhG2qwZr/B6Is/Et+CFMmdFkixNfznESbENBYd65sE6R/aP
	ZLGimbsnXoKmRmh8XX7NUVwQ3Wh6gX3YRMdW1p31CUggpbs9srn6NSEDpD+9t4AI/e4G9OI4inp
	nGDtwQXQxOQSL+3lD7ZpNS/3DeIx3ZeIfjtJymDwgdODQr0CHEMsrLSYbrYJCR1uu8QP/OrCvl9
	9nCs4ZFZYFJdOJdLwA8V0htOTkTfnhWV27/ehRSH319cwiSb9sb5Ctg9c5SLWwLB8uTlHR6KY4R
	mNTZSbFLe7cDjM7VV
X-Received: by 2002:a05:600d:82f1:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bdb28ca311mr9993945e9.25.1797665845596;
        Fri, 18 Dec 2026 23:37:25 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm49335465e9.13.2026.12.18.23.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:37:25 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org,
	oe-linux-nfc@lists.linux.dev,
	linux-hardening@vger.kernel.org
Subject: Re: [RFC net-next v2 0/5] net: Typed peek and pull of linear skb headers
Date: Sat, 19 Dec 2026 07:37:03 +0000
Message-ID: <20261219073703.2066053-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CABBYNZKz5Y12O2TCSz0EfSTGV9qA0YixbpF+KGxNvL73GMvKeg@mail.gmail.com>
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com> <CABBYNZKz5Y12O2TCSz0EfSTGV9qA0YixbpF+KGxNvL73GMvKeg@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resending to the lists in plain text. The original reply went to the
individual recipients with an HTML part that the lists rejected.

On Fri, Dec 18, 2026 at 03:56:48PM -0500, Luiz Augusto von Dentz wrote:
> Looks like there is already something similar sent as an RFC.

Thanks, Luiz. I found Jishnav's RFC [1]. Both series check
skb_headlen() in skb_pull_data() and convert the same ACL, SCO and
ISO receive handlers.

Jishnav, would you like to take the shared helpers and Bluetooth
changes forward? I can follow up with the NFC conversions once we
settle on the interface. Three of the four NCI handlers can use a
const pointer directly. The interface error handler also writes the
masked connection ID back into the packet.

Both test patches use alloc_skb_with_frags_test_tail() as context.
That function is missing from bluetooth-next. Moving my test after
the IP tunnel flag tests and registering it before
netmem_ref_test_page made my series apply to both trees.

[1] https://lore.kernel.org/netdev/20261218180609.52-1-deepspace185@gmail.com/

OpenAI Codex compared the series, checked patch application and
drafted this reply.
