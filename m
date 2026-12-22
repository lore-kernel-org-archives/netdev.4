Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797905310;
	b=pqg/uQd1n6ZCItYcVhJQCKx2ktkBm3mkj/Np2dIV7AMRnLE3FmfF6bO4vZL2O2Q8z4tj
	 +39QpOgmYp30QSBErbXKblO9prMhwh01Rvvk+7/0EAEcNqie7cBJts5DwLF1v2mogW3Zg
	 U/9g6t5e9Q9v+h8mWBhxY7i8PSWGeccpf3nrn7nsJ0OsdcdwKdTiQYcAqmlxOGXLqekgC
	 L+zrFKtxlu8ONU0ug52+9THTTEEqk45dVI6yh4l6wL9yygfSrfjfnMsxen6es0Z2XbJLp
	 na/4nUfG8azcMpiovFP5e4UEFW6J5lnLqCVEQ+iTmw3cxwXphC0s6HNVL7ODd+kn0sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=JtZv8sUTVrw6cLWWMUWpZyvSaQOdSQkuYrJ0Go5IZyE=;
	b=xevGMDLkm8xE0VDMvAZeo7aD2vqnw5yB0My2+ayvfcY70He+9e2w58SsuqYx4raACcWl
	 fPJQbBlISMMEk+DP6WSV2GlC/0bo/yQGZC+EaHaZWP+TqEPKM70Vhufbs/6boTxGP3U4K
	 +xGAdagq30Ob1zuhkDqaw9EYkmvUnuCNBxFLKCMdDaDptc/llejNVcsPtuZnsKYSxjiBD
	 KeF0h+t5epPFFmYI2hALd1zcOIhLuklmuHFca1Lvrk3oHzxkIM/lzped75cWA2eDUTMg0
	 kIqA3htpJQ/ljPCX+RFumvpwW3cXviRx6DOORiRT+TIM7JYm1kMsUnJXyShbjLufVFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+Ny5Hw4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1EC606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 02:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E1EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+Ny5Hw4
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b546061d58so713373c88.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:08:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797905309; cv=none;
        d=google.com; s=arc-20260327;
        b=krpxqW+QU/7+Fo8pxNQQeesi7hMAlJHyW3L/xrM9a+AN0iyNUx08eoqp90geL4Z2eH
         4/b3SnWvjFFXSx7BOU4wQ9Y8zVkkgkCljHnZP++bE+aFWEG3MhUDKpfxcLkb5F9baT41
         pT6PhWhl/Barphm63Yfxcz6lzBrya6V62zN0dVea8kdmpTL1IYAVQSi4JYICZGrKYrW5
         ipEXrNw4l9ICnE+NoV29aYW1CDEEzBesHU1PYLIZ4f8hpxSyfv/zgYn7F1UK/wBZyQL8
         +wp8WGAS3z6XhiBhavNpw4SYiZrZMZqOb053lDvGnvsuhEZSl6GZpkApiV9/ecF1SRl9
         raNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:references:in-reply-to:from
         :dkim-signature;
        bh=JtZv8sUTVrw6cLWWMUWpZyvSaQOdSQkuYrJ0Go5IZyE=;
        fh=aDUZZ9N6NPmO6DMPx8G1ADwl9DVnQFUvUJ2oivftvxg=;
        b=BQmV2CDUSbzLL79Mn8HRT1ZCaismjC8icLZ8VCwLeDaKFbLjKEouBZZ2wZ5mHBtCPD
         Q1nxHReJbMlmKwEqEbTfLbROh1EGj+HAREo+ZuYReIQuk9NFCkgSn8w+UWmLk54vtsRG
         vkJv/PMEHpmDfwdSmFyTaJ6E4y6JIaxxOFvJ56XQKEkQN7uj5VNnIg/uhTTWj7Glo4hw
         xDZeF992mejd+WpQSARicJQFhAG4DrRoTtuVr5ELkXkN7z/FfPCmqC28DpqC+55cwxCT
         hFk+RYTlWJTDBdmvtaY/RqcW4Bmw5p2wKvMlmkGgz4+5Ai8U3rvrXIWW5fXxNc7yLC3n
         xSNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797905309; x=1798510109; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JtZv8sUTVrw6cLWWMUWpZyvSaQOdSQkuYrJ0Go5IZyE=;
        b=f+Ny5Hw4Halz+Rbh2dRZuMvkdXmETVeeHWpcTn+PqQo98+S9rMQZg5pFIQW0oOEaw7
         lA6xn+8S32gqXk1SrqCwh/3FrjrYQ7CO0677cpSdkWgLmmobZB1qvgK3HcZWOgXnfbdu
         uRtVNITNGE6o4KNNDMoJg/jyCXScSzkTbOtq32Zp/P1m5Hl/tBMHWmNNRx/1050c3+iI
         uko5AOPtF10SvGZ06AZnyb5fvPH8vhs9w5+yLgbhDIKhr6ctXpfl84uRdc11ZBBATGLe
         IaS3vXiezY9cQ8Cc8D53IYASfrsYjHDIR0ZhX5MvXYL6uEYwfEJXxLJPL1//BVqIQpId
         DiaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797905309; x=1798510109;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JtZv8sUTVrw6cLWWMUWpZyvSaQOdSQkuYrJ0Go5IZyE=;
        b=gt8NUzab1KvLdRcUHlQc2LfoT2METoWnrJCVFgXLdMjJYSbGczwvWICRVXpdA7DSxg
         CT/5qBJWOYHYBut5RGpzxmwUuFvkzaDcPpPxnfquB++2R3/Lwta6TFRzekZidbMhkKpJ
         OnypM73AXMW8Dh7ahaovbO1ArKuHVlMAXt08ggjZlWfc9ktJL99+NrdR+/Y4VwcQCDrz
         QRvMZDVHvct/akmiiNXrAm9zPOeBESsw9YCdcgtk1xwVPx67rn1XCCBKofitsUjm/vTi
         mxwWhH76xCljskWw31uo8OJcqbKKUIxpqOFUSc9Rp2HelpRnvffiznJs1K5+yDqe7n96
         3ZbQ==
X-Gm-Message-State: AB4q+uGhS7+Xmxi+BF2EWg65UvIPUQnVDe9fSF3s6e6Pu+UrOAsv86xS
	Z7Zvzrt8NsH6/3n5KKfBjWO3PMnh3nT/i001qgnYbBdXWCgXYPMDcI3FHW0vEAPbV3mQzvYhfjA
	IvB0ZFhI2kWS0BzoScg9WEiC4QwTzoc2/Zm1N9yI=
X-Gm-Gg: AZFdTZc72W2JMNX7VXyF2418b4MPZVdOQ0VSysometz8olPNbjWIbpvA+rLUVWLaj20
	garC/meqyvY8RUZ0Y5xfhUtdRSpBUcMG3kMtO71c9S2W0s3J9da9H6OtuzDiuBBfW1EKlaBZvsv
	zGwBmQwXSoSqocCttB+cn9txUPE0MrXn1aFD3UtSmIcUc6MJAxdzBRsIc71uML/iyDQzH6/tOnH
	BnntM+hIULwmxlqJrt+GyIXWZvtkGyE29IYwUVgQMPEysjpXhjXthBM1vOT1TcpE5lE8TS1eeNM
	Hq8DX0zy7j2yqQGKtUnkf9ssoA67K03nRavwY6sOFKNWcuMUbMGdL96Eugriyzd1xKGp19Gmi6E
	Fib2u6/qQtOKAWOlIIVrpEalJM5bgOQS2JpLH2PTpASHzJ2vbQPijM4Ug+kUeTJ8+382uSiF+eU
	pG582T
X-Received: by 2002:a05:7022:b158:20b0:1bc:4eba:e2a6 with SMTP id
 a92af1059eb24-1c9b89493a1mr473910c88.25.1797905309523; Mon, 21 Dec 2026
 18:08:29 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 18:08:28 -0800
From: Hanyang Zhou <justiceupholdyqm@gmail.com>
In-Reply-To: <179782145232.3147.10034497678588632532@kernel.org>
References: <CA+TLk-7Ep8k1zeOocsPA_Xn3i+qmx62-nBj5wYQY6TxRMF0-ww@mail.gmail.com>
 <179782145232.3147.10034497678588632532@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 18:08:28 -0800
X-Gm-Features: Aa3M54ocCnw-QRK3hYspQOCvly0olSGvlRFD94bgdiyLKMpHRP9SBs45iWg3B0s
Message-ID: <CA+TLk-7e8f-mYf6k-aVjBtHOM53CPQ7dBy9kt0WCPYqrGYpAdA@mail.gmail.com>
Subject: Re: [PATCH net] cxgb4: bound the ETHTOOL_GRXCLSRLALL filter walk
To: netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Thanks for the review.  All points are addressed in v3, which I have
posted; the subject now covers both fixes.

- Medium: v3 checks CXGB4_FULL_INIT_DONE up front in the
  ETHTOOL_GRXCLSRLALL path and returns -EAGAIN, as GRXCLSRULE,
  SRXCLSRLINS and SRXCLSRLDEL already do, so a device that is going
  down can no longer report an empty list as a complete one.  The walk
  also propagates any error other than -ENOENT from
  cxgb4_ntuple_get_filter() instead of ignoring it.

- Authorship: the From header and the Signed-off-by are the same
  identity in v3, "Hanyang Zhou <justiceupholdyqm@gmail.com>".  The v1
  mismatch came from the sending account.

- Testing: the v1 note was wrong.  The hunk context only exists after
  8d90593fd539 (ETHTOOL_GRXFH moved to cxgb4_get_rxfh_fields()) and
  ceec168d03db (ETHTOOL_GRXRINGS moved to get_rx_ring_count()), so this
  diff does not apply to v5.15 and stable backports need a rebased
  version.  v3 was checked with patch --dry-run against the
  cxgb4_ethtool.c from net at 3caa9b7e43fc (2026-12-14) and was not
  built here.

- Commit message: it now describes the unprivileged NULL pointer
  dereference on ETHTOOL_GRXCLSRLCNT and ETHTOOL_GRXCLSRLALL when
  adap->ethtool_filters is NULL after an init failure.

The pre-existing High race with clear_all_filters() is unchanged and
out of scope for this patch.  The pre-existing truncated-list issue is
handled by returning -EMSGSIZE when the caller's buffer is too small.

Thanks,
Hanyang Zhou

pw-bot: cr
