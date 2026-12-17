Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531442;
	b=fL+4BCDc2P2WA6828SWcgNGodl2GKfqzvB5TZr6vbj27MV5Vddiu0V9Kh7Iusqoue6n/
	 S6thSDGFcFm3XgR7yGU3ptqgaKWO462u6r7l0shjZlm4BFVFYHJcjp8r6jwksAgInUJud
	 NugyGGixR0Zlusi4RAOcOyEvQahzDsasc8lOpfM5CTbTkF8MiCX8mTjTZAhiIR0yD//6V
	 cKV/V//NtpQGrL/cnHavQSuB50SH1nkJbG0h0XN2sXqtT6+NMUnjobsHo977ERJPrN/iZ
	 Tg7NHXxyuna+eCpwMwKc+NfbYOdXP5l6FZS6zbFWF/aTdDWUNy8x50BfQO4vTpmVidg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iz1hHHpLYzdcJJugCHds9EocYiyxTc6jlb42fMfluzw=;
	b=sIi3setucnUq7E+8h88ymHQ/JmVHeEn+HX8kYHxnrS+RPazmfRlNbNjSPLtOquB7OZ+3
	 3XkRJDjux/TvN5jMr/YiXdTFvJM6aV/8jKvvkXvPmWii3gIz58M3d3Z1xbdHeCw7DwA/1
	 lMG1Yt47JuhOapegj7IKux7niAVfg/4YatIK20T/ZwKMlugJ5XReuyNsXv5MigVgOAKPf
	 O/aGSWLTBIQn3ylT5kxDPtKY6+IMJ45g66ITfwtrdWvJ5JrfYZWuN0Mpl7Iwfttj3uTEg
	 JBaIMu3gtXTZC0r9Cimcrn9DKLw+MxLXs6+UNfZCgbNJtSoSEEc5AaIZ+gT6yKRfnCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DnOaOKwF;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC169606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC169606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DnOaOKwF
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce3cb325425so467025a12.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797531441; x=1798136241; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iz1hHHpLYzdcJJugCHds9EocYiyxTc6jlb42fMfluzw=;
        b=DnOaOKwFxA/nQ2ofzgv6cn1m7o5P93U9ELIHuEq2ROsU2EtD9N0QfOeZhv9MlA99oX
         RMtdMdA+rkH8PtIb21cPWTsOf/LYN7dFUi8w5XF7oaQu6lfX6f4L7HNV7hGrrHcvq4yi
         MkjVKH3jnmIyfzd/uxbaDnxObOA/f/X7fYlxWsMsMJWSB2xzCKYNtNz3+st8qVq4AeWI
         3kpqW8VcJcxpGKreQO3HsSoTSka8geeMj/EWwhq2JrAotOJrS6l7Ce8Lx3KYOMGkjdui
         wxV+3SJlxqK3QpHlE5alnCCCOxygC++5bD6tU/7g5wh6x9UXNceOh2RR7ZlssxeNyy58
         MZjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531441; x=1798136241;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iz1hHHpLYzdcJJugCHds9EocYiyxTc6jlb42fMfluzw=;
        b=wJ8jtz7NfokKPLRGMdOkOEBVDlrSk+AFVIJZT0Apm+Aa8QSA0ArzXw/Nez2u8acdto
         NDZbMWe5wAOZn64Mf16862y9kraEuBf4wCsOk/J9Li6BoqB9e//fvbrXS6jueKkeKvBi
         FMZXZPzgPhHmacqvGEAc4XMa3FhYIkh63hCydTaJPhofxoo/YIMvnivPNVtlJ0TuK7R5
         ziMAPkBFE12xUZ1QBCGbH/AkyjdE1Zh8f9/KQA4l2J1rA2VjCgKUqIPGJRSppQNcFtWj
         liERZDUBI97Z+xE9wJBFUI+nOfM8un2Ey7J5F4MU7eVG09pJc7RKtaPk73KfpTdEXbwI
         2Xew==
X-Gm-Message-State: AB4q+uHKpprEsBrfffx9cVB+tGcuM1IkFz35Dt6XBEUW3BpVFw5LHlcL
	wFyYcQSKb0EKNxCPJqQmvZb3Wj0QTmoPWPDyCZ+whchRMOETmkYqGdgp6m9ROk+NEvjoyO4Tfj2
	yDGuX0nE=
X-Gm-Gg: AZFdTZcHE6qNnU0X2uwMfe8ZG0y/qMSP/KY0Wl5EYb3nBHwjS6BTJEROP5JmT7GOJT/
	sHUyrOa+oGFA6kjtaDPKT4kqtH1pGtyHgtf7gfG1mRPe414XNQcv3/qseXdqYW18lNH27K2BWdc
	UMTKiC4yyrezwsFd2w9CE1VgzLTWA1XuayOEx1+e4AO7WHHciMC7Eel6VQKTkwx1QTk3NaYOqOc
	vig9+qyKQwMLhS9lOfXziUfhTXmd0SIUd3/vOAAWXMP/j9RSCTt7ATyavVTAn8m1VkccxVK2A0v
	cTvUE6WxgqjzbBeybtXRHINEaYnhMlgV+sUKH3iFo3sPrAWYZzZ1mSJ0sWIsXgPnUsa2TNdfqIl
	JT9yc9FiAg9MMtgeccROGpBKiIQkFpEHID+R7f16MoTFDuU2dNKnXHzRex6N0augF/6OwOql2Vk
	8rXsH+z3L+Fs4U6cgodFAS3LNJtL1DCXEGFzoYrfiMwSwlhYOQ35jTd09/x9iU307QWFmnE7Mr2
	gju8u/g1gN4IthcEtUB3/SCWFzX1hz0P/4XyP6JpbrhYmZAtuqBvZRGY0g28PNWTtBodgDVKPjC
	4TwNoxlLDBrkjQ9tG2QehOpH5iPW1c4UrVcGqXB5jM/E9S5450hT+oyEq9W/8cY59SQmDhaJ6sA
	cQr8IWU28F8jZwgs2M2i8BYvOoOG6wjru7Do=
X-Received: by 2002:a17:90b:3d82:b0:3b5:728d:2d1b with SMTP id 98e67ed59e1d1-3b9701a77b0mr2214924a91.43.1797531441149;
        Thu, 17 Dec 2026 10:17:21 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm9255114a91.12.2026.12.17.10.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:20 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 00/10] ip xfrm: JSON and color output
Date: Thu, 17 Dec 2026 10:15:41 -0800
Message-ID: <20261217181719.309782-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

The ip xfrm commands had no JSON support.

  $ ip -j -p xfrm state show
  [
      {
          "src": "192.0.2.1",
          "dst": "192.0.2.2",
          "proto": "esp",
          "spi": "0x1001",
          "reqid": 2,
          "mode": "tunnel",
          "replay-window": 0,
          "aead": {
              "name": "rfc4106(gcm(aes))",
              "key": "0x00112233445566778899aabbccddeeff00112233",
              "icv-len": 128
          },
          "anti-replay-context": {
              "seq": "0",
              "oseq": "0",
              "bitmap": "0"
          },
          "sel": {
              "src": "0.0.0.0",
              "srclen": 0,
              "dst": "0.0.0.0",
              "dstlen": 0
          }
      }
  ]


Stephen Hemminger (10):
  ip xfrm: JSON and color output for xfrm_selector_print
  ip xfrm: JSON and color output for xfrm_id_info_print
  ip xfrm: JSON and color output for algo printers
  ip xfrm: JSON and color output for xfrm_tmpl_print
  ip xfrm: JSON and color output for remaining leaf helpers
  ip xfrm: JSON and color output for xfrm_xfrma_print
  ip xfrm: JSON and color output for state/policy wrappers
  ip xfrm: wrap state list/get/sadinfo in JSON context
  ip xfrm: wrap policy list/get/spdinfo/default in JSON context
  ip/xfrm: remove unnecessary FILE args

 ip/ipxfrm.c       | 882 ++++++++++++++++++++++++++--------------------
 ip/xfrm.h         |  19 +-
 ip/xfrm_monitor.c |  10 +-
 ip/xfrm_policy.c  | 117 +++---
 ip/xfrm_state.c   |  79 +++--
 5 files changed, 642 insertions(+), 465 deletions(-)

-- 
2.53.0

