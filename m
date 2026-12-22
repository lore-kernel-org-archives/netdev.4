Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963419;
	b=i7X3br661MU05wAStEuiWwXdouPBg2rDrqcCLiEX8Cs5EnhIPpT9Lt2W11yLpxBV1ETG
	 Td5k6OtrgOD/fiE0QfShRRW0y66uvqBHZGGjB+VmPY+X/g/BlNTvGB5oqd6Aj+2toyZ/b
	 EDD+kSly+k3aOrOa87vwN2isEbdEeFCvhDtg5vHdolHSaMxzT2ZuMeF73+sp24+rr9H8w
	 zlqIlUVAuhKfv+XvHV2/QPpfoszfXYQBGlp7Anw/q5ZFjv2sOpqqTM8rG1olgnzAvZ0Oj
	 TC8sSkv8TFUUE+YTAj9R/a4UsYD6aM61adyrcl/ZgR3RHyg+wg00aUdu/c6Z0vecvIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x0dTkdF54JFlH+WUw7FQzBEmn5DlNqq5RbTVTfCICME=;
	b=Wx3CS0ZytYvnQDnvk/w4oso9xumQ4vvqVX2ETgLuz1jBLCJuBqbuXyCrwgFiR0rH6I+C
	 UfYysZxHK7rQycSDHwHtPGo5u/7B83RFh7XYduEWA+tEe1A13uWaNAyQD/WPu9VbyMHJn
	 P8omwYag0zrhJNB6hlGq9v+FqKmwfOwlFpfDowHnptgBMjaouvvD04REZbmA+FKWihETo
	 KdxN7O0x7brzU4zBJ6y+dvBkLEQ7OHCVucIavzCjnh391jRf6JtBHalBTjaSzwnEhHjuC
	 r9L9OVgOetK8XT5Fz2imcZ6CJOIcjrvu6vxCdgFJjrEtqVyl47aobNtokxYHezwVNyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=inIgHgYi;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF0F606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 18:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF0F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=inIgHgYi
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9264e17585dso2890466d6.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 10:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963418; x=1798568218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x0dTkdF54JFlH+WUw7FQzBEmn5DlNqq5RbTVTfCICME=;
        b=inIgHgYicyYH/Dbn0vx3UKMCZlfctVq7bMiSSfQ/PsF2teV3CacP7XDXq5PDFyBwBI
         Ckp7hjfbj1dDJKv8dtu7dD3kcrZ6BYZ/lQHm6Rqirr30+75DdVsfL9t0FhMIAWX1ne2h
         z1+S7Z0YChq611TUzmf6cUZaHP+z8FTFpxHui6mFWQfyNFcN/pNjwvPuv706Y/rDqjGk
         LBv1dNmoJqdy+3fBaT+mdD0PcCkTVhP2aw243WRhF2XAV6Pt+eaJ7sACqJQIxnI6N30q
         AgKPZ7oaS3Gggwtca+8OOTtoyQnGlm4fKbnOGCPYoLDLmVQ8dR/lOto5gYxOeTeFGsD4
         TCbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963418; x=1798568218;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x0dTkdF54JFlH+WUw7FQzBEmn5DlNqq5RbTVTfCICME=;
        b=1hjEf6r7v9M48p4jQn4kwXbgKGYf7HtL0ohPUylQHOI9jBBHMeJ77H7F+p3tkMSefe
         y3328xSaYDKUZxyVJENQpPfZiCEDRa9ZaV+U4Dgxub4toPZUuwjSD7iAj4lZx7tG/4Tv
         kqORuKp997iQHz1uW6gq7VmHwn5BYfHTsJJLyilXrexdav6DRrdTlOkmy10DEbeDVS9t
         hOpuysOPsitkN/d1MHFXwEQVPIVpFeOXx9VLtk8r2vG03wOWI5+wNXjdRKFHvGK6O840
         od2lSBY58VWNX3SGnFkzOw7Y/1jT6pEheMbyNk6PlVuzBdheBWfoDlaJ/6l9k0eqvcwb
         sopg==
X-Forwarded-Encrypted: i=1; AL+hErE0iy9IZ6kOB2OFA4MYktQgq5GmStAz+T67O7HDUMgbSwheIhuS74LePuHm5uylu99RYgd7wgY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXnlBW1BXjUF//0zsgsQBam7nksidmwhR0Bz3RqGmcLjccUpPQ
	WvKcER7/szDJ0ZNask5lAHSJtiVgXcl+IGebrgOmGJEgqtePyf/hoVVH
X-Gm-Gg: AZFdTZdS6qHeBdpwxBW9pce0BRCcnw11fTyplzrIuT4qyCznA6TFIbd05ZrC2WaU6ht
	N/zi1V+8E7EgLyvF9qo5T7hlUFMSb+58y+AhlZjia3ufUOp7dXO4RWSNdk/+a+aHBlXiuY84RM5
	4rxXXZm3jwvz2p2dQ6KNoKWIfjgt6Iz93XkRiJgoVqbVDb3QFI2s31u9uytWy1Okq1hJb+AxStP
	PexDTrcH8NiTjyGlwzW52SZdovNOu7q9Wr/3jAngsoYic94FbOe6efBNlJerTM/jnEsuZfm+feK
	G4r6erO1qhQ42H8UsqKP+DVqjzCHABoHrnCgTeMBvDffn8JvqEt2TnsnPyl39+gpBIHmYtpU3Ll
	t4inZFNPHrj1+ls+HxLL9O63oaMwrZgwLvlxgTHVpxtpG1Jr3/4WZgiJ5quGlxaYOCu4IZOmisr
	25H1bVr3g/eKzGA8GqQh5DImglC7CSUO7fGgxvBqsv0t4cMj1EgywhnkYupjb3cXw8tAlVAwrxn
	8R7wQpZgvZtN1oV7AuAhDWVnOgyBzkn9uKd77sG6dwphGuiupDXjWdKQqM+V1pVKrXgO3dyY3AZ
	ez+xLmg/d0l7YB9V6orTu1xbvP8CtdNmP5S3n5+mESTbz1CByqmVwjcAVHbZZ30tQSsZgh8zZdm
	osEgnlx7odSfUYO+cNLyb61rVmEs=
X-Received: by 2002:a05:6214:8414:b0:926:4f50:184c with SMTP id 6a1803df08f44-9264f501898mr5567156d6.25.1797963417927;
        Tue, 22 Dec 2026 10:16:57 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246eb40b69sm86725296d6.0.2026.12.22.10.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:16:57 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] io_uring: prevent mmap offset collisions for large zcrx and pbuf ids
Date: Tue, 22 Dec 2026 21:16:53 +0300
Message-ID: <20261222181655.5280-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Both fixes keep the existing offset format and cap the IDs instead of
widening the encoding around IORING_OFF_MMAP_MASK:

- zcrx: every zcrx id is capped at IORING_ZCRX_MMAP_MAX_ID (2047), the
  largest id in the contiguous range whose offset fits the 11 bits below
  IORING_OFF_MMAP_MASK.
- pbuf: IOU_PBUF_RING_MMAP registrations are rejected when bgid exceeds
  IORING_OFF_PBUF_MAX_BGID (2047).  User-backed pbuf rings do not use the
  kernel mmap offset and keep the 16-bit bgid range.

Changes in v3:
- Simplify the zcrx cap: apply IORING_ZCRX_MMAP_MAX_ID unconditionally to
  all zcrx allocations and drop io_region_is_user_provided() (Pavel
  Begunkov).
- pbuf patch unchanged.

Changes in v2:
- Bound kernel-allocated zcrx IDs, imported kernel-backed zcrx regions and
  IOU_PBUF_RING_MMAP bgids to the legacy 11-bit range instead of widening
  the mmap offset encoding (following Jens Axboe's review).

Compatibility:
- Existing zcrx IDs 0..2047 keep their offsets; all zcrx registrations and
  imports fail cleanly once the next ID would exceed 2047.
- pbuf bgid 2048..32767 fail registration with -EINVAL instead of
  succeeding and failing later in mmap(); bgid 32768..34815 are rejected
  instead of potentially aliasing a lower ring (when that lower ring
  exists), and 34816..65535 now fail at registration with -EINVAL instead
  of later in mmap().
- User-backed pbuf rings are unaffected; user-backed zcrx regions are now
  also limited to 2047.

Link: https://lore.kernel.org/all/20261218181023.118-1-ndokutovich@gmail.com/
Link: https://lore.kernel.org/all/20261220172759.35316-1-ndokutovich@gmail.com/

The collisions were reproduced with raw io_uring probes on x86-64 before
the fix.

Nikolai Dokutovich (2):
  io_uring/zcrx: fix mmap offset collision for large ifq ids
  io_uring/kbuf: fix mmap offset collision for large pbuf bgids

 include/uapi/linux/io_uring.h | 3 ++-
 io_uring/kbuf.c               | 3 +++
 io_uring/memmap.h             | 7 +++++++
 io_uring/zcrx.c               | 6 ++++--
 4 files changed, 16 insertions(+), 3 deletions(-)


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0

