Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787683;
	b=sMzAytcC5+ULrgKZg9Qyj0y02HrJ/3xZkekOFPigGftKV9v6gP8aa29GWM9/Ej88rCPG
	 o499txDSH7O4kWqmWlF0Q6jhsEZF9hsMFVfLVa13Mf2AridmBAw631u+JQkSv6ct7K7ms
	 6F53LjfxYnf5bKRjDcjfbus2IkbhHt1E5/AFjF+gMiEi/v11xDf/wWllCVoBhxoYpUsN9
	 9PvkMUTaje4jq1URJIEMoD1DqfkkfqF//UJ2OcCIso8kw4J9QFw7CgoFXOc96vBIYTaWF
	 CTeU8wZqZKkpSr6VPVu2HU6WOuOtEK+9Nh8rwPDX4B2JTPs3p10VtTDzTRO7Bc2TNeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HvsPHq5WyEbkHegRGgrfIB4LyrhbU437E6fD5W0oinA=;
	b=e2QXXQDnMoONNOjBfx+Q2ZrZaVHcY4FVY9FzFXUm3lmbVmAm+N+Dh6U1xv1ivh4qlVwL
	 yDvAFwIseUmiJcF3wNVT9y70FSLAzh7VD5KNpKDkkbRpXQMAYL3OpY7wPnOxkvVN+lxnz
	 3d1ddqOLDJlbAMisOx8bMnbLksr/XWLTCzENsvA0OFy/J7zoDJ5lU8hfy+akGlNJMvKXU
	 DgrU/0z1A8I6bkgkvJm2vwIsiEsqED9nZsPirF4/ln+BTqvAcL6Qcczh/3i5H+99m1EsH
	 XWcMDxcTlxML7PdNc2jkga0Tb0RpxsGq1zMhLAVJoy6XAk2UIMecPxpvVpsfSwThf8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUXE5Wui;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67341606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 17:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67341606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUXE5Wui
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c71ef500aso268063585a.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 09:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797787682; x=1798392482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HvsPHq5WyEbkHegRGgrfIB4LyrhbU437E6fD5W0oinA=;
        b=HUXE5Wuiiocwmpuv/VRNHKQ750bdCWugydwtQ6goVWqcTs8aKgyBohZm4a6Cd7btbv
         5pUqIA87C0JFiRGJP8GYZswtmu42VJg+K/B1rdI5maGYtbZCRjyq+xPzpAUjGMODEBUD
         KDN2VwOfAzz1jabKwWE+aSQFIX5rAiWFusYS3S9+LXXg5ZN+DjEkGHX3ZMZtqf31yvVx
         qE7hWop/PHYkvubJ6W7mG6Ln44O5XgQfazeeUZky6xrW02BPW8WtvL6DrZLnMYXkg6Gz
         dNVwueVlATtcJWflUma+Ht1pVJTlTPLFmDVWDgx+k3K/UMgX33Bj9M0/c9Z3rNjcFSiB
         Un8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787682; x=1798392482;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HvsPHq5WyEbkHegRGgrfIB4LyrhbU437E6fD5W0oinA=;
        b=CpCBgpnod23o6m6Usds0yikfkES1/v6TxhKAnSTF5jkBDna/2ZfATqPJuW9+9590+v
         9hLi2StFjAvaaVP1lS/FfWLlhqaJW+UxAtbdKkWi77Gw37ydYKZtwmQ/7n9bzX4xy4up
         JoOu5KDv8Fi90dgWzWi6Np/tuU7pqqJiA2PHWLLIYnJZUHcnzvFjsVDhNkbP5s5PFEaQ
         lqMyJJFrj98G+HMl91rhpY5Yy0stGaj4LG8BHdGVhX3Te5EKqNjDm4mM+c8vFGO3C7cv
         1qEAWwh0jAjqqeKOgH2z8/V9iyagGxdMkY0HLv2dwvzzGnztOWrtbh6YbpMJDfOW3OVt
         FTHA==
X-Forwarded-Encrypted: i=1; AL+hErH+HTJhz88GsoWS4j2sTxbZKI7W0WMlfKw06SsMfpbrJluMf4/XmS9jfLz1vjAIIexaZtTqUSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFt/T18hmMMk7bMfr8G6kE6kb8mLSMRwavBSljDIBs+mk73WBMe
	kA9dD309774Bl/Man/MjXFsjjWT3hPhPKYm50Bm8tbGlASaRzm2ZgC0ICG44WUaG
X-Gm-Gg: AZFdTZewP3F7h8f4b43Bi/HQRA0jsJ13s6ycmbSNRD8EPUPlGPLLdWyarDhbFexFnNH
	fK1KA66UrjNHpx8kMc4Wzz4BGj8+IjGuGXl7TFWnXTd3e8yaMXodCWREnrdLhjcBlA86ZQfrMIL
	NzIJAY+mTZkvBK6x5+4EiZD3TKhQdDFKbhY1i939H6MAPBy615kPr8cW5/lPsgcmcgvdv3BB4ag
	8KNQHNFoYu4P4WWKAjM6e50P937KOZWTW0onGpEadHbXeJQFg/8Q9yrZIIB078YI1lY/l2ZEKp0
	Reok6HITj8N8m5hzs9Jb/plrELEHpskFbNEhyX+E+MHpPVN3qF6h0YPlqK8rzsquH3mt8efDZgF
	u5KxIvbdww0o1KNrAxzBdZKaxOZeYDlwDVhHQ6zzitfhRKqGdrAt9MCbQysSiIHUdvp9e4FQvdE
	e3haKEgcxX0Sb/FTpp9RQup94VESXK0sBwjTWviHMBMMDpXyyX4FNV9jW01UF3tVF9pnOJ9mXD7
	2CejT6MSwu87GzEW9C1EoCe6ocKyhhCYc1jMTsK6yhlk2y1c2H6Rr2u9jhr1CNQKkoa1AEkynf9
	EcsdgpNSFcw7Abi8iWm/GB+WT6FatgI34gdrgJR9NTgxXNr2ykNYGrv4ah7QRVuksuBGnS1q1SP
	Q6HNz1t0mitQseJL4vXnIKQSxEA==
X-Received: by 2002:a05:620a:294d:b0:94e:c429:1f15 with SMTP id af79cd13be357-951d9cb3e1cmr853955785a.2.1797787682252;
        Sun, 20 Dec 2026 09:28:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952b4454d0fsm260890685a.22.2026.12.20.09.28.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:28:01 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] io_uring: prevent mmap offset collisions for large zcrx and pbuf ids
Date: Sun, 20 Dec 2026 20:27:57 +0300
Message-ID: <20261220172759.35316-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218181023.118-1-ndokutovich@gmail.com>
References: <20261218181023.118-1-ndokutovich@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The two patches fix mmap offset collisions for large zcrx ifq IDs and
provided-buffer bgids.  Both ID fields start at bit 16 and overlap the
region-type bits in IORING_OFF_MMAP_MASK: mmap() of the zcrx offset
returned by the kernel fails with -EINVAL (and some larger IDs decode as
another region type), while for pbuf some bgids fail mmap() and others
alias a lower ring.

Both fixes keep the existing offset format and cap only the IDs that need
a kernel-provided mmap offset, rather than widening the encoding around
IORING_OFF_MMAP_MASK:

- zcrx: kernel-allocated refill regions, including imported kernel-backed
  regions, are capped at IORING_ZCRX_MMAP_MAX_ID (2047), the largest id
  whose offset fits the 11 bits below IORING_OFF_MMAP_MASK.  User-backed
  regions (IORING_MEM_REGION_TYPE_USER) are pinned user memory and never
  mmap through io_uring, so they keep the full 31-bit range.
- pbuf: IOU_PBUF_RING_MMAP registrations are rejected when bgid exceeds
  IORING_OFF_PBUF_MAX_BGID (2047).  User-backed pbuf rings do not use the
  kernel mmap offset and keep the 16-bit bgid range.

Changes in v2:
- Bound kernel-allocated zcrx IDs, imported kernel-backed zcrx regions and
  IOU_PBUF_RING_MMAP bgids to the legacy 11-bit range instead of widening
  the mmap offset encoding (following Jens Axboe's review).

Compatibility:
- Existing zcrx IDs 0..2047 keep their offsets; kernel-allocated
  registrations and kernel-backed imports fail cleanly once the next ID
  would collide.
- pbuf bgid 2048..32767 fail registration with -EINVAL instead of
  succeeding and failing later in mmap(); bgid 32768..34815 are rejected
  instead of aliasing a lower ring, and 34816..65535 now fail at
  registration with -EINVAL instead of later in mmap().
- User-backed zcrx and pbuf regions are unaffected.

The collisions were reproduced with raw io_uring probes on x86-64 before
the fix; both patches are checkpatch --strict clean and the modified
objects build for i386 and x86_64.

Nikolai Dokutovich (2):
  io_uring/zcrx: fix mmap offset collision for large ifq ids
  io_uring/kbuf: fix mmap offset collision for large pbuf bgids

 include/uapi/linux/io_uring.h |  3 ++-
 io_uring/kbuf.c               |  3 +++
 io_uring/memmap.c             |  5 +++++
 io_uring/memmap.h             |  8 ++++++++
 io_uring/zcrx.c               | 15 +++++++++++++--
 5 files changed, 31 insertions(+), 3 deletions(-)

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0

