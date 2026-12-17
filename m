Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523507;
	b=B6ob4v5XhD0mIhvkz66Ew2HeyBfr7gFS1NVX9ASa1uC92OAOxyWz1W4u8pENf+HEPP/k
	 DQT4ENdfxID1JdDrln7/3RrAmd6Bi8hOHwsOVMJ1bFM1s6VVIZgoHDMR2uDzWis3XACBd
	 mHmZXeOZOjPLoqOutLnDnARqnHTPje90/TjsZdNcVrQOk73yLk3ino4vWqxtxq5ZnCgzP
	 tN+kZTHLNPKYDdEyaT28nl0NLDxG9cbvPta9xRvjfYNUp84uW1Rs74Fb5PnlZNWW+9+Bb
	 ALS7GXGzEKN01c+WZMCxSseZrvFxsQ/waQ97H+v5mF8pg/ixe5taEzN4lBzVge7HNfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uyp0bzX6zTel3uLmYJN5sOF8eHUNyctP4+1tkEf6eNs=;
	b=XCBLZxLRdfOjjfxR+VNvZGPvAVaoKlR1LJbzp0lV1MT2VOgKPTP2WqpQscFAxuoWtG1e
	 48jQ+EcSl2bbVEvPjg3PpxJdEOwizouyzCQLEJrBe93PfDwsAx85BYVP8NjxWlcJJVgG2
	 BSxYRzcypiW2ruT97hV2fWSgPvm3OmHWCgjqzPC2ic4BfrSaE69XquLu63KeY02ak2OwV
	 fSPpjhqB/zcOSLTNO/phLtr0fqVIau3TWIIbss/b93Qw+eqNvZz0ylVg90lb/f9SmuQKZ
	 5zIA9NOexwuqB6YBNI+/tgk1RjpMlnADg+37CS8uZWOpyoQ6P3m+PtSL3BywXRgsPaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGt3quKY;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565F3606B7D7
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 16:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 565F3606B7D7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGt3quKY
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c566239dd09so16605866b.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797523506; x=1798128306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uyp0bzX6zTel3uLmYJN5sOF8eHUNyctP4+1tkEf6eNs=;
        b=VGt3quKYzJtTcWmX5NQhbIqFjg24DUp1ws4pK5bRnSY0bd94yaCoKng3whVlll0Zmo
         by26rPgXHhPU9E+KGftBJA6W1puOq1iJPvkHe+JLIhaBoufBUfGubToCN8d1N9nCwGE1
         ngwe8WhkkPdJO1k8rNXJN6TUqwH4QbHo6DVwxUVDeC3FW9xEj026eOzhvBQcMCcD/kz+
         xN8YCl86TX/E+43igKh8JjejgNGy29dc4G4OUq3BHYA+NakeHsiQ6a3JdcZKp3gYDvGf
         ld/BjT7SL/ut4GdapimiGCvrf5xkGJdU0uXkX/+sVeQcGVltXWTKRTNA9xTX+l8bdhWI
         KR4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523506; x=1798128306;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uyp0bzX6zTel3uLmYJN5sOF8eHUNyctP4+1tkEf6eNs=;
        b=LSL2XhIobAgURkgVVJ96lpKpHPQA2ZWy13X/+bsm8K9klz206x/8UXORMh8uRhdBZq
         uZs5B4cFKsLYlfAyG8mS8+qfzlkr/C1SGKQd05JCBVh2iQAte02Gf57uzGOsasJqLhoy
         NOmkpDCr1ugOKg62RrfidadVVDZcBaeOtgs4GpZ+y0TCHjgAxgqQKxUb8go1LtGVTg9t
         Ws15myFGNR/6E9jYeMVl8pUMtWdnXJLLOo4luiIfC2V4FYC6eXEekzkHiGvsscvFRE22
         UOt/1kYLPYVIjXM0yBw/k7YgTAJZejQa3maFL7VwDnr0ykVY+jougoMggfc0jRpChvol
         5vPg==
X-Gm-Message-State: AB4q+uEF9gcNqTrsfupG54AVCnfCt3TIBl0zxShdKVYSZ+BA2OZOfxLc
	re09n8jkBCVZ3IJ2N9EEbSPETZFGWA/5A9wAE/IeD8nzG9wKO1wkEq11fPez2Mlc59I=
X-Gm-Gg: AZFdTZcIhcB5NGGdLXaqaP5KE31X6IEkzLS0c8UID99sRkHACEwXPjgP3qxlAuufC91
	mhg04YgiyVyAyhqy3B+wbQt/GBNzR6eZwvN0ptMNPu8hDJ+o19wY3pWbpTLcvUSuFk4w5nj6HGs
	XIogqoxz7Ruky0CBk7Es/t0uwY2abhbjfC2XPa+9EVVWWH1PnqIIVdtsNFZg/n4FqFj5KTvsO97
	+hIUbIpjN1LuSI3OGPfgt5TTaSgDyJvFuUQl6aM/QiX+/CbpU7ZPrrFxOwW4YMVQf0iFZQN/g/U
	TGXcSHjJK1SCtg63V6a5PpeWAara90zmJ4UcC6sR2RadMEEq+wp0KRjKTQ4G3hgkmosyjZFnjzc
	rXaNJZQcGUJ56Uxv40gCucScxqjb0lAsOOpPVcKclJ7aLtQHoGz/OQvp5cIhgkAq4ym0yNAuE55
	PuxpNQ+rcaOjJX2OiKf/xtG9gei20CXWGxMwyt2k882O7W+eki25OAeHJBkTn1nNYaeYyJSLVPt
	rau4LcJJPS1sY08FyW8r9a5hcXD+5Xks8uG5ALP4asaOSoPuIvK9sJ3F8+FgOMDUKm+cns0fRcZ
	V22yRFhO4crY/xl+mYPhV4/wCuNx9qNT5SxdkOgBsylvLRhFC1XSYdZeeUe42SBsblLX7cXn9/r
	hTdfUv7O/USmLv1K53bmB49GZ
X-Received: by 2002:a17:906:1dca:b0:c55:85f4:859c with SMTP id a640c23a62f3a-c56a35b7579mr166068566b.2.1797523505274;
        Thu, 17 Dec 2026 08:05:05 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:9810:4a82:66e7:5b51])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm14210046f8f.35.2026.12.17.08.05.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 08:05:05 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH net-next v2 0/2] nfc: nfcmrvl: fix error handling in nfcmrvl_usb_nci_send()
Date: Thu, 17 Dec 2026 19:04:58 +0300
Message-ID: <20261217160500.27476-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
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

nfcmrvl_usb_nci_send() does not clean up correctly when it fails.
Patch 1 frees the skb on its three error paths. Patch 2 drops
tx_in_flight when usb_submit_urb() fails, so the device can still
autosuspend.

Both issues were found by Sashiko while reviewing an earlier nfcmrvl
patch. Compile tested only, with W=1 and sparse.

This series is independent of the following two nfcmrvl patches.
I checked that they apply cleanly both together and separately.
Those patches target net, while this series targets net-next.

https://lore.kernel.org/netdev/20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com/
https://lore.kernel.org/netdev/20261216153126.53277-1-ahmetbilalyazicioglu@gmail.com/

Changes in v2:
- Retargeted to net-next, as suggested by Simon.
- 1/2: Reworked error handling to use goto unwind labels, as
  suggested by Simon.
- 2/2: Rebased on the updated patch 1/2. No functional changes,
  kept Simon's Reviewed-by.

v1: https://lore.kernel.org/netdev/20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com/

Bilal Yazıcıoğlu (2):
  nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
  nfc: nfcmrvl: drop tx_in_flight when URB submission fails

 drivers/nfc/nfcmrvl/usb.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

-- 
2.56.0

