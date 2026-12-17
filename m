Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506950;
	b=yf2ZPnysj2q/Ss4ju+EmUSpJ3GvgP/Dl2X0X8nUqd7hfpmJoOzSvQkSo2Mm5l+lRHcDD
	 beuMWksBjimKqiMb7+S3DBoIAhkHnDH2I946Cmgq0dy4r6Wrihh3uYH4o2eaELsA3Vz8r
	 aJ+bsGRsMMQMZ0BjDU4zPYe96vMoSVZAdXkxCGPCSQ32n/J2jJHREsb2mr7+mLtJ7OXlz
	 wXG8mSQrsZj7WnzZG3nKM5FVbt9Hccpl4afPGoe4VE3cO4hjGiY9fymTe8lpHVDVSB1Jx
	 2GW4B2YJSF+Ktg4NRQHIMBHXMCQe9qmsOY7Yrz69j954PPik6sIHN+dwh1FKhRrdORA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=bRPhCemxxk9nKu0fJsYwfdKy54W74qJBzzzH/Z7amME=;
	b=rvnyNe0BwMCiqU4L4+60RTEDr4DlW9vPF6+j8eb0wDheLCDC5k7+6JZvI1OX3hkPRovC
	 vZWw8reGVQAODGWJHHQkqJQzYFhmJMxt+tPYNx8/26EU3JOCzdYP99w/kseXJJ8svLV91
	 KTQsU/uTJd0Wtwb601HPJgkmSYXRPMcApc/J3cLPWqT7TO+YnLCi+N8QnQE+AUaua55e9
	 hyzLzIeLAcC9ziK769PJKUl+p53YKJD+kAK7bjuuTL373zE1zUnuC1uDeC7z81O2YwH1+
	 +V+4f5FddPipqc9wtthSB5Vq0xs4wuS8hc0WeAl5SdmqhdTInEQqnNSoGqZrfWJNzZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoKOa5R1;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F8C606A337
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F8C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoKOa5R1
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso11054f8f.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506948; x=1798111748; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bRPhCemxxk9nKu0fJsYwfdKy54W74qJBzzzH/Z7amME=;
        b=SoKOa5R19PZyVt+BgeumdBAaf3ncXMTgZu8R4ak4zl6KzfRdLAPg6BvdQcjE2KTh+W
         d+fodRi1VIF/7l1g3UJZ9ov3F16CqfaA9c4jBGVYWZcy2QqPMEDMP9R0wQOQzZXaH+db
         1AWtZUfesCZnA6Iw7lXxvKynpIIjXDq6tWFiiirLemFYwQGoYNPl5nBjswdam9mGMiDv
         DCxmoH6nFQqYdoKyRFnkPQKUn83J4jyAFt+6BSQ3X3iHax9V/gVFDtGAk/CfDyhhosqA
         TiWIQkM9CwyelevrV/QDpvScSfm7bJEtGdoelDSXfR2tpdIMKXvMh29p1hPVPfDxl/0m
         yNpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506948; x=1798111748;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bRPhCemxxk9nKu0fJsYwfdKy54W74qJBzzzH/Z7amME=;
        b=rmyXmxi0UoRCfySfRFpX3xtne56mkn/oM5dOGnGiZRY52OlcjH0QKyGnb9tZrTB7eA
         mKNUjRTlMj+ajqxdcteQcKl1yewRcP4aKcV0xF4BRQttmZ7HwPq73S0lQ9oRWx1xa6ar
         Dtj1aCUvixbFCpZIr4hDsl/dPHyAntzv/gumIMjIXLcZ/Ixku2vTZPaRi2lAL9+4O+3U
         SLk9TgblCYxrupDoWYguBV1CCDcb00SnxxLPioVM9PxUQ9mdejmLysi0p7CMGLf+ny+1
         16u5WkCquNdX/FJFZBblsjyykZ6liB6F8o8BnztZQNH+EtvDN/PhelDWlunIdVk2rbnI
         jN0w==
X-Gm-Message-State: AB4q+uGJaX+wDJ1TH+emJS2IHqGWmTuig64C1kTJ375I+wb3MA7+jhGf
	hU6xsN4NJIlC/Ug98FC1cuoOeB4U+BzqmH+/ClEvQSSFo0+s5GS6Hew7BdkioIwaX78=
X-Gm-Gg: AZFdTZeCwHHkJFK1cGARac1rxsmYI2jPu6PGRvdjuY2JfHeEtQUbWSjubFftGvlmHSd
	eGrzhWwdd2VO8wV/IeS94iGmlj00ZcLqsvenrCRv3GlDNJ5+NrfbW8GEk3C4SzwqZC+CADSLoXA
	IIlD+rwJxddvjO5deiLjz0zCC86ScLkaE2HyXEOPP3KNvOhEWFYky5NJrDReOWsPLVBvvihkUu4
	3rFesuUG0LHlsY5YEK3vY4KrzHyM7Nc/S7EpaW+DsRa7/CAh/dpmfnLn/KdOi0B9REXYkVMFIAq
	aJbljMjgy2rFUCzVWWCtwaWcRm5gdUda9Q86FbG7xX4EVMNtnYryGfWg0YFWq+wf1bD+YpHnfR/
	3ElOT8JvWsJyOqSxHp8t5+Ta0YOg1jY/nspzQR1S5D7hdkisybMBAWvltUJrkACcB7slNpqSouy
	cWOLTjq+i4BkTiHoBEDt2lxKNXAbQwL0TBHZpvGFolBK+acJHXdDPmE1wRTJPnC9FEF9BvYEUSL
	IghmYKZ9njfXinYNrfxZCda/NvG9WCaG6useWNsDv6UbogRjmNV1S1FJHHRh9Pk11f7z6PjBIuB
	+CQxTLCrIpOYoz0LWFtKtRnqSLucwN79Pi6JO/+S1//aVh4ZcMJLQMkv1XA2hlD8g4kkKJSsMbY
	=
X-Received: by 2002:a05:6000:22c6:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4ec1d5ac680mr2603764f8f.34.1797506947719;
        Thu, 17 Dec 2026 03:29:07 -0800 (PST)
Received: from SurHub.localdomain ([196.188.114.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm7605076f8f.3.2026.12.17.03.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:29:07 -0800 (PST)
Message-ID: <6b23c783.5a7bf041.188c97.0766@mx.google.com>
Date: Thu, 17 Dec 2026 03:29:07 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org, dwmw2@infradead.org
Subject:
 [PATCH net] ptp: vmclock: prevent read-only mappings from becoming writable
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

vmclock_miscdev_mmap() rejects writable mappings of the shared vmclock
ABI page with -EROFS, but leaves VM_MAYWRITE set.  Userspace can map the
page read-only and then upgrade it to writable with mprotect(), after
which the guest can corrupt the host-written timekeeping data (sequence
counter, UTC time, TSC offset) that the vmclock ABI defines as read-only.

Clear VM_MAYWRITE on the read-only path so the mapping cannot be
upgraded, as i915 does for its read-only objects and as fixed in drm/vc4
(CVE-2026-68445) and drm/panthor (CVE-2024-53071).

Reported-by: Abdifatah Suruur <suruurism@gmail.com>

Fixes: 2050327242269 ("ptp: Add support for the AMZNC10C vmclock device")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>

---
--- a/drivers/ptp/ptp_vmclock.c
+++ b/drivers/ptp/ptp_vmclock.c
@@ -372,6 +372,12 @@
 	if ((vma->vm_flags & (VM_READ|VM_WRITE)) != VM_READ)
  		return -EROFS;
  
	/*
	 * Restrict the read-only mapping so it cannot be upgraded to
	 * writable later with mprotect().
	 */
	vm_flags_clear(vma, VM_MAYWRITE);

	if (vma->vm_end - vma->vm_start != PAGE_SIZE || vma->vm_pgoff)
		return -EINVAL;
