Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929294;
	b=1iTFqvfaO1fKTq+v112PXlolM0JzfaYZGravEdPMf4Q+iSz0JWFVElVjhLvt4Y7RU/jG
	 jLfk6EJfiqxxiEZa8Us/ToPQAzceb78fUqXbeenWt7RCbpNxLnWQ/mediGFfhjXQDA72q
	 i7J8uYOKrcAipIT2LmzDiY0ARE0owaQ2stZ+nNbhBfgY6/bwhvP+zpYWTxC0jDfDlfz9S
	 dRQlUDWlY7OL9md7GJ1O1lzqx2psF5Dh8R4qOhG6qVaerMnzmfQBUA0IAwCA18y2TmN+6
	 oelzzHl+CX0Se/Ga4cfgZ+ZGfKLOD7QIPJYklm44SMcwP3F9xGBh0zd54w+wUxjGhnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=/CMA2auWBXhZLATBexJxctRLh/re6V0vr9Lv+zz7lTg=;
	b=gKvM3N02m+/OwNP19se0TV+FNFvd0DjL801eR7huaj5+yvuQWHuVz+SFN+y+oheQ3H54
	 zTxYNsEcwmZ8gRwrPYYRQ8WbbyJengFagk6JqjTbfa8FALv+HdtnaSX70KvP42u6Xh4nC
	 toXh36iDETyso4pJAMIRhTSeXZdCQ8TYPbqMcj2rLyLe2XN5qDWJeYVNASmru2vtcoy5L
	 w2wWUZJ4cLr/zbcCYZ1NNxgp0owpxOF65unGwVJeSopfG0fHMJLxbeSFmSyEAp8TZvz70
	 v6Z8XfmaPkAebPLY4r8FCkLPlFTDhKGL9B+V205LvlmMkzire6XHAcpUlFsPRbKx6+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvRaZ2m8;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6032606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 08:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6032606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvRaZ2m8
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so482519a12.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929293; x=1798534093; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/CMA2auWBXhZLATBexJxctRLh/re6V0vr9Lv+zz7lTg=;
        b=wvRaZ2m8CeRTeXF3zs5YW5OoQQLrnwqDlzNGmOtjKT12y77NdvKyATbqvUmQ3F4tem
         IqbMfiFjwGAKIURq7pzQXt8ahYWM/SpYTz3Cdbln6YJeVOtlCYxcAAvAlAErszfV0773
         dXyN+peKf5UmOVQ6GlECxuPhZ46FhvKkh4D0Gq5TTtGI44SacqTuKueUCrY9ldeCSMPo
         J6yc9kOHnpuUARkkqaqVEy1+cyJ2W+NkPZTXHFBVXs6zipCVN8W0FEM3yBAFhfbRm+SM
         xRJbZ6WcIA9Avxefw9iwwen+JEDBfLj51qZasvxqyV6wAXIVIuJkcBlsoSeTHYERvCuY
         JLPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929293; x=1798534093;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/CMA2auWBXhZLATBexJxctRLh/re6V0vr9Lv+zz7lTg=;
        b=tX+8oAqNmrs2fdjOg2Xf9GTtDUr/La8LhRJe8cg67D+LaXdtlsygVO6Fl6nJ4rmx0y
         IBmkDAMLqfp1E+kvzW59g0OIsiQ46/exjY+GqjANoeETlIYxkh9X1i9ttR1fDai3gYCy
         1emkdIHrlY0uwhAgzRKJZ0JJj8p7mip1VqdE80JzQzz3z+tq51ZSiHyrnf+8k/OtD8ij
         FpqxEJcrnyILwMBVYtzlQyU8wq3/EzaJyXMEdEW7qRdNOJ/KW5GVyzwPefFZMgs6acR9
         TGdKAkIDOk9hTE23bxzNhXBMBuIA0XfAfVaaHErxqiqm9jSvo1Ijl8038WQRT7sxMMwQ
         4kfQ==
X-Forwarded-Encrypted: i=1; AL+hErEilXFSNIVgwCkMLnqX9WJGb7WUmnXYkf+vXSZ/fNhWewXCuToecyOJbYsRt4o2xFjtGWc+eIk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeGqcdWsJE3YodxpgvYkFpux0gbiZ31sf9hHdcRbzg94lmg7cp
	xU1fE+48u9lQJ3J2qkZKTUAF1KyCoK9OVo2cpgTic95TXtcoLSV9Nmki
X-Gm-Gg: AZFdTZf1NGLTNf173jyRKDY342uqAXwpqGdsJRqFVnAVKmlsPnJuyT0FnYoC+kmLNpE
	TNiS8w63IWbZxj66lDfaJ8tfKEYy7HILsRGN5vKrF8BRaTrn8Ig6gIC2SBNTG1+orA988GgRrE1
	5MHiE6PzGZdlDXHFBrkYmXmPEL0uECir5fkCYmrVsAYXG2htwSOm67IiED6IusisHv0R/1qBvks
	XbkoA9TMraMlnja2k+aXPWDQbKnfIIx2yLIbOQOrxKsaRfFIh8hacu/Kn5z5sMtQ7Xn3i/udgz7
	+UZATQy/JMj9YxdYcMl5PnlkAlyEv0OtXZaBDb0H/7xxjJkDPCh4IRn+pqBE0hdJLA0R09R35pN
	Dv5TRYn3OJdDX6x79yq3mMnzogqrCn9Cx3PEIqB/coSXxk5OkRMJze9dw1OmFjFoTTphp8xlhqR
	SpSb115C4Jq7O7fIuKwUAFpZk845OhPsQ59w2KLL1AnW4KRfljOoxW229ZSFSwpRDZXcBvAkum+
	KOmykGF79bPl9jT2mgZo1kj4zmL7bA2720kPQTks9OCaJiDqeAUx4gGqMIv7nLVNunCVsz1+mN2
	pT+a8aN6yF1q93sqq9Kz5P/VVrdpLrRcpzMCx7ocVvOg6BGBqFl5moZS/vKJsUOdEP80ppJCW8j
	oXKC7AeyCwzBAgnqQc+ferGRnVW6ZEt82LmWNhkt3bQLZ
X-Received: by 2002:a05:6a20:7f92:b0:423:eb8c:fd37 with SMTP id adf61e73a8af0-430e04d5b36mr1388592637.59.1797929292806;
        Tue, 22 Dec 2026 00:48:12 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm7915804a12.11.2026.12.22.00.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:48:12 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: sashiko-bot@kernel.org
Cc: Oliver Neukum <oneukum@suse.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Simon Schippers <simon.schippers@tu-dortmund.de>, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: usb: usbnet: preserve EVENT_UNPLUG and close
 disconnect teardown races
In-Reply-To: <sashiko-outbox-283691@kernel.org>
References: <20261221032225.43089-1-shunsheng1218@gmail.com>
 <sashiko-outbox-283691@kernel.org>
Date: Tue, 22 Dec 2026 16:48:07 +0800
Message-ID: <179792928728.1993600.7698799992105152156@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

On Tue, Dec 22, 2026 at 03:22:37AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can this trigger a BUG_ON() in dql_completed() when a FLAG_AVOID_UNLINK_URBS
> device (such as aqc111) is brought down and later disconnected?
>
> When a FLAG_AVOID_UNLINK_URBS interface is closed without unplugging,
> usbnet_stop() skips usbnet_terminate_urbs() and cancels dev->bh_work,
> leaving in-flight TX URBs on dev->txq or completed tx_done skbs on dev->done
> while unconditionally calling netdev_reset_queue() to zero BQL counters.
>
> On a later disconnect of that down interface, usbnet_terminate_urbs()
> unlinks any remaining TX URBs onto dev->done and kicks dev->bh_work.
> usbnet_bh() then passes the accumulated tx_done byte count to
> netdev_completed_queue() -> dql_completed(), hitting
> BUG_ON(count > num_queued - dql->num_completed) and panicking the kernel.

Yes, this is a real bug.  I reproduced the exact
BUG_ON(count > num_queued - dql->num_completed) panic in dql_completed()
on v2 in QEMU over dummy_hcd with CONFIG_BQL=y (holding bulk-OUT so real
TX URBs remain on dev->txq across usbnet_stop(), followed by a down-state
disconnect).

Follow-up inspection also showed the matching unconditional
netdev_reset_queue() call in usbnet_open() hits the same dql_completed()
BUG_ON() on an ifdown -> ifup reopen while FLAG_AVOID_UNLINK_URBS TX URBs
remain in flight.

I am respinning as a bisectable 3-patch v3 series (also incorporating the
Low feedback from the delayed v1 review):
1. Avoid resetting the BQL queue in usbnet_stop() (when URBs were not
   terminated) and usbnet_open() for FLAG_AVOID_UNLINK_URBS drivers.
2. Preserve EVENT_UNPLUG across usbnet_stop() and gate open/xmit/status/
   throttle paths when going away.
3. Terminate URBs and drain work/timers before ->unbind() on disconnect,
   and update the FLAG_AVOID_UNLINK_URBS comment in usbnet.h.

(Adding netdev and the original v2 recipients so patchwork tracks the
respin.)

Best regards,
Yaohan Li

pw-bot: cr
