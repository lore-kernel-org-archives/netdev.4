Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796555051;
	b=2ziPx1qhfSnG9lYy14cF1QsDwUDhqiEppgIvaJCvvtbjxQZutN/mKYZKCCBCyXontFEk
	 rPrHHIg0JimkfB6RzEAwNr+9DNeIlojLCEc/KYBaMis/TYeYfHWhnxQEbl/hMhd5qZhHQ
	 Gq+h9WxlDvzMRtS+2i7/hKuD4GXj68vv1MoYb2SnOOcXbpe0BcWCcoH5VFjM734tIOTa+
	 Wnf0b8FnZxvnThx/mjIHjYqf69Z9zDG0caVbYN8KRSYwn2gftj3am6uSwJYceBbcct8Rq
	 JEX+eYh8wsQ66pol5dieYGQ3F5zz8oMQbklaH19qMT/Zf1JpToMHJ13YoYUTIa4rL+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=g7kQCg7z4TETNV1pkpv2hAHId5cFTJXz7kPUVFMLEOQ=;
	b=lYXdVHAREUhszABIzvsQdmukHe3nN6qvpaGPlYo4BJbzIuyREEqJVeq2zdPez7nsTpuY
	 cKmjK96SW7xIC48EIowkaaQiI779UBmpg+LjL6jRnh335240eLlD06oj8ln05ocYXLMMA
	 GvWecZ5IlmJWS0c3mp4nAWlcIxT4kR7qz1ZZl9RsmHoQ1e5h0b11C1MlOURsweQbvbTjg
	 JogiEosN9r4lWD88BRpkpxLechRkt1dhqPTL52LdikHw1WfRc0qWb9cPGqjVpc6kd2MDR
	 teTaMF+h8bvvxsI6v+XvERgVw/5kQeyWYVoQkVOdyX9dkzpZ6Dp/inVSm2A1k3LAMcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nM2m7+dZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BB8606A334
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 11:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21BB8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nM2m7+dZ
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c14f3dab0cso1817867e87.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 03:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796555049; cv=none;
        d=google.com; s=arc-20260327;
        b=UcZ3bR9civPSWnVdk25MkqnbMKQX0bSvXqeSObrKO5cOCmDbSmRL4HHutrFn1JwA0O
         KgptXkr45qPmVk/im+xhRt57Wxr5dne6th32ijsCbOFNQCf+A/GstyY++3UMDz3gVZWl
         GJYDBOdmlLbv7K2KxZPQSxcIzxdV1aUgBG/fcjUWNiH3vt0OJ4UV+WnhlMxbWlzosXKA
         q8sX9oNhryey4LZkmYOivivr3p2KEXjZaMl4+1PD0Isz+Oh7zn0+qBV094bNg+vA3Pfs
         dkA7mvB8YTVBMhB2AmwCWDjljPHYb8VE0UweObD4iD6gAXCelzXriUJrgSk8jOp84tuL
         1oqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=g7kQCg7z4TETNV1pkpv2hAHId5cFTJXz7kPUVFMLEOQ=;
        fh=FugubbcX+aT/DcgBbUp8m2a9idgoUq0Szgbgk7igeAQ=;
        b=JL6Gw64KFdshJqXr1bjNiBUcnITHfSx3EQ0ZW02jjr9oz7m5nqwYVXvDXQdglZtNao
         byBeWxL9eV04LlK7Ad/JdMUKFh+4uS0vZHupY+VUvt3H9+LKmWEW8Ne67JCulSsyji05
         +2OFGN6aSi4vueLrNIckXMRZWZVUDOmj5sqkRZiTGssEb0eRkvgN/GiLDyO0xTzhlWty
         DUn+eSsVC2ATkXrwRigJ98U+n2pB2TL9T1lAhKYn9bdP8BNw7A/YFvKzPw0QKxHwF/c5
         FYxH33klK5yWBYb/mUsGW1zWD5FhjXzn7cQosW7qRRz6vBZj+OL2slU7NmvH84eQGBde
         W9Dw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796555049; x=1797159849; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g7kQCg7z4TETNV1pkpv2hAHId5cFTJXz7kPUVFMLEOQ=;
        b=nM2m7+dZO7O2/ZUmcRmX32yVCBuR/Nmu/AttnXpJGhQGWbwuDoTHKRVE71ufvFOO0D
         aQyA7S8NyNj2tuCfH6rOSlb0qZoz6A3/3cP4J3hjX7u8lzcpjKRnM3y4myrPkoPE4KHO
         WmlP4xRGWzjFAwlbCxxn7xsr/VhKAgw4iKATRsGZPDF+YRYx6l0nvqA5mH8kFKVJF9C7
         x/sXlxw5PSL+0mwg5RCCmu1ONpS95nSP3XAJ2jWW4gpgfkD7NhrZkVvyO2LY+k4hnbgH
         D2AQ7Rs9rpFrKFTh6Yvp3NgSlwKKPEap8dAkB/U+CXdj/puQhDWlH2LmZzCafV5EUxTC
         VfkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555049; x=1797159849;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g7kQCg7z4TETNV1pkpv2hAHId5cFTJXz7kPUVFMLEOQ=;
        b=oNPGWd4CnPpXZ8YZndPLSPndJhE0Cwi4ArIBHKUOYI7tNapln5akpjiFFoVzlv/T94
         zLw7lojUPNZqQBrKk3rjcJXvbELl+To61NhmkY1mlgYW0dhkG50Zt3DNNbuelQHVoYzI
         O7r4LHL1HtgtuoXBN5alDFFTobQ+Ynzg5bm+iuQLAlQWr83mWd/+m9OpxDvSY9ypjEcj
         T1PGc/Fzm70hXS09/rk8DQHYiA+Qgi2xDU73nPdqiD+Ys+7/+im4ue7KaunYcslCGaQU
         iiukmgevjPSsQsapmPJ69dlFQdFMCPy2HL7Bx+n8g1dUajNwkX+Xm8HpgidzDv4CK5lp
         LEpw==
X-Forwarded-Encrypted: i=1; AL+hErGW2+aYUA3MIaeqEtqVDoqpN3wvFIjcVh4VFWcFnRfR8mw0R46SqaStOeMlRGk51TjiH+DhmUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9LDaaYsl3wUj3cLF2GnbVfZN+SJAuMKsPRznnEkiT6K1c73f/
	Wc3D/PGutNhrPVAfPfrvLhGrtHX9tS1fBgZnny9/YYpNbpKUhfHa04KKcrRQb9dPmDzkOf3kjIX
	L0nQpHma3hjMuaYLgQ2A3XbJVZz/Qevo=
X-Gm-Gg: AZFdTZcxFDj7/sLoXJKWIHOSNJuB55ohSNE5NUh/7Lt/40RRppWykM7Gk36trmae8NL
	PCR6qPs2jBFMck+tj/0IUYIF/i/zcehiV67jkpX/xP5XQA9apcqw1OFjNlN+6J+dDb4ATQ+ONOl
	FUybZR36iTRAJBDBM4dDxjWpxpszRGxp2MprW4tqd6NxENcrPb7oWVo+rptxEOvRUjEUWuX7gy/
	41nUEOIQaMfvXdLrKQe1pzj1mzfHsQH5qVjfZQKizhTpsKNxJIZVXlX9ATkr2uEzc6ZASQgnPCX
	1ksjXJe85qam6P9WoUKsO7K1Ktg7VDoGchnwSgR5I+ChYP0OVxR1cMgxNesQinqpROd5cwAfrYW
	VJQ5l7dIvlBfWL4IlIzr/qYWrgznjcYAOqepBUrQ3+vNAPoEUnsQ7qUjMt0bPc+B0x+r/81XHcT
	ImhMNCV5vWKknpO8nNl5rB2azLunlx5hE+B97/t1hE4m8ffRUAQX6JSVMjk7BhiH11qetfG9/Gk
	XCs18MYCU+lBRDNET5m7g==
X-Received: by 2002:a05:6512:3d27:b0:5c1:ac31:b13b with SMTP id
 2adb3069b0e04-5c386188688mr1757075e87.32.1796555049083; Sun, 06 Dec 2026
 03:04:09 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:04:08 -0600
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:59:45 -0500
In-Reply-To: <179655462622.3307.9541314615601036808@kernel.org>
References: <20261206105215.479-1-luob87709@gmail.com> <179655462622.3307.9541314615601036808@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Sun, 6 Dec 2026 05:04:08 -0600
X-Gm-Features: Aa3M54qv7kp-ccFgxEqgLCmWzNuo38hhQkEThhY56OSWnpCtonGYi48tE1qz5b0
Message-ID: <CALa7h7FbseMt91MpFfbreHfxiBuL96P_=-bExSWK6-JJObFZug@mail.gmail.com>
Subject: Re: [PATCH net v3 0/3] nfc: fix LLCP, nfcsim, and digital teardown
 ordering races
To: netdev-bot+sinfo@kernel.org, Bin Luo <luob87709@gmail.com>
Cc: David Heidelberg <david@ixit.cz>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, oe-linux-nfc@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Here is the discovery and reproduction summary for this series:

- Patch 1/3 ("nfc: llcp: fix work and timer teardown order in
  local_cleanup()"):
  * Discovery: static analysis and AI-assisted code review.
  * Reproduction: theoretical / not triggered into a standalone crash
    without delay injection.  Regression-tested in QEMU KVM (KASAN,
    LOCKDEP, DEBUG_OBJECTS_TIMERS, DEBUG_OBJECTS_WORK) across 200
    nfcsim load/unload cycles with active LLCP links and against
    tools/testing/selftests/nci/nci_dev (8/8 passed).

- Patch 2/3 ("nfc: nfcsim: stop link and works before unregistering
  digital device"):
  * Discovery: static analysis and live QEMU KVM testing.
  * Reproduction: triggered live in QEMU KVM on an unmodified kernel
    without delay injection while unloading nfcsim during active LLCP
    traffic:

      BUG: KASAN: slab-use-after-free in digital_send_cmd_complete+0x76/0xa0
      Write of size 8 at addr ffff888007d9bb20 by task kworker/3:4/66
      Workqueue: events nfcsim_recv_wq [nfcsim]

    Verified fixed across 200 nfcsim load/unload cycles (29s total,
    zero KASAN/LOCKDEP/ODEBUG warnings, zero teardown stalls) and 30
    rapid back-to-back insmod/rmmod cycles (1s).

- Patch 3/3 ("nfc: digital: stop works and drain commands before
  nfc_remove_device()"):
  * Discovery: static analysis and AI-assisted code review after
    observing nfc_llcp_recv() callbacks running during nfcsim unload.
  * Reproduction: the nfc_llcp_local use-after-free was not triggered
    into a standalone KASAN splat without delay injection; regression-
    tested across the same 200 nfcsim load/unload cycles and
    tools/testing/selftests/nci/nci_dev (8/8 passed).

Best regards,
Bin Luo
