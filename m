Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194494;
	b=4fxOveHCtCLqAgqgNp7m/v1OFPWtvH3JZRzmboffPcC6Zht6sM8SQ3q/CeZQIDa9zaUQ
	 VnN5DwF5N6PLWBi+mdnViCco+kQC+34yzO4hLKg+2rnpUp6gXOB/TKQaGTYGEj+fLxqQN
	 UAwIvQKV9X0hC0pvDJBhhYawJRSzfciyD4AhCYsS4y36YYmfyr3vVyL9t7cgJgdttCAUt
	 a7TId/mMlvRJ6MGtAkWX3FxWPrg+hWhYL1y3lOpM/lnWq4QLOymr8ft7lVtfpxZl9B2Tp
	 B37ewLfqg0O4XAe4Ar51Vikkl5WdgiDgl6loGwrpbqeSF6x77l8jvBhyrEpsqrHBavQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+zfDWgCliE7lrDVA/fLhMW8smR95nUhMUVBc0ooJNHI=;
	b=MaOuOFFxbPwttb9+Dk6piExGLHRtPSzhzNRJsRT3RT00aVn/lG6/pHQ07/+QIIlqITYy
	 GXlXZsNeH7NYClxCxlpmLDrxZgcuIeZLj/sd1pKClwqDU5GiyI4fMT6kQhQzuhzMkT4Hh
	 GSGDSuugCC5PT4EYbgs465X6Ny5bbTAzifZHESa1KucWj9F7v7LaY2uq1PNlEf+9jR7ZG
	 7mbJt5rnkmV5fL59aTkPzZ6H+yIawY/9w80/newn1oQpkOzG4Rup2Gg52M1MH8lCDcOi5
	 pHo7tIEn3r00UeRDmnoCb1jWU6Aha8ZzXMrwWTWVCqi5fg6IMGjaOO7zeqq2QBGklKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Dc04wl1u;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEFF606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 06:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CEFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Dc04wl1u
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f066274caeso64038145ad.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 22:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796194492; x=1796799292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+zfDWgCliE7lrDVA/fLhMW8smR95nUhMUVBc0ooJNHI=;
        b=Dc04wl1u5L8cxBpgmEoGY1Yt2PSecHp/QjPgo6ampULdEsqKGQdJIOZY1rhGi3zcOU
         VUDq6HCqnoBXYkMhqZRfnjW8fVJ04NMfVTFxB/gi5Z0qcxL279hZ8l1DlkdT1A2Nc/bY
         4+IQja3uI/9v5IL84ZLYCa22kk0PCM19u1OdOLv2r5K3W7AaiMF017nHpxJbracuVKGv
         F0VmkN4H1sO5OEdpnDxp3BtULX8XF+bSZmTGFzMkU9VPKK9wKKR//CLpsvjzh6CRV1X0
         PmieW72j+vhRgpptwfJzQVHiuGIoRygEVW4xNqL0CpJQ5pqUoKFSjHrjzUJttC/a6K3a
         L0/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194492; x=1796799292;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+zfDWgCliE7lrDVA/fLhMW8smR95nUhMUVBc0ooJNHI=;
        b=1GEHvi69e+TB2t/GqHDHOMTwlvW6b9jnRezJDSNJwICGEjchDluZj/qIV0Vc/eSlCB
         F7oyFTafM9VPbeTJmGw4Ho36nV7iHxRMlurcArGt3STCqQ77nyGQ82MnRNKG/fyajGJC
         lTzp9zeZR/BWGiozoVe8m5xi9KFWx7XOe0R+wt92ktKmXhxYTuhBLIMjQ20rjbhZXpMf
         ifutf2iugdzPa9iSGWLaawKlwD/dk7Eanktya4r5hnqLEID9Po0c6nPkhgrMjyNh0UGX
         D07lpnJJS9dsU3+oF7nkpvbW3HDKhSDC6XnUlF327p0TsDec86rS3i2mnDlN28qFOuof
         Bf+Q==
X-Forwarded-Encrypted: i=1; AL+hErHEJA+xws4hgC7L2cp5m0oPbBpNDKSmlvz/YWAsUGXBO+ztLj0m+WAs1XI0RxLB1SdZXGPbJM0=@vger.kernel.org
X-Gm-Message-State: APuU4Z93o1zQt+7ejTzsVdr/vOy+XLkWTO9iEud5BfQ7ZyWR/a/gGNVJ
	EjaS/+FVsTSWIOeR7wlRiDA2l4ZBBlWhmwZs4V3ZtQEvl7V1yS0tLfDdS6p2dYd+X3s=
X-Gm-Gg: AZFdTZceBawIFXVYpUxyEiuqKYa4dF9sDuLZXFgZ9Qml8yWF2MVPXeV9b/TjCJ4XO/y
	ck38dnBovEW1HIJ+2v9802xytk8GRF2dkMcPexnndWAMXHLhefTZE3LgfeGylUmCD+l0jnXLVVm
	z2iRymE0v7zYRKOv2tY9sNNWY1z6gls0fpithDxTmzZ+VWzS0gVJV03VWr8bMmt+8NENlvPeZFb
	Q/ao1wXE86hx+G4VeEElIlnp2B2LOS6i2Q9zl5u8UrDrn2IyxAGntK85oumHvHuJ39BPG+giazx
	GBxkoq2SUCHtlWS0fCCW4bf4IbRZriqg+P9ESbhjaRb0bSbETZeZMcip6DrpNZKynGrBopYCiMU
	ndJ5wpqPzSpxBxrE3mgvwdOlfcZXjcFizbKDULlp64R0fkB2Esxt+CRK3Pk/ctF2LFbMgGr+M+m
	sEfT8Y9wEX6cPc8MnQAtxxuP2MtUHzCKCDT4GjUo14iXmW+lkdIFxyN9onag8Rj7p4dWJBIpxGV
	y6+kDsvWaJsLiCdzCgc9QreTE6rM/aMWu9dPeXLdkNBL/3Uwbq6yZgTkiXlXbxR2416D+H7WD65
	P230uPRleHQ8sFq6IdB16TejHOF1kOKRWBZ4F+IOK2JOIXs5oQ6sfyjxjloiB/d1se4AnQ==
X-Received: by 2002:a17:902:cec4:b0:2ed:18cc:d3ac with SMTP id d9443c01a7336-2f03f1767c7mr434520455ad.16.1796194492470;
        Tue, 01 Dec 2026 22:54:52 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0f5a31dcasm98278565ad.66.2026.12.01.22.54.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:54:52 -0800 (PST)
Date: Tue, 1 Dec 2026 22:54:50 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Andrii Tereshchenko <opensource@andrii.net>
Cc: David Ahern <dsahern@kernel.org>, netdev@vger.kernel.org
Subject: Re: [PATCH iproute2] lib, ip, tc, arpd: refuse out-of-range parsed
 values
Message-ID: <20261201225450.6ced9d63@phoenix.local>
In-Reply-To: <690d7a60-d4d8-473e-84a2-31bfbd74ec01@mid.andrii.net>
References: <690d7a60-d4d8-473e-84a2-31bfbd74ec01@mid.andrii.net>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  1 Dec 2026 10:59:50 -0800
Andrii Tereshchenko <opensource@andrii.net> wrote:

> Several parsers check a value before its unit is applied, or not at
> all, so one that does not fit wraps: tc turns "4295s" into 32704us and
> accepts "nan". ip route's rtt and rttvar scaling and tbf's limit from
> "latency" wrap too, and hfsc gets d wrong for umax above 4294 bytes.
> ip's encaplimit check (get_u8() < -1) never fires, so "encaplimit 300"
> sends an uninitialised byte.
> 
> Check once the unit is applied. The lib parsers return -1 for
> malformed input and NaN, -ERANGE for negative or too-large values.
> Refuse an overflowing rtt, rttvar or tbf limit, "%" without digits and
> trailing characters in an sfb probability. Fix the encaplimit test and
> hfsc's 32-bit multiply, and check arpd -p before storing it.

This is iproute2 next material and arpd has been removed.

This needs to be split into much smaller patches for human review.

